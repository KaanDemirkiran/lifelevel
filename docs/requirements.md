# LifeLevel – Gereksinim Analizi

**Ders:** BGT 132 – Yazılım Geliştirme Teknolojileri  
**Proje:** LifeLevel (Final / Bütünleme)

---

## 1. Projenin Amacı

LifeLevel, kullanıcıların günlük görevlerini, uzun vadeli hedeflerini, odaklanma sürelerini ve kişisel notlarını tek bir mobil uygulamada yönetmesini sağlayan bir kişisel gelişim uygulamasıdır.

Uygulama; görev tamamlama ile XP kazanma ve level atlama sistemi sayesinde kullanıcıyı düzenli çalışmaya teşvik eder. Veriler cihazda kalıcı olarak saklanır.

---

## 2. Kullanıcı Gereksinimleri

| ID | Gereksinim |
|----|------------|
| KG-01 | Kullanıcı günlük görevlerini ekleyebilmeli, silebilmeli ve tamamlayabilmelidir. |
| KG-02 | Kullanıcı görev tamamladığında XP kazanmalı ve level ilerlemesini görebilmelidir. |
| KG-03 | Kullanıcı uzun vadeli hedef oluşturabilmeli, tamamlayabilmeli ve silebilmelidir. |
| KG-04 | Kullanıcı Pomodoro zamanlayıcı ile odaklanma seansı yapabilmelidir. |
| KG-05 | Kullanıcı günlük yazısı ekleyebilmeli ve eski yazıları tarih ile görüntüleyebilmelidir. |
| KG-06 | Kullanıcı profil ekranında level, XP ve başarı rozetlerini görebilmelidir. |
| KG-07 | Kullanıcı açık / koyu tema arasında geçiş yapabilmelidir. |
| KG-08 | Uygulama kapatılsa bile veriler kaybolmamalıdır. |

---

## 3. Fonksiyonel Gereksinimler

### Ana Sayfa (Görev Sistemi)
- **FG-01:** Kullanıcı yeni görev ekleyebilir.
- **FG-02:** Kullanıcı mevcut görevi silebilir.
- **FG-03:** Kullanıcı görevi tamamlandı olarak işaretleyebilir.
- **FG-04:** Tamamlanan görev için +10 XP eklenir.
- **FG-05:** Level ve XP ilerleme çubuğu gösterilir.
- **FG-06:** Bugünkü tamamlanan görev sayısı gösterilir.

### Hedefler
- **FG-07:** Kullanıcı başlık ve açıklama ile hedef oluşturabilir.
- **FG-08:** Kullanıcı hedefi tamamlayabilir veya geri alabilir.
- **FG-09:** Kullanıcı hedefi silebilir.

### Odak Modu (Pomodoro)
- **FG-10:** 25 dakikalık çalışma zamanlayıcısı çalışır.
- **FG-11:** 5 dakikalık mola zamanlayıcısı çalışır.
- **FG-12:** Kullanıcı zamanlayıcıyı başlatabilir, durdurabilir ve sıfırlayabilir.

### Günlük
- **FG-13:** Kullanıcı yeni günlük yazısı ekleyebilir.
- **FG-14:** Yazılar tarih bilgisi ile listelenir.

### Profil
- **FG-15:** Kullanıcı adı, level, toplam XP ve tamamlanan görev sayısı gösterilir.
- **FG-16:** Başarı rozetleri (İlk görev, 7 görev, 100 XP) koşul sağlandığında aktif olur.
- **FG-17:** Tema tercihi kaydedilir ve uygulama yeniden açıldığında korunur.

---

## 4. Fonksiyonel Olmayan Gereksinimler

| ID | Gereksinim | Açıklama |
|----|------------|----------|
| NFG-01 | Kullanıcı dostu arayüz | Material Design 3 ile sade ve anlaşılır ekranlar |
| NFG-02 | Verilerin kalıcı saklanması | SharedPreferences ile cihaz hafızasında tutulur |
| NFG-03 | Platform uyumluluğu | Flutter ile iOS ve Android desteği |
| NFG-04 | Hata toleransı | Try-catch ile veri okuma/yazma hatalarında uygulama çökmez |
| NFG-05 | Okunabilir kod yapısı | OOP, model sınıfları ve katmanlı dosya yapısı |
| NFG-06 | Performans | Yerel veri saklama ile hızlı açılış ve düşük gecikme |
| NFG-07 | Bakım kolaylığı | models, screens, services, widgets klasör ayrımı |

---

## 5. Kısıtlamalar

- Veritabanı (SQLite, Firebase vb.) kullanılmaz; yalnızca SharedPreferences.
- Sunucu veya internet bağlantısı gerekmez.
- Karmaşık state management kütüphanesi (Bloc, Riverpod vb.) kullanılmaz.
