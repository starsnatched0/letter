<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="utf-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1" />
  <title>for alexei</title>
  <link rel="preconnect" href="https://fonts.googleapis.com">
  <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
  <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600&family=Cormorant+Garamond:wght@400;600&display=swap" rel="stylesheet">
  <style>
    :root{
      --bg-dark: rgba(10,10,14,0.65);
      --panel: rgba(18,18,24,0.55);
      --text: #f4f4f6;
      --muted: #b7b7c2;
      --accent: #ffffff;
    }
    *{box-sizing:border-box}
    html,body{height:100%;margin:0}
    body{
      font-family: Inter, system-ui, -apple-system, Segoe UI, Roboto, "Helvetica Neue", Arial, "Noto Sans", "Apple Color Emoji", "Segoe UI Emoji";
      color: var(--text);
      background: #0b0b0f;
      overflow:hidden;
    }
    /* Background image */
    .bg{
      position:fixed; inset:0; z-index:-2;
      background: url('./background.jpg') center/cover no-repeat fixed;
      filter: saturate(1) brightness(0.85);
    }
    .bg::after{ /* subtle dark overlay */
      content:""; position:absolute; inset:0;
      background: radial-gradient(ellipse at center, rgba(0,0,0,0.15), rgba(0,0,0,0.7) 70%);
    }

    /* Layout */
    .wrap{position:relative; display:grid; gap:18px; padding:24px; height:100vh; width:100vw;}
    /* 3 columns on desktop, stacked on mobile */
    @media (min-width: 980px){
      .wrap{grid-template-columns: 1.1fr 1fr 0.9fr;}
    }
    @media (max-width: 979px){
      body{overflow:auto}
      .wrap{grid-template-columns: 1fr; height:auto; min-height:100vh}
    }

    .panel{
      background: var(--panel);
      border: 1px solid rgba(255,255,255,0.08);
      border-radius: 20px;
      backdrop-filter: blur(10px);
      -webkit-backdrop-filter: blur(10px);
      box-shadow: 0 10px 35px rgba(0,0,0,0.35);
      overflow:hidden;
    }

    .left, .mid, .right{display:flex; flex-direction:column;}

    .section-title{
      padding:16px 18px 8px 18px; font-size:13px; letter-spacing:.15em; text-transform:uppercase; color:var(--muted);
    }

    .media{padding:0 18px 18px 18px}
    .media img, .media video{width:100%; border-radius:14px; display:block}

    .caption{font-size:13px; color:var(--muted); margin:10px 0 8px 2px}

    .hero-title{
      font-family: "Cormorant Garamond", serif; font-size:28px; line-height:1.2; letter-spacing: .02em; text-align:center; margin:24px 16px 6px;
    }
    .open-btn{
      align-self:center; margin:14px 0 24px; padding:14px 22px; border-radius:999px;
      background:#0e0e11; color:#fff; border:1px solid rgba(255,255,255,0.15);
      cursor:pointer; transition: transform .15s ease, background .2s ease, box-shadow .2s ease;
      box-shadow: 0 8px 24px rgba(0,0,0,.35);
      font-weight:600; letter-spacing:.04em;
    }
    .open-btn:hover{transform:translateY(-1px); background:#131319}

    .letter{padding:0 24px 24px 24px; line-height:1.7; font-size:15px; color:var(--text);}
    .letter p{margin:0 0 12px}
    .closing{margin-top:18px; font-style:italic; color:#e8e8ee}

    /* Collapsible letter */
    .collapsible{max-height:0; overflow:hidden; transition:max-height .8s ease}
    .collapsible.open{max-height:70vh}
    .mid{position:relative}
    .mid .scroll{overflow:auto;}

    /* Right panel (playlist) */
    .right .media{padding:0 0 18px 0}
    .playlist{width:100%; border:0; height:420px}

    /* Scrollbars subtle */
    ::-webkit-scrollbar{width:8px; height:8px}
    ::-webkit-scrollbar-thumb{background: rgba(255,255,255,.12); border-radius:999px}
    ::-webkit-scrollbar-track{background: transparent}

    /* Small footer */
    .footer{position:fixed; bottom:10px; right:14px; font-size:12px; color:var(--muted)}
  </style>
</head>
<body>
  <div class="bg" aria-hidden="true"></div>

  <div class="wrap">
    <!-- LEFT PANEL -->
    <aside class="panel left">
      <div class="section-title">constellation</div>
      <div class="media" style="margin-top:-2px">
        <!-- Replace src with your constellation image file path -->
        <img src="./constellation.png" alt="Orion constellation" />
      </div>

      <div class="section-title">fireworks</div>
      <div class="media">
        <div class="caption">i really just felt you besides me</div>
        <!-- Replace src with your fireworks video file path -->
        <video src="./fireworks.mp4" controls playsinline></video>
      </div>
    </aside>

    <!-- MIDDLE PANEL -->
    <main class="panel mid">
      <h1 class="hero-title">for alexei</h1>
      <button class="open-btn" id="openBtn">open me</button>
      <div id="letter" class="collapsible scroll">
        <div class="letter">
        </div>
      </div>
    </main>

    <!-- RIGHT PANEL -->
    <aside class="panel right">
      <div class="section-title">playlist</div>
      <div class="media">
        <!-- Spotify playlist embed -->
        <iframe class="playlist" style="border-radius:12px" src="https://open.spotify.com/embed/playlist/5YPAakBlFpTl3xYs2pUhMA?utm_source=generator" frameborder="0" allow="autoplay; clipboard-write; encrypted-media; fullscreen; picture-in-picture" loading="lazy"></iframe>
      </div>
    </aside>
  </div>

  <div class="footer">made for you</div>

  <script>
    const btn = document.getElementById('openBtn');
    const letter = document.getElementById('letter');
    btn.addEventListener('click', () => {
      letter.classList.toggle('open');
      if(letter.classList.contains('open')){
        btn.textContent = 'close';
      }else{
        btn.textContent = 'open me';
      }
    });
  </script>
</body>
</html>
