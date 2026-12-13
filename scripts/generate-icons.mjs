// Tạo icon PWA từ SVG: node scripts/generate-icons.mjs
import sharp from "sharp";
import { mkdir, writeFile } from "node:fs/promises";
import { fileURLToPath } from "node:url";

const out = new URL("../public/icons/", import.meta.url);
await mkdir(out, { recursive: true });

/** Mũ bảo hộ vàng trên nền than + dải sọc cảnh báo. scale < 1 để chừa vùng an toàn cho icon maskable. */
function svg({ scale = 1, rounded = true } = {}) {
  const t = `translate(256 256) scale(${scale}) translate(-256 -256)`;
  return `<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 512 512" width="512" height="512">
  <defs>
    <pattern id="hz" width="48" height="48" patternUnits="userSpaceOnUse" patternTransform="rotate(-45)">
      <rect width="48" height="48" fill="#111827"/><rect width="24" height="48" fill="#F59E0B"/>
    </pattern>
    <clipPath id="bg"><rect width="512" height="512" rx="${rounded ? 112 : 0}"/></clipPath>
  </defs>
  <g clip-path="url(#bg)">
    <rect width="512" height="512" fill="#111827"/>
    <g transform="${t}">
      <rect x="0" y="392" width="512" height="56" fill="url(#hz)"/>
      <path d="M118 300 A138 138 0 0 1 394 300 Z" fill="#F59E0B"/>
      <rect x="232" y="158" width="48" height="142" rx="14" fill="#D97706"/>
      <path d="M150 300 A106 106 0 0 1 190 216" stroke="#FCD34D" stroke-width="16" stroke-linecap="round" fill="none"/>
      <rect x="80" y="296" width="352" height="40" rx="20" fill="#EA580C"/>
    </g>
  </g>
</svg>`;
}

const plain = Buffer.from(svg());
const maskable = Buffer.from(svg({ scale: 0.78, rounded: false }));

await writeFile(new URL("icon.svg", out), svg());
for (const size of [192, 512]) {
  await sharp(plain).resize(size, size).png().toFile(fileURLToPath(new URL(`icon-${size}.png`, out)));
  await sharp(maskable).resize(size, size).png().toFile(fileURLToPath(new URL(`maskable-${size}.png`, out)));
}
await sharp(Buffer.from(svg({ scale: 0.9, rounded: false }))).resize(180, 180).png()
  .toFile(fileURLToPath(new URL("apple-touch-icon.png", out)));
await sharp(plain).resize(32, 32).png().toFile(fileURLToPath(new URL("favicon-32.png", out)));
console.log("Icons generated in public/icons/");
