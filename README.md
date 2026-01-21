# Performance Marketing Agency Platform

Премиальная веб-платформа для performance-маркетингового агентства с оплатой за результат. 🚀

## 🌟 Особенности

- ⚡ Next.js 14 + TypeScript + Tailwind CSS
- 🎨 Премиальный дизайн с wow-эффектами и анимациями
- 💎 Framer Motion для продвинутых анимаций
- 📊 Интерактивный калькулятор стоимости
- 📱 Telegram Bot API для уведомлений о заявках
- 🎯 Адаптивный дизайн (mobile-first)
- ✨ Glassmorphism и gradient-эффекты

## 🎨 Дизайн-система

- Премиальная типографика (Inter + Space Grotesk)
- Анимированные градиенты и орбы
- Интерактивные hover-эффекты
- Кастомный scrollbar
- Летающие частицы и parallax
- Glow и shadow эффекты

## 🚀 Быстрый старт

### 1. Установка зависимостей

```bash
npm install
```

### 2. Настройка переменных окружения

Создайте файл `.env.local` в корне проекта:

```env
# Telegram Bot API
TELEGRAM_BOT_TOKEN=your_bot_token_here
TELEGRAM_CHAT_ID=your_chat_id_here
```

#### Как получить Telegram Bot Token:

1. Откройте [@BotFather](https://t.me/BotFather) в Telegram
2. Отправьте `/newbot`
3. Следуйте инструкциям
4. Скопируйте токен в `.env.local`

#### Как получить Chat ID:

1. Откройте [@userinfobot](https://t.me/userinfobot) в Telegram
2. Отправьте любое сообщение
3. Скопируйте ваш ID в `.env.local`

### 3. Запуск проекта

```bash
# Development
npm run dev

# Production build
npm run build
npm start
```

Откройте [http://localhost:3000](http://localhost:3000)

## 📁 Структура проекта

```
├── app/
│   ├── api/leads/         # API для обработки заявок
│   ├── globals.css        # Глобальные стили и анимации
│   ├── layout.tsx         # Root layout
│   └── page.tsx           # Главная страница
├── components/
│   ├── Navigation.tsx     # Навигация
│   ├── Hero.tsx           # Hero-секция с wow-эффектами
│   ├── Benefits.tsx       # Преимущества
│   ├── HowItWorks.tsx     # Как мы работаем
│   ├── Calculator.tsx     # Калькулятор стоимости
│   ├── CaseStudies.tsx    # Кейсы
│   └── LeadForm.tsx       # Форма заявки
├── lib/
│   ├── calculator.ts      # Логика расчета комиссий
│   └── telegram.ts        # Telegram Bot API интеграция
├── types/
│   └── index.ts           # TypeScript типы
└── package.json
```

## 💰 Валюта

Все расчеты в **тенге (₸)**

## 🔧 Технологии

- **Frontend:** React 18, Next.js 14, TypeScript
- **Стилизация:** Tailwind CSS 3.4
- **Анимации:** Framer Motion 11
- **Формы:** React Hook Form + Zod
- **Иконки:** Lucide React
- **API:** Next.js API Routes
- **Уведомления:** Telegram Bot API

## 🌐 Деплой

### Vercel (рекомендуется)

[![Deploy with Vercel](https://vercel.com/button)](https://vercel.com/new/clone)

1. Push проект на GitHub
2. Импортируйте в Vercel
3. Добавьте переменные окружения:
   - `TELEGRAM_BOT_TOKEN`
   - `TELEGRAM_CHAT_ID`
4. Deploy!

### Другие платформы

Проект работает на любой платформе с поддержкой Next.js:
- Netlify
- Railway
- Render
- DigitalOcean App Platform

**Важно:** Не забудьте добавить переменные окружения на платформе деплоя!

## 📝 Функционал

### ✅ Готово

- Главная страница с премиальным дизайном
- Интерактивный калькулятор стоимости
- Форма заявки с Telegram-уведомлениями
- Адаптивный дизайн для всех устройств
- Продвинутые анимации и эффекты

### 🚧 В планах

- Личный кабинет клиента с дашбордом
- CRM для внутреннего использования
- База данных для хранения заявок
- Система аутентификации
- Графики и аналитика

## 📄 Лицензия

MIT

## 🤝 Контакты

Performance Marketing Agency - оплата только за результат!

---

Сделано с ❤️ и премиальным дизайном
