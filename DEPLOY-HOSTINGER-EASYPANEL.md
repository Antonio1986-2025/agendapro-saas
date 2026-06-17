# 🚀 Deploy na VPS Hostinger com EasyPanel + GitHub

Guia completo para colocar o **AgendaPro SaaS** no ar usando sua VPS da Hostinger com o EasyPanel, fazendo deploy automático a partir do GitHub.

---

## 📦 O que tem nesta pasta

```
deploy/
├── *.html                 # Todas as telas do sistema
├── design-system.css      # Estilos
├── manifest.json          # PWA (vira app no celular)
├── Dockerfile             # Build da imagem (Nginx)
├── nginx.conf             # Configuração do servidor web
├── docker-compose.yml     # Alternativa de execução
├── .dockerignore          # Arquivos ignorados no build
└── .gitignore             # Arquivos ignorados no Git
```

O deploy usa **Nginx dentro de um container Docker** servindo o site estático. É leve, rápido e seguro.

---

## ✅ PARTE 1 — Subir o projeto no GitHub

### Opção A: Pela interface do GitHub (mais simples)

1. Acesse https://github.com e faça login
2. Clique em **New repository** (botão verde)
3. Configure:
   - **Repository name**: `agendapro-saas`
   - Visibilidade: **Private** (recomendado) ou Public
   - **NÃO** marque "Add a README"
4. Clique **Create repository**
5. Na próxima tela, clique em **"uploading an existing file"**
6. Arraste **todos os arquivos da pasta `deploy/`** (incluindo Dockerfile, nginx.conf, .html, .css)
7. Clique **Commit changes**

### Opção B: Pelo terminal (Git)

Execute dentro da pasta `deploy/`:

```bash
git init
git add .
git commit -m "AgendaPro SaaS - deploy inicial"
git branch -M main
git remote add origin https://github.com/SEU_USUARIO/agendapro-saas.git
git push -u origin main
```

> Troque `SEU_USUARIO` pelo seu usuário do GitHub.

---

## ✅ PARTE 2 — Configurar no EasyPanel (Hostinger VPS)

### 1. Acessar o EasyPanel

- Entre no painel da Hostinger → sua VPS → abra o **EasyPanel**
- Ou acesse direto: `https://SEU_IP_DA_VPS:3000` (ou o domínio do painel)

### 2. Conectar o GitHub

1. No EasyPanel, vá em **Settings → GitHub**
2. Clique **Connect** e autorize o EasyPanel a acessar seus repositórios
3. Selecione o repositório `agendapro-saas`

### 3. Criar o App

1. Clique em **+ Create** → **App**
2. Dê um nome: `agendapro`
3. Em **Source**, escolha:
   - **GitHub**
   - Repositório: `agendapro-saas`
   - Branch: `main`
4. Em **Build**, escolha:
   - Método: **Dockerfile**
   - Dockerfile path: `Dockerfile` (já está na raiz)
5. Clique **Deploy**

O EasyPanel vai:
- Clonar o repositório
- Construir a imagem Docker (Nginx + seus arquivos)
- Subir o container automaticamente

### 4. Configurar o domínio

1. No app criado, vá na aba **Domains**
2. Clique **Add Domain**
3. Opções:
   - **Subdomínio grátis do EasyPanel**: `agendapro.seu-painel.easypanel.host`
   - **Seu domínio próprio**: `agendapro.com.br` ou `app.suabarbearia.com.br`
4. Em **Port**, coloque **80** (porta interna do Nginx)
5. Ative **HTTPS** (SSL via Let's Encrypt — gratuito e automático)

### 5. Apontar seu domínio (se usar domínio próprio)

No painel de DNS do seu domínio (registro.br, Hostinger, etc.):

```
Tipo    Nome      Valor
A       @         IP_DA_SUA_VPS
A       www       IP_DA_SUA_VPS
```

Aguarde a propagação do DNS (de minutos até algumas horas).

---

## ✅ PARTE 3 — Deploy automático (CI/CD)

A partir de agora, **toda vez que você atualizar o GitHub**, o EasyPanel pode reconstruir automaticamente:

1. No app, vá em **Settings → Auto Deploy**
2. Ative **Deploy on push**

Fluxo de atualização:
```bash
# Faça mudanças nos arquivos, depois:
git add .
git commit -m "Atualizei a tela de agenda"
git push
# O EasyPanel detecta e atualiza o site sozinho 🎉
```

---

## 🧪 Testar localmente antes (opcional)

Se tiver Docker instalado no seu PC:

```bash
# Dentro da pasta deploy/
docker build -t agendapro .
docker run -p 8080:80 agendapro
# Acesse http://localhost:8080
```

Ou com docker-compose:
```bash
docker compose up --build
# Acesse http://localhost:8080
```

---

## 🔧 Solução de problemas

| Problema | Solução |
|----------|---------|
| Build falha no EasyPanel | Confirme que o `Dockerfile` está na raiz do repo |
| Site abre mas sem estilo | Verifique se `design-system.css` foi enviado ao GitHub |
| Erro 502 Bad Gateway | Confirme que a porta configurada no domínio é **80** |
| SSL não ativa | Verifique se o DNS já aponta para o IP da VPS |
| Página em branco | Confirme que `index.html` está na raiz do repositório |

---

## 📊 Resumo do fluxo

```
   Seu PC                GitHub               Hostinger VPS
 (pasta deploy)  ──push──▶  repo   ──deploy──▶  EasyPanel
                          agendapro-saas        (Docker + Nginx)
                                                      │
                                                      ▼
                                            https://seu-dominio.com
                                              (site no ar + SSL)
```

---

## 🎯 Checklist final

- [ ] Arquivos enviados ao GitHub
- [ ] GitHub conectado ao EasyPanel
- [ ] App criado com método Dockerfile
- [ ] Deploy concluído (status verde)
- [ ] Domínio configurado na porta 80
- [ ] HTTPS/SSL ativado
- [ ] Auto Deploy ativado
- [ ] Site acessível pelo navegador

**Pronto! Seu sistema está no ar na VPS da Hostinger. 🚀**
