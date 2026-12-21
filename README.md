# RAG-using-fixed-size-chunk-hybrid-retrieval-Streamlit-for-the-Invest-Telangana-Global
 A Retrieval-Augmented Generation (RAG) application that processes the Invest Telangana Global Summit 2026 PDF using fixed-size chunking, combines BM25 keyword search with semantic vector retrieval for hybrid search, and provides a Streamlit-based chatbot for answering questions from the document.
# Telangana Summit 2026 – PDF RAG Chatbot

An AI-powered PDF Question Answering system built using **Retrieval-Augmented Generation (RAG)**. This project allows users to upload PDF documents and ask questions based on their content using Google's Gemini AI, FAISS vector search, and Streamlit.

## 🚀 Project Overview

This project uses the *Invest Telangana Global Summit 2026 Report* as its primary document. It extracts information from the PDF, converts the content into embeddings, stores vectors in FAISS, and retrieves relevant information to generate accurate answers.

## ✨ Features

- 📄 PDF document upload and processing
- ✂️ Text extraction and semantic chunking
- 🧠 Gemini-powered text embeddings
- 🔍 FAISS-based vector similarity search
- 🔑 BM25 keyword-based retrieval
- 🔗 Hybrid retrieval for better search results
- 🤖 Google Gemini AI for answer generation
- 💬 Interactive Streamlit chatbot interface
- 📚 Context-based answers from uploaded documents

## 🛠️ Technologies Used

| Technology | Purpose |
|---|---|
| Python | Programming language |
| Streamlit | User interface |
| Google Gemini API | AI answer generation |
| Gemini Embeddings | Text embeddings |
| FAISS | Vector database |
| BM25 | Keyword search |
| PyPDF | PDF text extraction |
| LangChain | Document processing |

## 📁 Project Structure

```text
Telangana_RAG_Project/
│
├── app.py
├── ingest.py
├── query.py
├── requirements.txt
├── .env.example
├── README.md
│
├── data/
│   ├── sample/
│   ├── index/
│   └── uploads/
│
├── rag/
│   ├── config.py
│   ├── loaders.py
│   ├── chunking.py
│   ├── store.py
│   ├── retrieval.py
│   ├── pipeline.py
│   └── gemini_client.py
│
└── tests/
    └── test_offline.py
```

## ⚙️ Installation and Setup

### 1. Clone the repository

```bash
git clone YOUR_GITHUB_REPOSITORY_URL
```

### 2. Open the project folder

```bash
cd Telangana_RAG_Project
```

### 3. Create a virtual environment

```bash
python -m venv .venv
```

### 4. Activate the virtual environment

Windows PowerShell:

```powershell
.venv\Scripts\Activate.ps1
```

### 5. Install dependencies

```bash
python -m pip install -r requirements.txt
```

### 6. Configure Gemini API Key

Create a `.env` file in the project root directory.

```env
GEMINI_API_KEY=your_gemini_api_key
```

Get your API key from [Google AI Studio](https://aistudio.google.com/apikey).

**Important:** Never upload your actual `.env` file or API key to GitHub.

### 7. Run the application

```bash
python -m streamlit run app.py
```

The application will open in your browser at:

```text
http://localhost:8501
```

## 🔄 RAG Workflow

1. Upload a PDF document.
2. Extract text from the document.
3. Split the extracted text into chunks.
4. Generate embeddings using Gemini.
5. Store embeddings in FAISS.
6. Retrieve relevant information using vector and keyword search.
7. Send retrieved context to Gemini.
8. Generate answers based on the document.

## 💡 Example Questions

- What was the total investment commitment at Invest Telangana Global Summit 2026?
- Which sector received the highest investment?
- What are CURE, PURE, and RARE?
- How many investment MoUs were signed?
- What were the major international partnerships?

## 🎯 Project Objective

The main objective is to build an intelligent document-based question-answering system that reduces manual PDF reading and allows users to retrieve relevant information through natural language queries.

## 🔮 Future Enhancements

- Support multiple PDF documents.
- Add conversation memory.
- Display source page references.
- Improve retrieval accuracy.
- Deploy the application online.

## 👨‍💻 Author

**Your Name**

AI / Machine Learning / Python Project

---

⭐ If you find this project useful, consider giving the repository a star!
