# 路線圖

> 本 repo 後續工作的單一真相源。做完一項，就在同一個 commit 刪掉那一列；新工作只加在這裡。
> 現況段是 2026-12-09 依 `main` `a71e5bb` 的快照，開工前先重查 GitHub。

## 現況

`SanHsien` 帳號的 `.github` 預設檔 repo，建立於 2026-11-29（首個提交 `cb633a6`）。目前只有 `README.md`、`.github/FUNDING.yml`（`ko_fi: SanHsien`）與 2026-12-09 補上的 `AGENTS.md`、本檔、`.github/dependabot.yml`，沒有程式碼、依賴宣告或 workflow。

艦隊標準的處置（2026-12-09）：`dependabot` 有檔（github-actions，目前沒有 workflow 可掃，留著讓日後新增的 workflow 自動被涵蓋）；`ci`、`codeql`、`freshness` 沒有東西可測、可掃、可比對，以 `fleet-waiver` 豁免；`multi-commit` 也豁免（建立於一次性歷史壓縮之後，不該再壓）。四條理由都寫在 `.github/dependabot.yml` 開頭。怎麼查：`python -m fleet_ops audit`（在 `repo-fleet-ops`）。

## 近期：可以直接動手

| 項目 | 為什麼 | 驗收方式 | 建議執行者 | 證據 |
| --- | --- | --- | --- | --- |
| 無 | 沒有已知待辦；有新發現時加在這裡 | — | — | `AGENTS.md` |

## 中期：等條件成立再做

| 項目 | 觸發條件 | 驗收方式 | 建議執行者 | 證據 |
| --- | --- | --- | --- | --- |
| 新增共用社群健康檔（`SECURITY.md`、`CONTRIBUTING.md`、issue／PR 範本） | 維護者決定要讓所有沒有自己那份的 repo 套用統一的回報與貢獻說明 | 檔案內容與任何 repo 無關；在一個沒有自己那份的 repo 頁面確認預設生效；內容不含個資 | Claude Sonnet | `AGENTS.md`「硬性邊界」 |
| 出現可驗證的內容就補對應檢查並移除 waiver | repo 內出現腳本、`workflow-templates/`、依賴宣告，或有格式要求的檔案 | `.github/dependabot.yml` 開頭對應的 `fleet-waiver` 行已刪、對應 workflow 存在，`python -m fleet_ops audit` 該欄是 `y` 而不是 `w` | Claude Sonnet | `.github/dependabot.yml`；PLAYBOOK §1 |

## 刻意不做

| 不做什麼 | 理由 | 什麼情況下重新考慮 |
| --- | --- | --- |
| 為了讓稽核變綠加裝飾用 CI／CodeQL／freshness workflow | 沒有程式碼與依賴可掃，加了不是保護（repo-fleet-ops `AGENTS.md`「不要做的事」） | 見中期「出現可驗證的內容」 |
| 把贊助以外的 repo 專屬設定放進這個 repo | 預設檔會被所有 repo 繼承 | 不會 |

## 維護方式

做完一項，就在同一個 commit 刪那一列並更新「現況」的日期與 SHA。艦隊側用 `python -m fleet_ops audit` 檢查本檔有沒有跟上工作。
