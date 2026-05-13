<?php
require_once 'config.php';

$action = $_GET['action'] ?? '';

// ========== РЕГИСТРАЦИЯ ==========
if ($action === 'register') {
    $data = json_decode(file_get_contents('php://input'), true);
    
    $username = $data['username'];
    $password = $data['password'];
    $email = $data['email'];
    $fullName = $data['fullName'];
    
    $stmt = $pdo->prepare("SELECT id FROM users WHERE username = ?");
    $stmt->execute([$username]);
    if ($stmt->fetch()) {
        echo json_encode(['success' => false, 'message' => 'Пользователь уже существует']);
        exit;
    }
    
    $stmt = $pdo->prepare("INSERT INTO users (username, password, email, full_name) VALUES (?, ?, ?, ?)");
    $result = $stmt->execute([$username, $password, $email, $fullName]);
    
    if ($result) {
        echo json_encode(['success' => true, 'message' => 'Регистрация успешна!']);
    } else {
        echo json_encode(['success' => false, 'message' => 'Ошибка регистрации']);
    }
    exit;
}

// ========== ВХОД ==========
if ($action === 'login') {
    $data = json_decode(file_get_contents('php://input'), true);
    
    $username = $data['username'];
    $password = $data['password'];
    
    if ($username === 'admin' && $password === 'admin') {
        echo json_encode([
            'success' => true,
            'user' => [
                'id' => 0,
                'username' => 'admin',
                'fullName' => 'Администратор',
                'role' => 'admin',
                'rating' => 0,
                'level' => 'Админ'
            ]
        ]);
        exit;
    }
    
    $stmt = $pdo->prepare("SELECT * FROM users WHERE username = ? AND password = ?");
    $stmt->execute([$username, $password]);
    $user = $stmt->fetch(PDO::FETCH_ASSOC);
    
    if ($user) {
        $stmt = $pdo->prepare("SELECT lesson_id, completed, code FROM user_progress WHERE user_id = ?");
        $stmt->execute([$user['id']]);
        $progress = [];
        while ($row = $stmt->fetch()) {
            $progress[$row['lesson_id']] = [
                'completed' => $row['completed'] == 1,
                'code' => $row['code']
            ];
        }
        
        $stmt = $pdo->prepare("SELECT achievement_id FROM user_achievements WHERE user_id = ?");
        $stmt->execute([$user['id']]);
        $achievements = $stmt->fetchAll(PDO::FETCH_COLUMN);
        
        $stmt = $pdo->prepare("SELECT test_id, score, passed FROM test_results WHERE user_id = ?");
        $stmt->execute([$user['id']]);
        $testResults = [];
        while ($row = $stmt->fetch()) {
            $testResults[$row['test_id']] = [
                'score' => $row['score'],
                'passed' => $row['passed'] == 1
            ];
        }
        
        echo json_encode([
            'success' => true,
            'user' => [
                'id' => $user['id'],
                'username' => $user['username'],
                'fullName' => $user['full_name'],
                'email' => $user['email'],
                'role' => $user['role'],
                'rating' => $user['rating'],
                'level' => $user['level'],
                'joinDate' => $user['join_date'],
                'progress' => $progress,
                'achievements' => $achievements,
                'testResults' => $testResults
            ]
        ]);
    } else {
        echo json_encode(['success' => false, 'message' => 'Неверный логин или пароль']);
    }
    exit;
}

// ========== ОБНОВЛЕНИЕ ПРОГРЕССА ==========
if ($action === 'update_progress') {
    $data = json_decode(file_get_contents('php://input'), true);
    $userId = $data['user_id'];
    $lessonId = $data['lesson_id'];
    $completed = $data['completed'] ? 1 : 0;
    $code = $data['code'];
    
    $stmt = $pdo->prepare("SELECT id FROM user_progress WHERE user_id = ? AND lesson_id = ?");
    $stmt->execute([$userId, $lessonId]);
    
    if ($stmt->fetch()) {
        $stmt = $pdo->prepare("UPDATE user_progress SET completed = ?, code = ?, completed_at = NOW() WHERE user_id = ? AND lesson_id = ?");
        $stmt->execute([$completed, $code, $userId, $lessonId]);
    } else {
        $stmt = $pdo->prepare("INSERT INTO user_progress (user_id, lesson_id, completed, code, completed_at) VALUES (?, ?, ?, ?, NOW())");
        $stmt->execute([$userId, $lessonId, $completed, $code]);
    }
    
    $stmt = $pdo->prepare("SELECT COUNT(*) FROM user_progress WHERE user_id = ? AND completed = 1");
    $stmt->execute([$userId]);
    $completedCount = $stmt->fetchColumn();
    $newRating = $completedCount * 10;
    
    $stmt = $pdo->prepare("UPDATE users SET rating = ? WHERE id = ?");
    $stmt->execute([$newRating, $userId]);
    
    $achievements = $pdo->query("SELECT * FROM achievements")->fetchAll();
    foreach ($achievements as $ach) {
        $shouldGet = false;
        
        if ($ach['condition_type'] == 'lesson') {
            if ($lessonId == $ach['condition_value'] && $completed == 1) {
                $shouldGet = true;
            }
        } elseif ($ach['condition_type'] == 'lessons') {
            if ($completedCount >= $ach['condition_value']) {
                $shouldGet = true;
            }
        }
        
        if ($shouldGet) {
            $stmt = $pdo->prepare("INSERT IGNORE INTO user_achievements (user_id, achievement_id) VALUES (?, ?)");
            $stmt->execute([$userId, $ach['id']]);
        }
    }
    
    echo json_encode(['success' => true, 'rating' => $newRating]);
    exit;
}

