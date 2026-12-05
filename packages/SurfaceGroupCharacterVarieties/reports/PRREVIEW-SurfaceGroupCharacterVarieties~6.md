# Review of SurfaceGroupCharacterVarieties (pull request #3797 at c5ac7ef)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 598 changed lines since `d1266a8`. Both findings of the previous review are repaired (Layer 0 no longer takes TanglesLongKnotsAndSatellites as a supplier and no longer names NonabelianLevelStructures as a consumer), and so are its eight small corrections and two of its three format notes. Every identity, Check and Lean statement of Layer 0 was recomputed, each locator into Goldman2009, Vogt1889 and MacasiebPetersenVanLuijk2011 was read at its place, and nothing is false: the folder is accepted, with three small corrections and one format note, none blocking. One point of scope (§0.7 treats the word `w₄` only) is left to the human reviewers.

## C01 — §0.7 states for the single word `w₄` two identities that hold, with the same proof, for every `w_k`

A reader who needs `J(k, 2n)` for `k ≠ 4` finds the coordinate-free identity only at `k = 4` and must redo it, although the source cited for the first item, MacasiebPetersenVanLuijk2011, Lemma 3.6, is stated for every integer `k`.

With `Φ`, `Ψ` as in Definitions 3.1–3.2 of that paper (`f_j = S_{j−1}`), `W_k = (v u⁻¹)ᵐ (v⁻¹ u)ᵐ` for `k = 2m` and `(v u⁻¹)ᵐ v u (v⁻¹ u)ᵐ` for `k = 2m + 1`, and `tr u = tr v = c`, `t = tr(u v⁻¹)`, I checked at 100 random pairs in `SL₂(𝔽_p)`, `p = 1000003`, for every `k` from `−7` to `7`:

- `tr W_k = 2 + Φ_{−k}(t) Ψ_k(t) (c² − 2 − t)`;
- `v W_k − W_k u = (1 − Φ_{−k}(t) Φ_{k−1}(t) (c² − 2 − t)) (v − u)`.

Both hold in all 1500 cases; at `k = 4` they are the two items of §0.7 (`Φ_{−4} = −t`, `Ψ_4 = t(t − 2)`, `Φ_3 = t − 1`). The section would lose nothing by stating the two items for every `k`, with the present closed forms as the case `k = 4` and the present Checks kept; the third item then holds for `W_k` unchanged.

## C02 — The description's `depends-on` block lists the three consumers of Layer 0 as suppliers that merge first

The block says "suppliers still open; they merge first" for GeometricTopologyPartII, SchurWeyl and TanglesLongKnotsAndSatellites. The prose above it says the opposite ("which cite it as a supplier and so merge after this pull request"), and the prose is right: at this head the README takes none of the three as a supplier (its supplier contracts name only roadmaps on main), and each of the three cites Layer 0 in its own supplier list. As it stands the block makes the four pull requests wait on each other. It should be empty.

## C03 — The sources cited for §0.5 items 1 and 2 prove them over `ℂ` with complex coefficients, not over `ℤ` for every ring

Items 1 and 2 (README lines 383–390) assert a polynomial with integer coefficients valid over every commutative ring. Goldman2009, Theorem A and §2.2, gives `f_w ∈ ℂ[x, y, z]` for `SL(2, ℂ)` (the text before equation (2.2.6)), and §5.7 says only that the trace polynomial of a word can be written in the traces of the ordered products, again over `ℂ`. The integral statement is true and is what the proof sketch establishes, since every reduction step is an identity of §§0.1, 0.3 and 0.4 with integer coefficients. One clause would say so: the cited places give the complex case, and the integral form over every ring is the reduction of the sketch.

## N01 — Untouched text: `README.md` §1.3, line 599, still gives the locator "Definition 1.1.1 and the paragraph after it"

