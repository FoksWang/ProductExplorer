# Product Explorer implementation plan

Build a small SwiftUI product browser within the 7–8 hour assignment budget.

## Implementation

- [x] Set up the iOS 16 project, shared scheme, test plan and launch test.
- [ ] Fetch [DummyJSON products](https://dummyjson.com/products?limit=0) using URLSession, async/await and Codable. Validate HTTP responses.
- [ ] Show a product list with loading, empty, failure and retry states. Open details with the product name, price and description.
- [ ] Reuse a ProductImage view for list thumbnails and a larger detail image. Reserve space while loading and show a placeholder if the image is missing or unavailable.
- [ ] Combine case-insensitive title search with category filtering. Allow users to clear filters when there are no matches.
- [ ] Add a light/dark switch at the top of the list. Apply it across screens and persist the choice with AppStorage.
- [ ] Fetch from the network first. Save successful responses as JSON in Application Support and fall back to saved products on connectivity failures.
- [ ] Add unit tests for decoding, filtering, cache writes and offline behavior with and without saved data.
- [ ] Review the diff and document setup, trade-offs, verification and AI assistance in README.md.

## Final checks

- [ ] Build and run the tests on iOS 16. Check the layout on an iPhone 12 simulator.
- [ ] Search, filter, open details and return. Confirm the filters remain active.
- [ ] Check both screens in light and dark mode. Relaunch to verify the preference.
- [ ] After a successful load, relaunch offline. Verify browsing, filtering and details still work. Images may show placeholders.
- [ ] Launch offline with no saved data, reconnect and verify Retry.
