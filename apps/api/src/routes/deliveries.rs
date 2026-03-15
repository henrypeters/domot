//! Delivery Routes

use axum::{routing::get, Router};

pub fn router() -> Router {
    Router::new()
        .route("/api/deliveries", get(list_deliveries))
        .route("/api/deliveries", axum::routing::post(create_delivery))
}

async fn list_deliveries() -> &'static str {
    "List of deliveries"
}

async fn create_delivery() -> &'static str {
    "Create delivery"
}
