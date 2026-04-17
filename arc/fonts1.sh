mkdir -p fonts && \
curl -sL "https://github.com/rsms/inter/raw/master/docs/font-files/Inter-Regular.ttf" -o fonts/Inter-Regular.ttf && \
curl -sL "https://github.com/rsms/inter/raw/master/docs/font-files/Inter-SemiBold.ttf" -o fonts/Inter-SemiBold.ttf && \
curl -sL "https://github.com/rsms/inter/raw/master/docs/font-files/Inter-Bold.ttf" -o fonts/Inter-Bold.ttf && \
curl -sL "https://github.com/google/fonts/raw/main/ofl/dmsans/DMSans%5Bopsz%2Cwght%5D.ttf" -o fonts/DMSans-Regular.ttf && \
cp fonts/DMSans-Regular.ttf fonts/DMSans-SemiBold.ttf && \
cp fonts/DMSans-Regular.ttf fonts/DMSans-Bold.ttf
