# Review of SurfaceGroupCharacterVarieties (pull request #3797 at 0262e22)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 625 changed lines since `d1266a8`. Every identity, Check and Lean statement of the new Layer 0 was recomputed (random points over a large prime field, the worked examples by hand, the characteristic-2 claim of §0.5 by a rank computation over `𝔽_{2^16}`), and none is false. Changes are needed in the supply plan, not the mathematics: Layer 0 takes TanglesLongKnotsAndSatellites, which is not on main and takes Layer 0 as its own supplier, as a supplier (R01), and it names its own supplier NonabelianLevelStructures as a consumer, which that roadmap is not (R02). There are eight small corrections and three format notes, none blocking, and nothing is left for a human to decide.

## R01 (P1) — Layer 0 and TanglesLongKnotsAndSatellites are each other's suppliers, and a roadmap on main names a supplier that is not on main

Neither pull request can merge first. This revision's supplier list waits on TanglesLongKnotsAndSatellites, and that roadmap's §6.4 waits on this revision's §§0.1, 0.4 and 0.7. A roadmap already on main may also take suppliers only from main or the pinned libraries.

How I know: the supplier subsection "From TauCetiRoadmap.TanglesLongKnotsAndSatellites (open PR 3779)" (README line 2645) consumes its §6.2, "used in §0.7 only to identify the matrix `w` with `ρ(w₄)`". At the head of that roadmap's pull request, the *Needs:* line of §6.4 and its subsection "From SurfaceGroupCharacterVarieties (Layer 0 from the extension, open PR 3797)" cite §§0.1, 0.4 and 0.7 of this revision. That roadmap is neither on main nor in the merge order. The automatic dependency check did not catch this edge.

The edge is not needed. §0.7 already writes the word `w₄ = (a b⁻¹)² (a⁻¹ b)²` in full (line 473), and the three identities are matrix identities in `u` and `v`. The smallest change is to delete the subsection at line 2645. Then turn the reference to §6.2 in §0.7 into a remark that this is the word TanglesLongKnotsAndSatellites §6.2 calls `w₄`, with the knot groups staying with that roadmap; Downstream consumers already records that roadmap as a consumer. With that, the pull request's "Depends on" entry lapses.

## R02 (P2) — Layer 0 names NonabelianLevelStructures, one of its own suppliers, as a consumer of §§0.1, 0.2 and 0.5, which that roadmap is not

Read as a plan, the text sets up a cycle. NonabelianLevelStructures comes before this roadmap in the merge order and supplies the uniqueness in §0.5 and the coordinates of §7.5. The text also states as fact a use that the other roadmap does not make.

The claim appears in six places:
- §0.5, line 392: "existence is owned here, and is what NonabelianLevelStructures §5.1's proof route … consumes";
- the NonabelianLevelStructures supplier subsection, line 2642: "§0.5 supplies the existence of the trace polynomials that §5.1's proof route uses";
- Downstream consumers, line 2184;
- Layer 0's introduction, line 224;
- Layer 0's Dependencies, line 517;
- the overview, line 68.

On main, the *Needs:* line of NonabelianLevelStructures §5.1 lists a LanglandsParameterStacks gap, LanglandsParameterStacks §2.1, Tau Ceti and Mathlib, but not this roadmap. Its §5.2 derives the moves from `tr(AB) + tr(AB⁻¹) = tr A · tr B` itself, and no file of that roadmap mentions this one.

Its `integral_trace_coordinates` already yields the existence in item 1. Over every ring and compatibly with base change, the image of `integralTraceMap` is the ring of invariant functions, and the trace of a word is such a function. The smallest change is to delete the consumer claim in those six places. §0.5 can then say that existence is proved here by the Cayley–Hamilton reduction, that it also follows from NonabelianLevelStructures §5.1, and that uniqueness comes from §5.1.

## C01 — Three Layer 0 statements in `Suggested.lean` close with one `simp` call, so as headline targets they ask an implementer for nothing

