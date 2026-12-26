# Review of AlgebraicModuliForArithmeticGeometryPartII (pull request #8589 at 85e340b)
**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of the 16 lines changed since `6b03e1e` finds no finding. The previous finding is repaired: the route of §2.13 (i) now derives "N contains G_m or G_a" from ReductiveGroups Layer 5 and §4.3, AdditivePolynomialsAndWoundUnipotentGroups §4.3 and Cartier's theorem of GroupSchemesOverABase §4.5, each of which is on main and states what the step uses, and the derivation is correct in both characteristics. One small correction and one format note remain, both on text the pull request does not touch and neither blocking; nothing is left for a human to decide.

## C01 — Untouched text: README §2.1, Check at line 402, holds only for a split node

"For a nodal rational proper curve with one node, Pic⁰ is G_m" fails over a non-closed field when the two tangent directions are conjugate: for y² = x³ + a x² with a not a square, Pic⁰ is the norm-one torus of k(√a)/k. The third Check of §2.13 draws this distinction and cites §2.1 for the split case. A separate pull request would add "whose two tangent directions are rational" to the old line.

## N01 — Untouched text: extraction line numbers used as locators

Sections the change does not touch give line numbers of text extractions beside the published locators, for example "KLE05 lines 1630, 1578 and 1782" in §2.1 (line 391). A reader of the published text cannot find those lines; the theorem numbers and printed pages beside them suffice. §2.13 does not do this.

## Previous findings

- R01 — repaired: line 613 now reads "N is commutative, hence solvable, so it is the product of its unipotent radical U and a maximal torus (ReductiveGroups Layer 5)", then finds G_m in a nontrivial torus and G_a in U ≠ 1; the three sections are on the *Needs:* line.
- C01 — not repaired, and not asked of this pull request (untouched text): carried above as C01.
- N01 — not repaired, and not asked of this pull request (untouched text): carried above as N01.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| Route (i), N = U × T | N = G_m × G_a over k̄ | U = G_a, T = G_m; semidirect product of Layer 5 is direct since N is commutative | holds | none |
| Route (i), torus case | T = G_m^r, r ≥ 1; r = 0 | r ≥ 1: split over k̄ (trivial Galois group, §4.3), first factor is a G_m; r = 0: N = U, next case applies | holds | none |
| Route (i), U ≠ 1, characteristic p | U = G_a; U = W₂ (Witt vectors of length 2) | chain G_a ⊃ 1, last term G_a; chain W₂ ⊃ V(W₁) ⊃ 1, last nontrivial term V(W₁) ≅ G_a | holds | none |
| Route (i), U ≠ 1, characteristic 0 | U = G_a²; U = Heisenberg group | last nontrivial central term embeds in G_a; proper smooth closed subgroups of G_a are finite subgroups of (k, +), only 0 in characteristic 0; so the term is G_a (the centre for Heisenberg) | holds | none |
| Route (i), why Cartier is needed | α_p ⊂ G_a in characteristic p | nontrivial closed subgroup of G_a, not smooth, not G_a; the route uses this argument only in characteristic 0 and the G_a-quotient chain in characteristic p | case split needed and present | none |
| Route (i), wrong-variant control | μ_p (not unipotent), finite constant group in characteristic p | excluded: U is smooth connected unipotent; ℤ/p ⊂ G_a is a smooth proper subgroup, which is why characteristic p takes the other route | consistent | none |
| §2.13 (i) statement (unchanged; the route serves it) | X = P¹; nodal cubic | G⁰ = Spec k, proper; G⁰ = G_m, excluded by geometric normality | holds | none |

