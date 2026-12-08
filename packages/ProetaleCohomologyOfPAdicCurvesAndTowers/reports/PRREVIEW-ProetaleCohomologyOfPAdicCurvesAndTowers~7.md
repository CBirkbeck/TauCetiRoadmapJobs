# Review of ProetaleCohomologyOfPAdicCurvesAndTowers (pull request #4656 at dbc05b1)

**Verdict:** accepted

**Summary.** Accepted: an incremental re-review in which the folder itself has not changed since `18b4017`; what was checked is that its citations of PadicPeriodRings still point to the sections that state what is cited, after that roadmap and PadicHodgeTheory changed again in this pull request, and that the pull request's title and description agree with this head as far as this folder is concerned. Both hold: no finding and no small correction. One format note is carried over and does not block; the human reviewers' decision on the new PadicPeriodRings numbering was applied.

## N01 — Untouched text: 48 source locators in the README give line numbers of a text extraction

For example in §1.2 (line 154, "CDN-CURVES footnote 5, line 170") and in the Checks of §3.3 (line 367, "CDN-CURVES Proposition 4.5, lines 2051–2053"). A reader holding the paper cannot resolve a line number; the theorem, section or equation number already given beside each one suffices. The same locators are on `main`; this is for a separate pull request.

## Previous findings

- N01 (format note; the previous report had no finding and no small correction) — not repaired, and not expected in this pull request: written again above.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| Contract, line 1002: `φ(t) = pt`, `N_p(u) = −1` at PadicPeriodRings §§5.1, 5.5 (supplier text changed since `18b4017`) | `N_pφ = pφN_p` on `u`; wrong variant `φ(u) = u` | `N_p(φu) = N_p(pu) = −p`; `pφ(N_p u) = pφ(−1) = −p`. Variant: `−1` against `−p` | §5.1 still has `φ(t)=pt`, §5.5 `N_p(u)=−1`, `φ(u)=pu` | none |
| Line 912: "`B_st^+ = B_cris^+[u]` … embedding `B_st^+ → B_dR^+` fixed by a logarithm of `p`" at §5.5 | zero-`p` branch, `u ↦ ℓ_p + c` with `c = 0`; branch change `c ↦ c′` | `ℓ_p = Σ(−1)^{n+1}ξⁿ/(npⁿ)`: first term `+ξ/p`, so `ℓ_p ≡ ξ/p mod Fil²`; image of `u` moves by `c′ − c ∈ K`, `N_p(u) = −1` unchanged | §5.5 at this head states `B_st⁺=B_cris⁺[u]`, the plus embedding and the branch parameter `c∈K` | none |
| Line 1002: fixed fields at §7.1, fundamental sequence at §7.4; "§7.4 does not state the plus-ring sequences" | multiply `(B_cris^+)^{φ=p}` by `t⁻¹`; element `t` | `φ(t⁻¹x) = p⁻¹t⁻¹·px = t⁻¹x`; `θ(t) = 0`, kernel `ℚ_p t`. §7.4 has only `0 → ℚ_p → B_cris^{φ=1} → B_dR/Fil⁰ → 0`; no `φ=p` sequence in the supplier (0 occurrences) | citation true; gap still not already supplied | none |
| Line 1002: "These are constructed for `C = C_K`" | §§3.1, 5.1 at this head and at `18b4017` | §5.1: `A_cris`, `B_cris^+` formed for `C_K` only; §3.1 gives the ring `B_dR^+` for every `C` (same sentence at `18b4017`), which the gap does not ask for | holds for the crystalline and semistable rings the gap asks for | none |
| Description: "eight layers with 42 numbered sections" and the map old §4.1 → §§3.1–3.3, 5.1–5.6; old §4.3 → §§7.1–7.4 | section headings of PadicPeriodRings at this head; this folder's 14 changed lines | `6+9+8+3+3+6+3+4 = 42`, Layers 0–7; folder cites §§3.1–3.3, 5.1, 5.5–5.6 for old §4.1 and §§7.1, 7.4 for old §4.3: a subset of the table's targets | description agrees with the head; narrowing is stated ("narrowed where the consumed input is clear") | none |
| Description: "Suggested.lean changes in the complete PR remain documentation only" | diff against the merge base of the five Lean files the pull request changes; this folder's Lean file | all changed lines are docstring citations; this folder's `Suggested.lean`: 0 lines changed | true | none |

The rows for untouched statements stand as in the previous review, of `18b4017`.

- Folder against `18b4017`: 0 lines changed. Folder against the merge base `e13c39f`: 14 lines replaced in the README, all citations of PadicPeriodRings; 0 headings and 0 Lean declarations changed.
- Cross-roadmap citations resolved again at this head: 14 lines citing PadicPeriodRings (§§3.1–3.3, 5.1, 5.5, 5.6, 7.1, 7.4 exist with the cited subjects; that README changed by 270 lines since `18b4017`, the cited section numbers and statements did not move); PadicHodgeTheory §0.6 (Breuil's completed semistable ring) still exists under that number after its 26 changed lines. 0 stale.
- Pull request text: title and description read against this head for this folder; no sentence contradicted, no change of this folder left unstated (it adds or drops no supplier, section or declaration).
- Elaboration of `Suggested.lean`: `sorry` warnings only (lines 131, 145, 159, 272).
- Automatic checks at this head: all pass for this folder; the only line of a fresh run is the list of the pull request's other roadmap folders (47 files, all in folders the pull request owns), which is not a change outside it. Dependency check output: `depcheck: 46 roadmaps, 185 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Declared gaps: 4, same slugs in the README and in `packages/ProetaleCohomologyOfPAdicCurvesAndTowers/design/plan.json`; the plan names the supplier sections of `period-rings-general-C` by the former numbering (§§4.1, 4.3), the README by the new one (§§5.1, 5.5, 7.4), as the decision on the numbering requires.
- Overlap facts: no other open pull request changes this roadmap, drops an id it cites, or defines one it cites; this pull request drops none of its ids.
- Source locators: none in the changed passages; the seeded sample falls in untouched text and stands as previously checked.

Overlap check: read PadicLocalLanglandsForGL2QpPartII, CstConjectureForDaggerVarieties, PadicHodgeTheory; nothing shared.

Source independence: changed passages only; the folder has no passage changed since `18b4017`, so 0 passages compared; largest share CDN-CURVES, unchanged; contents not compared (no layer added, removed or reordered).

Research link: The fundamental diagrams of Layers 3–5 are those of Colmez–Dospinescu–Nizioł (CDN-CURVES 2021, CDN-STEIN 2018), and Layers 6–7 are their application to Drinfeld half-spaces and the Drinfeld and Lubin–Tate towers (CDN20 2017, CDN23 2022), used by PadicLocalLanglandsForGL2QpPartII; rests on the README summary and its sources.

## Not verifiable

- SS91, IS01, DS01, NAK84, KM74, BW00: settled as uncertified; not touched by this change.

## Source issues

- none

## For the human reviewers

- The decision of 2026-12-08 on the new PadicPeriodRings numbering was applied: this folder's 14 citations were checked by subject against §§3.1–3.3, 5.1, 5.5–5.6, 7.1, 7.4 at this head, and the numbers of `main` were not asked for.
