<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/39679#issuecomment-7870863010 -->
Red team round 1 pass a (claude) of 2ed640f

Verdict: accepted

> [!WARNING]
> **Possibly out of scope.** The test of published mathematics fails. Field: number theory. The headline targets (𝒮, the count of rigid points) and the central notions (log tangent norm, rigid points, growth scales) are carried only by LSABC26, a GitHub Lean repository (lsernau/abc-lean) whose own README says no person has read the proof in full; no refereed source is cited. Maintainers' decision 1 names another repository; LSABC26 is a rewriting of that release, and a search of the texts held locally found none that carries these notions, so the decision is not applied.
>
> A maintainer decides whether this roadmap belongs in the project. This is not a finding and does not change the verdict.

**Source independence:** 27 passages compared with 1 source (the 19 locator blocks; the Summary, the definitions of 2.5 and 2.7, the opening of Layer 3, the statement of 4.2, the gloss of 6.3, and the docstrings of `ShortTangentStatement` and `rigidPoints`), and a word-run comparison of the whole README and `Suggested.lean` against 65 files of the source: none shared (longest common run 9 words, the phrase defining a relation of degree κ and height H); largest share LSABC26, 19 of 19 locator blocks; contents compared with LSABC26's layout and its table of sixteen steps: independent. Layer 2 gathers definitions from ten files; 5.1, 5.2, 6.1, 6.2, 6.3 follow five theorems of one file in an order the needs force (5.2 needs 5.1, 6.1 needs 5.2, 6.2 needs 6.1, 6.3 needs 6.2).

**Research link:** Layer 1 states the index of Malle's conjecture (ArithmeticStatisticsPartV §3.9) and the fields unramified outside m; Layers 2–6 are the count of rigid points that LSABC26 (Sernau with Claude, after Alpöge et al., 2026) uses for its counts of number fields and class-group torsion. Rests on the README and on LSABC26, which is unrefereed.

**For the human reviewers:** this review raises 5 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** Possibly out of scope: the only source is an unrefereed Lean repository that rewrites the release a maintainers' decision names, and is not that release. No finding: every statement, route, Check and worked example was recomputed and holds; all 19 locator blocks match the source; the four supplier sections exist and state what is used; both mechanical checks are clean. One small correction and two format notes, none blocking.

Source independence: 27 passages compared with 1 source (the 19 locator blocks; the Summary, the definitions of 2.5 and 2.7, the opening of Layer 3, the statement of 4.2, the gloss of 6.3, and the docstrings of `ShortTangentStatement` and `rigidPoints`), and a word-run comparison of the whole README and `Suggested.lean` against 65 files of the source: none shared (longest common run 9 words, the phrase defining a relation of degree κ and height H); largest share LSABC26, 19 of 19 locator blocks; contents compared with LSABC26's layout and its table of sixteen steps: independent. Layer 2 gathers definitions from ten files; 5.1, 5.2, 6.1, 6.2, 6.3 follow five theorems of one file in an order the needs force (5.2 needs 5.1, 6.1 needs 5.2, 6.2 needs 6.1, 6.3 needs 6.2).

Research link: Layer 1 states the index of Malle's conjecture (ArithmeticStatisticsPartV §3.9) and the fields unramified outside m; Layers 2–6 are the count of rigid points that LSABC26 (Sernau with Claude, after Alpöge et al., 2026) uses for its counts of number fields and class-group torsion. Rests on the README and on LSABC26, which is unrefereed.

Scope: POSSIBLY OUT OF SCOPE — the test of published mathematics fails. Field: number theory. The headline targets (𝒮, the count of rigid points) and the central notions (log tangent norm, rigid points, growth scales) are carried only by LSABC26, a GitHub Lean repository (lsernau/abc-lean) whose own README says no person has read the proof in full; no refereed source is cited. Maintainers' decision 1 names another repository; LSABC26 is a rewriting of that release, and a search of the texts held locally found none that carries these notions, so the decision is not applied.

## C01 — The route of 4.1 is called this roadmap's own, but its skeleton is the source's