The rows for the untouched statements stand as in the previous review, of `6b03e1e`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §2.13 | ReductiveGroups Layer 5 | yes, on main (the layer has no numbered sections) | yes: over k̄, G = G_u ⋊ T for a maximal torus T (smooth connected solvable G); a unipotent group has a central normal series with quotients subgroups of G_a | new |
| §2.13 | ReductiveGroups §4.3 | yes, on main | yes: a torus is split exactly when the Galois action on X* is trivial | new |
| §2.13 | AdditivePolynomialsAndWoundUnipotentGroups §4.3 | yes, on main | yes: over a perfect field (characteristic p, that roadmap's standing convention) every smooth connected unipotent group has (S), a chain with successive quotients G_a | new |
| §2.13 | GroupSchemesOverABase §4.5 | yes, on main and at this head | yes: reduction over a perfect field; `smooth_of_charZero` for groups locally of finite type in characteristic 0 | now also used for Cartier's theorem |
| §2.13 | GroupSchemesOverABase §§4.2 and 4.6 | yes | yes, as in the previous review | unchanged citations |
| §2.13 | AlgebraicModuliForArithmeticGeometry §7.6.1a | yes | yes, as in the previous review | unchanged citation |
| §2.13 | FunctorOfPoints §6.2 | yes | yes, as in the previous review | unchanged citation |
| §2.13 | PurityForFlatCohomology §7.4 | yes | yes, as in the previous review | unchanged citation |
| §2.13 | SchemeAndStackFoundations §§0.11, 3.4 and 4.13 | yes | yes, as in the previous review | unchanged citations |

- Source locators checked against the text: 1 (KLE05, proof of Theorem 5.4, p. 38, KLE05 line 1806: Kleiman recalls the step from the Lie–Kolchin theorem, as the reworded sentence "the step recalled in" now says).
- Supplier sections opened: 4 (ReductiveGroups §4.3 and Layer 5, AdditivePolynomialsAndWoundUnipotentGroups §§4.1 and 4.3 with its definition of (S), GroupSchemesOverABase §4.5), on main and at this head.
- Added list lines read: the sentence extended in Layer 2's Dependencies (line 629), the GroupSchemesOverABase contract (line 1224) and the two new subsections (lines 1234–1240); each is true and names only what §2.13 uses.
- Fingerprints: 13 units (Layer 2 and §§2.1–2.12) recorded `editorial`; each moves only through the sentence of Layer 2's Dependencies that lists §2.13's inputs; their own text is unchanged. Correct.
- Automatic checks: all passed. Dependency check: `depcheck: 140 roadmaps, 698 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against ee1648fd958d (CYCLE, UNRESOLVED and HELD block)`. Elaboration of `Suggested.lean` (unchanged): `sorry` the only warning. Nothing changes outside the pull request's own folders and its fingerprint record.
- Pull request text: the description names the new supplier subsections for ReductiveGroups and AdditivePolynomialsAndWoundUnipotentGroups; no sentence contradicts this head.
- Overlap, as before: #3027 also changes this README and conflicts with this head; the description states that whichever merges second is rebased on the first. No cited id is dropped by an open pull request. Other open pull requests add a GroupSchemesOverABase §4.10 and a SchemeAndStackFoundations §4.26: the second to merge renumbers its addition and its citations (this folder cites neither id).
- Filed text: none found.

Overlap check: read DynamicalDegreesOfRationalMaps, SchemeAndStackFoundations, LogCalabiYauPairs (main), MinimalModelProgramDictionary, AbundanceStatement, TwistedBundlesAndHermitianPencils (open), as in the previous review; the change adds no object: the structure of commutative affine groups stays with ReductiveGroups and AdditivePolynomialsAndWoundUnipotentGroups, cited; nothing shared.

Source independence: changed passages only. 1 passage (the derivation added to the route of §2.13 (i)) compared with 1 source, KLE05 (proof of Theorem 5.4); none shared: Kleiman gives the step in one clause with a reference, the roadmap derives it in its own steps. Largest share of locators SCH23, as before. No layer added, removed or reordered, so the arrangement was not compared.

Research link: §2.13 supplies properness of Pic⁰ and algebraic triviality by one family (Kleiman 2005) to the Jacobian retracts of DivisorClassesOnSurfacesOverFiniteFieldsPartII, which serve finiteness of Ш over global function fields; Layers 2–4 give Schröer's descent of contractions under constant Num (Schröer 2023). Rests on the README, its references and the consumer's README.

Scope: mainstream mathematics — the added §2.13 is Kleiman, The Picard scheme (Fundamental Algebraic Geometry, AMS Math. Surveys Monogr. 123, 2005), Theorem 5.4, Remark 5.6, Proposition 5.10, read in the arXiv copy, which carries the AMS series heading; the roadmap rests on Schröer, Ann. of Math. 197 (2023), as before.

## Filed text

Filed text: none found.

## Not verifiable

- Milne's and Oesterlé's locators inside the cited supplier sections (ReductiveGroups Layer 5, AdditivePolynomialsAndWoundUnipotentGroups §4.3) were not opened: they belong to those roadmaps, and §2.13 cites the sections, not the sources.
- The seeded sample falls outside the changed passage (the route of §2.13 and its list lines); none of its sections was rechecked in this re-review.

## Source issues

- none

## For the human reviewers

- none
