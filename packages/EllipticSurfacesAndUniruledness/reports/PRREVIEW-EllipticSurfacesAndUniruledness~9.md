# Review of EllipticSurfacesAndUniruledness (pull request #7139 at 7db45d1)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 10 changed lines since `84200f8`. Accepted: the new Downstream-consumers bullet and the revised "Corollaries elsewhere" paragraph say what HilbertModularSurfaces cites at this head, and what they attribute to Convention 4 and §§0.3, 1.2–1.4 is what those sections and their declarations state; the build, the dependency check (no cycle through the new consumer) and the description agree with the head. There are two small corrections, one of them on untouched text, and one format note on untouched text, none blocking; nothing is left for a human to decide.

## C01 — The new consumer bullet glosses §1.3 as "P_m = 0 on rational surfaces", which fails at m = 0.

Read as written the gloss gives a wrong value for P_0, and it drops the hypothesis that HilbertModularSurfaces itself writes when it cites the same section (its §5.2 and its supplier row say "`P_m = 0` (`m ≥ 1`)"). Convention 4 sets P_0 = h⁰(O) = 1; the last Check of §0.1 (line 211) says the hypothesis m ≥ 1 of §1.3 is necessary; §1.3's surface corollary (line 398) states P_n(S) = 0 only for n ≥ 1, and `plurigenus_eq_zero_of_isSeparablyUniruled` carries `1 ≤ m`. In the Downstream consumers bullet, line 973, write "§1.3 (P_m = 0 for m ≥ 1 on rational surfaces)".

## C02 — Untouched text: README §0.4, lines 268–271, describes a request of CrystallineCohomologyPartII that that roadmap no longer makes.

The sentence points to a `gap:quasi-coherent-kunneth` in CrystallineCohomologyPartII's supplier contract "From TauCetiRoadmap.SchemeAndStackFoundations" and says that roadmap asks SchemeAndStackFoundations for the Künneth formula. On main the token occurs nowhere in CrystallineCohomologyPartII: its §6.8 *Needs:* line cites "EllipticSurfacesAndUniruledness §0.4, Künneth formula for quasi-coherent cohomology over a field", and its supplier contracts have a subsection "From TauCetiRoadmap.EllipticSurfacesAndUniruledness" naming §0.4 for A ×_k A. A separate pull request could replace the sentence by "CrystallineCohomologyPartII §6.8 consumes it, for A ×_k A with A an abelian variety", and list that roadmap under Downstream consumers. The repair of this review leaves the sentence alone. (The other such sentence, in §1.3 at line 400, is still accurate: K3SurfacesAndSymplecticBoundedness, Part II §birational-surface-forms, still carries its request.)

## N01 — Untouched text: Convention 5 (lines 124–125) could name Mathlib's `Scheme.IsRationalOver`.

`Mathlib/AlgebraicGeometry/Birational/Birational.lean` declares the class `Scheme.IsRationalOver` beside `Scheme.BirationalOver`; a clause relating it to "birational over k to P²_k" would tie the convention to the library's predicate.

## Previous findings

- The previous review read this same head and had no finding. Its small corrections C01 and C02 and its format note N01 stand as written above; nothing changed since, so none is repaired.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result | Change |
| --- | --- | --- | --- | --- |
| §1.2 `plurigenus_eq_of_partialIso` at n = 2, k = ℂ, along a contraction (new bullet; Corollaries) | Bl_p P² → P², m = 0, 1, 2; Bl_p of a quartic K3 (K′ = E) | P²: 1 = 1, 0 = 0, 0 = 0; K3: h⁰(mE) = 1 = 1 for all m; K² 8 ≠ 9 (not claimed) | holds | none |
| p_g among the invariants (new bullet; Corollaries) | p_g = P_1 (Convention 4) vs h²(O) (§0.2, §1.4) | abelian surface and its blowup: P_1 = 1 = 1, h²(O) = 1 = 1 | holds, by §1.2 or §1.4 | none |
| §1.4 `irregularity_eq_of_partialIso`, `eulerCharStructureSheaf_eq_of_partialIso` (new bullet; Corollaries) | Bl_p(E × E′) → E × E′; Bl_p P² → P² | q: 2 = 2, χ: 0 = 0; q: 0 = 0, χ: 1 = 1 | holds | none |
| §0.3 `hodgeOneZero_eq_irregularity`, glossed "h^(1,0) = q over ℂ" (new bullet) | abelian surface; C × D of genera 2, 2; characteristic p | 2 = 2; 4 = 4; char p outside the gloss ("over ℂ"), signature has `[CharZero k]` | holds as qualified | none |
| §1.3 surface corollary, glossed "P_m = 0 on rational surfaces" (new bullet) | P², P¹ × P¹; m = 0, 1, 2 | m = 0: P_0 = 1 ≠ 0; m = 1, 2: h⁰(O(−3m)) = 0, h⁰(O(−2m, −2m)) = 0 | holds for m ≥ 1 only | C01 |
| "in the case n = 2, k = ℂ" against the signatures | `plurigenus_eq_of_partialIso` (`{n : ℕ}`, `[IsAlgClosed k]`), surface theorems (`IsSmoothProjectiveSurface` = variety of dimension 2) | n = 2 and k = ℂ are admissible instances; no CharZero needed for §§1.2, 1.4; `[CharZero k]` holds for ℂ in §0.3 | specialisation is valid | none |
| §1.4 route, common resolution (cited section) | Stacks Lemmas 54.17.1, 54.17.2 | 0C5R: proper birational morphism of regular 2-dimensional integral Noetherian schemes is a sequence of point blowups; 0C5S: birational iff zig-zag of point blowups | supports the route | none |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Downstream consumers, new bullet (line 971) | HilbertModularSurfaces §§5.1–5.2, at this head | yes | yes: §5.1 *Needs* §§1.2, 1.4; §5.2 *Needs* §§1.3–1.4; its Convention 10 reads Convention 4 and §0.3 | consumer citation |
| Corollaries elsewhere (line 1012) | HilbertModularSurfaces §5.1, at this head | yes | yes: it names the three `…_eq_of_partialIso` declarations and says "cited, not proved again" | consumer citation |
| Not owned here, untouched (line 1017) | HilbertModularSurfaces §§5.1–5.2 | yes | yes: contraction, minimal models and the κ rows remain there | unaffected |
| §1.5, untouched (line 445) | HilbertModularSurfaces consuming NeronModelsAndSemistableAbelianVarietiesPartII §6.1 | yes | yes: its §5.2 *Needs* and supplier row still name §6.1 | unaffected |

