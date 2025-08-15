
# 🔍 Step 6: HTML Template 標準教學（淺顯易懂 + 技術說明）

這段 HTML 是為 Angular 查詢元件建立的 UI 介面，包含查詢表單、資料結果表格、行動版卡片模式、無資料提示與分頁元件。它遵循 Bootstrap 5 + NgBootstrap 的寫法，並有完善的無障礙（ARIA）設計。

---

## 🧱 6.1 結構概覽（整體有哪些區塊？）

HTML 組成分成 5 大塊：

1. **頁面標題 header**
2. **查詢條件表單**
3. **查詢結果區（桌機版表格 + 行動版卡片）**
4. **查無資料提示**
5. **分頁元件**

這樣做是為了符合響應式（Responsive）設計與易用性。你可以依照需求客製欄位、加減欄或調整元件行為。

---

## ✏️ 查詢表單區塊（form）

使用 Angular 的 `Reactive Forms`，也就是你在 `Component.ts` 用 `FormBuilder` 產生的 `queryForm`，對應 HTML 裡的 `formControlName`。

### 🧩 元件解釋：

```html
<input type="text" formControlName="name">
<select formControlName="status">
<input type="date" formControlName="dateFrom">
```

這些會和你的 `FormGroup` 綁定在一起，當使用者輸入內容時，Component 就能即時取得資料並執行搜尋邏輯。

### 🔒 無障礙設計說明：

- `aria-label`：替讀屏軟體描述欄位用途
- `role="search"`：表明這個 form 是用來搜尋
- `legend` 和 `fieldset`：讓表單更語意化（語意 HTML）

---

## 📊 查詢結果表格（table）

這是桌機版用的表格，使用 `table`, `thead`, `tbody` 組成，並加上：

- `role="table"`、`role="row"`、`role="gridcell"`：輔助工具可以理解這是表格資料
- `aria-sort`, `tabindex`, `keydown.enter`：可鍵盤操作排序
- `ngFor`：用來渲染 `results` 陣列資料

### 🎯 排序功能設計

```html
<th (click)="onSort('name')">功能名稱</th>
```

點標題就能切換排序欄位與順序，並透過 `getSortIcon()` 顯示對應的 Bootstrap Icons。

---

## 📱 行動版卡片（mobile layout）

```html
<div class="mobile-card-container d-lg-none">
```

這區只有在手機顯示，用卡片（`card`）格式呈現每筆資料，比表格更易讀。`d-lg-none` 是 Bootstrap 類別，代表大螢幕以上隱藏。

每張卡片也含有「編輯」、「檢視」按鈕與狀態切換開關。

---

## 📭 查無資料提示

```html
<div *ngIf="!isLoading && results.length === 0">
```

這是 Angular 的 `*ngIf` 指令，當沒資料時顯示一個友善的提示圖示與說明，讓使用者知道資料為空，不是系統錯誤。

---

## 🔄 分頁元件（ngb-pagination）

```html
<ngb-pagination [(page)]="currentPage">
```

這是 ng-bootstrap 的分頁元件，透過 `[(page)]` 雙向綁定 `currentPage`，使用者切換頁數時會自動更新變數，然後呼叫 `onPageChange()` 執行查詢。

---

## 🧠 學完你可以...

| 主題       | 你要能解釋的內容                          |
| --------- | --------------------------------- |
| 表單       | 如何使用 `formGroup` 綁定資料並執行查詢        |
| 響應式設計    | 桌機顯示表格、手機顯示卡片，各自怎麼寫               |
| ARIA 無障礙 | 如何讓讀屏工具可以操作排序、表單欄位                |
| 排序邏輯     | 點標題排序欄位、變換箭頭、切換順序                 |
| 分頁設計     | 如何綁定 `currentPage` 並搭配查詢邏輯        |
| 匯出 Excel | 怎麼從 component 呼叫 service 並下載 Blob |

---


# 🧵 Step 7 教學：SCSS Styling 深入解析

## 🔗 7.1 模組化 + 響應式設計原則

SCSS 寫法依循以下原則：

1. 每個 component 專屬一份 `.scss`（如 `feature-query.component.scss`）
2. import 共用樣式：`@import '../../../../assets/styles/theme.scss';`
3. RWD 響應式設計：桌機 + 手機 + 印出樣式
4. 支援無障礙（High Contrast）與 Reduced Motion

---

## 📦 核心結構說明

### 1️⃣ `.feature-query` → 根節點 class

這一層包住所有元件，確保樣式作用範圍只有本頁，避免污染全域樣式。

---

### 2️⃣ Page Header 區塊

