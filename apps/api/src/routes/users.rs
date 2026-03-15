//! User Routes

use axum::{routing::get, Router};

pub fn router() -> Router {
    Router::new()
        .route("/api/users", get(list_users))
        .route("/api/users", axum::routing::post(create_user))
}

async fn list_users() -> &'static str {
    "List of users"
}

async fn create_user() -> &'static str {
    "Create user"
}
