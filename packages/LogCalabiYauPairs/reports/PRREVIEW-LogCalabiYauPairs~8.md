# Review of LogCalabiYauPairs (pull request #5442 at ca148cb)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 4 changed lines since `eb02585`. The one edit, in the *Needs:* line of §5.3, replaces "§§4.0 and 6.4 of the same roadmap" by NeronModelsAndSemistableAbelianVarietiesPartII §§4.0 and 6.4; the meaning is the one item 4's route already had, and the wording no longer admits the reading that puts §5.3 behind this roadmap's own §6.4, which needs §5.3 through §§6.2 and 6.1. All twelve supplier citations of §5.3 were opened on `main` and state what is used, the dependency check reports no problem, and the embedded Lean statement elaborates, so there is no finding. Two small corrections, both in text the change does not touch, are carried over from the previous review and do not block; nothing is left for a human to decide.

## C01 — Untouched text: the folder has no `Suggested.lean`, so the Lean statement of §8.3 is built by nothing

In `TauCetiRoadmap/LogCalabiYauPairs/`, the folder holds `README.md` and `metadata.toml` only; the theorem `cycle_classes_independent_and_saturation_index_sq_dvd` stands as a fenced block of the README, under "Lean interfaces" in Scope and ownership. Copied into a file and elaborated at this head's pins it gives `sorry` as its only warning, but no build will notice when a library change breaks it. Moving the block unchanged into `Suggested.lean`, with the bullets above it as the module docstring, would repair that. This is for a separate pull request.

## C02 — Untouched text: four lines of the supplier lists still describe an earlier route of §5.3, item 4

Item 4's route uses neither Stein factorisation nor the irregularity of a ruled surface; it uses the cohomology of the projective line over a ring and the genus-zero curve criterion. The lists still send a reader to the old inputs:

- In the SchemeAndStackFoundations contract of Exact supplier contracts, "§4.9 (Stein factorisation, §5.3 and §7.5; …)" would name §7.5 only; "§3.2 (`scheme_riemann_hurwitz`; §8.5)" would add `projectiveLine_characterisation` for §5.3; "§2.6 (coherent cohomology, relative Serre vanishing)" would add `projectiveSpace_cohomology` for §5.3.
- In the NeronModelsAndSemistableAbelianVarietiesPartII contract, "§6.4 (Enriques' ruledness theorem and the irregularity of a birationally ruled surface, used in §5.3, item 4)": the supplier's §6.4 states ruledness and the first étale Betti number `2g(C)`, not the irregularity, and item 4 uses only the ruledness. "§6.4 (Enriques' ruledness theorem, used in §5.3, item 4)" would be right.
- The Dependencies of Layer 5 list SchemeAndStackFoundations §4.9, which no *Needs:* line of §§5.1–5.3 cites.

This is for a separate pull request.

## Previous findings

The previous review, of this same head, had no finding. Its two small corrections lie in untouched text and are not repaired: the folder still has no `Suggested.lean` (C01 again), and the supplier lists still read "§4.9 (Stein factorisation, §5.3 and §7.5; the theorem on formal functions, §9.4)" (C02 again).

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| §5.3 *Needs:*, rewritten clause (supplier §§4.0 and 6.4) | "same roadmap" read as this roadmap; as the supplier | This roadmap: no §4.0 (Layer 4 opens at 4.1); §6.4 needs §6.2, needs §6.1, needs §5.3: a cycle. Supplier: both sections exist, neither names this roadmap. | agrees | none |
| Supplier §6.4 as item 4 uses it: `P_m = 0` for all `m > 0` gives birational to `C × ℙ¹` | `E × ℙ¹` with `D = E × {0, ∞}`; `(ℙ², triangle)` | `E × ℙ¹`: `K = −2(E × pt)`, `h⁰(mK) = 0`, `C = E`, `g = 1`. `ℙ²`: `K = −3H`, `h⁰(mK) = 0`, `C = ℙ¹`. Hypotheses (smooth projective, `k = k̄`) match. | agrees | none |
| Supplier §4.0, point blow-up: `π_*𝒪 = 𝒪`, `Rⁱπ_*𝒪 = 0`, used for both `a` and `b` | `ℙ²` blown up at a point | Fibre over the centre `ℙ¹`, `h¹(ℙ¹, 𝒪) = 0`; Leray over `C` on both sides: `R¹f_*𝒪_Y ≅ R¹p_*𝒪 = 0` since `H¹(ℙ¹_A, 𝒪) = 0`. | agrees | none |
| Supplier §4.0, `H¹(𝒪) = 0` on a geometrically rational surface (last step of item 4) | `ℙ²`, `ℙ¹ × ℙ¹` | `h⁰ = 1`, `h¹ = h² = 0`, `χ = 1` for both. | agrees | none |
| Item 4's contradiction: `h¹(Z, 𝒪_Z) = 1` for a cycle against `H¹(F, 𝒪_F) = 0` | nodal cubic (`n = 1`); triangle (`n = 3`); Check `E × ℙ¹` | Cycle: `p_a = 1`, `h⁰ = 1`, so `h¹ = 1`. `E × ℙ¹`: fibres of `Y → E` are `ℙ¹`, `h¹ = 0`; `D` has no node, so no contradiction; `h¹(𝒪_Y) = 1`. | agrees | none |
| Supplier §6.1, Castelnuovo–Zariski (item 2, on the changed line) | `ℙ²`; `E × ℙ¹` | `ℙ²`: `h¹ = P₂ = 0`, rational. `E × ℙ¹`: `P₂ = 0`, `h¹ = 1`, not rational. Liedtke Thm 4.6: rational iff `h¹ = P₂ = 0`. | agrees | none |
| Liedtke Thm 4.4, cited beside supplier §6.4 | `E × ℙ¹` | Source: `κ = −∞` gives birational to `ℙ¹ × C`, `h¹ = b₁/2 = g(C)`. `E × ℙ¹`: `b₁ = 2`, `h¹ = 1 = g(E)`. | agrees | none |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §5.3 | SchemeAndStackFoundations §2.20 | yes, on main | yes | relative dualising modules and Serre duality; gives `ω_D ≅ 𝒪_D` and `h¹(𝒪_Z) = 1` |
| §5.3 | SchemeAndStackFoundations §5.10 | yes, on main | yes | `adjunction`: `2p_a(C) − 2 = C · (C + K)` for an integral curve on a surface |
| §5.3 | NeronModelsAndSemistableAbelianVarietiesPartII §6.1 | yes, on main | yes | Castelnuovo–Zariski over an algebraically closed field: rational iff `H¹(𝒪) = H⁰(ω²) = 0` |
| §5.3 | NeronModelsAndSemistableAbelianVarietiesPartII §4.0 | yes, on main | yes | common resolution by point blow-ups; `π_*𝒪 = 𝒪`, `Rⁱπ_*𝒪 = 0`; `H¹(𝒪) = 0` for geometrically rational surfaces |
| §5.3 | NeronModelsAndSemistableAbelianVarietiesPartII §6.4 | yes, on main | yes | vanishing plurigenera give birational to `C × ℙ¹`, `C` smooth projective connected, `k = k̄`, any characteristic |
| §5.3 | SchemeAndStackFoundations §2.2 | yes, on main | yes | Leray, with the relative form for a composite |
| §5.3 | SchemeAndStackFoundations §2.5 | yes, on main | yes | `noetherianSpace_vanishing`: vanishing above the Krull dimension |
| §5.3 | SchemeAndStackFoundations §2.6 | yes, on main | yes | `projectiveSpace_cohomology` over every ring `A`, so `H¹(ℙ¹_A, 𝒪) = 0` |
| §5.3 | SchemeAndStackFoundations §3.2 | yes, on main | yes | `projectiveLine_characterisation`: genus `0`, `H⁰ = k`, a rational point give `ℙ¹_k` |
| §5.3 | JacobianChallenge §C.2 | yes, on main | yes | `f` proper, `S` locally Noetherian, `F` coherent and flat over `S`: a bounded finite projective complex computes cohomology after base change |
| §5.3 | AlgebraicCurves §3.5 | yes, on main | yes | `g(k(X)) = 0` for the rational function field |
| §5.3 | AlgebraicCurves §12E | yes, on main | yes | `dim H¹(X, 𝒪_X)` equals the function-field genus |

