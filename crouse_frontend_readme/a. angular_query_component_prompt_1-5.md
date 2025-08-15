
# Angular Query Component Prompt 解說筆記

這份筆記是幫助你學會如何使用 GitHub Copilot 的 `.prompt.md` 指令檔，來產生符合現代規範的 Angular 查詢元件（Query Component）。

---

## 🔰 這段 `.prompt.md` 是做什麼的？

這是一段 **給 AI Copilot 使用的指令（Prompt 檔）**，目的是幫助 AI 幫你**自動產生 Angular 查詢元件（Query Component）**的程式碼。

這能**加速開發流程**，而且**讓產出的程式碼有一致品質**，特別適合多人協作或大型專案。

---

## 🧭 Prompt 開頭結構說明

```yaml
mode: 'agent' // 告訴 AI：你是工程師助理，不是聊天機器人
tools: ['codebase', 'editFiles'] // 可使用的工具：讀檔、改檔
description: 'Create Angular 18 Frontend Query Component'
//工作內容是建立 Angular 18 的查詢元件
```

---

## 🎯 Mission Statement（任務說明）

### ✅ 簡單解釋：

你現在的目標是「建立查詢元件」，而且必須符合這些要求：

| 要求           | 說明                                         |
| ------------ | ------------------------------------------ |
| Angular 18   | 使用最新版 Angular，優先使用 Standalone Component 架構 |
| High-quality | 程式碼要清楚、乾淨、可維護                              |
| Accessible   | 要考慮無障礙設計（例如：語音閱讀器也能操作）                 |
| Maintainable | 以後好維護、好測試                                  |
| 整合現有框架       | 使用 ng-bootstrap、Bootstrap 5、TypeScript     |
| 能與現有系統整合     | 要能搭配現有後端 API 一起用                           |

---

## 🧩 Step 1: Specification Analysis and Planning（分析與規劃）

### 📌 1.1 分析需求規格（Analyze the Provided Spec）

當你收到一份功能規格（Spec），你要一一確認以下重點：

| 要確認什麼？                      | 為什麼重要？                              |
| --------------------------- | ----------------------------------- |
| ✅ 功能名稱與用途                   | 明確知道這個查詢元件的目的，例如「查詢使用者列表」           |
| ✅ 使用的資料格式（DTOs / Interface） | API 回傳的是什麼欄位？前端要建立哪些 TypeScript 介面？ |
| ✅ 查詢參數和條件                   | 使用者可以用什麼條件查？例如：關鍵字、日期區間             |
| ✅ 表格欄位要顯示什麼？                | 前端 UI 上有哪些欄位？順序？格式？                 |
| ✅ 業務邏輯和驗證規則                 | 有哪些欄位必填？字數限制？錯誤訊息要顯示什麼？             |
| ✅ API 資料流程                  | 用什麼 API 抓資料？參數要怎麼傳？回傳格式是什麼？         |
| ✅ 特殊功能                      | 例如：排序、分頁、CSV 匯出                     |

---

### 📌 1.2 規劃元件架構（Plan the Component Architecture）

在了解需求之後，你要開始做架構規劃，包含：

| 要規劃的項目                   | 說明                                                         |
| ------------------------ | ---------------------------------------------------------- |
| 📁 Feature 資料夾結構         | 把 component、service、model 放在 `features/feature-name/` 下面   |
| 🧾 建立對應的 model/interface | 幫每種資料格式寫好 TypeScript interface，例如 `UserDto`, `QueryParams` |
| 🧪 規劃與 service 層的互動      | 這個查詢元件要呼叫哪個 API？用哪個 service？參數怎麼傳？                         |
| 📱 響應式設計考量               | 手機/平板/桌機都要顯示正常，要使用 Bootstrap Grid 或 Media Query            |
| ♿ 無障礙設計計畫                | 標籤、aria、Tab 鍵可導覽、色彩對比夠……都要考慮進去                             |

---

## ✅ 學完這段你應該能做到：

* 知道做一個查詢元件前，要先問哪些問題、確認哪些規格
* 能根據需求規劃資料夾結構、欄位 interface、API 呼叫方式
* 明白 accessibility 是設計的一部分，而不是額外加的裝飾



## Step 2：建立功能模組的檔案結構（File Structure）

