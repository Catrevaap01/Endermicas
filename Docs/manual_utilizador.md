# Manual do Utilizador
## Sistema de Monitorização de Doenças Endémicas

**Versão:** 1.0  
**Data:** Janeiro 2026  
**Instituto Superior Politécnico Independente**

---

## 1. Introdução

O Sistema de Monitorização de Doenças Endémicas é uma plataforma web que permite:
- Registo e acompanhamento de casos de doenças
- Visualização de dados em mapas e dashboards
- Geração de relatórios estatísticos
- Acesso a conteúdo educativo sobre prevenção

---

## 2. Acesso ao Sistema

### 2.1 Página Inicial
Aceda ao sistema através do navegador em: `http://localhost:5173`

A página inicial apresenta:
- Informações sobre doenças endémicas
- Alertas activos na região
- Conteúdo educativo para a população
- Botões para Login/Registo

### 2.2 Tipos de Utilizadores

| Tipo | Acesso |
|------|--------|
| **Público** | Consulta de alertas e conteúdo educativo |
| **Profissional de Saúde** | Registo e gestão de casos |
| **Administrador** | Controlo total do sistema |

### 2.3 Registo de Conta

1. Clique em **"Registar"** no menu
2. Preencha os campos obrigatórios:
   - Nome completo
   - Email
   - Password (mínimo 8 caracteres)
   - Instituição (para profissionais de saúde)
3. Clique **"Criar Conta"**

### 2.4 Login

1. Clique em **"Entrar"**
2. Introduza email e password
3. Clique **"Entrar"**

---

## 3. Portal Público

### 3.1 Alertas
- Aceda a `/alerts` para ver alertas activos
- Os alertas são classificados por severidade:
  - 🔴 **Crítico** - Acção imediata necessária
  - 🟠 **Alto** - Situação preocupante
  - 🟡 **Médio** - Monitorização recomendada
  - 🟢 **Baixo** - Informativo

### 3.2 Conteúdo Educativo
- Aceda a `/content` para consultar guias e artigos
- Informações sobre sintomas, prevenção e tratamento
- Organizado por tipo de doença

### 3.3 Verificação de Caso
- Utilize o QR Code na ficha do paciente
- Aceda a `/verify/{código}` para validar informações

---

## 4. Dashboard (Profissionais de Saúde)

### 4.1 Página Principal
O dashboard apresenta:
- Total de casos por status
- Gráfico de evolução temporal
- Mapa de calor com distribuição geográfica
- Alertas activos

### 4.2 Gestão de Casos

#### Listar Casos
- Aceda a **Dashboard > Casos**
- Use os filtros para pesquisar:
  - Por doença
  - Por província
  - Por status
  - Por data

#### Registar Novo Caso
1. Clique em **"Novo Caso"**
2. Preencha o formulário:
   - **Dados do Paciente**: Nome, data de nascimento, género, BI
   - **Dados Clínicos**: Doença, sintomas, data de diagnóstico
   - **Localização**: Província, município, coordenadas GPS
3. Clique **"Guardar"**

#### Ver Detalhes do Caso
- Clique no caso para ver ficha completa
- Visualize histórico de alterações
- Gere QR Code para validação

#### Actualizar Status
1. Abra os detalhes do caso
2. Seleccione novo status:
   - Suspeito → Confirmado → Recuperado/Falecido
3. Adicione notas (opcional)
4. Clique **"Actualizar"**

### 4.3 Mapa Geográfico
- Aceda a **Dashboard > Mapa**
- Visualize a distribuição de casos
- Filtre por doença ou status
- Clique nos marcadores para ver detalhes

### 4.4 Relatórios

#### Gerar Relatório PDF
1. Aceda a **Dashboard > Relatórios**
2. Configure os filtros desejados
3. Clique **"Exportar PDF"**

#### Exportar para CSV
1. Aceda a **Dashboard > Relatórios**
2. Configure os filtros desejados
3. Clique **"Exportar CSV"**

#### Ficha do Paciente
1. Abra os detalhes do caso
2. Clique **"Gerar Ficha PDF"**
3. A ficha inclui QR Code para validação

---

## 5. Administração

### 5.1 Gestão de Doenças
- Aceda a **Dashboard > Doenças**
- Adicione novas doenças ao sistema
- Edite informações de prevenção e tratamento

### 5.2 Gestão de Alertas
- Aceda a **Dashboard > Alertas**
- Crie alertas para a população
- Configure severidade e área afectada
- Defina data de expiração

### 5.3 Gestão de Conteúdo
- Aceda a **Dashboard > Conteúdo**
- Crie artigos e guias educativos
- Publique ou despublique conteúdo

### 5.4 Gestão de Utilizadores
- Aceda a **Dashboard > Utilizadores**
- Visualize todos os utilizadores registados
- Altere roles e permissões
- Desactive contas se necessário

---

## 6. Suporte

### Problemas Frequentes

| Problema | Solução |
|----------|---------|
| Não consigo fazer login | Verifique email e password. Use "Recuperar Password" |
| Página não carrega | Verifique a ligação à internet. Limpe cache do navegador |
| Erro ao registar caso | Verifique se todos os campos obrigatórios estão preenchidos |
| Mapa não aparece | Verifique se JavaScript está activado no navegador |

### Contacto
- **Email:** suporte@sistema.ao
- **Telefone:** +244 XXX XXX XXX

---

*© 2026 - Instituto Superior Politécnico Independente*
