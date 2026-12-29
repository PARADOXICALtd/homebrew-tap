use std::{env, process::ExitCode};

fn main() -> ExitCode {
    let mut args = env::args().skip(if env!("CARGO_BIN_NAME") == "cargo-paradoxica" {
        2
    } else {
        1
    });
    let query = args.next().unwrap_or_default();
    if args.next().is_some() {
        eprintln!("Usage: paradoxica [tool]");
        return ExitCode::from(2);
    }
    println!("paradoxica {}", env!("CARGO_PKG_VERSION"));
    match query.as_str() {
        "--version" | "-V" => return ExitCode::SUCCESS,
        "--help" | "-h" => {
            println!("Usage: paradoxica [tool]\nFind a tool by command or package ID. Nothing is installed.");
            return ExitCode::SUCCESS;
        }
        _ => {}
    }
    let mut found = false;
    for line in include_str!("../packages.txt").lines() {
        let fields: Vec<_> = line.split_whitespace().collect();
        if query.is_empty() {
            println!("{:<18} {}", fields[0], fields[1]);
        } else if fields.contains(&query.as_str()) {
            found = true;
            let [name, cmd, npm, cargo, python, gem] = fields.as_slice() else {
                unreachable!()
            };
            println!("Run        {cmd}\nHomebrew   brew install paradoxicaltd/tap/{name}");
            println!("Package IDs (publication varies)\nnpm/Bun    {npm}\nCargo      {cargo}\nPyPI       {python}\nRubyGems   {gem}");
            println!("https://github.com/PARADOXICALtd/homebrew-tap/tree/main/tools/{name}");
        }
    }
    if !query.is_empty() && !found {
        eprintln!("Unknown tool. Run paradoxica to list the directory.");
        return ExitCode::from(2);
    }
    ExitCode::SUCCESS
}