After the route of 4.1 (the sentence "This route is this roadmap's; it gives the constant 5", line 435) a reader concludes that the source proves the statement differently. It does not: the source's proof (LSABC26, Lib/Height/Hypersurface.lean, `NumberField.cardLE_of_forall_hasBoundedHeightRelation`, lines 83–110 of its extraction) takes the finite set of polynomials of bounded degree and height, forms the product of the nonzero ones, lets it vanish on the grid U^k and bounds #U by its degree, exactly the four steps of the README. What is the roadmap's own is the direct count of the polynomials (3e^(2H) rationals of height at most H, at most (κ+1)^k monomials), where the source quotes a Northcott-type lemma with the constant 48, and hence the constant 5 in place of 49.

The smallest change: "The route is the source's, with the polynomials counted directly instead of by the source's Northcott bound; it gives the constant 5, and the statement keeps the source's 49, which is what Layer 6 uses." Nothing stated changes.

## N01 — A Check that H ≥ 1 is needed in 4.1 would separate the hypothesis from a weaker one

4.1 has Checks for κ = 0 and k = 0 but none on H. One that fails without the hypothesis: k = κ = 1 and H = 0 allow the coefficients 0, 1, −1 only, so U = {0, 1, −1} (zeros of X, X − 1, X + 1) satisfies the hypothesis with 3 > exp(0) = 1 elements.

## N02 — The class-group convention and its supplier contract are used by no section

The Conventions entry on #Cl(K)[l] and the contract "From TauCetiRoadmap.ArithmeticStatisticsPartIV" serve the continuation only, as both say. A reader matching contracts to `*Needs:*` lines finds no consumer; the entry could stay as it is or move to the continuation with its first use.

