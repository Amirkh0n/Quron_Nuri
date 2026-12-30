# Play Market uchun yig'ish

1. Kalit yarating (bir marta). Fayl va parolni xavfsiz joyda saqlang, git'ga qo'shmang.

       keytool -genkey -v -keystore ~/quron-nuri.jks -keyalg RSA -keysize 2048 -validity 10000 -alias quron

2. `android/key.properties` faylini yozing:

       storeFile=/toliq/yol/quron-nuri.jks
       storePassword=...
       keyAlias=quron
       keyPassword=...

3. Nashrdan oldin `android/app/build.gradle.kts` dagi `applicationId` ni yakuniy tanlang (keyin o'zgarmaydi).
4. `flutter build appbundle`
