# Manual Técnico
## Sistema de Monitorização de Doenças Endémicas

**Versão:** 1.0  
**Data:** Janeiro 2026  
**Instituto Superior Politécnico Independente**

---

## 1. Visão Geral da Arquitectura

### 1.1 Stack Tecnológica

| Componente | Tecnologia |
|------------|------------|
| **Backend** | Laravel 11 (PHP 8.2+) |
| **Frontend** | React 18 + TypeScript + Vite |
| **Base de Dados** | SQLite / MySQL / PostgreSQL |
| **Autenticação** | Laravel Sanctum (Token-based) |
| **Estilos** | TailwindCSS |
| **Mapas** | Leaflet / OpenStreetMap |
| **Relatórios** | DomPDF (PDF) + Export CSV |
| **QR Code** | Simple-QRCode |

### 1.2 Arquitectura do Sistema

```
┌─────────────────────────────────────────────────────────────┐
│                        FRONTEND                              │
│  React + TypeScript + TailwindCSS + React Router            │
│  ┌─────────┐ ┌─────────┐ ┌─────────┐ ┌─────────┐           │
│  │ Landing │ │Dashboard│ │  Cases  │ │ Reports │           │
│  └─────────┘ └─────────┘ └─────────┘ └─────────┘           │
└──────────────────────┬──────────────────────────────────────┘
                       │ HTTP/REST (JSON)
                       ▼
┌─────────────────────────────────────────────────────────────┐
│                        BACKEND (API)                        │
│  Laravel 11 + PHP 8.2 + Sanctum                            │
│  ┌──────────┐ ┌──────────┐ ┌──────────┐ ┌──────────┐      │
│  │   Auth   │ │  Cases   │ │  Stats   │ │ Reports  │      │
│  │Controller│ │Controller│ │Controller│ │Controller│      │
│  └──────────┘ └──────────┘ └──────────┘ └──────────┘      │
└──────────────────────┬──────────────────────────────────────┘
                       │ Eloquent ORM
                       ▼
┌─────────────────────────────────────────────────────────────┐
│                      BASE DE DADOS                          │
│  SQLite / MySQL / PostgreSQL                                │
│  ┌────────┐ ┌────────┐ ┌────────┐ ┌────────┐ ┌────────┐   │
│  │ users  │ │diseases│ │ cases  │ │ alerts │ │content │   │
│  └────────┘ └────────┘ └────────┘ └────────┘ └────────┘   │
└─────────────────────────────────────────────────────────────┘
```

---

## 2. Estrutura de Directórios

### 2.1 Backend (Laravel)
```
app/
├── app/
│   ├── Http/Controllers/      # Controladores da API
│   │   ├── AuthController.php
│   │   ├── CaseController.php
│   │   ├── DiseaseController.php
│   │   ├── AlertController.php
│   │   ├── StatsController.php
│   │   └── ReportController.php
│   ├── Models/                # Modelos Eloquent
│   │   ├── User.php
│   │   ├── Disease.php
│   │   ├── DiseaseCase.php
│   │   ├── Alert.php
│   │   └── EducationalContent.php
│   └── Middleware/            # Middlewares
├── database/
│   ├── migrations/            # Scripts de criação de tabelas
│   └── seeders/               # Dados de demonstração
├── routes/
│   └── api.php               # Rotas da API REST
└── config/                    # Configurações
```

### 2.2 Frontend (React)
```
frontend/
├── src/
│   ├── pages/
│   │   ├── public/           # Páginas públicas
│   │   │   ├── Landing.tsx
│   │   │   ├── PublicAlerts.tsx
│   │   │   └── EducationalContent.tsx
│   │   ├── auth/             # Login/Registo
│   │   │   ├── Login.tsx
│   │   │   └── Register.tsx
│   │   └── admin/            # Dashboard
│   │       ├── DashboardHome.tsx
│   │       ├── CaseList.tsx
│   │       ├── CaseForm.tsx
│   │       ├── CaseDetails.tsx
│   │       ├── MapView.tsx
│   │       ├── Reports.tsx
│   │       └── AlertsDashboard.tsx
│   ├── services/             # Serviços de API
│   │   ├── api.ts            # Configuração Axios
│   │   ├── authService.ts
│   │   ├── caseService.ts
│   │   ├── statsService.ts
│   │   └── reportService.ts
│   ├── store/                # Estado global
│   │   └── authStore.ts      # Zustand store
│   └── types/                # Definições TypeScript
└── package.json
```

---

## 3. Base de Dados

### 3.1 Diagrama ERD

