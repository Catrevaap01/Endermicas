-- =====================================================
-- SISTEMA DE MONITORIZAÇÃO DE DOENÇAS ENDÉMICAS
-- Script de Criação e Popularização da Base de Dados
-- =====================================================
-- Instituto Superior Politécnico Independente
-- Disciplina: Programação Web
-- =====================================================

-- Configuração inicial
PRAGMA foreign_keys = ON;

-- =====================================================
-- TABELAS DO SISTEMA
-- =====================================================

-- Tabela de Utilizadores
CREATE TABLE IF NOT EXISTS users (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    name VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    email_verified_at TIMESTAMP NULL,
    password VARCHAR(255) NOT NULL,
    role ENUM('admin', 'health_professional', 'public') DEFAULT 'public',
    phone VARCHAR(20) NULL,
    institution VARCHAR(255) NULL,
    remember_token VARCHAR(100) NULL,
    created_at TIMESTAMP NULL,
    updated_at TIMESTAMP NULL
);

-- Tabela de Doenças
CREATE TABLE IF NOT EXISTS diseases (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(50) NOT NULL UNIQUE,
    description TEXT NULL,
    symptoms TEXT NULL,
    prevention TEXT NULL,
    treatment TEXT NULL,
    is_active BOOLEAN DEFAULT 1,
    created_at TIMESTAMP NULL,
    updated_at TIMESTAMP NULL
);

-- Tabela de Casos
CREATE TABLE IF NOT EXISTS cases (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    disease_id INTEGER NOT NULL,
    user_id INTEGER NOT NULL,
    patient_code VARCHAR(50) NOT NULL UNIQUE,
    patient_name VARCHAR(255) NOT NULL,
    patient_dob DATE NOT NULL,
    patient_id_number VARCHAR(50) NULL,
    patient_gender ENUM('M', 'F', 'O') NOT NULL,
    symptoms_reported TEXT NOT NULL,
    symptom_onset_date DATE NOT NULL,
    diagnosis_date DATE NOT NULL,
    status ENUM('suspected', 'confirmed', 'recovered', 'deceased') DEFAULT 'suspected',
    province VARCHAR(100) NOT NULL,
    municipality VARCHAR(100) NOT NULL,
    commune VARCHAR(100) NULL,
    latitude DECIMAL(10, 8) NULL,
    longitude DECIMAL(11, 8) NULL,
    notes TEXT NULL,
    created_at TIMESTAMP NULL,
    updated_at TIMESTAMP NULL,
    deleted_at TIMESTAMP NULL,
    FOREIGN KEY (disease_id) REFERENCES diseases(id) ON DELETE CASCADE,
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE
);

-- Tabela de Alertas
CREATE TABLE IF NOT EXISTS alerts (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    disease_id INTEGER NULL,
    title VARCHAR(255) NOT NULL,
    message TEXT NOT NULL,
    severity ENUM('low', 'medium', 'high', 'critical') DEFAULT 'medium',
    affected_area VARCHAR(255) NULL,
    is_active BOOLEAN DEFAULT 1,
    expires_at TIMESTAMP NULL,
    created_by INTEGER NOT NULL,
    created_at TIMESTAMP NULL,
    updated_at TIMESTAMP NULL,
    FOREIGN KEY (disease_id) REFERENCES diseases(id) ON DELETE SET NULL,
    FOREIGN KEY (created_by) REFERENCES users(id) ON DELETE CASCADE
);

-- Tabela de Conteúdo Educativo
CREATE TABLE IF NOT EXISTS educational_contents (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    disease_id INTEGER NULL,
    title VARCHAR(255) NOT NULL,
    slug VARCHAR(255) NOT NULL UNIQUE,
    content TEXT NOT NULL,
    type ENUM('article', 'faq', 'guide', 'video') DEFAULT 'article',
    image_url VARCHAR(500) NULL,
    is_published BOOLEAN DEFAULT 0,
    author_id INTEGER NOT NULL,
    created_at TIMESTAMP NULL,
    updated_at TIMESTAMP NULL,
    FOREIGN KEY (disease_id) REFERENCES diseases(id) ON DELETE SET NULL,
    FOREIGN KEY (author_id) REFERENCES users(id) ON DELETE CASCADE
);

