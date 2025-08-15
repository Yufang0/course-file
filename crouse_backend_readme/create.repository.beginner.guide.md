# Java Entity 與 Repository 建立教學（初學者版）

## 🎯 教學目標
如何從一個 SQL 資料表的設計，建立出對應的 Java Entity 類別與 Repository 結構，讓你的 Spring Boot 應用程式可以方便地與資料庫互動。

---

## 🧱 Step 1：請求 Table Schema（資料表結構）

在開始前，你需要一份 SQL 的資料表定義。你可以請使用者提供像這樣的 schema：

```sql
CREATE TABLE department (
  dept_id INT PRIMARY KEY AUTO_INCREMENT,
  dept_name VARCHAR(100) NOT NULL,
  is_active BOOLEAN NOT NULL,
  create_time DATETIME NOT NULL,
  update_time DATETIME
);
```
提出例如：有哪些欄位（如 `id`、`name`）、欄位型別（如 `INT`、`VARCHAR`）、是否可以為空（NOT NULL）等等。

---

## 🧩 Step 2：建立 Java Entity 類別

Entity 是對應資料庫中每一張表格的類別。你需要做以下幾件事：

### ✅ Checklist：

- 使用 `@Entity`, `@Table(name = "...")` 標註這是資料庫表格
- 主鍵使用 `@Id`, `@GeneratedValue(...)` ，型別用 `Integer`
- 所有欄位使用 `@Column(...)`
- 時間欄位使用 `Instant` 或 `LocalDateTime`
- 加入 Lombok 註解：`@Data`, `@Builder`, `@NoArgsConstructor`, `@AllArgsConstructor`
- 實作 `Serializable` 介面（好處：可以把物件存起來或跨網路傳送）
- 禁止使用 `@ManyToOne`, `@OneToMany`（初期簡化，不建立表間關聯）

### 📌 範例程式碼：

```java
@Entity //這個類別是對應到資料庫中的「資料表」。
@Table(name = "department") //明確指定資料表叫做 department，防止自動對應錯誤。
@Data //Lombok 提供的注解，會自動幫你加上 getter/setter、toString()、equals()、hashCode() 方法。
@Builder //可以用 `.builder()` 語法建立物件。
@NoArgsConstructor //產生一個無參數的建構子。
@AllArgsConstructor //產生一個包含所有欄位參數的建構子。

//讓物件可以被序列化（如傳輸或寫入檔案時會用到）。
public class Department implements Serializable {

    @Id //這是主鍵欄位（Primary Key）。
    @GeneratedValue(strategy = GenerationType.IDENTITY) //這個欄位會自動產生值（對應 MySQL 的 AUTO_INCREMENT）。
    @Column(name = "dept_id") //對應資料表中的 `dept_id` 欄位。
    private Integer deptId; //使用 Integer 而非 int，因為 Integer 可為 null（有助於資料庫操作）。

    //`nullable = false`：不能為空（對應資料表的 NOT NULL）。
    //`length = 100`：最多 100 字元。
    //`String deptName`：部門名稱。
    @Column(name = "dept_name", nullable = false, length = 100)
    private String deptName;

    //對應資料表的布林欄位。表示這個部門是否啟用。
    @Column(name = "is_active", nullable = false)
    private Boolean isActive;

    //`Instant`：Java 中的時間型別（更精確的是 UTC 時間）。
    //`nullable = false`：建立時間一定要有。
    //`updatable = false`：這個值不能被更新（只能建立時設定一次）。
    @Column(name = "create_time", nullable = false, updatable = false)
    private Instant createTime;

    //這是最後一次更新時間，可為 `null`。
    //每次修改資料時可以自動更新這個欄位。
    @Column(name = "update_time")
    private Instant updateTime;
}
```

---

## 📁 Step 3：建立 Repository 架構

你需要建立三個檔案：

1. `DepartmentRepositoryCustom.java`：放自訂查詢方法的介面
2. `DepartmentRepositoryImpl.java`：實作這些方法的類別
3. `DepartmentRepository.java`：整合 Spring JPA 和你的自訂功能

### 🧩 Custom Interface：
自訂方法放這裡，還沒實作，只是定義。

```java
public interface DepartmentRepositoryCustom {
    List<DepartmentDto> findByPage(DepartmentVo vo, PageBean pageBean);
}
```
．`DepartmentRepositoryCustom` 是自訂查詢的地方。
．`findByPage(...)` 是我們自訂的方法，讓你可以做分頁查詢。
．參數：
　　`vo` 是查詢條件（value object）
　　`pageBean` 是分頁條件（第幾頁、每頁幾筆）
．回傳的是一個 `DepartmentDto` 清單，也就是查詢後的資料。


