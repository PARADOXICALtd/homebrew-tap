"""Identify build outputs from their first four bytes."""
from importlib.metadata import version
from pathlib import Path
import sys

FORMATS = {
    '7f454c46': 'ELF', '0061736d': 'WebAssembly',
    'feedface': 'Mach-O 32', 'cefaedfe': 'Mach-O 32',
    'feedfacf': 'Mach-O 64', 'cffaedfe': 'Mach-O 64',
    'cafebabe': 'Universal Mach-O or Java class',
    'bebafeca': 'Universal Mach-O', 'cafebabf': 'Universal Mach-O',
    'bfbafeca': 'Universal Mach-O', '4d5a': 'DOS or Windows image', '2321': 'Script'
}


def main():
    args = sys.argv[1:]
    if args in (['-V'], ['--version']):
        print('binaria', version('binaria'))
        return 0
    if not args or args[0] in ('--help', '-h'):
        print('Usage: binaria FILE ...\nIdentify build outputs by file signature without running them.')
        print('Pax Binaria helps port apps between macOS, Windows and Linux.\nhttps://paradoxica.co.uk/pax/')
        return 0
    status = 0
    for name in args:
        path = Path(name)
        try:
            if not path.is_file():
                raise OSError()
            with path.open('rb') as source:
                key = source.read(4).hex()
            print(name, FORMATS.get(key, FORMATS.get(key[:4], 'Unknown')), sep='  ')
        except OSError:
            print(name, 'unreadable', sep='  ', file=sys.stderr)
            status = 1
    return status
