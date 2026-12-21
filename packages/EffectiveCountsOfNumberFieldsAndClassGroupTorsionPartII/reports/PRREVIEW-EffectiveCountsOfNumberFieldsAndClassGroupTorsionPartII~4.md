# Review of EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartII (pull request #7644 at ba741c3)
**Verdict:** accepted

**Summary.** Accepted: the expanded overview and proof guide agree with the conditional bounds and their routes. This incremental re-review finds no blocking findings, small corrections or format notes. The repository-level attribution and notice question remains deferred for human review.

## Deferred findings

- D01 — stands

## Previous findings

- R01 — repaired: §7.4, README line 126, still says total degrees are subadditive and coefficient sums are submultiplicative under products.
- R02 — repaired: §11.1, README line 516, still gives the minimal polynomial degree as at most n ≤ d, rather than equal to n.
- C01 — repaired: §10.3, README line 492, still uses the five subfields of a degree-four biquadratic extension to refute the bound [L:k].
- N01 — repaired: the description retains its complete sentence about citing prerequisite roadmaps by name and section.

## Verified sound

Here A(d,n) and B(d,l,n) denote the README's constants; all numerical tests of conditional conclusions retain the hypothesis 𝒮.

| statement | instances tried | stated value or bound | computed values | result; change |
|---|---|---|---|---|
| Summary: simultaneous ε bounds | ε = 1/2, n = 3, modulus 8 | replace exponent 1/3 by 1/2; choose the maximum of the constants | 8^(1/3) = 2 ≤ √8; maximum dominates each constant | agree; none |
| Summary: empty degree range | d = 0, m = D = X = 1 | counts bounded by positive constants | all field counts = 0; no K has degree ≤ 0 | agree; none |
| Short-tangent alternative | empty chosen index set, ℓ ≥ 0 | short family of cardinality 0 | empty family has rank 0, total length 0 ≤ ℓ | agree with base §3.1; none |
| Four-level tower and B | tower top 1; d = 2, l = 2 | T₄(1); B(2,2,n) = A(5,n) | 1 → 2 → 4 → 16 → 65536; both top exponents use 45² = 2025 | agree; none |
| Class-group torsion headline | K = ℚ, d = l = n = 1 | B(1,1,1)·1 | torsion count 1 ≤ B(1,1,1) = A(2,1) | agree; none |
| Given discriminant headline | d = 2, D = 8, n = 2 | A(2,2)√8 | ℚ(√2), ℚ(√−2): count 2 ≤ A(2,2)√8 | agree; none |
| Unramified count headline | d = 2, m = 2, n = 1 | 2A(2,1) | ℚ, ℚ(i), ℚ(√2), ℚ(√−2): count 4 ≤ 2A(2,1) | agree; none |
| Index convention and Malle count | S₃ on three letters; cyclic cubic; d = 1, X = 1 | index N minus orbit count; count ≤ A(1,n) | transposition: 3−2=1; 3-cycle: 3−1=2; ℚ alone gives count 1 | agree; none |
| Torsion from unramified fields | K = ℚ, l = 2 | 2²·#U(2,2) | 1 ≤ 4·4 = 16 | agree; none |
| Generating relative minimum | K = ℚ(√2), k = ℚ, α = 3+2√2 | h(α) ≤ 1+log(8)/4 | conjugates 5.8284, 0.1716; norm 1; h = 0.8814 ≤ 1.5199; √2 = (α−3)/2 | agree; none |
| Adjoining i and counting subfields | K = ℚ(√2), d = 2, m = 2 | degree ≤ 4; unramified outside 4; subfields ≤ 16 | K(i) = ℚ(ζ₈), degree 4, discriminant 256, five subfields; 5 ≤ 16 | agree; none |
| Height after discriminant bound | L = ℚ(i), n = m = 2, α = 1 | h(α) ≤ log 2 + 29 | h(1) = 0; ℚ(i,1) = L; right side ≈ 29.6931 | agree; none |
| Discriminant and index reductions | K = ℚ(i), a = 1; cyclic cubic of discriminant 49, a = 2 | ramification supported on D and on largest r with r^a dividing D | D = 4, r = 4: only prime 2; D = 49, r = 7: only prime 7 | agree; none |
| Point and arithmetic derivation (§7.1) | α = √2, d = 2; u at constant coefficient = 1 | coefficients −2,0,1; δ = −4/(2√2) | δ = −√2; (X²−2+4ϑ)(√2−ϑ√2) = 0, with ϑ² = 0 | agrees with §7.1's scaled motion; none |
| No nonzero number-field derivation | D on ℚ(√2) | D(√2) = 0 | 0 = D(2) = 2√2·D(√2), and 2√2 ≠ 0 | agree; none |
| Small motion gives rigidity (§§7.12, 8.1–8.3) | K = ℚ, α = 1, R₀ = G_d+1 | integral δ with abs(δ) ≤ e^(−1) < 1 | δ = 0; μ = X−1 gives u₁ = 0 and δ = −(d!)²u₀, hence u₀ = 0 | agree; none |