### 🧩 Repository 實作類別：
實際寫出你自訂 SQL 的地方

```java
@Repository
public class DepartmentRepositoryImpl extends BaseRepository implements DepartmentRepositoryCustom {
//`@Repository`：標註這是一個 Spring 的 Repository 實作類別。
//`extends BaseRepository`：繼承你們公司自訂的基本查詢功能。
//`implements DepartmentRepositoryCustom`：實作你剛剛定義的 `findByPage(...)` 方法。

    @Override
    public List<DepartmentDto> findByPage(DepartmentVo vo, PageBean pageBean) {
    //實作`findByPage` 方法。
    //`args` 是要傳入 SQL 的參數列表（為了防止 SQL injection）。
    //`sql` 是 SQL 語法會存在這個字串裡。

        List<Object> args = new ArrayList<>();
        StringBuffer sql = new StringBuffer();

        sql.append("SELECT * FROM department WHERE 1=1");
        //`1=1` 是一個 SQL 撰寫技巧，讓後面可以直接接 `AND` 而不用特別判斷是否為第一個條件。

        if (vo.getDeptName() != null) {
            sql.append(" AND dept_name = ?");
            args.add(vo.getDeptName());
        }
        //如果使用者有指定部門名稱，就把它加入查詢條件。
        //`?` 是 SQL 的參數佔位符，會由 `args` 裡的值去補上。

        return super.executeQryListByPage(DepartmentDto.class, sql.toString(), pageBean, args);
        //執行查詢並做分頁。
        //`DepartmentDto.class` 是希望每筆資料都轉成 DTO 回傳。
        //`sql.toString()` 是查詢語法。
        //`args` 是參數。
        //`pageBean` 控制要查哪一頁。
    }
}
```

### 🧩 Repository 介面：
把 Spring JPA 的功能（CRUD）和自訂的功能串起來

```java
@Repository
public interface DepartmentRepository 
    extends JpaRepository<Department, Integer>, DepartmentRepositoryCustom {

    Optional<Department> findByDeptName(String deptName);
}
```
`JpaRepository<Department, Integer>`：讓你可以直接用 `.findById(...)`、`.save(...)` 等常見操作。
`DepartmentRepositoryCustom`：你剛剛自訂的 interface。
自動根據方法名稱生成 SQL：
    意思是「查詢 `dept_name = ?` 的部門」
回傳 `Optional<Department>`：查不到會回傳空，不會報錯。


### Vo、Dto、PageBean
| 類別              | 用途                  |
| --------------- | ------------------- |
| `DepartmentVo`  | 查詢條件（如名稱、是否啟用）      |
| `DepartmentDto` | 查詢結果（要回傳哪些欄位）       |
| `PageBean`      | 分頁用，告訴你查詢第幾頁、每頁幾筆資料 |

---

## 🛠 Step 4：是否需要額外 SQL 查詢？

在完成上述基本 CRUD 結構後，請詢問：

>「是否有額外的 SQL 查詢需求？」

- 若有，就在 `DepartmentRepositoryCustom` 加入方法定義
- 並在 `DepartmentRepositoryImpl` 加入實作

---

## 🧠 Step 5：驗證與擴充

✅ 核對表：

- Entity 類別的欄位與 schema 一致
- Repository 三個檔案都建好了
- 就算目前沒自訂 SQL，也有預留位置
- 使用正確的 Java 寫法與 Spring 慣例

---

## 🔎 程式碼補充解釋

### `1=1` 是什麼？

這是一種方便的 SQL 撰寫技巧：

```sql
SELECT * FROM department WHERE 1=1
  AND dept_name = '行銷部'
  AND is_active = true
```

因為 SQL 的 WHERE 子句中第一個條件不能用 `AND` 開頭，所以先寫個 `1=1`，後面就可以放心一直接 `AND` 而不用特別判斷是否為第一個條件。

這在 Java 中組裝 SQL 字串時非常實用。

---

## ✅ 學會這份教學後你可以：

- 自己根據 SQL 表格定義，建立 Entity 類別
- 設計查詢條件（Vo）與查詢結果（Dto）
- 建立完整 Repository 架構
- 撰寫並管理自訂 SQL 查詢

---
