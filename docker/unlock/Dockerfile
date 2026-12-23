# Stock Stirling PDF with this branch's frontend and two backend classes swapped in.
# Run build.sh, which produces frontend/dist first.
ARG STIRLING_VERSION
FROM stirlingtools/stirling-pdf:${STIRLING_VERSION} AS stock

FROM eclipse-temurin:25-jdk-noble AS patch
ADD --checksum=sha256:01f7b1a015e33e2b62d5f5f37053306357ab1415fd181fcba7794f5d198c1126 \
    https://repo1.maven.org/maven2/org/projectlombok/lombok/1.18.46/lombok-1.18.46.jar /lombok.jar
COPY --from=stock /app/app.jar /app/app.jar
COPY --from=stock /app/lib/ /app/lib/
COPY app/core/src/main/java/stirling/software/SPDF/service/PdfSessionPermissions.java \
     app/core/src/main/java/stirling/software/SPDF/controller/api/security/PasswordController.java /src/
COPY frontend/dist/ /dist/
RUN set -eu; \
    mkdir /classes /jar; \
    javac -parameters -proc:full -processorpath /lombok.jar -cp "/app/app.jar:/app/lib/*:/lombok.jar" \
      -d /classes /src/*.java; \
    cd /jar; jar xf /app/app.jar; \
    # Every replaced class must exist in the stock jar, or upstream has moved it.
    (cd /classes; find . -name '*.class') | while read -r c; do test -f "$c" || { echo "not in stock jar: $c"; exit 1; }; done; \
    cp -r /classes/. .; \
    # Same exclusions and cleanup as copyFrontendAssets/cleanFrontendAssets in app/core/build.gradle.
    rm -f /dist/robots.txt* /dist/favicon.ico* /dist/fonts/*.ttf; \
    find static -maxdepth 1 -name '*.html*' ! -name 'api-landing.html*' ! -name 'mobile-upload.html*' ! -name 'mobile-sign.html*' -delete; \
    rm -rf static/assets static/settings static/processor static/locales static/Login static/modern-logo \
      static/og_images static/samples static/pdfium static/vendor static/pdfjs; \
    cp -r /dist/. static/; \
    mv META-INF/MANIFEST.MF /MANIFEST.MF; \
    jar cfm /app.jar /MANIFEST.MF .

FROM stock
COPY --from=patch --chown=1000:1000 /app.jar /app/app.jar
