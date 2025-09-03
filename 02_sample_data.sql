-- =====================================================
-- ISLAMIC LEARNING PLATFORM - SAMPLE DATA
-- Initial data for development and testing
-- =====================================================

-- =====================================================
-- INSERT STAGES DATA
-- =====================================================

INSERT INTO stages (id, code, name_ar, name_en, total_pages, order_index, description) VALUES
('550e8400-e29b-41d4-a716-446655440001', 'RASHIDI', 'إتقان لغتي (الرشيدي)', 'Mastering My Language (Rashidi)', 44, 1, 'Foundation level for Arabic language mastery'),
('550e8400-e29b-41d4-a716-446655440002', 'TILAWA', 'القارئ الماهر (التلاوة)', 'Skilled Reader (Recitation)', 604, 2, 'Advanced Quran recitation skills'),
('550e8400-e29b-41d4-a716-446655440003', 'HIFZ', 'الحفظ (عن الغيب)', 'Memorization (From Memory)', 604, 3, 'Complete Quran memorization'),
('550e8400-e29b-41d4-a716-446655440004', 'IJAZA', 'الإجازة', 'Certification (Ijaza)', 604, 4, 'Advanced certification and teaching authority'),
('550e8400-e29b-41d4-a716-446655440005', 'SHARIA', 'الدورات الشرعية', 'Islamic Law Courses', NULL, 5, 'Advanced Islamic studies and jurisprudence');

-- =====================================================
-- INSERT ADMIN USER
-- =====================================================

INSERT INTO users (id, role, email, password_hash, is_approved, onboarding_status, first_name, last_name) VALUES
('550e8400-e29b-41d4-a716-446655440010', 'ADMIN', 'admin@yaqeen.edu', '$2a$12$Thxz47N/OqnEfFKT6fp./uKFX3obdiIweByrcEHy.1Xhb9kZj/mO.', TRUE, 'ACTIVE', 'مدير', 'النظام');

-- =====================================================
-- INSERT TEST TEACHER
-- =====================================================

INSERT INTO users (id, role, email, password_hash, is_approved, onboarding_status, first_name, last_name, phone) VALUES
('550e8400-e29b-41d4-a716-446655440011', 'TEACHER', 'teacher@test.com', '$2a$12$3zaJE8awuwPfltGMzp3xfel9yWdEjuuxcJdmh8CbH9o0W80.paeVa', TRUE, 'ACTIVE', 'أسماء', 'محمد', '+966501234567');

INSERT INTO teachers (id, user_id, verified, full_name, specialization, experience_years, bio) VALUES
('550e8400-e29b-41d4-a716-446655440012', '550e8400-e29b-41d4-a716-446655440011', TRUE, 'أسماء محمد', 'Quran Recitation and Tajweed', 8, 'Experienced Quran teacher with specialization in Tajweed and memorization techniques');

-- =====================================================
-- INSERT TEST STUDENT
-- =====================================================

INSERT INTO users (id, role, email, password_hash, is_approved, onboarding_status, first_name, last_name, phone) VALUES
('550e8400-e29b-41d4-a716-446655440013', 'STUDENT', 'student@test.com', '$2a$12$9h0ZBehsbHCBXO7/P.8U1uL8TIz2eoQsbx1TglTNHbY5ZgKz/8ZFW', TRUE, 'ACTIVE', 'فاطمة', 'علي', '+966509876543');

INSERT INTO students (id, user_id, current_stage_id, current_page, enrollment_date, parent_name, parent_phone, age) VALUES
('550e8400-e29b-41d4-a716-446655440014', '550e8400-e29b-41d4-a716-446655440013', '550e8400-e29b-41d4-a716-446655440001', 1, CURRENT_DATE, 'علي محمد', '+966501112223', 12);

-- =====================================================
-- INSERT ADDITIONAL TEACHERS
-- =====================================================

INSERT INTO users (id, role, email, password_hash, is_approved, onboarding_status, first_name, last_name, phone) VALUES
('550e8400-e29b-41d4-a716-446655440015', 'TEACHER', 'ahmed@test.com', '$2a$12$3zaJE8awuwPfltGMzp3xfel9yWdEjuuxcJdmh8CbH9o0W80.paeVa', TRUE, 'ACTIVE', 'أحمد', 'عبدالله', '+966502223334'),
('550e8400-e29b-41d4-a716-446655440016', 'TEACHER', 'fatima@test.com', '$2a$12$3zaJE8awuwPfltGMzp3xfel9yWdEjuuxcJdmh8CbH9o0W80.paeVa', TRUE, 'ACTIVE', 'فاطمة', 'أحمد', '+966503334445');

