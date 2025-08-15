
# Java 專案單元測試與覆蓋率報告教學（初學者版）
`.github/prompts/create.unittest.prompt.md`

---

## 🎯 你要達成的目標是？

> ✅ 把整個 Spring Boot 專案的測試都跑一次，產生「測試結果」和「程式碼覆蓋率」報告，幫助你看懂哪些功能通過、哪些有錯、哪些還沒被測到。

---

## 🪜 執行步驟一覽

### ✅ Step 1：執行所有測試 JUnit 

```bash
mvn clean verify
```

- `clean`：刪除上次的執行結果
- `verify`：執行所有測試並產生報告
- 不管測試有沒有失敗，都會繼續產生完整報告
- 所有 Service / Controller / Repository 的測試類都會被跑一遍

---

### ✅ Step 2：報告會產生在哪裡？

| 資料夾 | 說明 |
|--------|------|
| `target/surefire-reports/` | 存放測試結果（通過/失敗） |
| `target/site/jacoco/index.html` | 顯示每段程式碼的覆蓋率報告（可點進去看） |

---

### ✅ Step 3：整理測試結果

要看懂這些內容：
- 📊 測試總數量
- ✅ 成功、❌ 失敗、⏭️ 跳過數量
- 🕒 每個測試花費時間
- ❌ 失敗的測試名稱、錯誤訊息、例外堆疊
- 🛠️ 建議修正方式與優先級

---

### ✅ Step 4：分析程式碼覆蓋率（Coverage）

- 整體覆蓋率百分比（例如 82.3%）
- 各個 class、package 的覆蓋率
- ⚠️ 找出低於 70% 的類別或方法

---

### ✅ Step 5：產出 Markdown 測試報告（自動化總結）

範例摘要格式如下：

```markdown
## 測試總結

| 類別                  | 測試數 | 通過 | 失敗 | 跳過 | 平均時間 |
|-----------------------|--------|------|------|------|----------|
| UserServiceTest        | 5      | 5    | 0    | 0    | 0.04s     |
| LoginControllerTest    | 4      | 3    | 1 ❌ | 0    | 0.03s     |

## 失敗測試
- `LoginControllerTest.testInvalidLogin`  
  - ❌ `Expected 401 but got 200`  
  - 💡 檢查 token 驗證邏輯

## 覆蓋率統計

| 類別                   | 覆蓋率   |
|------------------------|----------|
| UserService            | ✅ 94.2% |
| AdminService           | ⚠️ 63.1% |
| LoginController        | ❌ 40.3% |
```

## 建議
- `AdminService` 加測 edge case
- `LoginController` 未測驗失敗路徑（如空密碼）

---

## 🧰 技術補充知識區

### ❓ pom.xml 是什麼？它用來幹嘛？

- `pom.xml` 是 Maven 專案的設定檔，管理：
  - 依賴（你要用哪些程式庫）
  - 插件（你要用哪些工具來編譯、打包、測試）
  - plugin（你要怎麼打包、測試）
  - 執行流程（build/test/deploy）

就像是一份「建造說明書」。

---

### ❓ `<reportsDirectory>` 是什麼？

這是 Maven 的 `<plugin>` 設定中的一個參數。

✅ 它的用途是自訂測試報告的輸出位置。

```xml
<reportsDirectory>${project.build.directory}/test-report</reportsDirectory>
```

📁 預設是輸出在：
```
target/surefire-reports/
```

📁 改成你想要的就能變成：
```
target/test-report/
```

好處：
- 更整齊
- 與 CI/CD 工具整合
- 更容易壓縮或移動

---

## 📊 什麼是 80% Code Coverage？

### ✅ 定義：
「你寫的測試，有覆蓋到你整體程式碼的幾%」

✅ 80% 意思是：
> 你的程式碼裡，有 80% 的部分在測試執行時**有被跑到**

### 🧠 覆蓋率不是愈高愈好：
| 覆蓋率 | 解釋 |
|--------|------|
| < 60%  | 測試太少，有風險 |
| 70～90% | 多數公司會要求的範圍 |
| 100%   | 表面漂亮但不等於沒問題，有些邊角沒必要測 |

---

## ✅ 學完這份教學你能做到什麼？

| 能力 | ✅ |
|------|----|
| 跑全部測試 | `mvn clean verify` |
| 找到測試報告資料夾 | Surefire + JaCoCo |
| 分析測試成功與失敗 | 可找出失敗案例 |
| 查哪段程式沒被測到 | 可看到 class/method 覆蓋率 |
| 自訂報告儲存位置 | 用 `<reportsDirectory>` |
| 瞭解什麼是 code coverage | 可判斷哪些程式該補測 |

---

如需協助設定 `pom.xml`、測試報告格式化，或想看實際報告畫面（HTML or markdown），我可以立即幫你產生 🙌
