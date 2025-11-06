# Rails API (backend)

API-only Rails uygulaması. Kullanıcı girişi endpoint'i:

- POST `/api/auth/login`
  - Başarılı: `{ token: "...", user: { id, email } }`
  - Başarısız: `{ error: "Invalid credentials" }` (401)

## Kurulum
```
bundle install
rails db:create db:migrate
rails db:seed   # test@example.com / 123456
rails server -p 3001
```

Not (Windows + sqlite3): Eğer `sqlite3_native` ile ilgili hata görürseniz Gemfile'daki `sqlite3` sürümünü güncelledikten sonra dahi devam ediyorsa:
- Ruby ve DevKit kurulumunu doğrulayın.
- `bundle pristine sqlite3` veya `gem uninstall sqlite3 && bundle install` deneyin.
- Alternatif olarak PostgreSQL'e geçebilirsiniz (database.yml ve gem'leri güncellemek gerekir).

## CORS
`config/initializers/cors.rb` localhost:3000 için izinli olacak şekilde ayarlanmıştır.
