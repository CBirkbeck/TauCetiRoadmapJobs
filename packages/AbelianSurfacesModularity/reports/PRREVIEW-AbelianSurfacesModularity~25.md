# Review of AbelianSurfacesModularity (pull request #4856 at 6844336)

**Verdict:** accepted

**Summary.** An incremental re-review of the 10 lines changed since `fe8df41`, together with the pull request's title and description. The two routes that still named a removed "endomorphism adapter" (§§5.2 and 8.1) now cite §2.7 and §1.6, whose hypotheses hold in both uses, and the title and description agree with this head; the folder is accepted with no finding. There is no small correction and one format note (line-number locators, carried from the previous review), not blocking; one scope fact is left for the human reviewers.

## N01 — README, line-number locators in Layers 7 to 9, the library contracts and the References

Twenty-nine lines still cite a line of a text extraction or give a line number after a library file; one of them is a line this change edited (the statement of §8.1, "BCGP25 §10.1, pp. 209–210, line 9714"). A reader holding the arXiv version cannot resolve the first kind and the second drifts with the next commit. Dropping the line numbers and keeping the theorem, section, page, declaration and file fixes both.

## Previous findings

The previous report has no finding (R). Its two remarks:

- C01 (the route of §8.1 names a removed adapter) — repaired: "Section 1.6 then supplies geometric End=ℤ without identifying the whole extra-endomorphism locus with a thin set"; §1.6 joined the *Needs:* line of §8.1.
- N01 (line-number locators) — not repaired: the same kind of locator stands on 29 lines; written again as N01 above.

The repair went further than C01 asked, and correctly: the route of §5.2 also named "the endomorphism adapter" and now reads "§2.7 gives geometric End=ℤ because the mod-2 image S₅(b) contains A₅(b)", with §2.7 in its *Needs:* line; the statement of §8.1 cites §1.6 where it cited "the separate endomorphism theorem of §6.3". No "adapter" remains in the README or in `Suggested.lean`. The repairs introduced no new problem.

## Supplier citations of the changed sections

The change adds no citation of another roadmap; the two changed sections cite these, all untouched and resolved again at this head.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §5.2 | InverseGaloisAndArithmeticFundamentalGroups IG.2.5 and IG.2.7 | yes, on `main` | yes | thin sets with the integral count; Hilbert points with weak approximation and local conditions, the form the route applies to the marked Torelli locus. |
| §5.2 | NeronModelsAndSemistableAbelianVarieties §§6.11–6.13 and 6.15 | yes; §6.15 is added by this pull request | yes | semistable ordinary reduction, the isotropic filtration, residual image in `S₅(b)`; local constancy near a point of a p-adic family, as read in the previous review. |
| §5.2 | FaltingsFinitenessAndIsogenyTheorems R28.4 | yes, on `main` (R28.4.5–R28.4.7) | yes | semisimplicity, the Tate conjecture for homomorphisms and the isogeny criterion. |
| §8.1 | HyperellipticCurves §0.3 | yes, on `main` | yes | discriminant and smoothness of `y² + h y = f`. |
| §8.1 | RelativeJacobiansAndIntegralCurveModels §§0.1–0.3, 2.2 and 2.4 | yes, on `main` | yes | models with fixed generic fibre; good-reduction specialization of the relative Jacobian. |
| §8.1 | NeronModelsAndSemistableAbelianVarieties §5.1 | yes | yes | Néron–Ogg–Shafarevich, for the unramified mod-3 representation at 2. |
| §8.1 | InverseGaloisAndArithmeticFundamentalGroups IG.2.4–IG.2.6 | yes, on `main` | yes | Hilbert irreducibility, thin sets with the integral count, full-group specialization. |
| §8.1 | AbelianSchemesAndArithmeticModuli A3.7 and A4.9–A4.14 | yes, on `main` | yes | polarized Weil pairing; Serre–Tate through the lifting of genus-two Jacobians. |
| §8.1 | ArithmeticStatisticsPartVIII, Finite level monodromy of the polynomial family | yes, on `main` (a titled unit without an id) | yes | stated for `k` algebraically closed with `2ℓ` invertible and `n = 2g+1 ≥ 3`, so it covers characteristic 0, `g = 2`, `ℓ = 3`, `m = 1`: image `Sp₄(𝔽₃)`. |

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §5.2 route: §2.7 applies to the Jacobian B | hypotheses of §2.7 against the conclusion of §5.2 | K = ℚ has characteristic 0; image is `S₅(b)` of order 120, which contains `A₅(b)` of order 60, under the identification of §§2.1–2.2 (rational Weierstrass point) | true | none |
| §5.2 route against its source | BCGP25, end of the proof of Lemma 9.4.2, p. 205 | the source deduces `End = ℤ` from the mod-2 image `S₅(b)` by Zarhin; the README's §2.7 is that step | agrees | none |
| §5.2: §2.7 does not apply to `A₅(a)` or to a smaller image | Check 1 of §2.7 | `A₅(a)` commutes with `𝔽₄`, commutant of dimension 2, so the citation needs the (b) embedding, which the statement of §5.2 gives | true | none |
| §8.1 statement and route: §1.6 applies | hypotheses of §1.6 against the family | Jacobians are principally polarized, degree 1 prime to 3; K = ℚ; image `GSp₄(𝔽₃)` of order 103680 contains `Sp₄(𝔽₃)` of order 51840 | true | none |
| §8.1: the local density | product of the two proportions | 624/2048 = 39/128; 854/2187; 39·854 = 33306, 128·2187 = 279936, quotient by 6 gives 5551/46656 ≈ 0.11898 | true | none |
| §8.1: the excluded polynomials have opposite odd signs | `(X² ± X + 2)²` modulo 3; multiplier 2 = −1 | `(X²+X+2)² ≡ X⁴ − X³ + 2X² + X + 1`; `(X²−X+2)² ≡ X⁴ + X³ + 2X² − X + 1`; general form `X⁴ − (s+t)X³ + (st−2)X² + (s+t)X + 1` | true (as §6.3) | none |
| Title and description: the counts | merge base `2c00ae5` against this head | 51 `README.md` and 7 Lean files changed, all in the pull request's roadmap folders; 116 gap slugs gone in 27 roadmaps = 113 counted (95 + 18) + 2 "not counted above" + 1 "not needed"; this folder 10 slugs → 0 | consistent | none |
| Description: the sentence on this roadmap | §§1.6, 2.7, 9.3–9.4 at this head | §§1.6 and 2.7 state the two criteria for `End(A_K̄) = ℤ`; §§9.3–9.4 assume the symmetric self-duality | agrees | none |

