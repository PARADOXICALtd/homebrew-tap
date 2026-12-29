use std::{env, process::ExitCode};

fn flags(mode: u16) -> String {
    let mut chars = *b"rwxrwxrwx";
    for (index, flag) in chars.iter_mut().enumerate() {
        if mode & (1 << (8 - index)) == 0 {
            *flag = b'-';
        }
    }
    for (bit, pos, special) in [(0o4000, 2, b's'), (0o2000, 5, b's'), (0o1000, 8, b't')] {
        if mode & bit != 0 {
            chars[pos] = if chars[pos] == b'x' {
                special
            } else {
                special.to_ascii_uppercase()
            };
        }
    }
    chars.into_iter().map(char::from).collect()
}

fn main() -> ExitCode {
    let args: Vec<_> = env::args()
        .skip(if env!("CARGO_BIN_NAME") == "cargo-p555dox" {
            2
        } else {
            1
        })
        .collect();
    let usage = "Usage: p555dox 555 [644 755 ...]";
    match args.as_slice() {
        [arg] if arg == "--version" || arg == "-V" => {
            println!("p555dox {}", env!("CARGO_PKG_VERSION"))
        }
        _ if args.is_empty() || args == ["--help"] || args == ["-h"] => println!("{usage}"),
        _ if args.iter().any(|a| {
            !(3..=4).contains(&a.len()) || !a.bytes().all(|c| (b'0'..=b'7').contains(&c))
        }) =>
        {
            eprintln!("{usage}");
            return ExitCode::from(2);
        }
        _ => {
            for arg in args {
                let mode = u16::from_str_radix(&arg, 8).expect("validated octal mode");
                println!("{arg}  {}", flags(mode));
            }
        }
    }
    ExitCode::SUCCESS
}
