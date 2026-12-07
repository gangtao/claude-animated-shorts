// Dump the picture's time constants from a short's story.ts to JSON, so the sound script reads the same numbers
// as the picture (lock the picture first, then run this, then the sound).
// usage: node scripts/dump_timeline.mjs src/videos/<name>/story.ts audio/timeline.json
import { build } from "esbuild";
import fs from "node:fs";
import os from "node:os";
import path from "node:path";
import { pathToFileURL } from "node:url";
const [src, out] = process.argv.slice(2);
const tmp = path.join(fs.mkdtempSync(path.join(os.tmpdir(), "story-")), "story.mjs");
await build({ entryPoints: [src], bundle: true, format: "esm", platform: "node", outfile: tmp, logLevel: "error" });
const s = await import(pathToFileURL(tmp).href);
const data = { FPS: s.FPS, TOTAL: s.TOTAL, LINE: s.LINE, EV: s.EV, FLASH: s.FLASH_AT, XFADE: s.XFADE,
  SHOTS: (s.SHOTS ?? []).map(({ id, a, b, light }) => ({ id, a, b, light })) };
fs.writeFileSync(out, JSON.stringify(data, null, 1));
console.log(out, "TOTAL", data.TOTAL, "frames,", (data.SHOTS ?? []).length, "shots");
