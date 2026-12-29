// Inspect PATH without ever executing a discovered program.
use std::{env, fs, path::Path, process::ExitCode};

fn executable(path: &Path) -> bool {
    let Ok(meta) = fs::metadata(path) else {
        return false;
    };
    if !meta.is_file() {
        return false;
    }
    #[cfg(unix)]
    {
        use std::os::unix::fs::PermissionsExt;
        meta.permissions().mode() & 0o111 != 0
    }
    #[cfg(not(unix))]
    {
        true
    }
}

fn main() -> ExitCode {
    let names: Vec<_> = env::args()
        .skip(if env!("CARGO_BIN_NAME") == "cargo-paxdox" {
            2
        } else {
            1
        })
        .collect();
    if names.is_empty() || matches!(names[0].as_str(), "--version" | "-V" | "--help" | "-h") {
        println!("paxdox {}", env!("CARGO_PKG_VERSION"));
        if !matches!(names.first().map(String::as_str), Some("--version" | "-V")) {
            println!("Usage: paxdox COMMAND ...\nList executable paths in search order and flag collisions.");
        }
        return ExitCode::SUCCESS;
    }
    let mut status = ExitCode::SUCCESS;
    let path = env::var_os("PATH").unwrap_or_default();
    for name in names {
        if name.is_empty() || name == "." || name == ".." || name.contains(['/', '\\', ':']) {
            eprintln!("Expected a command name without a path.");
            return ExitCode::from(2);
        }
        let suffixes: &[&str] = if cfg!(windows) && Path::new(&name).extension().is_none() {
            &[".com", ".exe", ".bat", ".cmd"]
        } else {
            &[""]
        };
        let mut seen = Vec::new();
        for dir in env::split_paths(&path).filter(|d| !d.as_os_str().is_empty()) {
            for suffix in suffixes {
                let p = dir.join(format!("{name}{suffix}"));
                if executable(&p) && !seen.contains(&p) {
                    println!(
                        "{}  {}  {}",
                        name,
                        if seen.is_empty() { "first" } else { "also" },
                        p.display()
                    );
                    seen.push(p);
                }
            }
        }
        if seen.is_empty() {
            println!("{name}  missing");
            status = ExitCode::FAILURE;
        }
    }
    status
}
