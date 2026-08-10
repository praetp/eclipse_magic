# Eclipse Magic — Field Checklist

**12 Aug 2026, Bar El Rayo Verde** · EOS 600D + Tamron @ 400 mm, **f/8** · iOptron SkyGuider Pro + powerbank · ML + `eclipse.lua` 1.7.0, built to `ecl_prod.lua`

**C1 19:31:28 · C2 20:26:59 · C3 20:28:25 · C4 21:20:28** (CEST). Totality **86 seconds**.

The script fires the shutter. It does not know where the filter is, where you are pointed, or whether you are in focus. Everything below is a human action.

## 0. Why this one is different
Sun is only ~10–12° up at totality — and totality is short. 86 seconds is not much margin for anything going wrong.
- Open WNW horizon is a hard site requirement.
- Extinction costs 1–2 stops; standard exposure tables will underexpose you.
- Marine layer is the main risk and thickens at dusk — have a fallback site.
- Sunset is **21:30**, C4 is 21:20 — the full post-partial run is shootable, no need to clamp `c4`. But the sun is at 0.9° by then, so the last frames are through the thickest air you will ever shoot.

## 2. Monday 10 Aug — configure and bench-test
- [ ] **Set the camera clock against GPS, to the second.** Camera zone = CEST = the zone your contact times are in. Highest-consequence step in this document.
- [ ] Run `./build.sh`, then copy **both** outputs to `ML/SCRIPTS/` on the card:
      `ecl_test.lua` (beeps, no shutter) and `ecl_prod.lua` (real exposures). Don't hand-edit the flag on the card — the filename is your guarantee of which mode you're in, and only the build script keeps that true. Names stay 8.3; ML struggles with long filenames.
- [ ] **Delete any older copy from the card** (`eclipse.lua`, `eclipse_magic.lua`). ML takes each script's menu name from its first comment line, so leftovers all called *Eclipse Magic* collide and you get a duplicate-script warning plus indistinguishable menu entries. The builds identify themselves: **Eclipse TEST (no shutter)** and **Eclipse LIVE (real)**.
- [ ] §8 config is already applied except `PartialShutterSpeed` — that one comes out of Tuesday's rehearsal. **Edit `eclipse.lua` and re-run `./build.sh`**, never the copies on the card.
- [ ] Dry run: launch **`ecl_test.lua`**. C1 lands 1 min after you start, then C2 +4, C3 +6:20, C4 +9. Learn the beeps, confirm `eclipse.log` lands in the card root.
- [ ] **Buffer test for real:** launch `ecl_prod.lua` with the lens capped and let the totality section run. The 600D buffers ~6 RAW then drops to write speed (~0.5–1 fps; the slot is not UHS-I). Count the frames you actually get.

## 3. Tuesday 11 Aug — rehearsal at 20:25
Same clock time = same sun altitude, air mass and haze.
- [ ] Full setup: tripod, SkyGuider, counterweight, 600D, 400 mm, filter.
- [ ] ✅ `PartialShutterSpeed` **done — 1/100**, from the 09:30 measurement (pixel 215 at 1/200, sun 21.7°) corrected by ~1 stop for the extra airmass at 10.3°. Confirm it at 20:25 if the sky is clear: the disk centre should read near 215 again, and **must not clip**.
- [ ] Practise filter off/on **without moving the camera**, under 30 s. A slip-on cell beats a screw-on.
- [ ] Framing: field is **3.2° × 2.1°**; disk 0.53°, corona ~1.6°. The short axis is the constraint.
- [ ] Lens on the dovetail **by its tripod collar**; balance RA with the counterweight.
- [ ] Swing to the low WNW position and check for **tripod-leg collision**. Recharge and format overnight.

**Polar alignment:** Polaris isn't visible until long after C4. Either align tonight and don't move the tripod (mark the leg positions), or rough-align in daylight on the day — level the head, altitude scale to site latitude (~43.4°), RA axis to true north by compass (declination ~1° W, ignorable). Rough is fine. Dial to **N 1× sidereal**: the sun drifts only ~3 arcmin against sidereal across the whole 75-minute partial phase.

