#!/bin/bash
# Download all images for the Indy 500 gallery offline version
# Run this script from the indy500 folder (the folder containing the HTML files):
#   cd path/to/indy500
#   bash download-images.sh
#
# After running, open any of the *-offline.html files in your browser to view offline.

mkdir -p images

OK=0
FAIL=0

download() {
  local out="$1"
  local url="$2"
  echo -n "Downloading $(basename "$out")... "
  if curl -sSL -A "Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36" \
       --referer "https://www.google.com/" \
       --max-time 30 \
       -o "$out" "$url" && [ -s "$out" ]; then
    echo "✓"
    OK=$((OK+1))
  else
    rm -f "$out"
    echo "✗ FAILED – try downloading manually from: $url"
    FAIL=$((FAIL+1))
  fi
}

download "images/28c215_the-lola-cosworth-of-lyn-st-james-drives.jpg" "https://hips.hearstapps.com/hmg-prod/images/the-lola-cosworth-of-lyn-st-james-drives-on-the-track-news-photo-1628091467.jpg"
download "images/249713_s-l1600.webp" "https://i.ebayimg.com/images/g/H6sAAOSwVIxmTQ2E/s-l1600.webp"
download "images/fd5468_1979-CAR-45.jpg" "https://i0.wp.com/openwheel.com/wp-content/uploads/2016/02/1979-CAR-45.jpg?w=640&ssl=1"
download "images/f0a3aa_2006-CAR-16-INDY-500.jpeg" "https://i0.wp.com/openwheel.com/wp-content/uploads/2016/04/2006-CAR-16-INDY-500.jpeg?w=848&ssl=1"
download "images/071a08_1992-CAR-90.jpeg" "https://i0.wp.com/openwheel.com/wp-content/uploads/2018/04/1992-CAR-90.jpeg?w=705&ssl=1"
download "images/949ee5_2018_I500_Danica6_1600x800.jpg" "https://imsdotcom.azureedge.net/-/media/IMS/article-images/2018/05/01/23/12/2018_I500_Danica6_1600x800.jpg?w=1000&vs=1&d=20180501T231230Z"
download "images/1f8329_2000-Yellow-Freight.jpg" "https://lynstjames.com/wp-content/uploads/2015/05/2000-Yellow-Freight.jpg"
download "images/067317_Qualifying1993.jpg" "https://lynstjames.com/wp-content/uploads/2015/05/Qualifying1993.jpg"
download "images/4101b5_lyn-st-james-indianapolis-500-1993.jpg" "https://lynstjames.com/wp-content/uploads/2015/05/lyn-st-james-indianapolis-500-1993.jpg"
download "images/778fed_usa_today_10844046.jpg" "https://platform.sbnation.com/wp-content/uploads/sites/2/chorus/uploads/chorus_asset/file/10884965/usa_today_10844046.jpg?quality=90&strip=all&crop=16.666666666667,0,66.666666666667,100"
download "images/e60e94_28patrick.600.1.jpg" "https://static01.nyt.com/images/2007/05/28/sports/28patrick.600.1.jpg?quality=75&auto=webp&disable=upscale"
download "images/0dceda_lyn-st-james-at-the-indianapolis-motor-s.jpg" "https://thegirlswho-motorsport.com/wp-content/uploads/2026/03/lyn-st-james-at-the-indianapolis-motor-speedway-photo-1995.jpg"
download "images/8ea522_Danica_Patrick_27s_first_indy_500_car_at.jpg" "https://upload.wikimedia.org/wikipedia/commons/4/4a/Danica_Patrick%27s_first_indy_500_car_at_the_Gilmore_Car_Museum.jpg"
download "images/564b4f_Danica_Patrick_2011_Indy_Japan_300_Race_.jpg" "https://upload.wikimedia.org/wikipedia/commons/5/58/Danica_Patrick_2011_Indy_Japan_300_Race_hairpin.jpg"
download "images/de2d33_Danica_Patrick_Car_2010_Indy_500_Practic.jpg" "https://upload.wikimedia.org/wikipedia/commons/7/77/Danica_Patrick_Car_2010_Indy_500_Practice_Day_7.JPG"
download "images/9f12ae_GuthrieWildcat.jpg" "https://upload.wikimedia.org/wikipedia/commons/f/fb/GuthrieWildcat.jpg"
download "images/550967_1280px-Danica_Patrick_Car_2009_Indy_500_.jpg" "https://upload.wikimedia.org/wikipedia/commons/thumb/3/3e/Danica_Patrick_Car_2009_Indy_500_Pole_Day.JPG/1280px-Danica_Patrick_Car_2009_Indy_500_Pole_Day.JPG"
download "images/39fe0f_05-28-Janet-Guthrie-1977-Indy-500.jpg" "https://www.indycar.com/-/media/IndyCar/News/Standard/2019/05/05-28-Janet-Guthrie-1977-Indy-500.jpg"
download "images/1cbe33_12-07-Classic-Rewind-Motegi2008.jpg" "https://www.indycar.com/-/media/IndyCar/VideoImg/2017/12/12-07-Classic-Rewind-Motegi2008.jpg"
download "images/41d6d1_03-04-Classic-Rewind-1977Indy500.jpg" "https://www.indycar.com/-/media/IndyCar/VideoImg/2021/03/03-04-Classic-Rewind-1977Indy500.jpg"
download "images/4bc8db_45c.jpg" "https://www.theautochannel.com/images/events/indy/1996/45c.jpg"

echo ""
echo "Done: $OK downloaded, $FAIL failed."
if [ $FAIL -gt 0 ]; then
  echo "For any failures, save the image manually from the URL shown and place it in the images/ folder."
fi
