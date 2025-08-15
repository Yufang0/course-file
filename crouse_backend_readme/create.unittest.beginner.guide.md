
# Java Unit Test 初學者教學（含 Repository / Service / Controller）
`.github/prompts/create.unittest.prompt.md`

---

## 🧪 什麼是 Unit Test？為什麼要寫？

### ✅ 定義：
Unit Test（單元測試）是一種「自動化測試」，用來測試你的程式碼中最小的單元（通常是一個方法或函式）。

### ✅ 好處：
- 🛡️ 保證功能正確
- 🔄 程式碼重構或修改時更安心
- 👥 團隊合作時減少彼此破壞功能
- 🐛 減少 Bug 發生率

---

## 🔍 Step 0：撰寫測試前，先分析要測的程式

- ✅ 有哪些方法？（例如 findAll, save, findById...）
- ✅ 每個方法需要什麼參數？
- ✅ 要測「成功」還是「失敗」情境？
- ✅ 有沒有用到其他類別（例如 Repository）？ → 那就要「mock」

---

## 🧱 Step 1：Repository 測試（資料存取層）

### ✅ 使用技巧：
- `@DataJpaTest`：只啟動 Repository 相關的 Spring 組件，速度快、專注。
- 用 `@DataJpaTest` 搭配 H2 資料庫，快速測試 Repository
- 對 `findById()`, `save()`, `deleteById()`, `findByPage()` 等方法進行測試
- 驗證實際資料有成功存取

---

## ⚙️ Step 2：Service 測試（商業邏輯層）

### ✅ 使用工具：
- 使用 `@ExtendWith(MockitoExtension.class)` + `@Mock`, `@InjectMocks`
- 假裝 Repository 回傳特定資料（mock）
- 專心測你自己寫的邏輯

### ✅ 測試內容：
- `findAll()`, `findById()`, `save()`, `update()`, `deleteById()` 等方法
- 「查得到」與「查不到」的情境都要測
- 只要改邏輯就加新測試，不要動舊測試
- Repository 是 mock 出來的：你不是真的連資料庫，而是假裝它有回傳結果

### ✅ 測試案例解釋：
`testFindAll()`
```java
when(departmentRepository.findAll()).thenReturn(Arrays.asList(department)); //模擬 Repository 回傳一筆資料
List<Department> result = departmentService.findAll(); //呼叫 Service 的 findAll 方法
assertEquals(1, result.size()); //驗證結果大小
```
．模擬 Repository 回傳一筆資料
．測試 Service 能不能正確取得那筆資料

`testFindById_NotFound()`
```java
when(departmentRepository.findById(999)).thenReturn(Optional.empty()); //模擬查不到資料的情況
Optional<Department> result = departmentService.findById(999); //呼叫 Service 的 findById 方法
assertFalse(result.isPresent()); //驗證結果是空的
```
．模擬查不到資料的情況
．測試 Service 能不能正確處理「查不到」的情況

---

## 🌐 Step 3：Controller 測試（API 層）

### ✅ 使用工具：
- 使用 `@WebMvcTest` 只啟動 Controller（快速）
- 使用 `MockMvc` 模擬 HTTP 請求（GET/POST/PUT/DELETE）
- 測試整個 API 路由是否正確回應（包含 status、json 結構）

### ✅ 測試內容：
- `/api/departments` → `findAll()`
- `/api/departments/{id}` → `findById(id)`
- `POST`, `PUT`, `DELETE` 各自對應對應 Service 的行為
- 檢查 HTTP 狀態碼是否正確（例如 200、404）
- 驗證回傳的 JSON 格式與內容

`testFindAll()`
```java
mockMvc.perform(get("/api/departments")) //模擬 GET 請求到 /api/departments
       .andExpect(status().isOk()) //驗證回應狀態碼是 200 OK
       .andExpect(jsonPath("$.data").isArray()) //驗證回傳資料是陣列
       .andExpect(jsonPath("$.data[0].deptName").value("HR")); //驗證第一筆資料的 deptName 是 "HR"
```
．模擬 GET 請求到 `/api/departments`
．驗證：回傳成功（200）、結果是一個陣列、陣列第一筆是「HR」

`testFindById_NotFound()`
```java
when(departmentService.findById(999)).thenReturn(Optional.empty()); //模擬 Service 查不到資料
mockMvc.perform(get("/api/departments/999"))
       .andExpect(status().isNotFound()); //驗證回應狀態碼是 404 Not Found
```
．模擬查不到東西的狀況
．驗證：當查不到時，回傳 404 Not Found

---

## ✅ 測試最佳實踐 Checklist

| 原則 | 說明 |
|------|------|
| **測成功也測失敗** | 不只要測「正常時」，也要測「錯誤時」|
| **mock 所有外部依賴** | 不測資料庫、不測第三方，只測你自己的邏輯 |
| **命名清楚** | 例：`testFindById_Found()` 而不是 `test1()` |
| **舊測試不要亂動** | 加新功能就加新測試，不要改別人寫的舊測試 |
| **測自己寫的邏輯** | 不測 Spring/JPA 內建功能 |
| **測試覆蓋率** | 目標 80% 以上，確保大部分邏輯都有測到 |
| **使用工具** | JUnit + Mockito + Spring Test |
| **善用測試工具** | 使用 `@DataJpaTest`、`@WebMvcTest` 讓測試跑得更快更專注 |

---

## 📊 什麼是 80% Code Coverage？

Code Coverage = 測試有執行到你寫的程式碼的百分比

| 覆蓋率 | 意義 |
|--------|------|
| 50% 以下 | 太低，測不夠 |
| 70%～90% | 好的範圍（多數公司要求 80%） |
| 100% | 不代表完美，只是「有跑到」而已 |

🧠 補充：不是愈高愈好，要測到「有意義的邏輯」

---

## 🧠 初學者常見問題補充

### ❓@Mock vs @InjectMocks 是什麼？

```java
@Mock
private DepartmentRepository repository;

@InjectMocks
private DepartmentServiceImpl service;
```

- `@Mock`：創造假的 repository
- `@InjectMocks`：把這些假物件注入到要測試的主角裡（service）

---

### ❓MockMvc 是什麼？

- 用來模擬 HTTP 請求（像真的去 call API）
- 可以驗證 URL、參數、HTTP 狀態、回傳 JSON

---

### ❓我可以只測 Service，不測 Repository 嗎？

可以，因為：
- Repository 大多是 JPA 自動提供的
- 重點是你自己在 Service 裡的邏輯正不正確

---

## ✅ 學完這段你可以：

- 寫出 Repository / Service / Controller 的單元測試
- 測試成功與失敗情境
- 看懂 Mock / InjectMocks / MockMvc 的用法
- 用 IntelliJ 或 JaCoCo 跑出 Coverage 報告

---

📘 延伸建議：
- 使用 H2 資料庫做 Repository 測試
- 用 `@WebMvcTest + MockMvc` 來測 API 路由
- 用 `Mockito.when().thenReturn()` 模擬外部依賴
