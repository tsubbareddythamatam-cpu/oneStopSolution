# OneStopSolution

OneStopSolution is a responsive healthcare discovery and home-care coordination platform built as a React + Java modular monolith.

## Projects

- `frontend/`: React 19, TypeScript and Vite patient portal
- `backend/`: Java 25, Spring Boot 3, Spring Security, Spring Data JPA and Flyway
- `docs/`: implementation and operating notes
- `.github/workflows/ci.yml`: backend and frontend CI

## Local development

The backend uses an in-memory PostgreSQL-compatible H2 database by default.

```powershell
cd backend
mvn spring-boot:run
```

The API is available at `http://localhost:8080/api/v1`; OpenAPI UI is under `/swagger-ui/index.html`.

```powershell
cd frontend
npm install
npm run dev
```

Open `http://localhost:5173`.

## Production configuration

Set `DB_URL`, `DB_USERNAME` and `DB_PASSWORD` for managed PostgreSQL. Keep secrets in a secrets manager and configure a supported region, backups and private networking before production use.

## Google sign-in

The login page includes **Continue with Google**, which starts Spring Security's OAuth2/OIDC authorization-code flow. Configure `GOOGLE_CLIENT_ID` and `GOOGLE_CLIENT_SECRET` from a Google OAuth client; the default values are placeholders and cannot authenticate. Register `http://localhost:8080/login/oauth2/code/google` as an authorized redirect URI in Google Cloud. Set `FRONTEND_URL` to the frontend origin when it is not `http://localhost:5173`. Never accept a client-supplied email as proof of OAuth identity.