Each of the following closes in one call:
- `coe_add_coe_inv` (line 100), by `simp [Matrix.SpecialLinearGroup.coe_inv]`;
- `trSL_inv` (line 106), by `simp [trSL, Matrix.SpecialLinearGroup.coe_inv, Matrix.trace_sub, mul_two]`;
- `trSL_mul_add_trSL_inv_mul` (line 110), by `simp [trSL, Matrix.SpecialLinearGroup.coe_inv, sub_mul, Matrix.trace_sub, Matrix.trace_smul]`.

They close because Tau Ceti's `Matrix.adjugate_fin_two_eq_trace_smul_one_sub` is a `simp` lemma. The module docstring nevertheless lists them among the headline theorems. The smallest repair would be to mark the three as sanity checks in their docstrings and take them out of the headline list. The README keeps them as the statements of §0.1.

## C02 — The proved `example` at the end of Layer 0 tests no declaration of the file

The `example` at `Suggested.lean` line 257 checks an equation between three explicit integer matrices by `decide`. It mentions neither `trSL` nor `doubleTwist_mul_sub_mul`, so it tests nothing about the statements and repeats the first Check of §0.7. The README already holds that Check, so the `example` could simply be left to it. If a test of the statement's shape is wanted, it could be written as an instance of `doubleTwist_mul_sub_mul` at the two elements of `SL(2, ℤ)`.

## C03 — Neither source cited for §0.4's Chebyshev formula states it at the cited place

In §0.4 (line 338), Goldman2009 has only `tr(ξ²) = tr(ξ)² − 2` (equation (2.1.1)) and Cayley–Hamilton, with no formula for `ξⁿ`. MacasiebPetersenVanLuijk2011 §2.2 has no Chebyshev polynomials. The recursion `Mʲ = f_j(t) M − f_{j−1}(t) I`, with `f_j = S_{j−1}` in Mathlib's normalization, is equation (10) in the proof of Proposition 3.7, with the `f_j` defined in Definition 3.1 (§3). The repair is to cite MacasiebPetersenVanLuijk2011, Definition 3.1 and equation (10), and to keep Goldman2009 only for `n = 2` or drop it here.

## C04 — The new sources are cited "as a whole", so a reader cannot find the identities in them

Fricke1896, FrickeKlein1897, Vogt1889, Horowitz1972, Magnus1980, Goldman2009 and DomokosKuzminZubkov2002 are all cited without locators. Goldman2009, a 74-page chapter, has the facts at definite places:
- §0.1: §2.2, equations (2.2.3)–(2.2.5) and Theorem 2.2.1;
- §0.2's commutator trace: equation (2.2.8);
- §0.3: §5.1, the Sum and Product Relations (5.1.1)–(5.1.2);
- §0.5 item 1: Theorem A of the introduction, with the reduction in §2.2;
- the four-matrix identity behind item 3: §5.7.

Each of the other works would take a theorem or section number at the claim.

## C05 — The characteristic-2 Check of §0.1 shows exactly the reduction it says does not happen

The third Check of §0.1 (line 255) uses the reductions mod 2 of `[[1,1],[0,1]]` and `[[1,0],[1,1]]`. There `tr A · tr B = 0`, so the identity does reduce to `tr(AB) = tr(A⁻¹B)` (both are `1`). A pair with odd traces makes the intended point. For example, `A = B = [[1,1],[1,0]]` over `𝔽₂` has `tr(AB) = 1`, `tr(A⁻¹B) = tr 1 = 0` and `tr A · tr B = 1`.

## C06 — The second Check of §0.3 reads as if `t'` were not a polynomial in the seven traces

The Check at line 319 says "the seven traces … do not determine `t'` by a polynomial formula except as the other root". By the sum relation, however, `t' = x v + y w + z u − x y z − t` (`6 = 13 − 7` in the Check). What `7 ≠ 6` shows is that the six traces `x, …, w` do not determine `t`. Saying that, and then that with `t` adjoined the product relation cuts out the hypersurface in `𝔸⁷`, would make the Check say what it means.

