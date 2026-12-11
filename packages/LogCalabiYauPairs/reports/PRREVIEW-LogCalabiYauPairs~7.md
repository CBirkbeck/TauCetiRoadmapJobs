# Review of LogCalabiYauPairs (pull request #5442 at ca148cb)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 4 changed lines since `eb02585`. The one edit, in the *Needs:* line of §5.3, writes "§§4.0 and 6.4 of the same roadmap" out as NeronModelsAndSemistableAbelianVarietiesPartII §§4.0 and 6.4. The meaning is unchanged, and the new wording removes a reading that would put §5.3 in a cycle through this roadmap's §§6.1, 6.2 and 6.4. Every supplier citation of §5.3 still resolves on `main` and states what item 4 uses, and the dependency check is clean, so there is no finding. Two small corrections carried over from the previous review lie in text this change does not touch, and neither blocks. Nothing new is left for a human to decide.

## C01 — Untouched text: the folder still has no `Suggested.lean`, so the Lean statement of §8.3 is built by nothing

This is in `TauCetiRoadmap/LogCalabiYauPairs/` and its README, under "Lean interfaces" in Scope and ownership. The folder holds `README.md` and `metadata.toml` only. The theorem `cycle_classes_independent_and_saturation_index_sq_dvd` is a fenced block of the README. Copied into a file and elaborated at this head's pins, it gives `sorry` as the only warning. The contributing guide allows Lean prototypes embedded in the markdown, so this does not block. Moving the block unchanged into `Suggested.lean`, with the bullets above it as the module docstring, would let the build keep the statement true as the libraries move. This belongs in a separate pull request.

## C02 — Untouched text: four lines of the supplier lists still describe the earlier route of §5.3, item 4

The route of item 4 no longer uses Stein factorisation or the irregularity of a ruled surface. It does use the cohomology of the projective line over a ring and the genus-zero curve criterion. A reader of the lists is still sent to the old inputs:

- In the SchemeAndStackFoundations contract of Exact supplier contracts:
  - "§4.9 (Stein factorisation, §5.3 and §7.5; …)" would name §7.5 only.
  - "§3.2 (`scheme_riemann_hurwitz`; §8.5)" would add `projectiveLine_characterisation` for §5.3.
  - "§2.6 (coherent cohomology, relative Serre vanishing)" would add `projectiveSpace_cohomology` for §5.3.
- In the NeronModelsAndSemistableAbelianVarietiesPartII contract, "§6.4 (Enriques' ruledness theorem and the irregularity of a birationally ruled surface, used in §5.3, item 4)" no longer matches what the supplier states. Its §6.4 now states the first étale Betti number `2g(C)`, not the irregularity, and item 4 uses only the ruledness. "§6.4 (Enriques' ruledness theorem, used in §5.3, item 4)" would be right.
- In the Dependencies of Layer 5, §4.9 is listed although no *Needs:* line of §§5.1–5.3 cites it. It would be dropped there.

This belongs in a separate pull request.

## Previous findings

The previous review had no findings (P1 or P2). Its two small corrections lie in text this change does not touch:

