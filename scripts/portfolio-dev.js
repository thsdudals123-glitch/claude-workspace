// 포트폴리오 로컬 테스트 서버
// 실행: node scripts/portfolio-dev.js   →  http://localhost:3000
//
// - portfolio/ 폴더를 Vercel 과 비슷하게 서비스 (vercel.json 헤더, 깔끔한 주소, 404.html)
// - portfolio/.env.local 의 SUPABASE_URL / SUPABASE_ANON_KEY 를 읽어 /config.js 로 전달
// - 숨김 파일(.env.local 등)은 절대 내보내지 않음, 내 컴퓨터(127.0.0.1)에서만 접속 가능

const http = require("http");
const fs = require("fs");
const path = require("path");

const ROOT = path.resolve(__dirname, "..", "portfolio");
const PORT = Number(process.env.PORT) || 3000;

// .env.local 읽기 (값은 화면에 출력하지 않음)
function readEnv(file) {
  const env = {};
  if (!fs.existsSync(file)) return env;
  for (const line of fs.readFileSync(file, "utf8").split(/\r?\n/)) {
    const m = line.match(/^\s*([A-Z0-9_]+)\s*=\s*(.*)\s*$/);
    if (m) env[m[1]] = m[2].replace(/^["']|["']$/g, "");
  }
  return env;
}
const env = readEnv(path.join(ROOT, ".env.local"));
const SUPABASE_URL = env.SUPABASE_URL || "";
const SUPABASE_ANON_KEY = env.SUPABASE_ANON_KEY || "";

// 안전장치: 관리자(service_role) 키가 들어 있으면 실행 거부
try {
  const role = JSON.parse(Buffer.from(SUPABASE_ANON_KEY.split(".")[1], "base64url").toString()).role;
  if (role && role !== "anon") {
    console.error(`🚨 SUPABASE_ANON_KEY 의 role 이 '${role}' 입니다. anon 키만 사용하세요. 서버를 시작하지 않습니다.`);
    process.exit(1);
  }
} catch (e) { /* 새 형식(sb_publishable_...) 키는 검사 생략 */ }
if (SUPABASE_ANON_KEY.startsWith("sb_secret_")) {
  console.error("🚨 secret 키가 들어 있습니다. publishable(anon) 키만 사용하세요.");
  process.exit(1);
}

const vercel = JSON.parse(fs.readFileSync(path.join(ROOT, "vercel.json"), "utf8"));
const headerRules = (vercel.headers && vercel.headers[0] && vercel.headers[0].headers) || [];
const TYPES = {
  ".html": "text/html; charset=utf-8", ".js": "text/javascript; charset=utf-8",
  ".css": "text/css; charset=utf-8", ".svg": "image/svg+xml", ".json": "application/json",
  ".png": "image/png", ".jpg": "image/jpeg", ".ico": "image/x-icon"
};

function send(res, status, type, body) {
  res.writeHead(status, { "Content-Type": type, "Cache-Control": "no-store" });
  res.end(body);
}

http.createServer((req, res) => {
  headerRules.forEach(h => res.setHeader(h.key, h.value));

  let pathname;
  try { pathname = decodeURIComponent(new URL(req.url, "http://x").pathname); }
  catch (e) { pathname = "/__bad__"; }

  // 연결 정보 (배포 시에는 빌드 단계에서 같은 형태로 생성)
  if (pathname === "/config.js") {
    const body = "window.GUESTBOOK_CONFIG = " + JSON.stringify({ url: SUPABASE_URL, anonKey: SUPABASE_ANON_KEY }) + ";\n";
    return send(res, 200, TYPES[".js"], body);
  }

  // 깔끔한 주소: /index.html → /
  if (vercel.cleanUrls && pathname.endsWith(".html")) {
    res.writeHead(308, { Location: pathname.replace(/(index)?\.html$/, "") || "/" });
    return res.end();
  }

  let file = pathname === "/" ? "index.html" : pathname.slice(1);
  if (!path.extname(file)) file += ".html";
  const full = path.join(ROOT, file);
  const hidden = file.split(/[\\/]/).some(part => part.startsWith("."));
  const blocked = hidden || ["vercel.json", "build.js"].includes(file) || file.startsWith("dist") || !full.startsWith(ROOT + path.sep);

  if (blocked || !fs.existsSync(full) || !fs.statSync(full).isFile()) {
    return send(res, 404, TYPES[".html"], fs.readFileSync(path.join(ROOT, "404.html")));
  }
  send(res, 200, TYPES[path.extname(full)] || "application/octet-stream", fs.readFileSync(full));
}).listen(PORT, "127.0.0.1", () => {
  console.log(`포트폴리오 로컬 서버: http://localhost:${PORT}`);
  console.log(`Supabase 연결: ${SUPABASE_URL ? SUPABASE_URL : "❌ 없음 (portfolio/.env.local 확인)"}`);
  console.log(`anon 키: ${SUPABASE_ANON_KEY ? SUPABASE_ANON_KEY.slice(0, 10) + "***" : "❌ 없음"}`);
  console.log("종료: Ctrl + C");
});
