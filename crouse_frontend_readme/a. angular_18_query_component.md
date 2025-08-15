# Angular 18 Frontend Query Component 教學文件（完整版）

以下內容為整合教學與範例程式碼，適用於初學者學習 Angular 18 查詢元件實作。\
本文件依照教學章節順序排列，並包含完整技術說明、程式碼與中文註解。

---

## 🔰 前言：Prompt 架構與任務概述

### Prompt 設定摘要：

```yaml
mode: 'agent'
tools: ['codebase', 'editFiles']
description: 'Create Angular 18 Frontend Query Component'
```

### 專案背景：

- 使用 Angular 18 Standalone Component 架構
- 結合 Bootstrap 5 + ng-bootstrap
- 強調 WCAG 2.1 AA 無障礙支援與響應式設計
- TypeScript 強型別

---

## 🧭 Step-by-Step 詳細教學內容整合

### ✅ Step 1: 規格分析與元件規劃

- 分析需求規格文件（功能、資料模型、API、UI）
- 規劃元件資料流與介面欄位
- 決定檔案結構與資料夾命名
- 預留可擴充欄位與無障礙屬性

### ✅ Step 2: 建立 DTO 與資料模型

- FeatureQueryDto: 查詢參數用
- FeatureDto: 回傳資料格式
- FeatureCreateDto / UpdateDto: 建立與更新用 DTO
- 共享模型引用 BaseQueryDto、ApiResponse

### ✅ Step 3: 建立共用服務架構

- 匯入 HttpErrorHandlerService
- 將所有 HTTP 錯誤統一處理
- 使用 catchError(this.errorHandler.createErrorHandler('功能查詢'))
- 統一錯誤翻譯與日誌記錄，避免每個 service 都寫 handleError()

### ✅ Step 4: HTML Template 編寫標準

- 使用 `<form>` 搭配 `ReactiveFormsModule`
- 支援 aria 屬性與 role 描述，如 role="search"
- Table header 使用 `aria-sort` 管理排序方向
- Desktop / Mobile 自動切換：桌機為 table，手機為 card list
- 匯出、查詢、重設等按鈕支援 loading 狀態與鍵盤操作

### ✅ Step 5: 實作 Component 功能邏輯

- Reactive Form 綁定欄位
- 查詢 `performSearch()` 使用 service 呼叫 API
- 排序功能透過 `onSort()` 切換欄位與方向
- 分頁處理 `onPageChange()`
- 匯出 `onExport()` 建立 a 標籤下載 Excel 檔
- 切換啟用狀態 `toggleStatus()` 呼叫後端更新
- 排序圖示使用 `getSortIcon()` 根據當前狀態切換圖示
- 使用 `trackByFn` 提升 ngFor 效能

### ✅ Step 6: SCSS 設計標準

- 使用 BS5 變數與自定義變數 `$table-max-height`, `$mobile-breakpoint`
- 強調 focus-visible 樣式強調無障礙設計
- 支援印刷模式（@media print）與高對比模式（prefers-contrast）
- 使用 .enhanced-card、.query-form、.status-indicator 統一元件風格
- 所有按鈕與 form-control 使用 BS5 標準 focus 樣式調整

### ✅ Step 7: 單元測試撰寫

#### 7.1 Component 測試：

- 建立 `feature-query.component.spec.ts`
- 模擬查詢成功與錯誤
- 排序、分頁、重設、匯出、切換狀態皆有測試
- 測試 HTML aria-label 與鍵盤互動（Enter/空白鍵）
- 檢查桌機/手機是否正確顯示對應 layout

#### 7.2 Service 測試：

- 建立 `feature.service.spec.ts`
- 測試 POST 查詢、GET 單筆、匯出
- 模擬錯誤並驗證錯誤處理是否正確

### ✅ Step 8: Routing 與模組整合

#### 8.1 FeatureRoutingModule

- 使用 lazy loading 與 `loadComponent()` 載入
- 支援 query, create, edit, detail, default redirect

#### 8.2 App Routing 整合

- `app.routes.ts` 中加入：

```ts
{
  path: 'features',
  loadChildren: () => import('./features/feature/feature-routing.module')
    .then(m => m.FeatureRoutingModule),
  canActivate: [AuthGuard] // 如需驗證登入
}
```

### ✅ Step 9: 元件註解與無障礙清單

#### 9.1 Documentation

- 使用 `/** ... */` 在 component 上說明用途、支援功能、可存取性層級等
- 加入使用範例、支援功能敘述（篩選、匯出、可鍵盤排序、RWD）

#### 9.2 Accessibility Checklist

- ✅ Semantic HTML 結構完整
- ✅ aria-label 說明齊全
- ✅ 支援鍵盤導航 + 觸發排序
- ✅ 螢幕閱讀器支援
- ✅ 高對比配色與 focus 管理
- ✅ 行動版 RWD 支援 touch 操作
- ✅ 載入狀態與查無資料提示明確

### ✅ Step 10: 品質保證清單 QA Checklist

#### TypeScript / Angular

- ✅ 無 any，強型別
- ✅ DTO interface 明確
- ✅ ReactiveForms 驗證完整
- ✅ 使用 DI 注入 HttpClient, ErrorHandler

#### API 整合

- ✅ API response 統一使用 `ApiResponse<T>`
- ✅ 後端 snake\_case 轉 camelCase
- ✅ 命名一致，如 `results.dataList`
- ✅ 頁面上不出現混用 `content`, `data_list`, `dataList`

#### 可存取性

- ✅ 使用 `<fieldset>`, `<legend>`
- ✅ 所有 input 元素具備 label + aria-describedby
- ✅ 排序欄 header 使用 `aria-sort` 管理
- ✅ 所有互動按鈕具備 aria-label 說明

#### 效能

- ✅ 使用 `ChangeDetectionStrategy.OnPush`
- ✅ `trackByFn()` 提升效能
- ✅ lazy load component

#### 測試

- ✅ 單元測試覆蓋主要流程
- ✅ Service 錯誤測試涵蓋
- ✅ 使用 axe-core 測試 aria label 正確性

#### 使用者體驗

- ✅ 查詢、重設、匯出狀態明確
- ✅ 空狀態提示
- ✅ 響應式設計：Table + Card Layout

---

## 📎 附件與參考資源

- Shared Component Guide
- Accessibility Testing Guide
- Angular Style Guide
- Bootstrap Icons
- RxJS 官方文件

---

## 📍 開發者備忘

1. 嚴格檢查命名一致性（`dataList` vs `content`）
2. 所有頁面須支援桌機 + 手機
3. 未登入或權限不足須導回登入
4. template 顯示 loading / empty 狀態必須清晰
5. 點擊查詢按鈕與 enter 鍵行為一致
6. 測試至少須涵蓋基本流程 + 錯誤處理
7. 無障礙性與 tab/focus 行為需完整驗證

---

> 本教學由 ChatGPT 製作，整合 `create_frontend_query_component.prompt.md` 全內容， 並加入中文逐段講解與技術層級說明，供初學者學習 Angular 18 專案開發與實作查詢元件之用。