```scss
.page-header {
  border-bottom: 2px solid var(--bs-gray-200);
  padding-bottom: 0.75rem;
  margin-bottom: 1.5rem;
}
```

小重點：

- `var(--bs-gray-200)` 是 Bootstrap 5 的變數，保持主題一致
- 加上下底線讓標題區有層次感

---

### 3️⃣ Query Form 欄位強化

```scss
.form-control:focus {
  border-color: var(--bs-primary);
  box-shadow: ...;
}
```

這段讓輸入欄位聚焦時有明顯高亮（為可視障礙使用者設計）

---

### 4️⃣ Table 樣式

```scss
.table-container {
  max-height: $table-max-height;
  overflow-y: auto;
}
.sticky-header {
  position: sticky;
  top: 0;
}
```

說明：

- 表格高度限制 600px，超過可捲動
- 標題列固定在最上面，即使滑動也不會消失

#### 排序樣式

```scss
.sortable-header {
  cursor: pointer;
  transition: background-color 0.15s;
}
.sortable-header[aria-sort="ascending"] i {
  color: var(--bs-primary);
}
```

點標題時，icon 顏色改變，提供視覺提示，目前是升序或降序。

---

### 5️⃣ 狀態指示器

```scss
.status-indicator.status-active {
  color: var(--bs-success);
  &::before {
    content: "●";
  }
}
```

- 啟用 → 綠色 ●
- 停用 → 灰色 ○
- 非常直覺 + 無障礙 + 易於主題客製化

---

### 6️⃣ 手機版卡片

```scss
.mobile-card-container {
  padding: 1rem;
}
.card {
  border: 1px solid ...;
  box-shadow: ...;
}
```

這部分是行動版用的卡片視覺，區塊分明，易於操作。

---

### 7️⃣ Spinner 與空狀態樣式

```scss
.spinner-border-sm {
  width: 1rem;
}
```

可快速切換 loading UI 尺寸。

---

### 8️⃣ Pagination 樣式

```scss
::ng-deep .page-link {
  color: var(--bs-primary);
}
```

- 分頁連結 hover 時背景加深
- `.active` 頁面以主色標註

---

## 🌐 響應式（RWD）支援設計

```scss
@media (max-width: $mobile-breakpoint - 1px) {
  .page-header {
    text-align: center;
  }
  .btn {
    width: 100%;
  }
}
```

手機畫面設計：

- 標題置中
- 按鈕全寬
- 卡片樣式更一致

---

## 🖨️ 列印支援

```scss
@media print {
  .btn,
  .pagination {
    display: none !important;
  }
}
```

列印時隱藏操作元件，只顯示資料。

---

## 🧩 無障礙 / 高對比 / 動畫偏好支援

```scss
@media (prefers-contrast: high) {
  .status-indicator.status-active {
    color: green;
  }
}
@media (prefers-reduced-motion: reduce) {
  .btn {
    transition: none;
  }
}
```

支援：

- 高對比模式
- 偏好減少動畫的使用者

---

## 🧠 最後整理：你需要掌握的是...

| 功能區   | 技術重點                                     |
| -------- | ------------------------------------------- |
| 表單欄位  | focus 高亮，字體顏色一致性                    |
| 表格      | sticky header、hover 效果、排序樣式          |
| 狀態切換  | 顏色、icon、易讀性                           |
| 手機卡片  | 易讀區塊 + 全寬按鈕                          |
| RWD      | `@media` 控制排版切換                        |
| Print    | 精簡內容輸出報表                             |
| 高對比支援| 支援 `prefers-contrast`                     |
| 動畫簡化  | `prefers-reduced-motion` 讓 transition 消失 |



# Step 8：Angular 單元測試（Unit Testing）教學

---

## 🔍 單元測試是什麼？為什麼要寫？

**單元測試** 是在不執行整個應用的情況下，單獨測試某個「小單位」（例如一個 component 或 service）是否如預期運作。

### 優點：

- 可以快速知道功能壞掉了沒。
- 改 code 時不怕動到別的地方。
- 長期來說，減少 debug 的時間。

---

## 🎯 你需要會的技術關鍵字

| 名詞                        | 解釋                           |
| ------------------------- | ---------------------------- |
| `TestBed`                 | Angular 提供的測試環境建立器。可模擬元件環境。 |
| `fixture`                 | 測試用的元件實例（可抓 DOM、跑方法）。       |
| `spyOn`                   | 監聽某個方法是否有被呼叫。                |
| `jasmine.SpyObj`          | 建立假的服務（mock service），控制回傳資料。 |
| `HttpClientTestingModule` | 模擬 HTTP 請求，避免真的發 API。        |
| `of()` / `throwError()`   | RxJS：用來產生假的成功或錯誤 Observable。 |