// ========== СОХРАНЕНИЕ РЕЗУЛЬТАТА ТЕСТА ==========
if ($action === 'save_test_result') {
    $data = json_decode(file_get_contents('php://input'), true);
    $userId = $data['user_id'];
    $testId = $data['test_id'];
    $score = $data['score'];
    $passed = $data['passed'] ? 1 : 0;
    
    $stmt = $pdo->prepare("INSERT INTO test_results (user_id, test_id, score, passed, test_date) VALUES (?, ?, ?, ?, NOW())");
    $stmt->execute([$userId, $testId, $score, $passed]);
    
    if ($passed) {
        $stmt = $pdo->prepare("UPDATE users SET rating = rating + 25 WHERE id = ?");
        $stmt->execute([$userId]);
    }
    
    echo json_encode(['success' => true]);
    exit;
}

// ========== ПОЛУЧЕНИЕ ДАННЫХ ==========
if ($action === 'get_lessons') {
    $stmt = $pdo->query("SELECT * FROM lessons ORDER BY id");
    $lessons = $stmt->fetchAll(PDO::FETCH_ASSOC);
    echo json_encode($lessons);
    exit;
}

if ($action === 'get_tests') {
    $stmt = $pdo->query("SELECT * FROM tests");
    $tests = $stmt->fetchAll(PDO::FETCH_ASSOC);
    
    foreach ($tests as &$test) {
        $stmt = $pdo->prepare("SELECT * FROM test_questions WHERE test_id = ?");
        $stmt->execute([$test['id']]);
        $test['questions'] = $stmt->fetchAll(PDO::FETCH_ASSOC);
    }
    
    echo json_encode($tests);
    exit;
}

if ($action === 'get_achievements') {
    $stmt = $pdo->query("SELECT * FROM achievements");
    $achievements = $stmt->fetchAll(PDO::FETCH_ASSOC);
    echo json_encode($achievements);
    exit;
}

if ($action === 'get_info') {
    $stmt = $pdo->query("SELECT * FROM info_materials");
    $info = $stmt->fetchAll(PDO::FETCH_ASSOC);
    echo json_encode($info);
    exit;
}

if ($action === 'get_faq') {
    $stmt = $pdo->query("SELECT * FROM faq ORDER BY id");
    $faq = $stmt->fetchAll(PDO::FETCH_ASSOC);
    echo json_encode($faq);
    exit;
}

// ========== АДМИН: ПОЛЬЗОВАТЕЛИ ==========
if ($action === 'get_all_users') {
    $stmt = $pdo->prepare("SELECT id, username, full_name, email, rating, level, join_date FROM users WHERE role = 'user'");
    $stmt->execute();
    $users = $stmt->fetchAll(PDO::FETCH_ASSOC);
    
    foreach ($users as &$user) {
        $stmt = $pdo->prepare("SELECT COUNT(*) FROM user_progress WHERE user_id = ? AND completed = 1");
        $stmt->execute([$user['id']]);
        $user['lessons_completed'] = $stmt->fetchColumn();
        
        $stmt = $pdo->prepare("SELECT COUNT(*) FROM user_achievements WHERE user_id = ?");
        $stmt->execute([$user['id']]);
        $user['achievements_count'] = $stmt->fetchColumn();
    }
    
    echo json_encode($users);
    exit;
}

// ========== АДМИН: СТАТИСТИКА ==========
if ($action === 'get_stats') {
    $totalUsers = $pdo->query("SELECT COUNT(*) FROM users WHERE role = 'user'")->fetchColumn();
    $totalLessons = $pdo->query("SELECT COUNT(*) FROM lessons")->fetchColumn();
    $totalCompleted = $pdo->query("SELECT COUNT(*) FROM user_progress WHERE completed = 1")->fetchColumn();
    $totalTests = $pdo->query("SELECT COUNT(*) FROM test_results WHERE passed = 1")->fetchColumn();
    $totalAchievements = $pdo->query("SELECT COUNT(*) FROM user_achievements")->fetchColumn();
    
    echo json_encode([
        'totalUsers' => $totalUsers,
        'totalLessons' => $totalLessons,
        'totalCompleted' => $totalCompleted,
        'totalTests' => $totalTests,
        'totalAchievements' => $totalAchievements
    ]);
    exit;
}

// ========== ЗАКЛАДКИ ==========
if ($action === 'get_bookmarks') {
    $user_id = $_GET['user_id'] ?? 0;
    $stmt = $pdo->prepare("SELECT lesson_id FROM bookmarks WHERE user_id = ?");
    $stmt->execute([$user_id]);
    $bookmarks = $stmt->fetchAll(PDO::FETCH_COLUMN);
    echo json_encode(['success' => true, 'bookmarks' => $bookmarks]);
    exit;
}

