# Domot - Decentralized Delivery Network

<p align="center">
  <img src="https://img.shields.io/badge/Stellar-Network-blue" alt="Stellar Network">
  <img src="https://img.shields.io/badge/License-Apache%202.0-green" alt="License">
  <img src="https://img.shields.io/badge/Contributions-Welcome-orange" alt="Contributions">
</p>

> A decentralized delivery network built on the Stellar blockchain where freelance couriers provide delivery services coordinated via blockchain technology.

## Table of Contents
- [About](#about)
- [Architecture](#architecture)
- [Repository Structure](#repository-structure)
- [Tech Stack](#tech-stack)
- [Getting Started](#getting-started)
- [Development Workflow](#development-workflow)
- [Branch Strategy](#branch-strategy)
- [Contributing](#contributing)
- [Security](#security)
- [License](#license)

## About

Domot is a decentralized delivery network (DePIN) that enables:
- **Senders** to post delivery jobs and lock payments in escrow
- **Couriers** to accept jobs and deliver packages
- **Escrow** system that releases payment upon delivery confirmation

### How It Works

```
1. Sender creates a delivery request
2. Courier accepts the job
3. Sender deposits payment into escrow
4. Courier delivers the package
5. Sender confirms delivery
6. Payment is released to courier
```

## Architecture

```
┌─────────────────────────────────────────────────────────────┐
│                        Frontend (Next.js)                     │
│   ┌─────────────┐  ┌─────────────┐  ┌─────────────────────┐ │
│   │   Wallet    │  │  Job Board  │  │  Delivery Tracking │ │
│   │  Connection │  │             │  │                     │ │
│   └─────────────┘  └─────────────┘  └─────────────────────┘ │
└────────────────────────────┬────────────────────────────────┘
                             │ REST API
                             ▼
┌─────────────────────────────────────────────────────────────┐
│                      Backend (Rust/Axum)                     │
│   ┌─────────────┐  ┌─────────────┐  ┌─────────────────────┐ │
│   │   Job       │  │   Escrow    │  │      User           │ │
│   │  Management │  │  Management │  │    Management       │ │
│   └─────────────┘  └─────────────┘  └─────────────────────┘ │
└────────────────────────────┬────────────────────────────────┘
                             │ Database
                             ▼
┌─────────────────────────────────────────────────────────────┐
│                      PostgreSQL Database                      │
└────────────────────────────┬────────────────────────────────┘
                             │ Stellar SDK
                             ▼
┌─────────────────────────────────────────────────────────────┐
│                    Stellar Blockchain                         │
│   ┌─────────────────────────────────────────────────────┐   │
│   │              Escrow Account (Multi-sig)              │   │
│   │  Sender Signature + Platform Signature = Release   │   │
│   └─────────────────────────────────────────────────────┘   │
└─────────────────────────────────────────────────────────────┘
```

## Repository Structure

```
domot/
├── apps/
│   ├── web/                      # Next.js frontend application
│   │   ├── src/
│   │   │   ├── app/              # Next.js App Router pages
│   │   │   │   ├── page.tsx      # Landing page
│   │   │   │   ├── dashboard/    # User dashboard
│   │   │   │   ├── jobs/         # Job listing and creation
│   │   │   │   └── wallet/        # Wallet connection
│   │   │   ├── components/       # React components
│   │   │   │   ├── ui/           # Reusable UI components
│   │   │   │   ├── wallet/       # Wallet components
│   │   │   │   └── delivery/     # Delivery-specific components
│   │   │   ├── hooks/           # Custom React hooks
│   │   │   ├── lib/             # Utility functions
│   │   │   └── types/           # TypeScript type definitions
│   │   ├── public/              # Static assets
│   │   ├── styles/              # Global styles
│   │   ├── tests/               # Test files
│   │   └── package.json         # Dependencies
│   │
│   └── api/                      # Rust Axum backend API
│       ├── src/
│       │   ├── routes/          # API route handlers
│       │   │   ├── deliveries.rs # Delivery CRUD operations
│       │   │   ├── escrow.rs     # Escrow management
│       │   │   ├── users.rs      # User management
│       │   │   └── wallets.rs    # Wallet operations
│       │   ├── models/          # Data models
│       │   ├── services/        # Business logic
│       │   ├── middleware/      # Axum middleware
│       │   ├── errors/          # Error handling
│       │   ├── db/              # Database connection and migrations
│       │   ├── stellar/         # Stellar SDK integration
│       │   ├── lib.rs           # Library entry point
│       │   └── main.rs          # Application entry point
│       ├── migrations/          # SQL migrations
│       ├── tests/               # Integration tests
│       ├── Cargo.toml           # Rust dependencies
│       └── .env.example         # Environment variables template
│
├── packages/
│   ├── shared/                   # Shared utilities
│   │   ├── src/
│   │   │   ├── constants.ts     # Shared constants
│   │   │   ├── helpers.ts       # Helper functions
│   │   │   └── validation.ts    # Validation utilities
│   │   └── package.json
│   │
│   ├── types/                    # Shared TypeScript types
│   │   ├── src/
│   │   │   ├── delivery.ts      # Delivery types
│   │   │   ├── user.ts          # User types
│   │   │   ├── escrow.ts        # Escrow types
│   │   │   └── api.ts           # API response types
│   │   └── package.json
│   │
│   └── escrow/                   # Escrow contract SDK
│       ├── src/
│       │   ├── index.ts         # Escrow SDK exports
│       │   ├── create.ts        # Create escrow
│       │   ├── release.ts       # Release funds
│       │   └── cancel.ts        # Cancel escrow
│       └── package.json
│
├── contracts/
│   └── stellar-escrow/           # Soroban smart contract
│       ├── src/
│       │   └── lib.rs           # Contract logic
│       ├── Cargo.toml
│       └── wasm/                # Compiled WASM
│
├── .github/
│   ├── workflows/
│   │   ├── ci.yml              # CI pipeline (lint, test, build)
│   │   └── deploy.yml          # CD pipeline
│   │
│   ├── ISSUE_TEMPLATE/
│   │   ├── bug_report.md       # Bug report template
│   │   └── feature_request.md # Feature request template
│   │
│   └── PULL_REQUEST_TEMPLATE.md # PR template
│
├── docs/
│   ├── api/
│   │   └── README.md           # API documentation
│   ├── stellar/
│   │   └── ESCROW.md           # Escrow mechanism docs
│   └── DEPLOYMENT.md           # Deployment guide
│
├── scripts/
│   ├── setup.sh                # Development setup script
│   ├── migrate.sh              # Database migration script
│   └── deploy.sh               # Deployment script
│
├── .gitignore
├── CONTRIBUTING.md              # Contribution guidelines
├── LICENSE                      # Apache 2.0 License
├── README.md                    # This file
└── package.json                 # Workspace configuration
```

## Tech Stack

| Layer | Technology |
|-------|------------|
| **Frontend** | Next.js 14, React 18, TypeScript |
| **Backend** | Rust, Axum, Tokio |
| **Database** | PostgreSQL 16, SQLx |
| **Blockchain** | Stellar SDK, Soroban |
| **Authentication** | Stellar Wallet (Freighter) |
| **Testing** | Jest, React Testing Library, Cargo Test |
| **CI/CD** | GitHub Actions |

## Getting Started

### Prerequisites

- Node.js 18+
- Rust 1.80+
- PostgreSQL 16+
- Docker (optional)

### Local Development Setup

1. **Clone the repository**:
   ```bash
   git clone https://github.com/yourusername/domot.git
   cd domot
   ```

2. **Set up the database**:
   ```bash
   # Using Docker
   docker run -d \
     --name domot-db \
     -e POSTGRES_USER=domot \
     -e POSTGRES_PASSWORD=domot \
     -e POSTGRES_DB=domot \
     -p 5432:5432 \
     postgres:16
   ```

3. **Set up the backend**:
   ```bash
   cd apps/api
   cp .env.example .env
   # Edit .env with your database URL and Stellar credentials
   cargo run
   ```

4. **Set up the frontend**:
   ```bash
   cd apps/web
   cp .env.example .env.local
   npm install
   npm run dev
   ```

5. **Access the application**:
   - Frontend: http://localhost:3000
   - API: http://localhost:8080

## Development Workflow

### Branch Strategy

```
main (production)
  │
  │   ← Production releases only
  │   ← Protected branch
  │
  ▼
develop (staging)
  │
  │   ← Integration branch
  │   ← Protected branch
  │
  ├── feature/add-wallet-connection
  ├── feature/delivery-tracking
  ├── fix/escrow-bug
  └── docs/update-api
```

| Branch | Purpose | Who |
|--------|---------|-----|
| `main` | Production code | Only via PR from develop |
| `develop` | Staging/development | Only via PR from feature branches |
| `feature/*` | New features | Contributors |
| `fix/*` | Bug fixes | Contributors |
| `docs/*` | Documentation | Contributors |
| `refactor/*` | Code refactoring | Contributors |

### Making Changes

1. **Create a feature branch**:
   ```bash
   git checkout -b feature/your-feature-name
   ```

2. **Make your changes** and commit:
   ```bash
   git add .
   git commit -m "feat: add wallet connection feature"
   ```

3. **Push and create PR**:
   ```bash
   git push origin feature/your-feature-name
   ```

4. **Open a Pull Request** against `develop`

5. **Wait for CI checks** to pass

6. **Request review** from maintainers

## Contributing

We welcome contributions! Please read our [Contributing Guide](CONTRIBUTING.md) for details.

### Good First Issues

Looking for a way to contribute? Check out our [good first issues](https://github.com/yourusername/domot/labels/good%20first%20issue):

- [ ] Add input validation to delivery creation form
- [ ] Implement wallet balance display
- [ ] Add loading states to UI components
- [ ] Write unit tests for escrow service
- [ ] Improve error messages in API

### Contributors

Thanks to all our contributors!

## Security

For security vulnerabilities, please contact us directly at security@domot.network instead of opening an issue.

### Security Measures

- Multi-signature escrow accounts
- Input validation on all endpoints
- Rate limiting on API
- HTTPS only in production

## License

This project is licensed under the Apache License 2.0 - see the [LICENSE](LICENSE) file for details.

---

<p align="center">Built with ⭐ on Stellar Network</p>
