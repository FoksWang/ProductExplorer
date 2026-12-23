# Product Explorer

## Development

- Support iOS 16 and later on iPhone 12 and newer. Use SwiftUI and Apple frameworks only.
- Organize code by feature under `ProductExplorer/Features/ProductCatalog`.
- Use lightweight MVVM. Keep views focused on presentation and the repository responsible for data access.
- Derive search and filter results from the loaded products. Keep navigation outside reusable rows.
- Use `AsyncImage` for product images. Keep product information readable if an image fails to load.

## Workflow

- Follow `PLAN.md` one step at a time. Keep changes small and easy to explain.
- After code changes, build the shared `ProductExplorer` scheme and run the relevant tests. Report any checks skipped.
- Use Swift Testing for unit tests. Keep tests independent of the live API.
- Leave commits and pushes to the developer unless explicitly requested.
