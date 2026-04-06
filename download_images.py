#!/usr/bin/env python3
"""
Indy 500 Women's Car Gallery — Image Downloader
Downloads all gallery images and saves them locally.
Run from the same directory as gallery.html
"""
import os, urllib.request, time

IMAGES = {
    # Janet Guthrie
    "images/janet_guthrie/1977_indy500.jpg":
        "https://www.snaplap.net/wp-content/uploads/2016/03/Janet-Guthrie-1977.jpg",
    "images/janet_guthrie/1978_wildcat_race.jpg":
        "https://upload.wikimedia.org/wikipedia/commons/f/fb/GuthrieWildcat.jpg",
    "images/janet_guthrie/1979_indy500.jpg":
        "https://collections-media.thehenryford.org/CollectionImages/_detail/photos/thf140173.jpg",

    # Lyn St. James — each year has a distinct chassis-generation image
    "images/lyn_st_james/1992_lola_t92.jpg":
        "https://upload.wikimedia.org/wikipedia/commons/2/22/Jim_Buick_and_his_racing_team.jpg",
    "images/lyn_st_james/1993_lola_t93.jpg":
        "https://upload.wikimedia.org/wikipedia/commons/5/5c/1993_Lola_Indy_T93_pic2.JPG",
    "images/lyn_st_james/1994_lola_t94.jpg":
        "https://upload.wikimedia.org/wikipedia/commons/9/92/1994_Lola_Ford_T94_00_-_Indy_Car_%2849379465053%29.jpg",
    "images/lyn_st_james/1995_lola_t95_a.jpg":
        "https://upload.wikimedia.org/wikipedia/commons/d/d5/Lola-Ford_XB_Indy_Car%2C_built_for_the_Newman-Haas_team%2C_1995_-_Collings_Foundation_-_Massachusetts_-_DSC07035.jpg",
    "images/lyn_st_james/1996_lola_t95_b.jpg":
        "https://upload.wikimedia.org/wikipedia/commons/9/94/Lola-Ford_XB_Indy_Car%2C_built_for_the_Newman-Haas_team%2C_1995_-_Collings_Foundation_-_Massachusetts_-_DSC07043.jpg",
    "images/lyn_st_james/1997_dallara.jpg":
        "https://upload.wikimedia.org/wikipedia/commons/7/7b/Robbiebuhl.jpg",
    "images/lyn_st_james/2000_gforce_gf05.jpg":
        "https://upload.wikimedia.org/wikipedia/commons/6/6d/2001_G-Force_Indy_Car%2C_Chassis_GF05%2C_Ilmor_Chevy_Chevrolet_3500cc_V8_8cyl_700hp_pic1.jpg",

    # Danica Patrick
    "images/danica_patrick/2005_gilmore_museum.jpg":
        "https://upload.wikimedia.org/wikipedia/commons/4/4a/Danica_Patrick%27s_first_indy_500_car_at_the_Gilmore_Car_Museum.jpg",
    "images/danica_patrick/2006_indy500.jpg":
        "https://upload.wikimedia.org/wikipedia/commons/7/72/Danica_Patrick_on_track_2006_Indy_500.jpg",
    "images/danica_patrick/2007_motorola.jpg":
        "https://upload.wikimedia.org/wikipedia/commons/e/ed/2007_Danica_Patrick_3.jpg",
    "images/danica_patrick/2008_motorola.jpg":
        "https://upload.wikimedia.org/wikipedia/commons/6/68/Danica_Patrick_2008_Indy_Japan_300.jpg",
    "images/danica_patrick/2009_indy500_poleday.jpg":
        "https://upload.wikimedia.org/wikipedia/commons/3/3e/Danica_Patrick_Car_2009_Indy_500_Pole_Day.JPG",
    "images/danica_patrick/2010_indy500.jpg":
        "https://upload.wikimedia.org/wikipedia/commons/7/77/Danica_Patrick_Car_2010_Indy_500_Practice_Day_7.JPG",
    "images/danica_patrick/2011_godaddy.jpg":
        "https://upload.wikimedia.org/wikipedia/commons/5/58/Danica_Patrick_2011_Indy_Japan_300_Race_hairpin.jpg",
}

def download(local_path, url):
    os.makedirs(os.path.dirname(local_path), exist_ok=True)
    if os.path.exists(local_path):
        print(f"  SKIP (exists): {local_path}")
        return
    try:
        req = urllib.request.Request(url, headers={"User-Agent": "Mozilla/5.0"})
        with urllib.request.urlopen(req, timeout=30) as r, open(local_path, "wb") as f:
            f.write(r.read())
        print(f"  OK  {local_path}  ({os.path.getsize(local_path):,} bytes)")
    except Exception as e:
        print(f"  ERR {local_path}: {e}")

print("Downloading Indy 500 gallery images...")
for path, url in IMAGES.items():
    download(path, url)
    time.sleep(0.5)
print("\nDone! Open gallery.html — images will now load from local files.")
print("Tip: Update the <img src=> tags in gallery.html to use local paths if desired.")
