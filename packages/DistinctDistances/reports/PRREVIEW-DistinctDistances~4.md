# Review of DistinctDistances (pull request #7280 at 70d7067)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 6 changed lines since `7bd4391`. Accepted, with no findings. The folder is the same as at the head the previous review read, and so are PolynomialPartitioningAndIncidences and LinesOnSurfacesInThreeSpace, whose §2.4 and §§1.2 and 2.1 the three rewritten contract lines describe in words; each description was read again against those sections at this head, and §§2.3 and 3.4, which use them, against Guth–Katz. One small correction to the description is still open. Two small corrections and one format note concern untouched text and are for a separate pull request. None blocks, and nothing is left for a human to decide.

The previous review had no finding. Of its remarks, C01 (the description) is not repaired: the sentence is unchanged. C02, C03 and N01 lie in untouched text and stand as they were.

## C01 — The description says this folder changes in two lines and lost two names, but the head changes three lines and replaces three names from two roadmaps.

A reader of the description underestimates what changed in the contracts. It says "`DistinctDistances` changes in two lines: a repair in a neighbouring roadmap had removed two names that it still cited". The diff rewrites lines 618, 625 and 626 of the README. It drops `line_card_signClass_le` (PolynomialPartitioningAndIncidences §2.4) and `plane_subset_zeroLocus_iff_dvd` and `isCritical_or_isFlat_of_three_lines` (LinesOnSurfacesInThreeSpace §§1.2 and 2.1); none of the three occurs in either supplier folder at this head.

The sentence would read: "`DistinctDistances` changes in three lines of its supplier contracts: repairs of PolynomialPartitioningAndIncidences and LinesOnSurfacesInThreeSpace had removed three names that it still cited, and each is replaced by the statement it stood for."

## C02 — Untouched text: README, Exact supplier contracts, "From PolynomialMethodInCombinatorics" (lines 632–633), says 3.1 is implemented by a Tau Ceti declaration that is only the dimension count it uses.

An implementer of §3.2 who looks for the polynomial of low degree vanishing on a finite set is sent to the wrong declaration. The line says 3.1 and 3.3 are "both implemented by the Tau Ceti declarations above", which are `TauCeti.finrank_restrictTotalDegree` and `MvPolynomial.aeval_C_add_C_mul_X_eq_zero_of_eval_eq_zero`. At the pin, PolynomialMethodInCombinatorics 3.1 itself is `Finset.exists_ne_zero_totalDegree_le_eval_eq_zero` (`TauCeti/RingTheory/MvPolynomial/VanishingOnFinset.lean`), and its 3.3 is `MvPolynomial.eval_eq_zero_of_eval_eq_zero_on_line` (`TauCeti/RingTheory/MvPolynomial/LineRestriction.lean`). Naming these two under "From Tau Ceti" would point the reader to the theorems used.

## C03 — Untouched text: README, Scope and ownership (lines 579–580), lists incidence bounds for points and lines in ℝ³ as not treated, but §3.1 states one.

A reader checking ownership gets two answers. `incidences_lines_le` in §3.1 (line 294) bounds `incidences S 𝔏` for points and lines of `ℝ³` by `C (#S^(2/3) L^(2/3) + #S + L)`; line 554 says this roadmap owns incidences of lines in `ℝ³` by projection, and PolynomialPartitioningAndIncidences hands it "incidences of points and lines in ℝ³". The excluded object is presumably the refined incidence bound with at most `B` lines in any plane, whose rich-point form is §3.4. If so, the sentence would name that bound instead.

## N01 — Untouched text: README §§1.1, 2.2, 2.3 and 3.1 put six proposed names in code font that `Suggested.lean` does not declare.

The names are `distinctDistances_eq_empty_iff`, `distinctDistances_mono`, `distinctDistances_image_isometry` (lines 66–69 and 528), `esLine_injective` (197), `esLine_skew` (228) and `richPoints_anti` (300). Write them as proposed names in prose, or declare them.

## Verified sound

