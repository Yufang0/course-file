
# Step 4: 建立 Standalone Component 並整合 Dialog

## 🧱 這段程式的架構分成幾大部分：

| 區塊              | 功能                   |
| --------------- | -------------------- |
| `Component` 類別  | 管理整體功能邏輯與畫面狀態        |
| `FormGroup`     | 定義查詢條件表單欄位           |
| `Service`       | 負責呼叫 API，將資料送出並接回資料  |
| `DialogService` | 用來顯示成功或錯誤的提示框（UX 提升） |
| `Observable`    | 非同步串接資料後，資料會自動顯示在畫面上 |

---

## 🎓 什麼是 Standalone Component？

簡單來說：**不需要寫進 NgModule 就能用的元件**

```ts
@Component({
  standalone: true, // ✅ 這行是關鍵
  ...
})
export class FeatureNameQueryComponent
```

---

## 🧩 表單怎麼產生？

使用 Angular 的 `FormBuilder` 幫你快速建立查詢表單：

```ts
this.queryForm = this.fb.group({
  code: [''],   // 查詢欄位 1：代碼
  name: ['']    // 查詢欄位 2：名稱
});
```

這樣就可以在 HTML 裡面用：

```html
<input formControlName="code">
<input formControlName="name">
```

---

## 📤 怎麼送出查詢？

當你按下「查詢」按鈕時：

```ts
onSubmit(): void {
  this.page = 1;            // 查詢時重設為第 1 頁
  this.fetchResults();      // 呼叫查詢
}
```

查詢邏輯在這裡：

```ts
fetchResults(): void {
  const { code, name } = this.queryForm.value;
  const request: FeatureNameQueryRequest = {
    code, name, page: this.page, pageSize: this.pageSize
  };

  this.results$ = this.featureNameService.getResults(request).pipe(
    tap(...),              // 查詢成功要做的事
    catchError(...),       // 查詢錯誤要做的事
    finalize(...)          // 無論成功失敗最後都會做的事
  );
}
```

---

## ⛓️ 為什麼用 `Observable` 呢？

因為 Angular 常見的資料取得流程是「非同步」的，Observable 可以讓我們：

* 當資料來的時候自動更新畫面（搭配 `async` pipe）
* 可以串接很多操作（像是 catchError、tap 等）

---

## 🧨 如果失敗怎麼辦？

我們用 `catchError()` 來捕捉錯誤，再搭配 `DialogService` 顯示錯誤對話框：

```ts
catchError((error) => {
  this.dialog.error('查詢失敗', this.getErrorMessage(error));
  return of(空資料結構);
})
```

## 📦 Dialog Service 教學：讓使用者知道成功或失敗！

### 💡 用途
DialogService 負責顯示提示視窗，常見用於：
- ✅ 查詢成功提示（共幾筆）
- ❌ 查詢失敗提示（錯誤訊息）

### ✅ 怎麼使用？

#### 1. 建構子注入 DialogService
```ts
constructor(
  private fb: FormBuilder, 
  private featureNameService: FeatureNameService, 
  private dialog: DialogService
) {}
```

#### 2. 成功對話框
```ts
this.dialog.success('查詢成功', `共找到 ${response.total} 筆資料`);
```

#### 3. 錯誤對話框
```ts
this.dialog.error('查詢失敗', this.errorMessage);
```

#### 4. RxJS 管道整合
```ts
this.results$ = this.service.getResults(request).pipe(
  tap((res) => this.dialog.success('操作成功', '取得資料')),
  catchError((err) => {
    this.dialog.error('操作失敗', this.getErrorMessage(err));
    return of(defaultValue);
  })
);
```

---

## 🧠 Angular 模板語法錯誤：async 用錯會報錯

### ❌ 錯誤範例
```html
<div *ngIf="!isLoading && (results$ | async as results)"> <!-- 括號錯誤：會導致無法編譯 -->
```

### ✅ 正確語法
```html
<div *ngIf="!isLoading && (results$ | async) as results">
  <div *ngFor="let item of results.items">
    {{ item.name }}
  </div>
  <ngb-pagination [collectionSize]="results.total"></ngb-pagination>
</div>
```

### 🎯 關鍵觀念
1. `async` 要包在括號內再用 `as`
2. 用 `results?.items || []` 避免 undefined
3. 模板裡不要混用 `results$` 與 `results`

---

## 🛠️ 常見錯誤修正

### ❗ null 檢查
```html
<div *ngFor="let item of results.items"> <!-- 可能錯 -->
<div *ngFor="let item of results?.items || []"> <!-- 正確 -->
```

### ❗ 錯誤綁定語法
```html
<button [disabled]="isLoading"> <!-- 正確寫法 -->
```

---

## 📋 查詢元件開發檢查清單

### 🔸 檔案結構
- [ ] `.component.ts` / `.service.ts` / `.vo.ts` 命名一致
- [ ] 有 `.html` 與 `.scss`

### 🔸 程式邏輯
- [ ] DialogService 有注入
- [ ] 使用 `Observable.pipe + catchError`
- [ ] `async` pipe 寫法正確
- [ ] HTML 與 VO 屬性一致

### 🔸 功能測試
- [ ] 查詢按鈕可用
- [ ] 分頁可切換
- [ ] 有 loading 提示
- [ ] 有成功與錯誤 Dialog

### 🔸 編譯確認
- [ ] 無 TypeScript / Angular 編譯錯誤
- [ ] 模板語法正確
- [ ] `ng serve` 可啟動

---

## 🎉 成功案例總結：department-query 修正

| 修正內容 | 說明 |
|----------|------|
| ✅ 解決 Import 順序錯誤 | Angular 模組載入順序影響編譯 |
| ✅ async pipe 語法修正 | 使用正確括號與 alias |
| ✅ 統一 VO 屬性 | 確保 HTML 與變數一致 |
| ✅ 導入 Dialog | 增加查詢體驗提示 |
| ✅ 完善錯誤處理 | catchError + 預設空資料回傳 |
