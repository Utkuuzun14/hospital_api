# 🏥 Hospital Appointment System (Antigravity Edition) v1.0.0

![Build Status](https://img.shields.io/badge/build-passing-brightgreen)
![Coverage](https://img.shields.io/badge/coverage-100%25-brightgreen)
![Stack](https://img.shields.io/badge/Rails-8.0-red)

Modern, AI destekli ve "Vibe Coding" prensipleriyle geliştirilmiş Hastane Randevu Sistemi API ve Frontend projesi.

## 🎥 Demo & Test Otomasyonu
Projenin uçtan uca (E2E) testlerinin Cypress ile nasıl koştuğunu izleyin:

[**▶️ DEMO VİDEOSUNU İZLEMEK İÇİN TIKLAYIN**](YOUTUBE_VIDEO_LINKINI_BURAYA_YAPISTIR)

---

## 🚀 Özellikler
- **Backend:** Ruby on Rails 8 (API-Only Modu)
- **Frontend:** Single File HTML5 + Tailwind CSS (No-Build Step)
- **Database:** PostgreSQL
- **Architecture:** Monolithic API with Service Objects
- **AI Integration:** `llms.txt` ve Context Engineering ile AI dostu yapı.

## 🛠 Kurulum (Antigravity Modu)

Bu proje Ubuntu/Linux ortamında tek komutla çalışacak şekilde tasarlanmıştır.

```bash
# 1. Gerekli Paketleri Yükle
bundle install

# 2. Veritabanını Hazırla
rails db:setup

# 3. Sunucuyu Başlat
rails s
```

Tarayıcıda `http://127.0.0.1:3000/index.html` adresine gidin.

---

## 🧪 Test Stratejisi (QA)

Bu projede **Hibrit Test Stratejisi** kullanılmıştır:
1.  **Happy Path:** Kullanıcının sorunsuz randevu alma süreci.
2.  **Mocking:** Backend bağımlılığını ortadan kaldırarak Frontend mantığını %100 kararlılıkla test etme.
3.  **Conflict Check:** İş mantığı (Business Logic) kurallarının doğrulanması.

Testleri çalıştırmak için:
```bash
npx cypress run
```

---

## 📂 AI Context & Documentation
Proje kök dizinindeki `llms.txt` dosyası, AI ajanlarına (Cursor, Claude, GPT) projenin mimarisi hakkında bağlam (context) sağlar.

## 👤 Geliştirici
Developed with ❤️ by **Utku** using Google Antigravity principles.
