# Review of EllipticCurveModularityTotallyReal (pull request #5277 at 329dc8e)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 64 changed lines since `9c39f15`. Accepted: the change replaces the declared requirement on ComplexMultiplicationAndExplicitReciprocity with citations of that roadmap's new §1.4, whose part 4 states exactly what §4.3 uses (every geometric endomorphism of a CM curve over a field of characteristic zero is defined over KT, and Galois elements outside `G_{KT}` act through the nontrivial automorphism of T); the new contract paragraph matches §1.4 clause by clause. There are no findings; one small correction (the two supplier gaps inherited from `main`) and one format note (a duality clause, carried over from the previous review) concern untouched text and do not block. The scope and licence points at the end are left for the humans who approve.

## C01 — Untouched text: README, §§2.2 and 2.4 and the GL2ModularityLifting and GL2AutomorphicRepresentationsAndTransfer contracts still declare two supplier gaps

The endpoint §4.4 still rests on two statements that no roadmap states: the totally real weight-two lifting theorem (§2.2, lines 613 and 627; contract at lines 1465–1491) and residual modularity of solvable totally odd representations in a cohomological weight (§2.4, lines 730 and 738; contract at lines 1377–1398). On `main`, GL2ModularityLifting Layer 5 still ends with §§5.11, 5.16 and 5.18, all over ℚ. GL2AutomorphicRepresentationsAndTransfer R17.5.14 still gives a parallel-weight-one witness only. This pull request leaves both untouched, which fits its stated scope (Iwasawa, Euler-system and CM suppliers). The rewritten scope sentence at lines 1222–1224 accurately says that two sections remain to be added. A separate pull request would close them: state the first as a new section at the end of GL2ModularityLifting Layer 5 and the second at the end of the R17.5 group of GL2AutomorphicRepresentationsAndTransfer, after R17.5.17, then cite them from §§2.2 and 2.4 and from the Dependencies of Layer 2 (lines 789–790).

## N01 — Untouched text: README, Conventions, second bullet (lines 71–73), "transported by duality" is attached to the wrong side

`TauCeti.det_tateModuleGaloisRepresentation` (`TauCeti/AlgebraicGeometry/EllipticCurve/TateModule/Determinant.lean`) states `det V_ℓ(E) = ε_ℓ` directly. It is `det H¹(E) = ε_ℓ⁻¹` that follows from it by duality. Moving the clause to the `H¹` statement would fix this. It was raised before and is not repaired; the change does not affect it.

## Previous review

The previous report had no finding and no small correction. Its only remark was a format note (N01):