---

## ✅ Component 測試結構拆解

以 `FeatureQueryComponent` 為例：

### 1. 建立元件

```ts
it('should create', () => {
  expect(component).toBeTruthy();
});
```
👉 測試元件能正確建立。

### 2. 初始化表單內容

```ts
it('should initialize form with empty values', () => {
  expect(component.queryForm.get('name')?.value).toBe('');
});
```
👉 檢查初始化表單欄位是空的。

### 3. 測試搜尋功能

```ts
it('should perform search on initialization', () => {
  featureService.searchFeatures.and.returnValue(of(mockPagedResult));
  component.ngOnInit();
  expect(featureService.searchFeatures).toHaveBeenCalled();
});
```
👉 模擬 service 回傳假的資料 `mockPagedResult`，確保元件有呼叫 `searchFeatures()`。

### 4. 錯誤處理

```ts
it('should handle search error', () => {
  featureService.searchFeatures.and.returnValue(throwError(() => new Error('Search failed')));
});
```
👉 確保當 service 出錯時，畫面還能正確顯示空資料，不當掉。

### 5. 測試排序功能

```ts
it('should handle sorting', () => {
  component.onSort('name');
  expect(component.sortField).toBe('name');
});
```
👉 點表頭排序欄位時，元件是否正確更新欄位與方向。

### 6. 測試切頁

```ts
it('should handle page change', () => {
  component.onPageChange(2);
  expect(component.currentPage).toBe(2);
});
```
👉 模擬切換到第 2 頁時，會觸發重新查詢。

### 7. Reset 功能

```ts
it('should reset form and search', () => {
  component.queryForm.patchValue({ name: 'Test' });
  component.onReset();
  expect(component.queryForm.get('name')?.value).toBeNull();
});
```
👉 按「清除查詢」按鈕後，是否清空表單並重新查詢。

### 8. 狀態切換測試

```ts
it('should toggle status', () => {
  component.toggleStatus(mockItem);
  expect(mockItem.status).toBe(false);
});
```
👉 點「啟用 / 停用」後，是否更新 status 並送出 API。

---

## 🔁 Service 測試怎麼寫？
和 component 不同，service 不需要畫面，只測邏輯和 HTTP：

```ts
it('should search features', () => {
  service.searchFeatures(query).subscribe(response => {
    expect(response).toEqual(mockResponse);
  });

  const req = httpMock.expectOne('/api/features/search');
  expect(req.request.method).toBe('POST');
  expect(req.request.body).toEqual(query);
});
```

### 技術重點：

- `expectOne()` 確認 API 路徑正確。
- `flush()` 回傳模擬資料。
- 驗證 HTTP 方法、請求內容、回傳結果。

---

## 💡 學完後你應該會：

1. 看懂測試在測什麼。
2. 知道如何替 component 建立 mock service。
3. 能寫出：
   - 有呼叫 API 的元件測試
   - 處理錯誤的測試
   - service 呼叫的測試
4. 能針對表單欄位、排序、分頁、重設做測試。
5. 清楚測試不是拿來看畫面，而是測邏輯。



# Angular 專案品質保證規範（Quality Assurance Standards）

這份指南是你開發 Angular 功能後的「自我檢查清單」，確保品質、效能、無障礙與良好的使用者體驗。

---

## ✅ Quality Assurance Standards 簡介

這一章的目的，是在你**開發完成**每個畫面或功能後，有一份「自我檢查清單」，確保這個功能是：

- 有寫乾淨的程式碼
- 有正確地接 API
- 有做無障礙設計（給使用輔助工具的人）
- 有考慮效能
- 有提供好用的體驗
- 有做基本測試

---

## 1️⃣ TypeScript & Angular Standards（程式碼規範）

| 檢查項目 | 解釋 |
|----------|------|
| ✅ 強型別 (`any` 不准用) | 不要用 `any`，而是自己定義 interface，例如：`FeatureItem { id: number; name: string }` |
| ✅ 所有資料都有 interface | 每個來自 API 的資料型別都寫一個 interface |
| ✅ 使用 Reactive Form 搭配驗證 | 不用 `ngModel`，用 `FormGroup`, `FormControl` 並加上 `Validators` |
| ✅ 使用 Standalone Component | 所有元件使用 Angular 18 `standalone: true` |
| ✅ 正確使用依賴注入（DI） | 用 constructor 注入 service，例如：`constructor(private service: MyService)` |
| ✅ RxJS 使用安全 | 要取消訂閱 `.unsubscribe()`，有錯誤處理 `.pipe(catchError(...))` |

---

