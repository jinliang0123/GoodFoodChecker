#!/usr/bin/env python3
"""Render data/food_interactions.json as a readable Markdown review table (docs/food_interactions.md)."""
import json
import pathlib

ROOT = pathlib.Path(__file__).resolve().parent.parent
d = json.loads((ROOT / "data" / "food_interactions.json").read_text(encoding="utf-8"))
name = {i["slug"]: i["name_zh"] for i in d["items"]}
src = {s["key"]: s for s in d["sources"]}
VERDICT = {"confirmed": "確認", "partially_true": "部分正確", "unproven": "未證實", "debunked": "已闢謠"}
SEV = {"critical": "危急", "high": "高", "moderate": "中", "low": "低", "none": "無"}


def links(keys):
    return "、".join(f"[{src[k]['publisher']}]({src[k]['url']})" if src[k].get("url") else src[k]["publisher"] for k in keys)


def table(rows):
    out = ["| 組合 | 可信度 | 嚴重度 | 查證 | 影響 | 建議 | 出處 |", "|---|---|---|---|---|---|---|"]
    for x in rows:
        out.append(
            f"| {name[x['a']]} ＋ {name[x['b']]} | {x['evidence_level']} | {SEV[x['severity']]} | {VERDICT[x['verdict']]} "
            f"| {x['effect_zh']} | {x['advice_zh']} | {links(x['sources'])} |"
        )
    return out


ev = [x for x in d["interactions"] if x["origin"] == "evidence_based"]
tr = [x for x in d["interactions"] if x["origin"] == "traditional"]
lines = ["# 食物相剋資料庫：內容一覽", "",
         "由 `scripts/build_report.py` 從 `data/food_interactions.json` 產生。",
         "可信度：A 官方指引或多項人體研究一致；B 有人體研究或病例但有限；C 動物、體外或機轉推論；D 傳統或民間說法。", "",
         f"## 一、有科學根據的交互作用（{len(ev)} 筆）", ""] + table(ev) + [
         "", f"## 二、傳統或民間說法的查證（{len(tr)} 筆）", ""] + table(tr) + [
         "", f"## 三、單一食物本身的風險（{len(d['single_food_hazards'])} 筆）", ""] + table(d["single_food_hazards"]) + [
         "", f"## 四、身體狀況的飲食建議（{len(d['condition_advice'])} 筆）", "",
         "| 身體狀況 | 食物或成分 | 建議 | 原因 | 怎麼吃 | 可信度 | 出處 |", "|---|---|---|---|---|---|---|"]
ACT = {"avoid": "避免", "limit": "限量", "separate_timing": "錯開時間", "monitor": "監測", "prefer": "建議多吃", "ok": "可以吃"}
for c in d["condition_advice"]:
    lines.append(f"| {name[c['condition']]} | {name[c['target']]} | {ACT[c['action']]} | {c['reason_zh']} | {c.get('advice_zh') or ''} "
                 f"| {c['evidence_level']} | {links([c['source']])} |")
(ROOT / "docs").mkdir(exist_ok=True)
(ROOT / "docs" / "food_interactions.md").write_text("\n".join(lines) + "\n", encoding="utf-8")
