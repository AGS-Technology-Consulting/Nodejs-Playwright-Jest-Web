# 🎭 Playwright POM Framework

[![CI/CD](https://github.com/yourusername/playwright-pom-framework/workflows/Playwright%20POM%20Framework%20-%20CI%2FCD/badge.svg)](https://github.com/yourusername/playwright-pom-framework/actions)
[![License](https://img.shields.io/badge/License-ISC-blue.svg)](LICENSE)
[![Node.js Version](https://img.shields.io/badge/node-%3E%3D18.0.0-brightgreen)](https://nodejs.org/)
[![Playwright](https://img.shields.io/badge/playwright-1.40.1-blue)](https://playwright.dev/)

> Professional Test Automation Framework using Playwright with Page Object Model (POM) architecture

## 📋 Table of Contents

- [Features](#-features)
- [Prerequisites](#-prerequisites)
- [Installation](#-installation)
- [Project Structure](#-project-structure)
- [Configuration](#-configuration)
- [Running Tests](#-running-tests)
- [Multi-Browser Testing](#-multi-browser-testing)
- [Test Reports](#-test-reports)
- [CI/CD Integration](#-cicd-integration)
- [Writing Tests](#-writing-tests)
- [API Integration](#-api-integration)
- [Docker Support](#-docker-support)
- [Troubleshooting](#-troubleshooting)
- [Best Practices](#-best-practices)

## ✨ Features

- 🎯 **Page Object Model (POM)** - Clean, maintainable test architecture
- 🚀 **Playwright** - Fast, reliable browser automation
- 🌐 **Multi-Browser** - Test on Chromium, Firefox, and WebKit
- 📊 **Allure Reports** - Beautiful, comprehensive test reports
- 📝 **Winston Logger** - Professional logging with multiple transports
- 🔄 **CI/CD Ready** - Jenkins & GitHub Actions integration
- 📸 **Auto Screenshots** - Automatic screenshot capture on test failures
- 🔗 **API Integration** - Jenkins test execution tracking
- ✅ **Comprehensive Tests** - 10 test cases included
- 🎨 **Clean Architecture** - Well-organized, scalable structure

## 📦 Prerequisites

Before you begin, ensure you have the following installed:

- **Node.js** (>= 18.0.0)
- **npm** (>= 9.0.0)
- **Git**

## 🚀 Installation

### 1. Clone the repository

```bash
git clone https://github.com/yourusername/playwright-pom-framework.git
cd playwright-pom-framework
```

### 2. Install dependencies

```bash
npm install
```

### 3. Install Playwright browsers

```bash
npx playwright install
```

### 4. Verify installation

```bash
node --version  # Should be >= 18.0.0
npm --version   # Should be >= 9.0.0
npx playwright --version
```

## 📁 Project Structure

```
playwright-pom-framework/
├── .github/workflows/
│   └── test.yml              # GitHub Actions workflow
├── config/
│   ├── config.js             # Framework configuration
│   └── logger.js             # Winston logger setup
├── helpers/
│   └── APIHelper.js          # Jenkins API integration
├── pages/
│   ├── BasePage.js           # Base page object
│   └── LoginPage.js          # Login page object
├── tests/
│   └── login.test.js         # Login test suite
├── screenshots/              # Auto-generated screenshots
├── allure-results/           # Allure test results
├── test-results/             # Jest test results
├── logs/                     # Test execution logs
├── .env.example              # Environment variables template
├── .gitignore                # Git ignore file
├── package.json              # Project dependencies
├── jest.config.js            # Jest configuration
├── jest.setup.js             # Jest setup file
├── Jenkinsfile               # Jenkins pipeline
└── README.md                 # This file
```

## ⚙️ Configuration

### Environment Variables

Create a `.env` file in the root directory:

```env
# Application URL
BASE_URL=https://the-internet.herokuapp.com

# Browser Configuration
BROWSER=chromium  # chromium, firefox, or webkit
HEADLESS=true
SLOW_MO=0

# API Configuration (for Jenkins integration)
API_BASE_URL=https://your-api-endpoint.com
API_TOKEN=your_api_token
ORG_ID=your_org_id
CREATED_BY=your_created_by_id

# Environment
NODE_ENV=test
LOG_LEVEL=info
```

### Framework Configuration

Edit `config/config.js` to customize:
- Browser settings
- Timeouts
- Screenshot options
- Test data
- API settings

## 🧪 Running Tests

### Local Execution

```bash
# Run all tests (Chromium, headless)
npm test

# Run tests in headed mode (see browser)
npm run test:headed

# Run tests on specific browser
npm run test:chromium
npm run test:firefox
npm run test:webkit

# Run specific test file
npx jest tests/login.test.js

# Run tests with specific pattern
npx jest -t "successful login"
```

### CI/CD Execution

```bash
# Run tests in CI mode
npm run test:ci
```

## 🌐 Multi-Browser Testing

Playwright supports testing across multiple browsers:

```bash
# Chromium (Chrome, Edge)
BROWSER=chromium npm test

# Firefox
BROWSER=firefox npm test

# WebKit (Safari)
BROWSER=webkit npm test
```

Run all browsers sequentially:
```bash
npm run test:chromium && npm run test:firefox && npm run test:webkit
```

## 📊 Test Reports

### Allure Reports

Generate and view beautiful Allure reports:

```bash
# Generate report
npm run allure:generate

# Open report in browser
npm run allure:open

# Generate and serve in one command
npm run allure:serve
```

### HTML Reports

Jest HTML reports are automatically generated in `test-results/test-report.html`

### Logs

Detailed logs are available in:
- `logs/test-execution.log` - All logs
- `logs/errors.log` - Error logs only

## 🔄 CI/CD Integration

### Jenkins

1. Create a new Pipeline job
2. Point to your repository
3. Use `Jenkinsfile` from the repository
4. Configure credentials for API integration

### GitHub Actions

The workflow automatically runs on:
- Push to `main`, `develop`, or `feature/*` branches
- Pull requests to `main` or `develop`
- Daily at 2 AM UTC
- Manual trigger via workflow dispatch

## 📝 Writing Tests

### Test Structure

```javascript
const { chromium } = require('playwright');
const YourPage = require('../pages/YourPage');
const logger = require('../config/logger');
const config = require('../config/config');

describe('Your Test Suite', () => {
  let browser, context, page, yourPage;

  beforeAll(async () => {
    browser = await chromium.launch(config.browser.launchOptions);
  });

  beforeEach(async () => {
    context = await browser.newContext(config.browser.contextOptions);
    page = await context.newPage();
    yourPage = new YourPage(page);
  });

  afterEach(async () => {
    await page.close();
    await context.close();
  });

  afterAll(async () => {
    await browser.close();
  });

  test('Your test case', async () => {
    logger.testStart('Your test case');
    await yourPage.navigateTo('url');
    expect(result).toBe(expected);
    logger.testEnd('Your test case', 'PASSED');
  });
});
```

### Creating Page Objects

```javascript
const BasePage = require('./BasePage');

class YourPage extends BasePage {
  constructor(page) {
    super(page);
    this.selectors = {
      element: '#element-id'
    };
  }

  async yourMethod() {
    await this.click(this.selectors.element);
  }
}

module.exports = YourPage;
```

## 🔌 API Integration

The framework includes Jenkins API integration for test tracking:

- **API-1**: Initialize pipeline run before tests
- **API-3**: Create test case record after each test
- **API-4**: Update pipeline run with final results

## 🐳 Docker Support

```bash
# Build image
docker build -t playwright-tests .

# Run tests
docker run playwright-tests
```

## 🔧 Troubleshooting

### Browsers not installed

```bash
npx playwright install
npx playwright install-deps
```

### Tests timeout

```javascript
// Increase timeout in config/config.js
timeouts: {
  default: 60000,  // 60 seconds
}
```

## 📚 Best Practices

- Keep page objects focused and cohesive
- Use meaningful selector names
- Document complex methods
- Follow AAA pattern in tests
- Use proper wait strategies

## 🤝 Contributing

1. Fork the repository
2. Create your feature branch
3. Commit your changes
4. Push to the branch
5. Open a Pull Request

## 📄 License

This project is licensed under the ISC License.

## 👨‍💻 Author

**Pravin Gamit**
- Senior QA Automation Engineer

---

⭐ Star this repository if you find it helpful!
