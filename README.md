# Bloglist CI/CD

Full Stack Open CI/CD exercise 21 — blog app from parts 4–7 with Express backend and React frontend in `client/`.

## Deployed application

https://mooc-fullstackopen-blog-cicd.onrender.com

## Pokedex exercise repository

https://github.com/KDF25/mooc-fullstackopen-cicd

## Commands

`npm install` and `npm install --prefix client` — install dependencies

`npm run dev` — development (client + backend)

`npm run start-prod` — production server

`npm test` — backend tests (requires `TEST_MONGODB_URI`)

`npm run eslint` — lint client

`npm run build` — production build to `client/dist/`

## Environment variables

Copy `.env.example` to `.env` locally. On Render set:

- `MONGODB_URI`
- `SECRET`
- `PORT` (Render sets automatically)

For GitHub Actions tests add secret `TEST_MONGODB_URI`.

## Render deployment setup

1. Create a **Web Service** at [render.com](https://render.com) connected to this repository.
2. Settings:
   - **Build Command:** `./build_step.sh`
   - **Start Command:** `npm run start-prod`
   - **Branch:** `main`
3. Turn **Auto-Deploy** off; use deploy hook from GitHub Actions.
4. Add GitHub secret `RENDER_DEPLOY_HOOK` with the Render deploy hook URL.
5. Set **Health Check Path** to `/health`.

## Branch protection (exercise 22)

On `main`:

- Require pull request before merging
- Include administrators
- Require status checks: `lint`, `build`, `test`

Add GitHub user `mluukkai` as collaborator and request review via course Discord.
