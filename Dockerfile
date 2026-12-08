
# Stage 1: Create the website
FROM alpine:latest AS builder

WORKDIR /app

RUN mkdir -p /app/html && \
    echo '<h1>Hello, World! From Nginx AiOps</h1>' > /app/html/index.html


# Stage 2: Nginx production server
FROM nginx:alpine AS production

# Copy website from builder stage
COPY --from=builder /app/html /usr/share/nginx/html

EXPOSE 4000

CMD ["nginx", "-g", "daemon off;"]
