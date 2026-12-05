<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:itunes="http://www.itunes.com/dtds/podcast-1.0.dtd" exclude-result-prefixes="itunes">
<xsl:output method="html" doctype-system="about:legacy-compat" encoding="UTF-8" indent="yes"/>
<xsl:template match="/rss/channel">
<html lang="en">
<head>
<meta charset="utf-8"/>
<meta name="viewport" content="width=device-width, initial-scale=1"/>
<title><xsl:value-of select="title"/> | Subscribe</title>
<style>
:root{--navy:#14263c;--navy2:#0d1a2a;--cream:#f7f5ef;--paper:#fffdf7;--gold:#d9b76f;--gold-dark:#8a6d2f;--ink:#1d2937;--muted:#687586;--line:#d8d2c4}
*{box-sizing:border-box}body{margin:0;background:var(--cream);color:var(--ink);font-family:ui-sans-serif,-apple-system,BlinkMacSystemFont,"Segoe UI",sans-serif}
header{background:linear-gradient(135deg,var(--navy2),var(--navy) 60%,#213b5c);color:var(--cream);padding:56px 20px 46px;text-align:center}
header img{width:170px;height:170px;border-radius:22px;box-shadow:0 20px 44px rgba(0,0,0,.35)}
h1{font-family:Georgia,serif;font-weight:400;font-size:clamp(2rem,5vw,3.2rem);margin:22px auto 10px;max-width:760px;line-height:1.08}
header p{color:#dbe3ea;line-height:1.7;max-width:640px;margin:0 auto}
main{max-width:820px;margin:0 auto;padding:34px 20px 60px}
.card{background:var(--paper);border:1px solid var(--line);border-radius:20px;padding:26px;margin-bottom:20px}
.label{color:var(--gold-dark);font-size:.76rem;font-weight:850;letter-spacing:.16em;text-transform:uppercase;margin:0 0 10px}
h2{font-family:Georgia,serif;font-weight:400;font-size:1.7rem;margin:0 0 8px}
.muted{color:var(--muted);line-height:1.65}
.buttons{display:flex;flex-wrap:wrap;gap:12px;margin-top:16px}
a.button,button.button{display:inline-flex;align-items:center;min-height:46px;padding:11px 18px;border-radius:999px;background:var(--navy);color:#fff;text-decoration:none;font-weight:750;border:1px solid var(--navy);font-size:1rem;cursor:pointer}
a.button.gold,button.button.gold{background:var(--gold);border-color:var(--gold);color:var(--navy2)}
a.button.secondary{background:transparent;color:var(--navy);border-color:#aeb9c4}
code{display:block;background:#f0ecdf;border:1px solid var(--line);border-radius:10px;padding:12px 14px;word-break:break-all;margin-top:12px;font-size:.92rem}
audio{width:100%;height:54px;margin-top:14px}
ol{line-height:1.7;color:#3d4a59;padding-left:22px}
footer{text-align:center;color:var(--muted);padding:0 20px 44px}
footer a{color:var(--navy)}
</style>
</head>
<body>
<header>
<img src="{itunes:image/@href}" alt="Podcast cover art"/>
<h1><xsl:value-of select="title"/></h1>
<p><xsl:value-of select="description"/></p>
</header>
<main>
<section class="card">
<p class="label">Subscribe</p>
<h2>Follow the podcast</h2>
<p class="muted">On an iPhone or iPad, tap Apple Podcasts and it will offer to follow the show. In any other podcast app, choose "Add by URL" or "Follow by RSS" and paste the feed address below.</p>
<div class="buttons">
<a class="button gold" href="podcast://podcasts.morettoalvarez.com/feed.xml">Open in Apple Podcasts</a>
<button class="button" id="copyBtn" type="button">Copy feed address</button>
<a class="button secondary" href="https://podcasts.morettoalvarez.com/">Back to the podcast page</a>
</div>
<code id="feedUrl">https://podcasts.morettoalvarez.com/feed.xml</code>
</section>
<xsl:for-each select="item">
<section class="card">
<p class="label">Episode</p>
<h2><xsl:value-of select="title"/></h2>
<p class="muted"><xsl:value-of select="pubDate"/> · <xsl:value-of select="itunes:duration"/></p>
<p class="muted"><xsl:value-of select="description"/></p>
<audio controls="controls" preload="none" src="{enclosure/@url}"></audio>
<div class="buttons"><a class="button secondary" href="{enclosure/@url}">Download MP3</a></div>
</section>
</xsl:for-each>
<section class="card">
<p class="label">Good to know</p>
<h2>You are looking at the feed, dressed up</h2>
<ol>
<li>This page is the podcast's RSS feed, the same address podcast apps use to check for new episodes.</li>
<li>The player above works right here, so family can also just listen on this page.</li>
<li>New episodes will appear here and in podcast apps automatically once they are added to the feed.</li>
</ol>
</section>
</main>
<footer><a href="https://morettoalvarez.com/">Moretto Álvarez family home</a></footer>
<script>
document.getElementById('copyBtn').addEventListener('click', function () {
  var text = document.getElementById('feedUrl').textContent.trim();
  var btn = this;
  function done(){ btn.textContent = 'Copied'; setTimeout(function(){ btn.textContent = 'Copy feed address'; }, 2000); }
  if (navigator.clipboard &amp;&amp; navigator.clipboard.writeText) { navigator.clipboard.writeText(text).then(done, done); } else { done(); }
});
</script>
</body>
</html>
</xsl:template>
</xsl:stylesheet>