INSERT INTO teachers (id, user_id, verified, full_name, specialization, experience_years, bio) VALUES
('550e8400-e29b-41d4-a716-446655440017', '550e8400-e29b-41d4-a716-446655440015', TRUE, 'أحمد عبدالله', 'Islamic Law and Fiqh', 12, 'Expert in Islamic jurisprudence with deep knowledge of Hanafi school'),
('550e8400-e29b-41d4-a716-446655440018', '550e8400-e29b-41d4-a716-446655440016', TRUE, 'فاطمة أحمد', 'Arabic Language and Grammar', 6, 'Specialized in Arabic language teaching and grammar rules');

-- =====================================================
-- INSERT ADDITIONAL STUDENTS
-- =====================================================

INSERT INTO users (id, role, email, password_hash, is_approved, onboarding_status, first_name, last_name, phone) VALUES
('550e8400-e29b-41d4-a716-446655440019', 'STUDENT', 'omar@test.com', '$2a$12$9h0ZBehsbHCBXO7/P.8U1uL8TIz2eoQsbx1TglTNHbY5ZgKz/8ZFW', TRUE, 'ACTIVE', 'عمر', 'محمد', '+966504445556'),
('550e8400-e29b-41d4-a716-446655440020', 'STUDENT', 'aisha@test.com', '$2a$12$9h0ZBehsbHCBXO7/P.8U1uL8TIz2eoQsbx1TglTNHbY5ZgKz/8ZFW', TRUE, 'ACTIVE', 'عائشة', 'علي', '+966505556667'),
('550e8400-e29b-41d4-a716-446655440021', 'STUDENT', 'yusuf@test.com', '$2a$12$9h0ZBehsbHCBXO7/P.8U1uL8TIz2eoQsbx1TglTNHbY5ZgKz/8ZFW', TRUE, 'ACTIVE', 'يوسف', 'أحمد', '+966506667778');

INSERT INTO students (id, user_id, current_stage_id, current_page, enrollment_date, parent_name, parent_phone, age) VALUES
('550e8400-e29b-41d4-a716-446655440022', '550e8400-e29b-41d4-a716-446655440019', '550e8400-e29b-41d4-a716-446655440001', 15, CURRENT_DATE - INTERVAL '2 months', 'محمد عمر', '+966507778889', 10),
('550e8400-e29b-41d4-a716-446655440023', '550e8400-e29b-41d4-a716-446655440020', '550e8400-e29b-41d4-a716-446655440002', 25, CURRENT_DATE - INTERVAL '6 months', 'علي عائشة', '+966508889990', 14),
('550e8400-e29b-41d4-a716-446655440024', '550e8400-e29b-41d4-a716-446655440021', '550e8400-e29b-41d4-a716-446655440001', 8, CURRENT_DATE - INTERVAL '1 month', 'أحمد يوسف', '+966509990001', 11);

-- =====================================================
-- INSERT GROUPS
-- =====================================================

INSERT INTO groups (id, name, teacher_id, stage_id, max_students, description) VALUES
('550e8400-e29b-41d4-a716-446655440025', 'المجموعة الأولى - الرشيدي', 'First Group - Rashidi', '550e8400-e29b-41d4-a716-446655440012', '550e8400-e29b-41d4-a716-446655440001', 15, 'Beginner level students learning Arabic fundamentals'),
('550e8400-e29b-41d4-a716-446655440026', 'المجموعة الثانية - التلاوة', 'Second Group - Tilawa', '550e8400-e29b-41d4-a716-446655440012', '550e8400-e29b-41d4-a716-446655440002', 12, 'Intermediate students focusing on Quran recitation'),
('550e8400-e29b-41d4-a716-446655440027', 'المجموعة الثالثة - الحفظ', 'Third Group - Hifz', '550e8400-e29b-41d4-a716-446655440017', '550e8400-e29b-41d4-a716-446655440003', 8, 'Advanced students working on Quran memorization');

-- =====================================================
-- INSERT GROUP STUDENTS
-- =====================================================

