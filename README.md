# Qur'on Nuri

Qur'on oyatlarini har kuni oz-ozdan, audio va transliteratsiya yordamida
yodlash uchun Android ilovasi (Flutter).

Loyiha rejasi: [PLAN.md](PLAN.md)

## Ishga tushirish

```sh
flutter pub get
flutter run
```

## Tekshirish

```sh
flutter analyze
flutter test
```

## Tuzilishi

| Papka | Mazmuni |
|---|---|
| `lib/models` | `Surah`, `Ayah` |
| `lib/database`, `lib/repository` | Matn bazasi |
| `lib/logic` | Kunlik me'yor, sura qidiruvi |
| `lib/screens` | Ekranlar |
| `assets/database` | Sura va oyatlar bazasi |

`assets/database/db.sqlite3` o'zgarsa, `DatabaseHelper.contentVersion` ni oshiring.
