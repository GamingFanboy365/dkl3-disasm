#!/usr/bin/env python3
"""Turn the Markdown articles in wiki/ into MediaWiki pages, and check them.

usage: build_wiki.py [--check] [--pictures VERSION_ASSETS]

  (nothing)            check all articles, then write wiki/mediawiki/ and the two indexes (needs pandoc)
  --check              only look for broken links and missing parts
  --pictures DIR       copy the pictures the articles name out of the extracted assets (normally "assets")
                       to wiki/pictures/, under the file names the MediaWiki pages use. They come from your
                       own ROM and are ignored by git.

An article starts with "# Title" and may hold these comments:
  <!-- categories: A, B -->             categories on the MediaWiki page
  <!-- image: PATH | CAPTION -->        a picture, as a path inside assets/
  <!-- infobox -->                      the next table is the box at the right-hand side
"""
import argparse, concurrent.futures, os, re, shutil, subprocess, sys

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
WIKI = os.path.join(ROOT, 'wiki')
KINDS = ('casual', 'technical')
LINK = re.compile(r'(?<!!)\[([^\]]*)\]\(([^)\s]+)\)')


def load():
    pages = {}
    for kind in KINDS:
        folder = os.path.join(WIKI, kind)
        for name in sorted(os.listdir(folder)):
            if name.endswith('.md'):
                text = open(os.path.join(folder, name), encoding='utf-8').read()
                title = re.match(r'# (.+)\n', text)
                pages[kind, name] = (title[1].strip() if title else None, text)
    return pages


def target(kind, link):
    """(kind, file) of a link to an article, or None for any other link."""
    path = os.path.normpath(os.path.join(kind, link.split('#')[0]))
    parts = path.split(os.sep)
    return tuple(parts) if len(parts) == 2 and parts[0] in KINDS else None


def anchors(text):
    heads = re.findall(r'^#+ (.+)$', text, re.M)
    return {re.sub(r'[^\w\- ]', '', re.sub(r'\[([^\]]*)\]\([^)]*\)', r'\1', h).lower()).replace(' ', '-') for h in heads}


def check(pages):
    bad = []
    titles = {}
    for (kind, name), (title, text) in pages.items():
        where = '%s/%s' % (kind, name)
        if not title:
            bad.append(where + ': no "# Title" in the first line')
        if title in titles:
            bad.append('%s: same title as %s' % (where, titles[title]))
        titles[title] = where
        if '<!-- categories:' not in text:
            bad.append(where + ': no categories')
        for label, link in LINK.findall(text):
            if re.match(r'https?://', link):
                continue
            if link.startswith('#'):
                if link[1:] not in anchors(text):
                    bad.append('%s: no heading %s' % (where, link))
                continue
            to = target(kind, link)
            if to:
                if to not in pages:
                    bad.append('%s: no article %s' % (where, link))
                elif '#' in link and link.split('#')[1] not in anchors(pages[to][1]):
                    bad.append('%s: no heading %s' % (where, link))
            elif not os.path.exists(os.path.join(WIKI, kind, link.split('#')[0])):
                bad.append('%s: no file %s' % (where, link))
    return bad


def picture_name(title, path):
    return 'DKL3 %s%s' % (re.sub(r'[\\/:*?"<>|#\[\]{}]', '', title), os.path.splitext(path)[1])