INSERT INTO group_students (id, group_id, student_id) VALUES
('550e8400-e29b-41d4-a716-446655440028', '550e8400-e29b-41d4-a716-446655440025', '550e8400-e29b-41d4-a716-446655440014'),
('550e8400-e29b-41d4-a716-446655440029', '550e8400-e29b-41d4-a716-446655440025', '550e8400-e29b-41d4-a716-446655440022'),
('550e8400-e29b-41d4-a716-446655440030', '550e8400-e29b-41d4-a716-446655440025', '550e8400-e29b-41d4-a716-446655440024'),
('550e8400-e29b-41d4-a716-446655440031', '550e8400-e29b-41d4-a716-446655440026', '550e8400-e29b-41d4-a716-446655440023');

-- =====================================================
-- INSERT TEACHER-STUDENT RELATIONSHIPS
-- =====================================================

INSERT INTO teacher_students (id, teacher_id, student_id) VALUES
('550e8400-e29b-41d4-a716-446655440032', '550e8400-e29b-41d4-a716-446655440012', '550e8400-e29b-41d4-a716-446655440014'),
('550e8400-e29b-41d4-a716-446655440033', '550e8400-e29b-41d4-a716-446655440012', '550e8400-e29b-41d4-a716-446655440022'),
('550e8400-e29b-41d4-a716-446655440034', '550e8400-e29b-41d4-a716-446655440012', '550e8400-e29b-41d4-a716-446655440024'),
('550e8400-e29b-41d4-a716-446655440035', '550e8400-e29b-41d4-a716-446655440012', '550e8400-e29b-41d4-a716-446655440023'),
('550e8400-e29b-41d4-a716-446655440036', '550e8400-e29b-41d4-a716-446655440017', '550e8400-e29b-41d4-a716-446655440023');

-- =====================================================
-- INSERT ASSIGNMENTS
-- =====================================================

INSERT INTO assignments (id, title, description, teacher_id, group_id, stage_id, due_date, max_score) VALUES
('550e8400-e29b-41d4-a716-446655440037', 'واجب الأسبوع الأول - الحروف الهجائية', 'Week 1 Assignment - Arabic Alphabet', '550e8400-e29b-41d4-a716-446655440012', '550e8400-e29b-41d4-a716-446655440025', '550e8400-e29b-41d4-a716-446655440001', CURRENT_TIMESTAMP + INTERVAL '7 days', 100),
('550e8400-e29b-41d4-a716-446655440038', 'واجب الأسبوع الثاني - الحركات', 'Week 2 Assignment - Vowel Marks', '550e8400-e29b-41d4-a716-446655440012', '550e8400-e29b-41d4-a716-446655440025', '550e8400-e29b-41d4-a716-446655440001', CURRENT_TIMESTAMP + INTERVAL '14 days', 100),
('550e8400-e29b-41d4-a716-446655440039', 'واجب التلاوة - سورة الفاتحة', 'Recitation Assignment - Al-Fatiha', '550e8400-e29b-41d4-a716-446655440012', '550e8400-e29b-41d4-a716-446655440026', '550e8400-e29b-41d4-a716-446655440002', CURRENT_TIMESTAMP + INTERVAL '5 days', 100);

-- =====================================================
-- INSERT SUBMISSIONS
-- =====================================================

INSERT INTO submissions (id, assignment_id, student_id, content, score, feedback, submitted_at) VALUES
('550e8400-e29b-41d4-a716-446655440040', '550e8400-e29b-41d4-a716-446655440037', '550e8400-e29b-41d4-a716-446655440014', 'تم إكمال الواجب بنجاح', 'Assignment completed successfully', 95, 'أداء ممتاز! احرص على التدرب أكثر على الحروف المتشابهة', 'Excellent performance! Practice more on similar letters', CURRENT_TIMESTAMP - INTERVAL '2 days'),
('550e8400-e29b-41d4-a716-446655440041', '550e8400-e29b-41d4-a716-446655440037', '550e8400-e29b-41d4-a716-446655440022', 'تم إكمال الواجب', 'Assignment completed', 88, 'أداء جيد، احرص على تحسين الخط', 'Good performance, work on improving handwriting', CURRENT_TIMESTAMP - INTERVAL '1 day');

-- =====================================================
-- INSERT STUDENT RATINGS
-- =====================================================

