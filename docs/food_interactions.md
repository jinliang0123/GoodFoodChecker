# 食物相剋資料庫：內容一覽

由 `scripts/build_report.py` 從 `data/food_interactions.json` 產生。
可信度：A 官方指引或多項人體研究一致；B 有人體研究或病例但有限；C 動物、體外或機轉推論；D 傳統或民間說法。

## 一、有科學根據的交互作用（17 筆）

| 組合 | 可信度 | 嚴重度 | 查證 | 影響 | 建議 | 出處 |
|---|---|---|---|---|---|---|
| 呋喃香豆素 ＋ 部分降血脂藥（simvastatin、atorvastatin、lovastatin） | A | 高 | 確認 | 藥物血中濃度可升高數倍，增加肌肉痠痛、橫紋肌溶解的風險。 | 服用這類藥物期間不要吃葡萄柚、柚子、苦橙或其果汁。分開時間吃也無效，因為酵素抑制會持續 24 小時以上。可改吃柳橙、橘子等。若想吃，請先問醫師是否能換成不受影響的藥（如 pravastatin、rosuvastatin）。 | [U.S. FDA](https://www.fda.gov/consumers/consumer-updates/grapefruit-juice-and-some-drugs-dont-mix)、[Mayo Clinic](https://www.mayoclinic.org/healthy-lifestyle/nutrition-and-healthy-eating/expert-answers/food-and-nutrition/faq-20057918) |
| 呋喃香豆素 ＋ 部分降血壓藥（felodipine、nifedipine） | A | 高 | 確認 | 降壓效果過強，可能頭暈、低血壓、心跳加快。 | 服藥期間避免葡萄柚和柚子類，包括中秋節的文旦。 | [U.S. FDA](https://www.fda.gov/consumers/consumer-updates/grapefruit-juice-and-some-drugs-dont-mix)、[Mayo Clinic](https://www.mayoclinic.org/healthy-lifestyle/nutrition-and-healthy-eating/expert-answers/food-and-nutrition/faq-20057918) |
| 呋喃香豆素 ＋ 抗排斥藥（cyclosporine、tacrolimus） | A | 危急 | 確認 | 藥物濃度不穩定，可能造成腎毒性或排斥反應。 | 器官移植後服用抗排斥藥者，完全避免葡萄柚與柚子類。 | [U.S. FDA](https://www.fda.gov/consumers/consumer-updates/grapefruit-juice-and-some-drugs-dont-mix) |
| 酪胺 ＋ 單胺氧化酶抑制劑（MAOI） | A | 危急 | 確認 | 可能引發高血壓危象：劇烈頭痛、心悸、血壓急升，嚴重時中風。 | 服藥期間及停藥後 2 週內，避免熟成起司、臘腸、發酵豆製品、生啤酒、放置過久的剩菜。新鮮食物一般可安全食用。 | [NCBI Bookshelf](https://www.ncbi.nlm.nih.gov/books/NBK557395/)、[Mayo Clinic](https://www.mayoclinic.org/diseases-conditions/depression/expert-answers/maois/faq-20058035) |
| 維生素 K ＋ 抗凝血劑 warfarin（可化凝、華法林） | A | 高 | 確認 | 維生素 K 攝取量突然改變，會讓抗凝血效果（INR）忽高忽低：吃太多可能形成血栓，突然不吃可能出血。 | 不需要完全不吃深綠色蔬菜，重點是每天的量保持穩定。納豆含量極高，建議避免。改變飲食習慣前先告訴醫師並監測 INR。 | [NIH Office of Dietary Supplements](https://ods.od.nih.gov/factsheets/VitaminK-HealthProfessional/) |
| 鈣 ＋ 四環黴素類與氟喹諾酮類抗生素 | A | 中 | 確認 | 抗生素吸收大減，可能治療失敗。 | 牛奶、優格、加鈣豆漿、鈣片要與抗生素間隔至少 2 小時（服藥前 2 小時或服藥後 4 至 6 小時，依藥品說明）。 | [NHS Scotland Right Decisions](https://rightdecisions.scot.nhs.uk/media/2bee2jgi/tetracycline-and-fluoroquinolone-nteractions-reducing-antibiotic-treatment-failure-20230426.pdf)、[NIH Office of Dietary Supplements](https://ods.od.nih.gov/factsheets/Calcium-HealthProfessional/) |
| 咖啡 ＋ 甲狀腺素 levothyroxine（昂特欣） | B | 中 | 確認 | 甲狀腺素吸收減少，可能控制不佳。 | 空腹以白開水服藥，至少 30 至 60 分鐘後再喝咖啡或吃早餐。 | [The Journal of Clinical Psychiatry](https://www.psychiatrist.com/jcp/levothyroxine-psychiatry-issues-related-absorption) |
| 鈣 ＋ 甲狀腺素 levothyroxine（昂特欣） | A | 中 | 確認 | 甲狀腺素吸收減少。 | 鈣片、鐵劑、高鈣食物與甲狀腺素間隔約 4 小時。 | [The Journal of Clinical Psychiatry](https://www.psychiatrist.com/jcp/levothyroxine-psychiatry-issues-related-absorption)、[NIH Office of Dietary Supplements](https://ods.od.nih.gov/factsheets/Calcium-HealthProfessional/) |
| 豆漿 ＋ 甲狀腺素 levothyroxine（昂特欣） | B | 低 | 部分正確 | 大豆製品可能降低甲狀腺素吸收。 | 可以喝豆漿，但和服藥時間分開，且每天習慣保持一致，方便醫師調整劑量。 | [The Journal of Clinical Psychiatry](https://www.psychiatrist.com/jcp/levothyroxine-psychiatry-issues-related-absorption) |
| 酒精飲料 ＋ 滅滴靈 metronidazole | B | 高 | 部分正確 | 可能出現臉紅、噁心嘔吐、心悸、頭痛（類戒酒藥反應）。 | 服藥期間及停藥後至少 3 天不要喝酒，也避免含酒料理如燒酒雞、薑母鴨。 | [NIH NIAAA](https://www.niaaa.nih.gov/health-professionals-communities/core-resource-on-alcohol/alcohol-medication-interactions-potentially-dangerous-mixes)、[NIH NIAAA](https://www.niaaa.nih.gov/publications/brochures-and-fact-sheets/harmful-interactions-mixing-alcohol-with-medicines) |
| 酒精飲料 ＋ 乙醯胺酚（普拿疼） | A | 高 | 確認 | 增加肝臟損傷風險。 | 每天喝 3 杯以上酒精飲料的人，使用普拿疼前先問醫師或藥師，且不要超過每日最大劑量。 | [U.S. FDA](https://www.fda.gov/drugs/information-drug-class/acetaminophen)、[NIH NIAAA](https://www.niaaa.nih.gov/publications/brochures-and-fact-sheets/harmful-interactions-mixing-alcohol-with-medicines) |
| 酒精飲料 ＋ 安眠鎮靜藥、抗組織胺 | A | 危急 | 確認 | 過度嗜睡、呼吸抑制，嚴重時致命。 | 服用安眠藥、鎮靜劑、會想睡的感冒藥時不要喝酒。 | [NIH NIAAA](https://www.niaaa.nih.gov/publications/brochures-and-fact-sheets/harmful-interactions-mixing-alcohol-with-medicines) |
| 酒精飲料 ＋ 鬼傘素 | B | 高 | 確認 | 吃墨汁鬼傘後喝酒，會臉紅、心悸、噁心嘔吐、血壓下降。 | 不要採食野生菇類。若吃了鬼傘類菇，前後 3 天都不要喝酒。 | [Medscape eMedicine](https://www.emedicine.com/emerg/topic455.htm) |
| 酒精飲料 ＋ 咖啡因 | B | 中 | 確認 | 咖啡因掩蓋醉意，讓人誤以為清醒而喝更多，增加酒駕與意外風險。 | 不要用能量飲料或咖啡調酒，喝酒後也不要靠咖啡「醒酒」再開車。 | [U.S. CDC](https://www.cdc.gov/alcohol/about-alcohol-use/alcohol-caffeine.html) |
| 鉀 ＋ ACEI/ARB 降壓藥與保鉀利尿劑 | A | 高 | 確認 | 血鉀過高，可能心律不整。 | 一般飲食的香蕉、蔬果通常可以吃；要注意的是低鈉鹽（含氯化鉀）和鉀補充劑，腎功能不佳者尤其要先問醫師。 | [NIH Office of Dietary Supplements](https://ods.od.nih.gov/factsheets/Potassium-HealthProfessional/) |
| 茶 ＋ 非血基質鐵 | B | 低 | 確認 | 降低植物性食物中鐵的吸收。 | 缺鐵的人飯後 1 小時再喝茶或咖啡；吃富含維生素 C 的水果可以幫助鐵吸收。對一般人影響不大。 | [NIH Office of Dietary Supplements](https://ods.od.nih.gov/factsheets/Iron-HealthProfessional/) |
| 普林 ＋ 酒精飲料 | A | 中 | 確認 | 痛風患者同時大量攝取高普林食物和酒，尿酸升高，容易誘發急性痛風發作。 | 痛風或尿酸高者，吃海鮮、內臟、火鍋時不要配啤酒，並多喝水。 | [American College of Rheumatology](https://pmc.ncbi.nlm.nih.gov/articles/PMC8678356)、[American Family Physician (AAFP)](https://www.aafp.org/pubs/afp/issues/2020/1101/p533.html) |

## 二、傳統或民間說法的查證（7 筆）

| 組合 | 可信度 | 嚴重度 | 查證 | 影響 | 建議 | 出處 |
|---|---|---|---|---|---|---|
| 蝦子 ＋ 維生素 C | D | 無 | 已闢謠 | 網傳「蝦子加維他命 C 會變成砒霜」。 | 可以放心一起吃。真正要注意的是對甲殼類過敏，以及痛風患者控制份量。 | [台灣事實查核中心](https://tfc-taiwan.org.tw/?p=108824)、[衛生福利部](https://mohw.gov.tw/cp-4259-46590-1.html)、[TVBS 健康2.0](https://health.tvbs.com.tw/nutrition/338308) |
| 螃蟹 ＋ 柿子 | C | 低 | 部分正確 | 傳說螃蟹配柿子會中毒。實際上不會中毒，但大量吃澀柿（尤其空腹或配高蛋白食物）可能形成胃柿石，引起腹痛或腸阻塞。 | 柿子不要空腹吃、一次不超過 1 到 2 顆、去皮吃；吃螃蟹時不必刻意避開柿子，但別同時大量吃。胃部手術過的人要特別小心。 | [科技日報](https://www.stdaily.com/web/gdxw/2026-11/18/content_615011.html)、民間說法 |
| 菠菜 ＋ 豆腐 | D | 無 | 已闢謠 | 傳說菠菜配豆腐會得結石。 | 可以一起吃。也可以先把菠菜汆燙去掉部分草酸。腎結石病史者應整體控制草酸並攝取足夠的鈣。 | [National Kidney Foundation](https://www.kidney.org/kidney-topics/calcium-oxalate-stones)、[NIH NIDDK](https://www.niddk.nih.gov/health-information/urologic-diseases/kidney-stones/eating-diet-nutrition)、[聯合新聞網](https://udn.com/news/story/7266/9259363)、[TVBS 健康2.0](https://health.tvbs.com.tw/nutrition/338308) |
| 牛奶 ＋ 草酸 | D | 無 | 已闢謠 | 傳說牛奶配高草酸蔬菜（如菠菜、巧克力）會結石。 | 可以一起吃。 | [National Kidney Foundation](https://www.kidney.org/kidney-topics/calcium-oxalate-stones)、[NIH NIDDK](https://www.niddk.nih.gov/health-information/urologic-diseases/kidney-stones/eating-diet-nutrition) |
| 豆漿 ＋ 雞蛋 | D | 無 | 已闢謠 | 傳說豆漿配雞蛋會讓營養流失。 | 豆漿煮熟後可以放心配雞蛋，是常見的優質早餐。 | [早安健康](https://edh.tw/articles/7GDa7Yl) |
| 牛奶 ＋ 香蕉 | D | 無 | 已闢謠 | 傳說牛奶配香蕉會拉肚子或中毒。 | 可以一起吃。乳糖不耐者改用無乳糖牛奶或優格。 | [TVBS 健康2.0](https://health.tvbs.com.tw/nutrition/338308)、民間說法 |
| 柿子 ＋ 牛奶 | C | 低 | 部分正確 | 傳說柿子配牛奶會中毒；實際上不會中毒，但大量澀柿配高蛋白飲品可能增加胃柿石機會。 | 選熟透的甜柿、去皮、少量吃，就不必擔心。 | [科技日報](https://www.stdaily.com/web/gdxw/2026-11/18/content_615011.html) |

## 三、單一食物本身的風險（2 筆）

| 組合 | 可信度 | 嚴重度 | 查證 | 影響 | 建議 | 出處 |
|---|---|---|---|---|---|---|
| 生或未煮熟的紅腰豆 ＋ 植物血球凝集素 | A | 高 | 確認 | 生或沒煮熟的紅腰豆，吃幾顆就可能在 1 至 3 小時內劇烈嘔吐、腹瀉。 | 先泡水 5 小時以上，換水後大火煮沸至少 10 分鐘再慢燉。 | [U.S. FDA](https://www.fda.gov/food/chemical-contaminants-metals-pesticides-food/natural-toxins-food) |
| 發芽或變綠的馬鈴薯 ＋ 龍葵鹼 | A | 高 | 確認 | 可能噁心、嘔吐、腹痛、頭暈。 | 大面積發芽或變綠的馬鈴薯整顆丟掉；小範圍可深挖去除芽眼和綠皮。 | [衛生福利部](https://mohw.gov.tw/cp-2704-86154-1.html) |

## 四、身體狀況的飲食建議（15 筆）

| 身體狀況 | 食物或成分 | 建議 | 原因 | 怎麼吃 | 可信度 | 出處 |
|---|---|---|---|---|---|---|
| 痛風、高尿酸 | 普林 | 限量 | 普林代謝成尿酸，動物性高普林食物會增加痛風發作機會。 | 少吃內臟、小魚乾、貝類、濃肉湯與火鍋湯；蔬菜類的普林影響較小。 | A | [American College of Rheumatology](https://pmc.ncbi.nlm.nih.gov/articles/PMC8678356) |
| 痛風、高尿酸 | 酒精飲料 | 限量 | 酒精（特別是啤酒）提高尿酸。 | 限制飲酒，急性發作期間完全不喝。 | A | [American College of Rheumatology](https://pmc.ncbi.nlm.nih.gov/articles/PMC8678356) |
| 痛風、高尿酸 | 果糖 | 限量 | 高果糖糖漿飲料會增加尿酸生成。 | 少喝含糖飲料與果汁，改喝白開水。 | A | [American College of Rheumatology](https://pmc.ncbi.nlm.nih.gov/articles/PMC8678356) |
| 痛風、高尿酸 | 牛奶 | 建議多吃 | 低脂乳製品與較低的痛風風險相關。 | 可以每天適量攝取低脂牛奶或優格。 | B | [American Family Physician (AAFP)](https://www.aafp.org/pubs/afp/issues/2020/1101/p533.html) |
| 蠶豆症（G6PD 缺乏症） | 蠶豆 | 避免 | 蠶豆會造成急性溶血：臉色蒼白、茶色尿、黃疸。 | 終身避免蠶豆及蠶豆製品（蠶豆酥、部分豆瓣醬需看成分），也避免樟腦丸、紫藥水。 | A | [衛生福利部](https://mohw.gov.tw/cp-5268-69613-1.html) |
| 草酸鈣腎結石病史 | 草酸 | 限量 | 高草酸飲食會增加草酸鈣結石。 | 菠菜、巧克力、堅果適量；高草酸食物和含鈣食物一起吃，並每天喝足夠的水。 | A | [NIH NIDDK](https://www.niddk.nih.gov/health-information/urologic-diseases/kidney-stones/eating-diet-nutrition) |
| 草酸鈣腎結石病史 | 鈣 | 建議多吃 | 飲食中的鈣不足反而讓更多草酸被吸收。 | 不要刻意不吃含鈣食物，從飲食攝取足量的鈣。 | A | [NIH NIDDK](https://www.niddk.nih.gov/health-information/urologic-diseases/kidney-stones/eating-diet-nutrition) |
| 慢性腎臟病 | 鉀 | 監測 | 腎功能下降時鉀排不出去，可能高血鉀。 | 依抽血結果調整；避免低鈉鹽（代鹽）、蔬菜先汆燙去鉀，份量請與營養師討論。 | A | [NIH Office of Dietary Supplements](https://ods.od.nih.gov/factsheets/Potassium-HealthProfessional/) |
| 懷孕 | 李斯特菌 | 避免 | 孕婦感染李斯特菌的機率高，可能造成流產或新生兒感染。 | 避免未殺菌乳製品、生魚片、冷的即食肉品；熱狗與熟食加熱到冒煙再吃。 | A | [U.S. CDC](https://www.cdc.gov/listeria/risk-groups/pregnant-women.html) |
| 懷孕 | 甲基汞 | 避免 | 甲基汞會影響胎兒神經發育。 | 避免鯊魚、旗魚、劍旗魚等大型魚；鮭魚、鯖魚、秋刀魚等低汞魚每週可吃 2 至 3 份。 | A | [U.S. FDA / EPA](https://www.fda.gov/food/consumers/advice-about-eating-fish) |
| 懷孕 | 酒精飲料 | 避免 | 沒有已知的安全飲酒量，酒精可能造成胎兒酒精症候群。 | 懷孕期間完全不喝酒，含酒料理也要注意。 | A | [NIH NIAAA](https://www.niaaa.nih.gov/publications/brochures-and-fact-sheets/harmful-interactions-mixing-alcohol-with-medicines) |
| 懷孕 | 咖啡因 | 限量 | 高劑量咖啡因與胎兒體重偏低相關。 | 每天咖啡因不超過 200 毫克（約一杯中杯美式）。 | B | [American College of Obstetricians and Gynecologists](https://pubmed.ncbi.nlm.nih.gov/20664420/) |
| 缺鐵性貧血 | 維生素 C | 建議多吃 | 維生素 C 能提高植物性鐵的吸收。 | 吃深綠色蔬菜、豆類時搭配芭樂、柑橘等水果。 | A | [NIH Office of Dietary Supplements](https://ods.od.nih.gov/factsheets/Iron-HealthProfessional/) |
| 缺鐵性貧血 | 茶 | 錯開時間 | 茶的多酚會降低鐵吸收。 | 飯後 1 小時再喝茶或咖啡。 | B | [NIH Office of Dietary Supplements](https://ods.od.nih.gov/factsheets/Iron-HealthProfessional/) |
| 胃部手術後或胃排空慢 | 柿子 | 避免 | 胃部手術後的人形成胃柿石的風險較高。 | 避免大量吃柿子，尤其是澀柿和柿餅。 | B | [科技日報](https://www.stdaily.com/web/gdxw/2026-11/18/content_615011.html) |
