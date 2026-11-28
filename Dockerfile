FROM ghcr.io/cirruslabs/flutter:3.32.8 AS build
USER root
WORKDIR /app
COPY . .
RUN git config --global --add safe.directory /sdks/flutter || true
RUN bash scripts/bootstrap.sh web && flutter build web --release
FROM nginx:alpine
COPY nginx.conf /etc/nginx/conf.d/default.conf
COPY --from=build /app/build/web /usr/share/nginx/html
EXPOSE 80