這段 Step 2 是在教你：**開發一個 Angular 查詢元件或功能模組時，應該建立怎樣的資料夾與檔案結構**。

---

## 📦 什麼是 File Structure（檔案結構）？為什麼重要？

當你在開發一個系統時，會有很多功能（例如部門管理、使用者查詢等）。每一個功能通常會包含以下檔案：

* 📃 元件（component）：顯示 UI 的部分
* 🧠 服務（service）：處理資料、呼叫 API 的部分
* 📐 模型（model / DTO）：定義資料格式
* 🌐 路由（routing）：決定這個功能要怎麼被導覽
* 🧪 測試（spec.ts）：單元測試檔

為了讓專案結構**清楚又好維護**，我們會把這些檔案**按照功能分類、命名一致地組織起來**。

---

## 🧱 單一功能的資料夾結構（Single Function）

適用於：只有「查詢」功能的元件，例如「查詢使用者列表」

```
src/app/features/user/
├── components/
│   └── user-query/
│       ├── user-query.component.ts      // 元件主程式
│       ├── user-query.component.html    // HTML模板
│       ├── user-query.component.scss    // 樣式
│       └── user-query.component.spec.ts // 單元測試
├── services/
│   └── user.service.ts                  // 負責呼叫 API
├── models/
│   ├── user.dto.ts                      // 資料傳輸格式
│   └── user.model.ts                    // 領域邏輯資料模型（可選）
├── user-routing.module.ts               // 如果有頁面需要導覽
└── user.module.ts                       // 如果沒有用 Standalone 模式
```

> 📌 專案中每個功能資料夾，都放在 `src/app/features/` 裡。

---

## 🧱 多功能模組的結構（Multi-Function）

適用於：有查詢 + 建立 + 修改等功能的複合功能頁面，例如部門管理

```
src/app/features/department/
├── components/
│   ├── department-query/   // 查詢列表頁
│   ├── department-form/    // 新增或編輯表單（共用）
│   └── department-detail/  // 查看單一部門詳情（可選）
├── services/
│   └── department.service.ts // 同一支服務處理所有操作
├── models/
│   ├── department.dto.ts     // DTO：Query、Create、Update都寫在這
│   └── department.model.ts   // 如果需要更進階模型邏輯
├── department-routing.module.ts
└── department.module.ts
```

這樣的結構可以把「查詢」、「新增」、「編輯」、「詳情」清楚區隔，又能重用 service 和 model。

---

## 🌍 導覽路由設計（Routing）

當你設計多頁面的功能時，通常會有下面幾種 URL 路徑：

| URL 路徑               | 用途                       |
| -------------------- | ------------------------ |
| `/department/query`  | 查詢部門清單                   |
| `/department/create` | 建立新的部門                   |
| `/department/edit`   | 編輯現有部門（可能搭配 query param） |
| `/department/:id`    | 查看單一部門詳情                 |

這些 URL 都會對應到不同的 component，透過 Angular Router 來導航切換。

---

## 🧪 規格檔案命名（Spec File Naming）

為了讓開發與設計團隊溝通更容易，我們會為每個元件或功能寫一份「規格說明書」，以 Markdown (`.md`) 格式儲存：

### ✅ 命名方式：

* **只有一個功能**：
  `user-spec.md`、`log-spec.md`
* **多個子功能**（建議拆開寫）：

  * `department-query_spec.md`
  * `department-form_spec.md`
  * `department-detail_spec.md`
    或是你也可以寫一份 `department-spec.md`，裡面分段說明每個功能。

---

## 🎓 學完這段你應該能做到：

* ✅ 看懂別人專案中的結構，不會迷路
* ✅ 自己建立正確的 feature 架構，並按需新增 component/service/model
* ✅ 根據需求設計出合理的路由與命名規則
* ✅ 幫每個功能寫規格文件（`spec.md`），方便自己或 Copilot 使用



# Step 3: Data Models and Shared Service Architecture（初學者友善解說）

## 🎯 Step 3: Data Models and DTOs（資料模型與傳輸格式）

### 🧩 為什麼需要 Model / DTO？

當我們開發 Angular 專案時，前端與後端透過 API 傳遞資料。我們會用 TypeScript 來定義這些資料的「格式」，也就是你常看到的 `interface` 或 `DTO`（Data Transfer Object）。

這麼做的好處是：

