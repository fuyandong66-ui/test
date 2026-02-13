@echo off
echo =================================
echo Starting Frontend Service
echo =================================
echo.
echo Make sure backend service is running first!
echo.
echo Frontend will start in this window...
echo.
cd frontend
echo Running: npm run dev
echo.
echo =================================
echo DO NOT CLOSE THIS WINDOW
echo =================================
echo.
npm run dev
pause