# UnitxTester

**UnitxTester** (code name unitxbaby) is a React + Vite application that allows users to
browse their GitHub repositories, select source files, and generate AI-powered test
cases and test code using the Google Generative AI (Gemini) models.

The workspace contains both a frontend and a small Node/Express backend. The frontend
runs on Vite (port 5173) and proxies API requests to the backend at port 3002. The
backend handles GitHub OAuth for authentication and relays prompts to the Google
Generative Language API. The application is designed to be bundled and deployed with
Docker (see `docker-compose.yml`), but it can also run locally using `npm` scripts.

---

## Repository Structure

```
unitxbaby/
├── Dockerfile                 # multi-stage build for production
├── docker-compose.yml         # development containers for frontend & server
├── package.json               # frontend dependencies & scripts
├── vite.config.js             # Vite configuration (port 5173, proxy)
├── src/                       # React application source
│   ├── App.jsx                # root component with routing
│   ├── main.jsx               # entry point
│   ├── components/            # UI components (Explorer, sidebar, buttons)
│   ├── contexts/              # React context (AuthContext)
│   ├── pages/                 # top-level pages (Dashboard)
│   └── store/                 # Redux state slices and hooks
├── server/                    # Express backend service
│   ├── index.js               # server startup, middleware, routes
│   ├── package.json           # server dependencies
│   └── routes/
│       ├── auth.js            # GitHub OAuth callback logic
│       └── openai.js          # AI prompt handling and API calls
└── .env                       # local environment variables (not committed)
```

Key frontend features:

- Browse GitHub repositories (OAuth via backend).
- View file contents with syntax highlighting.
- Select one or more files and generate test cases using AI.
- Choose test framework (Jest, Mocha, PyTest, etc.) and type (unit, integration, e2e).
- View suggested test cases, then generate full test code.
- Modern UI with Tailwind CSS, responsive components, fullscreen code viewer.

Key backend features:

- Express server exposing `/api/auth` and `/api/openai` endpoints.
- Contains logic to call Google Generative AI using either SDK or REST API.
- Handles environment configuration and logging.

---

## Setup & Running Locally

1. **Clone the repository:**
   ```bash
   git clone <repo-url>
   cd unitxbaby-fork/unitxbaby
   ```

2. **Create .env file:**
   Copy the sample `.env` provided and fill in your own credentials:
   ```dotenv
   GITHUB_CLIENT_ID=...           # GitHub OAuth app ID
   GITHUB_CLIENT_SECRET=...       # GitHub OAuth secret
   GOOGLE_API_KEY=...             # Google Generative Language API key
   VITE_GITHUB_ID=...             # same as GitHub client id
   VITE_BACKEND_URL=http://localhost:3002
   PORT=3002
   FRONTEND_URL=http://localhost:5173
   ```

3. **Install dependencies:**
   ```bash
   npm install           # installs frontend deps
   cd server && npm install   # installs backend deps
   cd ..
   ```

4. **Start development servers:**
   - **Option A: Using Docker Compose**
     ```bash
     docker-compose up
     ```
     This builds and starts both frontend and backend containers with hot reload.

   - **Option B: Manual**
     Open two terminals:
     ```bash
     npm run dev           # starts Vite on http://localhost:5173
     npm run server        # starts backend on http://localhost:3002
     ```

5. **Open the app:**
   Navigate to [http://localhost:5173](http://localhost:5173) in your browser.
   Sign in with GitHub, select a repository and generate tests.

---

## Building for Production

```bash
# from project root
npm run build            # builds frontend into /dist
cd server
npm ci --production      # install backend prod deps
node index.js            # start server serving static files from /dist
``` 

Alternatively use the provided Dockerfile to build an image and run it:

```bash
docker build -t unitx-tester .
docker run -p 3002:3002 --env-file .env unitx-tester
```

---



