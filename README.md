# Telangana Summit 2026 – PDF RAG Chatbot

An end-to-end Retrieval-Augmented Generation (RAG) application for asking questions about PDF and other text documents. This project is configured around the supplied **Invest Telangana Global Summit 2026 Report** and uses Google Gemini, FAISS, BM25 hybrid retrieval, and Streamlit.

## Features

- Streamlit interface for document upload and question answering.
- PDF, DOCX, TXT, and Markdown document loading (depending on the included loader implementation).
- Text chunking with source metadata, including PDF page information where available.
- Gemini embeddings and FAISS vector similarity search.
- BM25 keyword retrieval combined with vector retrieval.
- Gemini-generated responses grounded in retrieved document context.
- CLI ingestion and query scripts.

## Technology stack

- Python 3.10–3.12 recommended
- Streamlit
- Google Gemini API (`google-genai`)
- FAISS CPU
- BM25 (`rank-bm25`)
- PyPDF
- SQLite metadata storage
- `python-dotenv`

## Project structure

```text
Telangana_RAG_Project/
├── app.py
├── ingest.py
├── query.py
├── requirements.txt
├── .env                 # Local placeholder; do not commit a real key
├── .env.example         # Safe configuration template
├── setup_windows.bat    # Creates .venv and installs dependencies
├── data/
│   ├── sample/
│   │   ├── Invest_Telangana_Global_Summit_2026_Report.pdf
│   │   └── rag_overview.md
│   ├── index/           # Generated index files
│   └── uploads/         # Uploaded documents
├── rag/
│   ├── config.py
│   ├── loaders.py
│   ├── chunking.py
│   ├── gemini_client.py
│   ├── store.py
│   ├── retrieval.py
│   └── pipeline.py
└── tests/
    └── test_offline.py
```

## Requirements

- Windows 10/11, macOS, or Linux
- Python 3.10–3.12 recommended
- Internet access for package installation and Gemini API requests
- A Gemini API key from [Google AI Studio](https://aistudio.google.com/apikey)

## Setup on Windows (VS Code)

1. Download and extract this repository ZIP.
2. Open the extracted `Telangana_RAG_Project` folder in VS Code.
3. Open **Terminal → New Terminal**.
4. Create the virtual environment and install dependencies using the included script:

   ```powershell
   .\setup_windows.bat
   ```

   Or run the commands manually:

   ```powershell
   py -m venv .venv
   .\.venv\Scripts\Activate.ps1
   python -m pip install --upgrade pip
   python -m pip install -r requirements.txt
   ```

   If PowerShell blocks activation, use Command Prompt and run `.venv\Scripts\activate.bat`. You can also avoid activation and call `.venv\Scripts\python.exe` directly.

5. Open `.env` and replace `PASTE_YOUR_GEMINI_API_KEY_HERE` with your own Gemini API key. Do not share the key or commit a real `.env` file.
6. Ingest the included report:

   ```powershell
   .venv\Scripts\python.exe ingest.py data/sample/Invest_Telangana_Global_Summit_2026_Report.pdf
   ```

7. Start the web app:

   ```powershell
   .venv\Scripts\python.exe -m streamlit run app.py
   ```

8. Open the local URL printed in the terminal, usually `http://localhost:8501`.

You may also use the app's document upload controls if available in the Streamlit interface.

## Setup on macOS / Linux

```bash
python3 -m venv .venv
source .venv/bin/activate
python -m pip install --upgrade pip
python -m pip install -r requirements.txt
cp .env.example .env
# Edit .env and add your Gemini API key
python ingest.py data/sample/Invest_Telangana_Global_Summit_2026_Report.pdf
python -m streamlit run app.py
```

## Example questions

- What was the total investment commitment at the summit?
- Which sector had the highest investment commitment?
- Explain the CURE, PURE, and RARE zones.
- What employment was projected?
- What global partnerships were announced?

## Useful commands

```bash
python ingest.py --list
python query.py "Which sector had the highest investment?"
python query.py "Explain CURE, PURE and RARE" --top-k 5
python tests/test_offline.py
```

## Uploading to GitHub safely

The actual virtual environment (`.venv/`) is deliberately **not included**. It is machine- and operating-system-specific, very large, and should be recreated on each computer using `setup_windows.bat` or the commands above. This is the standard way to share Python projects.

The `.env` file in this starter ZIP contains only a placeholder. Keep your real API key private. `.gitignore` excludes `.env`, `.venv/`, generated indexes, and uploaded documents. Commit `.env.example` instead.

Before pushing, check that no real API key or private documents have been added to Git staging.

## Notes

- This project uses Gemini API; Ollama is not required.
- API model availability, quotas, pricing, and data handling are governed by Google's current Gemini API terms.
- The included PDF is the report provided for this project. Answers are limited by the document content and retrieval quality.
- The FAISS index is generated locally during ingestion and can be rebuilt by removing the generated files in `data/index/` and ingesting the PDF again.

## License

Add a license before distributing this repository publicly. Ensure you have permission to redistribute the included report PDF.
