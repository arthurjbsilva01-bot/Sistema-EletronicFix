-- =============================================================================
-- EletronicFix ERP - Row Level Security (RLS) com Isolamento por Usuário
-- =============================================================================
-- Execute este script no Supabase SQL Editor
-- IMPORTANTE: Adiciona coluna user_id e configura políticas RLS
-- =============================================================================

-- =============================================================================
-- PASSO 1: ADICIONAR COLUNA user_id NAS TABELAS PRINCIPAIS
-- =============================================================================

-- Adicionar user_id na tabela clientes
ALTER TABLE clientes 
ADD COLUMN IF NOT EXISTS user_id UUID REFERENCES auth.users(id) ON DELETE CASCADE;

-- Adicionar user_id na tabela ordens_servico
ALTER TABLE ordens_servico 
ADD COLUMN IF NOT EXISTS user_id UUID REFERENCES auth.users(id) ON DELETE CASCADE;

-- Adicionar user_id na tabela produtos
ALTER TABLE produtos 
ADD COLUMN IF NOT EXISTS user_id UUID REFERENCES auth.users(id) ON DELETE CASCADE;

-- Adicionar user_id na tabela financeiro_lancamentos
ALTER TABLE financeiro_lancamentos 
ADD COLUMN IF NOT EXISTS user_id UUID REFERENCES auth.users(id) ON DELETE CASCADE;

-- Adicionar user_id na tabela categorias
ALTER TABLE categorias 
ADD COLUMN IF NOT EXISTS user_id UUID REFERENCES auth.users(id) ON DELETE CASCADE;

-- Adicionar user_id na tabela fornecedores
ALTER TABLE fornecedores 
ADD COLUMN IF NOT EXISTS user_id UUID REFERENCES auth.users(id) ON DELETE CASCADE;

-- Adicionar user_id na tabela vendas
ALTER TABLE vendas 
ADD COLUMN IF NOT EXISTS user_id UUID REFERENCES auth.users(id) ON DELETE CASCADE;

-- Adicionar user_id na tabela compras
ALTER TABLE compras 
ADD COLUMN IF NOT EXISTS user_id UUID REFERENCES auth.users(id) ON DELETE CASCADE;

-- =============================================================================
-- PASSO 2: CRIAR ÍNDICES PARA PERFORMANCE
-- =============================================================================

CREATE INDEX IF NOT EXISTS idx_clientes_user_id ON clientes(user_id);
CREATE INDEX IF NOT EXISTS idx_ordens_servico_user_id ON ordens_servico(user_id);
CREATE INDEX IF NOT EXISTS idx_produtos_user_id ON produtos(user_id);
CREATE INDEX IF NOT EXISTS idx_financeiro_lancamentos_user_id ON financeiro_lancamentos(user_id);
CREATE INDEX IF NOT EXISTS idx_categorias_user_id ON categorias(user_id);
CREATE INDEX IF NOT EXISTS idx_fornecedores_user_id ON fornecedores(user_id);
CREATE INDEX IF NOT EXISTS idx_vendas_user_id ON vendas(user_id);
CREATE INDEX IF NOT EXISTS idx_compras_user_id ON compras(user_id);

-- =============================================================================
-- PASSO 3: REMOVER POLÍTICAS ANTIGAS (se existirem)
-- =============================================================================

-- Clientes
DROP POLICY IF EXISTS "clientes_select_own" ON clientes;
DROP POLICY IF EXISTS "clientes_insert_own" ON clientes;
DROP POLICY IF EXISTS "clientes_update_own" ON clientes;
DROP POLICY IF EXISTS "clientes_delete_own" ON clientes;

-- Ordens de Serviço
DROP POLICY IF EXISTS "os_select_own" ON ordens_servico;
DROP POLICY IF EXISTS "os_insert_own" ON ordens_servico;
DROP POLICY IF EXISTS "os_update_own" ON ordens_servico;
DROP POLICY IF EXISTS "os_delete_own" ON ordens_servico;

-- Produtos
DROP POLICY IF EXISTS "produtos_select_own" ON produtos;
DROP POLICY IF EXISTS "produtos_insert_own" ON produtos;
DROP POLICY IF EXISTS "produtos_update_own" ON produtos;
DROP POLICY IF EXISTS "produtos_delete_own" ON produtos;

