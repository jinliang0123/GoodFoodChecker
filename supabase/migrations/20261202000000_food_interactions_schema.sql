-- 食物相剋資料庫：資料表結構草稿（尚未建立到 Supabase）
-- 設計重點：
-- 1. 食物、成分、藥物、身體狀況都放在 items，交互作用可以是「食物-食物」「食物-藥物」「成分-身體狀況」等任意組合
-- 2. 每一筆交互作用都要有出處 (sources) 和可信度 (evidence_level)
-- 3. 有科學根據的 (evidence_based) 和傳統/民間說法 (traditional) 分開標示，民間說法另外標「查證結果」
-- 4. 拍照辨識用 recognition_labels 對應；身體狀況建議用 condition_advice

create type item_kind as enum ('food', 'component', 'drug', 'condition');
create type evidence_level as enum (
  'A',  -- 確定：官方指引或系統性回顧，多項人體研究一致
  'B',  -- 很可能：有人體研究或病例報告，但數量有限
  'C',  -- 證據有限：主要是動物、體外實驗或機轉推論
  'D'   -- 傳統或民間說法，沒有可靠研究支持
);
create type claim_origin as enum ('evidence_based', 'traditional');
create type verdict as enum ('confirmed', 'partially_true', 'unproven', 'debunked');
create type severity as enum ('critical', 'high', 'moderate', 'low', 'none');
create type advice_action as enum ('avoid', 'limit', 'separate_timing', 'monitor', 'prefer', 'ok');

-- 食物、成分、藥物、身體狀況
create table items (
  id                 bigint generated always as identity primary key,
  kind               item_kind not null,
  slug               text not null unique,            -- 例：grapefruit, tyramine, warfarin, gout
  name_zh            text not null,                   -- 繁體中文名稱
  name_en            text,
  aliases            text[] not null default '{}',    -- 別名、俗名，用於文字搜尋
  category           text,                            -- 例：水果、海鮮、抗凝血劑、代謝疾病
  recognition_labels text[] not null default '{}',    -- 拍照辨識模型輸出的標籤，對應到這個食物
  description        text,
  created_at         timestamptz not null default now()
);

-- 食物含有哪些成分（例：葡萄柚含呋喃香豆素、熟成起司含酪胺），讓檢查可以從成分推到食物
create table item_components (
  food_id      bigint not null references items(id) on delete cascade,
  component_id bigint not null references items(id) on delete cascade,
  amount_level text check (amount_level in ('high', 'medium', 'low')),
  note         text,
  primary key (food_id, component_id)
);

-- 出處
create table sources (
  id           bigint generated always as identity primary key,
  title        text not null,
  publisher    text,                                  -- 例：衛福部食藥署、FDA、NIH、期刊名
  source_type  text not null check (source_type in
                 ('government', 'guideline', 'systematic_review', 'peer_reviewed', 'textbook', 'drug_label', 'news_factcheck', 'traditional_text')),
  url          text,
  published_year int,
  accessed_at  date,
  created_at   timestamptz not null default now()
);

-- 交互作用（相剋）本體
create table interactions (
  id               bigint generated always as identity primary key,
  item_a_id        bigint not null references items(id),
  item_b_id        bigint not null references items(id),
  origin           claim_origin not null,             -- 有科學根據 vs 傳統說法
  verdict          verdict not null,                  -- 查證結果（傳統說法特別需要）
  evidence_level   evidence_level not null,
  severity         severity not null,
  effect_zh        text not null,                     -- 可能的影響：例「血中藥物濃度升高，出血風險增加」
  mechanism_zh     text,                              -- 原理
  advice_zh        text not null,                     -- 建議怎麼吃：例「服藥期間避免，或間隔 X 小時」
  action           advice_action not null,
  min_gap_hours    numeric,                           -- 需要間隔時間時填
  affected_groups  text[] not null default '{}',      -- 例：服用 MAOI 者、痛風患者、孕婦
  notes            text,
  updated_at       timestamptz not null default now(),
  check (item_a_id < item_b_id),                      -- 避免 A-B / B-A 重複
  unique (item_a_id, item_b_id)
);

create table interaction_sources (
  interaction_id bigint not null references interactions(id) on delete cascade,
  source_id      bigint not null references sources(id) on delete cascade,
  supports       boolean not null default true,       -- true = 出處支持這筆的查證結論；false = 出處是被查證的說法本身（例：民間相剋表）
  quote          text,                                -- 重點摘錄
  primary key (interaction_id, source_id)
);

-- 身體狀況 → 飲食建議（第 3 項功能用）
create table condition_advice (
  id             bigint generated always as identity primary key,
  condition_id   bigint not null references items(id),  -- kind = condition，例：痛風、腹瀉、懷孕
  target_id      bigint not null references items(id),  -- 食物或成分
  action         advice_action not null,
  reason_zh      text not null,
  advice_zh      text,
  evidence_level evidence_level not null,
  source_id      bigint references sources(id),
  unique (condition_id, target_id)
);

-- 安全：資料公開唯讀，只有後台 (service role) 可以寫入
alter table items              enable row level security;
alter table item_components    enable row level security;
alter table sources            enable row level security;
alter table interactions       enable row level security;
alter table interaction_sources enable row level security;
alter table condition_advice   enable row level security;
create policy "public read" on items               for select using (true);
create policy "public read" on item_components     for select using (true);
create policy "public read" on sources             for select using (true);
create policy "public read" on interactions        for select using (true);
create policy "public read" on interaction_sources for select using (true);
create policy "public read" on condition_advice    for select using (true);