| statement | instances tried | values computed (roadmap / check) | result | change |
|---|---|---|---|---|
| Contract line 618: PolynomialPartitioningAndIncidences §2.4, line meets ≤ 1 + ∑ deg f_j classes | J = 0; f = (x₁−1, x₁−2) on the x₁-axis; f = (x₁²+1) | 1 ≤ 1; classes (−,−), (+,−), (+,+): 3 = 1 + 2, attained; 1 ≤ 3 | matches §2.4 at head | none |
| Contract line 625: LinesOnSurfacesInThreeSpace §1.2, plane `Z(L) ⊆ Z(P)` iff `L ∣ P` | L = x₃ with P = x₃(x₁−1), x₁²+x₃², 0 | contained and divides; restriction x₁² ≠ 0, x₃ ∤ P; both hold | matches §1.2, first item (infinite K, ℝ here) | none |
| Contract line 626: LinesOnSurfacesInThreeSpace §2.1, point on three lines of `Z(P)` is critical or flat | x₁²+x₂²−x₃² at 0; x₁x₂−x₃ at 0; x₁x₂x₃ at (1,1,0) | ∇ = 0, critical; two lines only, II = 2v₁v₂ ≠ 0; ∇ = (0,0,1), H restricted to v₃ = 0 is 0, flat | matches §2.1, last item | none |
| 2.3 planes and quadrics (affected) | count of lines in a quadric | 2N + 4(N − 2) = 6N − 8 ≤ 6N, as Guth–Katz p. 9; V of degree ≤ 2, ∇f of degree ≤ 1, so V·∇f of degree ≤ 3, not 2 | holds with §§1.2, 1.3, 2.1 as now described | none |
| 3.4 k lines (affected) | L concurrent lines, k = L, B ≤ L | #S = 1 ≤ C (L^(−1/2) + B L⁻² + 1) | holds; statement is Guth–Katz Theorem 4.5 | none |
| 1.2 `(N² − N)² ≤ #D · #Q` | unit square | ordered pairs: 8 at distance 1, 4 at √2; #Q = 64 + 16 = 80; 144 ≤ 2 · 80 = 160 | holds | none |
| 4.1 with 4.2, Guth–Katz | N = 2; route | 1 ≥ 2c/log 2 for c ≤ 0.347; N² − N ≥ N²/2 for N ≥ 2 gives #D ≥ N/(4C log N) | holds | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Supplier contracts, line 618 | PolynomialPartitioningAndIncidences §2.4 | yes, at this head | yes: a line not in the zero set of the product meets at most 1 + ∑ deg f_j sign classes | stated in ℝⁿ, used for n = 3 |
| Supplier contracts, line 625 | LinesOnSurfacesInThreeSpace §1.1 | yes | yes: restriction to a line | entry unchanged |
| Supplier contracts, line 625 | LinesOnSurfacesInThreeSpace §1.2 | yes | yes: its first item | |
| Supplier contracts, line 626 | LinesOnSurfacesInThreeSpace §1.3 | yes | yes: `dvd_of_lines_subset`, declared in its Lean file | entry unchanged |
| Supplier contracts, line 626 | LinesOnSurfacesInThreeSpace §2.1 | yes | yes: its last item | |
| §2.3 *Needs:* (line 265) | LinesOnSurfacesInThreeSpace §§1.1, 1.2, 1.3, 2.1 | yes | yes | |
| §3.4 *Needs:* (line 472) | PolynomialPartitioningAndIncidences §§2.2, 2.4 | yes | yes: `exists_partitioning_polynomials_finset` and the sign-class bound | |
| §3.4 *Needs:* (line 472) | LinesOnSurfacesInThreeSpace §5.2 | yes | yes: `exists_exceptional_lines_triple`, declared in its Lean file | |

- Source locators checked against the text in this round: 4, in Guth–Katz (arXiv:1011.4105v3): Proposition 2.8 and Lemma 2.9 (p. 9), Theorem 4.5 (p. 21), Lemma 4.12 (p. 26). The sampled targets outside the changed and affected text were not read again; the previous review's record of them stands for an unchanged folder.
- Library declarations opened at the pin: `TauCeti.finrank_restrictTotalDegree` (`TauCeti/RingTheory/MvPolynomial/Finrank.lean`), `MvPolynomial.aeval_C_add_C_mul_X_eq_zero_of_eval_eq_zero` and `MvPolynomial.eval_eq_zero_of_eval_eq_zero_on_line` (`LineRestriction.lean`), `Finset.exists_ne_zero_totalDegree_le_eval_eq_zero` (`VanishingOnFinset.lean`).
- Cross-roadmap citations resolved at this head: 9 (the rows above). The folder, and the folders of both suppliers, are identical to those at dea87c1, the head the previous review read; `main` has not changed them since the merge base either.
- Record: the README at `7bd4391` and at this head has the same four layers and headings; no id is removed, renumbered or retitled. `metadata.toml` reads `math.CO` with `core = true`.
- Dependency check: `depcheck: 52 roadmaps, 176 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 7bd439154ab7 (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration: `Suggested.lean`, unchanged since main, elaborates with 15 `sorry` warnings and nothing else. The automatic checks report only the six undeclared code-font names (N01) and a note on the bare `import Mathlib`, which gets no remark.

Overlap check: read LinesOnSurfacesInThreeSpace, PolynomialPartitioningAndIncidences and PolynomialMethodInCombinatorics. Lines in one zero set (the Bézout bound for lines, critical and flat points, exceptional lines) belong to LinesOnSurfacesInThreeSpace; partitioning, sign classes and planar incidences to PolynomialPartitioningAndIncidences; polynomials vanishing on finite sets and along lines to PolynomialMethodInCombinatorics. Incidences in ℝ³, degree reduction for families of lines and the Elekes–Sharir framework belong to DistinctDistances, and the scope sections of the first two say so. No open pull request changes this roadmap.

Source independence: changed passages only. 3 passages compared with 1 source (Guth–Katz, arXiv v3, at Lemma 4.12 and Proposition 2.8); they share only the standard term "critical or flat". Largest share Guth–Katz, 18 of 26 locators, as counted by the previous review. Contents not compared, because the change adds, removes and reorders no layer.

Research link: Layers 2–4 are the Elekes–Sharir reduction (Elekes–Sharir 2011) and the incidence theorems for lines in ℝ³ (Guth–Katz 2015, Theorems 2.10 and 4.5), by which Guth and Katz prove the N/log N bound for Erdős's distinct distances problem; this rests on the README summary and Guth–Katz §§2–4.

Scope: mainstream mathematics — the headline targets are stated in Guth–Katz, Ann. of Math. 181 (2015) 155–190, and Elekes–Sharir, Combin. Probab. Comput. 20 (2011) 571–608, both confirmed from their Crossref DOI records; the change adds no target or source, and no cited author is the pull request's author.

## Not verifiable

- none

Automatic checks set aside as false positives: none.

## Source issues

- **Error** in Guth–Katz (arXiv:1011.4105v3) at the proof of Lemma 2.9, p. 9: the source says `V · ∇f` has degree 2 because `f` has degree 2; it should be degree at most 3, since `V` has quadratic entries and `∇f` linear ones, so five lines do not give the conclusion directly; affects the proof.

## For the human reviewers

- none