- C01 (no `Suggested.lean`): not repaired. The folder holds `README.md` and `metadata.toml`. Raised again as C01, untouched text.
- C02 (supplier lists describe the earlier route): not repaired. The head still reads "§4.9 (Stein factorisation, §5.3 and §7.5; the theorem on formal functions, §9.4)", and Layer 5's Dependencies still list 4.9. Raised again as C02, untouched text, with the fourth stale line (the §6.4 contract) added.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| §5.3 *Needs:*, rewritten clause: NeronModelsAndSemistableAbelianVarietiesPartII §§4.0 and 6.4 | the old wording read as this roadmap; read as the supplier | This roadmap: no §4.0 (Layer 4 opens at §4.1); its §6.4 needs §6.2, which needs §6.1, which needs §5.3, a 4-cycle. Supplier: §4.0 and §6.4 exist and cite nothing here. | agrees | none |
| Supplier §6.4 as used in item 4: `P_m = 0` for all `m > 0` gives birational to `C × ℙ¹` | `(ℙ², triangle)`; `E × ℙ¹`, `D = E × {0, ∞}` | `K = −D`, `D ≠ 0` effective, so `h⁰(mK) = 0` for `m ≥ 1` (item 2). `ℙ²`: `C = ℙ¹`. `E × ℙ¹`: `C = E`, `g = 1`. Both match the hypotheses (smooth projective, `k = k̄`). | agrees | none |
| Supplier §4.0, point blow-up: `π_*𝒪 = 𝒪`, `Rⁱπ_*𝒪 = 0` | `ℙ²` blown up at a point | fibre over the centre is `ℙ¹`, `h¹(ℙ¹, 𝒪) = 0`, so `R¹π_*𝒪 = 0`; `π_*𝒪 = 𝒪` by normality. Leray: `R¹f_*𝒪_Y ≅ R¹p_*𝒪 = 0`. | agrees | none |
| Supplier §4.0, `H¹(𝒪) = 0` for a geometrically rational surface (end of item 4) | `ℙ²`, `ℙ¹ × ℙ¹` | `h⁰ = 1`, `h¹ = h² = 0`, `χ = 1` on both. | agrees | none |
| Supplier §6.1, Castelnuovo–Zariski (item 2, on the changed line) | `ℙ²`; `E × ℙ¹` | `ℙ²`: `h¹ = P₂ = 0`, rational. `E × ℙ¹`: `P₂ = 0`, `h¹ = 1`, not rational. Liedtke Thm 4.6, p. 21: rational iff `h¹ = P₂ = 0`. | agrees | none |
| Liedtke Thm 4.4, p. 21, cited beside §6.4 | `E × ℙ¹` | Source: `κ = −∞` gives birational to `ℙ¹ × C`, `h¹ = b₁/2 = g(C)`. `E × ℙ¹`: `b₁ = 2`, `h¹ = 1 = g(E)`; supplier §6.4's `b₁ = 2g(C)` agrees. | agrees | none |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §5.3 | SchemeAndStackFoundations §2.20 | yes, on main | yes | dualising sheaf and Serre duality on a Cohen–Macaulay projective scheme over a field; gives `ω_D ≅ 𝒪_D` and `h¹(𝒪_Z) = 1` |
| §5.3 | SchemeAndStackFoundations §5.10 | yes, on main | yes | `adjunction`: `2p_a(C) − 2 = C · (C + K)` for an integral curve on a surface |
| §5.3 | NeronModelsAndSemistableAbelianVarietiesPartII §6.1 | yes, on main | yes | Castelnuovo–Zariski over an algebraically closed field of any characteristic: rational iff `H¹(𝒪) = H⁰(ω²) = 0` |
| §5.3 | NeronModelsAndSemistableAbelianVarietiesPartII §4.0 | yes, on main | yes | common resolution by point blow-ups; `π_*𝒪 = 𝒪`, `Rⁱπ_*𝒪 = 0` for a point blow-up; `H¹(𝒪) = 0` for a geometrically rational surface |
| §5.3 | NeronModelsAndSemistableAbelianVarietiesPartII §6.4 | yes, on main | yes | vanishing plurigenera give birational to `C × ℙ¹`, `C` smooth projective connected, `k = k̄`, any characteristic |
| §5.3 | SchemeAndStackFoundations §2.2 | yes, on main | yes | Leray, with the relative form for a composite `g ∘ f` |
| §5.3 | SchemeAndStackFoundations §2.5 | yes, on main | yes | `noetherianSpace_vanishing`: cohomology vanishes above the Krull dimension |
| §5.3 | SchemeAndStackFoundations §2.6 | yes, on main | yes | `projectiveSpace_cohomology` over every ring `A`: `H¹(ℙ¹_A, 𝒪) = 0` |
| §5.3 | SchemeAndStackFoundations §3.2 | yes, on main | yes | `projectiveLine_characterisation`: genus `0`, `H⁰ = k` and a rational point give `ℙ¹_k` |
| §5.3 | JacobianChallenge §C.2 | yes, on main | yes | proper `f`, `S` locally Noetherian, `F` coherent and flat over `S`: a finite projective complex computes cohomology after base change |
| §5.3 | AlgebraicCurves §3.5 | yes, on main | yes | `g(k(X)) = 0` for the rational function field |
| §5.3 | AlgebraicCurves §12E | yes, on main | yes | `dim H¹(X, 𝒪_X)` equals the function-field genus |

