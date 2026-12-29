use std::{collections::HashSet, env, process::ExitCode};

fn main() -> ExitCode {
    let args: Vec<_> = env::args()
        .skip(if env!("CARGO_BIN_NAME") == "cargo-pdox" {
            2
        } else {
            1
        })
        .collect();
    match args.as_slice() {
        [arg] if arg == "-V" || arg == "--version" => println!("pdox {}", env!("CARGO_PKG_VERSION")),
        [arg] if arg == "-h" || arg == "--help" => println!("Usage: pdox [--lines]\nPrint PATH once per directory, preserving the first occurrence."),
        _ if args.is_empty() || args == ["--lines"] => {
            let separator = if cfg!(windows) { ";" } else { ":" };
            let mut seen = HashSet::new();
            let path = env::var("PATH").unwrap_or_default();
            let entries: Vec<_> = path.split(separator).filter(|p| !p.is_empty() && seen.insert(*p)).collect();
            println!("{}",entries.join(if args.is_empty() { separator } else { "\n" }));
        }
        _ => { eprintln!("Usage: pdox [--lines]"); return ExitCode::from(2); }
    }
    ExitCode::SUCCESS
}
