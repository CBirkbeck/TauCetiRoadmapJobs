# Review of ProetaleCohomologyOfPAdicCurvesAndTowers (pull request #4656 at a7a9df2)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 26 changed lines since `ffd6ddd`. The change re-points thirteen citations of PadicPeriodRings from its former §§4.1 and 4.3 to the sections of its reorganised README in this pull request; each new citation was resolved against that README at this head, and the normalisations the supplier contract quotes were recomputed. One finding: the supplier contract and the gap contract still cite PadicPeriodRings §4.3 (and §4.1) with their former meaning, and at this head those numbers name other sections. One small correction and one format note, neither blocking; nothing is left for a human to decide.

## R01 (P2) — The supplier contract still cites PadicPeriodRings §4.3 for the fixed fields and the fundamental exact sequence, which at this head are §§7.1 and 7.4

A reader who follows the contract to §4.3 of PadicPeriodRings finds the completion of the principal divided-power envelope, not the statements the contract attributes to it, and the gap `period-rings-general-C` is then located in the wrong layer of its supplier.

In the supplier contract for PadicPeriodRings (`TauCetiRoadmap/ProetaleCohomologyOfPAdicCurvesAndTowers/README.md`, line 1002) the change rewrote the first citation to "§§3.1–3.3, 5.1–5.6" and left the rest of the sentence: "§4.3: the fixed fields `B_cris^{G_K} = B_st^{G_K} = K₀`, `(B_dR^+)^{G_K} = K` and the fundamental exact sequence", and "§4.3 does not state the plus-ring sequences used here". In `TauCetiRoadmap/PadicPeriodRings/README.md` at this head, §4.3 is "Completion and the integral logarithmic period" (Layer 4, the principal Fontaine divided-power envelope); the fixed fields are §7.1 ("Fixed fields and constant embeddings") and the sequence `0 → ℚ_p → B_cris^{φ=1} → B_dR/Fil⁰B_dR → 0` is §7.4. The next bullet (line 1007), which the change did not touch but which cites the renumbered sections, places the gap at "(§§4.1 and 4.3)"; at this head §4.1 is "The principal algebraic divided-power envelope", while `A_cris`, `B_cris^+`, `φ` and `θ` are §5.1, `B_st` and `N_p` are §5.5, and the sequence is §7.4. Every `*Needs:*` line and both Dependencies lines were updated correctly (they read §§7.1–7.4 where they read §4.3 before), so these two bullets are the only places left.

The smallest change: in line 1002 write "§§7.1 and 7.4: the fixed fields … and the fundamental exact sequence …" and "§7.4 does not state the plus-ring sequences used here"; in line 1007 write "(§§5.1, 5.5 and 7.4)". The pull request's description says that consumer citations "all resolve to the new sections or layers" and that supplier-contract prose was updated; with this repair that sentence becomes true for this folder.

## C01 — The re-pointed `*Needs:*` lines cite §§5.2–5.4 and §§7.2–7.3 of PadicPeriodRings, which nothing in this roadmap uses

The reorganisation of PadicPeriodRings exists so that a consumer names only what it uses, and an implementer of §1.2 here is now told to wait for the maximal period rings. The replacement "§§3.1–3.3, 5.1–5.6" (lines 162, 180, 207, 215, 350, 370, 402, 533, 605, 626, 912, 939, 1002) is a faithful image of the former §4.1, which contained the maximal rings; but §5.2 (maximal period rings), §5.3 (injectivity of Frobenius on them) and §5.4 (ramified maximal periods) concern `A_max` and `B_max`, and neither symbol occurs anywhere in this README. Likewise "§§7.1–7.4" (lines 180, 215, 402, 626) includes §7.2 (regularity and dimension bounds) and §7.3 (crystallinity criteria), while §1.3 uses the fixed constants and the fundamental sequence only. The citations would be exact as "§§3.1–3.3, 5.1, 5.5–5.6" and "§§7.1, 7.4".

## N01 — Untouched text: 48 source locators in the README give line numbers of a text extraction

