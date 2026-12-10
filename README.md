# Muse 新手必備 Skill 配置 / Muse Starter Skills

> 剛開始用 Muse，先裝這 12 個就夠了。12 skills that cover 90% of a beginner's needs.
>
> 中文在前，英文在後。Chinese first, English below.
> 英文純文字版：[README_EN.md](README_EN.md) ｜ 詳細清單：[SKILLS.md](SKILLS.md)

---

## 這是什麼 / What is this

這是一份實戰整理出來的 Muse skill 清單：不是把 28 個 skill 全倒出來，而是挑出新手真正會用到的 12 個，分成必裝、推薦、進階三級。

This is a battle-tested starter pack for Muse: not all 28 skills we installed, but the 12 a beginner will actually use — tiered as Essential / Recommended / Advanced.

**三條選 skill 的原則 / Three rules behind the picks：**

1. **先規章，後動手** — 寫專案、跑模型、送出東西前，先對官方規格，不要用猜的。
2. **失敗要留規則** — 修好表面不算完，同類錯誤要變成檢查清單。
3. **宣稱要查證** — 貼文、優惠、職缺、開源專案，先讀原文再決定。

---

## 快速開始 / Quick start

```bash
git clone https://github.com/<你的帳號>/muse-starter-skills.git
cd muse-starter-skills
bash install.sh
```

`install.sh` 會做兩件事：

1. 把本 repo 自帶的 3 個自寫 skill（`spec-first`、`self-correct`、`claim-check`）複製到 `~/workspace/custom-skills/`。
2. 從原作者 repo 拉第三方 skill（見 [SKILLS.md](SKILLS.md) 的來源欄），不改原作者、不改授權。

手動安裝也可以：把 `skills/<名稱>/` 整個資料夾複製到 `~/workspace/custom-skills/<名稱>/`，再用 `muse.skill_search` 確認找得到。

Manual install also works: copy `skills/<name>/` into `~/workspace/custom-skills/<name>/`, then verify with `muse.skill_search`.

> 注意：第三方 skill 的授權以原作者 repo 為準，安裝前請先看一眼授權檔。Always check the upstream license before installing a third-party skill.

---

## 清單一覽 / At a glance

| 級別 Tier | Skill | 一句話 / In one line |
|---|---|---|
| 必裝 Essential | spec-first | 動手前先查官方規章，不用猜 |
| 必裝 Essential | self-correct | 失敗時建規則，不只修表面 |
| 必裝 Essential | claim-check | 貼文／優惠／專案七步查證 |
| 必裝 Essential | frontend-design | 做 UI 不像 AI 模板味 |
| 必裝 Essential | humanizer | 去掉 AI 寫作味，不改原意 |
| 必裝 Essential | caveman | 簡短回覆，技術事實一個不漏 |
| 推薦 Recommended | pdf | PDF 讀、合併、拆分、填表、OCR |
| 推薦 Recommended | last30days | 查最近 30 天社群與網路真實討論 |
| 推薦 Recommended | better-interface | 跨領域介面總審查 |
| 推薦 Recommended | better-typography | 字體、行距、換行實測派 |
| 進階 Advanced | better-colors | 色板、token、對比度實測 |
| 進階 Advanced | upskill | 從你的使用紀錄反推該裝什麼 |

完整表格（用途／來源／授權／適合誰）見 [SKILLS.md](SKILLS.md)。

---

## 不收錄的東西 / What is NOT included

以下 skill 是個人流程、帳號或排程，**刻意不公開**：

- `makefun`、`flow-ops`、`trigger-ops`、`memory-curator` — 內含個人流程、帳號、排程與路徑。
- 其他未列出的 skill — 不是不好，是新手第一週用不到；需要時再從原作者 repo 補裝。

Excluded on purpose: personal workflows, accounts and schedules (`makefun`, `flow-ops`, `trigger-ops`, `memory-curator`), and anything a beginner won't need in week one.

---

## 授權 / License

- 本 repo 自寫內容（`skills/spec-first`、`skills/self-correct`、`skills/claim-check`、README）：MIT，見 [LICENSE](LICENSE)。
- 第三方 skill：授權歸原作者，`install.sh` 只從原 repo 拉取，不重新授權。Third-party skills keep their upstream licenses; `install.sh` only fetches them from their original repos.

---

## English version

### What is this

A battle-tested starter pack for Muse: the 12 skills a beginner will actually use, tiered as Essential / Recommended / Advanced — picked from 28 installed skills after a month of daily use.

### Three rules behind the picks

1. **Spec first, then build** — check the official spec before writing code, running a model or submitting anything. Never guess.
2. **Failures become rules** — fixing the surface is not done; turn the same class of error into a checklist.
3. **Verify claims** — posts, offers, jobs and open-source projects: read the original source before deciding.

### Quick start

```bash
git clone https://github.com/<your-account>/muse-starter-skills.git
cd muse-starter-skills
bash install.sh
```

`install.sh` copies the 3 bundled original skills (`spec-first`, `self-correct`, `claim-check`) into `~/workspace/custom-skills/`, then fetches third-party skills from their original repos (see [SKILLS.md](SKILLS.md)). Check each upstream license before installing.

### At a glance

| Tier | Skill | In one line |
|---|---|---|
| Essential | spec-first | Check the official spec before building; never guess |
| Essential | self-correct | Turn failures into rules, don't just patch the surface |
| Essential | claim-check | 7-step verification for posts, offers and projects |
| Essential | frontend-design | UI that doesn't look like an AI template |
| Essential | humanizer | Remove AI writing tells without changing meaning |
| Essential | caveman | Terse replies; every technical fact kept |
| Recommended | pdf | Read, merge, split, fill, OCR PDFs |
| Recommended | last30days | What people actually said in the last 30 days |
| Recommended | better-interface | Cross-discipline interface review |
| Recommended | better-typography | Type scale, spacing and wrapping, measured not preferred |
| Advanced | better-colors | Palettes, tokens and contrast, measured |
| Advanced | upskill | Proposes the skills your own history says you need |

### Not included

Personal workflows, accounts and schedules (`makefun`, `flow-ops`, `trigger-ops`, `memory-curator`) are excluded on purpose. The rest are left out because a beginner won't need them in week one — install from the upstream repo when you do.

### License

Original content in this repo is MIT (see [LICENSE](LICENSE)). Third-party skills keep their upstream licenses.
