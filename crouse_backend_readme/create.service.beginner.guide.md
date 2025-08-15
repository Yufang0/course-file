# Java Service 與 Controller 建立教學（初學者版）
`.github/prompts/create.service.prompt.md` 的所有內容

---

## 🎯 為什麼需要 Service 和 Controller？

- `Repository`：操作資料庫（查詢、新增、刪除等），低階資料操作。
- `Service`：處理邏輯（欄位補值、格式轉換、例外處理等）
- `Controller`：接收前端 API 請求，把資料傳進 Service，然後把結果回傳

這三層可以讓程式碼結構更清楚、模組分離、方便測試與維護。

---

## 🪜 Step 1：建立 Service Interface

定義這個 Service 要提供哪些功能，還沒實作，但先決定「介面」長怎樣。

### ✅ 需包含的功能：

- `findAll()`：查全部資料
- `findById(Integer id)`：查單一筆資料
- `create(EntityVo)`：新增資料
- `update(Integer id, EntityVo)`：更新資料
- `delete(Integer id)`：刪除資料
- `findByPage(EntityVo)`：分頁查詢（查多筆但有限制條件）

### 📘 範例：
```java
@Service
public interface DepartmentService {
    List<DepartmentDto> findAll(); //查全部資料
    Optional<DepartmentDto> findById(Integer id); //查單一筆資料
    DepartmentDto create(DepartmentVo department); //新增資料
    DepartmentDto update(Integer id, DepartmentVo department); //更新資料
    void delete(Integer id); //刪除資料
    List<DepartmentDto> findByPage(DepartmentVo vo); //分頁查詢
}
```
．@Service：這是一個「服務元件」，讓 Spring 自動管理
．Dto 是回傳用資料（給前端看的）
．Vo 是接收用資料（前端送進來的）
．Optional<...> 代表資料可能有，也可能查不到（避免 null）

---

## 🪜 Step 2：建立 Service 實作類別

這部分會真正「實作」上面那些功能，讓 Service 能執行工作。

### 📘 建構子注入範例：
```java
@Service
@Slf4j
public class DepartmentServiceImpl implements DepartmentService {

    private final DepartmentRepository departmentRepository;

    @Autowired
    public DepartmentServiceImpl(DepartmentRepository departmentRepository) {
        this.departmentRepository = departmentRepository;
    }
    //我們把資料層（Repository）傳進來，讓這個服務層可以用它來查資料、存資料。

    ...
}
```
．@Service：這個類別會被 Spring 當成服務元件
．@Slf4j：可以直接用 log.info(...) 記錄日誌
．implements DepartmentService：代表這是實作剛剛那個 interface 的類別

### 🧠 為什麼用建構子注入？
- 更安全，不會漏掉
- 測試時可替換
- 沒有隱藏的相依關係

---

## 📌 `create(...)` 範例解析

```java
public DepartmentDto create(DepartmentVo department) {
    department.setCreateTime(LocalDateTime.now());  // 設定建立時間
    if (department.getIsActive() == null) {
        department.setIsActive(true); // 如果沒有設定是否啟用，預設為 true
    }

    Department entity = EntityDtoConverter.convert(department, Department.class); // 將 Vo 轉成 Entity
    Department saved = departmentRepository.save(entity); // 存進資料庫
    return EntityDtoConverter.convert(saved, DepartmentDto. class);// 將 Entity 轉成 Dto 回傳
}
```

- 使用者輸入 → Vo
- 轉成資料庫用的格式 → Entity
- 存進資料庫
- 轉回回傳用格式 → Dto

---

## 📌 `update(...)` 範例解析

```java
public DepartmentDto update(Integer id, DepartmentVo vo) {
    return departmentRepository.findById(id).map(existing -> {
        // 把 vo 的資料蓋進 existing
        // 找到資料後，更新欄位
        existing.setDeptName(vo.getDeptName());
        existing.setUpdateTime(LocalDateTime.now());
        return EntityDtoConverter.convert(departmentRepository.save(existing), DepartmentDto.class);
    }).orElseThrow(() -> new DepartmentNotFoundException(id));
}
```