The rows of the earlier reviews for the untouched statements stand as in the previous review, of `fe8df41`.

- Source locators checked against the text: 2 in the changed passages. BCGP25 proof of Lemma 9.4.2, p. 205 (BCGP25 line 9547); BCGP25 §10.1, pp. 209–210 (BCGP25 lines 9714–9730). The sampled targets do not fall in the changed lines except §5.2, whose statement and locators are unchanged.
- Cross-roadmap citations resolved at this head: 9 rows above, in seven suppliers. The two internal citations the change adds (§2.7 from §5.2, §1.6 from §8.1) point at earlier layers, so no cycle arises.
- Record against the merge base: 10 layers, none removed, retitled or added; headings 0 removed, 3 added (§§1.6, 2.7, the supplier subsection for ArithmeticStatisticsPartVIII); no Lean declaration removed or added. Since `fe8df41`: five lines of the README replaced, no heading touched.
- Supplier order: `depcheck: 36 roadmaps, 178 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all pass on this folder; the only note is the bare `import Mathlib`, which is form and not raised. Elaboration of `Suggested.lean`: exit 0, no output; the file has no declaration, no `sorry` and no `set_option`, so no signature comparison and no one-tactic probe applies.
- Overlaps: unchanged since the previous review. #4628 and #4629 conflict with this pull request in this README and others, #5417 merges cleanly; no id this README cites is dropped by an open pull request and this pull request drops none of this roadmap's ids. The ids that several pull requests add to suppliers (AlgebraicModuliForArithmeticGeometry §7.10.3, AutomorphicLFunctionsAndLocalFactors §AL.3.9.7, SmoothRepresentationsOfLocalGroups §SR.5.4) are not cited by this README: the second to merge renumbers its addition and its citations.
- Pull request text: the title ("Close 113 declared supplier gaps …") and the description as quoted to this review were read against the head; the quote is cut inside the paragraph on CountingBundlesAndHallAlgebrasOfCurves, and what follows the cut (which, at the previous review, held the paragraph "The rest of AbelianSurfacesModularity") was not read this round. The count rose from 111 to 113 and from 16 to 18 consumer statements since the previous review; the two new ones are `reductive-character-git` and `macdonald-admissibility` of CountingBundlesAndHallAlgebrasOfCurves, which the description names. No correction.

Downstream use: not repeated; this is an incremental re-review and no statement changed.

Overlap check: read OrdinaryAutomorphicFormsAndModularityLiftingPartII, GSp4NonregularModularityLifting and ModularityAndLanglandsExtensionsPartII (the third list is empty); nothing shared. None of them states a residual-image criterion for `End(A_K̄) = ℤ`; the first two name this roadmap as a consumer only.

Source independence: changed passages only; 2 passages compared with 1 source (the closing sentence of the route of §5.2 with the end of the proof of BCGP25 Lemma 9.4.2; the sentence of §8.1 on `End = ℤ` with BCGP25 §10.1), none shared: the source asserts `End = ℤ` on a set of density one, the README derives it from surjectivity by its own §1.6. Largest share BCGP25, as in the previous review. No layer added, removed or reordered, so the contents were not compared again.

Research link: Layer 6 states Theorems A and B and Theorems 9.5.1–9.5.5 of Boxer–Calegari–Gee–Pilloni (2025), Layer 7 their Theorem 10.2.1 with the Galois types of Fité–Kedlaya–Rotger–Sutherland (2012), and Layer 9 their Theorem 10.3.9; the roadmap builds on their 2021 potential modularity paper. This rests on the README and the sources read.

## Not verifiable

- KIS99, THORNE17 and FC90: settled as uncertified, no text.
- The part of the pull request's description after the cut of the quoted text: not read this round.

## Source issues

- **Misprint** in BCGP25 at §10.1, condition (3), p. 209: the source says the excluded characteristic polynomial is x⁴ ± x³ + 2x² ± x + 1, both odd signs written alike; it should be x⁴ ± x³ + 2x² ∓ x + 1, the reductions of (x² ∓ x + 2)², since the multiplier is −1 modulo 3; affects nothing.

## For the human reviewers

- Scope: BCGP25, the source with the largest share of the locators, is cited as arXiv v1 (2025), a preprint; the README's References give no journal publication for it.
