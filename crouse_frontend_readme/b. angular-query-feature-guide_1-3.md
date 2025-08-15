# Angular 查詢元件教學指南（單表查詢 + 分頁 + 搜尋）

## 🎯 目標說明

建立一個支援以下功能的 Angular 查詢元件：

- Reactive Form 查詢表單
- 能輸入查詢條件（像是搜尋名稱、狀態、日期）
- 按下「查詢」會呼叫後端 API 拿到資料，顯示在畫面上（用表格呈現）
- 結果列表（table）
- 分頁功能
- 搜尋欄位
- Loading Spinner
- API 呼叫（POST）
- 自動駝峰轉蛇形命名轉換
- 錯誤處理提示（Dialog）

---

## 🧩 Step 0：需求確認

建立功能前請確認以下內容：

- 要查什麼表？（例如：查員工、查課程）
- 查詢欄位有哪些？
- 結果要顯示什麼欄位？
- 是否需要分頁？
- 是否需要排序？

### ⚠️ JIT 編譯錯誤（會在 Angular CLI 編譯失敗時發生）
有時候你會看到：
```nginx
JIT compilation failed: 'DepartmentQueryComponent2'...
```

代表 Angular 無法正確編譯你的 component。常見原因：

✅ 解法：
1. Import 的順序錯了
  你應該先匯入 Angular 的核心模組（如 FormsModule, CommonModule），再匯入你自己寫的 Service 或介面。

2. 循環引用（A 引用 B，B 又引用回 A）
  VO 或 Service 不要交叉 import。

3. 快取沒清乾淨
  可刪除 node_modules/.cache，重新啟動專案。

---

## 🛠 Step 1：建立查詢元件 (Component)


| 功能項目              | 說明 |
|-----------------------|------|
|1 ROW 3 欄	           | 查詢表單欄位排版統一 |
|Angular Standalone 結構 | 用 Angular 18 的新寫法 |
| 使用 Standalone       | 不依賴 NgModule |
| 查詢表單              | 以 FormBuilder 建立 Reactive Form |
| 響應式設計 RWD        | 手機顯示卡片、桌機顯示表格 |
| 支援無障礙設計        | ARIA 標籤 |
| 查詢與清除按鈕        | 使用 ngSubmit 處理提交 |
| 結果表格              | 使用 *ngFor 顯示資料 |
| 分頁功能              | 使用 ng-bootstrap 的 Pagination |
| Loading Spinner       | 查詢時顯示轉圈效果 |
| 錯誤 Dialog            | 錯誤時提示使用者 |
| 使用 Observable 處理  | 避免 callback hell |
| API 用 POST 傳送查詢  | 搭配 query VO |
| 前端 camelCase 命名   | 自動轉 snake_case 傳給後端 |

---

## 🧾 Step 2：定義 VO/DTO Interface
這部分是讓你「和後端 Java 對話時有統一資料格式」。

```ts
// PageBean（分頁共用結構）
export interface PageBean {
  totalRecords?: number;
  page?: number;
  pageSize?: number;
  sortColumn?: string;
  sortDirection?: string;
}

// 資料實體 FeatureNameDto（實體）
export interface FeatureNameDto {
  id?: number;
  name?: string;
  isActive?: boolean;
  createUser?: string;
  createTime?: string;
  updateTime?: string;
}

// 查詢條件 FeatureNameVo（查詢用）
export interface FeatureNameVo extends PageBean {
  name?: string;
  isActive?: boolean;
}

export interface FeatureNameQueryRequest extends FeatureNameVo {}

export interface PagerDto<T> extends PageBean {
  dataList: T[];
}

export interface FeatureNameQueryResponse extends PagerDto<FeatureNameDto> {}
```

---

## 🔗 Step 3：建立 Service 與 API 呼叫
這一層是「負責和後端資料溝通的中介人」：

```ts
@Injectable({ providedIn: 'root' })
export class FeatureNameService {
  constructor(private http: HttpClient) {}

  getResults(request: FeatureNameQueryRequest): Observable<FeatureNameQueryResponse> {
    const transformedRequest = this.camelToSnake(request);
    return this.http.post<FeatureNameQueryResponse>(`${environment.apiUrl}/feature-name/query`, transformedRequest)
      .pipe(catchError(err => throwError(() => err)));
  }

  private camelToSnake(obj: any): any {
    if (obj === null || typeof obj !== 'object') return obj;
    if (Array.isArray(obj)) return obj.map(item => this.camelToSnake(item));

    const result: any = {};
    for (const key in obj) {
      const snakeKey = key.replace(/([A-Z])/g, '_$1').toLowerCase();
      result[snakeKey] = this.camelToSnake(obj[key]);
    }
    return result;
  }
}
```
技術概念：
．`HttpClient.post()` → 發送查詢
．`catchError()` → 錯誤處理
．`camelToSnake()` → 自動轉換命名格式
．`Observable<FeatureNameQueryResponse>` → 支援非同步與訂閱

---

## 🧠 完成本教學你可以做到：

- 建出查詢畫面（含表單、表格、分頁）
- 定義與後端對應的查詢格式（VO/DTO）
- 撰寫可重複使用的 Angular Service
- 對錯誤與轉換處理有一定理解

---
