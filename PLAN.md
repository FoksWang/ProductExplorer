# Product Explorer implementation plan

Build a small SwiftUI product browser within the 7–8 hour assignment budget.

## Implementation

- [x] Set up the iOS 16 project, shared scheme, test plan and launch test.
- [x] Fetch [DummyJSON products](https://dummyjson.com/products?limit=0) using URLSession, async/await and Codable. Validate HTTP responses.
- [x] Show a product list with loading, empty, failure and retry states. Open details with the product name, price and description.
- [x] Extract ProductRow and share ProductImage between the list and details. Keep navigation in the list and show a placeholder when an image is unavailable.
- [x] Combine case-insensitive title search with category filtering. Keep the picker accessible during search and allow users to clear filters.
- [x] Add a toolbar button to switch both screens between light and dark mode. Persist the choice with AppStorage.
- [x] Fetch from the network first. Save successful responses as JSON in Application Support and fall back to saved products on connectivity failures.
- [x] Add unit tests for decoding, filtering, cache writes and offline behavior with and without saved data.
- [x] Enable UI testing and cover theme switching and detail navigation in a single launch.
- [x] Review the diff and document setup, trade-offs, verification and AI assistance in [README.md](README.md).

## Final checks

- [x] Build and run the shared test plan on an iPhone 12 simulator with iOS 16.0 and Xcode 26.6. All 12 unit tests and one UI test passed.

Additional checks used a separate simulator build. Connectivity failures were simulated by making the API throw a network error. The extra test code is not part of the submitted project.

- [x] Search for “Red”, select Beauty, open Red Lipstick and return. Verify that both filters remain active.
- [x] Inspect the list and detail layouts in both themes. Relaunch to verify the saved preference.
- [x] After a successful load, simulate an offline relaunch and verify browsing, filtering and detail navigation.
- [x] Simulate an offline first launch with no cache. Verify that Retry loads products once the API is available.