The rows for untouched statements stand as in the previous review, of eff3f27.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Overview: index condition | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §1.1 | yes | yes | index counts all orbits, including fixed points |
| Overview: counts and constants | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §1.2 | yes | yes | U(d,m), A(d,n), B(d,l,n), and discriminant support |
| Overview: short tangents | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §3.1 | yes | yes | relation-or-short-family alternative, as a hypothesis |
| Proof guide: rigid-point count | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §6.3 | yes | yes | conditional count, uniform in the height parameter |

- Change: 16 lines in the opening only; no new target, source, layer, supplier or Lean declaration; no files changed outside this folder; `core = true`.
- Sources: compared the changed overview with LSABC26 Statements.lean (ten counts), TangentVectors/Main.lean (short-tangent theorem), SmallGenerator.lean (relative minima and generation), RootVelocity/Main.lean (derivation), RelativeMinimum.lean (rigidity), and Discriminant/FieldCounts.lean (deductions).
- Seeded sample: changed explanations checked against §§7.1, 7.12, 8.1, 8.2, 9.1, 10.1–10.3, 11.1 and 13.5; other sampled passages remain untouched.
- Library: `Nat.tower` and `Nat.tower_succ`, TauCeti/Data/Nat/Tower.lean:34 and :43; unchanged seven headline signatures compared with their elaborated types, including hypotheses and universe binders.
- Filed text: 7 sections compared (§§7–13 of board issue 39221, as summarised by the changed opening); departures: none. No targets added beyond the filed text in this change.
- Elaboration: unchanged `Suggested.lean` exits 0, with seven `sorry` warnings only; the worker's automatic checks, including targeted build and supplier-gap check, all passed at this head; the full gate rerun also returned OK, with every counter zero.
- Dependency check: `depcheck: 69 roadmaps, 253 edges, 0 problem(s)`.
- Section check: `sections: 0 finding(s) against a47988c64e2e (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`.

The title and description still describe the new Part II folder, its conditional counts and suppliers; the expanded overview changes none of those commitments.

Overlap check: read EffectiveCountsOfNumberFieldsAndClassGroupTorsion, NumberFieldArithmetic and EffectiveBoundsPartII; the base owns the counted objects and rigid-point count, NumberFieldArithmetic owns the different bound, and EffectiveBoundsPartII owns Couveignes's distinct count. The change assigns no new ownership; the earlier open-roadmap audit stands.

## Not verifiable

- LSABC26's proof of 𝒮 was not audited; 𝒮 remains an explicit hypothesis of the roadmap's count statements.
- External formal developments were read as sources, not built.

## Source issues

- none

Source independence: changed passages only; 8 passages compared with 1 source, LSABC26, with no copied prose found. Largest share remains LSABC26, 35 of 35 citation groups. No layer was added, removed or reordered, so the arrangement comparison stands from the previous review.

Research link: Layer 13 supplies explicit conditional versions of the class-group torsion, discriminant-multiplicity and Malle upper-bound problems. LSABC26 Statements.lean connects these to Brumer–Silverman, Duke, Zhang, Ellenberg–Venkatesh and Malle (2002); its SmallGenerator.lean connects relative minima to Voronoi (1896).

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the published, personal and importance tests through the Alpöge–Anonymous–Claude release. Its project 11, Statements/ClassGroupsAndFieldsProved, carries the unramified, discriminant, Malle and torsion counts. Field: number theory. LSABC26 is an unrefereed rewriting of the release, and the PR author matches no cited author.

## For the human reviewers

- TauCetiRoadmap/EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartII/Suggested.lean:226 repeats LSABC26's `IsRelativeMinimum` name, binder and three mathematical conditions as a conjunction (src/Lib/NumberField/House/SmallGenerator.lean). The source README declares Apache-2.0 except where noted. Check applicable attribution and notice requirements for this adaptation.