## C07 — The description says NonabelianLevelStructures cites Layer 0 as a supplier

The sentence "is cited as a supplier by NonabelianLevelStructures §§5.1–5.2" is false: no file of that roadmap on main cites this one (R02). Accurate wording would be "is cited as a supplier by the GeometricTopologyPartII and TanglesLongKnotsAndSatellites roadmaps and by the SchurWeyl revision; it cites NonabelianLevelStructures §5.1 for the uniqueness of two-generator trace polynomials."

## C08 — The README cites SchurWeyl sections that only another open revision defines, and the description does not name it

Downstream consumers (line 2189) cites SchurWeyl §10.7, and Scope and ownership (line 2368) cites SchurWeyl §§10.3–10.8. SchurWeyl on main has no §10; the sections exist only at the head of the SchurWeyl revision #3794. If this revision merges first, the citations dangle on main. The fix is either to name #3794 in the description as a revision that merges first, or to cite SchurWeyl without section numbers until it does.

## N01 — The README cites roadmaps by pull-request number in 21 places, including a supplier heading

Examples are "(open PR 3779)", "(open PR 3784)" and "(extension in open PR 3794)", in lines 60, 225, 2186, 2369 and the heading at line 2645. House style is to cite by roadmap name and section only.

## N02 — "`tr A² + tr B²`" in the Tau Ceti supplier contract reads as `tr(A²)`

At line 2445, writing `(tr A)² + (tr B)² + tr(AB)²`, as Layer 0 does elsewhere, removes the reading under which the stated identity is wrong.

## N03 — Untouched text: README §1.3, line 593, still gives the locator "LandesmanLitt2024, §1.1, Definition 1.1.1 and the paragraph after it"

