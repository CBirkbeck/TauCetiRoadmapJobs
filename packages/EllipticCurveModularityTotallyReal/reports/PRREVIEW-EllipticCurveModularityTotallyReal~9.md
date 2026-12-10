# Review of EllipticCurveModularityTotallyReal (pull request #5277 at 329dc8e)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 64 changed lines since `9c39f15`. Accepted: the change replaces the requirement this roadmap declared on ComplexMultiplicationAndExplicitReciprocity by citations of that roadmap's new §1.4, and part 4 of that section states both facts the route of §4.3 uses (every geometric endomorphism of a CM curve in characteristic zero is defined over KT; an element of `G_K` outside `G_{KT}` acts through the nontrivial automorphism of T). The rewritten contract paragraph agrees with §1.4 clause by clause, and no layer, section, statement or Lean declaration is removed. There are no findings; one small correction and two format notes, all on untouched text, do not block. The scope and licence points at the end are for the humans who approve.

## C01 — Untouched text: README, §§2.2 and 2.4 and the contracts for GL2ModularityLifting and GL2AutomorphicRepresentationsAndTransfer still declare two supplier gaps

The endpoint §4.4 rests on two statements that no roadmap states: the weight-two lifting theorem over totally real fields (used in §2.2, lines 613 and 627; contract at lines 1465–1491) and residual modularity of solvable totally odd representations in a cohomological weight (used in §2.4, lines 730–738; contract at lines 1377–1398; both again in the Dependencies of Layer 2, lines 789–790). Both were on `main` before this pull request, which does not touch them, and its changed scope sentence (lines 1222–1224) says correctly that two sections remain to be added. A separate pull request would close them as this one closes the third: state the first as a new section at the end of Layer 5 of GL2ModularityLifting, the second at the end of the R17.5 group of GL2AutomorphicRepresentationsAndTransfer, and cite the two sections from §§2.2 and 2.4.

## N01 — Untouched text: README, Conventions, second bullet (lines 71–73): "transported by duality" stands on the wrong side

`TauCeti.det_tateModuleGaloisRepresentation` (`TauCeti/AlgebraicGeometry/EllipticCurve/TateModule/Determinant.lean`) gives the determinant of the Tate module as the cyclotomic character directly; it is `det H¹(E) = ε_ℓ⁻¹` that follows from it by duality. Moving the clause to the `H¹` statement would say this. Raised in the previous review; the change does not affect it.

## N02 — Untouched text: README, source locators that give line numbers of a text extraction

About 45 lines of the README cite sources as, for example, "LeHung26 lines 364–366" (§4.3, line 1041) beside the section and page. A reader holding the paper cannot resolve a line of an extraction; the section, theorem and printed page already given are enough, and the line numbers (with the sentence of References that explains them) could go. The change removes one such locator and adds none.

## Previous review

The previous review, of this same head, had no finding. Its remarks:

- C01 (two supplier gaps inherited from `main`) — not repaired: "What GL2ModularityLifting must provide (gap:totally-real-weight-two-lifting)". Untouched text the change does not affect; repeated above as C01.
- N01 — not repaired: "has determinant `ε_ℓ`, which is Tau Ceti's `TauCeti.det_tateModuleGaloisRepresentation` transported by duality". Untouched text; repeated above as N01.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| CMER §1.4 part 2, `[ᵍα] = g([α])`, cited by §4.3 | `y² = x³ − x`, `α = (−x, iy)`, g complex conjugation | `α^*ω = d(−x)/(2iy) = iω`; `ᵍα = (−x, −iy)` pulls ω to `−iω`; `g(i) = −i` | equal | none |
| CMER §1.4 part 4 as used in §4.3 (changed sentence) | K = ℚ(√2), `y² = x³ − x` | T = ℚ(i) ⊄ K; KT = ℚ(√2, i) = ℚ(ζ₈), degree 2 over K; kernel `G_{ℚ(ζ₈)}`; g outside it sends i to −i | both uses hold | none |
| Same, non-abelian sanity of "kernel is `G_{KT}`" | End = ℤ (no CM) | `[n] = n ∈ K`: part 3 gives all endomorphisms over K; part 4's hypothesis fails, §4.3 not invoked | consistent | none |
| Characteristic-zero hypothesis (§4.3 Checks, §1.4 part 1) | `y² + y = x³` over 𝔽₂; `y² = x³ − x` over 𝔽₃ | ω = dx, `Frob^*ω = d(x²) = 0`; `Frob^*ω = d(x³)/(2y³) = 0`, Frobenius nonzero | injectivity fails in char p; hypothesis needed and present | none |
| Degenerate `T ⊆ K′` (§1.4 part 3; §4.3 Check) | K′ = ℚ(i) | `[i] = i ∈ ℚ(i)`: every endomorphism rational, kernel all of `G_{ℚ(i)}` | agrees with the Check | none |
| Contract paragraph for CMER (changed, lines 1501–1509) against §1.4 at this head | its 7 clauses | ring hom, injective, independent of ω (`cω`, `c ∈ K̄^×`), Galois formula, `K′` criterion, T quadratic and KT, kernel with nontrivial action: 7 of 7 present in parts 1–4 | matches | none |
| §4.3 (sampled; route and *Needs:* changed) | totally real K | T imaginary, K has only real embeddings: `T ⊄ K`, `[KT:K] = 2`; LeHung26 line 364–366 (§5, p.9) and OpenAI26 lines 1200–1215 (§9.4, pp.27–28) say the same | locators hold | none |
| §4.3 Check, point counts (unchanged, same section) | `y² = x³ − x` at 3 and 5 | 𝔽₃: x = 0, 1, 2 give y = 0, 3 + 1 = 4 points, `a₃ = 0`; 𝔽₅: 1+1+2+2+1+1 = 8 points, `a₅ = −2 = (−1+2i) + (−1−2i)`, norm 5 | hold | none |
| Scope sentence, "The two sections that GL2ModularityLifting and GL2AutomorphicRepresentationsAndTransfer must add" (changed) | count of remaining contracts | 2 "must provide" contracts (lines 1379, 1467), 2 distinct gap tokens; none for CMER | true | none |
| Scope sentence, K-rational exactly when `T ⊆ K` is a specialization (affected) | §1.4 part 3 with `K′ = K` | all `[α] ∈ K` iff the field generated by them, T, lies in K | follows | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §4.3 | ComplexMultiplicationAndExplicitReciprocity §1.4, part 4 | yes, at this head (heading `### 1.4`, end of Layer 1) | yes: field of definition KT, kernel `G_{KT}`, nontrivial action outside it | supplier addition of this pull request; characteristic zero covers number fields |
| §4.3 | ComplexMultiplicationAndExplicitReciprocity §4.1 | yes, on `main` | yes; its hypothesis that endomorphisms are defined over the base is met over KT by §1.4 | unchanged |
| §4.3 | ShimuraVarieties §5.3 | yes, on `main` | yes (over ℂ; field of definition now from §1.4) | unchanged |
| §4.3 | EllipticCurves Layer 0.5 | yes, on `main` | yes: Galois actions and descent | unchanged |
| §4.3 | AbelianSchemesAndArithmeticModuli §§A6.2, A6.22 | yes, on `main` | yes (headings reopened) | unchanged |
| §4.3 | AutomorphicGaloisRepresentations §§3.10, 3.13 | yes, on `main` | yes (headings reopened) | unchanged |
| §4.3 | AutomorphicGaloisRepresentationsPartII AG2.0 | yes, on `main` | yes | unchanged |
| §4.3 | GL2AutomorphicRepresentationsAndTransfer R16.2.13, R17.4.16 | yes, on `main` | yes | unchanged |
| §4.3 | ArithmeticGaloisRepresentations §5.3 | yes, on `main` | yes: recognition on a dense set | unchanged |
| Layer 4 Dependencies | ComplexMultiplicationAndExplicitReciprocity §§1.4, 4.1 | yes | yes | changed |
| Scope and ownership | ComplexMultiplicationAndExplicitReciprocity §1.4 | yes | yes | changed |
| Contracts, ShimuraVarieties | ComplexMultiplicationAndExplicitReciprocity §1.4 | yes | yes | changed |
| Contracts, ComplexMultiplicationAndExplicitReciprocity | §1.4, "The differential scalar of a geometric endomorphism" | yes; the title is the section's bold label | yes, clause by clause | changed |