Line 1075 and the docstring of `exists_outAction_iff_commute` say "the remark after it"; the same wording would do here.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result | Change |
|---|---|---|---|---|
| Conventions: commutator and Chebyshev witnesses | `A=[[1,1],[0,1]]`, `B=[[1,0],[1,1]]`; `tr A=3` | `κ(2,2,3)=3` for both commutators; `S₋₂=−1`, `S₋₃=−X` from the recurrence; `U₁(3)=6`, `U₁(3/2)=3` | holds | none |
| §0.1 identities, `tr(A²B)` | 300 random triples in `SL₂(𝔽_p)`, `p=1000003`; Check pair | `AB=[[2,1],[1,1]]`, `A⁻¹B=[[0,−1],[1,1]]`, `1=4−3`; `A²B=[[3,2],[1,1]]`, `4=6−2` | holds | none |
| §0.1 Check over `𝔽₂` (was C05) | `A=B=[[1,1],[1,0]]` | `tr A²=1`, `tr A⁻¹B=tr 1=0`, `tr A·tr B=1`; `1+0=1` | holds, now tests the claim | none |
| `trace_inv_GL` | `diag(2,1)`; `[[2,1],[0,3]]` | `3/2=3/2`; `5/6=5/6` | holds | none |
| §0.2 `trSL_inv_mul_inv_mul_mul`, Vieta, determinant form | 300 random pairs; Check pair | both sides equal at every point; `AB−BA=diag(1,−1)`, `3=2−(−1)`; `(xy−z)²−xy(xy−z)=z²−xyz` | holds; Goldman2009 (2.2.8) | none |
| §0.3 sum and product (`trSL_mul_mul_add…`, `trSL_mul_mul_mul…`) | 300 random triples; Check triple; `C=1` | `(u,v,w)=(3,4,4)`, `t=7`, `t'=6`; `13=13`; `42=42`; `C=1`: `2u`, `u²` | holds; Goldman2009 (5.1.1)–(5.1.2), Vogt1889 n° 1 (1), n° 3 (11) | none |
| §0.3 second Check (was C06) | transposed triple | `AᵀBᵀCᵀ=[[3,2],[4,3]]`, trace `6=t'≠7` | holds | none |
| §0.3 proof sketch | polarization at `B+C` | `BC+CB=tr C·B+tr B·C+(tr BC−tr B tr C)·1`; trace with `A`: `zu+yw+xv−xyz` | holds | none |
| §0.4 `coe_zpow_eq_chebyshevS`, `trSL_zpow_eq_chebyshevC` | random `A`, `n=−6,…,6`; `D=[[2,1],[1,1]]` | `D³=[[13,8],[8,5]]`, `D⁻¹=[[1,−1],[−1,2]]`, traces `7,18,47,123`, `tr D⁻²=7`; `U₂(3)=35`, `U₂(3/2)=8=S₂(3)` | holds | none |
| `trSL_zpow_eq_two_mul_chebyshevT` | `x=3`, `n=2` | `2T₂(3/2)=2(9/2−1)=7=C₂(3)` | holds | none |
| §0.4 citations (was C03) | MPvL Definition 3.1, equation (10); Vogt1889 n° 1 (3) | `f₀=0=S₋₁`, `f₁=1=S₀`; (10) is `Mʲ=f_j M−f_{j−1}` for all `j∈ℤ` | locators right | none |
| §0.5 item 1 `existsUnique_tracePolynomial_two` (sampled) | `γ₁⁻¹γ₂`, `γ₁²γ₂`, commutator, `γ₁ⁿ` at the Check pair | `xy−z=1`, `xz−y=4`, `κ=3`, `C_n(2)=2` | holds; sources give `ℂ` only | C03 |
| §0.5 items 2–3 `exists_tracePolynomial`, `exists_two_pow_mul_tracePolynomial_three` | four-matrix identity at 100 random 4-tuples over `𝔽_p` | corrected identity for `2 tr ABCD` holds at 100 of 100; as printed at 0 of 100 | holds, `k=1` at `n=4` | none |
| §0.5 characteristic-2 Check | 109 random 4-tuples over `𝔽_{2^16}`; control over `𝔽_p` | 69 odd-multidegree monomials of degree ≤ 3: rank `65` against `66` with `tr ABCD` adjoined; over `𝔽_p` `66=66` | holds (also at degree ≤ 4: `416` against `417`) | none |
| §0.6 `trace_conjLinear`, `exists_trace_conjLinear_sl`, `exists_squaredTrace_PGL` | `G=[[2,1],[0,3]]`, `2G`, `−1`, unipotent over `𝔽₂` | `tr G⁻¹=5/6`, `τ=25/6=100/24`, `19/6`; `3=4−1`; `0−1=1` | holds | none |
| §0.7 `trSL_doubleTwist`, `doubleTwist_mul_sub_mul` (sampled) | 300 random equal-trace pairs; three Check pairs | `w=[[−23,−32],[64,89]]`, `s=66`, `q=−23`; `w=[[−17,−6],[−48,−17]]`, `q=25`; unequal traces `[[5,4],[10,5]]` | holds; `tr u=tr v` needed | none |
| `doubleTwist_zpow_mul_sub_mul` | random pairs, `n=−5,…,5`; `n=−1` | `s−q=89`, `w⁻¹=[[89,32],[−64,−23]]` | holds | none |
| §0.7 against MPvL Lemma 3.6, Proposition 3.7 | `k=4`; `k=−7,…,7` | `Φ₋₄Ψ₄(y−r)+2=2+r²(r−2)(r+2−c²)`; `F_{4,1}=1−r(r−1)(r+2−c²)=q`; general `k` holds at 1500 points | holds; `k=4` only | C01 |
| Supplier edge to TanglesLongKnotsAndSatellites (was R01) | supplier contracts of the README; §0.7 | no `From` subsection for it; §0.7 only names the word "which is the word TanglesLongKnotsAndSatellites §6.2 calls `w₄`" | repaired | none |
| NonabelianLevelStructures as consumer (was R02) | the six places of the previous review | §0.5: "Existence is proved here by the reduction below; it also follows from §5.1"; contracts: "The injectivity in §5.1 gives the uniqueness" | repaired | none |
| §7.5 changed sentence and *Needs:* | Check pair | `tr A⁻¹B=4−3=1`; §§0.1, 0.2 added to *Needs:* | holds | none |

