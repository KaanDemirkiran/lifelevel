# LifeLevel

**LifeLevel**, Flutter ile geliştirilmiş bir kişisel gelişim ve zaman yönetimi uygulamasıdır.

**Ders:** BGT 132 – Yazılım Geliştirme Teknolojileri (Final / Bütünleme)

---

## Proje Amacı

LifeLevel; kullanıcıların günlük görevlerini, uzun vadeli hedeflerini, odaklanma sürelerini (Pomodoro) ve kişisel notlarını tek bir mobil uygulamada yönetmesini sağlar. Görev tamamlama ile XP kazanma ve level atlama sistemi, kullanıcıyı düzenli çalışmaya teşvik eder.

---

## Kurulum

### Gereksinimler
- Flutter SDK (3.x)
- Dart SDK
- Android Studio / Xcode (simülatör için)

### Adımlar

```bash
# Projeyi klonlayın veya indirin
cd lifelevel

# Bağımlılıkları yükleyin
flutter pub get

# Uygulamayı çalıştırın
flutter run

# Kod analizi
flutter analyze

# Testler
flutter test
```

---

## Kullanılan Teknolojiler

| Teknoloji | Kullanım Amacı |
|-----------|----------------|
| **Flutter** | Cross-platform mobil uygulama geliştirme |
| **Dart** | Programlama dili |
| **Material Design 3** | Kullanıcı arayüzü tasarımı |
| **SharedPreferences** | Yerel veri saklama |
| **intl** | Türkçe tarih formatlama |

---

## Özellikler

| Ekran | Özellikler |
|-------|-----------|
| **Ana Sayfa** | Görev ekle/sil/tamamla, XP kazan, Level göster |
| **Hedefler** | Uzun vadeli hedef oluştur, tamamla, sil |
| **Odak** | Pomodoro (25 dk çalışma, 5 dk mola) |
| **Günlük** | Tarihli not ekleme ve listeleme |
| **Profil** | Level, XP, rozetler, tema değiştirme |

---

## Dosya Yapısı

```text
lifelevel/
├── docs/                          # Teslim dokümantasyonu
│   ├── requirements.md            # Gereksinim analizi
│   ├── use_case_diagram.md        # UML use case diyagramı
│   └── class_diagram.md           # UML class diyagramı
├── lib/
│   ├── main.dart                  # Giriş noktası, tema, navigasyon
│   ├── models/                    # OOP veri sınıfları
│   │   ├── task_model.dart
│   │   ├── goal_model.dart
│   │   └── journal_model.dart
│   ├── screens/                   # Uygulama ekranları
│   ├── services/
│   │   └── storage_service.dart   # Veri kaydı + try-catch
│   └── widgets/
│       └── custom_card.dart
├── test/
│   └── widget_test.dart
└── README.md
```

| Klasör | Görev |
|--------|-------|
| `models/` | Task, Goal, Journal veri sınıfları (OOP) |
| `screens/` | Kullanıcı arayüzü ekranları |
| `services/` | SharedPreferences ile veri işlemleri |
| `widgets/` | Tekrar kullanılabilir UI bileşenleri |
| `docs/` | Gereksinim analizi ve UML diyagramları |

---

## UML Diyagramları

Proje dokümantasyonu `docs/` klasöründe yer alır:

| Dosya | İçerik |
|-------|--------|
| [docs/requirements.md](docs/requirements.md) | Gereksinim analizi (fonksiyonel / fonksiyonel olmayan) |
| [docs/use_case_diagram.md](docs/use_case_diagram.md) | Use Case diyagramı (Mermaid) |
| [docs/class_diagram.md](docs/class_diagram.md) | Class diyagramı (Mermaid) |

GitHub'da Mermaid diyagramları otomatik render edilir. Sunumda bu dosyaları açarak gösterebilirsiniz.

---

## OOP (Nesne Yönelimli Programlama) Yapısı

Uygulama OOP prensiplerine uygun olarak yapılandırılmıştır:

### Model Sınıfları (`Task`, `Goal`, `Journal`)
- **Constructor:** Nesne oluşturma
- **toJson():** Model → Map → JSON (kaydetme)
- **fromJson():** JSON → Map → Model (okuma)
- **copyWith():** Güncelleme için yeni kopya (Task, Goal)

### Servis Sınıfı (`StorageService`)
- Veri erişim katmanını ekranlardan ayırır (Separation of Concerns)
- Tüm SharedPreferences işlemlerini merkezi yönetir
- XP, level ve tema hesaplamalarını içerir

### Ekran Sınıfları (`StatefulWidget`)
- Her ekran kendi state'ini yönetir
- Veriye yalnızca `StorageService` üzerinden erişir

---

## Try-Catch Kullanımı

`StorageService` sınıfında veri okuma, yazma ve JSON dönüştürme işlemleri **try-catch** blokları ile korunur:

```dart
try {
  final list = jsonDecode(jsonString) as List<dynamic>;
  return list.map((item) => Task.fromJson(item)).toList();
} catch (e) {
  debugPrint('StorageService okuma hatasi: $e');
  return []; // Uygulama çökmez, boş liste döner
}
```

**Amaç:** Bozuk veya eksik veri durumunda uygulamanın çökmesini önlemek.

---

## XP Sistemi

| Olay | Sonuç |
|------|-------|
| Görev tamamlama | +10 XP |
| 100 XP birikince | Level +1 |
| Level 1 | 0 – 99 XP |
| Level 2 | 100 – 199 XP |

---

## BGT 132 Teslim Kriterleri

| Kriter | Durum | Konum |
|--------|-------|-------|
| Düzgün klasör yapısı | ✅ | `lib/models`, `screens`, `services`, `widgets` |
| README.md | ✅ | Proje kök dizini |
| Gereksinim analizi | ✅ | `docs/requirements.md` |
| UML diyagramı | ✅ | `docs/use_case_diagram.md` |
| Class diyagramı | ✅ | `docs/class_diagram.md` |
| Try-catch mekanizması | ✅ | `lib/services/storage_service.dart` |
| OOP kullanımı | ✅ | `lib/models/` |
| Anlaşılır kod | ✅ | Yorum satırları ile desteklenmiş |
| Git commit geçmişi | ✅ | Anlamlı commit mesajları |

---

## Sonuç

Bu proje; **Flutter** mobil geliştirme, **OOP** ile model tasarımı, **SharedPreferences** ile veri saklama, **try-catch** ile hata yönetimi ve **UML** ile yazılım dokümantasyonu konularında edinilen becerileri göstermek amacıyla hazırlanmıştır.

---

**Geliştirici:** Öğrenci  
**Ders:** BGT 132 – Yazılım Geliştirme Teknolojileri  
**Teknoloji:** Flutter + Dart
 