if ($action === 'add_bookmark') {
    $data = json_decode(file_get_contents('php://input'), true);
    $stmt = $pdo->prepare("INSERT IGNORE INTO bookmarks (user_id, lesson_id) VALUES (?, ?)");
    $result = $stmt->execute([$data['user_id'], $data['lesson_id']]);
    echo json_encode(['success' => $result]);
    exit;
}

if ($action === 'remove_bookmark') {
    $data = json_decode(file_get_contents('php://input'), true);
    $stmt = $pdo->prepare("DELETE FROM bookmarks WHERE user_id = ? AND lesson_id = ?");
    $result = $stmt->execute([$data['user_id'], $data['lesson_id']]);
    echo json_encode(['success' => $result]);
    exit;
}

// ========== ЧАТ ПОДДЕРЖКИ ==========

// Получить сообщения пользователя (для чата)
if ($action === 'get_user_support_messages') {
    $user_id = $_GET['user_id'] ?? 0;
    $stmt = $pdo->prepare("SELECT * FROM support_messages WHERE user_id = ? ORDER BY created_at ASC");
    $stmt->execute([$user_id]);
    $messages = $stmt->fetchAll(PDO::FETCH_ASSOC);
    echo json_encode(['messages' => $messages, 'success' => true]);
    exit;
}

// Отправить сообщение от пользователя
if ($action === 'send_support_message') {
    $data = json_decode(file_get_contents('php://input'), true);
    $user_id = $data['user_id'];
    $user_name = $data['user_name'];
    $message = $data['message'];
    
    $stmt = $pdo->prepare("INSERT INTO support_messages (user_id, user_name, message, status, created_at) VALUES (?, ?, ?, 'new', NOW())");
    $result = $stmt->execute([$user_id, $user_name, $message]);
    echo json_encode(['success' => $result]);
    exit;
}

// Получить все сообщения для админа
if ($action === 'get_all_support_messages') {
    $stmt = $pdo->prepare("SELECT * FROM support_messages ORDER BY created_at DESC");
    $stmt->execute();
    $messages = $stmt->fetchAll(PDO::FETCH_ASSOC);
    echo json_encode($messages);
    exit;
}

// Админ отвечает на сообщение
if ($action === 'admin_reply_support') {
    $data = json_decode(file_get_contents('php://input'), true);
    $message_id = $data['message_id'];
    $reply = $data['reply'];
    
    $stmt = $pdo->prepare("UPDATE support_messages SET reply = ?, status = 'replied', replied_at = NOW() WHERE id = ?");
    $result = $stmt->execute([$reply, $message_id]);
    echo json_encode(['success' => $result]);
    exit;
}

// Автоответ бота (обновляет последнее сообщение пользователя)
if ($action === 'auto_reply_to_message') {
    $data = json_decode(file_get_contents('php://input'), true);
    $user_id = $data['user_id'];
    $reply = $data['reply'];
    
    // Находим последнее сообщение пользователя без ответа
    $stmt = $pdo->prepare("SELECT id FROM support_messages WHERE user_id = ? AND (reply IS NULL OR reply = '') ORDER BY created_at DESC LIMIT 1");
    $stmt->execute([$user_id]);
    $msg = $stmt->fetch(PDO::FETCH_ASSOC);
    
    if ($msg) {
        $stmt = $pdo->prepare("UPDATE support_messages SET reply = ?, status = 'replied', replied_at = NOW() WHERE id = ?");
        $result = $stmt->execute([$reply, $msg['id']]);
        echo json_encode(['success' => $result]);
    } else {
        // Если нет сообщения без ответа, создаём новое сообщение-ответ от бота
        $stmt = $pdo->prepare("SELECT full_name FROM users WHERE id = ?");
        $stmt->execute([$user_id]);
        $user = $stmt->fetch(PDO::FETCH_ASSOC);
        $user_name = $user ? $user['full_name'] : 'Пользователь';
        
        $stmt = $pdo->prepare("INSERT INTO support_messages (user_id, user_name, message, reply, status, replied_at) VALUES (?, ?, ?, ?, 'replied', NOW())");
        $result = $stmt->execute([$user_id, $user_name, $reply, $reply]);
        echo json_encode(['success' => $result]);
    }
    exit;
}

// Сохранение отдельного сообщения бота
if ($action === 'save_bot_message') {
    $data = json_decode(file_get_contents('php://input'), true);
    $user_id = $data['user_id'];
    $user_name = $data['user_name'];
    $message = $data['message'];
    
    $stmt = $pdo->prepare("INSERT INTO support_messages (user_id, user_name, message, reply, status, replied_at) VALUES (?, ?, ?, ?, 'replied', NOW())");
    $result = $stmt->execute([$user_id, $user_name, $message, $message]);
    echo json_encode(['success' => $result]);
    exit;
}

echo json_encode(['error' => 'Неизвестное действие']);
?>