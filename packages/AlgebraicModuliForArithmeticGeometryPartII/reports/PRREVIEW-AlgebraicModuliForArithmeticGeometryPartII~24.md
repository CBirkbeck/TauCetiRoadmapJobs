# Review of AlgebraicModuliForArithmeticGeometryPartII (pull request #8589 at fc80de9)
**Verdict:** needs changes

**Summary.** A review of the change against `main`: 14 changed lines since `ee1648f`. I checked the added §2.13: its statements, routes, Checks, KLE05 locators and every supplier citation. Changes are needed for one finding (P2): statement (i) asks for smooth X, though the source it cites proves properness of the identity component for every proper geometrically normal X, as the section itself says; statement (ii), both routes and the Checks are correct, and every citation resolves. There are three small corrections (two on untouched text) and one format note on untouched text, none blocking; nothing is left for a human to decide.

## R01 (P2) — §2.13 (i) is stated for smooth X, below the generality its own source proves

As written, the Layer 2 target does not cover proper normal varieties that are not smooth. One example is E × Q, with E an elliptic curve and Q the projective quadric cone. That variety is geometrically normal, not smooth, and its G⁰ ≅ E is proper, yet (i) says nothing about it. Layer 2's general theory assumes no smoothness, and the only reason (i) does is the chosen route. The statement, at README line 611, reads: "(i) If X is smooth over k, G⁰ is proper over k (KLE05, Theorem 5.4, p. 37, and Remark 5.6, p. 39, which prove it for every proper geometrically normal X)".

KLE05 Theorem 5.4 (p. 37) assumes X projective and geometrically normal. Remark 5.6 (p. 39) extends it to every proper X and says that Pic⁰ is proper for proper normal X. Smoothness enters only through the route at line 613: regularity of X_V makes X_V locally factorial, so Pic(X_V) → Pic(X_K) is onto. That is a route-specific restriction. The consumer needs only smooth X, so the narrowing was shaped by one consumer.

The smallest repair would replace "If X is smooth over k" with "If X is geometrically normal over k (for instance smooth)". The route could then add the argument of KLE05's proof of Theorem 5.4 (p. 37 and following), with Remark 5.6 for proper X:
- over k̄, Chevalley's theorem (GroupSchemesOverABase §4.2) for (G⁰)_red reduces properness to showing that every morphism into G⁰ from an open subscheme T of the affine line is constant;
- that constancy follows from normality of X × T.

The present DVR argument can stay as the route for smooth X. The third Check would then say "normality" rather than "smoothness (or normality)".

## C01 — The lists of the roadmap do not name §2.13's new suppliers or its consumer

A reader of `## Exact supplier contracts` (line 1164) or of Layer 2's `### Dependencies` (line 627) would not learn that the roadmap now rests on these:
- GroupSchemesOverABase §4.6;
- FunctorOfPoints §6.2;
- PurityForFlatCohomology §7.4;
- SchemeAndStackFoundations §3.4 (`picard_excision_sequence`);
- the regularity part of SchemeAndStackFoundations §4.13;
- Tau Ceti `TauCeti.AlgebraicGeometry.IsRegular.of_smooth`.

The first three roadmaps appear nowhere in the README except §2.13. The existing §4.13 entry is for `serre_normality_S₂`. `## Downstream consumers` (line 1140) does not name DivisorClassesOnSurfacesOverFiniteFieldsPartII as the user of §2.13. The *Needs:* line at 615 is complete, so the dependency edges are recorded. The fix would be one entry per new supplier, in each list's own form, and one sentence naming the consumer.

## C02 — The description does not say that this folder gains suppliers

The description says the supplier additions are "new sections at the end of a layer, cited from this roadmap; nothing else in those folders changes". That is true of this folder. It leaves out that §2.13 adds GroupSchemesOverABase, FunctorOfPoints and PurityForFlatCohomology to this roadmap's suppliers. All three are on main, so the merge order is unaffected. One sentence would cover it, for example: "AlgebraicModuliForArithmeticGeometryPartII gains §2.13 (properness of the identity component of the Picard scheme, algebraic triviality by one family), which cites GroupSchemesOverABase §4.6, FunctorOfPoints §6.2 and PurityForFlatCohomology §7.4."

## C03 — Untouched text: README §2.1, Check at line 402, holds only for a split node

The Check reads "For a nodal rational proper curve with one node, Pic⁰ is G_m". Over a non-closed field it fails for a non-split node. Take y² = x³ + a x² with a not a square: the curve is rational over k (t = y/x parametrises it), but Pic⁰ is the norm-one torus of k(√a)/k. The new third Check of §2.13 draws exactly this distinction and cites §2.1 for the split case. The pull request may not change this old line, so a separate pull request would add "whose two tangent directions are rational" to it.

## N01 — Untouched text: extraction line numbers used as locators

Sections the change does not touch give line numbers of text extractions as locators, for example "KLE05 lines 1630, 1578 and 1782" in §2.1 (line 391). A reader of the published texts cannot find those lines. The theorem numbers and printed pages next to them already locate the statements. §2.13 does not do this.

