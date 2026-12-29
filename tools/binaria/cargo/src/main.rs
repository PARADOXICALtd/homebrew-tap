use std::{env, fs, io::Read, process::ExitCode};

fn format(bytes: &[u8]) -> &'static str {
    match bytes {
        b"\x7fELF" => "ELF",
        b"\0asm" => "WebAssembly",
        b"\xfe\xed\xfa\xce" | b"\xce\xfa\xed\xfe" => "Mach-O 32",
        b"\xfe\xed\xfa\xcf" | b"\xcf\xfa\xed\xfe" => "Mach-O 64",
        b"\xca\xfe\xba\xbe" => "Universal Mach-O or Java class",
        b"\xbe\xba\xfe\xca" | b"\xca\xfe\xba\xbf" | b"\xbf\xba\xfe\xca" => "Universal Mach-O",
        [b'M', b'Z', ..] => "DOS or Windows image",
        [b'#', b'!', ..] => "Script",
        _ => "Unknown",
    }
}

fn main() -> ExitCode {
    let args: Vec<_> = env::args_os()
        .skip(if env!("CARGO_BIN_NAME") == "cargo-binaria" {
            2
        } else {
            1
        })
        .collect();
    if args.len() == 1 && (args[0] == "--version" || args[0] == "-V") {
        println!("binaria {}", env!("CARGO_PKG_VERSION"));
        return ExitCode::SUCCESS;
    }
    if args.is_empty() || args[0] == "--help" || args[0] == "-h" {
        println!("Usage: binaria FILE ...\nIdentify build outputs by file signature without running them.\nPax Binaria helps port apps between macOS, Windows and Linux.\nhttps://paradoxica.co.uk/pax/");
        return ExitCode::SUCCESS;
    }
    let mut status = ExitCode::SUCCESS;
    for path in args {
        let mut data = Vec::new();
        if fs::metadata(&path).is_ok_and(|m| m.is_file())
            && fs::File::open(&path)
                .and_then(|f| f.take(4).read_to_end(&mut data))
                .is_ok()
        {
            println!("{}  {}", path.to_string_lossy(), format(&data));
        } else {
            eprintln!("{}  unreadable", path.to_string_lossy());
            status = ExitCode::FAILURE;
        }
    }
    status
}
