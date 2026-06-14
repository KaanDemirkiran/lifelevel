# LifeLevel – Use Case Diyagramı

**Ders:** BGT 132 – Yazılım Geliştirme Teknolojileri

---

## Use Case Diyagramı (Mermaid)

```mermaid
flowchart TB
    User((User))

    subgraph LifeLevel["LifeLevel Uygulaması"]
        UC1[Görev Yönet]
        UC2[Hedef Oluştur]
        UC3[Günlük Yaz]
        UC4[Pomodoro Kullan]
        UC5[Profil Görüntüle]
    end

    User --> UC1
    User --> UC2
    User --> UC3
    User --> UC4
    User --> UC5

    UC1 --- UC1a[Görev Ekle]
    UC1 --- UC1b[Görev Sil]
    UC1 --- UC1c[Görev Tamamla]
    UC1 --- UC1d[XP Kazan]

    UC2 --- UC2a[Hedef Ekle]
    UC2 --- UC2b[Hedef Tamamla]
    UC2 --- UC2c[Hedef Sil]

    UC3 --- UC3a[Not Yaz]
    UC3 --- UC3b[Geçmiş Notları Gör]

    UC4 --- UC4a[25 dk Çalışma]
    UC4 --- UC4b[5 dk Mola]
    UC4 --- UC4c[Başlat / Durdur / Sıfırla]

    UC5 --- UC5a[Level ve XP Gör]
    UC5 --- UC5b[Rozetleri Gör]
    UC5 --- UC5c[Tema Değiştir]
```

---

## Use Case Açıklamaları

| Use Case | Açıklama | İlgili Ekran |
|----------|----------|--------------|
| Görev Yönet | Günlük görev ekleme, silme, tamamlama ve XP kazanma | `home_screen.dart` |
| Hedef Oluştur | Uzun vadeli hedef tanımlama ve takip | `goals_screen.dart` |
| Günlük Yaz | Tarihli kişisel not ekleme ve listeleme | `journal_screen.dart` |
| Pomodoro Kullan | Odaklanma ve mola zamanlayıcısı | `focus_screen.dart` |
| Profil Görüntüle | İstatistikler, rozetler ve tema ayarı | `profile_screen.dart` |

---

## Aktör

| Aktör | Tanım |
|-------|-------|
| **User** | Uygulamayı kullanan kişi (öğrenci / son kullanıcı) |
