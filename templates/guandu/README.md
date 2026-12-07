# Second worked example: the Battle of Guandu (官渡之战, 200 AD)

A 67 s Chinese-language short made from `templates/bridge/` to test how the skill carries to a different story:
two army camps, a trench, earth mounds with archer towers, a stone thrower, a night raid on a grain depot, a rout
to the river. 16 shots, 17 narration lines. No Kenney models are used: every set piece is built from boxes and
painted textures, and every costume is drawn with `Pen`.

Only the files that changed are here. To run it: copy `templates/bridge/` to `src/videos/guandu/`, delete
`Bridge.tsx`, copy these files over it, and register `GuanduShort` in `src/Root.tsx`.

| File | What changed against the bridge |
|---|---|
| `story.ts` | All new. `SCRIPT` lines, `VOICE_STARTS` + speaking-rate model, places, `EV` story events, `SHOTS`, `CAMS`, `KICKS`, `DOF`. |
| `cast.ts` | Template infrastructure kept (`Pool`, `Actor`, `Fx`, `viewOf`). New cast, formations and one `stage()` case per shot. |
| `world.ts` | Sky and light rig kept. New sets, plus the moving parts (tower falling, thrower arm, boat, smoke). `loadKit` returns `{}`. |
| `toon.ts` | Additions only: helmet / guan / headscarf hats, spear and flag outfits, torch and bowl props, flame / arrow / rock / letter effect cards. |
| `Guandu.tsx` | `Bridge.tsx` renamed. |
| `guandu_audio.py` | Pentatonic score and ~59 SFX cues from `audio/timeline.json` (made with `scripts/dump_timeline.mjs`). |

The other eight files (`build.ts paint.ts lights.ts shade.ts cardshade.ts ink.ts lensblur.ts grade.ts`) are used
unchanged. That is the split to expect for any new story: the look files stay, the three story files are rewritten.
