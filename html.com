<!DOCTYPE html>
<html lang="id">
<head>
<meta charset="UTF-8">
<title>KIBSHOT - Web Screenshot</title>
<meta name="viewport" content="width=device-width, initial-scale=1">
<style>
body{
  margin:0;
  font-family:Arial, Helvetica, sans-serif;
  background:#0f172a;
  color:white;
}
header{
  padding:15px 20px;
  background:#020617;
  display:flex;
  justify-content:space-between;
  align-items:center;
}
header h1{font-size:18px;margin:0}
main{
  display:flex;
  height:calc(100vh - 60px);
}
.sidebar{
  width:220px;
  background:#020617;
  padding:15px;
}
.sidebar button{
  width:100%;
  margin-bottom:10px;
  padding:10px;
  background:#2563eb;
  color:white;
  border:none;
  border-radius:8px;
  cursor:pointer;
}
.sidebar button:hover{opacity:.9}
.content{
  flex:1;
  padding:20px;
}
video,canvas{
  max-width:100%;
  border-radius:12px;
  box-shadow:0 10px 30px rgba(0,0,0,.4);
}
footer{
  text-align:center;
  padding:8px;
  font-size:12px;
  color:#94a3b8;
}
</style>
</head>
<body>
<header>
  <h1>📸 KIBSHOT</h1>
  <span>Web Screenshot App</span>
</header>

<main>
  <div class="sidebar">
    <button onclick="startCapture()">🎥 Share Screen</button>
    <button onclick="takeShot()">📷 Screenshot</button>
    <button onclick="downloadShot()">⬇️ Download</button>
  </div>

  <div class="content">
    <video id="screen" autoplay></video>
    <canvas id="canvas"></canvas>
  </div>
</main>

<footer>
  © 2026 KIBSHOT — Built by You
</footer>

<script>
let video = document.getElementById('screen');
let canvas = document.getElementById('canvas');
let ctx = canvas.getContext('2d');
let stream;

async function startCapture(){
  stream = await navigator.mediaDevices.getDisplayMedia({video:true});
  video.srcObject = stream;
}

function takeShot(){
  canvas.width = video.videoWidth;
  canvas.height = video.videoHeight;
  ctx.drawImage(video,0,0);
}

function downloadShot(){
  let link = document.createElement('a');
  link.download = 'kibshot-screenshot.png';
  link.href = canvas.toDataURL();
  link.click();
}
</script>
</body>
</html>
