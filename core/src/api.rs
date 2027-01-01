use std::io::Read;
use std::time::{Duration, Instant};

#[derive(Debug, Clone)]
pub struct RequestResult {
    pub ok: bool,
    pub status_code: u16,
    pub elapsed_ms: u64,
    pub body: String,
    pub error: String,
}

#[flutter_rust_bridge::frb(sync)]
pub fn core_version() -> String {
    env!("CARGO_PKG_VERSION").to_string()
}

pub fn execute_request(
    base_url: String,
    path: String,
    method: String,
    token: String,
) -> RequestResult {
    let started = Instant::now();
    let trimmed_base = base_url.trim().trim_end_matches('/');
    if !trimmed_base.starts_with("http://") && !trimmed_base.starts_with("https://") {
        return RequestResult {
            ok: false,
            status_code: 0,
            elapsed_ms: 0,
            body: String::new(),
            error: "Base URL must start with http:// or https://".to_string(),
        };
    }

    let trimmed_path = path.trim();
    let full_url = if trimmed_path.is_empty() {
        trimmed_base.to_string()
    } else if trimmed_path.starts_with('/') {
        format!("{trimmed_base}{trimmed_path}")
    } else {
        format!("{trimmed_base}/{trimmed_path}")
    };

    let upper_method = method.trim().to_uppercase();
    if !matches!(
        upper_method.as_str(),
        "GET" | "POST" | "PUT" | "PATCH" | "DELETE"
    ) {
        return RequestResult {
            ok: false,
            status_code: 0,
            elapsed_ms: 0,
            body: String::new(),
            error: format!("Unsupported HTTP method: {upper_method}"),
        };
    }

    let agent = ureq::AgentBuilder::new()
        .timeout_connect(Duration::from_secs(10))
        .timeout_read(Duration::from_secs(20))
        .build();

    let mut req = agent
        .request(&upper_method, &full_url)
        .set("User-Agent", "Orbit-Eagle/0.1")
        .set("Accept", "application/json, text/plain, */*");

    let trimmed_token = token.trim();
    if !trimmed_token.is_empty() {
        req = req.set("Authorization", &format!("Bearer {trimmed_token}"));
    }

    let response = match req.call() {
        Ok(resp) => resp,
        Err(ureq::Error::Status(_code, resp)) => resp,
        Err(ureq::Error::Transport(err)) => {
            return RequestResult {
                ok: false,
                status_code: 0,
                elapsed_ms: started.elapsed().as_millis() as u64,
                body: String::new(),
                error: err.to_string(),
            };
        }
    };

    let status_code = response.status();
    let mut raw = String::new();
    let mut reader = response.into_reader().take(64 * 1024);
    if let Err(err) = reader.read_to_string(&mut raw) {
        return RequestResult {
            ok: false,
            status_code,
            elapsed_ms: started.elapsed().as_millis() as u64,
            body: String::new(),
            error: format!("Failed to read response: {err}"),
        };
    }

    let formatted = format_response_body(&raw);
    RequestResult {
        ok: (200..300).contains(&status_code),
        status_code,
        elapsed_ms: started.elapsed().as_millis() as u64,
        body: formatted,
        error: String::new(),
    }
}

fn format_response_body(raw: &str) -> String {
    let trimmed = raw.trim();
    if trimmed.is_empty() {
        return "(empty response)".to_string();
    }
    if let Ok(json_val) = serde_json::from_str::<serde_json::Value>(trimmed) {
        if let Ok(pretty) = serde_json::to_string_pretty(&json_val) {
            return pretty;
        }
    }
    trimmed.to_string()
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn core_version_matches_crate() {
        assert_eq!(core_version(), "0.1.0");
    }

    #[test]
    fn rejects_invalid_base_url() {
        let res = execute_request(
            "ftp://example.invalid".to_string(),
            "/health".to_string(),
            "GET".to_string(),
            String::new(),
        );
        assert!(!res.ok);
        assert!(res.error.contains("http:// or https://"));
    }

    #[test]
    fn rejects_invalid_method() {
        let res = execute_request(
            "https://example.invalid".to_string(),
            "/".to_string(),
            "TRACE".to_string(),
            String::new(),
        );
        assert!(!res.ok);
        assert!(res.error.contains("Unsupported HTTP method"));
    }

    #[test]
    fn formats_json_pretty() {
        let out = format_response_body(r#"{"ok":true,"count":2}"#);
        assert!(out.contains('\n'));
        assert!(out.contains("\"ok\": true"));
    }
}