## 4. Wednesday 12 Aug, T-3 h — setup
- [ ] Commit to this site or move **now**.
- [ ] Tripod solid, legs wide, centre column down, weight on the hook.
- [ ] SkyGuider levelled, polar aligned, dial **N 1×** — confirm it is actually tracking.
- [ ] Powerbank connected **to the SkyGuider only** — see §8. It sits on the ground or strapped to a tripod leg, **never on the moving part of the mount**. Route the cable with a service loop so nothing tugs as the RA axis rotates through totality, and tape it to a leg.
- [ ] Lens by its collar, counterweight on, RA balanced, leg clearance rechecked.
- [ ] **Filter on before pointing anywhere near the sun.** Secure, but still removable in one motion.
- [ ] Body: **M mode** (script refuses otherwise) · RAW only · MF on lens and body · IS **off** · Auto ISO **off** · **Highlight Tone Priority off** (C.Fn II-3 — it locks ISO ≥200 and silently breaks `PartialISO = 100`) · long-exposure NR **off** (it doubles every exposure) · high-ISO NR and ALO off · WB **Daylight / 5500K manual** · image review **off** · auto power-off disabled in body *and* ML · auto rotate off.
- [ ] **Re-verify the clock against GPS.**
- [ ] Fresh LP-E8 in; **every** spare LP-E8 and a spare card in a pocket, not the bag.
- [ ] **LiveView off** once focus is set and taped. It is the single biggest drain on the 600D, and the script needs it for nothing.

## 5. T-60 min — focus
- [ ] LiveView, **10×**, on the **limb or a sunspot** — never the disk centre. Focus manually, rocking through best focus.
- [ ] **Tape the focus ring.** Don't touch it again — not when the filter comes off, not during totality.
- [ ] Re-check at T-30 (dusk cooling shifts a long lens), then re-tape.
- [ ] Centre the sun, watch 5 min, note drift direction and rate. Offset **against** the drift so it lands centred at ~20:27.

## 6. T-20 min — launch
- [ ] Filter on, sun centred.
- [ ] ML menu → Scripts → **Eclipse LIVE (real)** → Run. Read the name before you press it — *Eclipse TEST* will beep its way through the entire eclipse and never open the shutter. It runs a 10 s calibration, so don't launch inside the last minute before C1.
- [ ] **Confirm it is waiting, not finished.** With `LogToFile = 1` the C1–C4 lines go into `eclipse.log` rather than the screen, so you won't see the times — but you will see the banner, the calibration, then `Done!` and a quiet console. That quiet is correct. If instead it reaches `Press any button to exit the script` within a few seconds, **stop**: every phase decided it was already past, which means the contact times are wrong for right now.
- [ ] Hands off. Eclipse glasses on.

## 7. During — the beep card
In real mode there is only **one** beep pattern: three groups of five. All four alerts sound identical, so know which is due from the clock.

| Clock | Meaning | Action |
|---|---|---|
| **20:26:21** | 30-second warning | **REMOVE FILTER.** First unfiltered frame at 20:26:51. |
| ~20:27:04 | beads burst done | Nothing. Look up. |
| **20:28:22** | totality ending | Hands on the filter. **Don't look through the viewfinder.** |
| ~20:28:35 | ring burst done | **REPLACE FILTER**, now. |

Full totality sequence, for reference — you have a 30 s window to get the filter off and about 13 s to get it back on:

| Clock | What the script does |
|---|---|
| 20:26:51 | diamond ring burst (4 s) |
| 20:26:56 | Baily's beads burst (8 s) |
| 20:27:04 | corona ladder, 1/4000 → 1 s |
| 20:27:38 | mid-eclipse — earthshine, if left enabled (see §8) |
| ~20:27:50 | corona ladder, reversed |
| 20:28:23 | Baily's beads burst (8 s) |
| 20:28:31 | diamond ring burst (4 s) |

**Eye safety:** never view the partial sun through an unfiltered viewfinder at 400 mm. Unfiltered viewing is safe only between the remove and replace beeps; use LiveView on the rear screen otherwise. During totality the script handles everything — hands off, and **look at it with your own eyes.**

## 8. Config — applied
All of the following are **already set in the script**. Two shipped values were impossible on this rig: the 600D's fastest shutter is **1/4000**, not 1/8000, and `Aperture = 5` is unreachable on an f/6.3-at-400 mm lens.

| Variable | Line | Was | Now |
|---|---|---|---|
| `c1`–`c4` | 98–115 | test offsets | ✅ real times, in the `else` branch |
| `Aperture` | 125 | `5` | ✅ **`8`** |
| `PartialExposureCount` | 184 | `2` | ✅ `55` — one event per minute (60 s pre, 56 s post) |
| `PartialBktCount` | 188 | `1` | ✅ `2` (5 frames per event, 275 per side) |
| `C23BurstCount` | 220 | `14` | ✅ `8` (buffer is ~6) |
| `C23BurstShutterSpeed` | 228 | `1/8000` | ✅ **`1/4000`** |
| `RingBurstCount` | 244 | `8` | ✅ `5` |
| `TotalityMaxISO` | 259 | `800` | ✅ `1600` |
| `TotalityMinShutterSpeed` | 261 | `1/8000` | ✅ **`1/4000`** |
| `TotalityMaxShutterSpeed` | 262 | `1/4` | ✅ `1` |
| `DoMaxExposures` | 280 | `1` | ✅ **`0`** — see below |
| `PartialShutterSpeed` | 182 | `1/2000` | ⚠️ **still to do — measure at Tuesday's rehearsal (§3), and it must be ≥ 1/1000** |