- **Source locators checked against the text:** 2, Liedtke Theorems 4.4 and 4.6 on printed p. 21 (Lie09 lines 755–774). These are in §5.3, beside the changed citation.
- **Library declarations opened at the pin:** `RatFunc.Luroth.eq_adjoin_generator` and `RatFunc.Luroth.transcendental_generator`, both in `Mathlib/FieldTheory/RatFunc/Luroth.lean`.
- **Cross-roadmap citations resolved on `main` (`1b22e9f`):** 12, every supplier item of §5.3's *Needs:* line (table above). The suppliers' §§4.0, 6.1 and 6.4 were read in full.
- **Dependency check:** `depcheck: 28 roadmaps, 137 edges, 0 problem(s)`. No UPWARD, CYCLE or moved line. Read by hand, no *Needs:* line of this roadmap leads back to §5.3 once the clause names the supplier.
- **Automatic checks:** one failed, the folder lacks `Suggested.lean`. It is real, in untouched text, and weighed in C01. No gap token is in the README.
- **Elaboration:** the 23-line embedded Lean block was elaborated at this head's pins with `lake env lean`; `sorry` is the only warning. There is one theorem and no `def`, so no binder is lost.
- **Record:** no layer, heading, item or Lean declaration of the README at `eb02585` is removed, renumbered or retitled. The other eight changed folders are the pull request's own and are reviewed separately; nothing else outside the folder changed.
- **Seeded sample and pull request text:** none of the fifteen sampled targets lies in the changed or affected text. This roadmap's §6.4 was read only to confirm that §5.3 uses nothing of it. The description's bullet for this roadmap matches the diff, and its claim that no statement, hypothesis, locator or Check changes holds here.

Overlap check: read K3Surfaces, EllipticSurfacesAndUniruledness and AlgebraicModuliForArithmeticGeometryPartII on main, and NormalizedLinksAndModelFunctions (open). The change adds no object. Enriques' ruledness theorem has one owner, NeronModelsAndSemistableAbelianVarietiesPartII §6.4, which K3Surfaces also cites; EllipticSurfacesAndUniruledness proves only the easy direction (ruled implies `P_n = 0`). The common resolution has one owner, NeronModelsAndSemistableAbelianVarietiesPartII §4.0. The one other open pull request changing this folder merges cleanly with this head, and the description states that the two have no fixed order.

Source independence: changed passages only. 1 passage (the rewritten clause of §5.3's *Needs:*, a list of roadmap citations) was compared with 1 source (Liedtke §4.5, Theorems 4.4 and 4.6); nothing is shared. The largest share is Hacking–Keel, 22 of about 113 locators, as in the previous review. The change adds, removes and reorders no layer, so the contents were not compared again.

Research link: Layers 6–8 state the Torelli theorems of Gross–Hacking–Keel (2015) and the anticanonical pairs of Friedman (2015). Layers 1–4 state the log Calabi–Yau and cluster framework of Hacking–Keel (2018), §8.4 the classification of Mizuno (2024), and Layer 10 the families of Mérindol (1982). This rests on the README's statement of purpose and its references.

## Not verifiable

- Looijenga 1981, Chapter I, (5.2) and (5.3); Looijenga 1982, appendix to Naruki; Kollár–Mori; Demazure II–IV; Sakai §4: as in the previous reviews, no legal copy was found. None of these locators is in the changed text.

Automatic checks set aside as false positives: none.

## Source issues

- none

## For the human reviewers

- none
