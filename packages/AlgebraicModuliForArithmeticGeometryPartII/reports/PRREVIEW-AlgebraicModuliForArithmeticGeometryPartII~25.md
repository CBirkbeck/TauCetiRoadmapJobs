# Review of AlgebraicModuliForArithmeticGeometryPartII (pull request #8589 at 6b03e1e)
**Verdict:** needs changes

**Summary.** A review of the change against `main`: 34 changed lines since `ee1648f`. I checked the added §2.13 (both statements, the three routes, the Checks, the KLE05 and Stacks locators, every supplier citation) and each of the ten added list lines. The previous finding is repaired: (i) is now stated for geometrically normal X, and the statements, Checks and list lines are correct. Changes are needed for one finding (P2): the new route for (i) uses that a nontrivial smooth connected commutative affine group over an algebraically closed field contains G_m or G_a, and gives for it only a place inside the proof of a source; no section on the *Needs:* line provides it. There are one small correction and one format note, both on untouched text and not blocking; nothing is left for a human to decide.

## R01 (P2) — The route of §2.13 (i) takes "N contains a copy of G_m or G_a" from inside Kleiman's proof, and no cited section provides it

An implementer who schedules §2.13 after the sections of its *Needs:* line reaches this step with nothing to apply: the route (README line 613) reads "if N ≠ 1, N contains a copy of G_m or G_a (KLE05, proof of Theorem 5.4, p. 38)". At that place (KLE05 line 1806) Kleiman does not prove the step; he recalls it from the Lie–Kolchin theorem with a reference to Borel's book. The step is true (over k̄ a smooth connected commutative affine group is a torus times a unipotent group), and the whole Chevalley route depends on it: without it, constancy of maps from open subschemes of the affine line says nothing about N.

The sections on the *Needs:* line do not give it. GroupSchemesOverABase §4.2 gives the extension by a smooth connected affine normal subgroup and nothing on its structure; §§4.5 and 4.6 give the reduction and the identity component. The pieces are on main in sections §2.13 does not cite:
- NeronModelsAndSemistableAbelianVarieties §2.3: over a perfect field the commutative affine part is the product of its maximal torus T and its unipotent radical U;
- ReductiveGroups Layer 5: a unipotent group has a central series with quotients subgroups of G_a;
- AdditivePolynomialsAndWoundUnipotentGroups §4.3: in characteristic p, a smooth connected unipotent group over a perfect field has a composition series with quotients G_a.

None of the three states the containment itself. The smallest repair names the sections that give the step, on the route and on the *Needs:* line, with the one-line derivation (T ≠ 1 is split over k̄ and contains G_m; otherwise N = U ≠ 1 and the last nontrivial term of its series is a G_a); or, if no section fits, states the containment as a clause of a section where it belongs. A new edge needs the dependency and section checks run again, and an entry in Layer 2's Dependencies and in the supplier contracts.

## C01 — Untouched text: README §2.1, Check at line 402, holds only for a split node

"For a nodal rational proper curve with one node, Pic⁰ is G_m" fails over a non-closed field when the two tangent directions are conjugate: for y² = x³ + a x² with a not a square, Pic⁰ is the norm-one torus of k(√a)/k. The third Check of §2.13 draws this distinction and cites §2.1 for the split case. A separate pull request would add "whose two tangent directions are rational" to the old line.

## N01 — Untouched text: extraction line numbers used as locators

Sections the change does not touch give line numbers of text extractions beside the published locators, for example "KLE05 lines 1630, 1578 and 1782" in §2.1 (line 391). A reader of the published text cannot find those lines; the theorem numbers and printed pages beside them suffice. §2.13 does not do this.

## Previous findings

