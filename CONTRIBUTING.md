# Contributing to Domot - Decentralized Delivery Network

Thank you for your interest in contributing to Domot! This document outlines the process for contributing to this project.

## Table of Contents
- [Code of Conduct](#code-of-conduct)
- [Getting Started](#getting-started)
- [Development Workflow](#development-workflow)
- [Pull Request Process](#pull-request-process)
- [Coding Standards](#coding-standards)
- [Reporting Bugs](#reporting-bugs)
- [Feature Requests](#feature-requests)

## Code of Conduct

By participating in this project, you agree to abide by our [Code of Conduct](CODE_OF_CONDUCT.md). Please be respectful and constructive.

## Getting Started

### Prerequisites

- **Node.js**: v18+ for frontend
- **Rust**: v1.80+ for backend
- **PostgreSQL**: v16+ for database
- **Docker**: For local development (optional)

### Repository Structure

```
domot/
├── apps/
│   ├── web/          # Next.js frontend application
│   └── api/          # Rust Axum backend API
├── packages/
│   ├── shared/       # Shared utilities and helpers
│   ├── types/        # TypeScript type definitions
│   └── escrow/       # Stellar escrow contract
├── contracts/
│   └── stellar-escrow/  # Soroban smart contracts
├── .github/
│   ├── workflows/    # CI/CD pipelines
│   └── ISSUE_TEMPLATE/ # Issue templates
├── docs/             # Documentation
└── scripts/          # Development and deployment scripts
```

### Setting Up Development Environment

1. **Fork the repository**
2. **Clone your fork**:
   ```bash
   git clone https://github.com/YOUR_USERNAME/domot.git
   cd domot
   ```

3. **Create a feature branch**:
   ```bash
   git checkout -b feature/your-feature-name
   # or
   git checkout -b fix/bug-description
   ```

4. **Set up the development environment**:

   #### Frontend Setup
   ```bash
   cd apps/web
   cp .env.example .env.local
   npm install
   npm run dev
   ```

   #### Backend Setup
   ```bash
   cd apps/api
   cp .env.example .env
   # Configure your database and Stellar credentials
   cargo run
   ```

## Development Workflow

### Branch Naming Convention

- `feature/*` - New features (e.g., `feature/add-wallet-connection`)
- `fix/*` - Bug fixes (e.g., `fix/escrow-release-bug`)
- `docs/*` - Documentation updates (e.g., `docs/api-reference`)
- `refactor/*` - Code refactoring (e.g., `refactor/database-queries`)
- `chore/*` - Maintenance tasks (e.g., `chore/update-dependencies`)

### Commit Messages

Follow the [Conventional Commits](https://www.conventionalcommits.org/) specification:

```
<type>(<scope>): <description>

[optional body]

[optional footer]
```

Types:
- `feat`: A new feature
- `fix`: A bug fix
- `docs`: Documentation changes
- `style`: Code style changes (formatting, no logic change)
- `refactor`: Code refactoring
- `test`: Adding or updating tests
- `chore`: Maintenance tasks

Example:
```
feat(escrow): add multi-sig support for payment release

- Implement sender + platform co-signature requirement
- Add escrow account creation workflow

Closes #123
```

## Pull Request Process

### Before Submitting

1. **Run tests**:
   ```bash
   # Frontend
   cd apps/web && npm run test
   
   # Backend
   cd apps/api && cargo test
   ```

2. **Run linting and formatting**:
   ```bash
   # Frontend
   cd apps/web
   npm run lint
   npm run format
   
   # Backend
   cd apps/api
   cargo fmt
   cargo clippy
   ```

3. **Ensure all checks pass**:
   - TypeScript type checking
   - ESLint validation
   - Unit tests
   - Build compilation

### Creating a Pull Request

1. Push your branch to your fork:
   ```bash
   git push origin feature/your-feature-name
   ```

2. Open a Pull Request against the `develop` branch

3. Fill out the PR template completely:
   - Clear description of changes
   - Related issue number
   - Checklist confirmation

4. Wait for review and address feedback

### PR Review Criteria

Your PR will be reviewed based on:
- ✅ Code quality and readability
- ✅ Test coverage
- ✅ Documentation updates
- ✅ Following coding standards
- ✅ No breaking changes (or properly documented)

## Coding Standards

### Frontend (Next.js/React)

- Use TypeScript for all new code
- Follow ESLint and Prettier configurations
- Use functional components with hooks
- Write tests with Jest and React Testing Library
- Follow Next.js best practices

### Backend (Rust/Axum)

- Follow Rust style guidelines
- Use `cargo fmt` for formatting
- Run `cargo clippy` to catch common mistakes
- Write documentation for public APIs
- Use appropriate error handling with `thiserror`

### Smart Contracts (Stellar/Soroban)

- Follow Stellar SDK best practices
- Test thoroughly on Stellar testnet
- Document contract interfaces

## Reporting Bugs

Use the [Bug Report](.github/ISSUE_TEMPLATE/bug_report.md) template. Include:
- Clear description of the bug
- Steps to reproduce
- Expected vs actual behavior
- Screenshots (if applicable)
- Environment details

## Feature Requests

Use the [Feature Request](.github/ISSUE_TEMPLATE/feature_request.md) template. Include:
- Clear description of the feature
- Motivation and use cases
- Potential implementation approaches
- Mockups or diagrams (if applicable)

## Recognition

Contributors will be recognized in the [README.md](README.md#contributors).

---

Thank you for contributing to Domot!
