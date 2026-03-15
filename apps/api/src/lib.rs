//! Domot API Library
//!
//! A Rust Axum API for the Decentralized Delivery Network

pub mod routes;

use axum::Router;

/// Main application type
pub struct AppState {
    // Add database connection pool, Stellar client, etc.
}

/// Build the application router
pub fn build_app() -> Router {
    Router::new()
        .merge(routes::deliveries::router())
        .merge(routes::users::router())
        .merge(routes::escrow::router())
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn test_build_app() {
        let _app = build_app();
    }
}