-- Tabela de Histórico de Casos
CREATE TABLE IF NOT EXISTS case_histories (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    case_id INTEGER NOT NULL,
    user_id INTEGER NOT NULL,
    previous_status VARCHAR(50) NULL,
    new_status VARCHAR(50) NOT NULL,
    notes TEXT NULL,
    created_at TIMESTAMP NULL,
    updated_at TIMESTAMP NULL,
    FOREIGN KEY (case_id) REFERENCES cases(id) ON DELETE CASCADE,
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE
);

-- Tabela de Tokens de Acesso Pessoal (Sanctum)
CREATE TABLE IF NOT EXISTS personal_access_tokens (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    tokenable_type VARCHAR(255) NOT NULL,
    tokenable_id INTEGER NOT NULL,
    name VARCHAR(255) NOT NULL,
    token VARCHAR(64) NOT NULL UNIQUE,
    abilities TEXT NULL,
    last_used_at TIMESTAMP NULL,
    expires_at TIMESTAMP NULL,
    created_at TIMESTAMP NULL,
    updated_at TIMESTAMP NULL
);

-- =====================================================
-- ÍNDICES PARA PERFORMANCE
-- =====================================================

CREATE INDEX idx_cases_disease ON cases(disease_id);
CREATE INDEX idx_cases_user ON cases(user_id);
CREATE INDEX idx_cases_status ON cases(status);
CREATE INDEX idx_cases_province ON cases(province);
CREATE INDEX idx_cases_diagnosis_date ON cases(diagnosis_date);
CREATE INDEX idx_alerts_disease ON alerts(disease_id);
CREATE INDEX idx_alerts_severity ON alerts(severity);
CREATE INDEX idx_alerts_active ON alerts(is_active);

-- =====================================================
-- DADOS DE DEMONSTRAÇÃO
-- =====================================================

-- Utilizadores
INSERT INTO users (name, email, password, role, phone, institution, created_at, updated_at) VALUES
('Administrador', 'admin@sistema.ao', '$2y$12$..hashed..', 'admin', NULL, 'Ministério da Saúde', datetime('now'), datetime('now')),
('Dr. João Silva', 'joao.silva@hospital.ao', '$2y$12$..hashed..', 'health_professional', '+244 923 456 789', 'Hospital Geral de Luanda', datetime('now'), datetime('now')),
('Maria Santos', 'maria@email.ao', '$2y$12$..hashed..', 'public', NULL, NULL, datetime('now'), datetime('now'));

-- Doenças Endémicas
INSERT INTO diseases (name, code, description, symptoms, prevention, treatment, is_active, created_at, updated_at) VALUES
('Malária', 'B50', 'Doença infecciosa causada por parasitas do género Plasmodium, transmitida pela picada de mosquitos Anopheles infectados.', 'Febre alta, calafrios, suores, dor de cabeça, náuseas, vómitos, dores musculares', 'Uso de redes mosquiteiras, repelentes, eliminação de águas paradas, medicação profilática em áreas endémicas', 'Medicamentos antimaláricos como artemeter-lumefantrina ou artesunato', 1, datetime('now'), datetime('now')),
('Cólera', 'A00', 'Infecção intestinal aguda causada pela bactéria Vibrio cholerae, caracterizada por diarreia severa.', 'Diarreia aquosa severa, vómitos, desidratação rápida, cãibras musculares', 'Água potável tratada, higiene das mãos, saneamento adequado, vacinação', 'Reidratação oral ou intravenosa, antibióticos em casos severos', 1, datetime('now'), datetime('now')),
('Febre Amarela', 'A95', 'Doença viral aguda transmitida por mosquitos, que pode causar febre, icterícia e hemorragias.', 'Febre, dor de cabeça, icterícia, dores musculares, náuseas, fadiga', 'Vacinação, controlo de mosquitos, uso de repelentes', 'Tratamento de suporte, não há tratamento específico antiviral', 1, datetime('now'), datetime('now')),
('Dengue', 'A90', 'Doença viral transmitida pelo mosquito Aedes aegypti.', 'Febre alta, dor de cabeça intensa, dor atrás dos olhos, dores articulares e musculares, erupção cutânea', 'Eliminação de criadouros de mosquitos, uso de repelentes, telas nas janelas', 'Hidratação, repouso, analgésicos (evitar aspirina)', 1, datetime('now'), datetime('now')),
('Tuberculose', 'A15', 'Doença infecciosa causada pelo Mycobacterium tuberculosis, que afecta principalmente os pulmões.', 'Tosse persistente por mais de 2 semanas, expectoração com sangue, febre, sudorese nocturna, perda de peso', 'Vacinação BCG, ventilação adequada, diagnóstico e tratamento precoces', 'Antibióticos específicos durante 6 meses (rifampicina, isoniazida, pirazinamida, etambutol)', 1, datetime('now'), datetime('now'));

