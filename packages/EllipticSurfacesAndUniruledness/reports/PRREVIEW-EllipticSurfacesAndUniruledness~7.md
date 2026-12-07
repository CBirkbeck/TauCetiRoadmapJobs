# Review of EllipticSurfacesAndUniruledness (pull request #3789 at d0a2349)

**Verdict:** accepted

**Summary.** Accepted: both findings of the previous review are repaired and the repairs introduce no new problem. Zariski's rationality theorem is now stated in `Suggested.lean` (birationality over k to P¹ × P¹), and the d = 1 case of §4.2 is cited from NeronModelsAndSemistableAbelianVarietiesPartII §6.1 instead of being proved again; the six small corrections and four format notes are repaired too, and the description agrees with this head. There is one format note, not blocking. For the humans, as before: Kollár's book could not be read, and the README names no published use of the j-degree criterion.

## N01 — Convention 5 could name Mathlib's own rationality predicate.

`Mathlib/AlgebraicGeometry/Birational/Birational.lean` has `Scheme.IsRationalOver sX` (birational over the base to some affine space), next to the `Scheme.BirationalOver` that `birationalOver_of_separablyUnirational` uses. For a surface the two conclusions agree (the dimension forces the affine plane), and the statement with conclusion `Scheme.IsRationalOver (S ↘ Spec (.of k))` elaborates against the file. A clause in Convention 5 saying that rationality in the sense used here is Mathlib's `Scheme.IsRationalOver` would let a reader connect the two; the Lean statement can stay as it is.

## Previous findings

- R01 — repaired: `birationalOver_of_separablyUnirational` concludes `Scheme.BirationalOver (S ↘ Spec k)` of P¹ × P¹; §1.5 names it, Convention 5 gives the P² / P¹ × P¹ equivalence, the module docstring lists it.
- R02 — repaired: §4.2 reads "If d = 1, S is rational, by NeronModelsAndSemistableAbelianVarietiesPartII §6.1"; Scope lists it under "Consumed, not restated" and owns only d = 2, d ≥ 3 and the distinction by p_g.
- C01 — repaired: §0.4 ends "this section proves it"; Scope owns "coherent Künneth over a field"; the two supply bullets under Downstream consumers are gone; the description says "request from SchemeAndStackFoundations".
- C02 — repaired: the description now says K3 when χ(O) = 2 and properly elliptic when χ(O) ≥ 3, with χ = 1 taken from §6.1; §4.2 assumes d ≥ 1.
- C03 — repaired: §1.2 says the named statement "states both inequalities in the case dim X = dim Z".
- C04 — repaired: the two one-step declarations are removed from `Suggested.lean`; §2.3 keeps both statements in prose ("by contraposition", "the case n = 2, m = 1").
- C05 — repaired: `hn : 1 ≤ n` is dropped from `eq_const_of_plurigenus_pos` and "n ≥ 1" from §2.4 and the docstring.
- C06 — repaired: both places cite "K3Surfaces, Layer 0, Examples", where the sentence is on main.
- N01 — repaired: §1.2 names `plurigenus_le_and_hodgeOneZero_le_of_isDominant`, §4.1 names `functionFieldAlgebraMap`.
- N02 — repaired: the module docstring lists "§§3.1, 3.3–3.5, 3.7 and 4.2".
- N03 — repaired: References give Liedtke, Theorem 4.6, p. 21.
- N04 — repaired: the Summary carries no source locators.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result | Change |
| --- | --- | --- | --- | --- |
| §1.5 `birationalOver_of_separablyUnirational` (new) | P¹ × P¹ with f the identity; Fermat quartic char 3; Enriques; P¹ × E; Mathlib form | identity: conclusion is `BirationalOver.refl`; p_g = 1, P_2 = 1 ≰ 0 and h^(1,0) = 1 ≰ 0, so no smooth dominant f exists; `IsRationalOver` variant elaborates | holds | N01 |
| §2.4 `eq_const_of_plurigenus_pos` without n ≥ 1 | n = 0; n = 1; P² | n = 0: S ≅ Spec k, P_m = 1, x over k by t₀ ≫ φ = x, both maps equal; genus ≥ 1 constant; P² has P_m = 0 | holds | none |
| §1.2 inequalities, README against Lean | P¹ × C → C; Frobenius of an abelian variety | h^(1,0): g ≤ g across dimensions (README, prose only); P_1: g against 0, so equal dimension needed; Lean has one n for both | agree | none |
| §2.3 after removals | Enriques m = 2; K3 char 0 | P_2 = 1 > 0 gives not separably uniruled by contraposition; p_g = P_1 = 1, n = 2, m = 1 | holds | none |
| §4.2 with d ≥ 1 | d = 0, 1, 2, 3 | E × P¹ (q = 1) excluded by d ≥ 1; (q, p_g, P_2) = (0, 0, 0), §6.1 hypotheses met (relatively minimal, Hodge degree 1); ω ≅ O, q = 0; K = F, p_g = 2 | holds | none |
| §4.1 `functionFieldAlgebraMap` sentence | Lean hypothesis `he` | `he` says e commutes with k → k(S) and k → k(t) → k(W), i.e. e is k-linear, as the README now says | agree | none |

