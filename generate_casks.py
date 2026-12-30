#!/usr/bin/env python3
"""
Generate/update Homebrew cask files for the Finch IDE family.

Usage:
  python3 generate_casks.py --version 1.2.3 --products-dir /path/to/finch-code/products --out Casks
  python3 generate_casks.py --version 1.2.3 --products-dir /path/to/finch-code/products --out Casks --sha256sums /path/to/sha256sums.txt

sha256sums.txt format (standard `sha256sum` output):
  <sha256>  finch-code-1.2.3-mac-arm64.dmg
  <sha256>  finch-code-1.2.3-mac-x64.dmg
  ...

When a SHA256 for an asset is not found, the cask uses `sha256 :no_check` for that arch.
"""
from __future__ import annotations

import argparse
import json
import re
from pathlib import Path


def ruby_str(s: str) -> str:
    return s.replace('\\', '\\\\').replace('"', '\\"')


def load_sha256sums(path: Path) -> dict[str, str]:
    out = {}
    for line in path.read_text().splitlines():
        line = line.strip()
        if not line:
            continue
        m = re.match(r'^([a-fA-F0-9]{64})\s+[* ]?(.+)$', line)
        if m:
            out[m.group(2).strip()] = m.group(1).lower()
    return out


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument('--version', required=True, help='Release version (e.g. 1.2.3)')
    ap.add_argument('--products-dir', required=True, help='Path to finch-code/products directory')
    ap.add_argument('--out', default='Casks', help='Output Casks directory')
    ap.add_argument('--sha256sums', default=None, help='Optional sha256sums.txt file')
    args = ap.parse_args()

    products_dir = Path(args.products_dir)
    out = Path(args.out)
    out.mkdir(parents=True, exist_ok=True)
    sums = load_sha256sums(Path(args.sha256sums)) if args.sha256sums else {}

    catalog = json.loads((products_dir / 'catalog.json').read_text())
    for slug in catalog['products']:
        p = json.loads((products_dir / f'{slug}.json').read_text())
        name = p['name']
        desc = p.get('tagline', '')
        app = p.get('productName', name)
        arm_asset = f"{slug}-{args.version}-mac-arm64.dmg"
        x64_asset = f"{slug}-{args.version}-mac-x64.dmg"
        arm_sha = sums.get(arm_asset)
        x64_sha = sums.get(x64_asset)
        arm_sha_line = f'    sha256 "{arm_sha}"' if arm_sha else '    sha256 :no_check'
        x64_sha_line = f'    sha256 "{x64_sha}"' if x64_sha else '    sha256 :no_check'

        cask = f'''cask "{slug}" do
  version "{args.version}"

  on_arm do
{arm_sha_line}
    url "https://github.com/finch-devsoft/finch-code/releases/download/v#{{version}}/{slug}-#{{version}}-mac-arm64.dmg"
  end
  on_intel do
{x64_sha_line}
    url "https://github.com/finch-devsoft/finch-code/releases/download/v#{{version}}/{slug}-#{{version}}-mac-x64.dmg"
  end

  name "{ruby_str(name)}"
  desc "{ruby_str(desc)}"
  homepage "https://finchcode.surge.sh"

  depends_on macos: ">= :monterey"

  app "{ruby_str(app)}.app"
end
'''
        (out / f'{slug}.rb').write_text(cask)
        print(f'wrote {out / (slug + ".rb")}')

if __name__ == '__main__':
    main()
