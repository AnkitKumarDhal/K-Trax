function wall
    set img (realpath $argv[1])
    set duration 1.5

    # ══════════════════════════════════════════════════════════════
    # WALLPAPER
    # ══════════════════════════════════════════════════════════════

    awww img $img \
        --transition-type any \
        --transition-duration $duration \
        --transition-fps 120

    sleep $duration


    # ══════════════════════════════════════════════════════════════
    # PYWAL
    #
    # Pywal handles the terminal colors.
    #
    # Do NOT run `wal -c` here.
    # ══════════════════════════════════════════════════════════════

    wal -i $img -n -b 000000


    # ══════════════════════════════════════════════════════════════
    # ANALYZE THE ACTUAL WALLPAPER
    #
    # We decide whether the wallpaper is truly monochrome using
    # the original image, NOT Pywal's generated colors.
    # ══════════════════════════════════════════════════════════════

    set theme_result (python3 -c "
import json
import subprocess
import sys

img = sys.argv[1]

# ---------------------------------------------------------------
# Sample original wallpaper
# ---------------------------------------------------------------

try:
    raw = subprocess.check_output([
        'magick',
        img,
        '-resize', '128x128!',
        '-depth', '8',
        'rgb:-'
    ])
except Exception:
    print('colorful')
    print('#808080')
    sys.exit()

pixels = [
    (raw[i], raw[i + 1], raw[i + 2])
    for i in range(0, len(raw), 3)
]

if not pixels:
    print('colorful')
    print('#808080')
    sys.exit()


# ---------------------------------------------------------------
# Calculate chroma for every pixel
# ---------------------------------------------------------------

chromas = [
    max(r, g, b) - min(r, g, b)
    for r, g, b in pixels
]

mean_chroma = sum(chromas) / len(chromas)

sorted_chroma = sorted(chromas)

def percentile(values, p):
    index = int(len(values) * p)

    if index >= len(values):
        index = len(values) - 1

    return values[index]

p95 = percentile(sorted_chroma, 0.95)
p99 = percentile(sorted_chroma, 0.99)

strong_pixels = sum(
    1 for c in chromas
    if c >= 20
)

strong_ratio = strong_pixels / len(chromas)


# ---------------------------------------------------------------
# Determine whether the ORIGINAL wallpaper is monochrome
# ---------------------------------------------------------------

is_monochrome = False

# Essentially grayscale everywhere.
if mean_chroma < 8 and p99 < 20:
    is_monochrome = True

# Slightly tinted grayscale / compression noise.
elif mean_chroma < 10 and strong_ratio < 0.001:
    is_monochrome = True


# ---------------------------------------------------------------
# MONOCHROME
# ---------------------------------------------------------------

if is_monochrome:
    print('monochrome')
    print('#808080')
    sys.exit()


# ---------------------------------------------------------------
# COLORFUL
#
# Now use Pywal's generated palette as the source selector.
# ---------------------------------------------------------------

try:
    with open('/home/$USER/.cache/wal/colors.json') as f:
        data = json.load(f)
except Exception:
    print('colorful')
    print('#808080')
    sys.exit()


colors = [
    data['colors'][f'color{i}']
    for i in range(1, 7)
]


def chroma(h):
    r = int(h[1:3], 16)
    g = int(h[3:5], 16)
    b = int(h[5:7], 16)

    return max(r, g, b) - min(r, g, b)


best = max(colors, key=chroma)

print('colorful')
print(best)
" $img)


    # ══════════════════════════════════════════════════════════════
    # READ PYTHON RESULT
    #
    # Python prints:
    #
    #   colorful
    #   #FA076B
    #
    # or:
    #
    #   monochrome
    #   #808080
    #
    # Fish command substitution splits these into two elements.
    # ══════════════════════════════════════════════════════════════

    set theme_type $theme_result[1]
    set source_color $theme_result[2]

    echo "Theme type: $theme_type"
    echo "Matugen source color: $source_color"


    # ══════════════════════════════════════════════════════════════
    # MATUGEN
    # ══════════════════════════════════════════════════════════════

    if test "$theme_type" = "monochrome"

        echo "Using Matugen monochrome scheme"

        matugen color hex "$source_color" \
            -m dark \
            -t scheme-monochrome

    else

        echo "Using normal Matugen scheme"

        matugen color hex "$source_color" \
            -m dark

    end
end