**Frame budget.** 275 frames per partial phase plus ~90 across totality is ~**640 CR2 files, ~16 GB** — nothing on a 128 GB card.

**Power: run the camera on batteries, not the powerbank.** Powering the 600D through a USB dummy coupler hangs it on the first frame — with LiveView on as well as off, so it is a current-delivery limit, not the bank dropping to standby. On the internal battery the same script shoots fine. The powerbank stays on the SkyGuider, a light steady load it handles easily.

**Battery plan — swap before totality, not after.** 640 frames is beyond one LP-E8, and the split is not free to choose:

| Swap at | Battery 1 | Battery 2 must cover |
|---|---|---|
| 20:00 | 145 | 495 ✗ |
| 20:10 | 195 | 445 ✗ |
| **20:15** | **220** | **420** ✓ |
| 20:20 | 245 | 395 ✓ |

- [ ] **Swap at ~20:15**, twelve minutes before the filter warning. You enter totality on a fresh battery, which is the only part that matters — and it costs one partial event out of 55.
- [ ] **LiveView off** once focus is taped. It roughly halves the 600D's shot count and there is no margin to spend.
- [ ] A **third LP-E8** removes the tightness entirely — swap again after C3 and the post-partials are covered too. Worth buying today if you can.
- [ ] If battery 2 fades late in the post-partial run, let it. That is the right place to lose frames; you already have totality.

Never swap near C2 or C3. The script survives a swap anywhere — events are keyed to absolute clock times, so re-running picks up wherever the clock is — but your hands near the rig at C2−38 s is the risk, not the script.

If you want to rescue the coupler for a future eclipse, the usual culprits are a bank that can't hold 2.4 A+ on that port, a thin USB cable, or a plain 5 V step-up rather than a PD coupler negotiating 9 V. Test it against the totality ladder — 38 s of continuous firing — not a single frame.

⚠️ **The one value that can still bite you.** `PartialBktCount = 2` means the fastest bracket is `PartialShutterSpeed / 4`. The 600D stops at 1/4000, so any value faster than **1/1000** clips silently — you'd get two identical frames instead of a bracket, on all ~180 partial-phase exposures. The placeholder 1/2000 clips today. Your measured value will almost certainly be slower than 1/1000 (the low sun pushes it that way), but check it against this before you shoot.

Left alone: `TestBeepNoShutter 0`, `SetAperture 1`, `WarnLiveView 0` (movie mode is a separate dial position on the 600D), `UseBurst 0`, `MaxISO 3200`.

**Why the earthshine shots are off.** `do_max` fires 5 brackets at 4/2/1/0.5/0.25 s plus a 300 ms shock delay before each — roughly **12 seconds**, or 14% of your 86-second totality, for an exposure that wants a dark sky and is being attempted at ~11° through coastal haze. If you re-enable it, also raise `MaxOffset` (line 278) from `3.5` to `14`: 3.5 s is all the ladder reserves for a section that actually takes ~12 s, so the sequence would overrun mid-eclipse by ~9 s.

**What to expect from the ladder.** One full cycle is now ~17 frames (1/4000 → 1 s at ISO 100, then ISO 200/400/800/1600 at 1 s). With the 600D's buffer and ~34 s per half, budget on roughly **one complete pass either side of mid-eclipse** — so every frame counts, which is the other reason `do_max` is off. The script checks the clock after each frame and exits on time regardless. Don't "fix" the buffer by shooting JPEG.

## 9. Contingencies
- **Battery dies or camera locks up mid-eclipse.** Swap, re-run the script. Events are tied to absolute clock times, so it resumes correctly — which is why the clock matters.
- **Mount stops tracking / powerbank dies.** Keep shooting; the sun takes ~13 min to cross the long axis. Nudge in RA only, never focus.
- **Clouds.** Set an abort-and-drive deadline (~T-90 min) and hold to it.
- **Late at C2.** You lose the ring and beads, not totality. Get the filter off and don't bump the rig.
- **Afterwards.** Let the script exit cleanly. **Format nothing** — copy `eclipse.log` and every image to two separate drives before anything else.
