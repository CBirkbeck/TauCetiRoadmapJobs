# Review of ResolutionInPositiveCharacteristicPartVI (pull request #9165 at 0051fba)
**Verdict:** needs changes

**Summary.** Changes are needed for one finding. The section this pull request still adds to DerivedDeRhamCohomology, on the p-rank in finite and algebraic extensions, restates clause (f) of *p-bases of rings*, the section that ResolutionInPositiveCharacteristicPartII's open pull request adds to the same layer. The filed text cites that clause for this step, and the roadmap already depends on that section for clause (d). The earlier finding on the lifting clause is otherwise repaired, as are the four earlier small corrections and one of the two format notes. The roadmap's own statements, the four Lean theorems and the other five supplier additions held up against the library text and by computation. There are one small correction and two format notes, none blocking, and one licence question for the human reviewers.

## R01 (P2) — The section added to DerivedDeRhamCohomology, the p-rank in finite and algebraic extensions, restates clause (f) of *p-bases of rings*, which the filed text cites for this step

Once both pull requests merge, Layer 0 of DerivedDeRhamCohomology states `[L : L^p] = [K : K^p]` for finite `L/K` in two sections, each with its own route, and an implementer builds it twice. The roadmap also cites its own section where the filed text names the other.

How I know. This pull request's addition (`TauCetiRoadmap/DerivedDeRhamCohomology/README.md`, §0.27, lines 409–433) states "(a) *Finite extensions.* For a finite extension `L/K`, `[L : L^p] = [K : K^p]`" and (b) that over an algebraic `L/K` a p-independent family has at most `r` members and a p-basis of `K` that stays p-independent is a p-basis of `L`. The head of ResolutionInPositiveCharacteristicPartII's pull request (#9181 at 280cdfa) adds *p-bases of rings* to the same layer of the same file, and its clause (f), line 449, reads: "For every finite extension `L/K`, `[L : L^p] = [K : K^p]`, and for every algebraic extension `L/K`, `[L : L^p] ≤ [K : K^p]`", by the same tower-law route through Frobenius. The first is (a) word for word. The second gives (b): `p^m ≤ [L : L^p] ≤ p^r` bounds a p-independent family, and `p^r` independent p-monomials in a space of dimension at most `p^r` span it. The filed text (§7(ii), board issue 40830) takes this step from "Part II's addition to DerivedDeRhamCohomology §0.23 (f)", and its Needs line names that addition, not a new section. ResolutionInPositiveCharacteristicPartII is earlier in the merge order, and 4.2, 4.3 and 9.2 already cite clause (d) of the same section, so the dependency exists. ResolutionInPositiveCharacteristicPartVII's open head cites "clause (f) of *p-bases of rings*" for the p-rank as well. The description says it too: "Clause (f) of *p-bases of rings* … states these facts as well."

The smallest change would take §0.27 out of the addition to DerivedDeRhamCohomology, so that this pull request no longer changes that folder. Step 1 of the route of 5.4 (line 819), its *Needs:* line (line 840), the Dependencies paragraph of Layer 5 (line 869), the Scope bullet on p-bases (lines 1869–1878) and the supplier contract (lines 2059–2062) would then cite clause (f) of *p-bases of rings* in the form already used for clause (d), and the description would drop DerivedDeRhamCohomology from its supplier additions. Step 1 of 5.4 writes out the counting it needs, so nothing else moves. If the sentence on a p-basis that stays p-independent is wanted as a stated clause, it would go into that one section, in ResolutionInPositiveCharacteristicPartII's pull request.

## C01 — Two supplier ids this pull request adds are added by other open pull requests too

SchemeAndStackFoundations §0.32 is also added, with other subjects, by #7685, #7690, #7710 and #8268, and DerivedDeRhamCohomology §0.27 by #7897, #9143, #9170 and #9181 (and, as the description says, AdicSpacesPartII §R0.23 by #4629). The second to merge renumbers its addition and its citations.

## N01 — A *Needs:* line in the ProfiniteCohomologyPartII addition has no blank line before it

In the addition to ProfiniteCohomologyPartII (§1.7, line 479), the *Needs:* line still follows the route with no blank line, so it renders inside the route's paragraph.

## N02 — The Mathlib contract names a declaration that no section uses any more

"From Mathlib" lists `IsAdicComplete` under *Completions* (line 1902). It served the lifting clause that left the DerivedDeRhamCohomology addition; no section of the roadmap or of its additions cites it now. After the repair of R01 the same would hold for `rank_mul_rank`.

## Earlier findings

- R01 of the previous review (the lifting clause (a) of the DerivedDeRhamCohomology addition repeats another open pull request's clause): repaired in part. The clause is gone, and 4.2 now reads "lifting along a p-basis, clause (d) of *p-bases of rings*, the section ResolutionInPositiveCharacteristicPartII adds at the end of DerivedDeRhamCohomology Layer 0"; that clause exists at that head and covers the three uses (4.2, 4.3, 9.2: `p = 0` in the power series ring, finitely many variables, existence and uniqueness). The two clauses that were kept now meet clause (f) of the same section: R01 above.
- C01 (the reason for leaving 8.4 out of the Lean file): repaired. The docstring now says "Bounded series are at the pins" and gives the encoding of Layer 6 and 7.1 as the reason.
- C02 (the description on ResolutionInPositiveCharacteristicPartIV): repaired. The description names #9179, #7675 and #9181 as suppliers that must merge first.
- C03 (colliding supplier ids): stated in the description; still a fact (C01 above).
- C04 (6.2(d) asked for an orthonormal p-basis): repaired. It reads "If `K` has a finite p-basis of distortion `1`", and the route uses only `‖C_0(a)‖^p ≤ ‖a‖`.
- N01 (ResolutionInPositiveCharacteristicPartIV only in the Dependencies paragraphs): repaired. Every *Needs:* line now lists its sections, and the Conventions bullet is gone.
- N02 (the *Needs:* line of ProfiniteCohomologyPartII §1.7): not repaired (N01 above).

## Verified sound

| statement | instances tried | values computed (each side) | result | change |
|---|---|---|---|---|
| 1.1 (sample) | `ℤ ⊆ ℚ`, `d = 1`, `g = h = e₀₁(½)e₁₂(½)`; source `j.val − i.val < d` in `ℕ` | `(gh)₀₁ − g₀₁ − h₀₁ = 0`; `(gh)₀₂ − g₀₂ − h₀₂ = ¼ ∉ ℤ`; junk subtraction asks `0, 1 ∈ S` only | range sharp; subring needed, held | none |
| 2.2 (sample) | `𝔽_(p²) ⊗ 𝔽_(p²) ≅ 𝔽_(p²) × 𝔽_(p²)` via `(xy, xσ(y))` | pure idempotent: `xy = xσ(y) = 1`, so `y ∈ 𝔽_p`, `x ⊗ y = 1 ⊗ 1`; others `r = 2` | true; source `exists_separable_decomposition` | none |
| 2.3 (sample) | diagonal `K → K × K` | isometric, not dense; `(1, 0)` not in the image | density needed; source `idempotent_descends` | none |
| 3.1 (sample) | `ℚ_p(√p)`, `e₀₁(1/√p)`, `e₀₁(√p)`, `p` odd | ratio norms `‖2/√p‖ = p^(1/2)` and `max(1, p^(−1/2)) = 1` | gaps `Δ ≤ p^(1/2)`, `Δ ≤ 1`; source `SeparatedBranches` | none |
| 3.2 (sample) | `D = C`, `α = β`; `γ(x)(X)` | `‖β(g)/β(g)‖ = 1`; `γ(x)(X) = x(1) = 1 ≠ 0` | true; source `exists_continuous_minRatioNorm` | none |
| 4.2 (Lean) | `H = M`; `n ≤ 1`; source hypotheses one by one | maps agreeing on `M` equal, ratio `1`; `frameNorm 1 = max 1 0 = 1` | Lean = README = source | none |
| 4.3 (headline) | `n ≤ 1`; source `hbC` | one `C_i`-embedding of `D` in `Z` forces `[D : C_i] = 1`; `IsPBasis ∧ PMonomialBound a` ↔ distortion `≤ a` | true; Lean = source | none |
| 5.1 (sample) | empty family; `n = 0`; `K` algebraically closed | `u = c` gives `‖y − c‖ ≤ 1`; `G_i(0·u) = G_i(u)` forces `G_i = 0`; root of `T^(p^n) + ΣG_i(1)T^(r_i) − c` fixed | true; source `Confined` | none |
| 5.2 (sample) | `K = M` | every `z_i ∈ K`, distance `0` | true; source `approx_of_additive` | none |
| 5.4(a), (b) (sample, headline) | `g` algebraic; `H = 𝔽_p(t) ⊂ 𝔽_p(t^(1/p))`; `x` empty | `g′ = g`; `L^p(t) = 𝔽_p(t) ≠ L`; `[H′ : H′^p]·[H′ : H] = [H′ : H]·[H : H^p]` | true; Lean = source; step 1 needs only clause (f) | R01 |
| 6.2 (sample) | `C(t)`, `A = (1, X)`; perfect `K`; distortion `1` without units | `‖C(t^p)‖ = ‖t‖^p`; `‖π(C(a))‖ = ‖a‖^(1/p)`; `C_0(b^p a) = b·C_0(a)`, `‖C_0(a)‖^p ≤ ‖a‖` | (d) true for distortion `1`; source `exists_scalar_projection` | none |
| 7.1 (sample) | `e₀₁(T + T^p)`; `e₀₁(T²)`; `𝔽_p`, `n = N = 2`, `d = 0` | additive; ratio `e₀₁(2TS + S²)`; `J = 2·2·2·1 = 8`, `Λ = p⁸`; `ρ = 1`: `8p²` | true; `jetCount` as source | none |
| 7.2 (sample) | `e₀₁(T + T^p)`, `t = 1` | `dec₁ = e₀₁(T)`; `e₀₁(T^p)·e₀₁(T) = v`, `deg H = 1 ≤ p` | true; source `CoefficientGap`, `SplitsAt.split` | none |
| 7.3 (sample) | `e₀₁(T^p)` over `𝔽_p`, `m = 1`, `m = p` | `T² ∣ T^p`; identity: `E₀₁ = T^p − H₀₁`, `deg H₀₁ ≤ 1`, not divisible by `T^(p+1)`; twist `1 ≤ 4p` | true; source `exists_jet_factorization` | none |
| 7.4 (sample) | `v = 1`, `A` identity | `B` identity, `e = 1`, `deg c_B = 1 ≤ Λ` | true; source `exists_stabilizer_factor` | none |
| 8.4 (sample, headline) | `τ = C`, `c = 0` | `f = C(g)`: ratio `1`, `red 1 = 1`, `α_Ā(1) = 1` | true; source `exists_frame_factorization`; not in Lean, reason now right | none |
| 10.3 (headline) | source `CartierFrame.woundReduction` | moving ratio `(identity, C, h)`, `red(h) = v`, `y = T` | README route = source | none |
| 10.4 (sample, headline) | `τ = C`, `A` identity, `f = C(g)` | `v = 1`, `w′ = C∘w̄`, `B` identity, `deg c_B = 1 ≤ p^J` | true; source statement clause by clause | none |
| 6.1 | `(0, X + X^p)`; `(0, X + tX^p)·(1, X)` both orders | `y + y^p = T`; `T + t^pT^p ≠ T + tT^p` | true | none |
| DerivedDeRhamCohomology §0.27 (addition) | `𝔽_p(t) ⊂ 𝔽_p(t^(1/p))`; clause (f) of *p-bases of rings* | `[L : L^p] = p = [K : K^p]`, `t ∈ L^p`; (a) = (f) first sentence; (b) from `≤` by counting | true, and stated twice | R01 |
| ProfiniteCohomologyPartII §1.7 (addition) | `S = ½ℤ`, `d = 2`; `S = 2ℤ` | `¼ ∉ S`; `(gh)₀₂ = 4 + 4 + 4 = 12 ≡ 8` mod `2ℤ` | true | N01 |
| AdicSpacesPartII §R0.23 (addition) | `𝔽_p` trivial, `‖x‖ = 2`; `ℚ ⊂ ℚ_p` | `|1 ⊗ 1|_π = 4`; `|z|_π ≤ |a − a_m|_p → 0` | true | none |
| SchemeAndStackFoundations §0.32 (addition) | `e = (1⊗1 − i⊗i)/2` | `(1⊗1 − i⊗i)² = 2(1⊗1 − i⊗i)`, `e² = e` | true | none |
| TropicalAndBerkovichArithmetic §0.33 (addition) | `A = B = C = ℤ` usual | `|n|_π = 1` for `n ≠ 0`; `|2| = 2 > |2|_π` | true | none |
| DefectOfValuedFields §4.2 (addition) | `1 + p²`, `p` odd; simple root of `f` over `K` | `p² < 1 + p² < (p + 1)²`; a simple root is separable over `K` | true | none |
| `frameNorm`, `HasSeparatedBranches` (Lean) | `n = 0`; `e₀₁(c)` | empty supremum `0`, `max 1 0 = 1`; `max(1, ‖c‖)` | match README 3.1 and its supplier | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | ResolutionInPositiveCharacteristicPartIV §1.1 | its open head (34cbf87) | yes | frames over a subring, entrywise maps |
| 1.1 | ProfiniteCohomologyPartII §1.7 | this pull request | yes | `(gh)_ij − g_ij − h_ij ∈ S` for `j − i ≤ d` |
| 1.2 | ResolutionInPositiveCharacteristicPartIV §1.2 | its open head (34cbf87) | yes | frame norm; (c) `‖g‖ ≤ 1` iff integral; (d) ratio inequalities |
| 2.1 | TropicalAndBerkovichArithmetic §0.1 | main | yes | spectrum |
| 2.1 | TropicalAndBerkovichArithmetic §0.12 | main | yes | seminormed rings, separated completion |
| 2.1 | TropicalAndBerkovichArithmetic §0.13 | main | yes | nonempty when `|1| = 1` |
| 2.1 | TropicalAndBerkovichArithmetic §0.14 | main | yes | spectral maximum attained, complete nonzero ring |
| 2.1 | TropicalAndBerkovichArithmetic §0.15 | main | yes | completed residue field realises a point |
| 2.1 | PadicDifferentialEquationsAndRigidCohomology §RD.0.33 | main | yes | completion of an algebraically closed field is algebraically closed |
| 2.2 | SchemeAndStackFoundations §0.32 | this pull request | yes | idempotents lie in `S_s ⊗_K T` |
| 2.3 | AdicSpacesPartII §R0.5 | main | yes | product seminorm |
| 2.3 | AdicSpacesPartII §R0.23 | this pull request | yes | (a) projection lemma, (b) cross norm, (d) norm over complete `K` |
| 2.3 | PadicFunctionalAnalysis §2.2 | main | yes | `t`-orthogonal bases |
| 2.3 | PadicFunctionalAnalysis §2.4 | main | yes | countable type |
| 3.1 | ResolutionInPositiveCharacteristicPartIV §1.2 | its open head (34cbf87) | yes | frame norm; (c) `‖g‖ ≤ 1` iff integral; (d) ratio inequalities |
| 3.2 | ResolutionInPositiveCharacteristicPartIV §1.2 | its open head (34cbf87) | yes | frame norm; (c) `‖g‖ ≤ 1` iff integral; (d) ratio inequalities |
| 3.2 | TropicalAndBerkovichArithmetic §0.7 | main | yes | compact, no completeness asked |
| 3.2 | TropicalAndBerkovichArithmetic §0.8 | main | yes | Hausdorff |
| 3.2 | TropicalAndBerkovichArithmetic §0.9 | main | yes | pull-back of points along bounded maps |
| 3.2 | TropicalAndBerkovichArithmetic §0.11 | main | yes | one point for a normed field |
| 3.2 | TropicalAndBerkovichArithmetic §0.15 | main | yes | completed residue field realises a point |
| 3.2 | TropicalAndBerkovichArithmetic §0.15a | main | yes | isometric amalgamation of complete fields |
| 3.2 | TropicalAndBerkovichArithmetic §0.16 | main | yes | ℓ¹ pushouts, surjectivity on fibre products |
| 3.2 | TropicalAndBerkovichArithmetic §0.33 | this pull request | yes | (a)–(c) nonarchimedean pushout, its characterisation, surjectivity |
| 3.2 | PadicDifferentialEquationsAndRigidCohomology §RD.0.33 | main | yes | completion of an algebraically closed field is algebraically closed |
| 3.2 | RestrictedPowerSeries §0.1 | main | yes | restricted series in several variables |
| 3.2 | RestrictedPowerSeries §0.2 | main | yes | coefficient maps |
| 3.2 | RestrictedPowerSeries §1.1 | main | yes | Gauss norm, completeness, multiplicativity |
| 3.3 | TropicalAndBerkovichArithmetic §0.25 | main | yes | idempotents ↔ clopen sets, complete separated ring |
| 3.3 | TropicalAndBerkovichArithmetic §0.33 | this pull request | yes | (a)–(c) nonarchimedean pushout, its characterisation, surjectivity |
| 4.1 | ResolutionInPositiveCharacteristicPartIV §1.2 | its open head (34cbf87) | yes | frame norm; (c) `‖g‖ ≤ 1` iff integral; (d) ratio inequalities |
| 4.1 | ResolutionInPositiveCharacteristicPartIV §3.1 | its open head (34cbf87) | yes | distortion, orthonormal p-bases |
| 4.1 | ResolutionInPositiveCharacteristicPartIV §3.2 | its open head (34cbf87) | yes | (a) units with p-independent residues have distortion `1` |
| 4.1 | ResolutionInPositiveCharacteristicPartIV §5.1 | its open head (34cbf87) | yes | frame actions; (a) degree `N` |
| 4.1 | ResolutionInPositiveCharacteristicPartIV §5.2 | its open head (34cbf87) | yes | wound stabiliser and reduction; (c) test on polynomial paths |
| 4.1 | ResolutionInPositiveCharacteristicPartIV §5.5 | its open head (34cbf87) | yes | (b) norm gap for an orthonormal p-basis |
| 4.1 | MetricUltraproductsOfNormedRings §1.5 | its open head (bab5dad) | yes | maps induced by uniform families |
| 4.1 | MetricUltraproductsOfNormedRings §2.4 | its open head (bab5dad) | yes | diagonal, homomorphisms into reduced products |
| 4.1 | MetricUltraproductsOfNormedRings §2.5 | its open head (bab5dad) | yes | norm properties along filters |
| 4.1 | MetricUltraproductsOfNormedRings §3.1 | its open head (bab5dad) | yes | limits along an ultrafilter |
| 4.1 | MetricUltraproductsOfNormedRings §3.4 | its open head (bab5dad) | yes | fields and characteristic |
| 4.1 | MetricUltraproductsOfNormedRings §5.5 | its open head (bab5dad) | yes | (a) complete along countably incomplete filters |
| 4.1 | RestrictedPowerSeries §0.1 | main | yes | restricted series in several variables |
| 4.1 | RestrictedPowerSeries §1.1 | main | yes | Gauss norm, completeness, multiplicativity |
| 4.2 | ResolutionInPositiveCharacteristicPartIV §1.2 | its open head (34cbf87) | yes | frame norm; (c) `‖g‖ ≤ 1` iff integral; (d) ratio inequalities |
| 4.2 | ResolutionInPositiveCharacteristicPartIV §3.1 | its open head (34cbf87) | yes | distortion, orthonormal p-bases |
| 4.2 | ResolutionInPositiveCharacteristicPartIV §3.5 | its open head (34cbf87) | yes | (a)–(d) bound, uniqueness, existence over a complete target, lifts to bounded series |
| 4.2 | ResolutionInPositiveCharacteristicPartIV §5.1 | its open head (34cbf87) | yes | frame actions; (a) degree `N` |
| 4.2 | ResolutionInPositiveCharacteristicPartIV §5.2 | its open head (34cbf87) | yes | wound stabiliser and reduction; (c) test on polynomial paths |
| 4.2 | TropicalAndBerkovichArithmetic §0.33 | this pull request | yes | (a)–(c) nonarchimedean pushout, its characterisation, surjectivity |
| 4.2 | DerivedDeRhamCohomology Layer 0, *p-bases of rings* | ResolutionInPositiveCharacteristicPartII's open head (280cdfa) | yes | clause (d): unique lift into power series with prescribed values |
| 4.3 | ResolutionInPositiveCharacteristicPartIV §3.1 | its open head (34cbf87) | yes | distortion, orthonormal p-bases |
| 4.3 | ResolutionInPositiveCharacteristicPartIV §3.5 | its open head (34cbf87) | yes | (a)–(d) bound, uniqueness, existence over a complete target, lifts to bounded series |
| 4.3 | ResolutionInPositiveCharacteristicPartIV §5.1 | its open head (34cbf87) | yes | frame actions; (a) degree `N` |
| 4.3 | ResolutionInPositiveCharacteristicPartIV §5.2 | its open head (34cbf87) | yes | wound stabiliser and reduction; (c) test on polynomial paths |
| 4.3 | TropicalAndBerkovichArithmetic §0.33 | this pull request | yes | (a)–(c) nonarchimedean pushout, its characterisation, surjectivity |
| 4.3 | DerivedDeRhamCohomology Layer 0, *p-bases of rings* | ResolutionInPositiveCharacteristicPartII's open head (280cdfa) | yes | clause (d): unique lift into power series with prescribed values |
| 5.1 | ResolutionInPositiveCharacteristicPartIV §3.1 | its open head (34cbf87) | yes | distortion, orthonormal p-bases |
| 5.1 | PadicFunctionalAnalysis §1.3 | main | yes | finite-dimensional ultrametric spaces |
| 5.2 | ResolutionInPositiveCharacteristicPartIV §3.1 | its open head (34cbf87) | yes | distortion, orthonormal p-bases |
| 5.2 | ResolutionInPositiveCharacteristicPartIV §3.2 | its open head (34cbf87) | yes | (a) units with p-independent residues have distortion `1` |
| 5.2 | ResolutionInPositiveCharacteristicPartIV §5.6 | its open head (34cbf87) | yes | closure under additive roots; (b) integral ratios |
| 5.3 | ResolutionInPositiveCharacteristicPartIV §1.2 | its open head (34cbf87) | yes | frame norm; (c) `‖g‖ ≤ 1` iff integral; (d) ratio inequalities |
| 5.3 | ResolutionInPositiveCharacteristicPartIV §3.1 | its open head (34cbf87) | yes | distortion, orthonormal p-bases |
| 5.3 | AdicSpacesPartII §R0.5 | main | yes | product seminorm |
| 5.3 | AdicSpacesPartII §R0.23 | this pull request | yes | (a) projection lemma, (b) cross norm, (d) norm over complete `K` |
| 5.4 | ResolutionInPositiveCharacteristicPartIV §1.2 | its open head (34cbf87) | yes | frame norm; (c) `‖g‖ ≤ 1` iff integral; (d) ratio inequalities |
| 5.4 | ResolutionInPositiveCharacteristicPartIV §3.1 | its open head (34cbf87) | yes | distortion, orthonormal p-bases |
| 5.4 | ResolutionInPositiveCharacteristicPartIV §5.1 | its open head (34cbf87) | yes | frame actions; (a) degree `N` |
| 5.4 | ResolutionInPositiveCharacteristicPartIV §5.2 | its open head (34cbf87) | yes | wound stabiliser and reduction; (c) test on polynomial paths |
| 5.4 | ResolutionInPositiveCharacteristicPartIV §5.6 | its open head (34cbf87) | yes | closure under additive roots; (b) integral ratios |
| 5.4 | DefectOfValuedFields §4.1 | main | yes | complete of height one is henselian; Krasner, continuity of roots |
| 5.4 | DefectOfValuedFields §4.2 | this pull request | yes | closure of a separably closed subfield is separably closed |
| 5.4 | DerivedDeRhamCohomology §0.27 | this pull request | yes | (a), (b) p-rank; restates clause (f) of *p-bases of rings*: R01 |
| 5.4 | PadicDifferentialEquationsAndRigidCohomology §RD.0.33 | main | yes | completion of an algebraically closed field is algebraically closed |
| 6.1 | AdditivePolynomialsAndWoundUnipotentGroups §1.1 | main | yes | additive polynomials are p-polynomials |
| 6.1 | AdditivePolynomialsAndWoundUnipotentGroups §1.5 | main | yes | separable iff nonzero linear coefficient |
| 6.2 | ResolutionInPositiveCharacteristicPartIV §2.1 | its open head (34cbf87) | yes | `B(R)`, Tate series, `red`; (a) lifts, (b) Tate reduces to a polynomial |
| 6.2 | ResolutionInPositiveCharacteristicPartIV §3.1 | its open head (34cbf87) | yes | distortion, orthonormal p-bases |
| 7.1 | ResolutionInPositiveCharacteristicPartIV §5.1 | its open head (34cbf87) | yes | frame actions; (a) degree `N` |
| 7.1 | DerivedDeRhamCohomology §0.23 | main | yes | p-bases of fields |
| 7.3 | DerivedDeRhamCohomology §0.23 | main | yes | p-bases of fields |
| 7.4 | ResolutionInPositiveCharacteristicPartIV §5.1 | its open head (34cbf87) | yes | frame actions; (a) degree `N` |
| 8.2 | ResolutionInPositiveCharacteristicPartIV §2.1 | its open head (34cbf87) | yes | `B(R)`, Tate series, `red`; (a) lifts, (b) Tate reduces to a polynomial |
| 8.2 | ResolutionInPositiveCharacteristicPartIV §2.2 | its open head (34cbf87) | yes | motions, `dist(σ, C)`, trivial reduction |
| 8.2 | ResolutionInPositiveCharacteristicPartIV §3.1 | its open head (34cbf87) | yes | distortion, orthonormal p-bases |
| 8.3 | ResolutionInPositiveCharacteristicPartIV §2.1 | its open head (34cbf87) | yes | `B(R)`, Tate series, `red`; (a) lifts, (b) Tate reduces to a polynomial |
| 8.3 | ResolutionInPositiveCharacteristicPartIV §3.1 | its open head (34cbf87) | yes | distortion, orthonormal p-bases |
| 8.4 | ResolutionInPositiveCharacteristicPartIV §1.2 | its open head (34cbf87) | yes | frame norm; (c) `‖g‖ ≤ 1` iff integral; (d) ratio inequalities |
| 8.4 | ResolutionInPositiveCharacteristicPartIV §2.1 | its open head (34cbf87) | yes | `B(R)`, Tate series, `red`; (a) lifts, (b) Tate reduces to a polynomial |
| 8.4 | ResolutionInPositiveCharacteristicPartIV §2.2 | its open head (34cbf87) | yes | motions, `dist(σ, C)`, trivial reduction |
| 8.4 | ResolutionInPositiveCharacteristicPartIV §3.1 | its open head (34cbf87) | yes | distortion, orthonormal p-bases |
| 8.4 | ResolutionInPositiveCharacteristicPartIV §5.1 | its open head (34cbf87) | yes | frame actions; (a) degree `N` |
| 8.4 | ResolutionInPositiveCharacteristicPartIV §5.2 | its open head (34cbf87) | yes | wound stabiliser and reduction; (c) test on polynomial paths |
| 8.4 | ResolutionInPositiveCharacteristicPartIV §5.4 | its open head (34cbf87) | yes | (c) wound reduction kept when the image p-basis has distortion `1` |
| 9.1 | ResolutionInPositiveCharacteristicPartIV §2.1 | its open head (34cbf87) | yes | `B(R)`, Tate series, `red`; (a) lifts, (b) Tate reduces to a polynomial |
| 9.1 | ResolutionInPositiveCharacteristicPartIV §2.2 | its open head (34cbf87) | yes | motions, `dist(σ, C)`, trivial reduction |
| 9.1 | ResolutionInPositiveCharacteristicPartIV §3.1 | its open head (34cbf87) | yes | distortion, orthonormal p-bases |
| 9.2 | ResolutionInPositiveCharacteristicPartIV §1.2 | its open head (34cbf87) | yes | frame norm; (c) `‖g‖ ≤ 1` iff integral; (d) ratio inequalities |
| 9.2 | ResolutionInPositiveCharacteristicPartIV §2.1 | its open head (34cbf87) | yes | `B(R)`, Tate series, `red`; (a) lifts, (b) Tate reduces to a polynomial |
| 9.2 | ResolutionInPositiveCharacteristicPartIV §2.2 | its open head (34cbf87) | yes | motions, `dist(σ, C)`, trivial reduction |
| 9.2 | ResolutionInPositiveCharacteristicPartIV §3.5 | its open head (34cbf87) | yes | (a)–(d) bound, uniqueness, existence over a complete target, lifts to bounded series |
| 9.2 | ResolutionInPositiveCharacteristicPartIV §7.1 | its open head (34cbf87) | yes | defect fields, coordinate bases; (b) orthonormal p-basis of `D` |
| 9.2 | ResolutionInPositiveCharacteristicPartIV §8.1 | its open head (34cbf87) | yes | Plücker data and their frame action |
| 9.2 | ResolutionInPositiveCharacteristicPartIV §8.3 | its open head (34cbf87) | yes | Cartier data; (ii) integral coordinates in `Y` |
| 9.2 | DerivedDeRhamCohomology Layer 0, *p-bases of rings* | ResolutionInPositiveCharacteristicPartII's open head (280cdfa) | yes | clause (d): unique lift into power series with prescribed values |
| 9.3 | ResolutionInPositiveCharacteristicPartIV §2.1 | its open head (34cbf87) | yes | `B(R)`, Tate series, `red`; (a) lifts, (b) Tate reduces to a polynomial |
| 9.3 | ResolutionInPositiveCharacteristicPartIV §2.2 | its open head (34cbf87) | yes | motions, `dist(σ, C)`, trivial reduction |
| 10.1 | ResolutionInPositiveCharacteristicPartIV §1.2 | its open head (34cbf87) | yes | frame norm; (c) `‖g‖ ≤ 1` iff integral; (d) ratio inequalities |
| 10.1 | ResolutionInPositiveCharacteristicPartIV §2.1 | its open head (34cbf87) | yes | `B(R)`, Tate series, `red`; (a) lifts, (b) Tate reduces to a polynomial |
| 10.1 | ResolutionInPositiveCharacteristicPartIV §2.2 | its open head (34cbf87) | yes | motions, `dist(σ, C)`, trivial reduction |
| 10.1 | ResolutionInPositiveCharacteristicPartIV §5.1 | its open head (34cbf87) | yes | frame actions; (a) degree `N` |
| 10.1 | ResolutionInPositiveCharacteristicPartIV §7.1 | its open head (34cbf87) | yes | defect fields, coordinate bases; (b) orthonormal p-basis of `D` |
| 10.1 | ResolutionInPositiveCharacteristicPartIV §7.3 | its open head (34cbf87) | yes | strict bound: Tate values and `c < 1` for a twisted map |
| 10.1 | ResolutionInPositiveCharacteristicPartIV §8.1 | its open head (34cbf87) | yes | Plücker data and their frame action |
| 10.1 | ResolutionInPositiveCharacteristicPartIV §8.3 | its open head (34cbf87) | yes | Cartier data; (ii) integral coordinates in `Y` |
| 10.2 | ResolutionInPositiveCharacteristicPartIV §1.3 | its open head (34cbf87) | yes | reduction of frames; every residue frame lifts to an integral one |
| 10.2 | ResolutionInPositiveCharacteristicPartIV §2.1 | its open head (34cbf87) | yes | `B(R)`, Tate series, `red`; (a) lifts, (b) Tate reduces to a polynomial |
| 10.3 | ResolutionInPositiveCharacteristicPartIV §2.1 | its open head (34cbf87) | yes | `B(R)`, Tate series, `red`; (a) lifts, (b) Tate reduces to a polynomial |
| 10.3 | ResolutionInPositiveCharacteristicPartIV §5.2 | its open head (34cbf87) | yes | wound stabiliser and reduction; (c) test on polynomial paths |
| 10.3 | ResolutionInPositiveCharacteristicPartIV §8.1 | its open head (34cbf87) | yes | Plücker data and their frame action |
| 10.3 | ResolutionInPositiveCharacteristicPartIV §8.3 | its open head (34cbf87) | yes | Cartier data; (ii) integral coordinates in `Y` |
| 10.4 | ResolutionInPositiveCharacteristicPartIV §1.2 | its open head (34cbf87) | yes | frame norm; (c) `‖g‖ ≤ 1` iff integral; (d) ratio inequalities |
| 10.4 | ResolutionInPositiveCharacteristicPartIV §2.1 | its open head (34cbf87) | yes | `B(R)`, Tate series, `red`; (a) lifts, (b) Tate reduces to a polynomial |
| 10.4 | ResolutionInPositiveCharacteristicPartIV §2.2 | its open head (34cbf87) | yes | motions, `dist(σ, C)`, trivial reduction |
| 10.4 | ResolutionInPositiveCharacteristicPartIV §3.2 | its open head (34cbf87) | yes | (a) units with p-independent residues have distortion `1` |
| 10.4 | ResolutionInPositiveCharacteristicPartIV §3.4 | its open head (34cbf87) | yes | residues of an orthonormal p-basis; p-basis of the residue field |
| 10.4 | ResolutionInPositiveCharacteristicPartIV §7.1 | its open head (34cbf87) | yes | defect fields, coordinate bases; (b) orthonormal p-basis of `D` |
| 10.4 | ResolutionInPositiveCharacteristicPartIV §8.1 | its open head (34cbf87) | yes | Plücker data and their frame action |
| 10.4 | ResolutionInPositiveCharacteristicPartIV §8.3 | its open head (34cbf87) | yes | Cartier data; (ii) integral coordinates in `Y` |
| DefectOfValuedFields §4.2 (addition) | LocalFieldsRamificationPartII §4.1 | main | yes | Krasner's lemma and continuity of roots |
| TropicalAndBerkovichArithmetic §0.33 (addition) | AdicSpacesPartII §R0.5 | main | yes | product seminorm |

- Downstream use: 4.3 (ResolutionInPositiveCharacteristicPartVII, the first of its five statements), 9 clauses: `Z` → Mathlib `IsAlgClosed`, `CharP`, `CompleteSpace`; `H ⊆ C_i ⊆ D` complete → Mathlib `Subfield`, `IsComplete`; radii, residue field → Tau Ceti `Subring.unitClosedBall`, `TauCeti.unitBallIdeal`; `D/C_i` → Mathlib `FiniteDimensional`, `Algebra.IsSeparable`; `z`, `b` → ResolutionInPositiveCharacteristicPartIV §3.1, DerivedDeRhamCohomology §0.23; wound reduction → ResolutionInPositiveCharacteristicPartIV §§5.1, 5.2; gap → 3.1; conclusion → Mathlib `StrictAnti`. Stated in Lean.
- Downstream use: 5.4 (ResolutionInPositiveCharacteristicPartVII, cited as §5.4(a) and §5.4(b)), 8 clauses: `D` → Tau Ceti `TauCeti.SphericallyCompleteSpace`; `M`, `f` → Mathlib; `b`, `x` → DerivedDeRhamCohomology §0.23, ResolutionInPositiveCharacteristicPartIV §3.1; `H` → Mathlib `Subfield.closure`; `U`, `y`, `g` → ResolutionInPositiveCharacteristicPartIV §§5.1, 5.2; conclusion → ResolutionInPositiveCharacteristicPartIV §1.2, Mathlib `IsAlgebraic`. Stated in Lean.
- Downstream use: 10.4 (ResolutionInPositiveCharacteristicPartVII, cited as §10.4 clauses (b), (c), with `Λ` of §7.1), 8 clauses: defect field, `(X; D)`, `Π` → ResolutionInPositiveCharacteristicPartIV §§7.1, 8.1, 8.3; `τ` → ResolutionInPositiveCharacteristicPartIV §§2.1, 2.2; `A`, `T_A`, `P_Ā`, `red` → 6.1, 6.2; translation ratio, formal additive homomorphism, `Λ` → 7.1; conclusion → ResolutionInPositiveCharacteristicPartIV §2.2, 6.2. Not statable (no carrier for Cartier data); the docstring's reason holds.
- Source locators: the 15 sampled targets read at their declarations in OAI26lib at commit 25d68c0 (UT/Superdiagonal, NA/Tensor/Idempotent, AR/BranchDistance, AR/FrameRatios, AR/AlgebraicFrames, FR/Confinement, FR/AdditiveApproximation, AS/Integral, AS/Reduction, AS/Projection, AR/Decimation, AR/JetCancellation, AR/PolynomialFactors, AR/FrameFactorization, AR/FrameRatioCriterion); no locator is flagged unverified in the README.
- Library: `TauCeti.IsPBasis.finrank_fieldRange_frobenius` opened at the pin (`TauCeti/FieldTheory/Frobenius/PBasis.lean`); no declaration of the pinned Tau Ceti states the p-rank of a finite extension. The pins and the Lean statements are those of the previous head, where the other 47 cited names were checked.
- Cross-roadmap citations: 132 resolved (table above): 80 at ResolutionInPositiveCharacteristicPartIV's open head, 6 at MetricUltraproductsOfNormedRings', 3 at ResolutionInPositiveCharacteristicPartII's, the rest on main or in this pull request.
- Lean: `Suggested.lean` elaborates with `sorry` the only warning (four theorems). Its declarations are unchanged since the previous head, only the module docstring changed; the signatures were compared with the README again (no lost binder), and none of the four theorems is a one-tactic statement by reading. No padding.
- Automatic checks: every check passed. Dependency check: `depcheck: 151 roadmaps, 784 edges, 0 problem(s)`. Section check: `sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ResolutionInPositiveCharacteristicPartIV (#9179 at 34cbf87); MetricUltraproductsOfNormedRings (#7675 at bab5dad)` / `sections: 0 finding(s) against 8afd7be9a1db (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`. No supplier gap. The diff outside the roadmap folder and the six supplier folders is empty, and each supplier folder changes only `README.md`.
- Filed text: 16 sections compared (§§1–16 of board issue 40830, with its conventions and "Why it matters"); departures: R01 (the citation of §7(ii) for the p-rank). 6.2(d) with distortion `1`, and the citation of clause (d) for §§4, 5 and 13, follow the filed text or go beyond it truthfully.
- Overlap check: read ResolutionInPositiveCharacteristicPartIV, ResolutionInPositiveCharacteristicPartVII, MetricUltraproductsOfNormedRings, ResolutionInPositiveCharacteristicPartIII, ResolutionInPositiveCharacteristicPartII, CompactOperators; shared: the p-rank in finite and algebraic extensions, added to DerivedDeRhamCohomology Layer 0 by this pull request and by ResolutionInPositiveCharacteristicPartII's (owner: ResolutionInPositiveCharacteristicPartII, earlier in the merge order; R01). Nothing else is shared.
- `metadata.toml`: `math.AG`, `core = true`, right for a core area. The description agrees with the head, except for what R01 changes.

Source independence: 19 passages compared with 1 source (the 15 sampled statements and the docstrings of `PerturbationBound`, `IsProjection`, `SeparatedBranches` and `CartierFrame.woundReduction` in OAI26lib), none shared beyond terms of art; largest share OAI26lib, all locators but the three Stacks tags of the References; contents compared with OAI26lib's folder layout: independent (Layer 2 draws on three folders, Layer 5 on two, and the *Needs:* lines force 2 → 3 → 4 → 5 → 8 and 6 → 7 → 8, 9 → 10).

Research link: 4.3, 5.4, 8.4, 10.3 and 10.4 are inputs, in OpenAI's formal library (2026), to the routes to the emptiness of defect fields and the potent-arc theorem behind its log resolution statement in characteristic `p`, the named input for finiteness of Ш over global function fields. Rests on the README's Summary and the OAI26lib files I read. No refereed source states them.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets published mathematics, personal mathematics and importance for OAI26lib (openai/math, lean/OAI, unrefereed), the only source of the headlines. Field: mathematics (valued fields and frames in characteristic `p`). No cited author or owner matches CBirkbeck. Lowest rung: Tau Ceti's unitriangular group, p-bases and product seminorm.

## Not verifiable

- The section that pull request #4629 adds as AdicSpacesPartII §R0.23: its head was not among those I could read, so the collision is taken from the description and its subject was not compared.
- The Stacks tags cited for the SchemeAndStackFoundations addition were not opened again this round; the addition is unchanged since the head at which they were read.

## Source issues

- none

## For the human reviewers

- Licence: the four theorems of `Suggested.lean` carry the names, and in Tau Ceti's carriers the statements, of public theorems of openai/math (`lean/OAI/AlgebraicGeometry/Resolution/Arcs/FrameRatios.lean`, `AlgebraicFrames.lean`). The README records that repository as Apache-2.0.