- R01 of the previous review (statement (i) asked for smooth X) is repaired. Line 611 now reads "(i) If X is geometrically normal over k, for instance smooth, G⁰ is proper over k (KLE05, Theorem 5.4, p. 37, and Remark 5.6, p. 39)", the route adds the Chevalley argument for normal X and keeps the valuative argument for smooth X, and the third Check says "normality of X is needed in (i)".
- C01 (lists not naming §2.13's suppliers and consumer) is repaired: Layer 2's Dependencies (line 629), the supplier contracts (lines 1184, 1192, 1224, 1228, 1232) and the downstream consumers (line 1142) now carry the entries.
- C02 (description silent on the new suppliers) is repaired: the description names the entries for §2.13 and the new subsections for GroupSchemesOverABase, FunctorOfPoints and PurityForFlatCohomology.
- C03 and N01 concern untouched text and are carried above as C01 and N01.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §2.13 (i), geometrically normal X | X = P¹_k; X = Spec k | G⁰ = Spec k in both, proper | holds | none |
| §2.13 (i) | X = E × Q, Q the projective quadric cone (normal, not smooth) | h¹(O) = 1, G⁰ ≅ E, proper; now covered by (i) | holds | none |
| §2.13 (i), nonreduced G⁰ | Igusa surface in characteristic 2 | G⁰ nonreduced with h¹(O) = 2, reduction an elliptic curve; route passes to (G⁰)_red first | holds | none |
| §2.13 (i), normal but not geometrically normal | regular genus-one curve over imperfect k, geometrically cuspidal | Pic⁰ is a form of G_a, not proper; hypothesis "geometrically normal" excludes it | hypothesis needed and present | none |
| §2.13 (i), non-normal X | nodal cubic y² + xy = x³; cuspidal cubic | G⁰ = G_m; G⁰ = G_a; neither proper, both excluded | holds | none |
| Route (i), reduction to (G⁰)_red | G⁰ = μ_p-thickening of an abelian variety | DVR points factor through the reduction; closed surjective immersion from a proper scheme gives universal closedness | step holds | none |
| Route (i), "N contains G_m or G_a" | N = G_m; N = G_a; N = G_m × G_a | true in each; provider sought among the *Needs:* sections: none | true, unowned | R01 |
| Route (i), divisor step | X = E, W = G_m, L = pr₁^*O([P]) | div = [P] × W, restriction to each E × {t} is [P]; class constant in t | holds | none |
| Route (i), unit at codimension two | local ring of Y at the generic point of D × {t} | rational function with zero divisor there is a unit by normality; restriction has order n along D | holds | none |
| Route (i), Pic of the generic fibre | W = A¹ minus r points over K = k(X) | Pic(A¹_K) = 0 (K[t] a principal ideal domain); excision r times gives Pic(W_K) = 0 | holds | none |
| Route (i), smooth case | X = E, V = k⟦t⟧ | E_V regular, special fibre integral Cartier, Pic(E_V) → Pic(E_K) onto | holds | none |
| §2.13 (ii) | E over k̄, L = O([P] − [O]); X = P¹, L = O(1) | family O(Δ − {O}×E) on T = E gives L at t = P, O_E at t = O; degree 1 ≠ 0 is locally constant, no family and L ∉ G⁰ | holds both ways | none |
| §2.13 Check 3 | y² + xy = x³ | singular only at (0,0), tangent cone y(y + x) split, G⁰ = G_m; conjugate case gives the norm-one torus | true | C01 (§2.1's Check) |
| §2.1, §2.2 (sample, cited by §2.13) | KLE05 Cor. 4.18.3, Prop. 4.17, Prop. 5.3; SCH23 Lemma 1.4 | found at KLE05 lines 1630 (p. 34), 1578 (p. 33), 1782 (p. 37); SCH23 line 313 (p. 7) | locators hold | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §2.13 | AlgebraicModuliForArithmeticGeometry §7.6.1a | yes, on main | yes: with a section and O_T ≅ f_T*O for all T, Pic_{X/B}(T) ≅ ker σ_T^* | §2.2 supplies the hypothesis |
| §2.13 | GroupSchemesOverABase §4.2 | yes, on main | yes for the extension (perfect k, smooth connected G); not for the structure of the affine part | R01 |
| §2.13 | GroupSchemesOverABase §4.5 | yes, on main | yes: over perfect k, G_red is a smooth closed subgroup scheme with the same space | |
| §2.13 | GroupSchemesOverABase §4.6 | yes, on main | yes: G⁰ open (hence closed), quasi-compact, geometrically irreducible, commutes with field extension | |
| §2.13 | FunctorOfPoints §6.2 | yes, on main | yes: finite type over locally Noetherian, proper iff DVR valuative maps bijective | |
| §2.13 | PurityForFlatCohomology §7.4 | yes, on main | yes: regular local rings are factorial | |
| §2.13 | SchemeAndStackFoundations §0.11 | yes, on main | yes: properness descends along a field extension | |
| §2.13 | SchemeAndStackFoundations §3.4 | yes, on main | yes: `picard_excision_sequence` (Pic onto for locally factorial X, D integral of codimension one) and `classGroup_picard_locallyFactorial` (Pic → Cl injective for normal integral locally Noetherian X) | |
| §2.13 | SchemeAndStackFoundations §4.13 | yes, on main | yes: smooth over a regular base is regular | |

- Source locators checked against the text: KLE05 Theorem 5.4 (p. 37), its proof (p. 38), Remark 5.6 and Exercise 5.7 (p. 39), Definition 5.9 (p. 41), Proposition 5.10 (pp. 41–42); Stacks tags 038P (33.10.4), 06DG (33.10.5), 0FD3 (33.10.7), 038F (33.8.4), each stating what the route uses.
- Library declarations opened at the pin: `TauCeti.AlgebraicGeometry.IsRegular.of_smooth` in `TauCeti/AlgebraicGeometry/Scheme/Regular/Scheme.lean`, with `[Smooth morphism]` and a regular target.
- Added list lines: ten read (lines 629, 1142, 1184, 1192, 1224, 1226, 1228, 1230, 1232 and the heading 1222); each is true and names only what §2.13 needs or the roadmap that uses it. The consumer's uses were confirmed in DivisorClassesOnSurfacesOverFiniteFieldsPartII §§2.3, 2.5 and 3.8.
- Folder against the merge base: no layer, heading, id or declaration removed; id 2.13 follows §2.12 and precedes Layer 2's Examples; `Suggested.lean` and `metadata.toml` (`core = true`) unchanged. Nothing changes outside the pull request's own folders and its fingerprint record.
- Fingerprints: 13 units (Layer 2 and §§2.1–2.12) recorded `editorial`; each moved only through the sentence added to Layer 2's Dependencies, with its own text unchanged. Correct.
- Automatic checks: all passed. Dependency check: `depcheck: 139 roadmaps, 690 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against ee1648fd958d (CYCLE, UNRESOLVED and HELD block)`. Elaboration of `Suggested.lean`: `sorry` the only warning.
- Overlap: #3027 also changes this README and conflicts with this head; the description says that whichever of the two merges second is rebased on the first, and #3027 adds no §2.13. No cited id is dropped by an open pull request. Other open pull requests add a GroupSchemesOverABase §4.10 and a SchemeAndStackFoundations §4.26: the second to merge renumbers its addition and its citations (this folder cites neither id).
- Downstream use: DivisorClassesOnSurfacesOverFiniteFieldsPartII §2.3 (D = Pic⁰ represents neutral rigidified classes and is projective), 6 clauses: Picard scheme → §2.1; H⁰ = k under base change → §2.2; rigidified points → AlgebraicModuliForArithmeticGeometry §7.6.1a; G⁰ of finite type, compatible with field extension → GroupSchemesOverABase §4.6; G⁰(Ω) = classes joined to O by one family → §2.13 (ii); G⁰ proper → §2.13 (i).
- Filed text: none found.

Overlap check: read DynamicalDegreesOfRationalMaps, SchemeAndStackFoundations, LogCalabiYauPairs (main), MinimalModelProgramDictionary, AbundanceStatement, TwistedBundlesAndHermitianPencils (open); properness of the identity component of the Picard scheme and one-family algebraic triviality: owner this roadmap, §2.13 (JacobianChallengePartII §4.1 owns the chain form, which §2.13 names); nothing else shared.

Source independence: changed passages only. 7 passages of §2.13 (statement (i), statement (ii), the three routes, two Checks) compared with 2 sources, KLE05 (Theorem 5.4 with its proof, Remark 5.6, Definition 5.9, Proposition 5.10 with its proof) and STACKS (four lemmas); none shared beyond phrases the mathematics forces; the route for normal X follows the idea of Kleiman's proof in its own steps and wording. Largest share of locators SCH23, as before. No layer added, removed or reordered, so the arrangement was not compared.

Research link: §2.13 supplies properness of Pic⁰ and algebraic triviality by one family (Kleiman 2005) to the Jacobian retracts of DivisorClassesOnSurfacesOverFiniteFieldsPartII, which serve finiteness of Ш over global function fields; Layers 2–4 give Schröer's descent of contractions under constant Num (Schröer 2023). Rests on the README, its references and the consumer's README.

Scope: mainstream mathematics — the added §2.13 is Kleiman, The Picard scheme (Fundamental Algebraic Geometry, AMS Math. Surveys Monogr. 123, 2005), Theorem 5.4, Remark 5.6, Proposition 5.10, read in the arXiv copy, which carries the AMS series heading; the roadmap rests on Schröer, Ann. of Math. 197 (2023), as before.

## Filed text

Filed text: none found.

## Not verifiable

- KLE05's published venue (AMS Mathematical Surveys and Monographs 123) is taken from the README; the arXiv copy shows only the series heading.
- The reference of Kleiman's proof for the G_m-or-G_a step (Borel's Linear Algebraic Groups, 10.2 and 10.5) was not opened; R01 does not depend on it.
- Of the seeded sample, §§2.1 and 2.2 were checked, since §2.13 rests on them. §§0.2, 0.6, 2.11, 3.1, 3.3, 3.4, 3.7, 3.8, 4.3, 4.4, 4.9, 5.5 and 5.8 are untouched, do not cite §2.13 and do not depend on it; they were not rechecked in this review of the change.

## Source issues

- none

## For the human reviewers

- none
