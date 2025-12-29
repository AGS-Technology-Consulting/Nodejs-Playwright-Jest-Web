# Dockerfile for Playwright POM Framework
# Multi-stage build for optimized image size

# Use official Playwright image
FROM mcr.microsoft.com/playwright:v1.40.1-focal

# Set working directory
WORKDIR /app

# Set environment variables
ENV PUPPETEER_SKIP_CHROMIUM_DOWNLOAD=true \
    NODE_ENV=test \
    HEADLESS=true \
    BROWSER=chromium

# Copy package files
COPY package*.json ./

# Install dependencies
RUN npm ci

# Copy application files
COPY . .

# Create directories for reports and logs
RUN mkdir -p screenshots allure-results test-results logs && \
    chmod -R 777 screenshots allure-results test-results logs

# Expose port for Allure report server
EXPOSE 4000

# Health check
HEALTHCHECK --interval=30s --timeout=10s --start-period=5s --retries=3 \
    CMD node --version || exit 1

# Default command
CMD ["npm", "test"]
