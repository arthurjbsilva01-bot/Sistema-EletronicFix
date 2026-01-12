# EletronicFix ERP

Sistema de Gestão ERP para assistência técnica, desenvolvido com Next.js 14, Supabase e Tailwind CSS.

## 🚀 Início Rápido

### 1. Configurar Variáveis de Ambiente

Copie o arquivo `env.example` para `.env.local`:

```bash
cp env.example .env.local
```

Preencha as variáveis no `.env.local`:

```env
NEXT_PUBLIC_SUPABASE_URL=sua_url_do_supabase
NEXT_PUBLIC_SUPABASE_ANON_KEY=sua_anon_key
SUPABASE_SERVICE_ROLE_KEY=sua_service_role_key
```

**Onde encontrar as chaves:**
1. Acesse seu projeto no [Supabase Dashboard](https://supabase.com/dashboard)
2. Vá em **Settings > API**
3. Copie a **URL** e a **anon public key** para `NEXT_PUBLIC_*`
4. Copie a **service_role key** para `SUPABASE_SERVICE_ROLE_KEY`

### 2. Configurar RLS no Supabase

Execute o script SQL no Supabase SQL Editor:

1. Acesse seu projeto no Supabase Dashboard
2. Vá em **SQL Editor**
3. Cole o conteúdo de `supabase_rls_policies.sql`
4. Execute o script

### 3. Instalar Dependências e Rodar

```bash
npm install
npm run dev
```

Acesse: **http://localhost:3000**

## 📁 Estrutura do Projeto

```
src/
├── app/
│   ├── (dashboard)/     # Páginas protegidas
│   │   ├── clientes/    # Gestão de clientes
│   │   ├── os/          # Ordens de serviço
│   │   ├── produtos/    # Estoque/produtos
│   │   └── financeiro/  # Movimentações financeiras
│   ├── api/             # API Routes protegidas
│   ├── auth/            # Callbacks de autenticação
│   └── login/           # Página de login
├── components/
│   └── layout/          # Sidebar e componentes de layout
├── lib/
│   └── supabase/        # Clientes Supabase (browser e server)
└── types/               # Definições TypeScript
```

## 🔒 Segurança

- ✅ Chave Supabase em variáveis de ambiente
- ✅ Autenticação via Supabase Auth
- ✅ API Routes protegidas (verificam usuário autenticado)
- ✅ Row Level Security (RLS) habilitado no banco
- ✅ Middleware protege todas as rotas

## 🛠️ Tecnologias

- **Next.js 14** - App Router
- **TypeScript** - Tipagem estática
- **Tailwind CSS** - Estilização
- **Supabase** - Backend (Auth + Database)
- **Lucide React** - Ícones

## 📝 Licença

Projeto privado - EletronicFix © 2026