-- Alertas de Exemplo
INSERT INTO alerts (disease_id, title, message, severity, affected_area, is_active, created_by, created_at, updated_at) VALUES
(1, 'Surto de Malária em Luanda', 'Aumento significativo de casos de malária na província de Luanda. Recomenda-se uso de redes mosquiteiras e eliminação de águas paradas.', 'high', 'Luanda', 1, 1, datetime('now'), datetime('now')),
(2, 'Alerta de Cólera em Benguela', 'Casos de cólera detectados em Benguela. Recomenda-se consumo apenas de água tratada e higiene rigorosa.', 'critical', 'Benguela', 1, 1, datetime('now'), datetime('now'));

-- Conteúdo Educativo
INSERT INTO educational_contents (disease_id, title, slug, content, type, is_published, author_id, created_at, updated_at) VALUES
(1, 'Como Prevenir a Malária', 'como-prevenir-malaria', '# Prevenção da Malária

## Medidas Essenciais

1. **Use redes mosquiteiras** tratadas com insecticida enquanto dorme
2. **Aplique repelente** nas áreas expostas da pele
3. **Elimine águas paradas** onde os mosquitos podem reproduzir-se
4. **Vista roupas de manga comprida** ao anoitecer
5. **Mantenha portas e janelas fechadas** ou com telas

## Sintomas de Alerta

Se apresentar febre, calafrios ou dores de cabeça, procure imediatamente um centro de saúde.', 'guide', 1, 1, datetime('now'), datetime('now')),
(2, 'Cólera: Perguntas Frequentes', 'colera-perguntas-frequentes', '# Perguntas Frequentes sobre Cólera

## O que é a Cólera?
A cólera é uma infecção intestinal aguda causada pela bactéria Vibrio cholerae.

## Como se transmite?
Através de água ou alimentos contaminados com fezes de pessoa infectada.

## Quais são os sintomas?
Diarreia aquosa severa, vómitos e desidratação rápida.

## Como prevenir?
- Beba apenas água tratada ou fervida
- Lave as mãos frequentemente com sabão
- Cozinhe bem os alimentos', 'faq', 1, 1, datetime('now'), datetime('now'));

-- Casos de Exemplo
INSERT INTO cases (disease_id, user_id, patient_code, patient_name, patient_dob, patient_id_number, patient_gender, symptoms_reported, symptom_onset_date, diagnosis_date, status, province, municipality, latitude, longitude, created_at, updated_at) VALUES
(1, 2, 'CASE-A1B2C3D4', 'António Manuel', '1985-03-15', '001234567LA001', 'M', 'Febre alta, calafrios, dores de cabeça severas', '2026-01-20', '2026-01-22', 'confirmed', 'Luanda', 'Viana', -8.9147, 13.2302, datetime('now'), datetime('now')),
(1, 2, 'CASE-E5F6G7H8', 'Maria Fernanda', '1990-07-22', '002345678LA002', 'F', 'Calafrios, sudorese nocturna, fadiga', '2026-01-18', '2026-01-21', 'recovered', 'Luanda', 'Cacuaco', -8.7833, 13.3667, datetime('now'), datetime('now')),
(2, 2, 'CASE-I9J0K1L2', 'Pedro Santos', '1978-11-08', '003456789BE003', 'M', 'Diarreia severa, vómitos, desidratação', '2026-01-19', '2026-01-20', 'suspected', 'Benguela', 'Lobito', -12.3644, 13.5478, datetime('now'), datetime('now'));

-- =====================================================
-- FIM DO SCRIPT
-- =====================================================
