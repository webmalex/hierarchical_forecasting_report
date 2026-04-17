# Скачать Inter (статичные TTF из extras/ttf)
mkdir -p fonts && \
curl -sL "https://github.com/rsms/inter/releases/download/v4.1/Inter-4.1.zip" -o /tmp/inter.zip && \
unzip -j /tmp/inter.zip \
  "extras/ttf/Inter-Regular.ttf" \
  "extras/ttf/Inter-SemiBold.ttf" \
  "extras/ttf/Inter-Bold.ttf" \
  -d fonts/ && \
rm /tmp/inter.zip

# Скачать DM Sans (статичные TTF из репозитория Fontsource)
curl -sL "https://github.com/fontsource/font-files/raw/main/fonts/google/dm-sans/files/dm-sans-latin-400-normal.ttf" -o fonts/DMSans-Regular.ttf && \
curl -sL "https://github.com/fontsource/font-files/raw/main/fonts/google/dm-sans/files/dm-sans-latin-600-normal.ttf" -o fonts/DMSans-SemiBold.ttf && \
curl -sL "https://github.com/fontsource/font-files/raw/main/fonts/google/dm-sans/files/dm-sans-latin-700-normal.ttf" -o fonts/DMSans-Bold.ttf
