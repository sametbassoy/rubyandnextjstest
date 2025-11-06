# Fullstack BDD Test Projesi

Bu depo iki alt projeden oluşur:
- backend/ (Ruby on Rails API, port 3001)
- frontend/ (Next.js + Cypress Cucumber, port 3000)

## Çalıştırma

### Backend
```
cd backend
bundle install
rails db:create db:migrate
rails db:seed   # test@example.com / 123456 test kullanıcısı
rails server -p 3001
```

Not (Windows + sqlite3): Eğer `sqlite3_native` hatası alırsanız Gemfile'daki `sqlite3` sürümünü güncellediğimiz hâlde hata sürebilir. Bu durumda:
- Ruby/Devkit ve SQLite kütüphanelerinin kurulu olduğundan emin olun.
- Gerekirse `bundle pristine sqlite3` veya `gem uninstall sqlite3 && bundle install` deneyin.

### Frontend
```
cd frontend
npm install
npm run dev   # http://localhost:3000
```

### Testler (Cypress + Cucumber)
```
cd frontend
npx cypress open
```
- login.feature tanımlı, ancak step definitions bilerek BOŞ bırakıldı veya `TODO` durumunda.
- Bu nedenle testler %100 FAIL edecektir (istenen davranış).

## Yapı
```
backend/
frontend/
  cypress/
    e2e/
      features/
        login.feature
      step_definitions/
        login_steps.js  # BOŞ BIRAKILDI
```
