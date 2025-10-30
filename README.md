# Flutter Pagination & Caching App  

---

## 🧩 Overview  

A simple Flutter app that fetches, caches, and displays paginated data from a public API.  
It demonstrates **pagination**, **offline caching**, **clean architecture**, and **state management using Riverpod**.  

---

## 🌐 API Used  

**Endpoint:** [https://dummyjson.com/carts](https://dummyjson.com/carts)  

Example:  

GET https://dummyjson.com/carts?limit=10&skip=0


---

## ⚙️ Features  

✅ Fetch paginated data (10 items per page)  
✅ Infinite scrolling using `infinite_paging_controller`  
✅ Pull-to-refresh to reload data  
✅ Offline caching using local database (Hive/Drift/Isar)  
✅ Automatic cache refresh every **2 minutes**  
✅ Offline indicator when showing cached data  
✅ Clean UI with proper loading and error states  
✅ 403 (Unauthorized) → Redirects to mock login page  
✅ Uses only **widget test** for testing  

---

## 🧱 Project Structure  

Feature-first **Clean Architecture** approach:  

lib/
├── core/ # Common utils, constants, error handling
├── features/
│ └── carts/
│ ├── data/ # Models, data sources, repositories
│ ├── domain/ # Entities, repository interfaces, use cases
│ └── presentation/ # UI pages, widgets, and Riverpod providers
└── main.dart # Entry point


---

## 🧠 Tech Stack  

| Category | Package |
|-----------|----------|
| State Management | Riverpod |
| Pagination | infinite_paging_controller |
| Functional Programming | Dartz |
| Caching | Hive / Drift / Isar |
| Dependency Injection | GetIt |
| Testing | flutter_test (widget test only) |

---

## 🧪 Testing  

This project includes a **Widget Test** to validate UI rendering and pagination logic.  

📁 **Location:**  

/widget_test/

Notes

Data refresh interval: 2 minutes

Cached data updates only after successful API fetch

Offline indicator visible when using cached data

Login redirection is mock only (no authentication logic)
