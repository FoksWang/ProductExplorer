# Product Explorer

A SwiftUI app for browsing the [DummyJSON product catalog](https://dummyjson.com/products?limit=0). Combine title search and category filtering in either order. Tap a product to see its image, price and description. The toolbar button switches both screens between light and dark mode and remembers the choice.

## Run

1. Open `ProductExplorer.xcodeproj` in Xcode. I used Xcode 26.6.
2. Select the shared `ProductExplorer` scheme and an iPhone 12 or newer running iOS 16 or later.
3. Press **⌘R** with an internet connection for the first load. No API key or third-party packages are required.

## Design and trade-offs

- **Local search and filtering.** The app fetches the full catalog with only the fields it needs. This keeps search and filtering available offline. A larger catalog would warrant pagination and a different offline strategy.
- **Reusable views.** `ProductListView` owns navigation. `ProductRow` only presents a product, so another screen can choose its own tap action. Both screens use `ProductImage` and the same USD price format. USD is an assumption because the response has no currency field.
- **Data access.** `ProductListViewModel` depends on `ProductFetching`. `ProductRepository` decides when to use the network or disk. This keeps storage decisions out of the views and lets tests substitute an API stub.

## Offline behavior

After a successful fetch, `ProductCache` writes a JSON snapshot atomically to Application Support. A failed write still lets the user browse the fresh response. On a connectivity failure, the repository loads the last saved snapshot. If it is missing or unreadable, the app shows the network error and a **Retry** button. HTTP and decoding errors remain visible.

Cached prices may be stale. The app does not show a freshness indicator or persist image files, so images may appear as placeholders offline.

## Verification

Press **⌘U** to run the shared test plan. On an iPhone 12 simulator running iOS 16.0, all 12 Swift Testing unit tests and one XCUITest passed.

- Unit tests cover decoding, combined filters, cache persistence and offline recovery without calling the live API.
- The UI test toggles the theme twice and opens a product with a nonempty title. It needs a reachable API or a populated cache.

To check offline browsing, load the catalog online, quit the app, disconnect and relaunch. Try searching, changing the category and opening a product. See [PLAN.md](PLAN.md) for the additional checks performed.

## AI assistance

I used Codex to draft Swift code and tests, review changes, run simulator checks and prepare documentation. I reviewed each proposal against the user flows and the time budget.

- **Architecture.** Codex proposed lightweight MVVM with a repository and folders organized by technical layer. I kept the architecture and asked to group files by feature. The catalog’s models, views and data access code now live together under `ProductCatalog`.
- **Filtering.** Codex initially put search and category filtering in the view model. I asked to isolate those rules in `ProductFilter`. I could then test both filters together without launching the UI or calling the API.
- **SwiftUI layout.** The first draft used an inline `Group` for loading, success and error states. I suggested moving the switch into a private `@ViewBuilder` property. That keeps the navigation and toolbar setup easy to follow in `body`.
- **Category modeling.** Codex suggested `String` for `category`. I asked whether an enum would give us useful type safety. Since the API defines the categories and the app handles them uniformly, I kept `String`. New categories appear in the picker without an app update.
- **Storage.** Codex proposed a JSON cache. I considered Core Data for future growth, then checked how the app actually reads and writes data. Each refresh replaces the entire catalog, so one atomic file write supports offline browsing without a database schema.
- **Search interaction.** The proposed toolbar picker disappeared when I activated search. I asked to keep both controls available and moved the picker into the list. On the simulator, I verified that users could search or filter first without losing their selections.
- **Offline recovery.** The first cache implementation returned an empty catalog when the file was missing. I wanted users to be able to retry a failed first load, so I changed the cache to report read failures. Repository tests verify that saved products remain available offline and that a missing cache preserves the network error.
- **UI testing.** Codex’s draft used separate app launches for theme switching and navigation. I proposed a single smoke test with stable accessibility identifiers. It now finds `themeToggle` even as its label changes, restores the original theme and opens a product in one launch.
