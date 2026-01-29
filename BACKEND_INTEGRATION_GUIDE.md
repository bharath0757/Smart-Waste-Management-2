# Waste Management Backend Integration Guide

## ✅ Frontend Integration Complete

Your React frontend has been successfully updated to integrate with the Python Flask backend:

### **What Was Done**

1. **Updated [src/app/pages/Dashboard.jsx](src/app/pages/Dashboard.jsx)** - Now fetches real data from the backend
   - Imports `getDashboardData` from the API service layer
   - Fetches data on component mount with 30-second auto-refresh
   - Displays loading spinner while fetching
   - Shows error message if backend is unreachable
   - Uses real backend data instead of hardcoded values

2. **Created [src/services/api.js](src/services/api.js)** - Centralized API communication layer
   - `checkBackendHealth()` - Verify backend is running
   - `getDashboardData()` - Fetch dashboard stats and bins
   - `getAllBins()` - Get all waste bins
   - `getBinById(binId)` - Get single bin details
   - `requestPickup(pickupData)` - Create pickup request
   - `loginUser(email, password)` - Authenticate user
   - `logoutUser()` - Logout user

3. **Backend API Ready** - Located at `c:\Users\moham\OneDrive\Documents\wastemanagement_backend app\wastemanagement_backend app.py`
   - Port: **5000**
   - Endpoints configured and ready to serve data

---

## 🚀 How to Start the Backend

### **Step 1: Install Python (if not installed)**

Download and install Python from: **https://www.python.org/downloads/**
- Choose Python 3.8 or newer
- **IMPORTANT**: Check "Add Python to PATH" during installation

### **Step 2: Install Flask and Dependencies**

Open PowerShell/Command Prompt and run:

```bash
pip install flask flask-cors
```

### **Step 3: Start the Backend Server**

Open PowerShell in a new terminal and run:

```bash
python "c:\Users\moham\OneDrive\Documents\wastemanagement_backend app\wastemanagement_backend app.py"
```

You should see output like:
```
 * Running on http://127.0.0.1:5000
 * Debug mode: off
```

**✅ Backend is now running on http://localhost:5000**

---

## 🌐 Frontend & Backend Communication

### **Frontend (React)** 
- **Port**: 5176
- **Start**: `npm run dev` (in your project folder)

### **Backend (Flask)**
- **Port**: 5000
- **Status Check**: Visit http://localhost:5000/api/health

### **API Base URL**
- Default: `http://localhost:5000/api`
- Change in [src/services/api.js](src/services/api.js) if needed

---

## 🧪 Test the Integration

### **1. Start Backend**
```bash
python "c:\Users\moham\OneDrive\Documents\wastemanagement_backend app\wastemanagement_backend app.py"
```

### **2. Start Frontend** (in your project folder)
```bash
npm run dev
```

### **3. Test in Browser**
1. Open http://localhost:5176
2. Login with credentials:
   - **Email**: user@example.com
   - **Password**: password123
3. Navigate to Dashboard
   - Should display real data from the backend
   - Stats show live waste collection data
   - Bins list shows current status

### **4. Test API Directly** (Optional)
Open http://localhost:5000/api/health in browser - should show:
```json
{
  "status": "running",
  "timestamp": "2024-01-27T19:10:30"
}
```

---

## 📦 Available Backend Endpoints

| Method | Endpoint | Description |
|--------|----------|-------------|
| GET | `/api/health` | Server health check |
| GET | `/api/dashboard` | Dashboard stats & bins |
| GET | `/api/bins` | All waste bins |
| GET | `/api/bins/<bin_id>` | Single bin details |
| POST | `/api/auth/login` | User authentication |
| POST | `/api/auth/logout` | User logout |
| POST | `/api/request-pickup` | Create pickup request |

---

## 🔧 Configuration (Optional)

### **Change Backend Port**
Edit `wastemanagement_backend app.py`:
```python
if __name__ == '__main__':
    app.run(debug=False, port=5000)  # Change 5000 to desired port
```

Then update [src/services/api.js](src/services/api.js):
```javascript
const API_URL = process.env.REACT_APP_API_URL || 'http://localhost:5000/api';
```

---

## 🛠️ Troubleshooting

### **Port Already in Use**
If port 5000 is taken, change it in `app.py`:
```python
app.run(debug=False, port=5001)  # Use port 5001 instead
```

### **Connection Refused Error**
- Make sure backend is running (`python wastemanagement_backend app.py`)
- Check if Flask is installed (`pip install flask`)
- Verify port 5000 is not blocked by firewall

### **CORS Error**
Backend has CORS enabled, but if you still get errors:
- Check Flask is running
- Verify the API URL in [src/services/api.js](src/services/api.js)

### **Data Not Loading on Dashboard**
1. Check browser console for errors (F12)
2. Visit http://localhost:5000/api/health to verify backend
3. Ensure login data is correct

---

## 📝 Next Steps

1. ✅ Install Python
2. ✅ Install Flask: `pip install flask flask-cors`
3. ✅ Start backend: `python "c:\Users\moham\OneDrive\Documents\wastemanagement_backend app\wastemanagement_backend app.py"`
4. ✅ Start frontend: `npm run dev`
5. ✅ Test login → Dashboard flow

**Your waste management system is now ready for full backend integration!** 🎉
