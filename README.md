# EasyDates

A lightweight Swift package that reduces your workload by providing custom date modifiers without requiring you to create them.

## Requirements

- iOS 15.0+ / macOS 12.0+
- Swift 6.2+

## Installation

### Swift Package Manager

Add the package to your project using Xcode:

1. Open your project in Xcode
2. Go to **File → Add Packages…**
3. Enter the repository URL:
```swift
https://github.com/elyangutierrez/EasyDates.git
```

## Usage

EasyDates offers different custom modifiers such as day checking, date comparisons, date chaining,
and interval checking. Using these modifiers is as simple as:

```swift
import EasyDates

let today : Date = .now

if today.isThursday {
  // do something here...
}

if today == Date().next(.friday).at("12:30") {
  // do something else here...
}
```