## Adversarial pass: computed values

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.1 index, (i)–(iii) | ℚ; ℚ(√2); ℚ(∛2); ℚ(ζ₇+ζ₇⁻¹); identity | ℚ: one embedding, index 0. Transposition 1; 3-cycle 2 = n − 1; moved points would give 3, nontrivial cycles 1 | holds; the cubic Check separates both wrong models | none |
| 1.2 unramified outside m, U(d, m) | m = 0, 1, 2; d = 0, 1, 2 | m = 0: no prime excluded, U(2,0) infinite. U(0,m) = ∅, U(1,m) = {ℚ}. U(2,2): discs 1, −4, 8, −8, four fields | holds; finiteness needs m ≥ 1 as stated | none |
| 1.2 constants | n = 0; d = 0, n = 1; l arbitrary | (d·l+1)+40 = d·l+41; A(d,0) = T₄(1) = 2^16 = 65536; A(0,1) = T₄(2^(2^1600)), B(0,l,1) = T₄(2^(2^1681)) | holds | none |
| 2.1 ord, step, abs | ℚ(i) at (1+i) and at inert 3; ℚ at 2, 3, ∞; x = 0 | N = 2, root of order e·f = 2: 2^(−1/2); \|2\| = (1/4)^(1/2) = 1/2. Inert: (1/9)^(1/2) = 1/3. exp(−ord·step) = p^(−f·ord/(e·f)) agrees. \|12\|: 1/4 · 1/3 · 12 = 1. ord(0) = 0 by `WithZero.log 0 = 0` | holds | none |
| 2.1 restriction | k = ℚ(i) ⊆ ℚ(ζ₈) above (1+i) | e(w\|q) = 2: ord doubles, step halves, product unchanged | holds | none |
| 2.2 size | 2X²+2X+2; X − 12; X² − 2; 3a² − b; S = ∅; g = 0 | sums 6 (size 3, not 2), 13 (size 4, not 3), 3, 4. Over ∅: integers with abs ≤ 2^g. Product 2^g·2^g′, sum ≤ 2^(max+1) | holds | none |
| 2.2 polynomial form = signed sums (the source's definition) | N ≤ 2^g signed monomials | abs(c) copies of each monomial; collecting terms does not raise the sum | equivalent, so 𝒮 here is the source's theorem | none |
| 2.3 (i)–(v) | y = 12; y = (12, 144); y_l = 0; y_l ∈ S | X_l: degree 1, sum 1; X_l − c: sum 2 ≤ 2; X_d − X_a + X_b: sum 3 ≤ 4. 12: lowest coefficient 12·abs(q(0)) > 8, so 𝒯_g = ℚ for g ≤ 3, 0 for g ≥ 4. (12,144): g = 1 no relation (12a+144b+c = 0 with sum ≤ 2 forces 0); g = 2, 3 line (1, 24); g ≥ 4 zero | holds | none |
| 2.4 relations of degree and height | empty tuple; H < 0; (t, t²); 12 | nonzero constant has no zero; heights ≥ 0; X₂ − X₁² heights 0; X/4 − 3: heights log 4, log 3 | holds | none |
| 2.5 norm, (i)–(v) | x = (3, 9) at 3; x = (2, 4) at 2; x = 12; ι = ∅; infinite place | ξ = (1/3, 2/3): coordinates 3·(1/3) = 1, minor 0, norm 1; ξ = (1/3, 0): minor \|2/3\|₃ = 3. (2,4): ξ₁ ∈ (1/2)ℤ₂, ξ₂ ∈ ℤ₂. Λ_12 = (1/3)ℤ. Empty: 0. Infinite: o = 0, \|0\| ≠ 1, max norm | holds | none |
| 2.6 short families | x_l·e_l; x = 12, u = 4; τ = ∅ | e_l: coordinate ≤ 1, minors \|o_m\| ≤ 1; total length 0. u/x = 1/3, length −log 3, minimal. Empty family: ℓ ≥ 0 | holds | none |
| 2.7 slow vectors, rigid points, (i)–(iii) | y = 12; y = 0; ι = ∅; larger g, η, H | v ∈ 4ℤ, abs(v) ≤ 12e^(−η): rigid iff e^η > 3. y = 0: box forces 0. Larger g: smaller 𝒯, more rigid points | holds | none |
| Layer 2 example, y = (12, 144) | g = 2, 3 | v/y = (q/12, q/6); at 2: 4 ∣ q; at 3: 3q/12 = q/4 and minor 2q/12 − q/6 = 0; q ∈ 4ℤ; rigid iff min(12e^(−η₁), 6e^(−η₂)) < 4 | holds | none |
| 2.8 σ_X, (i)–(v) | X = 0, 1, 2; s = 0, 1, 2; k = 0, 1 | σ₀ = 2, 16, 2^64; (s+1)(s+2) − s(s+1) = 2s+2; X = 1: 3 > 1; (v): 2^t·2^y equality, 2·T₂(0) = 4 = T₂(1) | holds | none |
| 2.9 growth scales | σ_X with dim 2^(s+1); 2^(s+1) as size | s(s+1)+s+1 = (s+1)² ≤ (s+1)(s+2); 16 > 8 at s = 1; (8σ)^20(σ+1) ≤ σ^80·σ² = σ^82; 3σ² ≤ σ⁴ | holds | none |
| 3.1 𝒮 against the source | hypotheses 1–6, the class on F, universes | same six bounds; C = integers of house ≤ e^λ; the class has an instance for every number field; F, ι, τ in the lowest universe in the source | same statement | none |
| 3.1 (a)–(d) | τ = ∅; F = ℚ; F = ℚ(i) | bracket ≥ 1, so B·ℓ ≥ 1; bracket at ℚ: 0 + 1 + 0 = 1; at ℚ(i): λ + (1+log 2)^κ + log 2 | holds | none |
| 4.1 | k = 0; κ = 0; k = κ = 1; H = 0 | k = 0 vacuous; κ = 0: U = ∅; k = κ = 1: 3e^(4H) ≤ e^(98H); route: (2H+2H+H)·T = 5TH; H = 0, k = κ = 1: U = {0, ±1} has 3 > 1 elements | holds; H ≥ 1 needed | N01 |
| 4.2 | R = Y = 1; r = 0; r = 2, s = −2; R = 4 | 2(4RY+2)+1 = 8RY+5 ≤ 13RY; eleven classes; e^(1/2) − 1 ≈ 0.649 ≤ 1; ⌊8 log 1.1⌋ = 0, ⌊8 log 1.2⌋ = 1 | holds | none |
| 5.1 pigeonhole route | α = ∅; x_l = 0; θ_t < 2 | #M ≥ e^((n−1)L)(2n)^(−n); values ≤ (2e^((2b+1)L))^(#α); needs 2L > n·log(2n) + #α·log 2, given by n·log(4n) < 2L; abs(v_l) ≤ n·e^L/(2n) = e^L/2; v_l = 0 where x_l = 0 | holds | none |
| 5.1 application of 𝒮 | B = g = r = σ(s), λ = 0, C = ∅ | (8σ)^20(σ+1) ≤ σ(s+8); bracket 1; Q^κ ≤ L ≤ σ(s)L | hypotheses met | none |
| 5.2 | level s + 8; ι = ∅; equal points | M₀ ≤ σ(s+4)², M₀ + M₀² ≤ σ(s+8); heights ≤ (2σ+1)L; #ι(2σ+1)+2 ≤ 2σ²+σ+2 < σ(s+4)+1 | holds | none |
| 6.1 | κ = T₂(σ(s+16)), Q = 49(κ+1)^(k+1) | log₂ Q^κ ≤ κ(6+κ²) ≤ κ⁴ = T₂(σ(s+16)+2); Q^κ ≤ T₃(σ(s+22)); 49(κ+1)^(k+1)·L/Q = L | holds | none |
| 6.2 | ι = ∅; y_l = 0 | 18σL ≤ L²/2 ≤ e^L for L ≥ 36σ; e^(η+2L) classes per coordinate, e^(#ι·L) per class | holds | none |
| 6.3 | η < 0 at y = 0; ι = ∅; H < 0 | 3σ·L = 3σL₀ + H/σ; e^(3σL₀) ≤ 2^(6σL₀) ≤ 2^(T₃(σ(s+26))); bound < 1 for very negative η, so η ≥ 0 is needed; ι = ∅, H < 0: one point, bound can drop below 1, so H ≥ 0 is needed | holds | none |

## Declarations of `Suggested.lean` against the README

All 16 read with their elaborated types. No declaration is in a `variable` scope; each carries its own binders.

| declaration | README | binders and instances | agrees? |
|---|---|---|---|
| `placeOrd` | 2.1 | `[Field F] [NumberField F]`; `-WithZero.log` of the valuation, 0 at infinite places | yes |
| `placeStep` | 2.1 | log of `ringChar` of the residue ring over `ramificationIdx ℤ` (junk 0 only for non-primes, which do not occur) | yes |
| `placeAbs` | 2.1 | `(FinitePlace.mk v).relativeAbsValue ℚ`; `w x` at infinite places | yes |
| `HasSizeOver` | 2.2 | `[CommRing R]`; polynomial in variables indexed by S | yes |
| `IsRelationOfSize` | 2.2 | size over `C '' S ∪ range X`, zero at y | yes |
| `tangentSpaceOfRelations` | 2.3 | `[Fintype ι]`; infimum of kernels | yes |
| `HasRelationOfDegreeHeight` | 2.4 | nonzero, degree ≤ κ, heights on the support | yes (H < 0: none, as the API says) |
| `logTangentNorm` | 2.5 | two suprema in ℝ; 0 for empty ι | yes |
| `IsShortAt`, `HasShortFamily` | 2.6 | `u / x` coordinatewise, 0 where x_l = 0 | yes |
| `IsSlowVector`, `rigidPoints` | 2.7 | over ℚ | yes |
| `GrowthScale` | 2.9 | four inequalities as fields | yes |
| `ShortTangentStatement` | 3.1 | F, ι, τ in `Type`; six hypotheses | yes |
| `finite_and_ncard_le_of_small_hypersurfaces` | 4.1 | `1 ≤ H`, no bound on k | yes |
| `finite_and_ncard_rigidPoints_le` | 6.3 | `hS`, `hι`, `hg`, `hη`, `hH` | yes |

Headline theorems of the README: the hypothesis 𝒮 (3.1), 4.1 and 6.3. All three are stated; the module docstring says every headline is statable. No padding: every definition is used by a headline, and neither theorem follows from the library in one step.

## Supplier citations

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions, 1.1, 1.2 | ArithmeticStatisticsPartI §0.7 | on main, "0.7 Discriminant-ordered fields" | yes: embedded fields of a field A of characteristic 0; n/#Aut(K/ℚ) representatives for A algebraically closed | the contract's title is the section's first unit |
| Conventions | ArithmeticStatisticsPartIV §3.1 | on main, unit "Torsion count of class groups" in 3.1 | yes: h_m(K), 1 ≤ h_m, h₁ = 1, isomorphism invariance | used by no section (N02) |
| 1.1 | ArithmeticStatisticsPartV §3.9 | on main, unit "Malle invariants of a permutation group" in 3.9 | yes: ind(g) = #support − #cycles for g ∈ S_n, conjugation invariance | none |
| 1.2 | ArithmeticGaloisDuality §R02.3.1 | on main, the convention and the unit on Hermite's theorem, both inside R02.3.1 | yes: `Algebra.IsUnramifiedIn` at every finite place outside S; finiteness for bounded degree | realised by `TauCeti.RestrictedRamification.finite_unramifiedOutside_of_finrank_le`, read at the pin |

Dependency check: `depcheck: 48 roadmaps, 161 edges, 0 problem(s)`; no UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against eb8aa5206367 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`.

## Verified sound

- 16 declarations read; 19 sections (bold targets and their items) read, every line of the README and of `Suggested.lean`.
- 19 locator blocks verified against the source: 57 cited declarations found in the files named, with their namespaces; the statements of 3.1, 4.1, 4.2, 5.1, 5.2, 6.1, 6.2, 6.3 and the definitions of 1.1, 1.2, 2.1, 2.2, 2.3, 2.5, 2.6, 2.7, 2.9 compared line by line with the source's. The constants A and B agree with Statements.lean (the tower of height 4, right-associated powers).
- 49 Checks and 6 worked examples recomputed; none false, none vacuous. The Checks of 1.1, 1.2, 2.1, 2.2 and 2.5 each exclude a named wrong variant.
- 4 sibling citations checked (table above). 75 library names of the README found at the pins, among them `Ideal.ramificationIdx` (ideal first, base ring second), `Nat.tower` (number of twos first), `NumberField.FinitePlace.relativeAbsValue`, `MvPolynomial.eq_zero_of_eval_zero_at_prod_finset` (degree in each variable below the size of the finite set), `Height.logHeight₁_sub_le`.
- Ownership: searched main and the open roadmaps by object (log tangent norm, short tangent statement, growth scales, sizes of relations, rigid points, the step normalisation, fields unramified outside m, the ℚ-normalised absolute value). No second owner. ArithmeticGaloisRepresentations cites the same Tau Ceti absolute value and plans no order or step. Tau Ceti has no tower inequality 2.8(v), no growth scale in this sense (its module of that name concerns logarithmic bounds) and none of the Layer 2 objects.
- The continuation and the third part named under Downstream consumers are packages on the board.
- The supplier record: 2.1 is stated in this roadmap with the sentence naming GlobalNumberFields and its layer on places, completions and the product formula, which that roadmap has under that title.
- Policy: no `set_option`, no `lemma`, no sorry'd data, no process narrative, no machine path; every target has a locator; the pull request changes only the package folder.

## Not verifiable

- That the source's Lean proofs compile, and so that 𝒮 is a theorem: the source was read, not built.
- Elaboration of `Suggested.lean`: no Lean command was available to this pass; the comparison used the elaborated types supplied with the job.
- The semantic search for near-matches in the libraries timed out; it was replaced by searches of the pinned sources for the objects.
- Whether the release named in maintainers' decision 1 carries the notions of this roadmap: its text was not found among the texts held locally.

## Source issues

- none

## For the human reviewers

- Scope: the sole source is lsernau/abc-lean, an unrefereed rewriting of the release that maintainers' decision 1 names; the decision names another repository. Does it cover this roadmap?
- Scope: every theorem of Layers 5 and 6 assumes the proposition 𝒮 of 3.1; no roadmap plans its proof, and the source's README says no person has read the proof in full (LSABC26 line 131).
- Scope: the roadmap is named for counts of number fields and class-group torsion and contains neither; both are left to the continuation, a package on the board (README, Summary and Scope).
- Licence: the source is Apache-2.0, copyright Anthropic PBC (LSABC26 line 134). `Suggested.lean` keeps its names `rigidPoints`, `HasShortFamily`, `logTangentNorm`, `GrowthScale`; `HasSizeOver` has the body of `Size.PolySizeLE` (src/Definitions/Size/Polynomial.lean).
- Personal mathematics: the pull request's author matches none of the source's authors or its repository owner (Sernau; Alpöge et al.; Claude).

<!-- tauceti-roadmap-review {"agent": "claude", "head": "2ed640fd68dbd624add800b06580e4be1fff9517", "job": "RT-EffectiveCountsOfNumberFieldsAndClassGroupTorsion~1a", "model": "fable", "scope": "flagged", "supplier_gaps": "add", "worker": "chris-x29"} -->
