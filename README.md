# orbitapay-app

App do [OrbitaPay](https://github.com/OrbitaPay-FATEC/orbitapay-workspace) em **React Native (Expo)**, para Android, iOS e web.
O app fala somente com o **gateway** (`orbitapay-gateway`).

- Web em produção: https://orbitapay-zeta.vercel.app (Vercel)
- `vercel.json`: build `expo export`, fallback de SPA e rewrite de `/api/*` para o gateway na Render,
  para o cookie de sessão ficar no mesmo domínio do site
- `Dockerfile`: imagem nginx com o site e proxy de `/api` (usada no `docker compose` do workspace)

## Rodando

```bash
npm install
EXPO_PUBLIC_API_URL=http://localhost:9000 npm run web   # gateway local
```

## Deploy

Tudo está em [`.github/workflows/pipeline.yml`](.github/workflows/pipeline.yml):

```
push / pull request ─► testes (npm ci + typecheck)
push na main        ─► testes ─► vercel build ─► Vercel publica em produção
```

- Produção: https://orbitapay-zeta.vercel.app
- Secret `VERCEL_TOKEN` no environment `producao` (Vercel → *Account Settings* → *Tokens*)
- Variables `VERCEL_ORG_ID` e `VERCEL_PROJECT_ID` (IDs do time e do projeto na Vercel)
- Voltar versão: Vercel → *Deployments* → deploy anterior → *Instant Rollback*