- Downstream use: HilbertModularSurfaces §5.1, invariance of P_m, p_g, q = h^(1,0), χ under contraction over ℂ, 4 clauses: P_m, p_g → §1.2 `plurigenus_eq_of_partialIso`; h¹(O), χ → §1.4; h^(1,0) = h¹(O) → §0.3 `hodgeOneZero_eq_irregularity`; birational map over ℂ → Mathlib `Scheme.PartialIso`, `PartialIso.IsOver` (Convention 5).
- Source locators checked: 2 (Stacks Lemmas 54.17.1 and 54.17.2, tags 0C5R and 0C5S, read on the Stacks project site); 2 not readable (below).
- Library declarations opened at the pin: Mathlib `Scheme.BirationalOver`, `Scheme.IsRationalOver` (`Mathlib/AlgebraicGeometry/Birational/Birational.lean`); in `Suggested.lean` the five theorems the consumer relies on and the definitions `plurigenus`, `geometricGenus`, `irregularity`, `hodgeOneZero`, `eulerCharStructureSheaf`, all of which HilbertModularSurfaces Convention 10 names.
- Cross-roadmap citations resolved: the 4 rows above; CrystallineCohomologyPartII §6.8 and its supplier contracts on main (C02); K3SurfacesAndSymplecticBoundedness on main (its request for two-form invariance is still there).
- Dependency check: `depcheck: 45 roadmaps, 158 edges, 0 problem(s)`, no UPWARD or CYCLE line; on HilbertModularSurfaces at this head `depcheck: 45 roadmaps, 157 edges, 0 problem(s)`. This README names HilbertModularSurfaces on no *Needs:* line, so the new consumer edge closes no cycle. The only change outside the folder is `TauCetiRoadmap/HilbertModularSurfaces/README.md`, the pull request's own second folder.
- Automatic checks: all passed. `Suggested.lean` is unchanged since the merge base and elaborates with 19 `sorry` warnings and nothing else; the elaborated signatures show no lost binder. No layer, heading or item is removed or retitled between the merge base and the head; the head merges cleanly with main as it is now.
- The pull request's text against the head: every sentence about this folder holds (the consumer listing, the Corollaries paragraph, both `Suggested.lean` files unchanged, no citation from NeronModelsAndSemistableAbelianVarietiesPartII §6.1 and hence no cycle). It says that it revises two roadmaps on main and adds a supplier to HilbertModularSurfaces. The description has no summary block. The other open pull request on this folder, #5417, merges cleanly with this one.
- Overlap check: read K3Surfaces, K3SurfacesAndSymplecticBoundedness and GenusOneCurvesAndJacobians on main, and HilbertModularSurfaces at this head. One object is shared: the birational invariance of P_m, p_g, q and χ of complex surfaces, owned by this roadmap (§§1.2, 1.4); HilbertModularSurfaces §5.1 now cites it instead of asserting it, so the second statement is gone. Nothing else shared.

Source independence: changed passages only. 2 passages (the new consumer bullet, the revised Corollaries paragraph) compared with HilbertModularSurfaces §§5.1–5.2 and with this README's §§0.3, 1.2–1.4; neither cites or paraphrases a source, none shared. No locator changed, so the shares were not recounted (the previous count: Kollár and Cossec–Dolgachev–Liedtke largest, about 7 of about 50 each); no layer was added, removed or reordered, so the arrangement was not compared. Kollár's text could not be read.

Research link: Layer 2 states Kollár 1996, Corollary IV.1.11; §1.5 is Zariski 1958 as proved in Liedtke 2013; Layer 3 is the Weierstrass-model theory of Cossec–Dolgachev–Liedtke 2024 with Ogg 1967 and Saito 1988; Layer 1 now feeds the Enriques–Kodaira placement in HilbertModularSurfaces §§5.1–5.2. Rests on the README's References and that roadmap.

Scope: mainstream mathematics — the change adds no section, target or source; headline sources: Kollár (Springer, Ergebnisse 32, 1996), Hartshorne (Springer, GTM 52, 1977), Zariski (Illinois J. Math. 2, 1958), Ogg (Amer. J. Math. 89, 1967); venues as the README records them, not re-fetched; no cited author is the pull request's author.

## Not verifiable

- Kollár, *Rational Curves on Algebraic Varieties*, Corollary IV.1.11 (the locator of §1.3, which the new bullet cites): Springer, no legal open copy.
- Hartshorne, Theorem II.8.19 and Exercise II.8.8 (the locator of §1.2, which the new bullet cites): Springer, no legal open copy.

Automatic checks set aside as false positives: the two supplier gaps reported as inherited from main are not requests of this roadmap. Each token stands in a sentence (§0.4, line 269; §1.3, line 400) naming a request another roadmap addresses to SchemeAndStackFoundations, and the section here proves the statement itself. The first sentence is out of date (C02).

## Source issues

- none

## For the human reviewers

- none
