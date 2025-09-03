-- =====================================================
-- ISLAMIC LEARNING PLATFORM - DATABASE VIEWS
-- Useful views for common queries and reporting
-- =====================================================

-- =====================================================
-- USER ACCESS VIEW
-- =====================================================

CREATE OR REPLACE VIEW v_user_access AS
SELECT
    u.id,
    u.email,
    u.role,
    u.is_approved,
    u.onboarding_status,
    u.first_name,
    u.last_name,
    CASE
        WHEN u.role = 'ADMIN' THEN '/dashboard/admin'
        WHEN u.role = 'TEACHER' AND u.is_approved = TRUE THEN '/dashboard/teacher'
        WHEN u.role = 'TEACHER' AND u.is_approved = FALSE THEN '/auth/awaiting-approval?type=teacher'
        WHEN u.role = 'STUDENT' AND u.is_approved = TRUE THEN '/dashboard/student'
        WHEN u.role = 'STUDENT' AND u.is_approved = FALSE THEN '/auth/awaiting-approval?type=student'
        WHEN u.role = 'ACADEMIC_MOD' THEN '/dashboard/admin'
        ELSE '/'
    END AS redirect_path,
    CASE
        WHEN u.role = 'ADMIN' THEN 'المدير'
        WHEN u.role = 'TEACHER' THEN 'المعلم'
        WHEN u.role = 'STUDENT' THEN 'الطالب'
        WHEN u.role = 'ACADEMIC_MOD' THEN 'المشرف الأكاديمي'
        ELSE 'مستخدم'
    END AS role_name_ar,
    CASE
        WHEN u.role = 'ADMIN' THEN 'Administrator'
        WHEN u.role = 'TEACHER' THEN 'Teacher'
        WHEN u.role = 'STUDENT' THEN 'Student'
        WHEN u.role = 'ACADEMIC_MOD' THEN 'Academic Moderator'
        ELSE 'User'
    END AS role_name_en
FROM users u;

-- =====================================================
-- STUDENT PROGRESS VIEW
-- =====================================================

CREATE OR REPLACE VIEW v_student_progress AS
SELECT
    s.id AS student_id,
    CONCAT(u.first_name, ' ', u.last_name) AS student_name,
    u.email AS student_email,
    st.name_ar AS stage_name_ar,
    st.name_en AS stage_name_en,
    s.current_page,
    st.total_pages,
    ROUND((s.current_page::DECIMAL / st.total_pages::DECIMAL) * 100, 2) AS progress_percentage,
    s.enrollment_date,
    s.created_at AS student_created_at,
    t.full_name AS teacher_name,
    g.name AS group_name
FROM students s
JOIN users u ON s.user_id = u.id
JOIN stages st ON s.current_stage_id = st.id
LEFT JOIN teacher_students ts ON s.id = ts.student_id
LEFT JOIN teachers t ON ts.teacher_id = t.id
LEFT JOIN group_students gs ON s.id = gs.student_id
LEFT JOIN groups g ON gs.group_id = g.id
WHERE u.is_approved = TRUE;

-- =====================================================
-- TEACHER STUDENTS VIEW
-- =====================================================

CREATE OR REPLACE VIEW v_teacher_students AS
SELECT
    t.id AS teacher_id,
    t.full_name AS teacher_name,
    t.specialization,
    t.experience_years,
    s.id AS student_id,
    CONCAT(u.first_name, ' ', u.last_name) AS student_name,
    u.email AS student_email,
    st.name_ar AS stage_name_ar,
    st.name_en AS stage_name_en,
    s.current_page,
    st.total_pages,
    s.enrollment_date,
    ts.assigned_at
FROM teachers t
JOIN teacher_students ts ON t.id = ts.teacher_id
JOIN students s ON ts.student_id = s.id
JOIN users u ON s.user_id = u.id
JOIN stages st ON s.current_stage_id = st.id
WHERE u.is_approved = TRUE;

-- =====================================================
-- GROUP OVERVIEW VIEW
-- =====================================================

CREATE OR REPLACE VIEW v_group_overview AS
SELECT
    g.id AS group_id,
    g.name AS group_name,
    g.description,
    g.max_students,
    t.full_name AS teacher_name,
    st.name_ar AS stage_name_ar,
    st.name_en AS stage_name_en,
    COUNT(gs.student_id) AS current_students,
    g.created_at,
    g.updated_at
