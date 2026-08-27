function wall
    set img (realpath $argv[1])
    set duration 1.5

    # WALLPAPER
    awww img $img \
        --transition-type any \
        --transition-duration $duration \
        --transition-fps 120

    sleep $duration

    # PYWAL
    wal -i $img -n -b 000000

    # PYWAL → MATUGEN INTERPRETER
    set analysis_result (python3 -c "
    import colorsys
    import json
    import math
    import os
    import sys

    wal_path = os.path.expanduser('~/.cache/wal/colors.json')

    # LOAD PYWAL
    try:
        with open(wal_path) as f:
            data = json.load(f)
    except Exception as e:
        print('scheme-tonal-spot')
        print('#808080')
        print('fallback')
        print(str(e))
        sys.exit()

    special = data.get('special', {})
    colors = data.get('colors', {})

    background = special.get('background', '#000000')
    foreground = special.get('foreground', '#FFFFFF')

    # HELPERS
    def rgb(hex_color):
        h = hex_color.lstrip('#')

        if len(h) != 6:
            return (0, 0, 0)

        return (
            int(h[0:2], 16),
            int(h[2:4], 16),
            int(h[4:6], 16),
        )

    def hsv(hex_color):
        r, g, b = rgb(hex_color)
        return colorsys.rgb_to_hsv(
            r / 255.0,
            g / 255.0,
            b / 255.0
        )

    def chroma(hex_color):
        r, g, b = rgb(hex_color)
        return max(r, g, b) - min(r, g, b)

    def luminance(hex_color):
        r, g, b = rgb(hex_color)

        r /= 255.0
        g /= 255.0
        b /= 255.0

        def linear(c):
            if c <= 0.04045:
                return c / 12.92
            return ((c + 0.055) / 1.055) ** 2.4

        r = linear(r)
        g = linear(g)
        b = linear(b)

        return (
            0.2126 * r
            + 0.7152 * g
            + 0.0722 * b
        )

    def hue_distance(a, b):
        d = abs(a - b)
        return min(d, 1.0 - d)

    def circular_mean(items):
        if not items:
            return 0.0

        sin_sum = 0.0
        cos_sum = 0.0
        weight_sum = 0.0

        for hue, weight in items:
            angle = hue * math.tau

            sin_sum += math.sin(angle) * weight
            cos_sum += math.cos(angle) * weight
            weight_sum += weight

        if weight_sum == 0:
            return 0.0

        return (math.atan2(sin_sum, cos_sum) / math.tau) % 1.0

    # BUILD PALETTE
    palette = []

    for i in range(16):
        key = f'color{i}'

        if key not in colors:
            continue

        value = colors[key]
        h, s, v = hsv(value)
        c = chroma(value)
        y = luminance(value)

        palette.append({
            'index': i,
            'hex': value,
            'h': h,
            's': s,
            'v': v,
            'c': c,
            'y': y,
        })

    if not palette:
        print('scheme-tonal-spot')
        print('#808080')
        print('fallback')
        sys.exit()

    # GLOBAL PALETTE METRICS
    mean_saturation = sum(
        p['s'] for p in palette
    ) / len(palette)

    mean_chroma = sum(
        p['c'] for p in palette
    ) / len(palette)

    mean_value = sum(
        p['v'] for p in palette
    ) / len(palette)

    mean_luminance = sum(
        p['y'] for p in palette
    ) / len(palette)

    strong_colors = [
        p for p in palette
        if p['s'] >= 0.30 and p['c'] >= 45
    ]

    strong_color_ratio = (
        len(strong_colors) / len(palette)
    )

    # HUE DISTRIBUTION
    BIN_COUNT = 24
    bins = [0.0] * BIN_COUNT

    for p in palette:
        if p['s'] < 0.10 or p['c'] < 12:
            continue

        index = int(p['h'] * BIN_COUNT) % BIN_COUNT
        weight = 0.5 + (p['s'] * 0.5)

        bins[index] += weight

    total_hue_weight = sum(bins)

    if total_hue_weight > 0:
        dominant_bin = max(
            range(BIN_COUNT),
            key=lambda i: bins[i]
        )

        dominant_hue = (
            dominant_bin + 0.5
        ) / BIN_COUNT
    else:
        dominant_bin = 0
        dominant_hue = 0.0

    # DOMINANT HUE STRENGTH
    dominant_weight = 0.0

    if total_hue_weight > 0:
        for offset in (-1, 0, 1):
            index = (
                dominant_bin + offset
            ) % BIN_COUNT

            dominant_weight += bins[index]

    dominant_hue_ratio = (
        dominant_weight / total_hue_weight
        if total_hue_weight > 0
        else 0.0
    )

    # HUE DIVERSITY
    occupied_bins = (
        sum(
            1
            for value in bins
            if value > total_hue_weight * 0.04
        )
        if total_hue_weight > 0
        else 0
    )

    # WARM / COOL BALANCE
    warm_weight = 0.0
    cool_weight = 0.0

    for p in palette:
        if p['s'] < 0.10 or p['c'] < 12:
            continue

        hue = p['h'] * 360.0
        weight = 0.5 + p['s']

        # Warm: red -> orange -> yellow
        if hue < 70 or hue >= 330:
            warm_weight += weight

        # Cool: cyan -> blue -> purple
        elif 160 <= hue <= 300:
            cool_weight += weight

    if warm_weight + cool_weight > 0:
        warm_ratio = warm_weight / (
            warm_weight + cool_weight
        )
    else:
        warm_ratio = 0.5

    # FIND BEST SOURCE COLOR
    source_candidates = []

    for p in palette:
        if p['s'] < 0.08:
            continue

        if p['v'] < 0.08:
            continue

        if p['v'] > 0.97 and p['s'] < 0.60:
            continue

        distance_from_dominant = hue_distance(
            p['h'],
            dominant_hue
        )

        hue_score = max(
            0.0,
            1.0 - (
                distance_from_dominant / 0.50
            )
        )

        saturation_score = min(
            p['s'],
            1.0
        )

        value_score = 1.0 - abs(
            p['v'] - 0.55
        )

        background_distance = math.sqrt(
            sum(
                (
                    rgb(p['hex'])[i]
                    - rgb(background)[i]
                ) ** 2
                for i in range(3)
            )
        ) / 441.67

        score = (
            hue_score * 4.0
            + saturation_score * 2.5
            + value_score
            + background_distance * 1.5
        )

        source_candidates.append(
            (score, p)
        )

    if source_candidates:
        source_candidates.sort(
            key=lambda x: x[0],
            reverse=True
        )

        source = source_candidates[0][1]
    else:
        source = palette[0]

    source_color = source['hex']

    # CLASSIFICATION
    classification = 'balanced'

    # MONOCHROME
    if (
        mean_saturation < 0.12
        and mean_chroma < 22
        and strong_color_ratio < 0.20
    ):
        classification = 'monochrome'

    # DARK NEUTRAL
    elif (
        mean_saturation < 0.18
        and mean_chroma < 30
        and mean_luminance < 0.20
    ):
        classification = 'dark-neutral'

    # MUTED
    elif (
        mean_saturation < 0.28
        and mean_chroma < 55
        and strong_color_ratio < 0.45
    ):
        classification = 'muted'

    # SINGLE HUE
    elif (
        dominant_hue_ratio >= 0.62
        and occupied_bins <= 4
    ):
        classification = 'single-hue'

    # DUAL HUE
    elif (
        dominant_hue_ratio >= 0.40
        and occupied_bins <= 7
    ):
        classification = 'dual-hue'

    # HIGHLY COLORFUL
    elif (
        mean_saturation >= 0.50
        and strong_color_ratio >= 0.50
        and occupied_bins >= 7
    ):
        classification = 'highly-colorful'

    # HIGH CONTRAST
    elif (
        mean_saturation >= 0.38
        and strong_color_ratio >= 0.40
        and (
            max(p['y'] for p in palette)
            - min(p['y'] for p in palette)
        ) >= 0.65
    ):
        classification = 'high-contrast'

    # BALANCED
    else:
        classification = 'balanced'

    # MATUGEN SCHEME
    if classification == 'monochrome':
        scheme = 'scheme-monochrome'

    elif classification == 'dark-neutral':
        scheme = 'scheme-monochrome'

    elif classification == 'muted':
        scheme = 'scheme-neutral'

    elif classification == 'single-hue':
        scheme = 'scheme-tonal-spot'

    elif classification == 'dual-hue':
        scheme = 'scheme-fidelity'

    elif classification == 'high-contrast':
        scheme = 'scheme-fidelity'

    elif classification == 'highly-colorful':
        scheme = 'scheme-fruit-salad'

    elif classification == 'balanced':
        scheme = 'scheme-expressive'

    else:
        scheme = 'scheme-fidelity'

    # OUTPUT
    print(scheme)
    print(source_color)
    print(classification)

    print(
        'sat={:.3f} chroma={:.1f} '
        'hue={:.3f} hue_ratio={:.3f} '
        'bins={} warm={:.3f}'.format(
            mean_saturation,
            mean_chroma,
            dominant_hue,
            dominant_hue_ratio,
            occupied_bins,
            warm_ratio
        )
    )
")

    # READ ANALYSIS RESULT
    set matugen_scheme $analysis_result[1]
    set source_color $analysis_result[2]
    set classification $analysis_result[3]

    echo ""
    echo "Wallpaper theme:"
    echo "  Classification : $classification"
    echo "  Matugen scheme : $matugen_scheme"
    echo "  Source color   : $source_color"
    echo ""

    # MATUGEN
    matugen color hex "$source_color" \
        -m dark \
        -t "$matugen_scheme"
end
