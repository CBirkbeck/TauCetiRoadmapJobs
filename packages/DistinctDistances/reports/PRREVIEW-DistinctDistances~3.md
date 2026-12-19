# Review of DistinctDistances (pull request #7280 at dea87c1)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 6 changed lines since `7bd4391`. Accepted, with no findings. The three rewritten lines of the supplier contracts replace proposed names with statements in words, because PolynomialPartitioningAndIncidences and LinesOnSurfacesInThreeSpace no longer have those names. Each statement matches §2.4 of the first and §§1.2 and 2.1 of the second at this head, and §§2.3 and 3.4, which use them, still hold with their locators. There is one small correction to the description. Two small corrections and one format note concern untouched text and are for a separate pull request. None blocks, and nothing is left for a human to decide.

## C01 — The description says this folder changes in two lines and lost two names, but the head changes three lines and replaces three names from two roadmaps.

A reader of the description underestimates what changed in the contracts. It says "`DistinctDistances` changes in two lines: a repair in a neighbouring roadmap had removed two names that it still cited". The diff rewrites lines 618, 625 and 626 of the README. It drops `line_card_signClass_le` (PolynomialPartitioningAndIncidences §2.4) and `plane_subset_zeroLocus_iff_dvd` and `isCritical_or_isFlat_of_three_lines` (LinesOnSurfacesInThreeSpace §§1.2 and 2.1). All three were proposed names in those two READMEs at 6876234, the head of #7221 that was reviewed before it merged. Neither README has them on `main`.

The sentence would read: "`DistinctDistances` changes in three lines of its supplier contracts: repairs of PolynomialPartitioningAndIncidences and LinesOnSurfacesInThreeSpace had removed three names that it still cited, and each is replaced by the statement it stood for."

## C02 — Untouched text: README, Exact supplier contracts, "From PolynomialMethodInCombinatorics" (lines 632–633), says 3.1 is implemented by a Tau Ceti declaration that is only the dimension count it uses.

An implementer of §3.2 who looks for the polynomial of degree at most `4 √L` is sent to the wrong declaration. The line says 3.1 and 3.3 are "both implemented by the Tau Ceti declarations above", which are `TauCeti.finrank_restrictTotalDegree` and `MvPolynomial.aeval_C_add_C_mul_X_eq_zero_of_eval_eq_zero`. At the pin, PolynomialMethodInCombinatorics 3.1 itself is `Finset.exists_ne_zero_totalDegree_le_eval_eq_zero` (`TauCeti/RingTheory/MvPolynomial/VanishingOnFinset.lean`). It says that fewer than `(b + n choose n)` points of `Kⁿ` are common zeros of a nonzero polynomial of total degree at most `b`. Its 3.3 is `MvPolynomial.eval_eq_zero_of_eval_eq_zero_on_line` (`LineRestriction.lean`). Naming these two in that line, under "From Tau Ceti" and on the *Needs:* line of §3.2 (lines 360–364) would point the reader to the theorems used.

## C03 — Untouched text: README, Scope and ownership (lines 579–580), lists incidence bounds for points and lines in ℝ³ as not treated, but §3.1 states one.

A reader checking ownership gets two answers. `incidences_lines_le` in §3.1 (line 294) bounds `incidences S 𝔏` for points and lines of `ℝ³` by `C (#S^(2/3) L^(2/3) + #S + L)`. Line 554 says this roadmap owns incidences of lines in `ℝ³` by projection, and PolynomialPartitioningAndIncidences hands it "incidences of points and lines in ℝ³". The excluded object is presumably the refined bound with at most `B` lines in any plane (Guth, lecture of 2 November 2012, Theorem 0.1), whose rich-point form is §3.4. If so, the sentence would name that bound instead.

## N01 — Untouched text: README §§1.1, 2.2, 2.3 and 3.1 put six proposed names in code font that `Suggested.lean` does not declare.

