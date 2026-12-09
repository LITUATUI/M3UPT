#!/bin/bash

# Method 1

# Update the stream URL of all TVI channels

TOKEN=$(wget -qO- --timeout=15 --tries=2 https://services.iol.pt/matrix?userId)

# If the token comes back empty (endpoint down), keep the existing valid token
# instead of blanking it across all files.
if [ -z "$TOKEN" ]; then
  echo "Empty token from IOL endpoint — keeping existing tokens."
  exit 0
fi

wget https://video-auth7.iol.pt/live_cnn/live_cnn/manifest.mpd?wmsAuthSign=${TOKEN} -O CNN_Portugal.mpd

exit 0
