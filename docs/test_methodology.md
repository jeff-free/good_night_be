# Test Methodology
- Test pyramids:
  ![Test pyramid](https://images.thoughtbot.com/rails-test-types-and-the-testing-pyramid/JH3Bd0ZOQaWZllZcE1Mg_rails-test-types.png)
  - Request test as intergration test
    - Covers routes as well.
  - Unit test
- Principles:
  - Fast
    - Mock behaviors from dependencies. e.g.
      - Mock ORM classes instead of performing real query:
        ```
        allow(ActiveRecord::Base).to receive(:find).and_return(double))
        ```
  - Complete
  - Reliable
  - Isolated
    - [Let's not](https://thoughtbot.com/blog/lets-not)
    - [avoid_let_spec](https://github.com/thoughtbot/guides/blob/b1399bbfd33acca56746098a22fe8b4aaae51110/testing-rspec/avoid_let_spec.rb)
    - [avoid using before and let](https://www.slideshare.net/BruceLi2)
  - Maintainable
  - Expressive
    - DAMP against DRY: Descriptive and Meaningful phrases

## RSpec DAMP Best Practices: Focused, Explicit, Avoiding Hidden Setup

### Worth noting upfront
> I prefer DAMP over DRY because it is more explicit and easier to understand, and it's more maintainable to team members other than the author. 
> However, I don't mind any kind of test methodology at all, as long as it is used consistently and the team is aware of it.

**DAMP (Descriptive And Meaningful Phrases)** in RSpec is a methodology focused on maximizing test **clarity** and **explicitness**, even at the expense of some repetition. The key point is to *avoid hidden setup*, especially within `let` and `before`, because these abstractions often obscure intent and make tests harder to understand and maintain.[^1][^5]

### DAMP vs. DRY in RSpec

- **DRY** (Don’t Repeat Yourself) encourages using helpers like `let` and `before` to share code and reduce duplication, but can result in unreadable tests if overused.
- **DAMP** advocates more explicit setup and actions inside each `it` example—even if duplicated—so every test is self-contained, readable, and meaningful. Clarity trumps brevity here.[^5][^1]

***

### DAMP Principles in Practice

#### 1. Avoid Overuse of `let` and `before`

- Do *not* put most (or all) setup in `let` blocks or `before` hooks, especially if complex.
- Setup hidden in these blocks makes it difficult to understand test context at a glance.

**Instead:**
Write setup inside each `it` block—even if repeated—so the test reads as a complete specification in itself.

#### Example — NOT DAMP:

```ruby
describe Order do
  let(:order) { Order.new(status: "new", items: []) }
  before { order.calculate_total }

  it "returns zero for empty orders" do
    expect(order.total).to eq(0)
  end
end
```

- Here, setup is hidden in `let` and `before`, so the context is not immediately clear.


#### Example — DAMP:

```ruby
describe Order do
  it "returns zero for empty orders" do
    order = Order.new(status: "new", items: [])
    order.calculate_total
    expect(order.total).to eq(0)
  end
end
```

- All setup and action are explicit within the example; it’s obvious *what* is being tested and *how*.

***

#### 2. Make Each Example Standalone and Descriptive

- Each `it` block should fully show its scenario so it can be read and understood independently.
- DAMP examples *document* behavior, not just test code.


#### 3. Use DAMP During Initial Test Writing

- The RSpec style guide recommends starting with DAMP—write tests with setup and expectation in the example block, even if duplicated.
- Only refactor for DRY *after* tests are working and you are confident that refactoring won’t sacrifice clarity.[^1][^5]

***

### Why Avoid `let` and `before` in DAMP?

- **Hidden logic:** Test setup is separated from the example, so readers must search through the file for context.
- **Ambiguous intent:** The real scenario being tested is often unclear.
- **Harder maintenance:** Refactoring or debugging tests means checking multiple places for what’s being run.

***

### DAMP Summary Table

| Principle | DAMP Example | DRY Example (Avoid) |
| :-- | :-- | :-- |
| Explicit Context | Setup inside `it` block | Setup in `let`/`before` |
| Standalone Specs | No dependencies on other examples | Shares setup across examples |
| Clear Intent | Every example describes its own scenario | Intent can be obscured by helpers |


***

## RSpec DAMP 實踐：明確、顯性，避免隱式設定

### 前言
> 我並不排斥任何測試方法論，只要團隊一致使用，並且團隊成員都了解其意義，就是好的測試方法。在這個基礎下，我個人偏好 DAMP 多於 DRY，因為它更明確、更易讀，更容易讓團隊成員理解測試的意圖，也更容易維護。

在 RSpec 測試裡，DAMP（具描述性和有意義的語句）方法論強調：**避免過度使用 let、before 等隱式設定，讓每個 it 測試都能自我解釋、易讀、易維護**。[^5][^1]

### DAMP 與 DRY 的區別

- **DRY**（不要重複自己）：善用 let、before 來共用程式碼，減少重複。
- **DAMP**則把清楚、明白放第一，寧願重複，也要讓每一個 it 讀起來就是一個完整、獨立、可理解的情境。

***

### DAMP 方法論操作要點

#### 1. 少用 let / before

- 不要讓全部的設定都藏在 let 和 before。
- 設定藏起來，讀測試要往返檢查，降低可讀性。
- 建議：**setup 放到 it 裡面，讓人一眼明白測試行為。**


#### ✔ 範例 — 非 DAMP

```ruby
describe Order do
  let(:order) { Order.new(status: "new", items: []) }
  before { order.calculate_total }

  it "空訂單總額應為 0" do
    expect(order.total).to eq(0)
  end
end
```

- 上面範例 setup 被 let 和 before 隱藏，測試語意不夠直接。


#### ✔ 範例 — DAMP

```ruby
describe Order do
  it "空訂單總額應為 0" do
    order = Order.new(status: "new", items: [])
    order.calculate_total
    expect(order.total).to eq(0)
  end
end
```

- 一切 setup 都在 it 裡，意圖清楚。

***

#### 2. 每個範例獨立、具描述性

- 每個 it 要自帶情境，不依賴 let、before。
- DAMP 測試是可直接作為規格文件，用於溝通行為。


#### 3. 寫測試時先 DAMP，再依需要整理成 DRY

- Style guide 建議：**先 explicit（DAMP），有信心後再稍微整理（DRY），但勿犧牲可讀性**。[^1][^5]

***

### DAMP 為何避免 let / before？

- **邏輯藏起來：**要了解測試前因後果很困難。
- **意圖不明：**一定要對 helper 熟悉才懂測試目的。
- **維護困難：**更動時容易漏掉關聯設定。

***

### DAMP 重點整理表

| 準則 | DAMP 範例（建議） | DRY 範例（不建議） |
| :-- | :-- | :-- |
| 情境顯性 | setup 都在 it 裡 | setup 藏在 let / before |
| 範例獨立 | 每個 it 都能自我說明 | 範例間依賴共用 setup |
| 行為明確 | it 內即展現場景，溝通意圖 | 需理解 helper 才懂測試行為 |


***

**參考來源**
[^5][^1]

<div style="text-align: center">⁂</div>

[^1]: https://veerpalbrar.github.io/blog/2021/08/30/Understanding-RSpec-Best-Practices

[^2]: https://www.reddit.com/r/ruby/comments/97cotl/rspec_model_tests_best_practices/

[^3]: https://stackoverflow.com/questions/6340315/rails-view-controller-testing-with-rspec-best-practices

[^4]: https://www.betterspecs.org

[^5]: https://blog.mergify.com/rspec-test/

[^6]: https://cursor.directory/rspec-best-practices

[^7]: https://github.com/abinoda/rspec-best-practices

[^8]: https://thoughtbot.com/blog/a-journey-towards-better-testing-practices

[^9]: https://www.fullstack.com/labs/resources/blog/testing-in-rails-rspec-tips-and-tricks