- **Source locators checked against the text:** 2, Liedtke Theorems 4.4 and 4.6, both on printed p. 21 (Lie09 lines 755–758 and 770–774), cited in §5.3 beside the changed clause.
- **Library declarations opened at the pin:** 2, `RatFunc.Luroth.eq_adjoin_generator` and `RatFunc.Luroth.transcendental_generator`, in `Mathlib/FieldTheory/RatFunc/Luroth.lean`.
- **Cross-roadmap citations resolved on `main` (`d39b787`):** 12, every supplier item of §5.3's *Needs:* line (table above). Neither supplier folder nor this folder changed on `main` since the merge base.
- **Dependency check:** `depcheck: 27 roadmaps, 131 edges, 0 problem(s)`; no UPWARD, CYCLE or moved line. By hand: §6.1 needs §5.3, §6.2 needs §6.1, §6.4 needs §6.2, and §5.3 now names nothing of Layer 6.
- **Automatic checks:** one failed, that the folder has no `Suggested.lean`; it is real, in untouched text, and is C01. The README holds no gap token.
- **Elaboration:** the embedded Lean block (one theorem, no `def`) was copied to a scratch file and elaborated with `lake env lean` at this head's pins: `sorry` is the only warning.
- **Record and outside changes:** no layer, heading, item or Lean declaration of the README at `eb02585` is removed, renumbered or retitled; outside this folder the pull request changes only the eight other folders that are its own.
- **Seeded sample and the pull request's text:** of the fifteen sampled targets only §5.3 lies in the changed text, and it was checked as above; the others are untouched and unaffected. The description's sentence on this roadmap matches the diff, and its claim that no statement, hypothesis, locator or Check changes holds for this folder.

Overlap check: read K3Surfaces, EllipticSurfacesAndUniruledness and LefschetzPencilsAndVanishingCycles on main, and NormalizedLinksAndModelFunctions (open); nothing shared by the change, which adds no object. Enriques' ruledness theorem and the common resolution each have one owner, NeronModelsAndSemistableAbelianVarietiesPartII §6.4 and §4.0. The one other open pull request that changes this folder merges cleanly with this head, and the description says the two have no fixed order.

Source independence: changed passages only; 1 passage (the rewritten clause of §5.3's *Needs:*, a list of roadmap citations) compared with 1 source (Liedtke §4.5, Theorems 4.4 and 4.6), none shared; largest share Hacking–Keel, 22 of about 113 locators, as counted in the earlier full review; the change adds, removes and reorders no layer, so contents were not compared again.

Research link: Layers 6–8 state the Torelli theorems of Gross–Hacking–Keel (2015) and Friedman's anticanonical pairs (2015); Layers 1–4 the log Calabi–Yau and cluster framework of Hacking–Keel (2018); Layer 10 the families of Mérindol (1982). Rests on the README's statement of purpose and references.

## Not verifiable

- The sampled targets outside §5.3 were not re-read against their sources: they lie in untouched text that the change does not affect.

Automatic checks set aside as false positives: none.

## Source issues

- none

## For the human reviewers

- none