The names are `distinctDistances_eq_empty_iff`, `distinctDistances_mono`, `distinctDistances_image_isometry` (lines 66–69 and 528), `esLine_injective` (197), `esLine_skew` (228) and `richPoints_anti` (300). Write them as proposed names in prose, or declare them.

## Verified sound

| statement | instances tried | values computed (roadmap / check) | result | change |
|---|---|---|---|---|
| Contract line 618: PolynomialPartitioningAndIncidences §2.4, line meets ≤ 1 + ∑ deg f_j classes | J = 0; f = (x₁−1, x₁−2) on the x₁-axis; f = (x₁²+1) | 1 ≤ 1; classes (−,−), (+,−), (+,+): 3 = 1 + 2, attained; 1 ≤ 3 | matches §2.4 at head | none |
| Contract line 625: LinesOnSurfacesInThreeSpace §1.2, plane `Z(L) ⊆ Z(P)` iff `L ∣ P` | L = x₃ with P = x₃(x₁−1), x₁²+x₃², 0; over 𝔽_q, P = x₁^q − x₁ + x₃ | contained and divides; not contained, x₃ ∤ P; both hold; 𝔽_q: contained yet x₃ ∤ P | holds over infinite K (ℝ here) | none |
| Contract line 626: LinesOnSurfacesInThreeSpace §2.1, point on three lines of `Z(P)` is critical or flat | x₁²+x₂²−x₃² at 0; x₁x₂−x₃ at 0; x₁x₂x₃ at (1,1,0) | ∇ = 0, critical; two lines only, II = 2v₁v₂ ≠ 0; ∇ = (0,0,1), II on v₃ = 0 is 0, flat | holds | none |
| 1.1 Erdős bound | unit square; regular pentagon; N = 2 | 4 − 2 = 2 ≤ 8; 5 − 2 = 3 ≤ 2·2² = 8; 0 ≤ 2 | holds | none |
| 1.2 `(N² − N)² ≤ #D · #Q` | unit square; N = 0 | n₁ = 8, n_√2 = 4, #Q = 80, 144 ≤ 160; 0 ≤ 0; ℕ-subtraction safe since N ≤ N² | holds | none |
| 1.3 grid bound | n = 2, 3 | n = 3: squared distances 1, 2, 4, 5, 8, so 5 ≤ 9C/√(log 9) = 6.07C; n = 2: 2 ≤ 3.40C | consistent for C ≥ 0.83 | none |
| 2.1 motions and quadruples | P = {0, 1} | #Q = 4; identity and z ↦ 1 − z, count 2 each; ∑ (2k − 2)·#richMotions = 2·2 = 4 | holds | none |
| 2.2 coordinates, `card_distanceQuadruples_le` | a = i about 1; P = {0, 1} | t = i(a+1)/(a−1) = 1; (1+i)/(1−i) = i; 0 ↦ 1 − i; #Q = 4 ≤ 8 + 2·#P₂ = 10, P₂ = {(1/2, 0)} | holds | none |
| 2.3 planes and quadrics (affected) | p = 0, f = x²+y²−t²−1; X = (1,0,0) | V₀·∇f = 2t f, so g = 0; top part 2t f₂ has degree 3; V₀(X) = (0,1,1); 2N + 4(N−2) = 6N − 8 | holds with LinesOnSurfacesInThreeSpace §§1.2, 1.3, 2.1 as now described | none |
| 3.1 rich points by projection | L concurrent lines, 2 ≤ k ≤ L | #P_k = 1 ≤ C(L²/k³ + L/k), with L/k ≥ 1 | holds for C ≥ 1 | none |
| 3.2 degree reduction | regulus x₁x₂ = x₃ with 2m lines, A = m; L = 1; constants | degree 2 = L/A; D = 3 ≤ 4, 5·6 = 30 > 6; p < 0.36; D₁ ≤ 60L/A < A/2; 60 + 17.8 ≤ 80 | holds | none |
| 3.3 two and three lines | regulus 2m lines; {1..m}³ with 3m² axis lines | m² ≤ K₀·2m·2m; without quadric clause K₀√(2m)·2m ≪ m²; m³ ≤ 6K₀m³, B = 2m ≥ √(3m²) | holds; quadric hypothesis needed | none |
| 3.4 k lines (affected) | {1..m}³, k = 3, B = 2m; L concurrent lines, k = L | L^(3/2)/9 ≈ 0.58m³, LB/27 ≈ 0.22m³ against m³; 1 ≤ C; d + 1 ≤ 2D as D ≥ 18 | holds; matches Guth–Katz Thm 4.5 | none |
| 4.1 `#Q ≤ C N³ log N` | route with B = 6N, L = N² | √L = N ≤ 6N; #P₂ ≤ 6K₀N³; N³k⁻³, N²k⁻¹ ≤ N³k⁻² for k ≤ N; ∑_{k=3}^{N} 1/k ≤ log N | holds | none |
| 4.2 Guth–Katz | N = 2; route | 1 ≥ 2c/log 2 for c ≤ 0.347; N² − N ≥ N²/2 for N ≥ 2, so c = 1/(4C) | holds | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Supplier contracts, line 618 | PolynomialPartitioningAndIncidences §2.4 | yes, at this head | yes: a line not in the zero set of the product meets at most 1 + ∑ deg f_j sign classes | stated in ℝⁿ, used for n = 3 |
| Supplier contracts, line 625 | LinesOnSurfacesInThreeSpace §1.1 | yes | yes: restriction to a line and lines in zero sets | entry unchanged |
| Supplier contracts, line 625 | LinesOnSurfacesInThreeSpace §1.2 | yes | yes: its first statement, over any infinite field | removed name absent on main |
| Supplier contracts, line 626 | LinesOnSurfacesInThreeSpace §1.3 | yes | yes: `dvd_of_lines_subset` | entry unchanged |
| Supplier contracts, line 626 | LinesOnSurfacesInThreeSpace §2.1 | yes | yes: its last statement, in characteristic zero | removed name absent on main |
| §2.3 *Needs:* (line 265) | LinesOnSurfacesInThreeSpace §§1.1, 1.2, 1.3, 2.1 | yes | yes: 1.3 for f irreducible of degree 2 and 5 > 2·2 lines; 1.2 for the tangent plane; 2.1 for three families | |
| §3.4 *Needs:* (line 472) | PolynomialPartitioningAndIncidences §2.2 | yes | yes: n = 3 gives ∑ deg ≤ 18·2^(J/3) and #S/2^J points per class | |
| §3.4 *Needs:* (line 472) | PolynomialPartitioningAndIncidences §2.4 | yes | yes: sign classes met; at most d zeros on a line is stated there as a non-target, realised in Tau Ceti | §2.4 changed by this pull request; still covers the use |
| §3.4 *Needs:* (line 472) | LinesOnSurfacesInThreeSpace §5.2 | yes | yes: ≤ 5d² exceptional lines and cases 1–2; with ≤ d²/2 lines in two planes, #𝓔 ≤ 6D² | |

