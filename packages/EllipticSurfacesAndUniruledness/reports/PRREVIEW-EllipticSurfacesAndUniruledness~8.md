# Review of EllipticSurfacesAndUniruledness (pull request #7139 at 7db45d1)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 10 changed lines since `84200f8`. Accepted: the new Downstream-consumers bullet and the revised "Corollaries elsewhere" paragraph agree with HilbertModularSurfaces at this head and with §§0.3 and 1.2–1.4 and the declarations they name (a Lean probe applies those theorems at k = ℂ), and the build, the dependency check (no cycle with the new consumer) and the description agree with the head. There are two small corrections, one of them on untouched text, and one format note on untouched text, none blocking; nothing is left for a human to decide.

## C01 — The new consumer bullet glosses §1.3 as "P_m = 0 on rational surfaces", which fails at m = 0.

Read as written, the gloss claims a false value for P_0, and it drops the hypothesis that HilbertModularSurfaces itself writes when it cites the same section (its §5.2 and its supplier row say "`P_m = 0` (`m ≥ 1`)"). Convention 4 sets P_0 = h⁰(O) = 1. The Check of §0.1 (line 211) says that m ≥ 1 is necessary in §1.3, and §1.3's surface corollary (line 399) states P_n(S) = 0 only for n ≥ 1. The fix, in the Downstream consumers bullet at line 973, is "§1.3 (P_m = 0 for m ≥ 1 on rational surfaces)".

## C02 — Untouched text: README §0.4, lines 268–271, describes a CrystallineCohomologyPartII gap that roadmap no longer has.

The sentence sends the reader to a `gap:quasi-coherent-kunneth` in CrystallineCohomologyPartII's supplier contract "From TauCetiRoadmap.SchemeAndStackFoundations", and says that roadmap asks SchemeAndStackFoundations for Künneth. On main the token occurs nowhere in CrystallineCohomologyPartII. Its §6.8 *Needs:* line cites "EllipticSurfacesAndUniruledness §0.4, Künneth formula for quasi-coherent cohomology over a field". Its supplier contracts have a subsection "From TauCetiRoadmap.EllipticSurfacesAndUniruledness" naming §0.4 for A ×_k A. A separate pull request could replace the sentence with "CrystallineCohomologyPartII §6.8 consumes it, for A ×_k A with A an abelian variety" and add that roadmap to Downstream consumers. The repair of this review leaves the sentence alone.

## N01 — Untouched text: Convention 5 (lines 124–125) could name Mathlib's `Scheme.IsRationalOver`.

`Mathlib/AlgebraicGeometry/Birational/Birational.lean` declares `Scheme.IsRationalOver` next to `Scheme.BirationalOver`. For a surface the two notions of rationality agree. A clause saying so would connect Convention 5 to the library's predicate. This is the previous review's format note, which is still open.

## Previous findings

- The previous review, of an earlier pull request at `d0a2349`, accepted the roadmap with no open finding. Its one format note, on naming `Scheme.IsRationalOver` in Convention 5, is not repaired: Convention 5 still names only `Scheme.BirationalOver`. It lies in untouched text that this change does not affect, and is N01 above.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result | Change |
| --- | --- | --- | --- | --- |
| §1.2 `plurigenus_eq_of_partialIso`, case n = 2, k = ℂ, along a contraction (new bullet; Corollaries) | Bl_p P² → P²; Bl_p of a quartic K3 → K3; m = 0, 1, 2 | P²: P_0 = 1 = 1, P_1 = P_2 = 0 = 0; K3: P_m = 1 = 1 for all m; K² 8 vs 9 and −1 vs 0 (not claimed invariant) | holds | none |
| §1.4 `irregularity_eq_of_partialIso`, `eulerCharStructureSheaf_eq_of_partialIso` (new bullet; Corollaries) | Bl_p(E × E′) → E × E′; Bl_p P² → P² | abelian: q = 2 = 2, χ = 0 = 0, p_g = h²(O) = 1 = 1; P²: q = 0 = 0, χ = 1 = 1 | holds | none |
| §0.3 `hodgeOneZero_eq_irregularity`, "h^(1,0) = q over ℂ" (new bullet) | abelian surface; C × D with g = h = 2; characteristic p | 2 = 2; 4 = 4 (§0.4); char p is outside the claim, and Convention 4 asserts no relation there | holds as qualified | none |
| §1.3 surface corollary as glossed, "P_m = 0 on rational surfaces" (new bullet) | P², F₁; m = 0, 1, 2 | m = 0: P_0 = 1 ≠ 0; m = 1, 2: ω_P² = O(−3) and −K_F₁ effective give 0 = 0 | holds for m ≥ 1 only | C01 |
| The four declarations at k = ℂ, as HilbertModularSurfaces §5.1 and Convention 10 use them (Lean probe) | complex surfaces X, X′ : Scheme.{0}, a PartialIso over Spec ℂ | conjunction of P_m, q, χ invariance and h^(1,0) = q elaborates; `n := 2` must be supplied to `plurigenus_eq_of_partialIso` | holds | none |
| §1.4 route, common resolution (cited by the new bullet) | Stacks, Lemmas 54.17.1–54.17.2 | 0C5R: proper birational morphism of regular 2-dimensional integral Noetherian schemes is a chain of point blowups; 0C5S: birational iff zig-zag of point blowups | supports the route | none |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Downstream consumers, new bullet (line 971) | HilbertModularSurfaces §§5.1–5.2, at this head | yes | yes: §5.1 cites §§1.2, 1.4; §5.2 cites §§1.3–1.4; its Convention 10 reads Convention 4 and §0.3 | consumer citation |
| Corollaries elsewhere (line 1012) | HilbertModularSurfaces §5.1, at this head | yes | yes: it names `plurigenus_eq_of_partialIso`, `irregularity_eq_of_partialIso`, `eulerCharStructureSheaf_eq_of_partialIso` and proves nothing again | consumer citation |
| Not owned here, untouched (line 1017) | HilbertModularSurfaces §§5.1–5.2 | yes | yes: contraction, minimal models and the κ table stay there | unaffected by the change |
| §1.5, untouched (line 445) | HilbertModularSurfaces consumes NeronModelsAndSemistableAbelianVarietiesPartII §6.1 | yes | yes: its supplier contract still consumes §6.1 for Castelnuovo–Zariski | unaffected |