* ✅ 程式有型別檢查，不容易寫錯
* ✅ 開發者可以很快知道資料長什麼樣子
* ✅ 和後端溝通的格式可以標準化

### 📐 常見的 4 種 DTO 型別

1. **Query DTO**：用在「查詢」頁面，包含搜尋條件與分頁資訊
2. **基本 DTO**：代表完整的一筆資料，用來顯示資料表格或詳情頁
3. **Create DTO**：用來建立新資料（POST）
4. **Update DTO**：用來更新資料（PUT / PATCH）

### 📦 實作範例

```ts  ✅ 查詢參數 DTO
export interface FeatureQueryDto {
  name?: string;      // 可選的查詢條件
  status?: boolean;
  dateFrom?: string;
  dateTo?: string;
  page?: number;     // 分頁
  size?: number;
  sort?: string;     // 排序欄位
  direction?: 'asc' | 'desc';  // 排序方向
}

// ✅ 顯示用的資料格式
export interface FeatureDto {
  id: number;
  name: string;
  status: boolean;
  createDate: string;
  updateDate: string;
}

// ✅ 建立用的 DTO
export interface FeatureCreateDto {
  name: string;
  status: boolean;
}

export interface FeatureUpdateDto extends Partial<FeatureCreateDto> {
  id: number;
}
```

👉 補充說明：

* `?` 表示這個欄位是「可選的」
* `Partial<T>` 表示將 `T` 裡面所有欄位都變成可選的（常用在 update）

### 🧩 使用 Shared Model（共用格式）

```ts
export interface BaseQueryDto {
  page?: number;
  size?: number;
  sort?: string;
  direction?: 'asc' | 'desc';
}

export interface PagerDto {
  total: number;
  page: number;
  size: number;
}

export interface ApiResponse<T> {
  data: T;
  message?: string;
}
```

## 🛡️ Step 3.5: Shared Services Architecture（共用錯誤處理服務）

### ❓為什麼要用共用的錯誤處理？

如果你每個 API 都自己寫錯誤處理，很容易：

* 寫重複的程式碼
* 忘了處理某些情況
* 顯示錯誤訊息不一致

為了解決這些問題，我們會做一個共用服務，例如 `HttpErrorHandlerService`，讓整個專案都使用這個來處理錯誤。

### 🧪 實作錯誤處理的標準做法

```ts
constructor(
  private http: HttpClient,
  private errorHandler: HttpErrorHandlerService
) {}

getDepartments(): Observable<DepartmentDto[]> {
  return this.http.get<DepartmentDto[]>('/api/departments')
    .pipe(
      catchError(this.errorHandler.createErrorHandler('取得部門清單'))
    );
}
```

### 📌 注意事項

| 項目     | 正確做法 |
|---------|----------|
| 導入     | 匯入 `HttpErrorHandlerService` |
| 使用方式 | `catchError(this.errorHandler.createErrorHandler('錯誤動作說明'))` |
| 錯誤描述 | 用中文描述動作（ex: `部門查詢`）方便除錯 |
| 錯誤處理 | 不要自己寫 `handleError()`，統一用共享服務 |

### 💡 使用這種架構的好處

* ✅ 錯誤訊息一致、好維護
* ✅ 可集中寫 log、顯示 toast、轉導頁面等功能
* ✅ 日後加入「多語系錯誤訊息」更容易

## 📘 學完這段你可以：

* ✅ 自己為新功能定義查詢與資料格式（DTO）
* ✅ 規劃適合自己專案的 model、create/update DTO 結構
* ✅ 在每個 service 裡套用統一的錯誤處理方式，並清楚知道為什麼要這樣做



# ✅ Step 4：服務層 Service Layer 實作說明

---

## 🧱 4.1 API 的回應格式（Response Format）

當你從後端呼叫 API 時，回傳的資料通常不是直接就是你想要的「資料清單」，而是會包在一個**統一的格式裡**，像這樣：

```json
{
  "code": 1000,
  "message": "操作成功",
  "data": {
    "data_list": [...],    // 資料陣列
    "total_records": 100   // 總筆數
  }
}
```

這樣的設計目的是：

- ✅ 確保回應有統一格式，方便處理錯誤或分頁
- ✅ `code` 可讓我們知道是否成功（1000 代表成功）
- ✅ `message` 給使用者提示訊息
- ✅ `data` 是真正的資料