- Changed passages: 7 hunks, all in the README, each read against the merge base. No heading, layer id, item or Lean declaration is removed or renamed; no reference to the closed requirement remains anywhere under `TauCetiRoadmap/`.
- Source locators checked against the text: 2 (LeHung26 §5 p.9; OpenAI26 §9.4 pp.27–28). The other sampled targets (§§1.1–3.3, 4.1, 4.2) lie in untouched text the change does not affect.
- Library declarations opened at the pin: 8. The six `TauCeti.Isogeny.*` names in the *Needs:* of the supplier's §1.4 (`Isogeny/InvariantDifferential.lean`, `Isogeny/Hom/Differential.lean`, `Isogeny/Galois.lean`, `Isogeny/Descent.lean`), `WeierstrassCurve.GeometricEnd` (`Isogeny/Hom/Geometric.lean`) and `TauCeti.det_tateModuleGaloisRepresentation` (`TateModule/Determinant.lean`). Tau Ceti has no declaration of the scalar map, so §1.4 duplicates nothing.
- Cross-roadmap citations resolved: 13 (table above), on `main` and at this head.
- Dependency check output: `depcheck: 31 roadmaps, 159 edges, 0 problem(s)`; no UPWARD or CYCLE line. ComplexMultiplicationAndExplicitReciprocity (181) precedes this roadmap (209) in the merge order and is on `main`.
- Automatic checks: all passed. `Suggested.lean` elaborates with two `declaration uses sorry` warnings and nothing else; it is unchanged since `9c39f15`, and its two elaborated signatures agree with README §§1.1 and 2.3. No file outside the pull request's own roadmap folders is changed.
- Pull request text: the title and description agree with this folder's change (§1.4 closes this roadmap's declaration; the roadmap is revised, nothing removed or renumbered; no supplier added that is not on `main`).
- Overlap check: read EllipticCurveModularityImaginaryQuadratic (§8.6 uses "defined over KM" without owning it), EllipticCurveModularityImaginaryQuadraticPartII and EllipticCurveModularityPartIIGL2TypeAbelianVarieties; the field of definition of CM endomorphisms has one owner, ComplexMultiplicationAndExplicitReciprocity §1.4, and this roadmap owns none of it; nothing else shared. No open pull request drops an id this README cites; the two that conflict with this pull request do so in other folders only.

Source independence: changed passages only; 3 passages compared with 2 sources (the changed sentence of §4.3 and the new contract paragraph against OpenAI26 §9.4 and LeHung26 §5), none shared beyond the phrase the mathematics forces ("endomorphisms are defined over"); largest share LeHung26, 17 of 43 linked locators; contents not compared, since the change adds, removes and reorders no layer.

Research link: The endpoint extends Freitas–Le Hung–Siksek 2015 (real quadratic fields) to all totally real fields through the prime switch of Le Hung 2026 and OpenAI 2026, with the lifting theorem of Breuil–Diamond 2014; over ℚ it recovers Breuil–Conrad–Diamond–Taylor 2001. Rests on the README and on LeHung26, OpenAI26 as read.

## Not verifiable

- The content of the unchanged supplier sections of the citation table (A6.2, A6.22, AG2.0, R16.2.13, R17.4.16, 3.10, 3.13): only their headings were reopened this round, since the change does not alter how they are used.

## Source issues

- none

## For the human reviewers

- Scope: the most cited source, LeHung26 (17 of 43 linked locators), is a discussion draft of 7 October 2026 whose Theorem 1.1 is conditional on OpenAI26, also an unrefereed 2026 preprint. FLHS15 and BD14 are refereed.
- Licence: OpenAI26 is read from a file in a public code repository; no licence is stated in the copy read.
- Conditional endpoint: §4.4 still depends on two statements that GL2ModularityLifting and GL2AutomorphicRepresentationsAndTransfer do not contain (C01); the third is closed here by ComplexMultiplicationAndExplicitReciprocity §1.4.