- Source locators checked against the text: 9. These are Guth–Katz (arXiv v3) Proposition 2.8 (p. 9), Lemma 2.9 (pp. 9–10), Theorem 4.5 (p. 21), Theorem 4.6 (p. 22), Proposition 4.7 (pp. 22–23), Lemma 4.12 (p. 26) and Proposition 4.22 (p. 30); Guth, lecture of 5 October 2012, Lemma 8; and lecture of 2 November 2012, Theorem 0.1 and Claims 1–3. The other ten sampled targets lie in untouched, unaffected text and are covered by the table only.
- Library declarations opened at the pin: `MvPolynomial.aeval_C_add_C_mul_X_eq_zero_of_eval_eq_zero` and `MvPolynomial.eval_eq_zero_of_eval_eq_zero_on_line` (`TauCeti/RingTheory/MvPolynomial/LineRestriction.lean`, 235 and 245), `Finset.exists_ne_zero_totalDegree_le_eval_eq_zero` (`VanishingOnFinset.lean`, 72) and `TauCeti.finrank_restrictTotalDegree` (`Finrank.lean`, 141).
- Cross-roadmap citations resolved: 14 (PolynomialPartitioningAndIncidences §§2.2, 2.4, 3.1–3.3; LinesOnSurfacesInThreeSpace §§1.1–1.3, 2.1, 5.2, 5.3; PolynomialMethodInCombinatorics §§3.1, 3.3; AnalyticNumberTheoryPartI §3.13), at this head. All four suppliers are on main. The three removed names are in the two supplier READMEs at 6876234 and absent at the merge commit 760a151.
- Record: the README at `7bd4391` and at this head has the same four layers, headings and items, and no id is removed, renumbered or retitled. `metadata.toml` reads `math.CO` with `core = true`.
- Dependency check: `depcheck: 50 roadmaps, 172 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 7bd439154ab7 (CYCLE, UNRESOLVED and HELD block)`.
- Gate: the six undeclared code-font names in untouched text (N01), plus the note on the bare `import Mathlib`, which gets no remark. No other failure in the folder.
- Elaboration: `Suggested.lean`, unchanged since main, elaborates with 15 `sorry` warnings and nothing else. `#check` of every declaration shows no lost binder, and the file has no `variable`.
- Venues: Crossref DOI records give Annals of Mathematics 2015, pp. 155–190 (DOI `annals.2015.181.1.2`), and Combinatorics, Probability and Computing 20(4), 2011, pp. 571–608.

