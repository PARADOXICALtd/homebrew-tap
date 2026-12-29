use std::{env, process::ExitCode};

const USAGE: &str = "Usage: paradoxicai context WINDOW USED REPLY\nAll three counts are in tokens. No model is called.";

fn main() -> ExitCode {
    let args: Vec<_> = env::args()
        .skip(if env!("CARGO_BIN_NAME") == "cargo-paradoxicai" {
            2
        } else {
            1
        })
        .collect();
    if args == ["--version"] || args == ["-V"] {
        println!("paradoxicai {}", env!("CARGO_PKG_VERSION"));
        return ExitCode::SUCCESS;
    }
    if args.is_empty() || args == ["--help"] || args == ["-h"] {
        println!("{USAGE}");
        return ExitCode::SUCCESS;
    }
    if args.len() == 4 && args[0] == "context" {
        let counts: Option<Vec<u32>> = args[1..]
            .iter()
            .map(|s| {
                if s.bytes().all(|b| b.is_ascii_digit()) {
                    s.parse().ok()
                } else {
                    None
                }
            })
            .collect();
        if let Some(c) = counts {
            if c[0] > 0 {
                let space = i64::from(c[0]) - i64::from(c[1]) - i64::from(c[2]);
                if space < 0 {
                    println!("Over budget by {} tokens", -space);
                    return ExitCode::FAILURE;
                }
                println!("Available for input: {space} tokens");
                return ExitCode::SUCCESS;
            }
        }
    }
    eprintln!("{USAGE}");
    ExitCode::from(2)
}