```
┌──────────────┐       ┌──────────────┐       ┌──────────────┐
│    users     │       │   diseases   │       │    cases     │
├──────────────┤       ├──────────────┤       ├──────────────┤
│ id (PK)      │       │ id (PK)      │       │ id (PK)      │
│ name         │       │ name         │       │ disease_id   │──┐
│ email        │       │ code         │       │ user_id      │──┼──┐
│ password     │       │ description  │       │ patient_code │  │  │
│ role         │       │ symptoms     │       │ patient_name │  │  │
│ phone        │       │ prevention   │       │ patient_dob  │  │  │
│ institution  │       │ treatment    │       │ patient_gender│ │  │
└──────────────┘       │ is_active    │       │ status       │  │  │
       │               └──────────────┘       │ province     │  │  │
       │                      │               │ municipality │  │  │
       │                      │               │ latitude     │  │  │
       │                      │               │ longitude    │  │  │
       │                      │               └──────────────┘  │  │
       │                      │                      │          │  │
       │                      └──────────────────────┘          │  │
       │                                                        │  │
       └────────────────────────────────────────────────────────┘  │
                                                                   │
┌──────────────┐       ┌──────────────────┐       ┌───────────────┐
│    alerts    │       │   case_histories │       │  educational  │
├──────────────┤       ├──────────────────┤       │   _contents   │
│ id (PK)      │       │ id (PK)          │       ├───────────────┤
│ disease_id   │       │ case_id (FK)     │       │ id (PK)       │
│ title        │       │ user_id (FK)     │       │ disease_id    │
│ message      │       │ previous_status  │       │ title         │
│ severity     │       │ new_status       │       │ slug          │
│ affected_area│       │ notes            │       │ content       │
│ is_active    │       └──────────────────┘       │ type          │
│ created_by   │                                   │ is_published  │
└──────────────┘                                   │ author_id     │
                                                   └───────────────┘
```

### 3.2 Tabelas Principais

| Tabela | Descrição |
|--------|-----------|
| `users` | Utilizadores do sistema (admin, profissionais, público) |
| `diseases` | Catálogo de doenças endémicas monitorizadas |
| `cases` | Registo de casos individuais |
| `alerts` | Alertas de saúde pública |
| `case_histories` | Histórico de alterações de status |
| `educational_contents` | Conteúdo informativo/educativo |

---

## 4. API REST

### 4.1 Autenticação
A API utiliza **Laravel Sanctum** com tokens Bearer.

| Endpoint | Método | Descrição |
|----------|--------|-----------|
| `/api/auth/register` | POST | Registo de utilizador |
| `/api/auth/login` | POST | Autenticação |
| `/api/auth/logout` | POST | Terminar sessão |
| `/api/auth/me` | GET | Dados do utilizador actual |

### 4.2 Endpoints Principais

| Endpoint | Método | Permissão | Descrição |
|----------|--------|-----------|-----------|
| `/api/cases` | GET | auth | Listar casos |
| `/api/cases` | POST | auth | Criar caso |
| `/api/cases/{id}` | GET | auth | Detalhes do caso |
| `/api/cases/{id}` | PUT | auth | Actualizar caso |
| `/api/stats/dashboard` | GET | auth | Estatísticas gerais |
| `/api/stats/geographic` | GET | auth | Dados para mapa |
| `/api/reports/cases/pdf` | GET | auth | Exportar PDF |
| `/api/reports/cases/csv` | GET | auth | Exportar CSV |

> **Documentação completa:** Ver `app/docs/API.md`

---

## 5. Instalação e Configuração

### 5.1 Requisitos
- PHP 8.2+
- Composer 2.x
- Node.js 18+ e npm
- SQLite/MySQL/PostgreSQL

### 5.2 Backend
```bash
cd app

# Instalar dependências
composer install

# Copiar configuração
cp .env.example .env

# Gerar chave da aplicação
php artisan key:generate

# Executar migrations
php artisan migrate

# Popular com dados de demonstração
php artisan db:seed

# Iniciar servidor
php artisan serve
```

### 5.3 Frontend
```bash
cd frontend

# Instalar dependências
npm install

# Iniciar servidor de desenvolvimento
npm run dev
```

### 5.4 Variáveis de Ambiente (.env)
```env
# Base de Dados
DB_CONNECTION=sqlite
DB_DATABASE=/path/to/database.sqlite

# Aplicação
APP_URL=http://localhost:8000
FRONTEND_URL=http://localhost:5173

# Sanctum
SANCTUM_STATEFUL_DOMAINS=localhost:5173
```

---

## 6. Segurança

### 6.1 Autenticação
- Tokens com expiração de 60 minutos
- Refresh tokens com validade de 30 dias
- Rate limiting: 10 requests/minuto em auth

### 6.2 Autorização (Roles)
| Role | Permissões |
|------|------------|
| `admin` | Acesso total |
| `health_professional` | Gestão de casos, visualização de dados |
| `public` | Apenas conteúdo público |

### 6.3 Protecção de Dados
- Números de BI são mascarados na API (`****0001`)
- Soft deletes para preservar integridade
- Validação de inputs com Form Requests

---

## 7. Testes

### 7.1 Backend
```bash
cd app
php artisan test
```

### 7.2 Frontend
```bash
cd frontend
npm run test
```

---

## 8. Deploy

### 8.1 Produção
```bash
# Backend
composer install --optimize-autoloader --no-dev
php artisan config:cache
php artisan route:cache
php artisan view:cache

# Frontend
npm run build
```

### 8.2 Estrutura de Deploy
```
production/
├── api/          # Laravel (Nginx + PHP-FPM)
├── public/       # Frontend build estático
└── database/     # SQLite ou conexão MySQL
```

---

*© 2026 - Instituto Superior Politécnico Independente*
