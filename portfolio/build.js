// Vercel 배포용 빌드 스크립트
// - 사이트 파일을 dist/ 로 복사하고
// - 환경변수 SUPABASE_URL / SUPABASE_ANON_KEY 로 dist/config.js 를 생성
// - 값이 없거나 관리자(service_role/secret) 키면 빌드를 실패시켜 깨진 사이트가 배포되지 않게 함
//
// 로컬에서 미리 확인: SUPABASE_URL=... SUPABASE_ANON_KEY=... node build.js

const fs = require("fs");
const path = require("path");

const ROOT = __dirname;
const OUT = path.join(ROOT, "dist");
const SITE_FILES = ["index.html", "404.html", "favicon.svg"];

function fail(msg) {
  console.error("❌ 빌드 실패: " + msg);
  process.exit(1);
}

const url = (process.env.SUPABASE_URL || "").trim();
const anonKey = (process.env.SUPABASE_ANON_KEY || "").trim();

if (!url || !anonKey) fail("환경변수 SUPABASE_URL / SUPABASE_ANON_KEY 가 없습니다. (Vercel → Settings → Environment Variables)");
if (!/^https:\/\/[a-z0-9-]+\.supabase\.co\/?$/.test(url)) fail("SUPABASE_URL 형식이 올바르지 않습니다. (https://<프로젝트ID>.supabase.co)");
if (anonKey.startsWith("sb_secret_")) fail("secret 키가 들어 있습니다. publishable(anon) 키만 사용하세요.");
if (anonKey.split(".").length === 3) {
  let role;
  try { role = JSON.parse(Buffer.from(anonKey.split(".")[1], "base64url").toString()).role; }
  catch (e) { fail("SUPABASE_ANON_KEY 를 해석할 수 없습니다."); }
  if (role !== "anon") fail(`키의 role 이 '${role}' 입니다. anon 키만 사용하세요.`);
}

fs.rmSync(OUT, { recursive: true, force: true });
fs.mkdirSync(OUT);
for (const f of SITE_FILES) fs.copyFileSync(path.join(ROOT, f), path.join(OUT, f));
fs.writeFileSync(
  path.join(OUT, "config.js"),
  "window.GUESTBOOK_CONFIG = " + JSON.stringify({ url: url.replace(/\/+$/, ""), anonKey }) + ";\n"
);

console.log("✅ 빌드 완료 → dist/ : " + fs.readdirSync(OUT).join(", "));
