//! Escrow Routes

use axum::{routing::get, Router};

pub fn router() -> Router {
    Router::new()
        .route("/api/escrow", get(list_escrows))
        .route("/api/escrow", axum::routing::post(create_escrow))
}

async fn list_escrows() -> &'static str {
    "List of escrows"
}

async fn create_escrow() -> &'static str {
    "Create escrow"
}