Overlap check: read LinesOnSurfacesInThreeSpace, PolynomialPartitioningAndIncidences, PolynomialMethodInCombinatorics and IncidenceGeometryAndTheCrossingLemma. Lines in one zero set (the Bézout bound for lines, critical and flat points, exceptional lines) belong to LinesOnSurfacesInThreeSpace. Partitioning, sign classes, planar incidences and rich points belong to PolynomialPartitioningAndIncidences. Polynomials vanishing on finite sets and along lines belong to PolynomialMethodInCombinatorics, realised in Tau Ceti. The crossing lemma belongs to IncidenceGeometryAndTheCrossingLemma. Incidences in ℝ³, degree reduction and Elekes–Sharir belong to DistinctDistances, and all four agree. No open pull request changes this roadmap.

Source independence: changed passages only. 3 passages compared with 4 sources (Guth–Katz arXiv v3; Guth's lectures on the Bezout theorem, on incidences of lines in space, and of 2 November 2012); they share only the standard term "critical or flat". Largest share Guth–Katz, 18 of 26 locators. Contents not compared, because the change adds, removes and reorders no layer.

Research link: Layers 2–4 are the Elekes–Sharir reduction (Elekes–Sharir 2011) and the incidence theorems for lines in ℝ³ (Guth–Katz 2015, Theorems 2.10 and 4.5), by which Guth and Katz prove the N/log N bound for Erdős's distinct distances problem; this rests on the README summary and Guth–Katz §§2–4.

Scope: mainstream mathematics — the headline targets are stated in Guth–Katz, Ann. of Math. 181 (2015) 155–190, and Elekes–Sharir, Combin. Probab. Comput. 20 (2011) 571–608, both confirmed from their Crossref DOI records; the change adds no target or source, and no cited author is the pull request's author.

## Not verifiable

- none

Automatic checks set aside as false positives: the check that a pull request changes no file outside the reviewed roadmap's folder (so that the review of that folder covers every change the pull request makes), run by hand on this head, counts the 19 changed files of the other fourteen folders of this pull request as changes outside the folder, although the pull request names those folders as its own.

## Source issues

- **Error** in Guth–Katz (arXiv:1011.4105v3) at the proof of Lemma 2.9, p. 9: the source says `V · ∇f` has degree 2 because `f` has degree 2; it should be degree at most 3, with top part `2z·f₂`, since `V` has quadratic entries, so five lines do not give Bézout directly; affects the proof.

## For the human reviewers

- none
