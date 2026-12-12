# Review of LogCalabiYauPairs (pull request #5442 at cccde23)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since `ca148cb`, the head the previous review accepted, so this round reads the pull request's title and description against the folder's change (one clause of the *Needs:* line of §5.3, 2 lines added and 2 removed against `main`). What they say of this roadmap is what the head shows: "§§4.0 and 6.4 of the same roadmap" is written out as NeronModelsAndSemistableAbelianVarietiesPartII §§4.0 and 6.4, and no statement, hypothesis, source locator or Check of the folder changes. Accepted with no finding; two small corrections, both in text the change does not touch, are carried over and do not block, and nothing is left for a human to decide.

## C01 — Untouched text: the folder has no `Suggested.lean`, so the Lean statement of §8.3 is built by nothing

`TauCetiRoadmap/LogCalabiYauPairs/` holds `README.md` and `metadata.toml` only; the theorem `cycle_classes_independent_and_saturation_index_sq_dvd` stands as a fenced block of the README, under "Lean interfaces" in Scope and ownership. Copied into a file and elaborated at this head's pins it gives `sorry` as its only warning, but no build will notice when a library change breaks it. Moving the block unchanged into `Suggested.lean`, with the bullets above it as the module docstring, would repair that. This is for a separate pull request.

## C02 — Untouched text: four lines of the supplier lists still describe an earlier route of §5.3, item 4

Item 4's route uses neither Stein factorisation nor the irregularity of a ruled surface; it uses the cohomology of the projective line over a ring and the genus-zero curve criterion. The lists still send a reader to the old inputs:

- In the SchemeAndStackFoundations contract of Exact supplier contracts, "§4.9 (Stein factorisation, §5.3 and §7.5; …)" would name §7.5 only; "§3.2 (`scheme_riemann_hurwitz`; §8.5)" would add `projectiveLine_characterisation` for §5.3; "§2.6 (coherent cohomology, relative Serre vanishing)" would add `projectiveSpace_cohomology` for §5.3.
- In the NeronModelsAndSemistableAbelianVarietiesPartII contract, "§6.4 (Enriques' ruledness theorem and the irregularity of a birationally ruled surface, used in §5.3, item 4)": the supplier's §6.4 states ruledness and the first étale Betti number `2g(C)`, not the irregularity, and item 4 uses only the ruledness. "§6.4 (Enriques' ruledness theorem, used in §5.3, item 4)" would be right.
- The Dependencies of Layer 5 list SchemeAndStackFoundations §4.9, which no *Needs:* line of §§5.1–5.3 cites.

This is for a separate pull request.

## Previous findings

- None: the previous review, of `ca148cb`, raised no finding. Its two small corrections lie in untouched text and are not repaired: the folder still has no `Suggested.lean` (C01 again), and the supplier lists still read "§4.9 (Stein factorisation, §5.3 and §7.5; the theorem on formal functions, §9.4)" (C02 again).

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| Description: "`LogCalabiYauPairs` §5.3: '§§4.0 and 6.4 of the same roadmap' is written out as NeronModelsAndSemistableAbelianVarietiesPartII §§4.0 and 6.4" | the folder's diff against `main` | One hunk in §5.3's *Needs:*: 2 lines out, 2 in; the roadmap name replaces "the same roadmap"; nothing else differs. | description agrees with the head | none |
| Description: "it was read as this roadmap's §6.4" (a cycle) | *Needs:* lines of §§6.1, 6.2, 6.4 at this head | §6.4 needs §6.2; §6.2 needs §6.1; §6.1 needs §5.3. This roadmap has no §4.0 (Layer 4 opens at 4.1). §5.3 now names nothing of Layer 6. | agrees | none |
| Description: outside four named roadmaps "no statement, hypothesis, source locator or Check changes" | this folder's diff: `README.md` only | 0 headings, 0 Lean lines, 0 locators, 0 Checks changed; 11 layers at the merge base and at the head. | true of this folder | none |
| Supplier §6.4 as item 4 of §5.3 uses it: `P_m = 0` for all `m > 0` gives birational to `C × ℙ¹` | `E × ℙ¹` with `D = E × {0, ∞}`; `(ℙ², triangle)` | `E × ℙ¹`: `K = −2(E × pt)`, `h⁰(mK) = 0`, `C = E`, `g = 1`, `b₁ = 2 = 2g`. `ℙ²`: `K = −3H`, `h⁰(mK) = 0`, `C = ℙ¹`, `g = 0`. | agrees | none |
| Item 4's contradiction: `h¹(Z, 𝒪_Z) = 1` for a cycle against `H¹(F, 𝒪_F) = 0` | nodal cubic (`n = 1`); triangle (`n = 3`); `E × ℙ¹` | Nodal cubic and triangle: `p_a = (3−1)(3−2)/2 = 1`, `h⁰ = 1`, so `h¹ = 1`. `E × ℙ¹`: fibres over `E` are `ℙ¹`, `h¹ = 0`; `D` has no node, so no contradiction, and `h¹(𝒪_Y) = 1`. | agrees | none |
| Supplier §6.1, Castelnuovo–Zariski (item 2, on the changed line) | `ℙ²`; `E × ℙ¹` | `ℙ²`: `h¹ = P₂ = 0`, rational. `E × ℙ¹`: `P₂ = 0`, `h¹ = 1`, not rational. Liedtke Thm 4.6: rational iff `h¹ = P₂ = 0`. | agrees | none |

