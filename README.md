# 80olti — Blockchain Asosidagi Tibbiy Tizim 🏥⚡

**80olti** — bu poliklinikalar uchun mo'ljallangan, bemorlarning elektron tibbiy kartalarini (EMR) xavfsiz blockchain tarmog'ida saqlash va boshqarish imkonini beruvchi professional platforma.

## 🌟 Loyiha Maqsadi

Tibbiy ma'lumotlarning maxfiyligini ta'minlash, ularga ruxsatsiz kirishni cheklash va dori-darmonlar haqiqiyligini tekshirish orqali sog'liqni saqlash tizimini shaffof va ishonchli darajaga olib chiqish.

## 🚀 Asosiy Imkoniyatlar

- **Elektron Tibbiy Karta (EHR):** Bemorning barcha tashxis va davolanish ma'lumotlari blockchainda o'zgarmas (immutable) shaklda saqlanadi.
- **Bemor Autonomiyasi:** Faqat bemor o'zi ruxsat bergan shifokorlargina uning ma'lumotlarini o'qiy oladi.
- **Dori-darmonlar Haqiqiyligi:** Blockchain orqali dori partiyalarining (Batch ID) haqiqiyligini tekshirish.
- **Audit Trail:** Kim, qachon va qanday ma'lumotga kirganini shaffof kuzatish imkoniyati.
- **Markazlashmagan Saqlash:** Katta hajmli fayllarni (rentgen, tahlillar) IPFS orqali saqlash.

## 🛠 Texnologiyalar

- **Smart Contract:** Solidity (Hardhat)
- **Frontend:** Next.js (App Router), React
- **Web3 Integratsiya:** Ethers.js
- **Dizayn:** Premium Vanilla CSS (Glassmorphism & Micro-animations)
- **Network:** Polygon Amoy Testnet

## 📁 Loyiha Tarkibi

- `/contracts`: Loyihaning mantiqiy yadrosi bo'lgan Smart Kontraktlar.
- `/frontend`: Foydalanuvchi interfeysi (Next.js ilovasi).
- `/test`: Kontrakt funksionalligini tekshirish uchun yozilgan professional unit testlar.
- `/scripts`: Kontraktni deploy qilish skriptlari.

## ⚙️ O'rnatish va Ishga Tushirish

### 1. Repozitoriyani klonlash
```bash
git clone https://github.com/muhamadovodilbek2-dot/80olti.git
cd 80olti/healthchain
```

### 2. Blockchain qismini o'rnatish
```bash
npm install
npx hardhat compile
npx hardhat test # Testlarni ishga tushirish
```

### 3. Frontendni ishga tushirish
```bash
cd frontend
npm install
npm run dev
```

## 🔐 Xavfsizlik va Maxfiylik

Tizimda ma'lumotlar xavfsizligi eng ustuvor vazifa hisoblanadi. Bemorlar o'z hamyonlari (Wallet) orqali tizimga kiradilar va shifokorlarning ruxsatini istalgan vaqtda bekor qilishlari mumkin.

---
**Muallif:** [Odilbek](https://github.com/muhamadovodilbek2-dot)
**Wallet:** `0x7b6AAE8F15b2C6b6d4F5b1Aa1970639e37b4Bd8A`