FROM groups g
JOIN teachers t ON g.teacher_id = t.id
LEFT JOIN stages st ON g.stage_id = st.id
LEFT JOIN group_students gs ON g.id = gs.group_id
GROUP BY g.id, g.name, g.description, g.max_students, t.full_name, st.name_ar, st.name_en, g.created_at, g.updated_at;

-- =====================================================
-- ASSIGNMENT OVERVIEW VIEW
-- =====================================================

CREATE OR REPLACE VIEW v_assignment_overview AS
SELECT
    a.id AS assignment_id,
    a.title,
    a.description,
    a.due_date,
    a.max_score,
    a.created_at,
    t.full_name AS teacher_name,
    g.name AS group_name,
    st.name_ar AS stage_name_ar,
    st.name_en AS stage_name_en,
    COUNT(s.id) AS total_submissions,
    COUNT(CASE WHEN s.score IS NOT NULL THEN 1 END) AS graded_submissions,
    AVG(s.score) AS average_score
FROM assignments a
JOIN teachers t ON a.teacher_id = t.id
LEFT JOIN groups g ON a.group_id = g.id
LEFT JOIN stages st ON a.stage_id = st.id
LEFT JOIN submissions s ON a.id = s.assignment_id
GROUP BY a.id, a.title, a.description, a.due_date, a.max_score, a.created_at, t.full_name, g.name, st.name_ar, st.name_en;

-- =====================================================
-- STUDENT PERFORMANCE VIEW
-- =====================================================

CREATE OR REPLACE VIEW v_student_performance AS
SELECT
    s.id AS student_id,
    CONCAT(u.first_name, ' ', u.last_name) AS student_name,
    u.email AS student_email,
    st.name_ar AS stage_name_ar,
    st.name_en AS stage_name_en,
    s.current_page,
    st.total_pages,
    COUNT(sr.id) AS total_ratings,
    COUNT(CASE WHEN sr.rating IN ('متفوق', 'ممتاز') THEN 1 END) AS excellent_ratings,
    COUNT(CASE WHEN sr.rating = 'جيد' THEN 1 END) AS good_ratings,
    COUNT(CASE WHEN sr.rating = 'إعادة' THEN 1 END) AS repeat_ratings,
    COUNT(CASE WHEN sr.rating = 'غياب' THEN 1 END) AS absent_ratings,
    AVG(CASE WHEN sr.rating = 'متفوق' THEN 5 WHEN sr.rating = 'ممتاز' THEN 4 WHEN sr.rating = 'جيد' THEN 3 WHEN sr.rating = 'إعادة' THEN 2 WHEN sr.rating = 'غياب' THEN 1 ELSE 0 END) AS average_rating_score
FROM students s
JOIN users u ON s.user_id = u.id
JOIN stages st ON s.current_stage_id = st.id
LEFT JOIN student_ratings sr ON s.id = sr.student_id
WHERE u.is_approved = TRUE
GROUP BY s.id, u.first_name, u.last_name, u.email, st.name_ar, st.name_en, s.current_page, st.total_pages;

-- =====================================================
-- NOTIFICATION SUMMARY VIEW
-- =====================================================

CREATE OR REPLACE VIEW v_notification_summary AS
SELECT
    u.id AS user_id,
    u.email,
    u.role,
    COUNT(n.id) AS total_notifications,
    COUNT(CASE WHEN n.read_flag = FALSE THEN 1 END) AS unread_notifications,
    MAX(n.created_at) AS last_notification_date
FROM users u
LEFT JOIN notifications n ON u.id = n.user_id
GROUP BY u.id, u.email, u.role;

-- =====================================================
-- MEETING SCHEDULE VIEW
-- =====================================================

CREATE OR REPLACE VIEW v_meeting_schedule AS
SELECT
    m.id AS meeting_id,
    m.title,
    m.description,
    m.scheduled_at,
    m.duration_minutes,
    m.status,
    m.meeting_url,
    t.full_name AS teacher_name,
    g.name AS group_name,
    st.name_ar AS stage_name_ar,
    st.name_en AS stage_name_en,
    COUNT(gs.student_id) AS expected_participants
FROM meetings m
JOIN teachers t ON m.teacher_id = t.id
LEFT JOIN groups g ON m.group_id = g.id
LEFT JOIN stages st ON g.stage_id = st.id
LEFT JOIN group_students gs ON g.id = gs.group_id
GROUP BY m.id, m.title, m.description, m.scheduled_at, m.duration_minutes, m.status, m.meeting_url, t.full_name, g.name, st.name_ar, st.name_en;