```ts
interface ApiResponse<T> {
  code: number;
  message: string;
  data?: T;
}
```

---

## 📦 4.2 如何正確處理 API 回應
重點：不要只判斷 response.success === true，應該判斷 code === 1000

```ts
service.searchData(query).subscribe(response => {
  if (response.code === 1000) {
    // ✅ 成功，處理資料
    const camelCaseData = objectToCamelCase(response.data.data_list);
    this.dataList = camelCaseData;
  } else {
    // ❌ 錯誤，顯示錯誤訊息
    this.showErrorMessage(response.message);
  }
});
```

---

## 🪄 4.3 工具函式：格式轉換 utilities
後端很多 API 用的是 snake_case（像：user_name），但前端通常用 camelCase（像：userName）。這時可以使用工具函式做轉換：

```ts
import {
  objectToCamelCase,
  objectToSnakeCase,
  toCamelCase,
  toSnakeCase
} from '../../../../core/util';

// 轉換整份資料
const camelData = objectToCamelCase(backendData);
const snakeData = objectToSnakeCase(frontendData);

// 轉換單一字串
toCamelCase('user_name'); // -> 'userName'
toSnakeCase('userName');  // -> 'user_name'
```

---

## 🛠️ 4.4 實作服務（Service）的標準做法
建立一個專屬於你功能的 service 檔案，例如 feature.service.ts，並照以下方式設計：

```ts
@Injectable({
  providedIn: 'root'
})
export class FeatureService {
  private readonly apiUrl = '/api/features';

  constructor(
    private http: HttpClient,
    private errorHandler: HttpErrorHandlerService
  ) {}

  // 查詢
  searchFeatures(query: FeatureQueryDto): Observable<ApiResponse<PagerDto<FeatureDto>>> {
    return this.http.post<ApiResponse<PagerDto<FeatureDto>>>(`${this.apiUrl}/query`, query)
      .pipe(
        catchError(this.errorHandler.createErrorHandler('功能查詢'))
      );
  }

  // 查單筆
  getFeature(id: number): Observable<FeatureDto> {
    return this.http.get<FeatureDto>(`${this.apiUrl}/${id}`)
      .pipe(catchError(this.errorHandler.createErrorHandler('功能詳情')));
  }

  // 建立
  createFeature(feature: FeatureCreateDto): Observable<FeatureDto> {
    return this.http.post<FeatureDto>(this.apiUrl, feature)
      .pipe(catchError(this.errorHandler.createErrorHandler('功能建立')));
  }

  // 修改
  updateFeature(feature: FeatureUpdateDto): Observable<FeatureDto> {
    return this.http.put<FeatureDto>(`${this.apiUrl}/${feature.id}`, feature)
      .pipe(catchError(this.errorHandler.createErrorHandler('功能更新')));
  }

  // 刪除
  deleteFeature(id: number): Observable<void> {
    return this.http.delete<void>(`${this.apiUrl}/${id}`)
      .pipe(catchError(this.errorHandler.createErrorHandler('功能刪除')));
  }

  // 匯出
  exportFeatures(query: FeatureQueryDto): Observable<Blob> {
    return this.http.post(`${this.apiUrl}/export`, query, { responseType: 'blob' })
      .pipe(catchError(this.errorHandler.createErrorHandler('匯出功能資料')));
  }
}
```

---

## 🧠 學完這段你可以：

- ✅ 知道 API 為什麼要用 `code + message + data` 格式
- ✅ 學會判斷 API 成功或錯誤，並處理資料
- ✅ 熟悉如何使用工具轉換資料格式（snake_case ↔ camelCase）
- ✅ 可以自己新增功能 service，並串接後端 API、處理錯誤



# Step 5：Component Implementation 查詢元件實作教學

## 🔧 5.1 為什麼要用「Standalone Component」？

Angular 18 支援單一檔案元件（Standalone Component），你不用再在 `NgModule` 中註冊它，只要寫 `standalone: true`，這讓程式碼更簡潔、可重用性更高。

## 📁 結構說明：FeatureQueryComponent 是什麼？

這個 component 是一個查詢頁，包含：

- 搜尋表單（用 `ReactiveForms`）
- 查詢結果表格（用 `*ngFor` 顯示）
- 分頁功能
- 排序功能
- 匯出 Excel
- 狀態欄位可即時點擊切換（inline edit）

