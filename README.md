# RAGlabCode

Python scripts for the RAG workshop. The lab manual and the sample PDF live in a separate repo: **[RAGlab](https://github.com/drwasimahmadkhan/RAGlab)**.

## Open the lab

- Manual (GitHub Pages): https://drwasimahmadkhan.github.io/RAGlab/
- Manual file: https://github.com/drwasimahmadkhan/RAGlab
- Sample PDF (direct download): https://github.com/drwasimahmadkhan/RAGlab/raw/main/7_things.pdf

You can also open `index.html` in this repo in a browser. Use the **Download 7_things.pdf** link in Setup — do not commit API keys.

## What is here

| File | Step |
|---|---|
| `step1_chatbot.py` | Plain chatbot (no documents) |
| `step2_chunk.py` | Load and chunk the PDF |
| `step3_embed_store.py` | Embeddings + ChromaDB |
| `step4_search.py` | Semantic search |
| `step5_rag.py` | Full RAG |
| `step6_api.py` | FastAPI (`uvicorn step6_api:app --port 8001`) |

## How to run

1. Install **Python 3.10+**.
2. Create a folder and clone this repo (or copy the six `.py` files into `rag_lab`).
3. Create a virtual environment and activate it:

```powershell
python -m venv venv
venv\Scripts\activate
```

If PowerShell blocks activate:

```powershell
Set-ExecutionPolicy -Scope Process -ExecutionPolicy Bypass
venv\Scripts\activate
```

4. Install packages. On Windows you can double-click `install_requirements.bat`, or:

```powershell
pip install -r requirements.txt
```

This download is about 2 GB (mostly PyTorch).

5. Download [7_things.pdf](https://github.com/drwasimahmadkhan/RAGlab/raw/main/7_things.pdf) and save it as:

```
rag_lab/sample_docs/7_things.pdf
```

6. Create a file named exactly `.env` (never commit it) with your Groq key from [console.groq.com/keys](https://console.groq.com/keys):

```
GROQ_API_KEY=gsk_your_key_here
GROQ_MODEL=openai/gpt-oss-20b
```

7. Always run commands from inside `rag_lab`:

```powershell
python step1_chatbot.py
python step2_chunk.py
python step3_embed_store.py
python step4_search.py
python step5_rag.py
uvicorn step6_api:app --port 8001
```

Then open http://127.0.0.1:8001/docs

If port 8001 is already in use (`WinError 10048`), use `--port 8002` and open http://127.0.0.1:8002/docs

## Do not upload

- `.env` (your API key)
- `venv/`
- `chroma_db/`
- `data/`
- `__pycache__/`
