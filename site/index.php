<?php
// The front page of /bevy/: one card for every folder beside this file that holds a project.md (or project.txt).
// How to write one: README.md in the kit's site folder.

function read_project(string $folder): ?array {
    foreach (['project.md', 'project.txt'] as $name) {
        $file = __DIR__ . "/$folder/$name";
        if (!is_file($file)) continue;
        $p = ['title' => '', 'text' => [], 'links' => [], 'group' => 'Projects', 'order' => 100];
        $text = (string) file_get_contents($file, false, null, 0, 20000);
        foreach (preg_split('/\R/', preg_replace('/^\xEF\xBB\xBF/', '', $text)) as $line) {
            $line = trim($line);
            if ($line === '') continue;
            if (preg_match('/^(group|order)\s*:\s*(.+)$/i', $line, $m)) {
                $key = strtolower($m[1]);
                $p[$key] = $key === 'order' ? (int) $m[2] : $m[2];
            } elseif (preg_match('/^(?:[-*]\s*)?\[([^\]]+)\]\(([^)\s]+)\)$/', $line, $m)) {
                $url = link_from($folder, $m[2]);
                if ($url !== null) $p['links'][] = [$m[1], $url];
            } elseif ($p['title'] === '') {
                $p['title'] = ltrim($line, "# ");
            } else {
                $p['text'][] = preg_replace('/\[([^\]]+)\]\([^)]*\)|[*`]/', '$1', $line);
            }
        }
        if ($p['title'] === '') $p['title'] = $folder;
        return $p;
    }
    return null;
}

// A link as seen from this page: relative ones are meant from the project's own folder.
function link_from(string $folder, string $url): ?string {
    if (preg_match('#^(https?://|/)#i', $url)) return $url;
    if (preg_match('#^[a-z][a-z0-9+.-]*:#i', $url)) return null; // no javascript: and the like
    return rawurlencode($folder) . '/' . preg_replace('#^\./#', '', $url);
}

function e(string $s): string {
    return htmlspecialchars($s, ENT_QUOTES | ENT_SUBSTITUTE, 'UTF-8');
}

$projects = [];
foreach (scandir(__DIR__) as $folder) {
    if ($folder[0] === '.' || !is_dir(__DIR__ . "/$folder")) continue;
    $p = read_project($folder);
    if ($p !== null) $projects[] = $p;
}
usort($projects, fn($a, $b) => [$a['order'], strtolower($a['title'])] <=> [$b['order'], strtolower($b['title'])]);
$groups = [];
foreach ($projects as $p) $groups[$p['group']][] = $p;
?>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width,initial-scale=1">
<title>Projects built with Bevy</title>
<meta name="description" content="Games, engines and tools built with Bevy and Rust, from the desktop down to MS-DOS and the Amiga.">
<style>
:root{color-scheme:light dark;
 --ground:light-dark(#f3f4f8,#11131c);--panel:light-dark(#fff,#1a1d2a);--ink:light-dark(#1b1e2b,#e6e8f2);
 --soft:light-dark(#565b72,#a7abc2);--line:light-dark(#d5d8e4,#2e3246);--link:light-dark(#2b3fa8,#97a8ff)}
*{box-sizing:border-box}
body{margin:0;background:var(--ground);color:var(--ink);font:17px/1.6 system-ui,"Segoe UI",sans-serif}
a{color:var(--link)}
main{max-width:56rem;margin:0 auto;padding:2rem 1.2rem 4rem}
h1{font-size:1.9rem;line-height:1.25;margin:0 0 .6rem}
h2{font-size:1.3rem;margin:2.2rem 0 .8rem}
.lead{font-size:1.1rem;color:var(--soft);margin:0}
ul{list-style:none;padding:0;margin:0;display:grid;gap:.9rem;grid-template-columns:repeat(auto-fill,minmax(16rem,1fr))}
li{background:var(--panel);border:1px solid var(--line);border-radius:10px;padding:1rem 1.1rem}
h3{margin:0 0 .3rem;font-size:1.05rem}
li p{margin:0 0 .6rem;font-size:.95rem;color:var(--soft)}
li div{display:flex;flex-wrap:wrap;gap:.3rem 1rem;font-size:.9rem}
</style>
</head>
<body>
<main>
<h1>Projects built with Bevy</h1>
<p class="lead">Games, engines and tools in Rust with <a href="https://bevy.org">Bevy</a>. They are hobby projects, not part of the Bevy project and not endorsed by it.</p>
<?php foreach ($groups as $group => $list): ?>

<h2><?= e($group) ?></h2>
<ul>
<?php foreach ($list as $p): ?>
<li><h3><?= e($p['title']) ?></h3>
<p><?= e(implode(' ', $p['text'])) ?></p>
<div><?php foreach ($p['links'] as [$label, $url]): ?><a href="<?= e($url) ?>"><?= e($label) ?></a><?php endforeach ?></div></li>
<?php endforeach ?>
</ul>
<?php endforeach ?>
</main>
</body>
</html>
