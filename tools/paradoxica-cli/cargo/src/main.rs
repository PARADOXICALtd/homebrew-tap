use std::{env, process};

fn main() {
    let args: Vec<_> = env::args()
        .skip(if env!("CARGO_BIN_NAME") == "cargo-paradoxica-cli" {
            2
        } else {
            1
        })
        .collect();
    if args.len() > 1 {
        eprintln!("Usage: paradoxica-cli [tool]");
        process::exit(2);
    }
    println!("paradoxica-cli {}", env!("CARGO_PKG_VERSION"));
    let name = args.first().map_or("", String::as_str);
    match name {
        "-V" | "--version" => return,
        "-h" | "--help" => return println!("Usage: paradoxica-cli [tool]"),
        _ => {}
    }
    let mut found = false;
    for row in include_str!("../tools.txt").lines() {
        if name.is_empty() || row.split_whitespace().take(2).any(|s| s == name) {
            println!("{row}");
            found = true;
        }
    }
    if !found {
        process::exit(2);
    }
}