INSERT INTO student_ratings (id, student_id, teacher_id, stage_id, page_number, rating, notes) VALUES
('550e8400-e29b-41d4-a716-446655440042', '550e8400-e29b-41d4-a716-446655440014', '550e8400-e29b-41d4-a716-446655440012', '550e8400-e29b-41d4-a716-446655440001', 1, 'ممتاز', 'Excellent', 'أداء ممتاز في الصفحة الأولى', 'Excellent performance on first page'),
('550e8400-e29b-41d4-a716-446655440043', '550e8400-e29b-41d4-a716-446655440022', '550e8400-e29b-41d4-a716-446655440012', '550e8400-e29b-41d4-a716-446655440001', 15, 'جيد', 'Good', 'أداء جيد، يحتاج مزيد من التدرب', 'Good performance, needs more practice');

-- =====================================================
-- INSERT PROGRESS LOGS
-- =====================================================

INSERT INTO progress_logs (id, student_id, teacher_id, stage_id, page_number, rating, notes) VALUES
('550e8400-e29b-41d4-a716-446655440044', '550e8400-e29b-41d4-a716-446655440014', '550e8400-e29b-41d4-a716-446655440012', '550e8400-e29b-41d4-a716-446655440001', 1, 'ممتاز', 'Excellent', 'تم إكمال الصفحة الأولى بنجاح', 'First page completed successfully'),
('550e8400-e29b-41d4-a716-446655440045', '550e8400-e29b-41d4-a716-446655440022', '550e8400-e29b-41d4-a716-446655440012', '550e8400-e29b-41d4-a716-446655440001', 15, 'جيد', 'Good', 'تم إكمال الصفحة الخامسة عشرة', 'Fifteenth page completed');

-- =====================================================
-- INSERT STUDENT PROGRESS LOG
-- =====================================================

INSERT INTO student_progress_log (id, student_id, stage_id, page_number) VALUES
('550e8400-e29b-41d4-a716-446655440046', '550e8400-e29b-41d4-a716-446655440014', '550e8400-e29b-41d4-a716-446655440001', 1),
('550e8400-e29b-41d4-a716-446655440047', '550e8400-e29b-41d4-a716-446655440022', '550e8400-e29b-41d4-a716-446655440001', 15);

-- =====================================================
-- INSERT LESSONS
-- =====================================================

INSERT INTO lessons (id, title, content, teacher_id, stage_id, order_index) VALUES
('550e8400-e29b-41d4-a716-446655440048', 'الدرس الأول - مقدمة في اللغة العربية', 'Lesson 1 - Introduction to Arabic Language', 'مقدمة شاملة للغة العربية وأهميتها في فهم القرآن الكريم', 'Comprehensive introduction to Arabic language and its importance in understanding the Quran', '550e8400-e29b-41d4-a716-446655440012', '550e8400-e29b-41d4-a716-446655440001', 1),
('550e8400-e29b-41d4-a716-446655440049', 'الدرس الثاني - الحروف الهجائية', 'Lesson 2 - Arabic Alphabet', 'تعلم الحروف الهجائية وطريقة نطقها', 'Learning the Arabic alphabet and pronunciation', '550e8400-e29b-41d4-a716-446655440012', '550e8400-e29b-41d4-a716-446655440001', 2),
('550e8400-e29b-41d4-a716-446655440050', 'الدرس الثالث - الحركات', 'Lesson 3 - Vowel Marks', 'تعلم الحركات وأهميتها في النطق', 'Learning vowel marks and their importance in pronunciation', '550e8400-e29b-41d4-a716-446655440012', '550e8400-e29b-41d4-a716-446655440001', 3);

-- =====================================================
-- INSERT MATERIALS
-- =====================================================

INSERT INTO materials (id, title, description, file_type, file_size, teacher_id, stage_id) VALUES
('550e8400-e29b-41d4-a716-446655440051', 'ملف الحروف الهجائية', 'Arabic Alphabet File', 'ملف PDF يحتوي على الحروف الهجائية مع أمثلة', 'PDF file containing Arabic alphabet with examples', 'PDF', 1024000, '550e8400-e29b-41d4-a716-446655440012', '550e8400-e29b-41d4-a716-446655440001'),
('550e8400-e29b-41d4-a716-446655440052', 'ملف الحركات', 'Vowel Marks File', 'ملف PDF يحتوي على الحركات وأمثلة', 'PDF file containing vowel marks with examples', 'PDF', 512000, '550e8400-e29b-41d4-a716-446655440012', '550e8400-e29b-41d4-a716-446655440001');

-- =====================================================
-- INSERT MEETINGS
-- =====================================================