## Previous findings

The previous AI review of this folder (of pull request #6706 at `e8bfcaf`) accepted it with no finding.
- Its C01 (`TauCeti.biadditiveToIntBilinear`, consumed under From Tau Ceti, is absent at the pin) is repaired on main: the paragraph now names `AddMonoidHom.toIntLinearMap₂` in `TauCeti/LinearAlgebra/BilinearMap/IntLinear.lean`.
- Its N01 (extraction line numbers as locators) is not repaired. It is untouched text, carried as N01 above.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §2.13 (i), smooth X | X = P¹_k; X = Spec k | G = ∐_{d∈ℤ} Spec k, G⁰ = Spec k, proper; G = G⁰ = Spec k, proper | holds | none |
| §2.13 (i) | X = E an elliptic curve | G⁰ ≅ E, dim 1 = h¹(O_E), proper | holds | none |
| §2.13 (i), nonreduced G⁰ | Enriques surface in char 2 with Pic^τ = μ₂ | G⁰ = μ₂ is finite, hence proper; the DVR criterion is topological, so the route allows a nonreduced G⁰ | holds | none |
| §2.13 (i), generality | X = E × Q, Q the projective quadric cone in P³ (normal, singular at its vertex) | h¹(O_X) = 1 and pr₁^*: E → G⁰ is injective, so G⁰ ≅ E is proper; (i) excludes X, KLE05 Remark 5.6 covers it | narrower than its source | R01 |
| §2.13 (ii) | E over k̄, L = O([P] − [O]) | T = E, F = O(Δ − {O}×E): F at t = P is O([P]−[O]) = L, at t = O is O_E; L ∈ G⁰(k) = E(k) | holds both ways | none |
| §2.13 (ii), negative | X = P¹, L = O(1) | G⁰(k) = {0} ∌ L; degree is locally constant on a connected T, 1 ≠ 0, so no family | both sides "no" | none |
| §2.13 (ii), numerical but not algebraic | Enriques surface, char ≠ 2, L = K_X | Pic⁰ = 0, Pic^τ = ℤ/2 étale; 0 and K_X lie in different components, so no connected family | both sides "no" | none |
| §2.13 (ii), degenerate | X = Spec k, L = O | T = Spec k, t₀ = t₁; G⁰(k) = {0} | holds | none |
| §2.13 route (i) | X = E, V = k⟦t⟧ | E_V is smooth over a regular base, hence regular and factorial; the special fibre E_k is integral; Pic(E_V) → Pic(E_K) is onto | each step holds | none |
| §2.13 Check 2 | Δ and {O}×E restricted to E×{t} | Δ meets it in (t,t) ↦ [t]; {O}×E meets it in (O,t) ↦ [O]; at t = O the sum is 0 | true | none |
| §2.13 Check 3 | y² + xy = x³, all characteristics | F_x = y − 3x², F_y = 2y + x: the only affine singularity is (0,0) | true | none |
| §2.13 Check 3, continued | same curve: off-curve critical point, point at infinity, tangent cone | (−1/6, 1/12) gives F = −1/432 ≠ 0; [0:1:0] is smooth (∂_Z = 1); tangent cone y(y+x) is split, so G⁰ = G_m, not proper | true | none |
| §2.13 Check 3, non-split case | y² = x³ + a x², a not a square | tangents y = ±√a·x are conjugate; G⁰ is the norm-one torus of k(√a)/k, not proper | true | C03 (§2.1's Check) |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §2.13 | AlgebraicModuliForArithmeticGeometry §7.6.1a | yes, on main | yes: with a section and O_T ≅ f_T*O for all T, Pic_{X/B}(T) ≅ ker σ_T^* | §2.2 supplies the hypothesis |
| §2.13 | GroupSchemesOverABase §4.6 | yes, on main (the pull request adds §4.10, not §4.6) | yes: G⁰ is open, closed and quasi-compact, and commutes with field extension | |
| §2.13 | FunctorOfPoints §6.2 | yes, on main | yes: for f of finite type over a locally Noetherian base, universally closed iff DVR lifts exist | `lrs_universallyClosed_iff_dvr` for schemes |
| §2.13 | PurityForFlatCohomology §7.4 | yes, on main | yes: regular local rings are UFDs | earlier in the merge order |
| §2.13 | SchemeAndStackFoundations §0.11 | yes, on main | yes: properness descends along a field extension (Stacks 02L1) | |
| §2.13 | SchemeAndStackFoundations §3.4 | yes, on main | yes: `picard_excision_sequence`: Pic(X) → Pic(U) is onto for X locally factorial, D integral of codimension one | |
| §2.13 | SchemeAndStackFoundations §4.13 | yes, on main | yes: `IsRegular.of_smooth`, smooth over a regular base is regular | |
| §2.13 (statement, for comparison only) | JacobianChallengePartII §4.1 | yes, on main | yes: the chain form for projective flat Y/S, compared with the identity component | not a need; the description of it is accurate |

- KLE05 locators checked against the text, with their printed pages:
  - Theorem 5.4, p. 37: projective and geometrically integral; geometrically normal gives projective.
  - Remark 5.6, p. 39: extends to proper X.
  - Exercise 5.7, p. 39, and its answer, pp. 68–69.
  - Definition 5.9, p. 41: chains of connected T of finite type.
  - Proposition 5.10, pp. 41–42.
- These locators are already given by the consumer's README references.
- Library declarations opened at the pin:
  - `TauCeti.AlgebraicGeometry.IsRegular.of_smooth`, in `TauCeti/AlgebraicGeometry/Scheme/Regular/Scheme.lean`, with `[Smooth f] [IsRegular target]`;
  - the `TauCeti.AlgebraicGeometry.picardScheme` API in `TauCeti/AlgebraicGeometry/PicardFunctor/Scheme.lean`, which has no properness of an identity component.
- Duplication: no roadmap on main, no open head and no pinned library states (i) or the one-family form of (ii). JacobianChallengePartII §4.1 states the chain form for projective X, and §2.13 names it.
- Folder against the merge base: 14 lines added and none removed. Id 2.13 is unused at the merge base and appended after §2.12, before `### Examples`. No layer, heading or declaration is removed, no section tag is touched, and `metadata.toml` (`core = true`) and `Suggested.lean` are unchanged. Outside this pull request's own folders, nothing changes.
- Overlap: #3027 also changes this README. A three-way merge of this file at both heads, against the merge base, is clean, and #3027 adds no §2.13. No id cited here is dropped, and none is defined only by an open revision.
- Automatic checks:
  - all passed; the one note is the bare `import Mathlib`;
  - dependency check: `depcheck: 119 roadmaps, 540 edges, 0 problem(s)`;
  - section check: `sections: 0 finding(s) against ee1648fd958d (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration: `lake env lean` on `Suggested.lean` gives 18 `sorry` warnings and nothing else. The file is unchanged and §2.13 adds no declaration.
- Downstream use: DivisorClassesOnSurfacesOverFiniteFieldsPartII §2.3 (D = Pic⁰_{X/k} represents the neutral based classes and is projective), 6 clauses:
  - G separated, locally of finite type, quasi-projective pieces → §2.1;
  - H⁰ = k and its base change → §2.2;
  - G(T) = rigidified classes → AlgebraicModuliForArithmeticGeometry §7.6.1a;
  - G⁰ open, closed, of finite type, compatible with field extension → GroupSchemesOverABase §4.6;
  - G⁰(Ω) = classes joined to O by one family → §2.13 (ii);
  - G⁰ proper for smooth X → §2.13 (i).
- Filed text: none found.

Overlap check: read DynamicalDegreesOfRationalMaps, SchemeAndStackFoundations and LogCalabiYauPairs (main), and MinimalModelProgramDictionary and AbundanceStatement (open). For §2.13's objects:
- Properness of the identity component of the Picard scheme of a proper variety: owner this roadmap, §2.13. SchemeAndStackFoundations §3.6 treats only the Jacobian of a curve.
- Algebraic triviality by one family: owner this roadmap, §2.13. JacobianChallengePartII §4.1 owns the chain form for projective families, and §2.13 cites it.

Ownership against open pull requests was checked through the open-heads search, by object.

Source independence: changed passages only. §2.13's statement, routes and three Checks were compared with one source, KLE05, in 6 passages: Theorem 5.4 and its proof, Remark 5.6, the answer to Exercise 5.7, Definition 5.9, and Proposition 5.10 with its proof. The longest shared run is 5 words, "is open and closed in", which the mathematics forces. The largest share of locators is SCH23, as before. The change adds, removes and reorders no layer, so the arrangement was not compared.

Research link: §2.13 supplies properness of Pic⁰ and algebraic triviality by one family (Kleiman 2005) to the Jacobian retracts of DivisorClassesOnSurfacesOverFiniteFieldsPartII, which serve finiteness of Ш over global function fields. Layers 2–4 give Schröer's descent of contractions and fibre graphs under constant Num (Schröer 2023). Rests on the README, its references and the consumer's README.

Scope: mainstream mathematics — the added §2.13 is Kleiman, The Picard scheme (Fundamental Algebraic Geometry, AMS Math. Surveys Monogr. 123, 2005), Theorem 5.4, Remark 5.6, Proposition 5.10, read in the arXiv copy, which carries the AMS series heading; the roadmap rests on Schröer, Ann. of Math. 197 (2023), as before.

## Filed text

Filed text: none found.

## Not verifiable

- KLE05's published venue (AMS Mathematical Surveys and Monographs 123) is taken from the README; the arXiv copy shows only the AMS series heading.
- The seeded sample (§§0.3, 0.6, 1.2, 1.4, 1.7, 2.3, 3.3, 3.7, 4.2, 4.5, 4.7, 5.1, 5.2, 5.5, 5.6) does not touch the change: none of these sections is changed, cites §2.13 or depends on it, so none was rechecked in this review of the change.

## Source issues

- none

## For the human reviewers

- none