The previous review's note was repaired in the docstring of `exists_outAction_iff_commute` ("the remark after it") but not here. The same wording would do.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result | Change |
|---|---|---|---|---|
| Conventions: commutator and Chebyshev witnesses | `A=[[1,1],[0,1]]`, `B=[[1,0],[1,1]]`; `tr A = 3` | both commutators have trace `κ(2,2,3)=3`; `A²=3A−1`; `U₁(3)=6`, `U₁(3/2)=3`; Mathlib `S₋₂=−1`, `S₋₃=−X` | holds | none |
| §0.1 `coe_add_coe_inv`, `trSL_inv`, `trSL_mul_add_trSL_inv_mul`, `tr(A²B)` | 200 random triples in `SL₂(𝔽_p)`, `p=1000003`; Check pair | all hold at every point; `AB` trace `3`; `A⁻¹B=[[0,−1],[1,1]]`, `1=4−3`; `A²B=[[3,2],[1,1]]`, `4=6−2` | holds; three close by one `simp` | C01 |
| §0.1 `trace_inv_GL` | `diag(2,1)`, `[[2,1],[0,3]]` over `ℚ` | `tr G⁻¹ = 3/2 = 3/det G`; `5/6 = 5/6` | holds | none |
| §0.1 Check over `𝔽₂` | its pair mod 2; `A=B=[[1,1],[1,0]]` | `tr AB, tr A⁻¹B, tr A tr B = 1, 1, 0`; second pair `1, 0, 1` | true, illustrates nothing | C05 |
| §0.2 `trSL_inv_mul_inv_mul_mul`, Vieta, determinant form (sampled) | 200 random pairs; Check pair; upper-triangular pair | `A⁻¹B⁻¹AB` and `ABA⁻¹B⁻¹` both give `κ`; `AB−BA=diag(1,−1)`, `3=2−(−1)`; `κ(x,y,xy−z)` expands to `κ(x,y,z)` | holds; Goldman2009 (2.2.8) | C04 |
| §0.3 sum and product relations | 200 random triples; Check triple `(A,B,AB)` | `13=8+8+9−12`; `42=58−12−24−24+48−4`; `C=1` gives `(T−u)²` | holds; Goldman2009 (5.1.1)–(5.1.2) | none |
| §0.3 second Check | its triple | `t' = 13 − 7 = 6`, a polynomial in the seven traces | wording unclear | C06 |
| §0.4 `coe_zpow_eq_chebyshevS`, `trSL_zpow_eq_chebyshevC` | random `A`, `n=−4,…,6`; `D=[[2,1],[1,1]]`; parabolic; order 3 over `𝔽₂` | `D³=[[13,8],[8,5]]`, `D⁻¹=[[1,−1],[−1,2]]`, `tr Dⁿ=2,3,7,18,47,123`; `[[1,n],[0,1]]`; `C₃(1)=−2=0` | holds | none |
| `trSL_zpow_eq_two_mul_chebyshevT` | `x=3`, `n=2`; `C_eq_two_mul_T_comp_half_mul_X` read at the pin | `2T₂(3/2)=2(9/2−1)=7=C₂(3)` | holds | none |
| §0.4 citations | Goldman2009 §§2.1–2.2; MPvL §2.2, §3 | Goldman has only `tr ξ² = tr(ξ)² − 2`; recursion is MPvL (10), `f_j=S_{j−1}` | locator wrong | C03 |
| §0.5 item 1 `existsUnique_tracePolynomial_two` | `γ₁⁻¹γ₂`, `γ₁²γ₂`, commutator, `γ₁ⁿ` at Check pair | `1, 4, 3, 2`; uniqueness is NonabelianLevelStructures §5.1's injectivity | holds | R02 |
| §0.5 items 2–3 `exists_tracePolynomial`, `exists_two_pow_mul_tracePolynomial_three` | random 4-tuples over `𝔽_p`; Goldman2009 §5.7 identity | `tr ABCD` lies in span of 69 parity-`(1,1,1,1)` monomials (rank `66=66`); corrected identity holds at 50 points | holds, `k=1` at `n=4` | none |
| §0.5 characteristic-2 Check | 269 random 4-tuples over `𝔽_{2^16}`; all tuples over `𝔽₂`, `𝔽₄` | rank `65` against `66`: not in span of degree-≤3 monomials; no separating tuples over `𝔽₂`, `𝔽₄` | holds as stated (degree ≤ 3) | none |
| §0.6 `trace_conjLinear`, `exists_trace_conjLinear_sl` | 100 random `A ∈ GL₂(𝔽_p)`; `[[2,1],[0,3]]`; `−1`; unipotent over `𝔽₂` | `tr A·tr A⁻¹`; `tr²/det − 1`; `19/6`; `3`; coefficients on `e, f, h` are `1,1,1`, trace `1` | holds | none |
| `exists_squaredTrace_PGL` | `G=[[2,1],[0,3]]`, `2G` | `τ = 25/6 = 100/24`; `tr² = 25 ≠ 100` | holds | none |
| §0.7 `trSL_doubleTwist`, `doubleTwist_mul_sub_mul` | 300 random equal-trace pairs; both Checks; unequal traces | `w=[[−23,−32],[64,89]]`, `s=66`, `q=−23`; `s=−34`, `q=25`; `[[5,4],[10,5]]` not a multiple of `[[1,0],[2,1]]` | holds; `tr u = tr v` needed | none |
| `doubleTwist_zpow_mul_sub_mul` | random pairs, `n=−3,…,4`; `n=−1` | scalar `s−q=89`; `w⁻¹u − v w⁻¹ = [[0,89],[178,0]] = 89(u−v)` | holds | none |
| §0.7 identification with `w₄` | `ρ(a)=v`, `ρ(b)=u` | `ρ((ab⁻¹)²(a⁻¹b)²)=(vu⁻¹)²(v⁻¹u)²`; `ρ(a)wⁿ−wⁿρ(b)` equals scalar times `ρ(a)−ρ(b)` | holds without a supplier | R01 |
| Supplier edge to TanglesLongKnotsAndSatellites | README line 2645; that roadmap's §6.4 *Needs:* and supplier list | each cites the other; not on main, not in merge order | cycle | R01 |
| NonabelianLevelStructures as consumer | its §§5.1–5.2 *Needs:* on main; merge order | no citation of this roadmap; it is line 315, this roadmap 316 | false claim, planned cycle | R02 |
| §7.5 (sampled), changed sentence | Check pair; Sikora2012 Example 48 (line 844) | `tr A⁻¹B = 4 − 3 = 1`; `SL(2,ℂ)`-character variety of `F₂` is `ℂ³` there | holds | none |