INSERT INTO meetings (id, title, description, teacher_id, group_id, meeting_url, scheduled_at, duration_minutes, status) VALUES
('550e8400-e29b-41d4-a716-446655440053', 'الاجتماع الأسبوعي الأول', 'First Weekly Meeting', 'اجتماع أسبوعي لمراجعة التقدم', 'Weekly meeting to review progress', '550e8400-e29b-41d4-a716-446655440012', '550e8400-e29b-41d4-a716-446655440025', 'https://meet.google.com/abc-defg-hij', CURRENT_TIMESTAMP + INTERVAL '2 days', 60, 'SCHEDULED'),
('550e8400-e29b-41d4-a716-446655440054', 'الاجتماع الأسبوعي الثاني', 'Second Weekly Meeting', 'اجتماع أسبوعي لمراجعة الواجبات', 'Weekly meeting to review assignments', '550e8400-e29b-41d4-a716-446655440012', '550e8400-e29b-41d4-a716-446655440025', 'https://meet.google.com/xyz-uvwq-rst', CURRENT_TIMESTAMP + INTERVAL '9 days', 60, 'SCHEDULED');

-- =====================================================
-- INSERT NOTIFICATIONS
-- =====================================================

INSERT INTO notifications (id, user_id, title, body) VALUES
('550e8400-e29b-41d4-a716-446655440055', '550e8400-e29b-41d4-a716-446655440013', 'مرحباً بك في المنصة', 'Welcome to the Platform', 'مرحباً بك في منصة التعلم الإسلامي! نتمنى لك رحلة تعليمية ممتعة', 'Welcome to the Islamic Learning Platform! We wish you an enjoyable learning journey'),
('550e8400-e29b-41d4-a716-446655440056', '550e8400-e29b-41d4-a716-446655440011', 'تم تسجيل طالب جديد', 'New Student Registered', 'تم تسجيل طالب جديد في مجموعتك', 'A new student has been registered in your group'),
('550e8400-e29b-41d4-a716-446655440057', '550e8400-e29b-41d4-a716-446655440013', 'تم إضافة واجب جديد', 'New Assignment Added', 'تم إضافة واجب جديد: واجب الأسبوع الأول', 'New assignment added: Week 1 Assignment');

-- =====================================================
-- INSERT ADMIN TOASTS
-- =====================================================

INSERT INTO admin_toasts (id, title, body, active) VALUES
('550e8400-e29b-41d4-a716-446655440058', 'منصة التعلم الإسلامي', 'Islamic Learning Platform', 'منصة تعليمية متخصصة في العلوم الإسلامية', 'Educational platform specialized in Islamic sciences', TRUE),
('550e8400-e29b-41d4-a716-446655440059', 'مرحباً بكم', 'Welcome', 'نتمنى لكم رحلة تعليمية ممتعة ومفيدة', 'We wish you an enjoyable and beneficial learning journey', TRUE);

-- =====================================================
-- INSERT QURAN SURAHS (First 10 surahs as example)
-- =====================================================

INSERT INTO quran_surahs (id, name_ar, name_en, total_ayahs, revelation_type, juz_start, page_start) VALUES
(1, 'الفاتحة', 'Al-Fatiha', 7, 'Meccan', 1, 1),
(2, 'البقرة', 'Al-Baqarah', 286, 'Medinan', 1, 2),
(3, 'آل عمران', 'Aal-Imran', 200, 'Medinan', 3, 50),
(4, 'النساء', 'An-Nisa', 176, 'Medinan', 4, 77),
(5, 'المائدة', 'Al-Ma\'idah', 120, 'Medinan', 6, 106),
(6, 'الأنعام', 'Al-An\'am', 165, 'Meccan', 7, 128),
(7, 'الأعراف', 'Al-A\'raf', 206, 'Meccan', 8, 151),
(8, 'الأنفال', 'Al-Anfal', 75, 'Medinan', 9, 177),
(9, 'التوبة', 'At-Tawbah', 129, 'Medinan', 10, 187),
(10, 'يونس', 'Yunus', 109, 'Meccan', 11, 208);

-- =====================================================
-- INSERT QURAN AYAHS (First few ayahs as example)
-- =====================================================