- Source locators checked against the text: Goldman2009 (arXiv v1) Theorem A, (2.1.1), (2.2.1)–(2.2.5), Theorem 2.2.1, (2.2.6), (2.2.8), (5.1.1)–(5.1.2), §5.7; Vogt1889 n° 1 formulas (1)–(3), n° 2, n° 3 equation (11), n° 4; MacasiebPetersenVanLuijk2011 (arXiv v1) §2.2, Proposition 2.2, (4)–(5), Definitions 3.1–3.2, Lemma 3.6, Proposition 3.7 with (9)–(10), Proposition 3.8.
- Library declarations opened at the pin: Tau Ceti `Matrix.adjugate_fin_two_eq_trace_smul_one_sub` (over a commutative ring, `simp`), `Matrix.sq_eq_trace_smul_sub_det_smul_one_fin_two`, `Matrix.pow_add_two_fin_two`, `Matrix.exists_pow_eq_smul_sub_smul_one_fin_two` (existence only, `n : ℕ`; no match for §0.4), `Matrix.SpecialLinearGroup.trace_commutatorElement_fin_two`, `…_sub_two_fin_two`; Mathlib `Polynomial.Chebyshev.induct`, `S_add_two`, `S_neg_two`, `C_eq_S_sub_X_mul_S`, `C_comp_two_mul_X`, `S_comp_two_mul_X`, `C_eq_two_mul_T_comp_half_mul_X`, `S_eq_U_comp_half_mul_X`, `S_eval_two`, `C_eval_two`, `U_real_cos`, `S_two_mul_real_cos`, `C_two_mul_real_cos`, `Matrix.SpecialLinearGroup.coe_inv`, `Matrix.adjugate_fin_two`, `Matrix.mul_adjugate`, `Matrix.trace_mul_comm`, `Matrix.trace_kronecker`, `Matrix.traceLinearMap`, `Matrix.ProjGenLinGroup`, `Matrix.GeneralLinearGroup.center_eq_range_scalar`, `LieAlgebra.SpecialLinear.sl`. No library declaration duplicates a Layer 0 target.
- Cross-roadmap citations resolved: NonabelianLevelStructures §§5.1 (`integralTraceMap`, `integral_trace_coordinates`), 5.2 (main); GeometricTopologyPartII §§2.1, 2.2, 2.3, 7.2 and Layer 7, and TanglesLongKnotsAndSatellites §§6.1–6.4 with item 5 of §6.4 (heads of their pull requests; both cite Layer 0 as a supplier, neither is a supplier here); SchurWeyl (the Fricke presentation exists only at the head of its open revision, which the description names; the README cites no section of it).
- Earlier remarks: R01, R02 repaired (rows above). C01 repaired (the three `simp` consequences are gone from `Suggested.lean` and its docstring says they are not restated); C02 repaired (no `example`); C03–C06 repaired (rows above; locators added in §§0.1–0.5); C07, C08 repaired in the description and by citing SchurWeyl without section numbers; N01 repaired (no pull-request number in the README); N02 repaired (`(tr A)² + (tr B)² + (tr AB)²`); N03 not repaired, untouched text (N01 here).
- Record: all seven layers of the merge-base README keep their ids and titles; Layer 0 is a new id; no heading and no Lean declaration is removed; the 16 deleted lines are rewordings of the overview, the build guide, §7.5 and its *Needs:*, Layer 7's Dependencies, Downstream consumers and three closing lines of Scope and the contracts. No file outside the folder changed.
- Automatic checks: all passed. The dependency check printed `depcheck: 51 roadmaps, 231 edges, 0 problem(s)`, with no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `Suggested.lean` gives 29 warnings, all ``declaration uses `sorry` ``, and no error. The elaborated types of the 19 new declarations were compared with the README (`R`, `[CommRing R]`, `[Invertible (2 : R)]`, `tr u = tr v` present; the polynomial statements quantify over `S : Type`). The one-tactic probe (`simp`, `simp` with the unfolding lemmas, `rfl`, `exact?`) closes none of the 16 new theorems.
- Headline theorems of Layer 0: the three-generator relation, the Chebyshev formulas, the three trace-polynomial theorems, the adjoint and squared traces, and the three double-twist identities are all stated; the Fricke identity and the `SL₂` Cayley–Hamilton identities are Tau Ceti's and named in the module docstring as not restated. Downstream use: `ρ(a) ρ(w₄)ⁿ − ρ(w₄)ⁿ ρ(b) = (S_{n−1}(s) q − S_{n−2}(s)) (ρ(a) − ρ(b))`, 4 clauses: `SL₂(R)` → Mathlib; `tr u = tr v` → hypothesis `h`; `S` → Mathlib `Polynomial.Chebyshev.S`; the identity → `doubleTwist_zpow_mul_sub_mul`.