- Downstream use: HilbertModularSurfaces §5.1, invariance of P_m, p_g, q = h^(1,0), χ under contraction over ℂ. It has 4 clauses: P_m and p_g → §1.2 `plurigenus_eq_of_partialIso`; h¹(O) and χ → §1.4; h^(1,0) = h¹(O) → §0.3 `hodgeOneZero_eq_irregularity`; birational map over ℂ → Mathlib `Scheme.PartialIso`, `PartialIso.IsOver`.
- Source locators checked: Stacks Lemmas 54.17.1 and 54.17.2 (tags 0C5R, 0C5S), read on the Stacks project site. Kollár, Corollary IV.1.11 (§1.3) was not readable.
- Library declarations opened at the pin: Mathlib `Scheme.PartialIso`, `PartialIso.IsOver`, `Scheme.BirationalOver`, `Scheme.IsRationalOver` (`Mathlib/AlgebraicGeometry/Birational/Birational.lean`). The five declarations that HilbertModularSurfaces names were opened in `Suggested.lean`.
- Cross-roadmap citations resolved: the 4 rows above; CrystallineCohomologyPartII §6.8 and its supplier contracts on main (C02); K3SurfacesAndSymplecticBoundedness, Part II §birational-surface-forms on main, which still carries its request for two-form invariance.
- Dependency check: `depcheck: 41 roadmaps, 142 edges, 0 problem(s)`, with no UPWARD or CYCLE line. Run on HilbertModularSurfaces at this head: `depcheck: 41 roadmaps, 141 edges, 0 problem(s)`. This README cites HilbertModularSurfaces in no *Needs:* line, so the new consumer edge makes no cycle. Both roadmaps are on main. The only change outside the folder is `TauCetiRoadmap/HilbertModularSurfaces/README.md`, the pull request's own folder.
- Automatic checks: all passed. Elaboration of `Suggested.lean` gave 19 `sorry` warnings and nothing else. `Suggested.lean` is unchanged since the merge base, and the elaborated signatures show no lost binder. No layer, heading or item was removed or retitled, comparing the merge base with this head.
- The pull request's title and description were read against this head. Every sentence about this folder holds: the consumer listing, the Corollaries paragraph, both `Suggested.lean` files unchanged, and no cycle through NeronModelsAndSemistableAbelianVarietiesPartII §6.1. The description has no summary block. #5417, the other open pull request on this folder, leaves this README unchanged and merges cleanly with this one.
- Overlap check: read K3Surfaces, K3SurfacesAndSymplecticBoundedness and GenusOneCurvesAndJacobians on main, and HilbertModularSurfaces at this head. The one shared object is the birational invariance of P_m, p_g, q and χ for complex surfaces; its owner is this roadmap (§§1.2, 1.4). HilbertModularSurfaces §5.1 now cites it instead of stating it, so it no longer has a second owner. Two-form invariance, which K3SurfacesAndSymplecticBoundedness requests, is owned here (§§1.2–1.3). Nothing else is shared.

Source independence: changed passages only. 2 passages (the new consumer bullet and the revised Corollaries paragraph) were compared with HilbertModularSurfaces §§5.1–5.2 and with this README's §§0.3 and 1.2–1.4. Neither passage cites or paraphrases a source, and no wording is shared. The largest share of locators is Kollár and Cossec–Dolgachev–Liedtke, about 7 each of about 50, as in the previous review; this was not recounted, since no locator changed. No layer was added, removed or reordered, so the arrangement was not compared. Kollár's text could not be read.

Research link: Layer 2 states Kollár 1996, Corollary IV.1.11; §1.5 is Zariski 1958 as proved in Liedtke 2013, Theorem 9.2; Layer 3 is the Weierstrass-model theory of Cossec–Dolgachev–Liedtke 2024, §4.4, with Ogg 1967 and Saito 1988; Layer 1 now feeds the Enriques–Kodaira placement in HilbertModularSurfaces §§5.1–5.2. Rests on the README's References and that roadmap.

Scope: mainstream mathematics — the change adds no section, target or source; headline sources: Kollár (Springer, Ergebnisse 32, 1996), Hartshorne (Springer, GTM 52, 1977), Zariski (Illinois J. Math. 2, 1958), Ogg (Amer. J. Math. 89, 1967); venues as the README records them, not re-fetched; no cited author is the pull request's author.

## Not verifiable

- Kollár, *Rational Curves on Algebraic Varieties*, Corollary IV.1.11 (the locator of §1.3, which the new bullet cites): Springer, and no legal open copy exists.
- Hartshorne, Theorem II.8.19 and Exercise II.8.8 (the locator of §1.2, which the new bullet cites): Springer, and no legal open copy exists.

Automatic checks set aside as false positives: the two supplier gaps listed as inherited from main are not gaps of this roadmap. Each token appears in a sentence (§0.4, line 269; §1.3, line 400) that names another roadmap's request, from CrystallineCohomologyPartII and from K3SurfacesAndSymplecticBoundedness. In both cases the request is to SchemeAndStackFoundations, and the section of this roadmap proves the statement itself. The first sentence is out of date (C02).

## Source issues

- none

## For the human reviewers

- none