- 查資料 → 找到 → 修改 → 存回 → 回傳
- 找不到 → 丟出例外錯誤

---

## 🪜 Step 3：建立 Controller 類別

Controller 是讓前端（或使用者）可以透過 HTTP 請求呼叫後端功能的地方。

### 📘 基本結構：
```java
@RestController //這是一個 REST API 控制器
@RequestMapping("/api/departments") //這整個 class 的基礎網址
public class DepartmentController {

    private final DepartmentService departmentService;

    @Autowired
    public DepartmentController(DepartmentService departmentService) {
        this.departmentService = departmentService;
    }

    @GetMapping //對應 HTTP 的 GET 方法
    public ResponseEntity<ApiResponse<List<DepartmentDto>>> findAll() {
        List<DepartmentDto> departments = departmentService.findAll();
        return ResponseEntity.ok(ApiResponse.success(departments));
    }
}
```
．@PostMapping：對應 HTTP 的 POST 方法
．@RequestBody：接受 JSON 格式的請求資料
．@PathVariable：從 URL 拿路徑變數 /find/{id}
．ResponseEntity <ApiResponse<...>>：回應包裝格式（讓回傳資料有狀態碼與訊息）

．@PostMapping 搭配 @RequestBody DepartmentVo
．先呼叫 service 的 findById(...) 確認資料存在
．再呼叫更新、刪除、分頁查詢等方法

---

## 📌 小技巧補充
### 什麼是 EntityDtoConverter

這通常是你自訂的一個工具類，幫你：
．把 Vo 轉成 Entity
．把 Entity 轉成 Dto
讓程式更乾淨、更容易維護。

---

## ✅ 常見問題補充解釋

### ❓ 什麼是 `findByPage(vo)` 分頁查詢？

> 大量資料（例如 1000 筆）不能一次全部查出來，所以使用「分頁」方式查詢。

📘 假設你要查第 2 頁，每頁 10 筆：
```json
{
  "page": 2,
  "size": 10,
  "dept_name": "研發部"
}
```

SQL 會長這樣：
```sql
SELECT * FROM department WHERE dept_name = '研發部' LIMIT 10 OFFSET 10;
```

---

### ❓ 什麼是「建構子注入」？

```java
public DepartmentServiceImpl(DepartmentRepository departmentRepository) {
    this.departmentRepository = departmentRepository;
}
```

- 使用建構子注入，比欄位上 `@Autowired` 更好
- 比較安全、清楚、方便測試、強制一定要傳進來、更符合物件導向的原則
- 「依賴注入（Dependency Injection）」是 Spring 幫你自動把需要的東西（像是 Repository）塞進來用。
- 「建構子注入（Constructor-based）」就是用建構子的方式來注入依賴，比起 @Autowired 在欄位上，更安全、好測試。

---

### ❓ `ResponseEntity<ApiResponse<...>>` 是什麼？

這是統一格式的 API 回傳封裝方式，能讓前端一致處理成功或錯誤。

📘 成功回傳：
```json
{
  "success": true,
  "message": "OK",
  "data": {
    "dept_id": 1,
    "dept_name": "人資部"
  }
}
```

📘 錯誤回傳：
```json
{
  "success": false,
  "message": "Department not found",
  "data": null
}
```

🧱 ApiResponse 是你自己寫的包裝類：
```java
public class ApiResponse<T> {
    private boolean success;
    private String message;
    private T data;

    public static <T> ApiResponse<T> success(T data) {
        return new ApiResponse<>(true, "OK", data);
    }

    public static <T> ApiResponse<T> error(String message) {
        return new ApiResponse<>(false, message, null);
    }
}
```

---

## ✅ 學會這份教學後你可以：

- 寫出對應 Entity 的 CRUD 服務
- 清楚分工 Service 與 Controller 的角色
- 實作日誌、錯誤處理、欄位預設值補全等邏輯
- 建立良好的 API 回傳格式與資料轉換架構

---