The rows for the untouched statements stand as in the previous review, of `7dfb3cc`.

- Source locators and citations checked in the changed passages: NeronModelsAndSemistableAbelianVarietiesPartII §6.1 on main (rationality of Hodge-degree-one Jacobians, relatively minimal, over P¹, algebraically closed field; Castelnuovo–Zariski); K3Surfaces, Layer 0, Examples on main (Fermat quartic in characteristic 3 unirational with ρ = 22); Convention 8 (𝕃 = L⁻¹, d = χ). Liedtke Theorems 4.6 (p. 21) and 9.2 were read in the previous review and not reopened.
- Library declarations opened at the pin: Mathlib `Scheme.BirationalOver`, `BirationalOver.refl`, `Scheme.IsRationalOver`, `Scheme.PartialIso` (`Mathlib/AlgebraicGeometry/Birational/Birational.lean`). No pinned declaration states the new theorem.
- Dependency check output: `depcheck: 50 roadmaps, 247 edges, 0 problem(s)`; no UPWARD or CYCLE line. No change outside the roadmap folder.
- Automatic checks: all passed. Elaboration: `lake env lean` on `Suggested.lean` gives 19 `sorry` warnings and nothing else. `#check @` of the three changed declarations compared with the README: no binder lost (the new theorem omits `Smooth (S ↘ Spec k)`, which its statement does not need). One-tactic probe on the new theorem (`rfl`, `simp`, `infer_instance`, `decide`, `BirationalOver.refl`) closes nothing.
- The pull request's title and description read against this head: no sentence contradicted; the removal of the two declarations and the added rationality statement are reflected in its list.
- Overlap check: read K3Surfaces, K3SurfacesAndSymplecticBoundedness, DynamicalDegreesOfRationalMaps, GenusOneCurvesAndJacobians as in the previous review, and NeronModelsAndSemistableAbelianVarietiesPartII §6.1 again on main; shared objects: rationality of Hodge-degree-one Jacobian surfaces and the Castelnuovo–Zariski criterion, owner NeronModelsAndSemistableAbelianVarietiesPartII §6.1, now cited and not restated; coherent Künneth, owner here; the remaining owners as in the previous review.
- Source independence: changed passages only; 3 passages (the §4.2 sentence, the §1.5 theorem line, the docstring of the new theorem) compared with 2 texts (NeronModelsAndSemistableAbelianVarietiesPartII §6.1, Mathlib's birational file), none shared; largest share Kollár and Cossec–Dolgachev–Liedtke, 7 each of about 50 locators, as before; no layer added, removed or reordered, so the arrangement was not compared again; Kollár's text could not be read.
- Research link: Layer 2 states Kollár 1996, Corollary IV.1.11; §1.5 is Zariski 1958 as proved in Liedtke 2013, Theorem 9.2; Layer 3 follows the Weierstrass-model theory of Cossec–Dolgachev–Liedtke 2024, §4.4, with Ogg 1967 and Saito 1988. Rests on the README's References and on the three texts read.

## Not verifiable

- Hartshorne, Theorem II.8.19 and Exercise II.8.8 (cited in the changed sentence of §1.2): Springer; no legal open copy.
- Kollár, Corollary IV.1.11 (cited in the changed paragraph of §2.3): Springer; no legal open copy.
- Zariski 1958 (cited in the new docstring and §1.5): no readable legal copy; the statement was checked through Liedtke, Theorem 9.2, in the previous review.

## Source issues

- none

## For the human reviewers

- Scope: the README names no published result that uses the deg j > 24 criterion of §4.1; its stated application is GenusOneCurvesAndJacobians, an open pull request (README, §4.1, "The main application").
- Not tested: Kollár 1996, joint largest share of the locators (7 of about 50), could not be read; wording and arrangement of Layer 2 were not compared with it.
