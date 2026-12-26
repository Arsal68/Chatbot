# AI Search Assistant

A search assistant that answers questions with sources. It searches the web, ranks the pages by relevance, and streams a cited answer from Gemini into a Flutter app.

## How it works

1. The Flutter app sends your question to the backend over a WebSocket.
2. The backend searches the web with Tavily and extracts the page text.
3. A sentence-transformer model ranks the sources by how well they match the question.
4. Gemini writes the answer from the top sources and streams it back.
5. The app shows the sources first, then the answer as it arrives.

## Tech stack

| Part | Technology |
|---|---|
| Backend | Python, FastAPI, WebSockets |
| Search | Tavily, trafilatura |
| Ranking | sentence-transformers |
| LLM | Google Gemini |
| App | Flutter (web and mobile) |

## Project structure

```
server/   FastAPI backend (search, ranking and Gemini services)
lib/      Flutter app
```

## Run it

You need Python 3.10+, Flutter, a [Tavily key](https://tavily.com) and a [Gemini key](https://aistudio.google.com).

**1. Backend**

```bash
cd server
python -m venv .venv
.venv\Scripts\activate        # macOS/Linux: source .venv/bin/activate
pip install -r requirements.txt
copy .env.example .env        # macOS/Linux: cp .env.example .env
```

Open `.env` and add your two keys, then start the server:

```bash
uvicorn main:app --reload
```

**2. App** (in a new terminal, from the project root)

```bash
flutter pub get
flutter run -d chrome
```

The app connects to `ws://localhost:8000/ws/chat`. To use a phone, change that address in `lib/services/chat_web_service.dart` to your computer's IP.

## Notes

- The first run downloads the ranking model, so it takes a little longer.
- Keep your API keys in `.env`. It is ignored by git.