- Source locators checked against the text: Goldman2009 (arXiv v1) at Theorem A, §2.1 (2.1.1), §2.2 (2.2.3)–(2.2.5), (2.2.8), §5.1 (5.1.1)–(5.1.2), §5.7; MacasiebPetersenVanLuijk2011 (arXiv v1) at §2.2, (4)–(5), Definition 3.1, Proposition 3.7 (10), Proposition 3.8; Sikora2012 Example 48.
- Library declarations opened at the pin: Tau Ceti `Matrix.adjugate_fin_two_eq_trace_smul_one_sub` (`simp`), `Matrix.sq_eq_trace_smul_sub_det_smul_one_fin_two`, `Matrix.pow_add_two_fin_two`, `Matrix.SpecialLinearGroup.trace_commutatorElement_fin_two`, `…_sub_two_fin_two`; Mathlib `Polynomial.Chebyshev` (`S`, `induct`, `S_add_two`, `S_neg_two`, `S_neg`, `C_eq_S_sub_X_mul_S`, `C_comp_two_mul_X`, `S_comp_two_mul_X`, `C_eq_two_mul_T_comp_half_mul_X`, `S_eq_U_comp_half_mul_X`, `S_eval_two`, `C_eval_two`, `U_real_cos`, `S_two_mul_real_cos`, `C_two_mul_real_cos`), `Matrix.ProjGenLinGroup` and `.mk`, `Matrix.GeneralLinearGroup.center_eq_range_scalar`, `Matrix.GeneralLinearGroup.det`, `LieAlgebra.SpecialLinear.sl` (the kernel of the trace), `Matrix.trace_kronecker`, `Matrix.traceLinearMap`, `Matrix.SpecialLinearGroup.coe_inv`, `Matrix.adjugate_fin_two`. No library or roadmap declaration duplicates a Layer 0 target, apart from the three `simp` consequences of C01.
- Cross-roadmap citations resolved: NonabelianLevelStructures §§5.1, 5.2 (main); TanglesLongKnotsAndSatellites §§6.2, 6.4 and its supplier list (head of its pull request); GeometricTopologyPartII §§2.1, 2.2, 2.3, 7.2 (head of its pull request; §2.1's `𝔸⁷` Check, the irreducibility test, even trace functions and the `(I_a, I_{ab⁻¹})` curve agree with Layer 0); SchurWeyl §§10.3–10.8 (head of #3794 only).
- Earlier findings: C01 of the previous review is repaired ("`PMod_{0,2}` is trivial: … Hence `Mod_{0,2}` has two elements", §2.2 Check); N01 is partly repaired (`Suggested.lean` line 282 now says "the remark after it", README line 593 does not, N03).
- Record: all seven layers of the merge-base README are kept with their ids and titles; Layer 0 is a new id; no heading is removed; the 14 deleted lines are rewordings of the overview, the build guide, §7.5's *Needs:*, Layer 7's Dependencies and Downstream consumers.
- Automatic checks: the pull-request-number hits are real (N01). The dependency check printed `depcheck: 22 roadmaps, 106 edges, 0 problem(s)`, with no UPWARD or CYCLE line, but it does not see the mutual citation of R01, which I verified by reading both texts. No file outside the folder changed.
- Elaboration: `lake env lean` on `Suggested.lean` gives 32 warnings, all ``declaration uses `sorry` `` (13 earlier and 19 new theorems); the `decide` example checks. The elaborated types of the 22 new declarations were compared with the README (`R`, `[CommRing R]`, `[Invertible (2 : R)]`, `tr u = tr v` present; the polynomial statements quantify over `S : Type`). The one-tactic probe closes 3 of the 19 new theorems (C01). `trSL_inv_mul_inv_mul_mul`, `trace_inv_GL` and `exists_squaredTrace_PGL` resist (`simpa`, `simp`, `exact?`).
- Layer 0's identities were checked at random points over `𝔽_{1000003}`: §§0.1–0.4 at 200 triples with `n` from `−4` to `6`, §0.6 at 100 matrices, and §0.7 at 300 pairs with `n` from `−3` to `4`. The rank tests of §0.5 were run in odd characteristic as a control.

Overlap check: read MappingClassGroupsAndCanonicalRepresentations, TeichmullerGeometry, MordellLawrenceVenkatesh, NonabelianLevelStructures (main), and SurfaceBundlesAndMappingClassGroupsOfSpheres, GeometricTopologyPartII, TanglesLongKnotsAndSatellites and SchurWeyl at the head of #3794 (open). The `SL₂` trace identities of Layer 0 are owned here only; GeometricTopologyPartII, TanglesLongKnotsAndSatellites and SchurWeyl cite them. The integral rank-two trace coordinates are NonabelianLevelStructures §5.1's, and Layer 0 cites them. Riley's normal form and the knot groups belong to TanglesLongKnotsAndSatellites, and Layer 0 does not restate them. Nothing else is shared, and none of the fourteen open checkouts in scope mentions these objects.

Source independence: changed passages only. 8 passages were compared with 3 sources (Goldman2009, MacasiebPetersenVanLuijk2011, Sikora2012), and none is shared beyond formulas and standard phrases (longest run 6 words, the "two roots of the monic quadratic" of §0.3 against Goldman2009 §5.1). The largest share of the new locators is Goldman2009's, 5 of 20. Contents were compared with Goldman2009 (§§2.1–5.7): independent. Layer 0's subsections map onto no run of its sections, and it has no counterpart of §§0.4, 0.6 or 0.7.

Research link: Layer 0 is the `SL₂` trace calculus of Vogt 1889, Fricke 1896 and Horowitz 1972, used by Goldman 2009 for trace coordinates on Fricke spaces. §0.7 is the coordinate-free form of the recursion in Macasieb–Petersen–van Luijk 2011, Propositions 3.7–3.8, on double-twist character varieties. Layers 5–7 are as accepted before. This rests on the README and on Goldman2009 and MPvL2011 as read.

## Not verifiable

- Fricke1896, FrickeKlein1897, Vogt1889, Horowitz1972, Magnus1980, DomokosKuzminZubkov2002: cited as a whole and not in the roadmap's source manifest; not fetched, since this review edits no manifest. The characteristic-2 consequence attributed to DomokosKuzminZubkov2002 was checked by computation instead.
- Riley1984, Theorem 1 (Quart. J. Math., behind a paywall; not in the manifest).

Automatic checks set aside as false positives: the two TeX-syntax hits on README line 352 (first Check of §0.4). `S_{−2}` and `S_{−3}` there lie inside the code span `D⁻¹ = …`. The scanner reads line by line, so it pairs the backtick that closes the span opened on line 351 with the one that opens `D⁻¹ = …`.

## Source issues

- **Misprint** in Goldman2009 at §5.7, p. 76 (arXiv v1): the source says the identity for `2 t₁₂₃₄` contains the term `t₁₃ t₂ t₂₄`; it should be `t₁₃ t₂₄` (the printed term has even degree in the second matrix, and the corrected identity holds at random points); affects nothing.

## For the human reviewers

- none
