-- phpMyAdmin SQL Dump
-- version 5.2.0
-- https://www.phpmyadmin.net/
--
-- Хост: 127.0.0.1:3306
-- Время создания: Май 13 2026 г., 15:41
-- Версия сервера: 10.4.26-MariaDB
-- Версия PHP: 8.1.9

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- База данных: `kodstart`
--

-- --------------------------------------------------------

--
-- Структура таблицы `achievements`
--

CREATE TABLE `achievements` (
  `id` int(11) NOT NULL,
  `title` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` varchar(500) COLLATE utf8mb4_unicode_ci NOT NULL,
  `icon` varchar(10) COLLATE utf8mb4_unicode_ci NOT NULL,
  `points` int(11) DEFAULT 10,
  `condition_type` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `condition_value` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Дамп данных таблицы `achievements`
--

INSERT INTO `achievements` (`id`, `title`, `description`, `icon`, `points`, `condition_type`, `condition_value`) VALUES
(1, 'Первый шаг', 'Пройден первый урок', '1', 10, 'lesson', 1),
(2, 'Переменные', 'Пройден урок по переменным', '2', 15, 'lesson', 2),
(3, 'Новичок', 'Пройдено 2 урока', '3', 20, 'lessons', 2);

-- --------------------------------------------------------

--
-- Структура таблицы `bookmarks`
--

CREATE TABLE `bookmarks` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `lesson_id` int(11) NOT NULL,
  `created_at` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Дамп данных таблицы `bookmarks`
--

INSERT INTO `bookmarks` (`id`, `user_id`, `lesson_id`, `created_at`) VALUES
(1, 2, 1, '2026-05-02 17:43:02'),
(3, 2, 4, '2026-05-02 18:06:26'),
(4, 2, 7, '2026-05-12 02:08:57'),
(5, 6, 1, '2026-05-12 02:42:10'),
(6, 6, 7, '2026-05-12 15:50:42'),
(7, 2, 5, '2026-05-12 15:53:04'),
(8, 4, 1, '2026-05-12 16:11:42'),
(9, 4, 4, '2026-05-12 16:11:42'),
(10, 2, 10, '2026-05-12 16:27:09'),
(11, 4, 7, '2026-05-12 20:00:22'),
(12, 4, 2, '2026-05-12 20:00:23'),
(13, 3, 1, '2026-05-12 20:10:48'),
(14, 3, 2, '2026-05-12 20:10:51'),
(15, 3, 5, '2026-05-12 20:10:52');

-- --------------------------------------------------------

--
-- Структура таблицы `comments`
--

CREATE TABLE `comments` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `user_name` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `lesson_id` int(11) NOT NULL,
  `comment` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Структура таблицы `faq`
--

CREATE TABLE `faq` (
  `id` int(11) NOT NULL,
  `question` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `answer` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `category` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `views` int(11) DEFAULT 0,
  `created_at` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Дамп данных таблицы `faq`
--

INSERT INTO `faq` (`id`, `question`, `answer`, `category`, `views`, `created_at`) VALUES
(1, 'Как начать обучение?', 'Просто выберите любой урок из списка и нажмите \"Начать обучение\". Каждый урок содержит теорию и практическое задание. После прохождения урока вы получите +10 очков рейтинга.', 'Общие', 0, '2026-05-12 15:35:24'),
(2, 'Как проверить решение?', 'Напишите код в редакторе и нажмите кнопку \"Проверить решение\". Система автоматически проверит ваш код и покажет результат. Если решение правильное - урок будет отмечен как пройденный, и вы получите +10 баллов к рейтингу.', 'Уроки', 0, '2026-05-12 15:35:24'),
(3, 'Что такое рейтинг?', 'Рейтинг начисляется за пройденные уроки (+10 очков) и успешно сданные тесты (+25 очков). Чем выше рейтинг, тем выше ваше место в таблице лидеров!', 'Рейтинг', 0, '2026-05-12 15:35:24'),
(4, 'Как получить достижения?', 'Достижения выдаются автоматически при выполнении определенных условий: прохождение уроков, успешная сдача тестов, набор определенного количества очков и т.д. Полученные достижения можно посмотреть во вкладке \"Достижения\".', 'Достижения', 0, '2026-05-12 15:35:24'),
(5, 'Бесплатно ли обучение?', 'Да, платформа полностью бесплатна для всех пользователей. Все уроки, тесты и материалы доступны без ограничений.', 'Общие', 0, '2026-05-12 15:35:24'),
(6, 'Что делать, если код не работает?', 'Проверьте синтаксис, убедитесь что все скобки и кавычки закрыты. Используйте кнопку \"Показать ответ\", чтобы посмотреть правильное решение. Также вы можете задать вопрос в чате поддержки (кнопка в правом нижнем углу).', 'Уроки', 0, '2026-05-12 15:35:24'),
(7, 'Какие языки программирования доступны?', 'На платформе доступны уроки по Python, HTML, CSS, JavaScript, алгоритмам, базам данных (SQL) и Git.', 'Общие', 0, '2026-05-12 15:35:24'),
(8, 'Могу ли я сохранить избранные уроки?', 'Да! Нажмите на звёздочку ⭐ рядом с любым уроком, и он добавится в раздел \"Избранное\". Там вы сможете быстро найти все понравившиеся уроки.', 'Избранное', 0, '2026-05-12 15:35:24'),
(9, 'Как посмотреть свой прогресс?', 'Ваш прогресс отображается на главной странице (сколько уроков пройдено) и в личном кабинете во вкладке \"Профиль\". Там же есть подробная статистика по категориям.', 'Профиль', 0, '2026-05-12 15:35:24'),
(10, 'Что делать, если я не понимаю тему?', 'Сначала внимательно прочитайте теорию в уроке. Если всё равно непонятно — посмотрите раздел \"Информация\" (там есть подробные материалы по каждой теме). Также можно задать вопрос в чате поддержки.', 'Уроки', 0, '2026-05-12 15:35:24'),
(11, 'Как пройти тест?', 'Перейдите во вкладку \"Тесты\", выберите нужный тест и отвечайте на вопросы. После завершения вы увидите результат в процентах. Проходной балл — 60%.', 'Тесты', 0, '2026-05-12 15:35:24'),
(12, 'Могу ли я перепройти тест?', 'Да, тесты можно проходить несколько раз. Результат каждого прохождения сохраняется. В карточке теста отображается ваш лучший результат.', 'Тесты', 0, '2026-05-12 15:35:24'),
(13, 'Как изменить пароль?', 'Войдите в профиль, нажмите на кнопку \"Сменить пароль\" и введите новый пароль. Если забыли пароль — обратитесь к администратору.', 'Аккаунт', 0, '2026-05-12 15:35:24'),
(14, 'Вижу ошибку \"Неправильно\", хотя код правильный?', 'Убедитесь, что вывод вашей программы точно совпадает с ожидаемым (проверьте пробелы, регистр букв, знаки препинания). Если уверены в правильности — напишите в чат поддержки, мы проверим.', 'Уроки', 0, '2026-05-12 15:35:24'),
(15, 'Как отслеживать свой прогресс?', 'На главной странице отображается общий прогресс (количество пройденных уроков). В разделе \"Профиль\" вы можете увидеть детальную статистику: прогресс по каждой категории, количество пройденных тестов и достижений.', 'Профиль', 0, '2026-05-12 15:35:24'),
(16, 'Есть ли тёмная тема?', 'Да! Нажмите на кнопку \"Тёмная тема\" в правом верхнем углу, чтобы переключиться между светлой и тёмной темой оформления. Ваш выбор сохранится.', 'Настройки', 0, '2026-05-12 15:35:24'),
(17, 'Как пользоваться чатом поддержки?', 'Нажмите на кнопку \"Чат поддержки\" в правом верхнем углу. Напишите ваш вопрос — бот ответит автоматически на частые вопросы, а если вопрос сложный — он будет передан оператору.', 'Поддержка', 0, '2026-05-12 15:35:24'),
(18, 'Могу ли я пропускать уроки?', 'Да, уроки можно проходить в любом порядке. Вы можете вернуться к любому уроку в любое время. Рекомендуем начинать с уроков уровня \"Начинающий\".', 'Уроки', 0, '2026-05-12 15:35:24'),
(19, 'Что означают иконки у уроков?', '⭐ — добавить в избранное, ✅ Пройдено — урок успешно завершён, 📝 Начать обучение — урок ещё не пройден.', 'Уроки', 0, '2026-05-12 15:35:24'),
(20, 'Как узнать свой рейтинг среди других?', 'Перейдите во вкладку \"Рейтинг\". Там отображается таблица всех пользователей, отсортированная по количеству баллов. Вы можете сравнить свой прогресс с другими учениками.', 'Рейтинг', 0, '2026-05-12 15:35:24');

-- --------------------------------------------------------

--
-- Структура таблицы `hints`
--

CREATE TABLE `hints` (
  `id` int(11) NOT NULL,
  `lesson_id` int(11) NOT NULL,
  `error_pattern` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `hint_text` text COLLATE utf8mb4_unicode_ci NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Дамп данных таблицы `hints`
--

INSERT INTO `hints` (`id`, `lesson_id`, `error_pattern`, `hint_text`) VALUES
(1, 1, 'print', 'Проверьте, что вы используете функцию print() для вывода текста'),
(2, 1, 'кавычки', 'Текст должен быть в кавычках: print(\"текст\")'),
(3, 2, 'city', 'Убедитесь, что вы создали переменную с именем city'),
(4, 2, '=', 'Используйте знак = для присваивания значения переменной'),
(5, 3, 'if', 'Проверьте синтаксис условного оператора if'),
(6, 4, '<h1>', 'Заголовок h1 должен быть закрыт тегом </h1>');

-- --------------------------------------------------------

--
-- Структура таблицы `info_materials`
--

CREATE TABLE `info_materials` (
  `id` int(11) NOT NULL,
  `title` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL,
  `category` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `icon` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `content` text COLLATE utf8mb4_unicode_ci NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Дамп данных таблицы `info_materials`
--

INSERT INTO `info_materials` (`id`, `title`, `category`, `icon`, `content`) VALUES
(1, 'Что такое программирование?', 'Основы', '1', '<h3>Что такое программирование?</h3><p>Это создание инструкций для компьютера.</p>'),
(2, 'Почему Python?', 'Python', '2', '<h3>Почему Python?</h3><p>Простой и понятный язык.</p>'),
(3, 'Python: Полное руководство для начинающих', 'Python', '3', '<h2>Python: Полное руководство для начинающих</h2><p>Python - мощный и простой язык программирования.</p><h3>Переменные и типы данных</h3><pre><code>age = 25                    # int (целое число)\nprice = 19.99              # float\nname = &quot;Анна&quot;              # str\nis_student = True          # bool\nfruits = [&quot;яблоко&quot;, &quot;банан&quot;] # list</code></pre><h3>Условные операторы</h3><pre><code>if age >= 18:\n    print(&quot;Совершеннолетний&quot;)\nelif age >= 16:\n    print(&quot;Может работать&quot;)\nelse:\n    print(&quot;Несовершеннолетний&quot;)</code></pre><h3>Циклы</h3><pre><code>for i in range(5):\n    print(f&quot;Итерация {i}&quot;)\n\ncount = 0\nwhile count < 5:\n    print(count)\n    count += 1</code></pre><h3>Функции</h3><pre><code>def greet(name):\n    return f&quot;Привет, {name}!&quot;\n\nmessage = greet(&quot;Анна&quot;)\nprint(message)</code></pre>'),
(4, 'HTML: Полное руководство по созданию веб-страниц', 'HTML/CSS', '4', '<h2>HTML: Полное руководство</h2><p>HTML - язык разметки для создания веб-страниц.</p><h3>Структура документа</h3><pre><code>&lt;!DOCTYPE html&gt;\n&lt;html&gt;\n&lt;head&gt;\n    &lt;title&gt;Моя страница&lt;/title&gt;\n&lt;/head&gt;\n&lt;body&gt;\n    &lt;h1&gt;Заголовок&lt;/h1&gt;\n    &lt;p&gt;Абзац текста&lt;/p&gt;\n&lt;/body&gt;\n&lt;/html&gt;</code></pre><h3>Основные теги</h3><pre><code>&lt;h1&gt;Заголовок 1 уровня&lt;/h1&gt;\n&lt;h2&gt;Заголовок 2 уровня&lt;/h2&gt;\n&lt;p&gt;Абзац текста&lt;/p&gt;\n&lt;strong&gt;Жирный текст&lt;/strong&gt;\n&lt;em&gt;Курсивный текст&lt;/em&gt;</code></pre><h3>Списки</h3><pre><code>&lt;ul&gt;\n    &lt;li&gt;Пункт 1&lt;/li&gt;\n    &lt;li&gt;Пункт 2&lt;/li&gt;\n&lt;/ul&gt;\n\n&lt;ol&gt;\n    &lt;li&gt;Первый&lt;/li&gt;\n    &lt;li&gt;Второй&lt;/li&gt;\n&lt;/ol&gt;</code></pre><h3>Ссылки и изображения</h3><pre><code>&lt;a href=&quot;https://example.com&quot;&gt;Текст ссылки&lt;/a&gt;\n&lt;img src=&quot;image.jpg&quot; alt=&quot;Описание&quot;&gt;</code></pre>'),
(5, 'CSS: Полное руководство по стилизации', 'HTML/CSS', '5', '<h2>CSS: Полное руководство</h2><p>CSS отвечает за внешний вид веб-страницы.</p><h3>Основные свойства</h3><pre><code>/* Цвета */\ncolor: red;\nbackground-color: blue;\n\n/* Текст */\nfont-family: Arial;\nfont-size: 16px;\ntext-align: center;\n\n/* Отступы */\nmargin: 10px;\npadding: 15px;\nborder: 1px solid black;\nborder-radius: 10px;</code></pre><h3>Flexbox</h3><pre><code>.container {\n    display: flex;\n    justify-content: center;\n    align-items: center;\n    gap: 20px;\n}</code></pre><h3>Адаптивный дизайн</h3><pre><code>@media (max-width: 768px) {\n    .container {\n        flex-direction: column;\n    }\n}</code></pre>'),
(6, 'JavaScript: Полное руководство', 'JavaScript', '6', '<h2>JavaScript: Полное руководство</h2><p>JavaScript делает веб-страницы интерактивными.</p><h3>Переменные и типы</h3><pre><code>let name = &quot;Анна&quot;;\nconst age = 25;\nlet numbers = [1, 2, 3];\nlet person = { name: &quot;Анна&quot;, age: 25 };</code></pre><h3>Функции</h3><pre><code>function greet(name) {\n    return &quot;Привет, &quot; + name;\n}\n\nconst square = (x) => x * x;</code></pre><h3>Массивы</h3><pre><code>let fruits = [&quot;яблоко&quot;, &quot;банан&quot;];\nfruits.push(&quot;апельсин&quot;);\nfruits.forEach(fruit => console.log(fruit));\nlet doubled = numbers.map(n => n * 2);</code></pre><h3>DOM и события</h3><pre><code>document.getElementById(&quot;btn&quot;).onclick = () => {\n    alert(&quot;Клик!&quot;);\n};\n\ndocument.querySelector(&quot;.text&quot;).innerHTML = &quot;Новый текст&quot;;</code></pre>'),
(7, 'SQL: Полное руководство по базам данных', 'Базы данных', '7', '<h2>SQL: Полное руководство</h2><p>SQL - язык для работы с базами данных.</p><h3>SELECT - выборка данных</h3><pre><code>SELECT * FROM users;\nSELECT name, age FROM users WHERE age > 18;\nSELECT * FROM users ORDER BY age DESC;</code></pre><h3>INSERT - добавление</h3><pre><code>INSERT INTO users (name, age) VALUES (&quot;Анна&quot;, 25);</code></pre><h3>UPDATE - обновление</h3><pre><code>UPDATE users SET age = 26 WHERE name = &quot;Анна&quot;;</code></pre><h3>DELETE - удаление</h3><pre><code>DELETE FROM users WHERE age < 18;</code></pre><h3>JOIN - объединение таблиц</h3><pre><code>SELECT users.name, orders.total\nFROM users\nINNER JOIN orders ON users.id = orders.user_id;</code></pre><h3>GROUP BY - группировка</h3><pre><code>SELECT city, COUNT(*) as count\nFROM users\nGROUP BY city;</code></pre>'),
(8, 'Git: Полное руководство', 'Git', '8', '<h2>Git: Полное руководство</h2><p>Git - система контроля версий.</p><h3>Основные команды</h3><pre><code>git init\ngit add .\ngit commit -m &quot;Первый коммит&quot;\ngit status\ngit log</code></pre><h3>Работа с ветками</h3><pre><code>git branch feature\ngit checkout feature\ngit merge feature\ngit branch -d feature</code></pre><h3>Удаленный репозиторий</h3><pre><code>git remote add origin https://github.com/user/repo.git\ngit push origin main\ngit pull origin main</code></pre>'),
(9, 'Алгоритмы: Полное руководство', 'Алгоритмы', '9', '<h2>Алгоритмы: Полное руководство</h2><p>Алгоритм - последовательность действий для решения задачи.</p><h3>Сложность алгоритмов</h3><ul><li>O(1) - константная</li><li>O(log n) - логарифмическая</li><li>O(n) - линейная</li><li>O(n log n) - быстрая сортировка</li><li>O(n²) - квадратичная</li></ul><h3>Линейный поиск</h3><pre><code>def linear_search(arr, target):\n    for i in range(len(arr)):\n        if arr[i] == target:\n            return i\n    return -1</code></pre><h3>Бинарный поиск</h3><pre><code>def binary_search(arr, target):\n    left, right = 0, len(arr)-1\n    while left <= right:\n        mid = (left+right)//2\n        if arr[mid] == target:\n            return mid\n        elif arr[mid] < target:\n            left = mid+1\n        else:\n            right = mid-1\n    return -1</code></pre><h3>Пузырьковая сортировка</h3><pre><code>def bubble_sort(arr):\n    n = len(arr)\n    for i in range(n):\n        for j in range(n-i-1):\n            if arr[j] > arr[j+1]:\n                arr[j], arr[j+1] = arr[j+1], arr[j]\n    return arr</code></pre><h3>Числа Фибоначчи</h3><pre><code>def fibonacci(n):\n    if n <= 1:\n        return n\n    a, b = 0, 1\n    for i in range(2, n+1):\n        a, b = b, a+b\n    return b</code></pre>'),
(10, 'React: Полное руководство', 'React', '10', '<h2>React: Полное руководство</h2><p>React - библиотека для создания интерфейсов.</p><h3>Компоненты</h3><pre><code>function Welcome({ name }) {\n    return &lt;h1&gt;Привет, {name}!&lt;/h1&gt;;\n}</code></pre><h3>State (состояние)</h3><pre><code>import { useState } from &quot;react&quot;;\n\nfunction Counter() {\n    const [count, setCount] = useState(0);\n    return (\n        &lt;button onClick={() => setCount(count+1)}&gt;\n            Счёт: {count}\n        &lt;/button&gt;\n    );\n}</code></pre><h3>useEffect</h3><pre><code>import { useEffect } from &quot;react&quot;;\n\nuseEffect(() => {\n    // Код выполняется при монтировании\n    fetchData();\n}, []);</code></pre><h3>Props</h3><pre><code>function UserCard({ name, age }) {\n    return (\n        &lt;div&gt;\n            &lt;h3&gt;{name}&lt;/h3&gt;\n            &lt;p&gt;Возраст: {age}&lt;/p&gt;\n        &lt;/div&gt;\n    );\n}</code></pre>'),
(11, 'Типы данных в Python: полный разбор', 'Python', '11', '<h2>Типы данных в Python: полный разбор</h2>\r\n\r\n<p>В Python есть несколько встроенных типов данных. Понимание типов данных - основа успешного программирования.</p>\r\n\r\n<h3>📌 Числовые типы</h3>\r\n<p><strong>int</strong> - целые числа (без десятичной точки)</p>\r\n<pre><code>age = 25\r\ncount = -10\r\nlarge_number = 1_000_000  # можно использовать подчеркивания для удобства чтения\r\nprint(type(age))  # &lt;class &apos;int&apos;&gt;</code></pre>\r\n\r\n<p><strong>float</strong> - числа с плавающей точкой (десятичные дроби)</p>\r\n<pre><code>price = 19.99\r\npi = 3.14159\r\ntemperature = -5.5\r\nprint(type(price))  # &lt;class &apos;float&apos;&gt;</code></pre>\r\n\r\n<p><strong>complex</strong> - комплексные числа (для научных вычислений)</p>\r\n<pre><code>z = 3 + 4j\r\nprint(z.real)  # 3.0\r\nprint(z.imag)  # 4.0</code></pre>\r\n\r\n<h3>📝 Строковый тип (str)</h3>\r\n<p>Строки - это последовательности символов. Используются для работы с текстом.</p>\r\n<pre><code># Создание строк\r\nname = &quot;Анна&quot;           # двойные кавычки\r\ncity = &apos;Москва&apos;         # одинарные кавычки\r\ntext = &quot;&quot;&quot;Многострочный\r\nтекст\r\nздесь&quot;&quot;&quot;\r\n\r\n# Методы строк\r\nprint(name.upper())      # АННА\r\nprint(name.lower())      # анна\r\nprint(name.capitalize()) # Анна\r\nprint(len(name))         # 4 (длина строки)\r\n\r\n# Форматирование строк\r\nage = 25\r\nprint(f&quot;Меня зовут {name}, мне {age} лет&quot;)  # f-строка\r\nprint(&quot;Меня зовут {}, мне {} лет&quot;.format(name, age))  # format()</code></pre>\r\n\r\n<h3>✓ Логический тип (bool)</h3>\r\n<p>Bool может быть только True или False. Используется в условиях.</p>\r\n<pre><code>is_student = True\r\nis_teacher = False\r\n\r\n# Логические операции\r\nprint(5 > 3)    # True\r\nprint(5 == 5)   # True\r\nprint(5 != 3)   # True\r\nprint(5 < 3)    # False\r\n\r\n# Логические операторы\r\nx = True\r\ny = False\r\nprint(x and y)  # False\r\nprint(x or y)   # True\r\nprint(not x)    # False</code></pre>\r\n\r\n<h3>📋 Списки (list)</h3>\r\n<p>Списки - упорядоченные изменяемые коллекции.</p>\r\n<pre><code># Создание списков\r\nnumbers = [1, 2, 3, 4, 5]\r\nfruits = [&quot;яблоко&quot;, &quot;банан&quot;, &quot;апельсин&quot;]\r\nmixed = [1, &quot;текст&quot;, True, 3.14]\r\n\r\n# Доступ к элементам\r\nprint(fruits[0])    # яблоко\r\nprint(fruits[-1])   # апельсин (последний)\r\nprint(fruits[1:3])  # срез [&quot;банан&quot;, &quot;апельсин&quot;]\r\n\r\n# Методы списков\r\nfruits.append(&quot;виноград&quot;)   # добавить в конец\r\nfruits.insert(1, &quot;киви&quot;)    # вставить на позицию\r\nfruits.remove(&quot;банан&quot;)      # удалить элемент\r\nlast = fruits.pop()         # удалить и вернуть последний\r\nfruits.sort()               # сортировка\r\nfruits.reverse()            # обратный порядок</code></pre>\r\n\r\n<h3>📖 Кортежи (tuple)</h3>\r\n<p>Кортежи - неизменяемые списки. Быстрее и безопаснее списков.</p>\r\n<pre><code># Создание кортежей\r\ncolors = (&quot;красный&quot;, &quot;синий&quot;, &quot;зеленый&quot;)\r\npoint = (10, 20)\r\n\r\n# Доступ к элементам\r\nprint(colors[0])    # красный\r\n\r\n# Кортежи нельзя изменять\r\n# colors[0] = &quot;желтый&quot;  # Ошибка!</code></pre>\r\n\r\n<h3>📚 Словари (dict)</h3>\r\n<p>Словари хранят пары &quot;ключ: значение&quot;.</p>\r\n<pre><code># Создание словаря\r\nperson = {\r\n    &quot;name&quot;: &quot;Анна&quot;,\r\n    &quot;age&quot;: 25,\r\n    &quot;city&quot;: &quot;Москва&quot;\r\n}\r\n\r\n# Доступ к значениям\r\nprint(person[&quot;name&quot;])        # Анна\r\nprint(person.get(&quot;age&quot;))     # 25\r\n\r\n# Добавление и изменение\r\nperson[&quot;job&quot;] = &quot;Программист&quot;\r\nperson[&quot;age&quot;] = 26\r\n\r\n# Методы словарей\r\nprint(person.keys())    # все ключи\r\nprint(person.values())  # все значения\r\nprint(person.items())   # все пары</code></pre>\r\n\r\n<h3>🔢 Множества (set)</h3>\r\n<p>Множества - неупорядоченные коллекции уникальных элементов.</p>\r\n<pre><code># Создание множества\r\nunique_numbers = {1, 2, 3, 3, 3, 4}  # будет {1, 2, 3, 4}\r\n\r\n# Методы множеств\r\nset1 = {1, 2, 3}\r\nset2 = {3, 4, 5}\r\n\r\nprint(set1 | set2)  # объединение: {1, 2, 3, 4, 5}\r\nprint(set1 & set2)  # пересечение: {3}\r\nprint(set1 - set2)  # разность: {1, 2}</code></pre>\r\n\r\n<h3>💡 Преобразование типов</h3>\r\n<pre><code># Преобразование в int\r\nint(&quot;123&quot;)    # 123\r\nint(3.14)     # 3\r\n\r\n# Преобразование в float\r\nfloat(10)     # 10.0\r\nfloat(&quot;3.14&quot;) # 3.14\r\n\r\n# Преобразование в str\r\nstr(123)      # &quot;123&quot;\r\n\r\n# Преобразование в list\r\nlist(&quot;hello&quot;) # [&quot;h&quot;, &quot;e&quot;, &quot;l&quot;, &quot;l&quot;, &quot;o&quot;]</code></pre>\r\n'),
(12, 'Работа со строками в Python', 'Python', '12', '<h2>Работа со строками в Python</h2>\r\n\r\n<p>Строки - один из самых часто используемых типов данных. Python предоставляет множество методов для работы с ними.</p>\r\n\r\n<h3>📌 Создание строк</h3>\r\n<pre><code># Разные способы создания строк\r\nstr1 = &apos;Hello World&apos;\r\nstr2 = &quot;Hello World&quot;\r\nstr3 = &quot;&quot;&quot;Многострочная\r\nстрока\r\nздесь&quot;&quot;&quot;\r\nstr4 = str(123)  # преобразование в строку</code></pre>\r\n\r\n<h3>🔗 Конкатенация (объединение) строк</h3>\r\n<pre><code>name = &quot;Анна&quot;\r\ngreeting = &quot;Привет, &quot; + name + &quot;!&quot;\r\nprint(greeting)  # Привет, Анна!\r\n\r\n# join() - эффективный способ объединения\r\nwords = [&quot;Python&quot;, &quot;лучший&quot;, &quot;язык&quot;]\r\nsentence = &quot; &quot;.join(words)\r\nprint(sentence)  # Python лучший язык</code></pre>\r\n\r\n<h3>📏 Длина строки и доступ к символам</h3>\r\n<pre><code>text = &quot;Python&quot;\r\nprint(len(text))    # 6\r\nprint(text[0])      # P (первый символ)\r\nprint(text[-1])     # n (последний символ)\r\nprint(text[1:4])    # yth (срез от 1 до 4)</code></pre>\r\n\r\n<h3>🔄 Изменение регистра</h3>\r\n<pre><code>text = &quot;Hello World&quot;\r\nprint(text.upper())      # HELLO WORLD\r\nprint(text.lower())      # hello world\r\nprint(text.capitalize()) # Hello world\r\nprint(text.title())      # Hello World\r\nprint(text.swapcase())   # hELLO wORLD</code></pre>\r\n\r\n<h3>🔍 Поиск в строке</h3>\r\n<pre><code>text = &quot;Python programming is fun&quot;\r\nprint(text.find(&quot;programming&quot;))  # 7 (индекс начала)\r\nprint(text.find(&quot;Java&quot;))         # -1 (не найдено)\r\nprint(&quot;fun&quot; in text)             # True\r\nprint(&quot;Java&quot; in text)            # False\r\nprint(text.count(&quot;n&quot;))           # 3 (количество вхождений)</code></pre>\r\n\r\n<h3>✂️ Разделение строк</h3>\r\n<pre><code>text = &quot;яблоко,банан,апельсин&quot;\r\nfruits = text.split(&quot;,&quot;)\r\nprint(fruits)  # [&apos;яблоко&apos;, &apos;банан&apos;, &apos;апельсин&apos;]\r\n\r\ntext2 = &quot;Python is great&quot;\r\nwords = text2.split()\r\nprint(words)   # [&apos;Python&apos;, &apos;is&apos;, &apos;great&apos;]</code></pre>\r\n\r\n<h3>🧹 Очистка строк</h3>\r\n<pre><code>text = &quot;   Привет   &quot;\r\nprint(text.strip())   # &quot;Привет&quot; (удаляет пробелы)\r\nprint(text.lstrip())  # &quot;Привет   &quot;\r\nprint(text.rstrip())  # &quot;   Привет&quot;\r\n\r\n# Удаление конкретных символов\r\ntext2 = &quot;...Python...&quot;\r\nprint(text2.strip(&quot;.&quot;))  # &quot;Python&quot;</code></pre>\r\n\r\n<h3>🔄 Замена в строках</h3>\r\n<pre><code>text = &quot;Python is good&quot;\r\nprint(text.replace(&quot;good&quot;, &quot;great&quot;))  # &quot;Python is great&quot;</code></pre>\r\n\r\n<h3>🔎 Проверка содержимого</h3>\r\n<pre><code>text = &quot;Python123&quot;\r\nprint(text.isalpha())   # False (есть цифры)\r\nprint(text.isdigit())   # False (есть буквы)\r\nprint(text.isalnum())   # True (только буквы и цифры)\r\n\r\ntext2 = &quot;   &quot;\r\nprint(text2.isspace())  # True (только пробелы)\r\n\r\ntext3 = &quot;python&quot;\r\nprint(text3.islower())  # True\r\nprint(text3.isupper())  # False</code></pre>\r\n\r\n<h3>📊 Форматирование строк</h3>\r\n<pre><code>name = &quot;Анна&quot;\r\nage = 25\r\ncity = &quot;Москва&quot;\r\n\r\n# f-строки (современный способ, Python 3.6+)\r\nprint(f&quot;Меня зовут {name}, мне {age} лет&quot;)\r\n\r\n# format() метод\r\nprint(&quot;Меня зовут {}, мне {} лет&quot;.format(name, age))\r\n\r\n# % форматирование (старый способ)\r\nprint(&quot;Меня зовут %s, мне %d лет&quot; % (name, age))</code></pre>\r\n\r\n<h3>💡 Полезные примеры</h3>\r\n<pre><code># Проверка email на валидность\r\nemail = &quot;user@example.com&quot;\r\nif &quot;@&quot; in email and &quot;.&quot; in email:\r\n    print(&quot;Email корректен&quot;)\r\n\r\n# Первая буква каждого слова заглавная\r\ntext = &quot;hello world python&quot;\r\nprint(text.title())  # &quot;Hello World Python&quot;\r\n\r\n# Переворот строки\r\ntext = &quot;Python&quot;\r\nprint(text[::-1])  # &quot;nohtyP&quot;</code></pre>\r\n'),
(13, 'Условные операторы в Python', 'Python', '13', '<h2>Условные операторы в Python</h2>\r\n<p>Условные операторы позволяют программе принимать решения и выполнять разные действия в зависимости от условий.</p>\r\n\r\n<h3>Оператор if</h3>\r\n<pre><code>age = 18\r\nif age >= 18:\r\n    print(\"Вы совершеннолетний\")</code></pre>\r\n\r\n<h3>Оператор if-else</h3>\r\n<pre><code>age = 16\r\nif age >= 18:\r\n    print(\"Вы совершеннолетний\")\r\nelse:\r\n    print(\"Вы несовершеннолетний\")</code></pre>\r\n\r\n<h3>Оператор if-elif-else</h3>\r\n<pre><code>score = 85\r\nif score >= 90:\r\n    print(\"Отлично!\")\r\nelif score >= 75:\r\n    print(\"Хорошо!\")\r\nelif score >= 60:\r\n    print(\"Удовлетворительно\")\r\nelse:\r\n    print(\"Нужно подтянуть\")</code></pre>\r\n\r\n<h3>💡 Полезные примеры</h3>\r\n<pre><code># Проверка чётности\r\nnumber = 10\r\nif number % 2 == 0:\r\n    print(f\"{number} - чётное число\")\r\nelse:\r\n    print(f\"{number} - нечётное число\")\r\n\r\n# Тернарный оператор\r\nstatus = \"Взрослый\" if age >= 18 else \"Ребёнок\"</code></pre>'),
(14, 'Циклы в Python (for и while)', 'Python', '14', '<h2>Циклы в Python</h2>\r\n<p>Циклы позволяют выполнять один и тот же блок кода несколько раз.</p>\r\n\r\n<h3>Цикл for</h3>\r\n<pre><code># Перебор диапазона чисел\r\nfor i in range(5):\r\n    print(i)  # 0,1,2,3,4\r\n\r\n# От 1 до 5\r\nfor i in range(1, 6):\r\n    print(i)  # 1,2,3,4,5\r\n\r\n# С шагом 2\r\nfor i in range(0, 10, 2):\r\n    print(i)  # 0,2,4,6,8\r\n\r\n# Перебор списка\r\nfruits = [\"яблоко\", \"банан\", \"апельсин\"]\r\nfor fruit in fruits:\r\n    print(f\"Я люблю {fruit}\")</code></pre>\r\n\r\n<h3>Цикл while</h3>\r\n<pre><code># Простой счётчик\r\ni = 0\r\nwhile i < 5:\r\n    print(i)\r\n    i += 1\r\n\r\n# Сумма чисел\r\ntotal = 0\r\ni = 1\r\nwhile i <= 100:\r\n    total += i\r\n    i += 1\r\nprint(f\"Сумма от 1 до 100: {total}\")</code></pre>\r\n\r\n<h3>Операторы break и continue</h3>\r\n<pre><code># break - прерывает цикл\r\nfor i in range(10):\r\n    if i == 5:\r\n        break\r\n    print(i)  # 0,1,2,3,4\r\n\r\n# continue - пропускает итерацию\r\nfor i in range(10):\r\n    if i % 2 == 0:\r\n        continue\r\n    print(i)  # 1,3,5,7,9</code></pre>'),
(15, 'Функции в Python', 'Python', '15', '<h2>Функции в Python</h2>\r\n<p>Функции позволяют группировать код и использовать его многократно.</p>\r\n\r\n<h3>Создание и вызов функции</h3>\r\n<pre><code>def greet():\r\n    print(\"Привет, мир!\")\r\n\r\ngreet()  # Привет, мир!</code></pre>\r\n\r\n<h3>Функции с параметрами</h3>\r\n<pre><code>def greet_person(name):\r\n    print(f\"Привет, {name}!\")\r\n\r\ngreet_person(\"Анна\")  # Привет, Анна!</code></pre>\r\n\r\n<h3>Функции с возвратом значения</h3>\r\n<pre><code>def add(a, b):\r\n    return a + b\r\n\r\nresult = add(5, 3)\r\nprint(result)  # 8</code></pre>\r\n\r\n<h3>Параметры по умолчанию</h3>\r\n<pre><code>def greet(name=\"Гость\"):\r\n    print(f\"Привет, {name}!\")\r\n\r\ngreet()          # Привет, Гость!\r\ngreet(\"Анна\")    # Привет, Анна!</code></pre>\r\n\r\n<h3>Простая проверка чётности</h3>\r\n<pre><code>def is_even(number):\r\n    return number % 2 == 0\r\n\r\nprint(is_even(4))  # True\r\nprint(is_even(5))  # False</code></pre>'),
(16, 'Основы HTML: таблицы и формы', 'HTML/CSS', '16', '<h2>HTML: Таблицы и формы</h2>\r\n\r\n<h3>Таблицы</h3>\r\n<pre><code>&lt;table border=\"1\"&gt;\r\n    &lt;tr&gt;\r\n        &lt;th&gt;Имя&lt;/th&gt;\r\n        &lt;th&gt;Возраст&lt;/th&gt;\r\n    &lt;/tr&gt;\r\n    &lt;tr&gt;\r\n        &lt;td&gt;Анна&lt;/td&gt;\r\n        &lt;td&gt;25&lt;/td&gt;\r\n    &lt;/tr&gt;\r\n    &lt;tr&gt;\r\n        &lt;td&gt;Иван&lt;/td&gt;\r\n        &lt;td&gt;30&lt;/td&gt;\r\n    &lt;/tr&gt;\r\n&lt;/table&gt;</code></pre>\r\n\r\n<h3>Формы для ввода данных</h3>\r\n<pre><code>&lt;form action=\"/submit\" method=\"post\"&gt;\r\n    &lt;label&gt;Имя:&lt;/label&gt;\r\n    &lt;input type=\"text\" name=\"name\" placeholder=\"Введите имя\"&gt;\r\n    \r\n    &lt;label&gt;Email:&lt;/label&gt;\r\n    &lt;input type=\"email\" name=\"email\" placeholder=\"example@mail.ru\"&gt;\r\n    \r\n    &lt;label&gt;Сообщение:&lt;/label&gt;\r\n    &lt;textarea name=\"message\" rows=\"5\"&gt;&lt;/textarea&gt;\r\n    \r\n    &lt;button type=\"submit\"&gt;Отправить&lt;/button&gt;\r\n&lt;/form&gt;</code></pre>\r\n\r\n<h3>Типы полей ввода</h3>\r\n<pre><code>&lt;input type=\"text\"&gt;      - текстовое поле\r\n&lt;input type=\"password\"&gt;  - поле для пароля\r\n&lt;input type=\"email\"&gt;     - поле для email\r\n&lt;input type=\"number\"&gt;    - поле для чисел\r\n&lt;input type=\"checkbox\"&gt;  - флажок\r\n&lt;input type=\"radio\"&gt;     - переключатель\r\n&lt;input type=\"date\"&gt;      - выбор даты\r\n&lt;select&gt; &lt;option&gt;       - выпадающий список</code></pre>'),
(17, 'Основы CSS: позиционирование', 'HTML/CSS', '17', '<h2>CSS: Позиционирование элементов</h2>\r\n\r\n<h3>Position: static (по умолчанию)</h3>\r\n<p>Элементы располагаются в обычном потоке документа.</p>\r\n\r\n<h3>Position: relative</h3>\r\n<pre><code>.box {\r\n    position: relative;\r\n    top: 20px;\r\n    left: 10px;\r\n}</code></pre>\r\n\r\n<h3>Position: absolute</h3>\r\n<pre><code>.box {\r\n    position: absolute;\r\n    top: 0;\r\n    right: 0;\r\n}</code></pre>\r\n\r\n<h3>Position: fixed</h3>\r\n<pre><code>.header {\r\n    position: fixed;\r\n    top: 0;\r\n    width: 100%;\r\n}</code></pre>\r\n\r\n<h3>Flexbox (гибкие контейнеры)</h3>\r\n<pre><code>.container {\r\n    display: flex;\r\n    justify-content: center;   /* центрирование по горизонтали */\r\n    align-items: center;       /* центрирование по вертикали */\r\n    gap: 20px;                 /* расстояние между элементами */\r\n}</code></pre>\r\n\r\n<h3>Grid (сетки)</h3>\r\n<pre><code>.grid {\r\n    display: grid;\r\n    grid-template-columns: 1fr 2fr 1fr;\r\n    gap: 15px;\r\n}</code></pre>'),
(18, 'Git: работа с ветками', 'Git', '18', '<h2>Git: Ветвление</h2>\r\n<p>Ветки в Git позволяют разрабатывать новые функции независимо от основной версии.</p>\r\n\r\n<h3>Основные команды для работы с ветками</h3>\r\n<pre><code># Создать новую ветку\r\ngit branch new-feature\r\n\r\n# Переключиться на ветку\r\ngit checkout new-feature\r\n\r\n# Создать и сразу переключиться\r\ngit checkout -b new-feature\r\n\r\n# Показать все ветки\r\ngit branch -a\r\n\r\n# Переключиться обратно на main\r\ngit checkout main\r\n\r\n# Объединить ветку с main\r\ngit merge new-feature\r\n\r\n# Удалить ветку\r\ngit branch -d new-feature</code></pre>\r\n\r\n<h3>Пример рабочего процесса</h3>\r\n<pre><code>git checkout main\r\ngit pull origin main\r\ngit checkout -b feature/login-page\r\n# ... работаем над новой функцией ...\r\ngit add .\r\ngit commit -m \"Добавлена страница входа\"\r\ngit checkout main\r\ngit merge feature/login-page\r\ngit branch -d feature/login-page</code></pre>'),
(19, 'Как подготовиться к собеседованию по программированию', 'Карьера', '19', '<h2>Как подготовиться к собеседованию по программированию</h2>\r\n\r\n<h3>1. Повторите основы</h3>\r\n<ul>\r\n<li>Переменные, типы данных, операции</li>\r\n<li>Условные операторы (if-else)</li>\r\n<li>Циклы (for, while)</li>\r\n<li>Функции и их вызов</li>\r\n<li>Массивы и списки</li>\r\n</ul>\r\n\r\n<h3>2. Алгоритмы и структуры данных</h3>\r\n<ul>\r\n<li>Линейный и бинарный поиск</li>\r\n<li>Сортировка (пузырьковая, быстрая)</li>\r\n<li>Рекурсия</li>\r\n</ul>\r\n\r\n<h3>3. Практикуйтесь на задачах</h3>\r\n<p>Решайте задачи на нашем сайте — вкладка \"Тесты\" и \"Уроки\" помогут закрепить знания!</p>\r\n\r\n<h3>4. Что почитать перед собеседованием</h3>\r\n<ul>\r\n<li>\"Грокаем алгоритмы\" — Адитья Бхаргава</li>\r\n<li>\"Изучаем Python\" — Марк Лутц</li>\r\n</ul>\r\n\r\n<h3>5. Soft skills</h3>\r\n<p>Умение объяснить свои решения, задавать вопросы и работать в команде — не менее важно, чем технические навыки!</p>'),
(20, 'Советы по написанию чистого кода', 'Советы', '20', '<h2>Советы по написанию чистого кода</h2>\r\n\r\n<h3>1. Понятные имена переменных</h3>\r\n<pre><code># Плохо\r\nx = 5\r\na = \"Иван\"\r\n\r\n# Хорошо\r\nuser_age = 5\r\nuser_name = \"Иван\"</code></pre>\r\n\r\n<h3>2. Комментарии</h3>\r\n<p>Комментируйте сложные моменты, но не очевидные вещи.</p>\r\n<pre><code># Плохо\r\ni = i + 1  # увеличиваем i на 1\r\n\r\n# Хорошо\r\n# Вычисляем корни квадратного уравнения\r\ndiscriminant = b**2 - 4*a*c</code></pre>\r\n\r\n<h3>3. Разбивайте на функции</h3>\r\n<p>Одна функция — одна задача.</p>\r\n\r\n<h3>4. Не повторяйтесь (DRY)</h3>\r\n<p>Вместо копирования кода создайте функцию.</p>\r\n\r\n<h3>5. Пробелы и отступы</h3>\r\n<p>Используйте отступы для улучшения читаемости.</p>\r\n\r\n<h3>6. Обработка ошибок</h3>\r\n<pre><code>try:\r\n    number = int(input(\"Введите число: \"))\r\nexcept ValueError:\r\n    print(\"Это не число!\")</code></pre>'),
(21, 'Как не бояться ошибок и отлаживать код', 'Советы', '21', '<h2>Как не бояться ошибок и отлаживать код</h2>\r\n\r\n<h3>1. Ошибки — это нормально</h3>\r\n<p>Даже опытные программисты ошибаются. Ошибки помогают учиться!</p>\r\n\r\n<h3>2. Читайте сообщения об ошибках</h3>\r\n<p>Python говорит, где и что пошло не так. Пример:</p>\r\n<pre><code>SyntaxError: invalid syntax\r\nNameError: name \"x\" is not defined</code></pre>\r\n\r\n<h3>3. Используйте print() для отладки</h3>\r\n<pre><code>def calculate(a, b):\r\n    print(f\"a={a}, b={b}\")  # Что пришло в функцию?\r\n    result = a + b\r\n    print(f\"result={result}\")  # Что получилось?\r\n    return result</code></pre>\r\n\r\n<h3>4. Проверяйте типы данных</h3>\r\n<pre><code>print(type(variable))  # <class \"int\"></code></pre>\r\n\r\n<h3>5. Запускайте код по частям</h3>\r\n<p>Проверяйте небольшие блоки, чтобы легче найти ошибку.</p>\r\n\r\n<h3>6. Гуглите ошибку</h3>\r\n<p>Скорее всего, кто-то уже сталкивался с такой же проблемой.</p>'),
(22, 'Переменные в Python: полное руководство', 'Python', '22', '<h2>Переменные в Python</h2><p>Переменные — это \"контейнеры\" для хранения данных.</p><h3>Как создать переменную</h3><pre><code>name = \"Анна\"\nage = 25\nis_student = True</code></pre><h3>Типы переменных</h3><pre><code>count = 10        # int\nprice = 19.99     # float\nmessage = \"Привет\" # str\nis_ready = True   # bool</code></pre><h3>Пример из теста</h3><p>Вопрос: \"Какой тип данных у переменной x = 5?\" Ответ: int</p>'),
(23, 'Условные операторы: if-elif-else', 'Python', '23', '<h2>Условные операторы в Python</h2><h3>Простой if</h3><pre><code>temperature = 25\nif temperature > 20:\n    print(\"Тепло!\")</code></pre><h3>if-else</h3><pre><code>age = 16\nif age >= 18:\n    print(\"Совершеннолетний\")\nelse:\n    print(\"Несовершеннолетний\")</code></pre><h3>Операторы сравнения</h3><p>== равно, != не равно, > больше, < меньше, >= больше или равно, <= меньше или равно</p>'),
(24, 'Циклы for и while в Python', 'Python', '24', '<h2>Циклы в Python</h2><h3>Цикл for</h3><pre><code>for i in range(5):\n    print(i)  # 0,1,2,3,4\n\nfor i in range(2, 11, 2):\n    print(i)  # 2,4,6,8,10</code></pre><h3>Цикл while</h3><pre><code>i = 0\nwhile i < 5:\n    print(i)\n    i += 1</code></pre><h3>Задание из урока</h3><p>Выведите четные числа от 1 до 20:</p><pre><code>for i in range(2, 21, 2):\n    print(i)</code></pre>'),
(25, 'Списки (list) в Python', 'Python', '25', '<h2>Списки в Python</h2><h3>Создание списка</h3><pre><code>numbers = [1, 2, 3, 4, 5]\nfruits = [\"яблоко\", \"банан\", \"апельсин\"]</code></pre><h3>Доступ к элементам</h3><pre><code>print(fruits[0])   # яблоко\nprint(fruits[-1])  # апельсин</code></pre><h3>Сумма элементов</h3><pre><code>total = sum(numbers)  # 15</code></pre><h3>Задание из урока</h3><pre><code>numbers = [1, 2, 3, 4, 5]\nprint(sum(numbers))</code></pre>'),
(26, 'Арифметические операции в Python', 'Python', '26', '<h2>Арифметические операции</h2><h3>Операторы</h3><pre><code>+   сложение\n-   вычитание\n*   умножение\n/   деление\n//  целочисленное деление\n%   остаток\n**  степень</code></pre><h3>Пример</h3><pre><code>a = 10\nb = 3\nprint(a + b)   # 13\nprint(a * b)   # 30\nprint(a / b)   # 3.33\nprint(a // b)  # 3\nprint(a % b)   # 1</code></pre><h3>Задание из урока</h3><pre><code>width = 5\nheight = 7\narea = width * height\nprint(area)  # 35</code></pre>'),
(27, 'Функции в Python', 'Python', '27', '<h2>Функции в Python</h2><h3>Создание и вызов</h3><pre><code>def greet():\n    print(\"Привет!\")\n\ngreet()</code></pre><h3>Функция с параметром</h3><pre><code>def greet_person(name):\n    print(f\"Привет, {name}!\")</code></pre><h3>Функция с возвратом</h3><pre><code>def add(a, b):\n    return a + b\n\nresult = add(5, 3)  # 8</code></pre><h3>Задание из урока</h3><pre><code>def is_even(number):\n    return number % 2 == 0</code></pre>'),
(28, 'Строки в Python', 'Python', '28', '<h2>Строки в Python</h2><h3>Методы строк</h3><pre><code>text = \"python\"\nprint(text.upper())      # PYTHON\nprint(text.lower())      # python\nprint(text.capitalize()) # Python\nprint(len(text))         # 6</code></pre><h3>Задание из урока</h3><pre><code>city = \"Москва\"\nprint(city.upper())  # МОСКВА</code></pre>'),
(29, 'Типы данных: краткий справочник', 'Python', '29', '<h2>Типы данных</h2><table border=\"1\"><tr><th>Тип</th><th>Что хранит</th><th>Пример</th></tr><tr><td>int</td><td>Целые числа</td><td>10, -5, 100</td></tr><tr><td>float</td><td>Дробные числа</td><td>3.14, 2.5</td></tr><tr><td>str</td><td>Текст</td><td>\"Привет\"</td></tr><tr><td>bool</td><td>True/False</td><td>True, False</td></tr><tr><td>list</td><td>Список</td><td>[1, 2, 3]</td></tr></table><h3>Проверка типа</h3><pre><code>age = 25\nprint(type(age))  # int</code></pre><h3>Вопросы из тестов</h3><p>Вопрос: Какой тип у x = 5? Ответ: int</p>'),
(30, 'Как успешно пройти тест на КодСтарт', 'Советы', '30', '<h2>Советы для успешного прохождения тестов</h2><h3>1. Сначала прочитайте теорию</h3><p>Изучите материалы во вкладке \"Информация\"</p><h3>2. Потренируйтесь на уроках</h3><p>Выполните практические задания</p><h3>3. Шпаргалка для теста \"Основы Python\"</h3><pre><code>print()     - вывод\ninput()     - ввод\nint, float, str, bool - типы данных\nif, elif, else - условия\nfor, while  - циклы\n#           - комментарий</code></pre>'),
(31, 'Что такое алгоритмы? Простыми словами', 'Алгоритмы', '31', '<h2>Что такое алгоритмы?</h2>\r\n<p>Алгоритм — это последовательность шагов для решения задачи. Как рецепт приготовления пирога.</p>\r\n<h3>Пример алгоритма \"Приготовить чай\"</h3>\r\n<pre><code>1. Налить воду в чайник\r\n2. Включить чайник\r\n3. Положить чайный пакетик в кружку\r\n4. Залить кипятком\r\n5. Подождать 3 минуты\r\n6. Выпить чай</code></pre>\r\n<h3>Алгоритмы в программировании</h3>\r\n<pre><code># Поиск максимального числа\r\ndef find_max(numbers):\r\n    max_num = numbers[0]\r\n    for num in numbers:\r\n        if num > max_num:\r\n            max_num = num\r\n    return max_num\r\n\r\nprint(find_max([5, 12, 8, 20, 3]))  # 20</code></pre>\r\n<h3>Зачем учить алгоритмы?</h3>\r\n<ul><li>Учат думать логически</li><li>Помогают писать эффективный код</li><li>Нужны на собеседованиях</li></ul>'),
(32, 'Рекурсия — простое объяснение', 'Алгоритмы', '32', '<h2>Что такое рекурсия?</h2>\r\n<p>Рекурсия — когда функция вызывает сама себя. Как матрёшка: внутри одной матрёшки другая, внутри неё — третья.</p>\r\n<h3>Пример: факториал числа</h3>\r\n<pre><code>def factorial(n):\r\n    if n <= 1:      # Базовый случай (остановка)\r\n        return 1\r\n    return n * factorial(n - 1)  # Рекурсивный вызов\r\n\r\nprint(factorial(5))  # 120</code></pre>\r\n<p>Как это работает:</p>\r\n<pre><code>factorial(5) = 5 * factorial(4)\r\nfactorial(4) = 4 * factorial(3)\r\nfactorial(3) = 3 * factorial(2)\r\nfactorial(2) = 2 * factorial(1)\r\nfactorial(1) = 1\r\nРезультат: 5*4*3*2*1 = 120</code></pre>\r\n<h3>Главное правило рекурсии</h3>\r\n<p><strong>Всегда должен быть базовый случай!</strong> Иначе рекурсия будет бесконечной.</p>'),
(33, 'Сортировка пузырьком для начинающих', 'Алгоритмы', '33', '<h2>Сортировка пузырьком</h2>\r\n<p>Самый простой алгоритм сортировки. Название пришло от того, что большие элементы \"всплывают\" в конец списка.</p>\r\n<pre><code>def bubble_sort(arr):\r\n    n = len(arr)\r\n    for i in range(n):\r\n        for j in range(n - i - 1):\r\n            if arr[j] > arr[j + 1]:\r\n                arr[j], arr[j + 1] = arr[j + 1], arr[j]\r\n    return arr\r\n\r\nnumbers = [64, 34, 25, 12, 22, 11, 90]\r\nprint(bubble_sort(numbers))  # [11, 12, 22, 25, 34, 64, 90]</code></pre>\r\n<h3>Как это работает?</h3>\r\n<p>Сравниваем пары соседних элементов. Если первый больше второго — меняем местами. Повторяем, пока список не отсортирован.</p>'),
(34, 'Основы SQL для начинающих', 'Базы данных', '34', '<h2>Что такое SQL?</h2>\r\n<p>SQL — язык для работы с базами данных. Позволяет сохранять, искать и изменять данные.</p>\r\n<h3>Основные команды (обязательно знать для тестов!)</h3>\r\n<pre><code>-- Выбрать все данные из таблицы\r\nSELECT * FROM users;\r\n\r\n-- Выбрать только нужные столбцы\r\nSELECT name, age FROM users;\r\n\r\n-- Выбрать с условием\r\nSELECT * FROM users WHERE age > 18;\r\n\r\n-- Добавить новую запись\r\nINSERT INTO users (name, age) VALUES (\"Анна\", 25);\r\n\r\n-- Обновить данные\r\nUPDATE users SET age = 26 WHERE name = \"Анна\";\r\n\r\n-- Удалить запись\r\nDELETE FROM users WHERE name = \"Анна\";</code></pre>\r\n<h3>Часто задаваемые вопросы в тестах</h3>\r\n<ul><li><strong>Как выбрать все данные из таблицы?</strong> SELECT * FROM users</li>\r\n<li><strong>Как добавить запись?</strong> INSERT INTO...</li>\r\n<li><strong>Как удалить таблицу?</strong> DROP TABLE users</li>\r\n<li><strong>Как отсортировать данные?</strong> ORDER BY age DESC</li></ul>'),
(35, 'HTML и CSS: что нужно знать перед тестом', 'HTML/CSS', '35', '<h2>HTML и CSS для начинающих</h2>\r\n<h3>Основные теги HTML (обязательно!)</h3>\r\n<pre><code>&lt;h1&gt;Заголовок 1 уровня&lt;/h1&gt;\r\n&lt;p&gt;Абзац текста&lt;/p&gt;\r\n&lt;a href=\"https://example.com\"&gt;Ссылка&lt;/a&gt;\r\n&lt;img src=\"photo.jpg\" alt=\"Фото\"&gt;\r\n&lt;ul&gt;&lt;li&gt;Пункт списка&lt;/li&gt;&lt;/ul&gt;\r\n&lt;table&gt;&lt;tr&gt;&lt;td&gt;Ячейка&lt;/td&gt;&lt;/tr&gt;&lt;/table&gt;</code></pre>\r\n<h3>Основные CSS свойства</h3>\r\n<pre><code>color: red;           /* цвет текста */\r\nbackground-color: blue; /* цвет фона */\r\nfont-size: 16px;      /* размер шрифта */\r\nmargin: 10px;         /* внешний отступ */\r\npadding: 15px;        /* внутренний отступ */\r\nborder: 1px solid black; /* рамка */\r\ndisplay: flex;        /* гибкое расположение */</code></pre>\r\n<h3>Вопросы из тестов</h3>\r\n<ul><li><strong>Какой тег для заголовка?</strong> &lt;h1&gt;</li>\r\n<li><strong>Какой тег для абзаца?</strong> &lt;p&gt;</li>\r\n<li><strong>Как сделать текст красным?</strong> color: red;</li></ul>'),
(36, 'Git: основы для новичков', 'Git', '36', '<h2>Git — система контроля версий</h2>\r\n<p>Git помогает отслеживать изменения в коде и работать в команде.</p>\r\n<h3>Основные команды (нужно знать для тестов!)</h3>\r\n<pre><code># Инициализация репозитория\r\ngit init\r\n\r\n# Добавить файлы для коммита\r\ngit add .\r\ngit add filename.txt\r\n\r\n# Создать коммит (сохранить изменения)\r\ngit commit -m \"Описание изменений\"\r\n\r\n# Показать статус\r\ngit status\r\n\r\n# Показать историю коммитов\r\ngit log\r\n\r\n# Создать ветку\r\ngit branch new-feature\r\n\r\n# Переключиться на ветку\r\ngit checkout new-feature\r\n\r\n# Скачать изменения из удалённого репозитория\r\ngit pull origin main\r\n\r\n# Отправить изменения\r\ngit push origin main</code></pre>\r\n<h3>Важно!</h3>\r\n<p>Команда <strong>git init</strong> создаёт репозиторий.<br>\r\nКоманда <strong>git commit -m \"...\"</strong> сохраняет изменения.</p>'),
(37, 'JavaScript: что нужно знать для теста', 'JavaScript', '37', '<h2>JavaScript основы для тестов</h2>\r\n<h3>Переменные</h3>\r\n<pre><code>let name = \"Анна\";    // можно менять\r\nconst age = 25;       // нельзя менять\r\nvar old = \"устарело\"; // лучше не использовать</code></pre>\r\n<h3>Типы данных</h3>\r\n<pre><code>let num = 10;          // число\r\nlet text = \"Привет\";   // строка\r\nlet isTrue = true;     // булево (true/false)\r\nlet arr = [1, 2, 3];   // массив\r\nlet obj = {name: \"Анна\"}; // объект</code></pre>\r\n<h3>Функции</h3>\r\n<pre><code>function greet(name) {\r\n    return \"Привет, \" + name;\r\n}\r\n\r\nconst square = (x) => x * x;  // стрелочная функция</code></pre>\r\n<h3>Вывод в консоль</h3>\r\n<pre><code>console.log(\"Привет, мир!\");</code></pre>\r\n<h3>Частые вопросы в тестах</h3>\r\n<ul><li><strong>Как объявить переменную?</strong> let x = 5</li>\r\n<li><strong>Как вывести в консоль?</strong> console.log(\"...\")</li>\r\n<li><strong>Как создать массив?</strong> let arr = [1, 2, 3]</li></ul>'),
(38, 'Как отлаживать код: советы для новичков', 'Советы', '38', '<h2>Как находить ошибки в коде</h2>\r\n<h3>1. Внимательно читайте сообщение об ошибке</h3>\r\n<p>Python всегда говорит, где и что пошло не так:</p>\r\n<pre><code>NameError: name \"x\" is not defined → переменная x не создана\r\nSyntaxError: invalid syntax → ошибка в написании</code></pre>\r\n<h3>2. Используйте print() для отладки</h3>\r\n<pre><code>def calculate(a, b):\r\n    print(f\"a={a}, b={b}\")  # что пришло?\r\n    result = a + b\r\n    print(f\"result={result}\")  # что получилось?\r\n    return result</code></pre>\r\n<h3>3. Проверяйте типы данных</h3>\r\n<pre><code>age = \"25\"        # строка\r\nprint(age + 5)    # Ошибка! Нельзя складывать строку и число\r\nage = int(age)    # преобразуем в число\r\nprint(age + 5)    # 30 — работает!</code></pre>\r\n<h3>4. Разбивайте сложную задачу на маленькие шаги</h3>\r\n<p>Проверяйте каждый шаг отдельно.</p>');

-- --------------------------------------------------------

--
-- Структура таблицы `lessons`
--

CREATE TABLE `lessons` (
  `id` int(11) NOT NULL,
  `title` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL,
  `category` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `difficulty` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT 'Начинающий',
  `theory` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `task_description` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `starter_code` text COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `expected_output` varchar(500) COLLATE utf8mb4_unicode_ci DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Дамп данных таблицы `lessons`
--

INSERT INTO `lessons` (`id`, `title`, `category`, `difficulty`, `theory`, `task_description`, `starter_code`, `expected_output`) VALUES
(1, 'Python: Введение', 'Python', 'Начинающий', '<h3>Добро пожаловать в Python!</h3><p>Python - это язык программирования.</p>', 'Напишите программу, которая выводит \"Я учу Python\"', 'print(\"Я учу Python\")', 'Я учу Python'),
(2, 'Python: Переменные', 'Python', 'Начинающий', '<h3>Переменные</h3><p>Переменные хранят данные.</p>', 'Создайте переменную city и выведите её', 'city = \"Москва\"\nprint(city)', 'Москва'),
(3, 'Python: Числа и математика', 'Python', 'Начинающий', '<h3>Работа с числами в Python</h3><p>Python умеет выполнять математические операции.</p>', 'Напишите программу, которая вычисляет и выводит площадь прямоугольника со сторонами 5 и 7', 'width = 5\nheight = 7\narea = width * height\nprint(area)', '35'),
(4, 'Python: Строки', 'Python', 'Начинающий', '<h3>Работа со строками</h3><p>Строки - это текст.</p>', 'Создайте переменную city = \"Москва\" и выведите её в верхнем регистре', 'city = \"Москва\"\nprint(city.upper())', 'МОСКВА'),
(5, 'Python: Списки', 'Python', 'Средний', '<h3>Списки - коллекции элементов</h3><p>Списки хранят много значений.</p>', 'Создайте список чисел от 1 до 5 и выведите сумму всех элементов', 'numbers = [1, 2, 3, 4, 5]\nprint(sum(numbers))', '15'),
(6, 'Python: Условные операторы', 'Python', 'Средний', '<h3>Условные операторы if-elif-else</h3>', 'Напишите программу, которая проверяет число. Если число больше 0 - выведите \"Положительное\", если меньше - \"Отрицательное\", если равно 0 - \"Ноль\". Пусть number = 5', 'number = 5\nif number > 0:\n    print(\"Положительное\")\nelif number < 0:\n    print(\"Отрицательное\")\nelse:\n    print(\"Ноль\")', 'Положительное'),
(7, 'Python: Цикл for', 'Python', 'Средний', '<h3>Цикл for</h3>', 'Используя цикл for, выведите все четные числа от 1 до 20', 'for i in range(2, 21, 2):\n    print(i)', '2\n4\n6\n8\n10\n12\n14\n16\n18\n20'),
(8, 'Python: Цикл while', 'Python', 'Средний', '<h3>Цикл while</h3>', 'Используя цикл while, выведите числа от 10 до 1 в обратном порядке', 'i = 10\nwhile i >= 1:\n    print(i)\n    i -= 1', '10\n9\n8\n7\n6\n5\n4\n3\n2\n1'),
(10, 'Python: Словари', 'Python', 'Продвинутый', '<h3>Словари</h3>', 'Создайте словарь student с ключами \"name\", \"age\", \"course\" и выведите все значения', 'student = {\"name\": \"Анна\", \"age\": 20, \"course\": \"Python\"}\nfor value in student.values():\n    print(value)', 'Анна\n20\nPython'),
(12, 'HTML: Основы', 'HTML', 'Начинающий', '<h3>Основы HTML</h3>', 'Создайте заголовок h1 с текстом \"Мой сайт\"', '<h1>Мой сайт</h1>', ''),
(13, 'HTML: Основные теги', 'HTML/CSS', 'Начинающий', '<h3>Основные теги HTML</h3>', 'Создайте заголовок h1 с текстом \"Моя первая веб-страница\"', '<h1>Моя первая веб-страница</h1>', ''),
(14, 'HTML: Списки и таблицы', 'HTML/CSS', 'Начинающий', '<h3>Списки и таблицы</h3>', 'Создайте маркированный список из трех языков программирования: Python, Java, C++', '<ul>\n    <li>Python</li>\n    <li>Java</li>\n    <li>C++</li>\n</ul>', ''),
(15, 'HTML: Ссылки и изображения', 'HTML/CSS', 'Начинающий', '<h3>Ссылки и изображения</h3>', 'Создайте ссылку на сайт \"https://kodstart.ru\" с текстом \"КодСтарт\"', '<a href=\"https://kodstart.ru\">КодСтарт</a>', ''),
(16, 'CSS: Основы стилизации', 'HTML/CSS', 'Начинающий', '<h3>Основы CSS</h3>', 'Напишите CSS, который делает все абзацы красными и размером 18px', 'p {\n    color: red;\n    font-size: 18px;\n}', ''),
(17, 'CSS: Цвета и фон', 'HTML/CSS', 'Средний', '<h3>Цвета и фон в CSS</h3>', 'Сделайте фон страницы голубым (#87CEEB)', 'body {\n    background-color: #87CEEB;\n}', ''),
(18, 'CSS: Текст и шрифты', 'HTML/CSS', 'Средний', '<h3>Оформление текста в CSS</h3>', 'Сделайте заголовок h1 шрифтом Arial, размером 24px, жирным и по центру', 'h1 {\n    font-family: Arial;\n    font-size: 24px;\n    font-weight: bold;\n    text-align: center;\n}', ''),
(19, 'CSS: Позиционирование', 'HTML/CSS', 'Продвинутый', '<h3>Позиционирование в CSS</h3>', 'Создайте класс .flex-container с display: flex и центрированием по горизонтали и вертикали', '.flex-container {\n    display: flex;\n    justify-content: center;\n    align-items: center;\n}', ''),
(20, 'Адаптивный дизайн', 'HTML/CSS', 'Продвинутый', '<h3>Адаптивный дизайн</h3>', 'Напишите медиа-запрос для экранов меньше 600px, который делает фон зеленым', '@media (max-width: 600px) {\n    body {\n        background-color: green;\n    }\n}', ''),
(21, 'JavaScript: Введение', 'JavaScript', 'Начинающий', '<h3>Введение в JavaScript</h3>', 'Напишите код, который выводит в консоль \"Я изучаю JavaScript\"', 'console.log(\"Я изучаю JavaScript\");', ''),
(22, 'JavaScript: Типы данных', 'JavaScript', 'Начинающий', '<h3>Типы данных в JavaScript</h3>', 'Создайте переменную isAdult и присвойте ей true, затем выведите её тип', 'let isAdult = true;\nconsole.log(typeof isAdult);', 'boolean'),
(23, 'JavaScript: Условные операторы', 'JavaScript', 'Средний', '<h3>Условные операторы в JavaScript</h3>', 'Напишите код, который проверяет переменную score. Если score >= 60 - выведите \"Сдал\", иначе - \"Не сдал\". Пусть score = 75', 'let score = 75;\nif (score >= 60) {\n    console.log(\"Сдал\");\n} else {\n    console.log(\"Не сдал\");\n}', 'Сдал'),
(24, 'JavaScript: Функции', 'JavaScript', 'Средний', '<h3>Функции в JavaScript</h3>', 'Создайте стрелочную функцию double(x), которая возвращает x умноженное на 2', 'const double = (x) => x * 2;', ''),
(25, 'JavaScript: Массивы', 'JavaScript', 'Средний', '<h3>Массивы в JavaScript</h3>', 'Создайте массив чисел [1,2,3,4,5] и найдите сумму всех элементов', 'let numbers = [1, 2, 3, 4, 5];\nlet sum = numbers.reduce((a, b) => a + b, 0);\nconsole.log(sum);', '15'),
(26, 'JavaScript: Объекты', 'JavaScript', 'Средний', '<h3>Объекты в JavaScript</h3>', 'Создайте объект car с свойствами brand, model, year и выведите brand', 'let car = { brand: \"Toyota\", model: \"Camry\", year: 2020 };\nconsole.log(car.brand);', 'Toyota'),
(27, 'JavaScript: DOM - работа со страницей', 'JavaScript', 'Продвинутый', '<h3>Работа с DOM</h3>', 'Напишите код, который находит элемент с id \"title\" и меняет его текст на \"Новый заголовок\"', 'document.getElementById(\"title\").textContent = \"Новый заголовок\";', ''),
(28, 'JavaScript: События', 'JavaScript', 'Продвинутый', '<h3>События в JavaScript</h3>', 'Напишите код, который выводит в консоль \"Клик!\" при клике на кнопку с id \"myButton\"', 'document.getElementById(\"myButton\").onclick = () => console.log(\"Клик!\");', ''),
(29, 'HTML: Формы и поля ввода', 'HTML/CSS', 'Средний', '<h3>📝 Формы в HTML</h3><p>Формы нужны для сбора информации от пользователя.</p><pre><code>&lt;form action=\"/submit\" method=\"post\"&gt;\n    &lt;input type=\"text\" name=\"name\" placeholder=\"Ваше имя\"&gt;\n    &lt;input type=\"email\" name=\"email\" placeholder=\"Email\"&gt;\n    &lt;button type=\"submit\"&gt;Отправить&lt;/button&gt;\n&lt;/form&gt;</code></pre>', 'Создайте текстовое поле (input) с типом \"text\" и placeholder \"Введите имя\"', '<input type=\"text\" placeholder=\"Введите имя\">', ''),
(30, 'CSS: Анимации и переходы', 'HTML/CSS', 'Продвинутый', '<h3>✨ CSS Анимации</h3><p>Анимации делают сайт живым и интерактивным.</p><pre><code>.button {\n    transition: all 0.3s ease;\n}\n.button:hover {\n    background-color: red;\n    transform: scale(1.1);\n}\n\n@keyframes fadeIn {\n    from { opacity: 0; }\n    to { opacity: 1; }\n}\n.box {\n    animation: fadeIn 2s;\n}</code></pre>', 'Напишите CSS-правило для плавного изменения цвета кнопки при наведении за 0.5 секунды', 'button {\n    transition: background-color 0.5s ease;\n}\nbutton:hover {\n    background-color: blue;\n}', ''),
(31, 'CSS: Grid макеты', 'HTML/CSS', 'Продвинутый', '<h3>📐 CSS Grid Layout</h3><p>Grid — мощный инструмент для создания сложных макетов.</p><pre><code>.grid-container {\n    display: grid;\n    grid-template-columns: 1fr 2fr 1fr;\n    gap: 20px;\n}\n.header { grid-column: 1 / 4; }\n.sidebar { grid-column: 1 / 2; }\n.content { grid-column: 2 / 4; }</code></pre>', 'Создайте Grid контейнер с 3 колонками шириной 100px, 200px, 100px и отступом 10px', '.container {\n    display: grid;\n    grid-template-columns: 100px 200px 100px;\n    gap: 10px;\n}', ''),
(32, 'JavaScript: Циклы while и do-while', 'JavaScript', 'Средний', '<h3>🔄 Циклы while и do-while</h3><p>Цикл while выполняется, пока условие истинно. do-while выполняется хотя бы один раз.</p><pre><code>// while\nlet i = 0;\nwhile (i < 5) {\n    console.log(i);\n    i++;\n}\n\n// do-while\nlet j = 0;\ndo {\n    console.log(j);\n    j++;\n} while (j < 5);</code></pre>', 'Напишите цикл while, который выводит числа от 0 до 5', 'let i = 0;\nwhile (i <= 5) {\n    console.log(i);\n    i++;\n}', ''),
(34, 'JavaScript: JSON и работа с данными', 'JavaScript', 'Продвинутый', '<h3>📦 JSON - формат обмена данными</h3><p>JSON используется для передачи данных между сервером и клиентом.</p><pre><code>// Объект в JSON\nlet user = {\n    name: \"Анна\",\n    age: 25\n};\n\n// Преобразование в JSON\nlet jsonStr = JSON.stringify(user);\n\n// Преобразование обратно в объект\nlet obj = JSON.parse(jsonStr);</code></pre>', 'Создайте объект с полями name и age, преобразуйте его в JSON и выведите в консоль', 'let person = { name: \"Иван\", age: 30 };\nconsole.log(JSON.stringify(person));', ''),
(35, 'Алгоритмы: Поиск простых чисел', 'Алгоритмы', 'Средний', '<h3>🔢 Поиск простых чисел</h3><p>Простое число делится только на 1 и на себя.</p><pre><code>def is_prime(n):\n    if n < 2: return False\n    for i in range(2, int(n**0.5) + 1):\n        if n % i == 0: return False\n    return True\n\n# Найти все простые до 50\nprimes = [x for x in range(2, 51) if is_prime(x)]\nprint(primes)</code></pre>', 'Напишите функцию is_prime, которая определяет, является ли число простым', 'def is_prime(n):\n    if n < 2:\n        return False\n    for i in range(2, int(n**0.5) + 1):\n        if n % i == 0:\n            return False\n    return True', ''),
(36, 'Алгоритмы: Факториал числа', 'Алгоритмы', 'Средний', '<h3>🧮 Факториал числа</h3><p>Факториал n! = 1 × 2 × 3 × ... × n</p><pre><code># Рекурсивный способ\ndef factorial_rec(n):\n    if n <= 1:\n        return 1\n    return n * factorial_rec(n - 1)\n\n# Итеративный способ\ndef factorial_iter(n):\n    result = 1\n    for i in range(2, n + 1):\n        result *= i\n    return result</code></pre>', 'Напишите функцию factorial(n), которая возвращает факториал числа n', 'def factorial(n):\n    if n <= 1:\n        return 1\n    return n * factorial(n - 1)', ''),
(37, 'Алгоритмы: Палиндром', 'Алгоритмы', 'Средний', '<h3>🔄 Проверка на палиндром</h3><p>Палиндром читается одинаково слева направо и справа налево.</p><pre><code>def is_palindrome(s):\n    s = s.lower().replace(\" \", \"\")\n    return s == s[::-1]\n\n# Примеры\nprint(is_palindrome(\"А роза упала на лапу Азора\"))  # True\nprint(is_palindrome(\"Python\"))  # False</code></pre>', 'Напишите функцию is_palindrome, которая проверяет, является ли строка палиндромом (без учёта регистра)', 'def is_palindrome(s):\n    s = s.lower().replace(\" \", \"\")\n    return s == s[::-1]', ''),
(38, 'SQL: Объединение таблиц UNION', 'Базы данных', 'Продвинутый', '<h3>🔗 UNION - объединение результатов</h3><p>UNION объединяет результаты двух запросов, удаляя дубликаты.</p><pre><code>-- Выбрать имена из двух таблиц\nSELECT name FROM employees\nUNION\nSELECT name FROM clients;</code></pre>', 'Напишите SQL запрос, который объединяет имена из таблиц teachers и students', 'SELECT name FROM teachers\nUNION\nSELECT name FROM students;', ''),
(39, 'SQL: Подзапросы (subquery)', 'Базы данных', 'Продвинутый', '<h3>📊 Подзапросы в SQL</h3><p>Подзапрос - это запрос внутри другого запроса.</p><pre><code>-- Найти сотрудников с зарплатой выше средней\nSELECT name, salary\nFROM employees\nWHERE salary > (SELECT AVG(salary) FROM employees);</code></pre>', 'Напишите запрос, который выбирает всех пользователей из таблицы users, у которых возраст больше среднего возраста всех пользователей', 'SELECT * FROM users\nWHERE age > (SELECT AVG(age) FROM users);', ''),
(40, 'SQL: Индексы и оптимизация', 'Базы данных', 'Продвинутый', '<h3>⚡ Индексы для ускорения запросов</h3><p>Индексы ускоряют поиск данных, но замедляют вставку и обновление.</p><pre><code>-- Создание индекса\nCREATE INDEX idx_name ON users(name);\n\n-- Создание уникального индекса\nCREATE UNIQUE INDEX idx_email ON users(email);</code></pre>', 'Напишите запрос на создание индекса для поля email в таблице users', 'CREATE INDEX idx_email ON users(email);', ''),
(41, 'Python: Срезы строк и списков', 'Python', 'Средний', '<h3>✂️ Срезы (slicing) в Python</h3><p>Срезы позволяют получить часть последовательности. Синтаксис: [start:stop:step]</p><pre><code>text = \"Python Programming\"\nprint(text[0:6])      # Python\nprint(text[7:])        # Programming\nprint(text[::-1])      # gnimmargorP nohtyP\n\nnumbers = [1,2,3,4,5]\nprint(numbers[1:4])    # [2,3,4]\nprint(numbers[::2])    # [1,3,5]</code></pre>', 'Напишите программу, которая выводит последние 3 символа строки \"Программирование\"', 'text = \"Программирование\"\nprint(text[-3:])', 'еие'),
(42, 'Python: Генераторы списков', 'Python', 'Средний', '<h3>⚡ List Comprehension (генераторы списков)</h3><p>Это короткий и элегантный способ создания списков. Ускоряет код и делает его читаемее.</p><pre><code># Квадраты чисел от 1 до 5\nsquares = [x**2 for x in range(1, 6)]\nprint(squares)  # [1, 4, 9, 16, 25]\n\n# Чётные числа\nevens = [x for x in range(10) if x % 2 == 0]\nprint(evens)    # [0, 2, 4, 6, 8]\n\n# Условие if-else\nresult = [\"Чётное\" if x%2==0 else \"Нечётное\" for x in range(5)]</code></pre>', 'Создайте список из кубов чисел от 1 до 5 с помощью генератора списка и выведите его', 'cubes = [x**3 for x in range(1, 6)]\nprint(cubes)', '[1, 8, 27, 64, 125]'),
(43, 'HTML: Flexbox полное руководство', 'HTML/CSS', 'Средний', '<h3>🔲 Flexbox — гибкая вёрстка</h3><p>Flexbox позволяет легко выравнивать элементы и создавать адаптивные макеты.</p><pre><code>.container {\n    display: flex;\n    justify-content: center;      /* по горизонтали */\n    align-items: center;          /* по вертикали */\n    flex-direction: row;          /* направление */\n    flex-wrap: wrap;              /* перенос */\n    gap: 20px;                    /* отступы */\n}\n.item {\n    flex: 1;                      /* равномерное растяжение */\n}</code></pre>', 'Создайте CSS класс .flex-row, который превращает контейнер в flex с горизонтальным расположением', '.flex-row {\n    display: flex;\n    flex-direction: row;\n}', ''),
(44, 'HTML: Медиа-запросы (адаптивный дизайн)', 'HTML/CSS', 'Продвинутый', '<h3>📱 Адаптивный дизайн с медиа-запросами</h3><p>Медиа-запросы позволяют менять стили в зависимости от ширины экрана.</p><pre><code>/* Для мобильных устройств */\n@media (max-width: 768px) {\n    .container {\n        flex-direction: column;\n    }\n    h1 {\n        font-size: 24px;\n    }\n}\n\n/* Для планшетов */\n@media (min-width: 769px) and (max-width: 1024px) {\n    .container {\n        gap: 15px;\n    }\n}\n\n/* Для больших экранов */\n@media (min-width: 1200px) {\n    .container {\n        max-width: 1140px;\n        margin: 0 auto;\n    }\n}</code></pre>', 'Напишите медиа-запрос для экранов меньше 600px, который делает шрифт заголовка h1 размером 20px', '@media (max-width: 600px) {\n    h1 {\n        font-size: 20px;\n    }\n}', ''),
(45, 'Python: Типы данных', 'Python', 'Начинающий', '<h3>📊 Типы данных в Python</h3><p>В Python есть несколько основных типов данных: int (целые числа), float (дробные числа), str (строки), bool (True/False).</p><pre><code>age = 25          # int\nprice = 19.99     # float\nname = \"Анна\"     # str\nis_student = True # bool\nprint(type(age))</code></pre>', 'Создайте переменную temperature со значением 36.6 и выведите её тип на экран', 'temperature = 36.6\nprint(type(temperature))', '<class \'float\'>'),
(46, 'Python: Ввод данных input()', 'Python', 'Начинающий', '<h3>⌨️ Ввод данных с клавиатуры</h3><p>Функция input() позволяет получить данные от пользователя. По умолчанию input() возвращает строку.</p><pre><code>name = input(\"Как вас зовут? \")\nage = int(input(\"Сколько вам лет? \"))\nprint(f\"Привет, {name}! Тебе {age} лет\")</code></pre>', 'Напишите программу, которая запрашивает имя пользователя и выводит \"Привет, [имя]!\"', 'name = input(\"Введите имя: \")\nprint(f\"Привет, {name}!\")', ''),
(47, 'Python: Арифметические операции', 'Python', 'Начинающий', '<h3>🧮 Арифметические операции</h3><p>Python поддерживает: + сложение, - вычитание, * умножение, / деление, // целочисленное деление, % остаток, ** степень.</p><pre><code>a = 10\nb = 3\nprint(a + b)   # 13\nprint(a - b)   # 7\nprint(a * b)   # 30\nprint(a / b)   # 3.333\nprint(a // b)  # 3\nprint(a % b)   # 1\nprint(a ** b)  # 1000</code></pre>', 'Напишите программу, которая вычисляет и выводит результат: 15 разделить на 4 (обычное деление)', 'print(15 / 4)', '3.75'),
(48, 'Python: Условный оператор if', 'Python', 'Начинающий', '<h3>🤔 Условный оператор if</h3><p>if позволяет выполнять код только при выполнении условия.</p><pre><code>age = 18\nif age >= 18:\n    print(\"Вы совершеннолетний\")\nelse:\n    print(\"Вы несовершеннолетний\")</code></pre>', 'Напишите программу, которая проверяет число x=10. Если x больше 0, выведите \"Положительное\"', 'x = 10\nif x > 0:\n    print(\"Положительное\")', 'Положительное'),
(49, 'Python: Цикл for', 'Python', 'Начинающий', '<h3>🔄 Цикл for</h3><p>Цикл for используется для перебора последовательностей: списков, строк, диапазонов чисел.</p><pre><code>for i in range(5):\n    print(i)  # 0,1,2,3,4\n\nfruits = [\"яблоко\", \"банан\", \"апельсин\"]\nfor fruit in fruits:\n    print(fruit)</code></pre>', 'Напишите программу, которая выводит числа от 1 до 5 с помощью цикла for', 'for i in range(1, 6):\n    print(i)', '1\n2\n3\n4\n5'),
(50, 'Python: Цикл while', 'Python', 'Начинающий', '<h3>🔄 Цикл while</h3><p>Цикл while выполняется, пока условие истинно. Важно не забывать менять переменную, чтобы цикл не стал бесконечным.</p><pre><code>i = 0\nwhile i < 5:\n    print(i)\n    i += 1  # увеличиваем счётчик</code></pre>', 'Напишите программу, которая выводит числа от 0 до 4 с помощью цикла while', 'i = 0\nwhile i < 5:\n    print(i)\n    i += 1', '0\n1\n2\n3\n4'),
(51, 'Python: Списки (list)', 'Python', 'Начинающий', '<h3>📋 Списки в Python</h3><p>Списки — это изменяемые коллекции, которые могут хранить элементы разных типов.</p><pre><code># Создание списка\nnumbers = [1, 2, 3, 4, 5]\nfruits = [\"яблоко\", \"банан\", \"апельсин\"]\n\n# Доступ к элементам\nprint(fruits[0])     # яблоко\nprint(fruits[-1])    # апельсин\n\n# Добавление элементов\nfruits.append(\"виноград\")</code></pre>', 'Создайте список numbers из чисел 10, 20, 30 и выведите второй элемент списка', 'numbers = [10, 20, 30]\nprint(numbers[1])', '20'),
(52, 'HTML: Основные теги', 'HTML/CSS', 'Начинающий', '<h3>🌐 Основные теги HTML</h3><p>HTML использует теги для разметки контента. Теги обычно парные: &lt;h1&gt;...&lt;/h1&gt;</p><pre><code>&lt;h1&gt;Самый большой заголовок&lt;/h1&gt;\n&lt;h2&gt;Заголовок поменьше&lt;/h2&gt;\n&lt;p&gt;Обычный абзац текста&lt;/p&gt;\n&lt;strong&gt;Жирный текст&lt;/strong&gt;\n&lt;em&gt;Курсивный текст&lt;/em&gt;\n&lt;br&gt; - перенос строки</code></pre>', 'Создайте заголовок h1 с текстом \"Моя первая веб-страница\"', '<h1>Моя первая веб-страница</h1>', ''),
(53, 'HTML: Списки (ul, ol, li)', 'HTML/CSS', 'Начинающий', '<h3>📋 Списки в HTML</h3><p>Маркированные списки (ul) используют маркеры, нумерованные (ol) используют цифры.</p><pre><code>&lt;!-- Маркированный список --&gt;\n&lt;ul&gt;\n    &lt;li&gt;Python&lt;/li&gt;\n    &lt;li&gt;HTML&lt;/li&gt;\n    &lt;li&gt;CSS&lt;/li&gt;\n&lt;/ul&gt;\n\n&lt;!-- Нумерованный список --&gt;\n&lt;ol&gt;\n    &lt;li&gt;Первый шаг&lt;/li&gt;\n    &lt;li&gt;Второй шаг&lt;/li&gt;\n&lt;/ol&gt;</code></pre>', 'Создайте маркированный список из трёх языков программирования: Python, Java, JavaScript', '<ul>\n    <li>Python</li>\n    <li>Java</li>\n    <li>JavaScript</li>\n</ul>', ''),
(54, 'HTML: Ссылки и изображения', 'HTML/CSS', 'Начинающий', '<h3>🔗 Ссылки и изображения</h3><p>Тег &lt;a&gt; создаёт ссылки, тег &lt;img&gt; вставляет изображения.</p><pre><code>&lt;!-- Ссылка --&gt;\n&lt;a href=\"https://www.python.org\"&gt;Сайт Python&lt;/a&gt;\n\n&lt;!-- Ссылка, открывающаяся в новой вкладке --&gt;\n&lt;a href=\"https://google.com\" target=\"_blank\"&gt;Google&lt;/a&gt;\n\n&lt;!-- Изображение --&gt;\n&lt;img src=\"picture.jpg\" alt=\"Описание картинки\"&gt;</code></pre>', 'Создайте ссылку на сайт \"https://kodstart.ru\" с текстом \"Перейти на КодСтарт\"', '<a href=\"https://kodstart.ru\">Перейти на КодСтарт</a>', ''),
(55, 'CSS: Основы стилизации', 'HTML/CSS', 'Начинающий', '<h3>🎨 CSS — стилизация веб-страниц</h3><p>CSS отвечает за внешний вид: цвета, шрифты, размеры, расположение.</p><pre><code>/* Селектор тега */\np {\n    color: blue;\n    font-size: 16px;\n}\n\n/* Селектор класса */\n.button {\n    background-color: green;\n    color: white;\n    padding: 10px 20px;\n}\n\n/* Селектор ID */\n#header {\n    background: black;\n    color: white;\n}</code></pre>', 'Напишите CSS, который делает все абзацы красными и размером 18px', 'p {\n    color: red;\n    font-size: 18px;\n}', ''),
(56, 'CSS: Цвета и фон', 'HTML/CSS', 'Начинающий', '<h3>🎨 Цвета и фон в CSS</h3><p>Цвет можно задавать разными способами: по имени (red), в RGB (rgb(255,0,0)), в HEX (#ff0000).</p><pre><code>/* Имена цветов */\nh1 { color: red; }\n\n/* RGB */\np { color: rgb(255, 0, 0); }\n\n/* HEX */\ndiv { color: #ff0000; }\n\n/* Фон */\nbody {\n    background-color: #f0f0f0;\n}\n\n.gradient {\n    background: linear-gradient(135deg, #667eea, #764ba2);\n}</code></pre>', 'Сделайте фон страницы голубым (#87CEEB)', 'body {\n    background-color: #87CEEB;\n}', ''),
(57, 'CSS: Отступы и рамки', 'HTML/CSS', 'Начинающий', '<h3>📐 Отступы и рамки в CSS</h3><p>margin — внешний отступ (от элемента до соседей), padding — внутренний отступ (от содержимого до границы элемента).</p><pre><code>.box {\n    margin: 20px;        /* отступ со всех сторон */\n    margin-top: 10px;    /* только сверху */\n    padding: 15px;       /* внутренний отступ */\n    border: 2px solid black;   /* рамка */\n    border-radius: 10px;       /* скругление углов */\n    width: 200px;\n    height: 100px;\n}</code></pre>', 'Создайте CSS класс .card с рамкой 1px solid gray и внутренним отступом 15px со всех сторон', '.card {\n    border: 1px solid gray;\n    padding: 15px;\n}', ''),
(58, 'JavaScript: Переменные (var, let, const)', 'JavaScript', 'Начинающий', '<h3>📦 Переменные в JavaScript</h3><p>В JS три способа объявления переменных: var (старый), let (изменяемая), const (неизменяемая).</p><pre><code>// let — значение можно менять\nlet age = 25;\nage = 26;\n\n// const — значение нельзя менять\nconst PI = 3.14;\n// PI = 3.15; // Ошибка!\n\n// var — устаревший способ\nvar name = \"Анна\";</code></pre>', 'Создайте переменную city со значением \"Москва\" с помощью let и выведите её в консоль', 'let city = \"Москва\";\nconsole.log(city);', ''),
(59, 'JavaScript: Типы данных', 'JavaScript', 'Начинающий', '<h3>📊 Типы данных в JavaScript</h3><p>Основные типы: number (числа), string (строки), boolean (true/false), undefined, null.</p><pre><code>let age = 25;           // number\nlet name = \"Анна\";      // string\nlet isStudent = true;   // boolean\nlet empty;              // undefined\nlet data = null;        // null\n\nconsole.log(typeof age);   // \"number\"\nconsole.log(typeof name);  // \"string\"</code></pre>', 'Создайте переменную isAdult и присвойте ей true, затем выведите её тип в консоль', 'let isAdult = true;\nconsole.log(typeof isAdult);', ''),
(60, 'JavaScript: Условные операторы if-else', 'JavaScript', 'Начинающий', '<h3>🤔 Условные операторы в JavaScript</h3><p>if-else позволяет выполнять разный код в зависимости от условий.</p><pre><code>let score = 85;\n\nif (score >= 90) {\n    console.log(\"Отлично!\");\n} else if (score >= 60) {\n    console.log(\"Хорошо!\");\n} else {\n    console.log(\"Нужно подтянуть\");\n}\n\n// Тернарный оператор\nlet status = age >= 18 ? \"Взрослый\" : \"Ребёнок\";</code></pre>', 'Напишите код, который проверяет переменную age. Если age >= 18, выведите \"Совершеннолетний\", иначе \"Несовершеннолетний\"', 'let age = 20;\nif (age >= 18) {\n    console.log(\"Совершеннолетний\");\n} else {\n    console.log(\"Несовершеннолетний\");\n}', ''),
(61, 'JavaScript: Функции', 'JavaScript', 'Начинающий', '<h3>⚡ Функции в JavaScript</h3><p>Функции позволяют переиспользовать код и делать программу модульной.</p><pre><code>// Обычная функция\nfunction greet(name) {\n    return \"Привет, \" + name + \"!\";\n}\n\n// Стрелочная функция\nconst square = (x) => x * x;\n\n// Функция с параметрами по умолчанию\nfunction multiply(a, b = 1) {\n    return a * b;\n}</code></pre>', 'Создайте функцию double(x), которая возвращает x умноженное на 2, и вызовите её с числом 5', 'function double(x) {\n    return x * 2;\n}\nconsole.log(double(5));', '10'),
(62, 'JavaScript: Массивы и методы', 'JavaScript', 'Начинающий', '<h3>📋 Массивы в JavaScript</h3><p>Массивы хранят список элементов. Нумерация начинается с 0.</p><pre><code>// Создание массива\nlet fruits = [\"яблоко\", \"банан\", \"апельсин\"];\n\n// Доступ к элементам\nconsole.log(fruits[0]);    // яблоко\nconsole.log(fruits.length); // 3\n\n// Добавление элементов\nfruits.push(\"виноград\");    // в конец\nfruits.unshift(\"киви\");     // в начало\n\n// Удаление\nlet last = fruits.pop();    // удалить последний\nlet first = fruits.shift(); // удалить первый</code></pre>', 'Создайте массив numbers из чисел 5, 10, 15 и выведите первый элемент массива в консоль', 'let numbers = [5, 10, 15];\nconsole.log(numbers[0]);', '5'),
(63, 'JavaScript: Циклы for и while', 'JavaScript', 'Начинающий', '<h3>🔄 Циклы в JavaScript</h3><p>Циклы позволяют повторять код несколько раз.</p><pre><code>// Цикл for\nfor (let i = 0; i < 5; i++) {\n    console.log(i);  // 0,1,2,3,4\n}\n\n// Цикл while\nlet i = 0;\nwhile (i < 5) {\n    console.log(i);\n    i++;\n}\n\n// Перебор массива\nlet fruits = [\"яблоко\", \"банан\", \"апельсин\"];\nfor (let fruit of fruits) {\n    console.log(fruit);\n}</code></pre>', 'Напишите цикл for, который выводит числа от 0 до 4 в консоль', 'for (let i = 0; i < 5; i++) {\n    console.log(i);\n}', ''),
(64, 'SQL: SELECT — выборка данных', 'Базы данных', 'Начинающий', '<h3>📊 SELECT — выборка данных из таблицы</h3><p>SELECT используется для получения данных из базы данных.</p><pre><code>-- Выбрать все столбцы\nSELECT * FROM users;\n\n-- Выбрать конкретные столбцы\nSELECT name, age FROM users;\n\n-- Выбрать с условием\nSELECT * FROM users WHERE age > 18;\n\n-- Выбрать с сортировкой\nSELECT * FROM users ORDER BY name ASC;\n\n-- Ограничить количество\nSELECT * FROM users LIMIT 5;</code></pre>', 'Напишите SQL запрос, который выбирает все записи из таблицы students', 'SELECT * FROM students;', ''),
(65, 'SQL: INSERT — добавление данных', 'Базы данных', 'Начинающий', '<h3>➕ INSERT — добавление новых записей</h3><p>INSERT INTO добавляет новые строки в таблицу.</p><pre><code>-- Добавление одной записи\nINSERT INTO users (name, age, email)\nVALUES (\"Анна\", 25, \"anna@example.com\");\n\n-- Добавление нескольких записей\nINSERT INTO products (name, price) VALUES \n(\"Товар 1\", 100),\n(\"Товар 2\", 200),\n(\"Товар 3\", 300);</code></pre>', 'Напишите SQL запрос на добавление нового пользователя в таблицу users с именем \"Иван\", возрастом 30 и email \"ivan@mail.ru\"', 'INSERT INTO users (name, age, email) VALUES (\"Иван\", 30, \"ivan@mail.ru\");', ''),
(66, 'SQL: UPDATE и DELETE', 'Базы данных', 'Начинающий', '<h3>✏️ UPDATE и DELETE — изменение и удаление данных</h3><p>UPDATE изменяет существующие записи, DELETE удаляет их.</p><pre><code>-- Обновление данных\nUPDATE users SET age = 26 WHERE name = \"Анна\";\n\n-- Обновление нескольких полей\nUPDATE products SET price = price * 1.1 WHERE category = \"electronics\";\n\n-- Удаление записей\nDELETE FROM users WHERE age < 18;\n\n-- Удалить все записи (очистить таблицу)\nDELETE FROM users;</code></pre>', 'Напишите SQL запрос на обновление возраста пользователя с именем \"Анна\" на 26 лет', 'UPDATE users SET age = 26 WHERE name = \"Анна\";', ''),
(67, 'SQL: WHERE — фильтрация данных', 'Базы данных', 'Начинающий', '<h3>🔍 WHERE — фильтрация данных</h3><p>WHERE позволяет выбирать только те записи, которые соответствуют условию.</p><pre><code>-- Операторы сравнения\nSELECT * FROM users WHERE age >= 18;\n\n-- Логические операторы\nSELECT * FROM users WHERE age >= 18 AND city = \"Москва\";\n\n-- BETWEEN (в диапазоне)\nSELECT * FROM products WHERE price BETWEEN 50 AND 200;\n\n-- LIKE (поиск по шаблону)\nSELECT * FROM users WHERE name LIKE \"А%\";  -- начинается на А</code></pre>', 'Напишите SQL запрос, который выбирает пользователей с возрастом больше 25 лет', 'SELECT * FROM users WHERE age > 25;', '');

-- --------------------------------------------------------

--
-- Структура таблицы `support_messages`
--

CREATE TABLE `support_messages` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `user_name` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `message` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `reply` text COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT 'new',
  `created_at` datetime DEFAULT current_timestamp(),
  `replied_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Дамп данных таблицы `support_messages`
--

INSERT INTO `support_messages` (`id`, `user_id`, `user_name`, `message`, `reply`, `status`, `created_at`, `replied_at`) VALUES
(1, 2, 'Анна Петрова', 'что такое оператор', 'Оператор в программировании — это команда (инструкция), обозначающая определённое действие с данными (операндами). Программа представляет собой последовательность операторов: компьютер выполняет их один за другим, чтобы обработать информацию и решить задачу.  У каждого оператора есть:  Синтаксис — правила записи (как его написать в коде).  Семантика — смысл (какое действие он выполняет).', 'replied', '2026-05-02 17:44:38', '2026-05-02 17:45:18'),
(2, 2, 'Анна Петрова', 'подскажи что нибудь', 'Что бы вы хотели узнать?', 'replied', '2026-05-02 18:54:05', '2026-05-02 19:07:39'),
(3, 2, 'Анна Петрова', 'что такое оператор', 'Ответ: Оператор в программировании — это команда (инструкция), обозначающая определённое действие с данными (операндами). Программа представляет собой последовательность операторов: компьютер выполняет их один за другим, чтобы обработать информацию и решить задачу. У каждого оператора есть: Синтаксис — правила записи (как его написать в коде). Семантика — смысл (какое действие он выполняет).', 'replied', '2026-05-02 19:03:17', '2026-05-02 19:07:55'),
(4, 2, 'Анна Петрова', 'что такое оператор?', 'Ответ: Оператор в программировании — это команда (инструкция), обозначающая определённое действие с данными (операндами). Программа представляет собой последовательность операторов: компьютер выполняет их один за другим, чтобы обработать информацию и решить задачу. У каждого оператора есть: Синтаксис — правила записи (как его написать в коде). Семантика — смысл (какое действие он выполняет).', 'replied', '2026-05-02 19:04:28', '2026-05-02 19:07:51'),
(5, 2, 'Анна Петрова', 'что такое оператор', 'Оператор в программировании — это команда (инструкция), обозначающая определённое действие с данными (операндами). Программа представляет собой последовательность операторов: компьютер выполняет их один за другим, чтобы обработать информацию и решить задачу. У каждого оператора есть: Синтаксис — правила записи (как его написать в коде). Семантика — смысл (какое действие он выполняет).', 'replied', '2026-05-12 02:10:00', '2026-05-12 15:16:27'),
(6, 2, 'Анна Петрова', 'помощь', NULL, 'new', '2026-05-12 15:54:06', NULL),
(7, 2, 'Анна Петрова', 'информация', NULL, 'new', '2026-05-12 15:54:18', NULL),
(8, 3, 'Алексей Иванов', 'информация', NULL, 'new', '2026-05-12 19:21:20', NULL),
(9, 3, 'Алексей Иванов', 'что такое оператор?', 'Оператор в программировании — это команда (инструкция), обозначающая определённое действие с данными (операндами). Программа представляет собой последовательность операторов: компьютер выполняет их один за другим, чтобы обработать информацию и решить задачу. У каждого оператора есть: Синтаксис — правила записи (как его написать в коде). Семантика — смысл (какое действие он выполняет).', 'replied', '2026-05-12 21:54:28', '2026-05-12 22:19:50'),
(10, 2, 'Анна Петрова', 'что такое оператор', 'Оператор в программировании — это команда (инструкция), обозначающая определённое действие с данными (операндами). Программа представляет собой последовательность операторов: компьютер выполняет их один за другим, чтобы обработать информацию и решить задачу. У каждого оператора есть: Синтаксис — правила записи (как его написать в коде). Семантика — смысл (какое действие он выполняет).', 'replied', '2026-05-12 22:03:31', '2026-05-12 22:19:55'),
(11, 2, 'Анна Петрова', 'информация', NULL, 'new', '2026-05-12 22:18:59', NULL),
(12, 2, 'Анна Петрова', 'информация', 'какую информацию вы бы хотели узнать?', 'replied', '2026-05-12 22:19:03', '2026-05-12 22:33:38'),
(13, 2, 'Анна Петрова', 'что такое оператор?', 'Оператор в программировании — это команда (инструкция), обозначающая определённое действие с данными (операндами). Программа представляет собой последовательность операторов: компьютер выполняет их один за другим, чтобы обработать информацию и решить задачу. У каждого оператора есть: Синтаксис — правила записи (как его написать в коде). Семантика — смысл (какое действие он выполняет).', 'replied', '2026-05-12 22:19:10', '2026-05-12 22:20:00'),
(14, 2, 'Анна Петрова', 'информация', 'что вы бы хотели узннать?', 'replied', '2026-05-12 22:34:17', '2026-05-12 22:34:44'),
(15, 2, 'Анна Петрова', 'тест', NULL, 'new', '2026-05-12 22:35:00', NULL),
(16, 2, 'Анна Петрова', 'тест', NULL, 'new', '2026-05-12 22:35:10', NULL),
(17, 2, 'Анна Петрова', 'тест', NULL, 'new', '2026-05-12 22:35:17', NULL),
(18, 2, 'Анна Петрова', 'тест', NULL, 'new', '2026-05-12 22:40:04', NULL),
(19, 2, 'Анна Петрова', 'тест', NULL, 'new', '2026-05-12 23:06:14', NULL),
(20, 2, 'Анна Петрова', 'faq', NULL, 'new', '2026-05-12 23:06:32', NULL),
(21, 2, 'Анна Петрова', 'урок', NULL, 'new', '2026-05-12 23:07:21', NULL),
(22, 2, 'Анна Петрова', 'тест', NULL, 'new', '2026-05-12 23:23:20', NULL),
(23, 2, 'Анна Петрова', 'тест', NULL, 'new', '2026-05-12 23:23:27', NULL),
(24, 2, 'Анна Петрова', 'тест', NULL, 'new', '2026-05-12 23:33:32', NULL),
(25, 2, 'Анна Петрова', 'что такое оператор?', NULL, 'new', '2026-05-12 23:33:39', NULL),
(26, 2, 'Анна Петрова', 'помощь', NULL, 'new', '2026-05-12 23:34:02', NULL),
(27, 2, 'Анна Петрова', 'урок', NULL, 'new', '2026-05-12 23:34:11', NULL);

-- --------------------------------------------------------

--
-- Структура таблицы `tests`
--

CREATE TABLE `tests` (
  `id` int(11) NOT NULL,
  `title` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL,
  `category` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `passing_score` int(11) DEFAULT 60
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Дамп данных таблицы `tests`
--

INSERT INTO `tests` (`id`, `title`, `category`, `description`, `passing_score`) VALUES
(1, 'Основы Python', 'Python', 'Проверьте знания Python', 60),
(3, 'Python Базовый', 'Python', 'Проверьте базовые знания Python', 60),
(4, 'Python Продвинутый', 'Python', 'Проверьте продвинутые знания Python', 70),
(5, 'Python ООП', 'Python', 'Проверьте знание объектно-ориентированного программирования', 70),
(7, 'CSS Основы', 'HTML/CSS', 'Проверьте знание CSS свойств', 60),
(8, 'CSS Продвинутый', 'HTML/CSS', 'Проверьте продвинутые знания CSS', 70),
(9, 'JavaScript Базовый', 'JavaScript', 'Проверьте базовые знания JavaScript', 60),
(10, 'JavaScript Массивы', 'JavaScript', 'Проверьте знание работы с массивами', 65),
(11, 'SQL Базовый', 'Базы данных', 'Проверьте знание SQL запросов', 60),
(12, 'SQL Продвинутый', 'Базы данных', 'Проверьте продвинутые знания SQL', 70),
(13, 'Алгоритмы', 'Алгоритмы', 'Проверьте знание алгоритмов', 65),
(14, 'Git Основы', 'Git', 'Проверьте знание Git команд', 60),
(15, 'React Основы', 'React', 'Проверьте знание React', 65),
(16, 'TypeScript Основы', 'TypeScript', 'Проверьте знание TypeScript', 65),
(17, 'Node.js Основы', 'Node.js', 'Проверьте знание Node.js', 65),
(18, 'MongoDB Основы', 'Базы данных', 'Проверьте знание MongoDB', 65),
(19, 'Docker Основы', 'DevOps', 'Проверьте знание Docker', 65),
(20, 'Linux Основы', 'Linux', 'Проверьте знание Linux команд', 60),
(21, 'REST API Основы', 'API', 'Проверьте знание REST API', 65),
(22, 'Кибербезопасность', 'Безопасность', 'Проверьте знание основ безопасности', 65),
(23, 'Git Продвинутый', 'Git', 'Проверьте продвинутые знания Git', 70),
(24, 'Асинхронный JS', 'JavaScript', 'Проверьте знание асинхронности', 70);

-- --------------------------------------------------------

--
-- Структура таблицы `test_questions`
--

CREATE TABLE `test_questions` (
  `id` int(11) NOT NULL,
  `test_id` int(11) NOT NULL,
  `question_text` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `option_a` varchar(500) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `option_b` varchar(500) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `option_c` varchar(500) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `option_d` varchar(500) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `correct_answer` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Дамп данных таблицы `test_questions`
--

INSERT INTO `test_questions` (`id`, `test_id`, `question_text`, `option_a`, `option_b`, `option_c`, `option_d`, `correct_answer`) VALUES
(1, 1, 'Какой функцией выводят текст в Python?', 'input()', 'print()', 'output()', 'write()', 2),
(2, 1, 'Какой тип данных для целых чисел?', 'float', 'str', 'int', 'bool', 3),
(3, 1, 'Как создать переменную?', 'var x = 5', 'x = 5', 'int x = 5', 'let x = 5', 2),
(4, 2, 'Какой тег для заголовка?', '<p>', '<div>', '<h1>', '<span>', 3),
(5, 2, 'Какой тег для абзаца?', '<p>', '<div>', '<h1>', '<span>', 1),
(6, 3, 'Что выведет код: print(\"Hello\" + \"World\")?', 'HelloWorld', 'Hello World', 'Hello+World', 'Ошибка', 1),
(7, 3, 'Какой символ используется для комментария в Python?', '//', '<!-- -->', '#', '/* */', 3),
(8, 3, 'Какой тип данных у переменной x = 5?', 'str', 'float', 'int', 'bool', 3),
(9, 3, 'Как создать список в Python?', 'list = (1,2,3)', 'list = [1,2,3]', 'list = {1,2,3}', 'list = <1,2,3>', 2),
(10, 3, 'Что делает функция len()?', 'Длину строки/списка', 'Выводит на экран', 'Преобразует в число', 'Создает список', 1),
(11, 4, 'Что такое lambda в Python?', 'Цикл', 'Анонимная функция', 'Условный оператор', 'Класс', 2),
(12, 4, 'Какой метод добавляет элемент в конец списка?', 'add()', 'insert()', 'append()', 'push()', 3),
(13, 4, 'Что вернет выражение: 10 // 3?', '3.33', '3', '3.0', '4', 2),
(14, 4, 'Как создать словарь в Python?', 'dict = [1,2,3]', 'dict = (1,2,3)', 'dict = {\"key\": \"value\"}', 'dict = {1,2,3}', 3),
(15, 4, 'Что делает оператор **?', 'Умножение', 'Степень', 'Конкатенация', 'Деление', 2),
(16, 5, 'Какой метод вызывается при создании объекта?', '__init__', '__str__', '__call__', '__new__', 1),
(17, 5, 'Что такое self в Python?', 'Ключевое слово', 'Ссылка на текущий объект', 'Статическая переменная', 'Глобальная переменная', 2),
(18, 5, 'Как создать класс в Python?', 'class MyClass:', 'create MyClass:', 'new MyClass:', 'define MyClass:', 1),
(19, 5, 'Что такое наследование?', 'Создание нового класса на основе существующего', 'Скрытие данных', 'Перегрузка операторов', 'Создание интерфейсов', 1),
(20, 5, 'Что такое полиморфизм?', 'Один интерфейс - разная реализация', 'Один класс - много объектов', 'Скрытие данных', 'Инкапсуляция методов', 1),
(21, 6, 'Какой тег используется для создания ссылки?', '<link>', '<a>', '<href>', '<url>', 2),
(22, 6, 'Какой атрибут указывает путь к изображению?', 'href', 'src', 'alt', 'link', 2),
(23, 6, 'Какой тег создает самый большой заголовок?', '<h6>', '<h1>', '<head>', '<header>', 2),
(24, 6, 'Что делает тег <br>?', 'Жирный текст', 'Новая строка', 'Горизонтальная линия', 'Абзац', 2),
(25, 6, 'Какой тег используется для создания таблицы?', '<table>', '<tab>', '<tr>', '<td>', 1),
(26, 7, 'Как сделать текст жирным в CSS?', 'font-weight: bold', 'text-bold: yes', 'font: bold', 'weight: bold', 1),
(27, 7, 'Какое свойство задает цвет фона?', 'color', 'background-color', 'bg-color', 'background', 2),
(28, 7, 'Как задать внешний отступ у элемента?', 'padding', 'margin', 'border', 'spacing', 2),
(29, 7, 'Какое свойство задает ширину элемента?', 'width', 'size', 'length', 'w', 1),
(30, 7, 'Как сделать текст курсивным?', 'font-style: italic', 'text-style: italic', 'font: italic', 'italic: true', 1),
(31, 8, 'Что такое Flexbox?', 'Способ создания анимации', 'Модель для распределения элементов', 'Тип шрифта', 'CSS фреймворк', 2),
(32, 8, 'Какое свойство центрирует элемент по горизонтали?', 'text-align: center', 'margin: auto', 'align: center', 'position: center', 2),
(33, 8, 'Что делает position: absolute?', 'Фиксирует элемент относительно окна', 'Позиционирует относительно родителя', 'Позиционирует относительно документа', 'Ничего', 2),
(34, 8, 'Как создать анимацию в CSS?', '@keyframes', '@animation', '@move', '@transition', 1),
(35, 8, 'Какое свойство задает прозрачность?', 'opacity', 'transparent', 'alpha', 'visibility', 1),
(36, 9, 'Как объявить переменную в JavaScript?', 'var x = 5', 'let x = 5', 'const x = 5', 'Все варианты', 4),
(37, 9, 'Как вывести сообщение в консоль?', 'alert()', 'console.log()', 'print()', 'log()', 2),
(38, 9, 'Какой тип данных у true/false?', 'boolean', 'bool', 'logical', 'flag', 1),
(39, 9, 'Что делает оператор ===?', 'Присваивание', 'Сравнение без приведения типов', 'Сравнение с приведением типов', 'Не равно', 2),
(40, 9, 'Как создать функцию в JavaScript?', 'function myFunc() {}', 'def myFunc()', 'create myFunc()', 'func myFunc()', 1),
(41, 10, 'Как создать массив в JavaScript?', 'let arr = [1,2,3]', 'let arr = (1,2,3)', 'let arr = {1,2,3}', 'let arr = <1,2,3>', 1),
(42, 10, 'Как получить длину массива?', 'arr.length()', 'arr.length', 'arr.size', 'arr.count', 2),
(43, 10, 'Какой метод добавляет элемент в конец массива?', 'push()', 'pop()', 'unshift()', 'shift()', 1),
(44, 10, 'Какой метод удаляет последний элемент?', 'push()', 'pop()', 'unshift()', 'shift()', 2),
(45, 10, 'Как перебрать массив?', 'for', 'forEach', 'map', 'Все варианты', 4),
(46, 11, 'Какой запрос выбирает все данные из таблицы?', 'SELECT all FROM users', 'SELECT * FROM users', 'GET * FROM users', 'SHOW * FROM users', 2),
(47, 11, 'Какой оператор используется для фильтрации?', 'WHERE', 'FILTER', 'HAVING', 'CONDITION', 1),
(48, 11, 'Как добавить новую запись в таблицу?', 'ADD INTO', 'INSERT INTO', 'CREATE INTO', 'PUT INTO', 2),
(49, 11, 'Как удалить таблицу?', 'DELETE TABLE', 'DROP TABLE', 'REMOVE TABLE', 'TRUNCATE TABLE', 2),
(50, 11, 'Какой оператор сортирует данные?', 'SORT BY', 'ORDER BY', 'GROUP BY', 'ARRANGE BY', 2),
(51, 12, 'Что делает JOIN?', 'Объединяет таблицы', 'Сортирует данные', 'Группирует данные', 'Фильтрует данные', 1),
(52, 12, 'Какой JOIN показывает все записи из левой таблицы?', 'INNER JOIN', 'LEFT JOIN', 'RIGHT JOIN', 'FULL JOIN', 2),
(53, 12, 'Что делает GROUP BY?', 'Сортирует', 'Группирует записи', 'Фильтрует', 'Объединяет', 2),
(54, 12, 'Какой оператор используется для подсчета количества?', 'SUM()', 'COUNT()', 'AVG()', 'TOTAL()', 2),
(55, 12, 'Что делает HAVING?', 'Фильтрует после GROUP BY', 'Фильтрует до GROUP BY', 'Сортирует', 'Группирует', 1),
(56, 13, 'Какая сложность у бинарного поиска?', 'O(1)', 'O(n)', 'O(log n)', 'O(n²)', 3),
(57, 13, 'Какая сортировка работает за O(n²)?', 'Быстрая', 'Слиянием', 'Пузырьковая', 'Куча', 3),
(58, 13, 'Что такое рекурсия?', 'Цикл', 'Функция вызывающая себя', 'Условный оператор', 'Массив', 2),
(59, 13, 'Какая структура данных LIFO?', 'Очередь', 'Стек', 'Массив', 'Список', 2),
(60, 13, 'Что такое алгоритм?', 'Язык программирования', 'Последовательность действий', 'Тип данных', 'Функция', 2),
(61, 14, 'Как инициализировать Git репозиторий?', 'git start', 'git init', 'git create', 'git new', 2),
(62, 14, 'Как создать коммит?', 'git commit -m \"message\"', 'git save', 'git store', 'git push', 1),
(63, 14, 'Как посмотреть статус репозитория?', 'git check', 'git status', 'git log', 'git view', 2),
(64, 14, 'Как создать новую ветку?', 'git branch new', 'git checkout new', 'git branch -c new', 'git new branch', 1),
(65, 14, 'Как переключиться на другую ветку?', 'git branch new', 'git checkout new', 'git switch new', 'git move new', 2),
(66, 15, 'Что такое React?', 'Фреймворк', 'Библиотека', 'Язык', 'База данных', 2),
(67, 15, 'Что такое JSX?', 'Расширение JavaScript', 'Язык стилей', 'База данных', 'Сервер', 1),
(68, 15, 'Что такое компонент?', 'Функция/класс возвращающий JSX', 'Стиль', 'Переменная', 'Событие', 1),
(69, 15, 'Что такое props?', 'Состояние', 'Свойства компонента', 'Событие', 'Стиль', 2),
(70, 15, 'Что такое state?', 'Внешние данные', 'Внутреннее состояние компонента', 'Стили', 'События', 2),
(71, 16, 'Чем TypeScript отличается от JavaScript?', 'Типизацией', 'Скоростью', 'Размером', 'Синтаксисом', 1),
(72, 16, 'Как указать тип переменной?', 'let x: number = 5', 'let x = 5: number', 'let x = number 5', 'let x: 5 = number', 1),
(73, 16, 'Какой тип может быть несколькими?', 'any', 'unknown', 'union', 'never', 3),
(74, 16, 'Что такое интерфейс?', 'Описание структуры объекта', 'Функция', 'Класс', 'Переменная', 1),
(75, 16, 'Какой символ указывает на опциональное свойство?', '?', '!', '*', '&', 1),
(76, 17, 'На чем написан Node.js?', 'Python', 'Java', 'C++', 'Go', 3),
(77, 17, 'Как импортировать модуль?', 'import', 'require', 'include', 'use', 2),
(78, 17, 'Что такое npm?', 'Менеджер пакетов', 'Фреймворк', 'Язык', 'База данных', 1),
(79, 17, 'Как создать сервер?', 'http.createServer()', 'server.create()', 'new Server()', 'createServer()', 1),
(80, 17, 'Что такое express?', 'Фреймворк для Node.js', 'База данных', 'Язык', 'Библиотека', 1),
(81, 18, 'Какой тип базы данных MongoDB?', 'SQL', 'NoSQL', 'Реляционная', 'Графовая', 2),
(82, 18, 'Что такое коллекция в MongoDB?', 'Таблица', 'База данных', 'Документ', 'Поле', 1),
(83, 18, 'Какой формат данных использует MongoDB?', 'JSON', 'XML', 'CSV', 'TXT', 1),
(84, 18, 'Как найти документ?', 'db.find()', 'db.collection.find()', 'find()', 'collection.find()', 2),
(85, 18, 'Что такое ObjectId?', 'Уникальный идентификатор', 'Тип данных', 'Функция', 'Коллекция', 1),
(86, 19, 'Что такое Docker?', 'Виртуализация', 'Контейнеризация', 'Эмуляция', 'Симуляция', 2),
(87, 19, 'Какой файл описывает образ?', 'Dockerfile', 'docker.yml', 'container.json', 'image.txt', 1),
(88, 19, 'Как запустить контейнер?', 'docker start', 'docker run', 'docker launch', 'docker exec', 2),
(89, 19, 'Что такое docker-compose?', 'Запуск нескольких контейнеров', 'Сборка образов', 'Пуш в реестр', 'Логирование', 1),
(90, 19, 'Что такое образ?', 'Шаблон для контейнера', 'Запущенный контейнер', 'Сеть', 'Том', 1),
(91, 20, 'Какая команда выводит содержимое папки?', 'ls', 'dir', 'list', 'show', 1),
(92, 20, 'Как перейти в другую папку?', 'cd', 'mv', 'cp', 'goto', 1),
(93, 20, 'Как создать новую папку?', 'mkdir', 'touch', 'create', 'new', 1),
(94, 20, 'Как удалить файл?', 'rm', 'del', 'remove', 'delete', 1),
(95, 20, 'Как посмотреть текущий путь?', 'pwd', 'path', 'dir', 'cwd', 1),
(96, 21, 'Что означает REST?', 'Representational State Transfer', 'Real State Transfer', 'Restful State Transfer', 'Response Transfer', 1),
(97, 21, 'Какой метод используется для получения данных?', 'POST', 'GET', 'PUT', 'DELETE', 2),
(98, 21, 'Какой метод используется для создания?', 'POST', 'GET', 'PUT', 'DELETE', 1),
(99, 21, 'Что означает HTTP?', 'HyperText Transfer Protocol', 'High Transfer Protocol', 'Hyper Transfer Text', 'Text Transfer Protocol', 1),
(100, 21, 'Какой статус код означает \"Успех\"?', '200', '404', '500', '400', 1),
(101, 22, 'Что такое SQL инъекция?', 'Атака на базу данных', 'Вредоносная программа', 'Сетевой червь', 'Фишинг', 1),
(102, 22, 'Что такое XSS?', 'Межсайтовый скриптинг', 'Вирус', 'Троян', 'Червь', 1),
(103, 22, 'Что лучше использовать для паролей?', 'Хеширование', 'Шифрование', 'Кодирование', 'Сжатие', 1),
(104, 22, 'Что такое HTTPS?', 'Защищенный HTTP', 'Быстрый HTTP', 'Новый HTTP', 'Простой HTTP', 1),
(105, 22, 'Что такое двухфакторная аутентификация?', 'Два способа подтверждения', 'Два пароля', 'Два логина', 'Два устройства', 1),
(106, 23, 'Как отменить последний коммит?', 'git reset HEAD~1', 'git undo', 'git revert HEAD', 'git remove', 1),
(107, 23, 'Как объединить две ветки?', 'git merge', 'git join', 'git combine', 'git unite', 1),
(108, 23, 'Что такое rebase?', 'Переписывание истории', 'Слияние веток', 'Создание ветки', 'Удаление коммитов', 1),
(109, 23, 'Как посмотреть историю коммитов?', 'git log', 'git history', 'git list', 'git commits', 1),
(110, 23, 'Что такое stash?', 'Временное сохранение изменений', 'Создание ветки', 'Удаление файлов', 'Копирование', 1),
(111, 24, 'Что такое Promise?', 'Объект для асинхронных операций', 'Функция', 'Массив', 'Строка', 1),
(112, 24, 'Что делает async/await?', 'Упрощает работу с Promise', 'Создает Promise', 'Завершает Promise', 'Удаляет Promise', 1),
(113, 24, 'Что такое callback?', 'Функция обратного вызова', 'Цикл', 'Условие', 'Переменная', 1),
(114, 24, 'Как обработать ошибку в Promise?', 'catch()', 'error()', 'fail()', 'try()', 1),
(115, 24, 'Что такое Event Loop?', 'Механизм выполнения асинхронного кода', 'Тип данных', 'Функция', 'Цикл', 1);

-- --------------------------------------------------------

--
-- Структура таблицы `test_results`
--

CREATE TABLE `test_results` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `test_id` int(11) NOT NULL,
  `score` int(11) NOT NULL,
  `passed` int(11) DEFAULT 0,
  `test_date` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Дамп данных таблицы `test_results`
--

INSERT INTO `test_results` (`id`, `user_id`, `test_id`, `score`, `passed`, `test_date`) VALUES
(1, 2, 1, 100, 1, '2026-05-02 16:50:29'),
(2, 2, 1, 0, 0, '2026-05-02 17:08:37'),
(3, 2, 4, 20, 0, '2026-05-02 17:15:20'),
(4, 2, 1, 33, 0, '2026-05-02 17:33:32'),
(5, 2, 23, 20, 0, '2026-05-02 17:33:51'),
(6, 5, 1, 67, 1, '2026-05-02 17:58:16'),
(7, 2, 7, 60, 1, '2026-05-12 01:27:29'),
(8, 6, 2, 50, 0, '2026-05-12 02:43:37'),
(9, 6, 4, 0, 0, '2026-05-12 02:43:51'),
(10, 2, 1, 0, 0, '2026-05-12 03:11:09'),
(11, 2, 4, 20, 0, '2026-05-12 03:12:03'),
(12, 2, 1, 67, 1, '2026-05-12 03:15:25'),
(13, 2, 3, 20, 0, '2026-05-12 03:15:34'),
(14, 2, 8, 20, 0, '2026-05-12 03:16:38'),
(15, 2, 13, 60, 0, '2026-05-12 03:24:46'),
(16, 2, 3, 20, 0, '2026-05-12 03:25:04'),
(17, 6, 1, 33, 0, '2026-05-12 15:50:30'),
(18, 6, 4, 40, 0, '2026-05-12 15:50:38'),
(19, 6, 7, 40, 0, '2026-05-12 15:55:48'),
(20, 4, 7, 40, 0, '2026-05-12 15:58:05'),
(21, 2, 3, 40, 0, '2026-05-12 16:34:06'),
(22, 2, 4, 40, 0, '2026-05-12 16:34:15'),
(23, 2, 1, 33, 0, '2026-05-12 19:06:15'),
(24, 2, 7, 60, 1, '2026-05-12 19:41:41'),
(25, 2, 12, 20, 0, '2026-05-12 19:41:58'),
(26, 2, 8, 40, 0, '2026-05-12 19:42:07'),
(27, 2, 16, 20, 0, '2026-05-12 19:42:21'),
(28, 2, 4, 60, 0, '2026-05-12 19:42:39'),
(29, 4, 9, 20, 0, '2026-05-12 21:44:13'),
(30, 4, 1, 67, 1, '2026-05-12 21:45:40'),
(31, 4, 1, 0, 0, '2026-05-12 21:45:48'),
(32, 4, 1, 100, 1, '2026-05-12 21:45:58');

-- --------------------------------------------------------

--
-- Структура таблицы `tickets`
--

CREATE TABLE `tickets` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `subject` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL,
  `message` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `priority` enum('low','medium','high') COLLATE utf8mb4_unicode_ci DEFAULT 'medium',
  `status` enum('open','in_progress','closed') COLLATE utf8mb4_unicode_ci DEFAULT 'open',
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT NULL,
  `closed_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Структура таблицы `ticket_replies`
--

CREATE TABLE `ticket_replies` (
  `id` int(11) NOT NULL,
  `ticket_id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `user_name` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `message` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `is_admin` tinyint(4) DEFAULT 0,
  `created_at` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Структура таблицы `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `username` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `password` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `full_name` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `role` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT 'user',
  `rating` int(11) DEFAULT 0,
  `level` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT 'Новичок',
  `join_date` datetime DEFAULT current_timestamp(),
  `avatar` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT 'user'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Дамп данных таблицы `users`
--

INSERT INTO `users` (`id`, `username`, `password`, `email`, `full_name`, `role`, `rating`, `level`, `join_date`, `avatar`) VALUES
(1, 'admin', 'admin', 'admin@kodstart.ru', 'Администратор', 'admin', 0, 'Админ', '2026-05-02 16:41:50', 'user'),
(2, 'anna', '123', 'anna@example.com', 'Анна Петрова', 'user', 210, 'Новичок', '2026-05-02 16:41:50', 'user'),
(3, 'alex', '123', 'alex@example.com', 'Алексей Иванов', 'user', 40, 'Новичок', '2026-05-02 16:41:50', 'user'),
(4, 'polina', '123', 'pol@gmail.com', 'Полина', 'user', 50, 'Новичок', '2026-05-02 17:06:01', 'user'),
(5, 'vika', '123', 'v@gmail.com', 'Виктория', 'user', 20, 'Новичок', '2026-05-02 17:57:38', 'user'),
(6, 'mari', '123', 'mari@mail.ru', 'Мария', 'user', 30, 'Новичок', '2026-05-12 01:04:40', 'user');

-- --------------------------------------------------------

--
-- Структура таблицы `user_achievements`
--

CREATE TABLE `user_achievements` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `achievement_id` int(11) NOT NULL,
  `earned_at` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Дамп данных таблицы `user_achievements`
--

INSERT INTO `user_achievements` (`id`, `user_id`, `achievement_id`, `earned_at`) VALUES
(1, 2, 2, '2026-05-02 16:50:07'),
(2, 2, 2, '2026-05-02 16:50:08'),
(3, 2, 3, '2026-05-02 16:50:13'),
(4, 2, 3, '2026-05-02 16:55:40'),
(5, 2, 3, '2026-05-02 16:55:45'),
(6, 2, 3, '2026-05-02 16:55:46'),
(7, 2, 3, '2026-05-02 16:55:54'),
(8, 2, 3, '2026-05-02 16:56:21'),
(9, 2, 3, '2026-05-02 16:57:07'),
(10, 2, 2, '2026-05-02 17:34:13'),
(11, 2, 3, '2026-05-02 17:34:13'),
(12, 5, 3, '2026-05-02 17:58:44'),
(13, 2, 1, '2026-05-02 18:07:54'),
(14, 2, 3, '2026-05-02 18:07:54'),
(15, 2, 1, '2026-05-12 00:44:51'),
(16, 2, 3, '2026-05-12 00:44:51'),
(17, 2, 3, '2026-05-12 01:14:32'),
(18, 2, 3, '2026-05-12 01:14:32'),
(19, 2, 1, '2026-05-12 01:26:38'),
(20, 2, 3, '2026-05-12 01:26:38'),
(21, 2, 3, '2026-05-12 01:26:55'),
(22, 2, 3, '2026-05-12 02:22:13'),
(23, 2, 3, '2026-05-12 02:22:25'),
(24, 2, 3, '2026-05-12 02:34:19'),
(25, 2, 3, '2026-05-12 02:34:35'),
(26, 2, 3, '2026-05-12 02:34:47'),
(27, 2, 3, '2026-05-12 02:35:04'),
(28, 2, 3, '2026-05-12 02:35:18'),
(29, 3, 3, '2026-05-12 19:27:51'),
(30, 3, 3, '2026-05-12 19:28:01'),
(31, 6, 3, '2026-05-12 19:44:49'),
(32, 6, 3, '2026-05-12 19:44:58'),
(33, 3, 3, '2026-05-12 20:11:41');

-- --------------------------------------------------------

--
-- Структура таблицы `user_progress`
--

CREATE TABLE `user_progress` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `lesson_id` int(11) NOT NULL,
  `completed` int(11) DEFAULT 0,
  `code` text COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `completed_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Дамп данных таблицы `user_progress`
--

INSERT INTO `user_progress` (`id`, `user_id`, `lesson_id`, `completed`, `code`, `completed_at`) VALUES
(1, 2, 2, 1, 'city = \"Москва\"\nprint(city)', '2026-05-02 17:34:13'),
(2, 2, 3, 1, '<h1>Мой сайт</h1>', '2026-05-02 16:50:13'),
(3, 2, 38, 1, 'SELECT name, age FROM users WHERE age > 18 ORDER;', '2026-05-02 16:55:46'),
(4, 2, 36, 1, 'def reverse_string(s):\n', '2026-05-02 16:55:54'),
(5, 2, 27, 1, 'document.getElementById(\"title\").textContent = \"Новый заголовок\";', '2026-05-02 16:56:21'),
(6, 2, 40, 1, 'SELECT students.name, courses.title FROM students INNER JOIN courses ON students.id = courses.student_id;', '2026-05-02 16:57:07'),
(7, 5, 3, 1, '<h1>Мой сайт</h1>', '2026-05-02 17:58:20'),
(8, 5, 11, 1, 'student = {\"name\": \"Анна\", \"age\": 20, \"course\": \"Python\"}\nfor value in student.values():\n    print(value)', '2026-05-02 17:58:44'),
(9, 2, 1, 1, 'print(\"Я учу Python\")', '2026-05-12 01:26:38'),
(10, 2, 11, 1, 'student = {\"name\": \"Анна\", \"age\": 20, \"course\": \"Python\"}\nfor value in student.values():\n    print(value)', '2026-05-12 01:14:32'),
(11, 2, 9, 1, 'i = 10\nwhile i >= 1:\n    print(i)\n    i -= 1', '2026-05-12 01:26:55'),
(12, 2, 7, 1, 'for i in range(2, 21, 2):\n    print(i)', '2026-05-12 02:22:13'),
(13, 2, 14, 1, '<ul>\n    <li>Python</li>\n    <li>Java</li>\n    <li>C++</li>\n</ul>', '2026-05-12 02:22:25'),
(14, 2, 66, 1, 'UPDATE users SET age = 26 WHERE name = \"Анна\";', '2026-05-12 02:34:19'),
(15, 2, 26, 1, 'let car = { brand: \"Toyota\", model: \"Camry\", year: 2020 };', '2026-05-12 02:34:35'),
(16, 2, 23, 1, 'let score = 75;\nif (score >= 60) {\n    console.log(\"Сдал\");\n} else {', '2026-05-12 02:34:47'),
(17, 2, 20, 1, '@media (max-width: 400px) {\n    body {\n        background-color: green;\n    }\n}', '2026-05-12 02:35:04'),
(18, 2, 19, 1, 'flex-container {\n    display: flex;\n    justify-content: center;', '2026-05-12 02:35:18'),
(19, 3, 19, 1, '.flex-container {\n    display: flex;\n    justify-content: center;\n    align-items: center;\n}', '2026-05-12 19:27:38'),
(20, 3, 17, 1, 'body {\n    background-color: #87CEEB;\n}', '2026-05-12 19:27:51'),
(21, 3, 16, 1, 'p {\n    color: red;\n    font-size: 18px;\n}', '2026-05-12 19:28:01'),
(22, 6, 22, 1, 'let isAdult = true;\nconsole.log(typeof isAdult);', '2026-05-12 19:44:34'),
(23, 6, 31, 1, '.container {\n    display: grid;\n    grid-template-columns: 100px 200px 100px;\n    gap: 10px;\n}', '2026-05-12 19:44:49'),
(24, 6, 44, 1, '@media (max-width: 600px) {\n    h1 {\n        font-size: 20px;\n    }\n}', '2026-05-12 19:44:58'),
(25, 3, 31, 1, '.container {\n    display: grid;\n    grid-template-columns: 100px 200px 100px;\n    gap: 10px;\n}', '2026-05-12 20:11:41');

--
-- Индексы сохранённых таблиц
--

--
-- Индексы таблицы `achievements`
--
ALTER TABLE `achievements`
  ADD PRIMARY KEY (`id`);

--
-- Индексы таблицы `bookmarks`
--
ALTER TABLE `bookmarks`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `unique_bookmark` (`user_id`,`lesson_id`);

--
-- Индексы таблицы `comments`
--
ALTER TABLE `comments`
  ADD PRIMARY KEY (`id`);

--
-- Индексы таблицы `faq`
--
ALTER TABLE `faq`
  ADD PRIMARY KEY (`id`);

--
-- Индексы таблицы `hints`
--
ALTER TABLE `hints`
  ADD PRIMARY KEY (`id`);

--
-- Индексы таблицы `info_materials`
--
ALTER TABLE `info_materials`
  ADD PRIMARY KEY (`id`);

--
-- Индексы таблицы `lessons`
--
ALTER TABLE `lessons`
  ADD PRIMARY KEY (`id`);

--
-- Индексы таблицы `support_messages`
--
ALTER TABLE `support_messages`
  ADD PRIMARY KEY (`id`);

--
-- Индексы таблицы `tests`
--
ALTER TABLE `tests`
  ADD PRIMARY KEY (`id`);

--
-- Индексы таблицы `test_questions`
--
ALTER TABLE `test_questions`
  ADD PRIMARY KEY (`id`);

--
-- Индексы таблицы `test_results`
--
ALTER TABLE `test_results`
  ADD PRIMARY KEY (`id`);

--
-- Индексы таблицы `tickets`
--
ALTER TABLE `tickets`
  ADD PRIMARY KEY (`id`);

--
-- Индексы таблицы `ticket_replies`
--
ALTER TABLE `ticket_replies`
  ADD PRIMARY KEY (`id`);

--
-- Индексы таблицы `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`);

--
-- Индексы таблицы `user_achievements`
--
ALTER TABLE `user_achievements`
  ADD PRIMARY KEY (`id`);

--
-- Индексы таблицы `user_progress`
--
ALTER TABLE `user_progress`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT для сохранённых таблиц
--

--
-- AUTO_INCREMENT для таблицы `achievements`
--
ALTER TABLE `achievements`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT для таблицы `bookmarks`
--
ALTER TABLE `bookmarks`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT для таблицы `comments`
--
ALTER TABLE `comments`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT для таблицы `faq`
--
ALTER TABLE `faq`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT для таблицы `hints`
--
ALTER TABLE `hints`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT для таблицы `info_materials`
--
ALTER TABLE `info_materials`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=39;

--
-- AUTO_INCREMENT для таблицы `lessons`
--
ALTER TABLE `lessons`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=68;

--
-- AUTO_INCREMENT для таблицы `support_messages`
--
ALTER TABLE `support_messages`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=28;

--
-- AUTO_INCREMENT для таблицы `tests`
--
ALTER TABLE `tests`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=25;

--
-- AUTO_INCREMENT для таблицы `test_questions`
--
ALTER TABLE `test_questions`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=116;

--
-- AUTO_INCREMENT для таблицы `test_results`
--
ALTER TABLE `test_results`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=33;

--
-- AUTO_INCREMENT для таблицы `tickets`
--
ALTER TABLE `tickets`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT для таблицы `ticket_replies`
--
ALTER TABLE `ticket_replies`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT для таблицы `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT для таблицы `user_achievements`
--
ALTER TABLE `user_achievements`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=34;

--
-- AUTO_INCREMENT для таблицы `user_progress`
--
ALTER TABLE `user_progress`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=26;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
