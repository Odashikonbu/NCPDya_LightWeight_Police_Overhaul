"""Check NCPDya's literal redscript translation keys without starting the game."""

import argparse
import re
import sys
from collections import Counter
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1] / "src/r6/scripts/NCPDya"
KEY = re.compile(r"NCPDya-[A-Za-z0-9]+(?:-[A-Za-z0-9]+)*")
REQUIRED = {
    "NCPDya-Name",
    "NCPDya-Settings-Debug",
    "NCPDya-Settings-DebugLog",
    "NCPDya-Settings-DebugLog-Tip",
}
STRING = r'"(?:\\.|[^"\\\n])*"'
COMMENTS = re.compile(rf'{STRING}|//[^\n]*|/\*[\s\S]*?\*/')
TEXT = re.compile(rf'this\.Text\(\s*"([^"]*)"\s*,\s*({STRING})\s*\)\s*;')
SLOT = re.compile(r"\{[0-9]+\}")
CASE = re.compile(r'case\s+n"([^"]+)"\s*:\s*return\s+new\s+(\w+)\s*\(\s*\)\s*;')
# Skip the stable setting ID or the game instance and mod ID, as appropriate.
DISPLAY = re.compile(r'''
    (?:
        (?:DVRCF_SchemaBuilder\.New|\.(?:Tab|Group|Section|Tip|Label|Loc))\s*\(
      | \.(?:Toggle|Slider|Stepper|Dropdown)\s*\(\s*"(?P<setting_id>[^"]*)"\s*,
      | DVRCF\.Register\s*\(\s*\w+\s*,\s*"[^"]+"\s*,
    )\s*"(?P<display_key>[^"]*)"
''', re.VERBOSE)


def strip_comments(source):
    def replace(match):
        token = match[0]
        return token if token.startswith('"') else " " + "\n" * token.count("\n")
    return COMMENTS.sub(replace, source)


def check(sources):
    errors = []
    tables = {}
    references = set()
    setting_ids = set()
    provider = strip_comments(sources.get("Localization/Provider.reds", ""))
    cases = CASE.findall(provider)
    languages = dict(cases)
    if len(languages) != len(cases):
        errors.append("Provider.reds: duplicate language code")
    if not re.search(r'GetFallback\(\)\s*->\s*CName\s*\{\s*return\s+n"en-us";', provider):
        errors.append("Provider.reds: expected en-us fallback")
    if not re.search(r'default:\s*return\s+null;', provider):
        errors.append("Provider.reds: expected null for unsupported languages")
    for code, name in (("en-us", "English"), ("jp-jp", "Japanese")):
        if languages.get(code) != "NCPDya" + name:
            errors.append(f"Provider.reds: invalid mapping for {code}")

    for path, source in sources.items():
        source = strip_comments(source)
        if not path.startswith("Localization/"):
            references.update(re.findall(r'"(NCPDya-[^"\n]*)"', source))
            # Validate display strings independently from the persistent IDs.
            for match in DISPLAY.finditer(source):
                display_key = match["display_key"]
                if not KEY.fullmatch(display_key):
                    errors.append(f"{path}: invalid display key {display_key!r}")
                setting_id = match["setting_id"]
                if setting_id is not None:
                    if not re.fullmatch(r"[a-z][A-Za-z0-9]*", setting_id):
                        errors.append(f"{path}: invalid setting ID {setting_id!r}")
                    if setting_id in setting_ids:
                        errors.append(f"{path}: duplicate setting ID {setting_id!r}")
                    setting_ids.add(setting_id)
            continue
        if path == "Localization/Provider.reds":
            continue

        name = Path(path).stem
        cls = "NCPDya" + name
        if not re.search(rf'\bclass\s+{re.escape(cls)}\s+extends\s+ModLocalizationPackage\b', source):
            errors.append(f"{path}: expected package {cls}")
        if cls not in languages.values():
            errors.append(f"{path}: package missing from Provider.reds")
        table = tables[name] = {}
        for number, line in enumerate(source.splitlines(), 1):
            line = line.strip()
            if not re.search(r'\bText\s*\(', line):
                continue
            where = f"{path}:{number}"
            match = TEXT.fullmatch(line)
            if not match:
                errors.append(f"{where}: expected one literal this.Text call per line")
                continue
            key, literal = match.groups()
            value = literal[1:-1]
            if not KEY.fullmatch(key):
                errors.append(f"{where}: invalid key {key!r}")
            if key in table:
                errors.append(f"{where}: duplicate {key}")
            if not value.strip():
                errors.append(f"{where}: empty value for {key}")
            if re.search(r"[{}]", SLOT.sub("", value)):
                errors.append(f"{where}: invalid placeholder in {key}")
            table[key] = Counter(SLOT.findall(value))

    packages = {"NCPDya" + name for name in tables}
    for code, cls in languages.items():
        if cls not in packages:
            errors.append(f"Provider.reds: missing package {cls} for {code}")
    english = tables.get("English", {})
    for key in sorted((REQUIRED | references) - english.keys()):
        errors.append(f"English.reds: missing {key}")
    for key in sorted(english.keys() - references):
        errors.append(f"English.reds: unused {key}")
    for name, table in tables.items():
        for key in sorted(english.keys() - table.keys()):
            errors.append(f"{name}.reds: missing {key}")
        for key in sorted(table.keys() - english.keys()):
            errors.append(f"{name}.reds: unknown {key}")
        for key in sorted(english.keys() & table.keys()):
            if english[key] != table[key]:
                errors.append(f"{name}.reds: placeholder mismatch for {key}")
    return errors, len(english), len(tables)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--root", type=Path, default=ROOT, help="NCPDya source directory")
    root = parser.parse_args().root
    try:
        sources = {p.relative_to(root).as_posix(): p.read_text(encoding="utf-8-sig")
                   for p in sorted(root.rglob("*.reds"))}
    except (OSError, UnicodeError) as error:
        print(error, file=sys.stderr)
        return 1
    errors, keys, languages = check(sources)
    if errors:
        for error in errors:
            print(error, file=sys.stderr)
        return 1
    print(f"OK: {keys} keys, {languages} language packages")
    return 0


if __name__ == "__main__":
    sys.exit(main())