- N01 — not repaired: "`V_ℓ(E) = H¹(E)^∨` has determinant `ε_ℓ`, which is Tau Ceti's `TauCeti.det_tateModuleGaloisRepresentation` transported by duality". This is untouched text the change does not affect, so it is repeated above as N01.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| CMER §1.4 part 2, `[ᵍα] = g([α])` (cited by §4.3) | `y² = x³ − x`, `α = (−x, iy)`, g complex conjugation | `α^*ω = d(−x)/(2iy) = iω`; `ᵍα = (−x, −iy)`, pullback `−iω`; `g(i) = −i` | equal; holds | none |
| CMER §1.4 part 4 as used in §4.3 | K = ℚ(√2), `y² = x³ − x` | T = ℚ(i) ⊄ K; KT = ℚ(ζ₈), `[KT:K] = 2`; kernel `G_{ℚ(ζ₈)}`; g ∉ G_{KT} sends `[i]` to `[−i]` | §4.3's two uses hold | none |
| Same, second CM curve | K = ℚ(√5), `y² = x³ + 1`, `ρ(x,y) = (ζx, y)` | `ρ^*ω = ζω`, T = ℚ(√−3) ⊄ K, `[K(√−3):K] = 2` | holds | none |
| Characteristic-zero hypothesis (§4.3 Checks against §1.4 part 1) | `y² + y = x³` over 𝔽₂; `y² = x³ − x` over 𝔽₃ | Δ = −27 ≡ 1, ω = dx, `Frob^*ω = d(x²) = 0`; Δ = 64 ≡ 1, `Frob^*ω = d(x³)/(2y³) = 0` | `[·]` not injective in char p; hypothesis needed | none |
| Degenerate: T ⊆ K′ (§1.4 part 3) | K′ = ℚ(i), `[i] = i` | `i ∈ ℚ(i)`, so every endomorphism is ℚ(i)-rational; kernel is all of `G_{ℚ(i)}` | agrees with §4.3 Check | none |
| Degenerate: End = ℤ | `[n] = n ∈ K` | part 3 makes all endomorphisms K-rational; part 4 hypothesis fails; §4.3 not used (route §4.1) | consistent | none |
| Contract paragraph, CMER subsection (lines 1501–1509) against CMER §1.4 at this head (line 207) | the paragraph's 7 clauses | ring hom ✓, injective ✓, independent of ω ✓, Galois formula ✓, K′ criterion ✓, T quadratic and KT ✓, kernel and nontrivial action ✓ | 7 of 7 match | none |
| §4.3 (seeded sample; route and Needs changed) | totally real K | T has no real embedding and K has only real ones, so T ⊄ K; LeHung26 §5 p.9 (lines 364–366): induction when T ⊄ K, always for totally real K; OpenAI26 §9.4 pp.27–28 (lines 1200–1215) | locators hold | none |
| §4.3 central character (unchanged, in changed section) | `y² = x³ − x`, primes 3 and 5 | at 5: `(−1±2i)/√5`, product 1; at 3: `η(3)ξ(3𝒪)/3 = (−1)(−3)/3 = 1` | trivial; holds | none |
| Scope sentence, "the two sections … must add" (changed) | contracts in README | lines 1377 (after R17.5.14) and 1465 (after §5.10); gap tokens: 2 distinct | true | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §4.3 | ComplexMultiplicationAndExplicitReciprocity §1.4, part 4 | yes, at this head, README line 203 (label line 207) | yes: KT field of definition, kernel `G_{KT}`, nontrivial action outside | supplier addition in this pull request; characteristic zero covers number fields |
| §4.3 | ComplexMultiplicationAndExplicitReciprocity §4.1 | yes, main line 442; labels at 446, 450 | yes; its hypothesis "endomorphisms defined over k" is supplied over KT by §1.4 | unchanged citation |
| §4.3 | ShimuraVarieties §5.3 | yes, main line 1538 | yes (over ℂ; the field of definition is now taken from §1.4) | unchanged |
| §4.3 | EllipticCurves Layer 0.5 | yes, main line 271 | yes, Galois actions and descent | unchanged |
| §4.3 | AbelianSchemesAndArithmeticModuli §§A6.2, A6.22 | yes, main lines 2469, 2984 | yes (headings this round; content in the earlier review) | unchanged |
| §4.3 | AutomorphicGaloisRepresentations §§3.10, 3.13 | yes, main lines 1727, 1849 | yes (same) | unchanged |
| §4.3 | AutomorphicGaloisRepresentationsPartII AG2.0 | yes, main line 426 | yes (same) | unchanged |
| §4.3 | GL2AutomorphicRepresentationsAndTransfer R16.2.13, R17.4.16 | yes, main lines 543, 2453 | yes (same) | unchanged |
| §4.3 | ArithmeticGaloisRepresentations §5.3 | yes, main line 3138 | yes, recognition | unchanged |
| Layer 4 Dependencies | ComplexMultiplicationAndExplicitReciprocity §§1.4, 4.1 | yes | yes | changed |
| Scope, "Supplied elsewhere" | ComplexMultiplicationAndExplicitReciprocity §1.4 | yes | yes | changed |
| Contracts, ShimuraVarieties | ComplexMultiplicationAndExplicitReciprocity §1.4 | yes | yes | changed |
| Contracts, ComplexMultiplicationAndExplicitReciprocity | §1.4, "The differential scalar of a geometric endomorphism" | yes; title matches the bold label | yes, clause by clause | changed |

