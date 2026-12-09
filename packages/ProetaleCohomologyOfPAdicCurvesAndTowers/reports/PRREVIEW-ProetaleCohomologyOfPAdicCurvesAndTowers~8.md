# Review of ProetaleCohomologyOfPAdicCurvesAndTowers (pull request #4880 at 8ee6911)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 9 changed lines since `a7c9b7b`. The change replaces the declared gap on Breuil's completed semistable ring over a general discretely valued `K` by a direct citation of PadicHodgeTheory §0.6, in the Check and the *Needs:* line of §5.4, the Dependencies of Layer 5 and the supplier contract. Each clause the gap asked for was checked against §0.6 as this pull request leaves it, and the normalization `e·N` was recomputed: accepted, with no finding and no small correction. One format note on untouched text is carried over and does not block; one point of bookkeeping is left to the human reviewers.

## N01 — Untouched text: source locators in the README give line numbers of a text extraction

For example in §1.2 (line 154, "CDN-CURVES footnote 5, line 170") and, inside the Check of §5.4 that this change rewrites, "CDN-STEIN (3.29), line 1068" (line 602; that locator is as on `main`). A reader holding the paper cannot resolve a line number; the equation, theorem or section number already given beside each one suffices. This is for a separate pull request.

## Previous findings

- N01 of the previous review (format note; that report had no finding and no small correction) — not repaired, and not expected in this pull request: written again above.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| Check of §5.4, line 602: "`N` is onto with kernel `B_cris^+` (the sequence of PadicHodgeTheory §0.6)" | `f = Σ a_n X^[n]`; `u = log(1+X)`; `e = 1`, `e = 2`; Layer 5's `e·N` against §0.6's `N` | `N f = −(1+X)/e · Σ a_{n+1} X^[n]`: kernel `a_n = 0, n ≥ 1`, i.e. `B_cris^+`; `e·N(−u) = 1`; `e·N` and `N` share kernel and image (`e` a unit) | §0.6 at this head states `0→B_cris⁺→B̂_st⁺ —N→ B̂_st⁺→0` exact | none |
| Same Check: `H⁰ = ℚ_p(1)`, `H¹ = 0`; dropping `N = 0` adds `ℚ_p u` | `t`, `u`, `r = 1` | `(p−φ)t = 0`, `θ(t) = 0`; `φ(u) = pu`, `θ(ι_ϖ u) = log(1) = 0`; §0.6's evaluation mod `Fil¹` is `Σ a_n X^[n] ↦ θ(a₀)`, and `u` has `a₀ = 0` | consistent with §0.6's evaluation Check | none |
| Contract, line 1004: "`e·N` … gives `−1` on the uniformizer logarithm where §0.6 gives `−1/e`" | `u_π = log(1+X)`, `z ↦ [π^♭](1+X)⁻¹`; `e = 2`; `p = 2` | `N_π(u_π) = (1+X)/(1+X) = 1`, `N(u_π) = −1/e`, `e·N(u_π) = −1`; `e·N(z) = z = (T d/dT)(T)` of §5.4; `e=2`: `−1/2` against `−1`; `p=2`: `N_πφ(X) = 2(1+X)² = 2φN_π(X)` | agrees with Conventions (`N(u) = −1`) and §5.4's base monodromy | none |
| Contract, line 1004: ring over `r^PD_ϖ` of `O_F[[T]]→O_K`, with `φ`, `G_K`, evaluation extending `ι_ϖ` | each clause of the former gap against §0.6 | `lim R_l` = Breuil's `S`, polynomial and power-series PD presentations agree (`z^e` in the PD ideal); `φ(z) = z^p` and `φ([π^♭](1+X)⁻¹) = [π^♭]^p(1+X)^{−p}`; `X ↦ [π^♭]/π − 1` sends `log(1+X) ↦ log([π^♭]/π)` | 7 of 7 clauses stated in §0.6: ring, `φ`, `N`, `G_K`, evaluation, sequence, `N`-nilpotent part | none |
| Generality of the citation: `K` of §1.4 and Layer 5 against §0.6's base | `K = W(𝔽̄_p)[1/p](ϖ)` (infinite residue field); finite `K/ℚ_p` | §1.4: complete, discretely valued, perfect residue field; §0.6: "the general p-adic field", defined in that README's Conventions as the same class; on `main` §0.6 said finite `K/ℚ_p` | the two classes coincide at this head | none |
| *Needs:* of §5.4 (line 605) and Dependencies of Layer 5 (line 626) | slug search in every README of the head | PadicHodgeTheory §0.6 exists ("Breuil's completed semistable ring"); 0 occurrences of the retired slug left in this README or any other | citation resolves; no dangling gap marker | none |
| Description: "Section 0.6 supplies Breuil's filtered completed semistable ring, its evaluation in the de Rham period ring and its exact monodromy sequence. Four consumer gap markers are replaced by direct citations" | this folder's diff; §0.6's diff | folder: 1 gap marker retired in 4 places, 0 headings and 0 Lean declarations changed; §0.6 gains the filtration, the evaluation and the exact sequence | description agrees with the head for this folder | none |

