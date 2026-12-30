# Qur'on Nuri: loyiha rejasi

## 1. Maqsad
Arab tilini bilmaydigan foydalanuvchi **har kuni 5 tagacha oyat** (uzun oyat bo'lsa kamroq) yodlaydi va yodlaganini unutmaydi. Yodlash asosan **audio va transliteratsiya** orqali. Arab yozuvi ham ko'rinib turadi. Platforma: faqat Android (Flutter).

## 2. Asosiy qoidalar

**Tartib.** 1-poradan boshlab ketma-ket: 1, 2, 3 va hokazo.

**Oldindan biladigan suralar.** Birinchi ochilishda foydalanuvchi to'liq yod biladigan suralarini belgilaydi.
- Ular yangi dars sifatida berilmaydi, navbat ulardan sakrab o'tadi.
- Har biri bir marta tekshiriladi, keyin vaqti-vaqti bilan takrorlanadi (boshlanishiga 30 kunda bir).
- Keyin ham sozlamalardan o'zgartirish mumkin.

**Kunlik me'yor.** Oyat bo'linmaydi. Kuniga ko'pi bilan 5 oyat va taxminan 50 so'z beriladi. Kamida 1 oyat beriladi: juda uzun oyat o'sha kuni yolg'iz o'zi bo'ladi. Qoida `lib/logic/daily_portion.dart` faylida.

1-porada (148 oyat, o'rtacha 17 so'z, eng uzuni 74 so'z) bu taxminan 62 kun:

| Kundagi oyat | 1 | 2 | 3 | 4 | 5 |
|---|---|---|---|---|---|
| Kunlar soni | 10 | 29 | 15 | 5 | 3 |

**Takrorlash.** 1, 3, 7, 14, 30, 60, 120 kundan keyin.
- "Oson": keyingi bosqichga o'tadi.
- "Qiynaldim": shu bosqichda qoladi.
- "Eslolmadim": 1-bosqichga qaytadi.
- Navbat to'planib qolsa, eng qiyin va eng kechikkanlari birinchi beriladi, qolgani ertaga o'tadi.

**Ketma-ket kunlar.** Kun hisoblanishi uchun o'sha kungi yangi oyatlar va o'sha kungi takrorlash bajariladi. Oyiga 2 ta "dam olish" huquqi bor. O'tkazilgan kun qarz bo'lib yig'ilmaydi.

## 3. Kunlik mashg'ulot
1. Takrorlash.
2. Yangi oyatni tinglash (3 marta, sozlanadi).
3. Audio ortidan transliteratsiyaga qarab takrorlash.
4. So'zlarni asta-sekin yashirish.
5. Yoddan aytish, ochib tekshirish, baholash.
6. Bugungi oyatlarni ulab aytish.

## 4. Ekranlar
| Ekran | Mazmuni |
|---|---|
| Tanishuv | Biladigan suralar, eslatma vaqti |
| Bugun | Takrorlash soni, yangi dars, ketma-ket kunlar |
| Yodlash | Arabcha, transliteratsiya, tarjima, audio, yashirish |
| Takrorlash | Yoddan aytish va baholash |
| Xarita | Pora va suralar bo'yicha natija |
| Suralar va o'qish | Hozirgi ekranlar, tuzatilgan holda |
| Sozlamalar | Yozuv turi, shrift, takror soni, eslatma |

Tarjimadagi qavs ichidagi uzun izohlar yodlash ekranida yopiq turadi va bosilganda ochiladi.

## 5. Ma'lumotlar
**Transliteratsiya.** Bazadagi hozirgi yozuv inglizcha uslubda ("Raheem", "yu'minoona"). O'zbek o'quvchisi uchun uni o'zbek lotinidagi ko'rinishga o'tkazish kerak.
- Harakatli arabcha matndan qoida asosida tayyorlanadi.
- 1-poraning 148 oyatini qori yoki ustoz tekshiradi.
- Harflarning talaffuzi yozuvda to'liq chiqmaydi, shuning uchun asosiy namuna audio.

**Tarjima.** Hozir kirillda. Lotin variantini qo'shish taklif qilinadi.

**Ikkita baza.**
- `content`: suralar, oyatlar, transliteratsiya. Versiyasi bor va yangilanadi.
- `progress`: biladigan suralar, oyatlar holati, takrorlash sanasi, kunlik natija. Yangilanishda o'chmaydi.

## 6. Vazifalar

### 0-bosqich: poydevor
- [x] Baza papkasini yaratish va versiya tekshiruvi
- [x] Makkiy yoki madaniy belgisini to'g'rilash
- [x] Bismillohni 1-oyatdan ajratish
- [x] O'qish ekraniga `Scaffold` qo'shish, audioni to'xtatish
- [x] Sura qidiruvi
- [x] `main1.dart`, `web/`, `ios/` va bo'sh fayllarni olib tashlash
- [x] Modellar (`Surah`, `Ayah`), testlar va GitHub Actions tekshiruvi

**Tayyor mezoni:** toza o'rnatilgan telefonda suralar ochiladi va audio chaladi.

### 1-bosqich: yodlashning asosiy ko'rinishi
- [x] Kunlik me'yor qoidasi (testlar bilan)
- [x] `progress` bazasi va holat boshqaruvi (`ChangeNotifier`)
- [x] Biladigan suralarni belgilash
- [ ] 1-pora transliteratsiyasi (eng oxirida qilinadi)
- [x] Kunlik reja va takrorlash hisobi
- [x] Yodlash va takrorlash ekranlari

**Tayyor mezoni:** bir kishi 7 kun ketma-ket yordamisiz yodlay oladi.

### 2-bosqich: odat va nashr
- [x] Eslatma
- [x] Ketma-ket kunlar, statistika, xarita
- [x] Keyingi kunlar audiosini oldindan yuklash
- [ ] Ilova ID'sini tanlash va release kaliti
- [ ] Maxfiylik siyosati va manbalar sahifasi (tarjima manbasi qoldi)
- [ ] Yopiq test va Play Market

**Play Market sharti:** shaxsiy dasturchi akkaunti 2023-yil 13-noyabrdan keyin ochilgan bo'lsa, [kamida 12 sinovchi 14 kun uzluksiz](https://support.google.com/googleplay/android-developer/answer/14151465) yopiq testda qatnashishi kerak.

### 3-bosqich: keyinroq
- [ ] 2-pora va undan keyingilari
- [x] O'yinlar: oyatlarni tartiblash, tushib qolgan so'zni topish
- [ ] Ovozni tekshirish
- [ ] Akkaunt va natijalarni saqlab qo'yish

## 7. Ochiq masalalar
- Transliteratsiyani kim tekshiradi?
- Tarjima kimniki va undan foydalanishga ruxsat bormi?
- Audio manbasining foydalanish shartlari qanday?
