![Banner](Assets/banner.png)

<div align="center">
  <h1 align="center">Ghibli Movies</h1>
  <strong>₊˚ʚ 🌱 ₊˚✧ ﾟ.⛩️</strong>
</div>
<div align="center">
  A modern SwiftUI app for browsing Studio Ghibli films with favorites, search, and theme customization
</div>

## 🛠️ Requirements

- iOS 26+
- Xcode 26.0.1+
- Swift 6

## 📌 Features

<div style="display: flex; gap: 40px; align-items: flex-start;">
  <div style="flex: 1;">
    <h3>Movie List</h3>
    <p>Browse all Studio Ghibli films fetched from the Ghibli API</p>
    <img src="Assets/movies-light-mode.gif" height="600" style="border-radius: 15px;">
  </div>

  <div style="flex: 1;">
    <h3>Movie Details</h3>
    <p>View detailed information about each film with async image loading</p>
    <img src="Assets/movie-details-light-mode.gif" height="600" style="border-radius: 15px;">
  </div>
</div>

<div style="display: flex; gap: 40px; align-items: flex-start;">
  <div style="flex: 1;">
    <h3>Favorites</h3>
    <p>Mark films as favorites with local persistence</p>
    <img src="Assets/favorites-light-mode.gif" height="600" style="border-radius: 15px;">
  </div>

  <div style="flex: 1;">
    <h3>Theme Settings</h3>
    <p>Toggle between light and dark mode</p>
    <img src="Assets/settings.gif" height="600" style="border-radius: 15px;">
  </div>
</div>

<div style="display: flex; gap: 40px; align-items: flex-start;">
  <div style="flex: 1;">
    <h3>Search</h3>
    <p>Filter movies with debounced search functionality</p>
    <img src="Assets/search.gif" height="600" style="border-radius: 15px;">
  </div>
</div>

## 🧩 Implementation Details

#### Observation Framework
Uses Swift's modern `@Observable` macro for reactive state management without `@Published` or `ObservableObject`

#### Search Debouncing
Task-based debouncing with 500ms delay optimizes search performance and reduces unnecessary API calls during user input

#### Local Persistence
Favorites are stored using **UserDefaults** with Codable for type-safe serialization. Data persists across app launches with simple save/load operations

## ⚡ Technologies

#### Architecture
- SwiftUI with Observation
- MVVM architecture
- Dependency Injection

#### Networking
- URLSession with **async/await** for modern concurrency
- Ghibli API integration
  - Base URL: `https://ghibliapi.vercel.app/`
  - Endpoints: `/films`, `/people`
  - No authentication required

#### Testing
- Swift Testing framework
- Mock implementations for services

## 🎖️ Acknowledgments

- [Studio Ghibli API](https://ghibliapi.vercel.app/) for providing the free, open API
- [Karin Prater](https://www.youtube.com/@SwiftyPlace) for the amazing tutorial