-- Financeiro Lançamentos
DROP POLICY IF EXISTS "financeiro_select_own" ON financeiro_lancamentos;
DROP POLICY IF EXISTS "financeiro_insert_own" ON financeiro_lancamentos;
DROP POLICY IF EXISTS "financeiro_update_own" ON financeiro_lancamentos;
DROP POLICY IF EXISTS "financeiro_delete_own" ON financeiro_lancamentos;

-- Categorias
DROP POLICY IF EXISTS "categorias_select_own" ON categorias;
DROP POLICY IF EXISTS "categorias_insert_own" ON categorias;
DROP POLICY IF EXISTS "categorias_update_own" ON categorias;
DROP POLICY IF EXISTS "categorias_delete_own" ON categorias;

-- =============================================================================
-- PASSO 4: CRIAR POLÍTICAS RLS COM auth.uid()
-- =============================================================================

-- CLIENTES
CREATE POLICY "clientes_select_own" ON clientes
    FOR SELECT TO authenticated
    USING (user_id = auth.uid());

CREATE POLICY "clientes_insert_own" ON clientes
    FOR INSERT TO authenticated
    WITH CHECK (user_id = auth.uid());

CREATE POLICY "clientes_update_own" ON clientes
    FOR UPDATE TO authenticated
    USING (user_id = auth.uid())
    WITH CHECK (user_id = auth.uid());

CREATE POLICY "clientes_delete_own" ON clientes
    FOR DELETE TO authenticated
    USING (user_id = auth.uid());

-- ORDENS_SERVICO
CREATE POLICY "os_select_own" ON ordens_servico
    FOR SELECT TO authenticated
    USING (user_id = auth.uid());

CREATE POLICY "os_insert_own" ON ordens_servico
    FOR INSERT TO authenticated
    WITH CHECK (user_id = auth.uid());

CREATE POLICY "os_update_own" ON ordens_servico
    FOR UPDATE TO authenticated
    USING (user_id = auth.uid())
    WITH CHECK (user_id = auth.uid());

CREATE POLICY "os_delete_own" ON ordens_servico
    FOR DELETE TO authenticated
    USING (user_id = auth.uid());

-- PRODUTOS
CREATE POLICY "produtos_select_own" ON produtos
    FOR SELECT TO authenticated
    USING (user_id = auth.uid());

CREATE POLICY "produtos_insert_own" ON produtos
    FOR INSERT TO authenticated
    WITH CHECK (user_id = auth.uid());

CREATE POLICY "produtos_update_own" ON produtos
    FOR UPDATE TO authenticated
    USING (user_id = auth.uid())
    WITH CHECK (user_id = auth.uid());

CREATE POLICY "produtos_delete_own" ON produtos
    FOR DELETE TO authenticated
    USING (user_id = auth.uid());

-- FINANCEIRO_LANCAMENTOS
CREATE POLICY "financeiro_select_own" ON financeiro_lancamentos
    FOR SELECT TO authenticated
    USING (user_id = auth.uid());

CREATE POLICY "financeiro_insert_own" ON financeiro_lancamentos
    FOR INSERT TO authenticated
    WITH CHECK (user_id = auth.uid());

CREATE POLICY "financeiro_update_own" ON financeiro_lancamentos
    FOR UPDATE TO authenticated
    USING (user_id = auth.uid())
    WITH CHECK (user_id = auth.uid());

CREATE POLICY "financeiro_delete_own" ON financeiro_lancamentos
    FOR DELETE TO authenticated
    USING (user_id = auth.uid());

-- CATEGORIAS
CREATE POLICY "categorias_select_own" ON categorias
    FOR SELECT TO authenticated
    USING (user_id = auth.uid());

CREATE POLICY "categorias_insert_own" ON categorias
    FOR INSERT TO authenticated
    WITH CHECK (user_id = auth.uid());

CREATE POLICY "categorias_update_own" ON categorias
    FOR UPDATE TO authenticated
    USING (user_id = auth.uid())
    WITH CHECK (user_id = auth.uid());

CREATE POLICY "categorias_delete_own" ON categorias
    FOR DELETE TO authenticated
    USING (user_id = auth.uid());

-- =============================================================================
-- VERIFICAÇÃO
-- =============================================================================
-- Após executar, verifique as políticas:
-- SELECT tablename, policyname, cmd, qual, with_check FROM pg_policies WHERE schemaname = 'public';
-- 
-- Verifique as colunas user_id:
-- SELECT table_name, column_name FROM information_schema.columns WHERE column_name = 'user_id';
-- =============================================================================
