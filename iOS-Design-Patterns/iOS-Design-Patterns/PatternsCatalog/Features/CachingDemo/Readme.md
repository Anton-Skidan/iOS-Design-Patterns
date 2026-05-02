CachingDemo

Implements a caching layer on top of networking using:

* Decorator Pattern
* Clean Architecture

---

## Project Structure

Core/
DI/
Navigation/
UI/
Models/

Features/
CachingDemo/
Data/
Presentation/
DI/

---

## Decorator Pattern

Adds caching behavior without modifying existing networking logic.

`CachedSession` wraps `BaseNetworkingSessionProtocol`:

```swift
final class CachedSession: BaseNetworkingSessionProtocol {
    private let wrapped: BaseNetworkingSessionProtocol
    private var cache: [String: Data] = [:]
    
    init(wrapped: BaseNetworkingSessionProtocol) {
        self.wrapped = wrapped
    }
}
```

Used with:

* `NetworkSession` — real network implementation
* `MockSession` — mock implementation

---

## Why

* Extend behavior without changing existing code
* Reuse the same networking, repository, and use case layers
* Keep caching logic isolated
* Improve performance by avoiding redundant network calls

---

## 🔄 Data Flow

ViewModel
↓
UseCase
↓
Repository
↓
NetworkClient (Adapter)
↓
CachedSession (Decorator)
↓
NetworkSession (Strategy)

---

## trade-offs

### Pros

* No changes to existing networking layer
* Reusable and composable
* Follows Open/Closed Principle

### Cons

* In-memory only (no persistence)
* No cache invalidation strategy (TTL not implemented)
* Additional abstraction layer

---

## Notes

Caching is implemented at the **raw data layer**, not at the model level.

This avoids coupling caching logic with encoding/decoding and keeps the decorator fully reusable.
