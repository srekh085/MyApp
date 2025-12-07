# Swift & SwiftUI Best Practices

This file summarizes Apple Swift and SwiftUI best practices for writing idiomatic, maintainable, and efficient code.

---

## 1. General Swift Best Practices

### Naming Conventions
- Use **UpperCamelCase** for types (`struct`, `class`, `enum`, `protocol`).
- Use **lowerCamelCase** for variables, functions, and properties.
- Use **descriptive names**, even if long, rather than abbreviations.
- Constants: `let` for immutable values.
- Avoid Hungarian notation or prefixes.

### Optionals & Safety
- Avoid force unwrapping (`!`) whenever possible.
- Prefer optional binding (`if let`, `guard let`) or nil coalescing (`??`).
- Use `try?` or `do-catch` for error handling.

### Structs vs Classes
- Prefer **structs** for value types.
- Use **classes** only when reference semantics are required.
- Keep classes final unless subclassing is intended.

### Functions & Code Structure
- Keep functions **small and focused** (single responsibility).
- Use **parameter labels** for clarity.
- Prefer **pure functions** when possible.
- Group related functions using extensions.

### Concurrency
- Prefer **async/await** over completion handlers.
- Avoid blocking the main thread.
- Use `Task {}` for lightweight asynchronous tasks.

### Collections & Loops
- Prefer Swift standard library methods: `map`, `filter`, `reduce`, `compactMap`.
- Use `for-in` loops over traditional C-style loops.
- Avoid index-based loops unless necessary.

### Error Handling
- Use Swift `Error` protocol for custom errors.
- Use `throws` functions instead of returning error codes.
- Always handle errors explicitly.

---

## 2. SwiftUI Best Practices

### State Management
- Use `@State` for local view state.
- Use `@Binding` for passing state to child views.
- Use `@ObservedObject` or `@StateObject` for observable models.
- Use `@EnvironmentObject` for app-wide shared data.

### View Composition
- Break complex views into **small reusable subviews**.
- Use `ViewBuilder` and modifiers for clean, declarative code.
- Avoid deeply nested views; prefer separate structs.

### Layout & Modifiers
- Use `VStack`, `HStack`, `ZStack` appropriately.
- Prefer modifiers (`.padding()`, `.background()`) for readability.
- Avoid hardcoded sizes; use flexible layouts (`.frame(maxWidth: .infinity)`).

### Performance
- Minimize recomputation by using `@StateObject` for models.
- Use `EquatableView` or `id` for large lists to optimize diffing.
- Avoid unnecessary redraws; prefer computed properties over `onAppear` updates.

### Accessibility
- Use `.accessibilityLabel`, `.accessibilityValue`, `.accessibilityHint`.
- Prefer system fonts and dynamic type support.
- Ensure interactive elements are accessible with VoiceOver.

### Animations
- Prefer SwiftUI implicit animations for simple transitions.
- Use `withAnimation {}` blocks for explicit animations.
- Keep animations subtle and performant.

---

## 3. Resources for Reference

- Swift API Design Guidelines: [https://www.swift.org/documentation/api-design-guidelines/](https://www.swift.org/documentation/api-design-guidelines/)
- Swift Language Reference: [https://docs.swift.org/swift-book/](https://docs.swift.org/swift-book/)
- SwiftUI Documentation: [https://developer.apple.com/documentation/swiftui](https://developer.apple.com/documentation/swiftui)
- Apple Human Interface Guidelines: [https://developer.apple.com/design/human-interface-guidelines/](https://developer.apple.com/design/human-interface-guidelines/)
- Swift Documentation: [https://developer.apple.com/documentation/swift](https://developer.apple.com/documentation/swift)