INSERT INTO quran_ayahs (id, surah_id, ayah_number, text_ar, text_en, juz, page) VALUES
('550e8400-e29b-41d4-a716-446655440060', 1, 1, 'بِسْمِ اللَّهِ الرَّحْمَٰنِ الرَّحِيمِ', 'In the name of Allah, the Entirely Merciful, the Especially Merciful', 1, 1),
('550e8400-e29b-41d4-a716-446655440061', 1, 2, 'الْحَمْدُ لِلَّهِ رَبِّ الْعَالَمِينَ', 'All praise is due to Allah, Lord of the worlds', 1, 1),
('550e8400-e29b-41d4-a716-446655440062', 1, 3, 'الرَّحْمَٰنِ الرَّحِيمِ', 'The Entirely Merciful, the Especially Merciful', 1, 1),
('550e8400-e29b-41d4-a716-446655440063', 1, 4, 'مَالِكِ يَوْمِ الدِّينِ', 'Sovereign of the Day of Recompense', 1, 1),
('550e8400-e29b-41d4-a716-446655440064', 1, 5, 'إِيَّاكَ نَعْبُدُ وَإِيَّاكَ نَسْتَعِينُ', 'It is You we worship and You we ask for help', 1, 1),
('550e8400-e29b-41d4-a716-446655440065', 1, 6, 'اهْدِنَا الصِّرَاطَ الْمُسْتَقِيمَ', 'Guide us to the straight path', 1, 1),
('550e8400-e29b-41d4-a716-446655440066', 1, 7, 'صِرَاطَ الَّذِينَ أَنْعَمْتَ عَلَيْهِمْ غَيْرِ الْمَغْضُوبِ عَلَيْهِمْ وَلَا الضَّالِّينَ', 'The path of those upon whom You have bestowed favor, not of those who have evoked Your anger or of those who are astray', 1, 1);
-- =====================================================
-- INSERT QURAN AUDIO (Sample audio files)
-- =====================================================

INSERT INTO quran_audio (id, surah_id, ayah_number, reciter, audio_url, duration_seconds) VALUES
('550e8400-e29b-41d4-a716-446655440067', 1, 1, 'مشاري العفاسي', 'Mishary Alafasy', 'https://audio.example.com/quran/1/1/mishary.mp3', 5),
('550e8400-e29b-41d4-a716-446655440068', 1, 2, 'مشاري العفاسي', 'Mishary Alafasy', 'https://audio.example.com/quran/1/2/mishary.mp3', 6),
('550e8400-e29b-41d4-a716-446655440069', 1, 3, 'مشاري العفاسي', 'Mishary Alafasy', 'https://audio.example.com/quran/1/3/mishary.mp3', 4);

-- =====================================================
-- INSERT COMPLAINTS (Sample)
-- =====================================================

INSERT INTO complaints (id, user_id, subject, body, status, priority) VALUES
('550e8400-e29b-41d4-a716-446655440070', '550e8400-e29b-41d4-a716-446655440013', 'مشكلة في تسجيل الدخول', 'Login Issue', 'أواجه مشكلة في تسجيل الدخول للمنصة', 'I am facing an issue logging into the platform', 'OPEN', 'MEDIUM');

-- =====================================================
-- INSERT COMPLAINT REPLY
-- =====================================================

INSERT INTO complaint_replies (id, complaint_id, user_id, body) VALUES
('550e8400-e29b-41d4-a716-446655440071', '550e8400-e29b-41d4-a716-446655440070', '550e8400-e29b-41d4-a716-446655440010', 'تم استلام شكواك وسيتم حلها قريباً', 'Your complaint has been received and will be resolved soon');

-- =====================================================
-- INSERT CERTIFICATE (Sample)
-- =====================================================

INSERT INTO certificates (id, student_id, stage_id, teacher_id, certificate_number) VALUES
('550e8400-e29b-41d4-a716-446655440072', '550e8400-e29b-41d4-a716-446655440014', '550e8400-e29b-41d4-a716-446655440001', '550e8400-e29b-41d4-a716-446655440012', 'CERT-2024-001');

-- =====================================================
-- INSERT MESSAGES (Sample)
-- =====================================================

INSERT INTO messages (id, sender_id, receiver_id, content) VALUES
('550e8400-e29b-41d4-a716-446655440073', '550e8400-e29b-41d4-a716-446655440011', '550e8400-e29b-41d4-a716-446655440013', 'مرحباً! كيف حالك في الدراسة؟', 'Hello! How are you doing with your studies?'),
('550e8400-e29b-41d4-a716-446655440074', '550e8400-e29b-41d4-a716-446655440013', '550e8400-e29b-41d4-a716-446655440011', 'أنا بخير، شكراً لك! الدراسة ممتعة', 'I am fine, thank you! The studies are enjoyable');