- Source locators read against the text: 2, both CDN-STEIN (the sequences (3.29), CDN-STEIN line 1067–1068; §3.2.1 with (3.14) and the `N`-nilpotent identification, CDN-STEIN lines 925–958). The seeded sample falls entirely in untouched text and stands as previously checked.
- Cross-roadmap citations resolved at this head: PadicHodgeTheory §§0.6, 5.3, 5.4, 8.1; PadicPeriodRings §§3.1–3.3, 5.1, 5.5, 5.6, 7.1, 7.4; PadicDifferentialEquationsAndRigidCohomology §§RD.4.10, 4.11, 4.18, 4.29, 4.34, 4.38, 7.7; FiniteFlatGroupsAndIntegralPadicHodgeTheory §§R07.2.20, 2.25, 2.26, 2.28; HilbertModularVarietiesAndShimuraCurves §§R18.5.1–5.3. All exist under those numbers; 0 stale. The pull request's changes to those five suppliers remove or rename none of them.
- Record against the merge base: 8 layers, 0 removed, 0 retitled, 0 added; 0 headings and 0 items removed.
- Declared gaps left in the README: 3 (`period-rings-general-C`, `formal-syntomic-period-comparison`, `endomorphism-characteristic-polynomials`), unchanged; PadicPeriodRings at this head still has no `φ = p` plus-ring sequence over a general `C`, so the first is not already supplied.
- Elaboration of `Suggested.lean`: `sorry` warnings only (lines 131, 145, 159, 272); the file is unchanged, so the one-tactic probe and the signature comparison stand as before.
- Automatic checks at this head: all pass. Dependency check output: `depcheck: 36 roadmaps, 178 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Overlap facts: no other open pull request changes this roadmap, drops an id it cites or defines one it cites; this pull request drops none of its ids.
- Downstream use: not rerun (a review of a change; no headline statement or Lean declaration is touched).

Overlap check: read PadicLocalLanglandsForGL2QpPartII, CstConjectureForDaggerVarieties, PadicHodgeTheory; the one shared object, Breuil's ring `B̂_st^+`, is owned by PadicHodgeTheory §0.6 and cited here; the other two do not state it.

Source independence: changed passages only; 2 passages compared with 1 source (CDN-STEIN §3.2.1 and (3.29)), none shared; largest share CDN-CURVES, 123 mentions against 64 for CDN-STEIN, unchanged; contents not compared (no layer added, removed or reordered).

Research link: The fundamental diagrams of Layers 3–5 are those of Colmez–Dospinescu–Nizioł (CDN-CURVES 2021, CDN-STEIN 2018), and Layers 6–7 are their application to Drinfeld half-spaces and the Drinfeld and Lubin–Tate towers (CDN20 2017, CDN23 2022), used by PadicLocalLanglandsForGL2QpPartII; rests on the README summary and its sources.

## Not verifiable

- SS91, IS01, DS01, NAK84, KM74, BW00: settled as uncertified; not touched by this change.
- Breuil's and Kato's articles, which PadicHodgeTheory §0.6 cites for its construction: not read here; the supplier's statement was checked by computation and against CDN-STEIN §3.2.1 only.

## Source issues

- none

## For the human reviewers

- The README at this head no longer declares `completed-semistable-ring-general-K`, while `packages/ProetaleCohomologyOfPAdicCurvesAndTowers/design/plan.json` on the board still lists it (supplier PadicHodgeTheory §0.6). The entry should be retired when this pull request merges.
- The retired gap is closed by PadicHodgeTheory §0.6 as changed in this same pull request; that folder has its own review, and this acceptance assumes its §0.6 merges as it stands at this head.
