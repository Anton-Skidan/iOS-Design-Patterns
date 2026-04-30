
NetworkingDemo

Implements a scalable networking layer using:

* Strategy Pattern
* Adapter Pattern
* Clean Architecture

---

## Project Structure

Core/
  DI/
  Navigation/
  UI/
  Models/

Features/
  NetworkingDemo/
    Data/
    Domain/
    Presentation/
    Repository/
    DI/

## Strategy Pattern

Defines interchangeable networking implementations:

* `NetworkSession` — real API calls
* `MockSession` — mock responses

protocol BaseNetworkingSessionProtocol {
    func request(endpoint: Endpoint) async throws -> Data
}

Why:
* Switch implementations easily
* Improve testability
* Remove dependency on concrete networking layer

---

## Adapter Pattern

Used in `NetworkClientServiceImp` to transform raw data into models:

protocol NetworkClientProtocol {
    func request<T: Decodable>(_ endpoint: Endpoint) async throws -> T
}

Why:

* Decouple networking from decoding
* Keep domain & presentation clean
* Reusable abstraction for API layer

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
NetworkSession (Strategy)

---

## trade-offs

### Pros

* Flexible and testable
* Clear separation of concerns
* Easy to extend

### Cons

* More boilerplate
* Higher initial complexity

---
