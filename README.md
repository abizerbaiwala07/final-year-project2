# Student Dropout Prediction System

An AI-powered system designed to predict student dropout risk and provide early intervention recommendations. This project features a React-based interactive dashboard and a FastAPI backend powered by Machine Learning and Gemini AI.

## 🏗️ Project Architecture

- **Backend**: Python / FastAPI (located in `dropout-back-main`)
- **Frontend**: React.js (located in `dropout-front-main`)
- **Database**: MongoDB (Cloud Atlas)
- **AI/ML**: Scikit-learn (Prediction) and Google Gemini (Advisor Reports & Quiz Generation)

---

## 🚀 Local Installation Guide

Follow these steps to set up and run the project on your local machine using the Command Prompt (CMD).

### 1. Prerequisites
Ensure you have the following installed:
- [Python 3.10+](https://www.python.org/downloads/)
- [Node.js 18+](https://nodejs.org/)
- [Git](https://git-scm.com/)

### 2. Backend Setup
1. Open a terminal and navigate to the backend directory:
   ```cmd
   cd dropout-back-main
   ```
2. Create and activate a virtual environment:
   ```cmd
   python -m venv venv
   venv\Scripts\activate
   ```
3. Install dependencies:
   ```cmd
   pip install -r requirements.txt
   ```
4. Verify your `.env` file exists with the following variables:
   - `MONGODB_URL`
   - `GEMINI_API_KEY`
   - `CLERK_SECRET_KEY`

5. Start the FastAPI server:
   ```cmd
   python -m uvicorn app.main:app --host 127.0.0.1 --port 8000 --reload
   ```

### 3. Frontend Setup
1. Open a **new** terminal window and navigate to the frontend directory:
   ```cmd
   cd dropout-front-main
   ```
2. Install Node dependencies:
   ```cmd
   npm install
   ```
3. Verify your `.env` file exists with:
   - `REACT_APP_API_URL=http://127.0.0.1:8000`

4. Start the React development server:
   ```cmd
   npm start
   ```

---

## 🔧 Troubleshooting

### Connection Issues (ERR_CONNECTION_REFUSED)
If the frontend cannot connect to the backend on Windows:
- Ensure the backend is explicitly running on `127.0.0.1` instead of `localhost`.
- Verify the `proxy` setting in `dropout-front-main/package.json` is set to `"http://127.0.0.1:8000"`.

### MongoDB Connection
If you see "MongoDB connection timed out", check if your IP address is whitelisted in the MongoDB Atlas dashboard or ensure your connection string is correct in the `.env` file.

---

## 🛠️ Requirements Files
- **Backend**: `dropout-back-main/requirements.txt`
- **Frontend**: `dropout-front-main/frontend_requirements.txt` (reference list)

---

## 📄 License
This project is for educational purposes.