For example in §1.2 (line 154, "CDN-CURVES footnote 5, line 170") and in the Checks of §3.3 (line 367, "CDN-CURVES Proposition 4.5, lines 2051–2053"). A reader holding the paper cannot resolve a line number; the theorem, section or equation number already given beside each one suffices. The same 48 are on `main`; this is for a separate pull request.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| Contract, line 1002: `φ(t) = pt`, `N_p(u) = −1` at PadicPeriodRings §§5.1, 5.5 | `Nφ = pφN` on `u`; wrong variant `φ(u) = u` | `N(φ(u)) = N(pu) = −p`; `pφ(N(u)) = pφ(−1) = −p`. Variant: `−1` against `−p` | holds; §5.1 states `φ(t)=pt`, §5.5 `N_p(u)=−1`, `φ(u)=pu` | none |
| Contract, line 1002: "§4.3: the fixed fields … fundamental exact sequence" | PadicPeriodRings headings at head | §4.3 = "Completion and the integral logarithmic period"; fixed fields §7.1; sequence §7.4 | citation false at head | R01 |
| Gap contract, line 1007: "(§§4.1 and 4.3)" | headings at head | §4.1 = principal algebraic envelope; `A_cris`, `B_cris^+` §5.1; `B_st`, `N_p` §5.5; sequence §7.4 | wrong sections | R01 |
| §1.3 Needs §§7.1–7.4; Check `M = C̆`: `0 → ℚ_p t → (B_cris^+)^{φ=p} → C → 0` against §7.4 | multiply by `t⁻¹`; element `t` | `t⁻¹(B_cris^+)^{φ=p} ⊂ B_cris^{φ=1}`, image in `t⁻¹B_dR^+/B_dR^+ = C(−1)`, kernel `ℚ_p`; `φ(t) = pt`, `θ(t) = 0` | the plus sequence is the `Fil⁻¹` step of §7.4; §7.4 does not state it, as line 1002 says | none |
| §1.3 Check, ordinary elliptic curve | slopes `0, 1`, `r = 1` | slope 0: `(B_cris^+)^{φ=p}`, Dimension `(1,1)`; slope 1: `(B_cris^+)^{φ=1} = ℚ_p`, `(0,1)`; sum `(1,2) = (g,2g)` | holds | none |
| §3.3 (sampled; its Needs line changed) cone convention | `n = 0, 1` | `Syn⁰ = F¹C⁰ ⊕ C^{−1} = F¹C⁰`; `Syn¹ = F¹C¹ ⊕ C⁰`; `d(x,y) = (dx, −(1−φ/p)x − dy)` from `Cone[−1]` with sign `(−1)^{−1}` | agrees with the stated terms | none |
| Lines 162–626: "PadicPeriodRings §§3.1–3.3, 5.1–5.6" | each cited section at head | 3.1 `B_dR^+`, `θ_dR`; 3.2 topology; 3.3 `t`; 5.1 `A_cris`, `B_cris^+`, `φ`; 5.2–5.4 `A_max`, `B_max`; 5.5 `B_st`; 5.6 topologies | all resolve; 5.2–5.4 unused (`B_max` occurs 0 times here) | C01 |
| Line 939: `BDeRhamPlus` "used through PadicPeriodRings §§3.1–3.3, 5.1–5.6" | §3.1 at head | §3.1: "Use Mathlib's actual `BDeRhamPlus O_C p`" | holds | none |

- Previous review (of another pull request's head): accepted with no finding; nothing to repair.
- Cross-roadmap citations resolved at this head: 13 changed lines, all to `TauCetiRoadmap/PadicPeriodRings/README.md` (§§3.1–3.3, 5.1–5.6, 7.1–7.4 exist with the cited subjects); 2 stale (R01).
- Merge base against head: 0 headings removed or added, 0 Lean declarations changed; no layer or item removed or renumbered in this folder.
- Source locators read: CDN-CURVES Proposition 4.5 (CDN-CURVES line 2051), cited in the Checks of §3.3; present as cited. The other sampled sections are untouched and unaffected by the change.
- Wording: 2 changed passages (lines 912, 1002) compared with the supplier text they cite; the changed text is section numbers only.
- Automatic checks at this head: all pass. Dependency check output: `depcheck: 52 roadmaps, 250 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean`: `sorry` warnings only (lines 131, 145, 159, 272); the file is unchanged since the merge base, so signatures and the one-tactic probe stand.
- Declared gaps: 4; the change touches none of their statements; the section pointer of `period-rings-general-C` is R01.

Overlap check: read PadicLocalLanglandsForGL2QpPartII, CstConjectureForDaggerVarieties, PadicHodgeTheory; nothing shared (PadicLocalLanglandsForGL2QpPartII consumes §§7.1–7.5 here; the change alters no ownership).

Source independence: changed passages only; 2 passages compared with 1 source text (the PadicPeriodRings README at this head) and 1 locator with CDN-CURVES, none shared; largest share CDN-CURVES, unchanged by the change; contents not compared (the diff adds, removes or reorders no layer).

Research link: The fundamental diagrams of Layers 3–5 are those of Colmez–Dospinescu–Nizioł (CDN-CURVES 2021, CDN-STEIN 2018), and Layers 6–7 are their application to Drinfeld half-spaces and the Drinfeld and Lubin–Tate towers (CDN20 2017, CDN23 2022), used by PadicLocalLanglandsForGL2QpPartII; rests on the README summary and its sources.

## Not verifiable

- SS91, IS01, DS01, NAK84, KM74, BW00: settled as uncertified; not touched by this change.

## Source issues

- none

## For the human reviewers

- none