Overlap check: read MappingClassGroupsAndCanonicalRepresentations, TeichmullerGeometry, MordellLawrenceVenkatesh and NonabelianLevelStructures (main), and GeometricTopologyPartII, TanglesLongKnotsAndSatellites and SchurWeyl (open heads). The `SL₂` trace identities of Layer 0 are owned here only, and the three open roadmaps cite them. The integral rank-two trace coordinates are NonabelianLevelStructures §5.1's, cited here. Riley's normal form, criterion, polynomial and the knot groups are TanglesLongKnotsAndSatellites §§6.1–6.4's, and the character curves GeometricTopologyPartII's; Layer 0 restates none. Nothing else is shared.

Source independence: changed passages only. 9 passages compared with 3 sources (Goldman2009, Vogt1889, MacasiebPetersenVanLuijk2011), none shared beyond formulas (longest run 3 words, "the monic quadratic" of §0.3 against Goldman2009 §5.1); largest share Goldman2009, 8 of 17 new locators; contents compared with Goldman2009 (§§1–5.7): independent, §§0.1–0.2 use its §2.2, §0.3 its §5.1, §0.5 its Theorem A and §5.7, and §§0.4, 0.6, 0.7 have no counterpart.

Research link: Layer 0 is the `SL₂` trace calculus of Vogt 1889 and Fricke, surveyed by Goldman 2009 for trace coordinates on Fricke spaces; §0.7 is the `k = 4` case, coordinate-free, of Macasieb–Petersen–van Luijk 2011, Lemma 3.6 and Proposition 3.7, on character varieties of double twist knots. Rests on the README and on the three sources as read.

## Not verifiable

- The attributions "Fricke–Vogt" and "Horowitz" in the overview and in §0.5 carry no locator of their own; Horowitz's paper is not among the roadmap's sources and was not read. The statements they label were checked by computation and against Goldman2009 and Vogt1889.

## Source issues

- **Misprint** in Goldman2009 at §5.7, the displayed identity for `2 t₁₂₃₄`, p. 77 (arXiv v1): the source says the identity contains the term `t₁₃ t₂ t₂₄`; it should be `t₁₃ t₂₄` (the corrected identity holds at 100 random points, the printed one at none); affects nothing.

## For the human reviewers

- **Scope.** §0.7 (`README.md` lines 468–512) states the double-twist identities for the word `w₄` only, naming `J(4, 2n)` as its use; the cited Lemma 3.6 of MacasiebPetersenVanLuijk2011 covers every `k`, and the general identities hold numerically (C01). Whether generality requires them is yours to decide.