## 📘 說明每一段重點

### 1️⃣ Component 宣告區

```ts
@Component({
  selector: 'app-feature-query',
  standalone: true,
  imports: [...],
  templateUrl: './feature-query.component.html',
  styleUrls: ['./feature-query.component.scss']
})
```

- `selector`: 這個元件的 HTML 標籤
- `standalone: true`: 不需要透過 module 註冊
- `imports`: 引入共用功能（表單、路由、ng-bootstrap）
- `templateUrl`: HTML 檔案
- `styleUrls`: SCSS 樣式

### 2️⃣ 繼承 `BaseQueryComponent`

```ts
export class FeatureQueryComponent extends BaseQueryComponent<FeatureDto, FeatureQueryDto>
```

這是自訂的「共用查詢元件基底」，裡面可能包含了共通的邏輯（像是 loading 顯示、排序方法等），能讓每個查詢頁不用重複寫很多邏輯。

### 3️⃣ Reactive Form 表單建構

```ts
private initializeForm(): void {
  this.queryForm = this.fb.group({
    name: [''],
    status: [null],
    dateFrom: [''],
    dateTo: ['']
  });
}
```

- `FormBuilder` 幫你快速建立表單欄位
- `ReactiveForms` 的做法比 `[(ngModel)]` 更彈性、可擴充

### 4️⃣ 自動查詢（valueChanges）

```ts
this.queryForm.valueChanges.pipe(
  debounceTime(300),
  distinctUntilChanged(),
  takeUntil(this.destroy$)
).subscribe(() => {
  this.currentPage = 1;
  this.performSearch();
});
```

這段是表單欄位改變後，會延遲 300 毫秒再發送查詢（避免連續打太多 API）
- `debounceTime`: 停頓一段時間才觸發
- `distinctUntilChanged`: 如果值沒變就不觸發
- `takeUntil(destroy$)`: 元件被銷毀時自動取消訂閱，避免記憶體洩漏

### 5️⃣ 查詢資料

```ts
performSearch(): void {
  const queryDto: FeatureQueryDto = {
    ...this.queryForm.value,
    page: this.currentPage - 1,
    size: this.pageSize,
    sort: this.sortField,
    direction: this.sortDirection
  };

  this.featureService.searchFeatures(queryDto).subscribe({ ... });
}
```

- 把表單欄位轉成查詢物件
- 串接 Service 的 API
- 顯示結果、記錄總筆數
你可以依需求新增 query 欄位，也可以自定排序欄位名稱。

### 6️⃣ 分頁與排序功能

```ts
onPageChange(page: number): void {
  this.currentPage = page;
  this.performSearch();
}

onSort(field: string): void {
  if (this.sortField === field) {
    this.sortDirection = this.sortDirection === 'asc' ? 'desc' : 'asc';
  } else {
    this.sortField = field;
    this.sortDirection = 'asc';
  }
  this.currentPage = 1;
  this.performSearch();
}
```

點表頭來切換排序欄位和方向。

### 7️⃣ 匯出 Excel

```ts
this.featureService.exportFeatures(queryDto).subscribe({
  next: (blob: Blob) => {
    const url = URL.createObjectURL(blob);
    const link = document.createElement('a');
    link.href = url;
    link.download = `features_${today}.xlsx`;
    link.click();
    URL.revokeObjectURL(url);
  }
});
```

後端回傳的是一個 Excel 檔（二進位檔案 Blob），這邊把它用 `<a>` 模擬下載。

### 8️⃣ Inline 編輯狀態切換

```ts
toggleStatus(item: FeatureDto): void {
  const updateDto = { id: item.id, status: !item.status };
  this.featureService.updateFeature(updateDto).subscribe({
    next: (updated) => item.status = updated.status
  });
}
```

即時在表格內切換 status，無需跳轉頁面。
這段是你在列表裡點一下開關，就會馬上送出 API 更新狀態，這樣用戶不需要再進編輯頁面。

## 🧠 學完你可以...

- ✅ 自己建立查詢頁元件
- ✅ 使用 Reactive Form 管理輸入
- ✅ 用 RxJS 管理訂閱與效能
- ✅ 實作分頁、排序、匯出功能
- ✅ 用 Service 串接 API
- ✅ 客製化查詢欄位與行為（如：自動查詢、延遲、即時回饋）
