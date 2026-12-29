# Next.js Standalone DirectAdmin Starter (`nextjs-standalone-directadmin`)

الگوی استاندارد استقرار اپلیکیشن‌های **Next.js (App Router / Pages Router)** در حالت کم‌مصرف **`output: 'standalone'`** روی بخش **Node.js Applications** کنترل‌پنل دایرکت‌ادمین.

Production template for deploying **Next.js** applications using `output: 'standalone'` on DirectAdmin Node.js Applications — minimizing RAM usage and startup time.

---

## چرا حالت `standalone`؟ (Why Standalone Mode?)

در حالت پیش‌فرض، Next.js برای اجرا نیاز به کل پوشهٔ `node_modules` دارد. با فعال‌کردن `output: 'standalone'` در `next.config.mjs`، خروجی نهایی شامل یک فایل سبک `.next/standalone/server.js` با حداقل وابستگی و مصرف رم بسیار کمتر خواهد بود.

## فایل‌های مخزن (Files)

- `next.config.mjs` — تنظیم `output: 'standalone'` و هدرهای پایهٔ امنیتی و کش استاتیک
- `build-standalone.sh` — بیلد خودکار و کپی `public/` و `.next/static/` کنار `server.js`
- `.env.production.example` — متغیرهای محیطی استاندارد (`HOSTNAME`, `PORT`, `NODE_ENV`)

## مراحل اجرا روی هاست Node.js دایرکت‌ادمین (Deploy Steps)

```bash
npm ci
chmod +x build-standalone.sh
./build-standalone.sh
```

سپس در پنل **DirectAdmin → Node.js Applications**:
- **Application Root:** مسیر پروژه
- **Startup File:** `.next/standalone/server.js`
- **Node.js Version:** `20` یا `22` (LTS)

## راهنماهای تکمیلی (Related Guides)

- [خرید هاست Next.js و Node.js ایران و آلمان — آریا گستران](https://aryagostaran.com/hosting/nextjs)
- [آموزش دیپلوی Node.js و Next.js در دایرکت‌ادمین](https://aryagostaran.com/docs/directadmin-nodejs-nextjs-deploy)
- [مقایسه هاست ساعتی دایرکت‌ادمین و سرویس‌های ابری PaaS](https://aryagostaran.com/hosting/hourly-vs-cloud-paas)

## License

MIT License — Published by [Arya Gostaran](https://aryagostaran.com).
