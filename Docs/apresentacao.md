# Apresentação do Projeto
## Sistema de Monitorização de Doenças Endémicas

**Instituto Superior Politécnico Independente**  
**Disciplina:** Programação Web  
**Docente:** Eng. Manuel Figueiredo  
**Data:** Janeiro 2026

---

## 1. Contexto e Motivação

### O Problema
As doenças endémicas como **Malária**, **Cólera** e **Dengue** representam um desafio significativo para a saúde pública em Angola, especialmente em regiões com recursos limitados.

### A Solução
Um **sistema web** que centraliza o registo, monitorização e análise de casos, apoiando profissionais de saúde e autoridades na tomada de decisões.

---

## 2. Objectivos

### Geral
Desenvolver um sistema web completo para monitorização, análise e resposta a doenças endémicas.

### Específicos
- ✅ Registo de casos com georreferenciação
- ✅ Dashboard com estatísticas em tempo real
- ✅ Mapas de calor para visualização de surtos
- ✅ Sistema de alertas para população
- ✅ Geração de relatórios PDF/CSV
- ✅ Módulo educativo para prevenção
- ✅ Ficha do paciente com QR Code

---

## 3. Tecnologias Utilizadas

| Componente | Tecnologia |
|------------|------------|
| **Frontend** | React 18 + TypeScript + Vite |
| **Backend** | Laravel 11 (PHP 8.2) |
| **Base de Dados** | SQLite |
| **Autenticação** | Laravel Sanctum |
| **Estilos** | TailwindCSS |
| **Mapas** | Leaflet + OpenStreetMap |
| **Relatórios** | DomPDF + CSV Export |
| **Controlo Versão** | Git + GitHub |

---

## 4. Arquitectura do Sistema

```
┌─────────────────────────────────────────────┐
│              FRONTEND (React)               │
│  • Portal Público (Alertas, Educação)       │
│  • Dashboard Profissional                   │
│  • Gestão de Casos e Relatórios             │
└─────────────────────┬───────────────────────┘
                      │ API REST (JSON)
                      ▼
┌─────────────────────────────────────────────┐
│              BACKEND (Laravel)              │
│  • Autenticação Sanctum                     │
│  • Controllers CRUD                         │
│  • Geração de Relatórios                    │
└─────────────────────┬───────────────────────┘
                      ▼
┌─────────────────────────────────────────────┐
│            BASE DE DADOS (SQLite)           │
│  users │ diseases │ cases │ alerts │ ...    │
└─────────────────────────────────────────────┘
```

---

## 5. Funcionalidades Implementadas

### 5.1 Portal Público
| Funcionalidade | Descrição |
|----------------|-----------|
| **Landing Page** | Apresentação do sistema e estatísticas gerais |
| **Alertas** | Listagem de alertas activos por severidade |
| **Conteúdo Educativo** | Guias de prevenção por doença |
| **Verificação QR** | Validação de fichas de pacientes |

### 5.2 Dashboard Profissional
| Funcionalidade | Descrição |
|----------------|-----------|
| **Dashboard Home** | KPIs, gráficos de evolução, mapa de casos |
| **Gestão de Casos** | CRUD completo com filtros avançados |
| **Mapa Geográfico** | Visualização espacial dos surtos |
| **Relatórios** | Exportação PDF e CSV |
| **Ficha do Paciente** | PDF com QR Code de validação |

### 5.3 Administração
| Funcionalidade | Descrição |
|----------------|-----------|
| **Gestão de Doenças** | Catálogo de doenças monitorizadas |
| **Gestão de Alertas** | Criação e gestão de alertas |
| **Gestão de Conteúdo** | Publicação de material educativo |
| **Gestão de Utilizadores** | Roles e permissões |

---

## 6. Base de Dados

### Diagrama Simplificado
```
users ──┬── cases ──── diseases
        │      │
        │      └── case_histories
        │
        ├── alerts
        │
        └── educational_contents
```

### Tabelas Criadas
- **users** - Utilizadores (admin, profissional, público)
- **diseases** - Doenças endémicas (Malária, Cólera, etc.)
- **cases** - Casos registados com dados do paciente
- **alerts** - Alertas de saúde pública
- **case_histories** - Histórico de alterações de status
- **educational_contents** - Conteúdo educativo

---

## 7. Segurança

| Aspecto | Implementação |
|---------|---------------|
| **Autenticação** | Tokens Bearer com Sanctum |
| **Autorização** | 3 níveis de acesso (roles) |
| **Dados Sensíveis** | BI mascarado (****XXXX) |
| **Rate Limiting** | Protecção contra ataques |
| **Validação** | Form Requests no backend |

---

## 8. Demonstração

### Credenciais de Teste

| Utilizador | Email | Password | Role |
|------------|-------|----------|------|
| Admin | admin@sistema.ao | password123 | Administrador |
| Médico | joao.silva@hospital.ao | password123 | Profissional |
| Público | maria@email.ao | password123 | Público |

### URLs do Sistema
- **Frontend:** http://localhost:5173
- **API:** http://localhost:8000/api
- **GitHub:** [Link do repositório]

---

## 9. Entregáveis

| Entregável | Status | Ficheiro |
|------------|--------|----------|
| Código-fonte | ✅ | `app/` + `frontend/` |
| Scripts BD | ✅ | `Docs/database_schema.sql` |
| Manual Utilizador | ✅ | `Docs/manual_utilizador.md` |
| Manual Técnico | ✅ | `Docs/manual_tecnico.md` |
| Apresentação | ✅ | `Docs/apresentacao.md` |
| Documentação API | ✅ | `app/docs/API.md` |

---

## 10. Conclusão

### Objectivos Alcançados
- Sistema funcional de ponta a ponta
- Interface moderna e responsiva
- API REST documentada e segura
- Relatórios em múltiplos formatos
- Documentação completa

### Próximos Passos (Futuro)
- Integração com SMS para alertas
- App mobile (React Native)
- Integração com sistemas nacionais de saúde
- Machine Learning para previsão de surtos

---

## 11. Equipa

| Nome | Função |
|------|--------|
| [Nome 1] | Backend + Base de Dados |
| [Nome 2] | Frontend + UI/UX |
| [Nome 3] | Documentação + Testes |

---

**Obrigado pela atenção!**

*Perguntas?*

---

*© 2026 - Instituto Superior Politécnico Independente*
