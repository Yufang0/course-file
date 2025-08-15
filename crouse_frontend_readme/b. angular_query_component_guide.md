
# 👨‍💻 初學者教學：建立 Angular 查詢元件（單一表 + 分頁 + 搜尋功能）

這份說明是幫助你理解 `.github/prompts/create_frontend_single_file.prompt.md` 文件的內容。你會學會如何一步步建立一個有搜尋表單、查詢結果、分頁功能的 Angular 前端元件，而且具備實戰價值和好維護的架構。

---

## ✅ 簡介：這份 Prompt 要做什麼？

這份 prompt 是一個「任務指令」，主要目的如下：

📌 **任務目標：** 建立一個查詢單一資料表的元件，支援搜尋欄位、分頁顯示，以及畫面響應式（RWD）與無障礙。

你會學到的技術包含：

- Standalone Angular Component
- Reactive Form 表單處理
- 與後端 API 用 POST 方法互動
- 查詢條件、資料清單的資料建模（DTO/VO）
- 駝峰與蛇形命名轉換（camelCase ↔ snake_case）
- Loading spinner、錯誤訊息 Dialog
- RxJS 處理非同步資料流程

---

## 🧭 開發流程簡介

### Step 0：先跟使用者確認查詢需求
建立元件前，要先問這幾個問題：
- 查詢條件有哪些？
- 顯示結果要顯示哪些欄位？
- 是否需要分頁？每頁幾筆？

這會影響你的表單、資料結構與 UI 呈現方式。

---

### Step 1：建立查詢元件

你要開一個新的 Angular Standalone Component，並做到以下事情：

| 項目 | 說明 |
|------|------|
| ✔️ 查詢條件表單 | 使用 Reactive Form 和 FormBuilder 建立 |
| ✔️ 結果表格 | 顯示 API 回傳的資料 |
| ✔️ 分頁功能 | 用 ng-bootstrap 分頁元件 |
| ✔️ 查詢按鈕 | 使用 `ngSubmit` 送出查詢 |
| ✔️ 清除按鈕 | 重設表單欄位 |
| ✔️ Loading 與錯誤提示 | 用 spinner、DialogService 處理 UX |
| ✔️ 無障礙 + RWD | 所有畫面都要可鍵盤操作、響應式適配手機桌機 |

⚠️ **記得把新頁面加到 `app.routes.ts` 裡，讓它可以透過網址開啟。**

---

### Step 2：建立 TypeScript 的 VO / DTO 接口（與 Java 對應）

這裡就是建立與後端對應的資料結構：

```ts
export interface FeatureNameQueryRequest {
  page?: number;
  pageSize?: number;
  name?: string;
  code?: string;
  isActive?: boolean;
}
```

```ts
export interface FeatureNameDto {
  id?: number;
  name?: string;
  code?: string;
  createTime?: string;
}
```

```ts
export interface FeatureNameQueryResponse {
  dataList: FeatureNameDto[];
  totalRecords: number;
}
```

🧠 補充：前端用駝峰式（camelCase），送到後端前會自動轉換為蛇形（snake_case）！

---

### Step 3：建立查詢 Service

建立 `feature-name.service.ts`，負責發送 POST 查詢請求，並把 request 轉成蛇形命名：

```ts
this.http.post<FeatureNameQueryResponse>(url, this.camelToSnake(request))
```

```ts
private camelToSnake(obj: any): any {
  // 將 key 的大寫轉成底線 + 小寫
}
```

這樣你的前端就不用手動轉換欄位名！

---

### 🆘 如果遇到 JIT Compilation 錯誤怎麼辦？

常見錯誤解法：

1. **Import 順序要正確**
2. **不要有循環依賴（VO 引入了自己）**
3. **清除 node_modules/.cache 並重啟 Angular**

---

## 💪 學完後你能做什麼？

- ✅ 能建立有查詢 + 分頁的實戰元件
- ✅ 能連接實際 API 做資料查詢
- ✅ 能拆分 Service / VO / Component，並轉換命名格式
- ✅ 能根據需求自由調整欄位、介面、驗證、API
- ✅ 更熟悉 Angular 專案架構與開發流程

---

如果你要我根據這份教學直接產出一個可運作的 Angular Query Component 範例，只要說一聲，我可以幫你生成 🔧
