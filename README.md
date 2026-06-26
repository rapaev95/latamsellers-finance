# LATAMSELLERS

Three related projects:

- finance (rapaev95/latamsellers-finance) - Python/Streamlit admin panel (this repo). Run: pip install -r requirements.txt && python -m streamlit run app.py -> http://localhost:8501
- landing (rapaev95/latamsellers-landing) - static HTML, copy in landing/. Run: cd landing && python server.py -> http://localhost:3000
- api (rapaev95/latamsellers-api) - Python backend.

Note: only latamsellers-finance is in the cloud session scope; add api and landing to the environment repo scope to work on them here.

Web sessions auto-install finance deps via the SessionStart hook (.claude/settings.json).