- Changed passages: 7 hunks of the README (§4.3 route and *Needs:*, Layer 4 Dependencies, Scope, EllipticCurves and ShimuraVarieties contracts, the ComplexMultiplicationAndExplicitReciprocity contract, the OpenAI26 reference entry). All were read in full against the base. No heading, layer id or Lean declaration is removed or renamed, and no reference to the closed requirement remains in the repository.
- Supplier §1.4 at this head: placed at the end of Layer 1. Its 7 library dependencies were opened at the pin: the six `TauCeti.Isogeny.*` names in `Isogeny/InvariantDifferential.lean`, `Isogeny/Hom/Differential.lean`, `Isogeny/Galois.lean` and `Isogeny/Descent.lean`; `WeierstrassCurve.GeometricEnd` in `Isogeny/Hom/Geometric.lean`; and Mathlib `InfiniteGalois.fixedField_fixingSubgroup` in `FieldTheory/Galois/Infinite.lean`. Tau Ceti has no declaration of the scalar map itself, so §1.4 duplicates nothing.
- Source locators checked in changed text: 2 (LeHung26 §5 p.9; OpenAI26 §9.4 pp.27–28). The other sampled targets (§§1.1–3.3, 4.2, 4.4) lie in untouched text the change does not affect.
- Cross-roadmap citations resolved: 13 (table above), on `main` and at this head.
- Dependency check: `depcheck: 31 roadmaps, 159 edges, 0 problem(s)`; no UPWARD or CYCLE line. ComplexMultiplicationAndExplicitReciprocity (181) comes before this roadmap (209) in the merge order.
- Automatic checks: all passed at this head. The rerun shows only what is set aside below, plus the note on the bare `import Mathlib`. Elaboration of `Suggested.lean` gives two `declaration uses sorry` warnings and nothing else. The file is unchanged since `9c39f15`, and its two elaborated signatures agree with README §§1.1 and 2.3.
- Overlap check: read EllipticCurveModularityImaginaryQuadratic (§8.6 asserts "defined over KM" without stating it as a target), EllipticCurveModularityImaginaryQuadraticPartII (§2.4 cites its parent's §8.6 for the same fact) and EllipticCurveModularityPartIIGL2TypeAbelianVarieties (GL₂-type varieties over ℚ and ℚ-curves; nothing shared). The field of definition of CM endomorphisms now has one owner, ComplexMultiplicationAndExplicitReciprocity §1.4; this roadmap owns none of it.
- No open pull request drops an id this README cites, and this pull request drops no id. #4628 and #4629 conflict with it only in other folders.

Source independence: changed passages only; 3 passages compared with 2 sources (§4.3's changed sentence and the new contract paragraph against OpenAI26 §9.4, lines 1200–1204, and LeHung26 §5, lines 364–366). Nothing is shared beyond the mathematical phrase "endomorphisms are defined over". The largest share is LeHung26, 17 of 43 linked source citations. Contents were not compared again, since no layer was added, removed or reordered.

Research link: The endpoint extends Freitas–Le Hung–Siksek 2015 (real quadratic fields) to all totally real fields by the prime switch of Le Hung 2026 and OpenAI 2026, using the Breuil–Diamond 2014 lifting theorem. Over ℚ it recovers Breuil–Conrad–Diamond–Taylor 2001, Theorem A. This rests on the README and on LeHung26, FLHS15 and BD14 as read.

## Not verifiable

- The proofs of the unchanged supplier sections in the citation table (A6.2, A6.22, AG2.0, R16.2.13, R17.4.16 and others): only their headings were reopened this round, since the change does not alter how they are used.

Automatic checks set aside as false positives: the check that every change lies inside this roadmap's folder (it keeps other roadmaps from being edited without a review of their own), rerun without being told which folders belong to this pull request, reports the changed files of its other roadmap folders (consumer citations of the new units, and the units themselves) as changes outside the folder. Those folders are this pull request's own and each has its own review; the run on this head that knew them reported nothing.

## Source issues

- none

## For the human reviewers

- Scope: the largest source, LeHung26 (17 of 43 linked citations), is a discussion draft of 7 October 2026. Its Theorem 1.1 assumes inputs of OpenAI26, also an unrefereed 2026 preprint. LeHung26 p.4 says its first draft was machine-generated. The refereed sources (FLHS15, BD14) cover real quadratic fields and the lifting theorem.
- Licence: OpenAI26 is read from a file in a public code repository recorded as an author page. I found no licence stated in that copy.
- Conditional endpoint: §4.4 still depends on two statements that GL2ModularityLifting and GL2AutomorphicRepresentationsAndTransfer do not yet contain (C01). The third such dependency is closed by ComplexMultiplicationAndExplicitReciprocity §1.4 in this pull request.