The rows of the previous review, of `ca148cb`, stand for every other statement: the folder is unchanged since.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §5.3 | SchemeAndStackFoundations §2.20 | yes, on main | yes | relative dualising modules and Serre duality |
| §5.3 | SchemeAndStackFoundations §5.10 | yes, on main | yes | `adjunction`: `2p_a(C) − 2 = C · (C + K)` for an integral curve on a surface |
| §5.3 | NeronModelsAndSemistableAbelianVarietiesPartII §6.1 | yes, on main | yes | Castelnuovo–Zariski over an algebraically closed field: rational iff `H¹(𝒪) = H⁰(ω²) = 0` |
| §5.3 | NeronModelsAndSemistableAbelianVarietiesPartII §4.0 | yes, on main | yes | common resolution by point blow-ups; `π_*𝒪 = 𝒪`, `Rⁱπ_*𝒪 = 0`; `H¹(𝒪) = 0` for geometrically rational surfaces |
| §5.3 | NeronModelsAndSemistableAbelianVarietiesPartII §6.4 | yes, on main | yes | vanishing plurigenera give birational to `C × ℙ¹`, `k = k̄`, any characteristic |
| §5.3 | SchemeAndStackFoundations §2.2 | yes, on main | yes | Leray, with the relative form for a composite |
| §5.3 | SchemeAndStackFoundations §2.5 | yes, on main | yes | `noetherianSpace_vanishing` |
| §5.3 | SchemeAndStackFoundations §2.6 | yes, on main | yes | `projectiveSpace_cohomology` |
| §5.3 | SchemeAndStackFoundations §3.2 | yes, on main | yes | `projectiveLine_characterisation` |
| §5.3 | JacobianChallenge §C.2 | yes, on main | yes | flat base change, cohomology and base change |
| §5.3 | AlgebraicCurves §3.5 | yes, on main | yes | the rational function field at divisor level |
| §5.3 | AlgebraicCurves §12E | yes, on main | yes | `H¹(X, 𝒪_X)` and the function-field genus |

- **Folder diff since `ca148cb`:** empty. Against `main`: the one clause of §5.3's *Needs:*; no layer, heading, item or Lean declaration of the README at `eb02585` is removed, renumbered or retitled.
- **Title and description read against the head:** 3 sentences bear on this folder (the opening count of nine roadmaps, the sentence of exceptions, the §5.3 bullet); all three agree with it. The pull request changes nine roadmap folders and no other file. Sentences about the other eight folders are left to their reviews.
- **Source locators checked against the text:** 2, Liedtke Theorems 4.4 and 4.6 (Lie09 lines 755–758 and 770–774), cited in §5.3 beside the changed clause.
- **Library declarations opened at the pin:** 2, `RatFunc.Luroth.eq_adjoin_generator` and `RatFunc.Luroth.transcendental_generator`, in `Mathlib/FieldTheory/RatFunc/Luroth.lean`.
- **Cross-roadmap citations resolved on `main` (`1635c47`):** 12 (table above). SchemeAndStackFoundations changed on `main` since the merge base; its §§2.2, 2.5, 2.6, 2.20, 3.2 and 5.10 keep their ids, subjects and the three named declarations.
- **Dependency check:** `depcheck: 35 roadmaps, 161 edges, 0 problem(s)`; no UPWARD, CYCLE or moved line.
- **Automatic checks and elaboration:** one check failed, that the folder has no `Suggested.lean`; it is real, in untouched text, and is C01. The README holds no gap token. The embedded Lean block (one theorem, no `def`) was copied to a scratch file and elaborated with `lake env lean` at this head's pins: `sorry` is the only warning.
- **Overlap:** this head merges cleanly with `main`; the one other open pull request that changes this folder is reported to merge cleanly with it, and the description's shared-folder list names it, with no fixed order.

Overlap check: read K3Surfaces, EllipticSurfacesAndUniruledness and ToroidalEmbeddings on main, and NormalizedLinksAndModelFunctions (open); nothing shared by the change, which adds no object. Enriques' ruledness theorem and the common resolution each have one owner, NeronModelsAndSemistableAbelianVarietiesPartII §6.4 and §4.0.

Source independence: changed passages only; 1 passage (the rewritten clause of §5.3's *Needs:*, a list of roadmap citations) compared with 1 source (Liedtke §4.5, Theorems 4.4 and 4.6), none shared; largest share Hacking–Keel, 22 of about 113 locators, as counted in the earlier full review; the change adds, removes and reorders no layer, so contents were not compared again.

Research link: Layers 6–8 state the Torelli theorems of Gross–Hacking–Keel (2015) and Friedman's anticanonical pairs (2015); Layers 1–4 the log Calabi–Yau and cluster framework of Hacking–Keel (2018); Layer 10 the families of Mérindol (1982). Rests on the README's statement of purpose and references.

## Not verifiable

- The sampled targets outside §5.3 were not re-read against their sources: they lie in untouched text that the change does not affect.
- The description's counts of cycle groups on `main` and with this change (142 and 131) were not recomputed; for this folder the cycle through §5.3 and its removal were checked by hand.

Automatic checks set aside as false positives: none.

## Source issues

- none

## For the human reviewers

- none
