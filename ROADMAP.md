# 路線圖

> 本 repo 後續工作的單一真相源。做完一項，就在同一個 commit 刪掉那一列；新工作只加在這裡。
> 2027-01-01 依 `main` 的 `5669520` 核對兩個贊助目標。開工前先重查 GitHub。

## 現況

本帳號的預設贊助檔是 [FUNDING.yml](.github/FUNDING.yml)。建立時有 Ko-fi，`5669520` 加上綠界。其他 repo 沒有自訂這份檔案時會共用它。

[Windows 檢查](.github/workflows/ci.yml)在贊助檔、檢查腳本、工作流程異動時核對兩個既有目標，避免誤改、漏列或多出其他收款連結。本機執行 `pwsh -NoProfile -File tools/verify.ps1`。檢查不連線到付款網站。刻意調整目標時，先核對新收款資料，再同步更新[檢查腳本](tools/verify.ps1)的兩行預期值，順序和格式也會比對。

[先前的版本檢查](https://github.com/SanHsien/.github/actions/runs/53020572997)找不到 workflow。現在 [Dependabot](.github/dependabot.yml) 可追蹤實際用到的 checkout，仍按月執行。艦隊側以 `python -m fleet_ops audit --repo .github` 檢查。

## 近期：可以直接動手

| 項目 | 為什麼 | 驗收方式 | 建議執行者 | 證據 |
| --- | --- | --- | --- | --- |
| 無 | 沒有已知待辦；有新發現時加在這裡 | — | — | `AGENTS.md` |

## 中期：等條件成立再做

| 項目 | 觸發條件 | 驗收方式 | 建議執行者 | 證據 |
| --- | --- | --- | --- | --- |
| 新增共用社群健康檔（`SECURITY.md`、`CONTRIBUTING.md`、issue／PR 範本） | 維護者決定要讓所有沒有自己那份的 repo 套用統一的回報與貢獻說明 | 檔案內容與任何 repo 無關；在一個沒有自己那份的 repo 頁面確認預設生效；內容不含個資 | Claude Sonnet | `AGENTS.md`「硬性邊界」 |
| 出現支援語言的產品程式或依賴宣告後補對應檢查 | 新增 CodeQL 支援語言的產品程式或套件宣告檔 | `.github/dependabot.yml` 開頭對應的 `fleet-waiver` 行已刪、對應 workflow 存在，`python -m fleet_ops audit` 該欄是 `y` 而不是 `w` | Claude Sonnet | `.github/dependabot.yml`；PLAYBOOK §1 |

## 刻意不做

| 不做什麼 | 理由 | 什麼情況下重新考慮 |
| --- | --- | --- |
| 為了讓稽核變綠加裝飾用工作流程 | 只保留能攔下實際錯誤的檢查 | 見中期的檢查觸發條件 |
| 把贊助以外的 repo 專屬設定放進這個 repo | 預設檔會被所有 repo 繼承 | 不會 |

## 維護方式

做完一項，就在同一個 commit 刪那一列並更新「現況」的日期與 SHA。艦隊側用 `python -m fleet_ops audit` 檢查本檔有沒有跟上工作。
