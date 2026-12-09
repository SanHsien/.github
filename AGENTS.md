# AGENTS.md

接手這個 repo 的 agent 先讀這裡，再讀 [`ROADMAP.md`](ROADMAP.md)。

## 這個 repo 是什麼

`SanHsien` 帳號的 **`.github` 預設檔 repo**（public）：放在這裡的社群健康檔（例如 `CONTRIBUTING`、
`SECURITY`、issue／PR 範本）與 `.github/FUNDING.yml`，會成為 `SanHsien` 底下**沒有自己那份**的所有
repo 的預設。所以改這裡的檔案＝同時改所有 repo 的預設，動手前先想影響面。

目前內容只有 `README.md` 與 `.github/FUNDING.yml`（Ko-fi 贊助設定）。使用繁體中文溝通。

## 硬性邊界

- **不放任何與特定 repo 綁死的內容**：這裡的檔案會被所有 repo 繼承。
- **不放個資、憑證、私有 repo 名稱。** 這是 public repo，且預設檔會顯示在每個 repo 的頁面上。
- **不為了讓稽核變綠加裝飾用 workflow。** 這個 repo 沒有程式碼可測、沒有依賴可掃；`dependabot`
  以外的 `ci`、`codeql`、`freshness` 都是 `.github/dependabot.yml` 開頭的 `fleet-waiver`（理由必填）。
  日後出現可驗證的東西（腳本、`workflow-templates/`、有格式要求的檔案）才加對應檢查並移除該行 waiver。
- **之後要做什麼，只寫在 [`ROADMAP.md`](ROADMAP.md)。** 完成或新增工作時在同一個 commit 更新它。
- 專案指令檔只放 `AGENTS.md`，不建 `CLAUDE.md`、`GEMINI.md`。

## 動手前後

1. 在 `main` 上做，不開分支、不開 PR（維護者的個人開發慣例）；push 前先 fetch 確認遠端沒有新提交。
2. 只 push 到 `SanHsien/.github`。
3. 新增或修改預設檔後，開一個**沒有自己那份**的 repo 頁面確認預設真的生效（GitHub 的預設檔只在 repo 沒有同名檔時才套用）。
4. 艦隊側檢查：`python -m fleet_ops audit`（在 `repo-fleet-ops`），本 repo 應沒有缺口，只有已寫理由的 `w`。
