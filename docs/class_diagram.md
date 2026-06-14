# LifeLevel – Class Diyagramı

**Ders:** BGT 132 – Yazılım Geliştirme Teknolojileri

---

## Class Diyagramı (Mermaid)

```mermaid
classDiagram
    class Task {
        +String id
        +String title
        +bool isCompleted
        +DateTime createdDate
        +Task()
        +toJson() Map
        +fromJson(json) Task
        +copyWith() Task
    }

    class Goal {
        +String id
        +String title
        +String description
        +DateTime date
        +bool completed
        +Goal()
        +toJson() Map
        +fromJson(json) Goal
        +copyWith() Goal
    }

    class Journal {
        +String id
        +String text
        +DateTime date
        +Journal()
        +toJson() Map
        +fromJson(json) Journal
    }

    class StorageService {
        -SharedPreferences _prefs
        +int xpPerTask
        +int xpPerLevel
        +init()
        +getTasks() List~Task~
        +saveTasks(tasks)
        +getTodayTasks() List~Task~
        +getGoals() List~Goal~
        +saveGoals(goals)
        +getJournals() List~Journal~
        +saveJournals(journals)
        +getTotalXp() int
        +getLevel() int
        +addXp(amount)
        +getCompletedTasksCount() int
        +isDarkMode() bool
        +setDarkMode(value)
        +getUsername() String
    }

    StorageService --> Task : okur / yazar
    StorageService --> Goal : okur / yazar
    StorageService --> Journal : okur / yazar
```

---

## Sınıf Açıklamaları

### Task
Günlük görev verisini temsil eder. Ana sayfada listelenir; tamamlandığında XP kazandırır.

### Goal
Uzun vadeli hedef verisini temsil eder. Başlık, açıklama ve tamamlanma durumu içerir.

### Journal
Günlük yazı verisini temsil eder. Metin ve tarih bilgisi saklar.

### StorageService
Tüm model verilerini SharedPreferences üzerinden okur ve yazar. XP, level, tema ve kullanıcı ayarlarını yönetir. Try-catch ile hata yönetimi uygular.

---

## İlişkiler

| İlişki | Açıklama |
|--------|----------|
| StorageService → Task | Görev listesini JSON olarak kaydeder ve okur |
| StorageService → Goal | Hedef listesini JSON olarak kaydeder ve okur |
| StorageService → Journal | Günlük listesini JSON olarak kaydeder ve okur |

Ekranlar (`screens/`) doğrudan `StorageService` kullanır; model sınıfları veri taşıyıcı (data class) görevi görür.
