# 📖 Development History — work.ro

**Последнее обновление:** 16 мая 2026 г.
**Статус:** Фаза 1 — Инициализация проекта

---

## 🎯 Что сделано

### Фаза 1: Инициализация (✅ Завершено)
- [x] Создан Next.js проект с TypeScript + TailwindCSS
- [x] Установлены зависимости: `@supabase/supabase-js`, `@supabase/ssr`
- [x] Создана структура папок:
  ```
  work.ro/
  ├── docs/                          # Документация
  │   ├── chat-history.md            # История переписки и анализ
  │   └── development-history.md     # Этот файл
  ├── src/
  │   ├── app/                       # Next.js App Router страницы
  │   ├── components/                # React компоненты
  │   │   └── ui/                    # Базовые UI элементы
  │   ├── lib/
  │   │   └── supabase/              # Supabase клиенты
  │   │       ├── client.ts          # Клиент для браузера
  │   │       └── server.ts          # Клиент для сервера
  │   ├── types/
  │   │   └── index.ts               # TypeScript типы
  │   └── i18n/                      # Интернационализация
  │       ├── ro.ts                  # Румынский
  │       └── en.ts                  # Английский
  ├── supabase/
  │   └── migrations/
  │       └── 001_initial_schema.sql # Схема БД
  └── public/images/                 # Статические файлы
  ```

- [x] Создана схема базы данных (`supabase/migrations/001_initial_schema.sql`)
- [x] Созданы Supabase клиенты (client.ts, server.ts)
- [x] Определены TypeScript типы (`src/types/index.ts`)

---

## 📋 Что нужно сделать дальше

### Фаза 2: Аутентификация (Следующая)
- [ ] Создать Supabase проект на https://supabase.com
- [ ] Получить PROJECT_URL и ANON_KEY
- [ ] Создать `.env.local` с переменными:
  ```
  NEXT_PUBLIC_SUPABASE_URL=your-project-url
  NEXT_PUBLIC_SUPABASE_ANON_KEY=your-anon-key
  ```
- [ ] Настроить Supabase Auth (email + password)
- [ ] Создать страницы:
  - `src/app/(auth)/login/page.tsx`
  - `src/app/(auth)/register/page.tsx`
- [ ] Создать middleware для защищённых роутов
- [ ] Добавить выбор роли при регистрации (candidate / employer)

### Фаза 3: Главная страница
- [ ] Создать Navbar компонент
- [ ] Создать Footer компонент
- [ ] Создать Layout с навигацией
- [ ] Создать главную страницу (`src/app/page.tsx`):
  - Hero секция с поиском (должность + город)
  - Быстрые ссылки (категории, города)
  - Популярные компании
  - Последние вакансии
  - Статистика

### Фаза 4: Поиск и список вакансий
- [ ] Страница `/jobs` с фильтрами
- [ ] Компонент JobCard
- [ ] Компонент SearchBar
- [ ] Компонент FilterPanel
- [ ] Пагинация
- [ ] Сортировка

### Фаза 5: Страница вакансии
- [ ] Страница `/jobs/[id]/page.tsx`
- [ ] Детали вакансии
- [ ] Блок компании
- [ ] Кнопка "Откликнуться"
- [ ] Похожие вакансии

### Фаза 6: Кабинет соискателя
- [ ] `/candidate/dashboard`
- [ ] Создание/редактирование резюме
- [ ] Мои отклики
- [ ] Избранные вакансии

### Фаза 7: Кабинет работодателя
- [ ] `/employer/dashboard`
- [ ] Создание/редактирование вакансий
- [ ] Управление откликами
- [ ] Статистика просмотров

### Фаза 8: Мультиязычность
- [ ] Установить `next-intl`
- [ ] Настроить i18n (ro/en)
- [ ] Перевести все страницы

### Фаза 9: Деплой
- [ ] Деплой на Vercel
- [ ] Подключение домена work.ro

---

## 🔧 Технические детали

### Стек технологий
- **Фронтенд:** Next.js 15+ (App Router), React 19+, TypeScript
- **Стили:** TailwindCSS v4
- **Бэкенд:** Supabase (PostgreSQL, Auth, Storage, RLS)
- **Хостинг:** Vercel

### Схема базы данных
Таблицы:
1. `profiles` — профили пользователей (роль, аватар, телефон)
2. `companies` — компании работодателей
3. `jobs` — вакансии
4. `job_categories` — категории вакансий
5. `job_locations` — локации (города Румынии)
6. `skills` — навыки (справочник)
7. `languages` — языки
8. `education_levels` — уровни образования
9. `job_skills_map` — связь вакансия-навыки (M:N)
10. `job_languages_map` — связь вакансия-языки (M:N)
11. `resumes` — резюме соискателей
12. `resume_skills_map` — связь резюме-навыки (M:N)
13. `resume_languages_map` — связь резюме-языки (M:N)
14. `work_experiences` — опыт работы
15. `educations` — образование
16. `certifications` — сертификаты
17. `applications` — отклики на вакансии
18. `saved_jobs` — избранные вакансии
19. `saved_searches` — сохранённые поиски
20. `articles` — статьи блога

### Row Level Security (RLS)
- Пользователь видит только свои данные
- Работодатель управляет только своими вакансиями
- Публичный доступ к просмотру вакансий и резюме

---

## 📝 Заметки для следующей сессии

1. **Первым делом:** Создать проект на Supabase и получить ключи
2. **Файл `.env.local`** уже добавлен в `.gitignore` — не коммить секреты!
3. **Анализ Work.ua** сохранён в `docs/chat-history.md` — использовать как референс
4. **HTML файлы** страниц Work.ua сохранены у пользователя в `C:\Users\Babaian2023\Documents\MEGA\Работа\Work.ro\`

---

## 🚀 Быстрый старт

```bash
# Перейти в директорию проекта
cd C:\Users\Babaian2023\work.ro

# Установить зависимости
npm install

# Создать .env.local (заменить на реальные ключи)
# NEXT_PUBLIC_SUPABASE_URL=https://your-project.supabase.co
# NEXT_PUBLIC_SUPABASE_ANON_KEY=your-anon-key

# Запустить dev сервер
npm run dev

# Открыть http://localhost:3000
```
