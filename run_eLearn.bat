@echo off
echo Starting eLearn App on Windows with WSL...

echo.
echo Step 1: Starting virtual display...
wsl -e bash -c "export DISPLAY=:1 && Xvfb :1 -screen 0 1024x768x24 &"

echo.
echo Step 2: Starting VNC server...
wsl -e bash -c "export DISPLAY=:1 && Xtightvnc :1 -desktop X -auth /home/saitarun/.Xauthority -geometry 1024x768 -depth 24 -rfbwait 120000 -rfbauth /home/saitarun/.vnc/passwd -rfbport 5901 -fp /usr/share/fonts/X11/misc/,/usr/share/fonts/X11/Type1/,/usr/share/fonts/X11/75dpi/,/usr/share/fonts/X11/100dpi/ -co /etc/X11/rgb &"

echo.
echo Step 3: Starting web proxy...
wsl -e bash -c "websockify --web /usr/share/novnc/ 8080 localhost:5901 &"

echo.
echo Step 4: Building app...
wsl -e bash -c "cd /mnt/c/Users/saita/OneDrive/Documents/Desktop/eLearn/build && make"

echo.
echo Step 5: Starting eLearn app...
wsl -e bash -c "cd /mnt/c/Users/saita/OneDrive/Documents/Desktop/eLearn/build && DISPLAY=:1 ./eLearn"

echo.
echo ========================================
echo eLearn App is now running!
echo Open your browser and go to:
echo http://localhost:8080/
echo ========================================
pause