-- =====================================================
-- QURAN CONTENT VIEW
-- =====================================================

CREATE OR REPLACE VIEW v_quran_content AS
SELECT
    qs.id AS surah_id,
    qs.name_ar AS surah_name_ar,
    qs.name_en AS surah_name_en,
    qs.total_ayahs,
    qs.revelation_type,
    qs.juz_start,
    qs.page_start,
    qa.ayah_number,
    qa.text_ar AS ayah_text_ar,
    qa.text_en AS ayah_text_en,
    qa.juz,
    qa.page,
    qau.reciter,
    qau.audio_url,
    qau.duration_seconds
FROM quran_surahs qs
LEFT JOIN quran_ayahs qa ON qs.id = qa.surah_id
LEFT JOIN quran_audio qau ON qs.id = qau.surah_id AND qa.ayah_number = qau.ayah_number
ORDER BY qs.id, qa.ayah_number;

-- =====================================================
-- COMPLAINT STATUS VIEW
-- =====================================================

CREATE OR REPLACE VIEW v_complaint_status AS
SELECT
    c.id AS complaint_id,
    c.subject,
    c.body,
    c.status,
    c.priority,
    c.created_at,
    u.email AS user_email,
    u.role AS user_role,
    CONCAT(u.first_name, ' ', u.last_name) AS user_name,
    COUNT(cr.id) AS reply_count,
    MAX(cr.created_at) AS last_reply_date
FROM complaints c
JOIN users u ON c.user_id = u.id
LEFT JOIN complaint_replies cr ON c.id = cr.complaint_id
GROUP BY c.id, c.subject, c.body, c.status, c.priority, c.created_at, u.email, u.role, u.first_name, u.last_name;

-- =====================================================
-- CERTIFICATE SUMMARY VIEW
-- =====================================================

CREATE OR REPLACE VIEW v_certificate_summary AS
SELECT
    c.id AS certificate_id,
    c.certificate_number,
    c.issued_at,
    CONCAT(u.first_name, ' ', u.last_name) AS student_name,
    u.email AS student_email,
    st.name_ar AS stage_name_ar,
    st.name_en AS stage_name_en,
    t.full_name AS teacher_name,
    c.file_url
FROM certificates c
JOIN students s ON c.student_id = s.id
JOIN users u ON s.user_id = u.id
JOIN stages st ON c.stage_id = st.id
JOIN teachers t ON c.teacher_id = t.id;

-- =====================================================
-- MATERIAL RESOURCES VIEW
-- =====================================================

CREATE OR REPLACE VIEW v_material_resources AS
SELECT
    m.id AS material_id,
    m.title,
    m.description,
    m.file_type,
    m.file_size,
    m.created_at,
    t.full_name AS teacher_name,
    st.name_ar AS stage_name_ar,
    st.name_en AS stage_name_en,
    ROUND(m.file_size / 1024.0, 2) AS file_size_kb,
    ROUND(m.file_size / 1048576.0, 2) AS file_size_mb
FROM materials m
JOIN teachers t ON m.teacher_id = t.id
LEFT JOIN stages st ON m.stage_id = st.id;

-- =====================================================
-- USER ACTIVITY VIEW
-- =====================================================

CREATE OR REPLACE VIEW v_user_activity AS
SELECT
    u.id AS user_id,
    u.email,
    u.role,
    u.created_at AS user_created_at,
    u.last_login,
    COUNT(DISTINCT n.id) AS notification_count,
    COUNT(DISTINCT m.id) AS message_count,
    CASE 
        WHEN u.role = 'STUDENT' THEN (
            SELECT COUNT(DISTINCT sr.id) 
            FROM student_ratings sr 
            WHERE sr.student_id IN (SELECT id FROM students WHERE user_id = u.id)
        )
        WHEN u.role = 'TEACHER' THEN (
            SELECT COUNT(DISTINCT sr.id) 
            FROM student_ratings sr 
            WHERE sr.teacher_id IN (SELECT id FROM teachers WHERE user_id = u.id)
        )
        ELSE 0
    END AS activity_count
FROM users u
LEFT JOIN notifications n ON u.id = n.user_id
LEFT JOIN messages m ON u.id = m.sender_id OR u.id = m.receiver_id
GROUP BY u.id, u.email, u.role, u.created_at, u.last_login;