def mediawiki(kind, name, pages):
    title, text = pages[kind, name]
    head = []
    image = re.search(r'<!-- image: *(\S+) *\| *(.*?) *-->', text)
    if image:
        head.append('[[File:%s|thumb|left|%s]]' % (picture_name(title, image[1]), image[2]))
    cats = re.search(r'<!-- categories: *(.*?) *-->', text)
    text = text.split('\n', 1)[1]
    # links between articles become [[Title|text]]; pandoc must not touch them
    links = []

    def link(m):
        to = target(kind, m[2])
        if m[2].startswith('#') or re.match(r'https?://', m[2]):
            return m[0]
        if not to or to not in pages:
            return m[1]  # a file of the repository: keep the words only
        goal = pages[to][0]
        links.append('[[%s]]' % goal if goal == m[1] else '[[%s|%s]]' % (goal, m[1]))
        return 'WIKILINK%dX' % (len(links) - 1)
    text = LINK.sub(link, text)
    text = text.replace('<!-- infobox -->', 'INFOBOXHERE\n')
    text = re.sub(r'<!--.*?-->\n?', '', text, flags=re.S)
    out = subprocess.run(['pandoc', '-f', 'gfm', '-t', 'mediawiki', '--wrap=none'], input=text, text=True,
                         capture_output=True, check=True).stdout
    out = re.sub(r'WIKILINK(\d+)X', lambda m: links[int(m[1])], out)
    out = re.sub(r'<span id="[^"]*"></span>\n', '', out)
    out = re.sub(r'\{\|(?: class="wikitable")?', '{| class="wikitable"', out)
    out = re.sub(r'INFOBOXHERE\n+\{\| class="wikitable"', '{| class="wikitable" style="float:right; margin-left:1em; clear:right"', out)
    out = '\n'.join(head) + ('\n' if head else '') + out.strip() + '\n'
    if cats:
        out += '\n' + '\n'.join('[[Category:%s]]' % c.strip() for c in cats[1].split(',')) + '\n'
    return out


def index(pages):
    """wiki/README.md: every article by category."""
    groups = {}
    for (kind, name), (title, text) in pages.items():
        for c in re.search(r'<!-- categories: *(.*?) *-->', text)[1].split(','):
            groups.setdefault(kind, {}).setdefault(c.strip(), []).append((title, name))
    intro = open(os.path.join(WIKI, 'intro.md'), encoding='utf-8').read().strip()
    out = [intro, '']
    for kind, head in (('casual', "Players' articles"), ('technical', 'Technical articles')):
        out += ['## ' + head, '']
        rest = groups.get(kind, {})
        for c in sorted(rest, key=lambda c: (c in ('Technical',), c)):
            if c == 'Technical':
                continue
            out += ['**%s:** ' % c + ' · '.join('[%s](%s/%s)' % (t.replace(' (technical)', ''), kind, n)
                                                for t, n in sorted(rest[c])), '']
        only = {(t, n) for t, n in rest.get('Technical', [])} - {x for c, v in rest.items() if c != 'Technical' for x in v}
        if only:
            out += ['**Other:** ' + ' · '.join('[%s](%s/%s)' % (t, kind, n) for t, n in sorted(only)), '']
    return '\n'.join(out)


def main():
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument('--check', action='store_true')
    ap.add_argument('--pictures', metavar='DIR')
    a = ap.parse_args()
    pages = load()
    if a.pictures:
        out = os.path.join(WIKI, 'pictures')
        os.makedirs(out, exist_ok=True)
        done = missing = 0
        for title, text in pages.values():
            m = re.search(r'<!-- image: *(\S+) *\|', text)
            if m:
                src = os.path.join(a.pictures, m[1])
                if os.path.exists(src):
                    shutil.copy(src, os.path.join(out, picture_name(title, m[1])))
                    done += 1
                else:
                    missing += 1
                    print('missing', src)
        print('%d pictures in %s, %d missing' % (done, out, missing))
        return 1 if missing else 0
    bad = check(pages)
    for b in bad:
        print(b)
    print('%d articles, %d problems' % (len(pages), len(bad)))
    if a.check or bad:
        return 1 if bad else 0
    for kind in KINDS:
        folder = os.path.join(WIKI, 'mediawiki', kind)
        os.makedirs(folder, exist_ok=True)
        want = {re.sub(r'\.md$', '.mediawiki', n) for k, n in pages if k == kind}
        for old in set(os.listdir(folder)) - want:
            if old.endswith('.mediawiki'):
                os.remove(os.path.join(folder, old))

    def write(key):
        kind, name = key
        with open(os.path.join(WIKI, 'mediawiki', kind, name[:-3] + '.mediawiki'), 'w', encoding='utf-8') as f:
            f.write(mediawiki(kind, name, pages))
    with concurrent.futures.ThreadPoolExecutor(4) as pool:
        list(pool.map(write, pages))
    with open(os.path.join(WIKI, 'README.md'), 'w', encoding='utf-8') as f:
        f.write(index(pages))
    print('wrote wiki/mediawiki/ and wiki/README.md')
    return 0


if __name__ == '__main__':
    sys.exit(main())
