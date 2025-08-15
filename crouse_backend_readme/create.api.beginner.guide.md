# 建立 API 端點：初學者教學版

## 🧱 第一步：建立儲存庫（Repository）

> 你可以把 repository 想像成放程式碼的資料夾或倉庫。這是整個專案的起點。

- 實作教學請參考：[create.repository.prompt.md](./create.repository.prompt.md)
- 技術說明：使用 Git 建立一個新的 GitHub repository，搭配初始化專案結構（像是 `src/`、`test/` 資料夾）

---

## ⚙️ 第二步：建立 Service 與 Controller

> Controller 負責接收前端發來的請求，Service 則負責處理背後的商業邏輯。

- 實作教學請參考：[create.service.prompt.md](./create.service.prompt.md)
- 技術說明：
  - Controller 通常會定義路由（如 `/api/users`）
  - Service 是一個類別，裡面有處理資料庫、計算邏輯等功能

📌 常見語法（以 Spring Boot 為例）：
```java
@RestController
@RequestMapping("/api/users")
public class UserController {
    private final UserService userService;

    public UserController(UserService userService) {
        this.userService = userService;
    }

    @GetMapping("/{id}")
    public ResponseEntity<User> getUserById(@PathVariable Long id) {
        return ResponseEntity.ok(userService.findById(id));
    }
}
```

---

## 🧪 第三步：建立單元測試（Unit Test）

> 單元測試可以幫助我們在修改程式時快速知道哪裡壞掉了。

- 實作教學請參考：[create.unittest.prompt.md](./create.unittest.prompt.md)
- 技術說明：
  - 使用 JUnit 搭配 Mockito 或 Spring Boot Test 進行測試
  - 實作 Service 的測試最基本，之後可以擴充測 Controller、Repository

📌 常見語法：
```java
@SpringBootTest
class UserServiceTest {

    @Autowired
    private UserService userService;

    @Test
    void testFindById() {
        User user = userService.findById(1L);
        assertNotNull(user);
    }
}
```

---

## ✅ 學完後你能做什麼？

- 自己建立 API 路由（GET/POST/PUT/DELETE）
- 建立一個服務邏輯（Service）來回應請求
- 寫測試確保功能正常
- 根據不同需求調整 endpoint 與 service 行為

---