## 2️⃣ API 整合與資料一致性

| 檢查項目 | 解釋 |
|----------|------|
| ✅ 使用 `ApiResponse<T>` 格式 | 建立共用資料格式：`{ code: number; msg: string; results: T }` |
| ✅ 判斷成功：`code === 1000` | API 呼叫成功條件 |
| ✅ 命名格式一致 | 從 snake_case 轉成 camelCase |
| ✅ HTML 中綁定名稱一致 | 不能混用 `dataList` 和 `content` |

---

## 3️⃣ 屬性命名轉換規則

| API 回傳 | Component 裡 | HTML 綁定 |
|----------|--------------|------------|
| `data_list` | `dataList` | `results.dataList` |
| `total_records` | `totalRecords` | `results.totalRecords` |

❌ 錯誤例子：
```html
<tr *ngFor="let item of results.data_list"> ← 不統一命名
```
✅ 正確例子：
```ts
this.results = {
  dataList: res.results.data_list,
  totalRecords: res.results.total_records,
};
```
```html
<tr *ngFor="let item of results.dataList"> ← 統一命名
```

---

## 4️⃣ Accessibility 無障礙檢查（WCAG 2.1 AA）

| 項目 | 說明 |
|------|------|
| ✅ Semantic HTML | 使用正確標籤如 `<button>`, `<form>` |
| ✅ ARIA Labels | 加入 `aria-label` 提示 |
| ✅ Keyboard Navigation | Tab / Enter 可操作 |
| ✅ Screen Reader | 有正確 Label 與描述 |
| ✅ Color Contrast | 色彩對比足夠 |
| ✅ Focus Management | 表單錯誤跳轉、操作後 focus 到目標 |

---

## 5️⃣ 效能檢查

| 項目 | 說明 |
|------|------|
| ✅ OnPush | 使用 `ChangeDetectionStrategy.OnPush`，提高效能：component 只有在資料變動時才重新渲染 |
| ✅ trackBy | `*ngFor` 加上 trackBy，減少 DOM 重建次數 |
| ✅ lazy loading | 路由延遲載入，，加快初始速度 |
| ✅ 縮小 bundle | 精簡 import |
| ✅ 效率佳的 DOM 操作 | 避免直接操作 DOM，用 Angular 指令方式 |

---

## 6️⃣ 測試（Testing）

| 項目 | 說明 |
|------|------|
| ✅ 單元測試 80% 以上 | 使用 Jest、Karma 等 對 component 和 service 做單元測試 |
| ✅ 整合測試 | 重要功能流程要做整合測試，實測建立/查詢/編輯 |
| ✅ 使用 axe-core | 測試無障礙，自動測試你的頁面是否通過 WCAG 標準 |
| ✅ 響應式測試 | DevTools 模擬手機與桌機 |

---

## 7️⃣ 使用者體驗（UX）

| 項目 | 說明 |
|------|------|
| ✅ 響應式設計 | Mobile First |
| ✅ Loading 狀態 | 轉圈圈、disabled |
| ✅ 清楚錯誤提示 | 顯示「請輸入姓名」等錯誤文字 |
| ✅ 操作直覺 | 元件與按鈕布局合理 |
| ✅ 匯出功能 | 提供 Excel/CSV 匯出 |

---

## 🔗 References and Tools

### 📚 文件

- `shared-components-guide.md`：共用元件設計指引
- `accessibility-testing-guide.md`：無障礙測試流程
- `general_coding_guide.instructions.md`：整體程式碼風格建議

### 🛠 常用工具

| 名稱 | 用途 |
|------|------|
| Angular 18 | 前端框架，使用 standalone component 架構 |
| ng-bootstrap | Bootstrap Angular 元件 |
| Bootstrap 5 | 響應式設計的 CSS 框架 |
| Bootstrap Icons | UI 圖示 |
| RxJS | 非同步事件處理 |
| TypeScript | 型別語言，幫助程式更安全更容易維護 |

---

## 🎯 設計開發時應遵守的模式

1. 使用 Standalone Component 架構：更簡潔、更現代化。
2. 使用 Reactive Form 管理表單與驗證
3. 將 API 呼叫寫在獨立的 Service
4. 處理所有可能的錯誤情境與顯示錯誤訊息
5. 一開始就納入 Accessibility 設計
6. Mobile First，優先設計小螢幕版，逐步擴展至桌機
7. 考慮效能與 bundle size，避免不必要資源浪費

---

## 🧠 學完後你能：

- 有一份自己的開發驗收標準
- 協助團隊建立統一寫法與格式
- 用 checklist 檢查功能品質
- 更有自信與工程師對話與協作
