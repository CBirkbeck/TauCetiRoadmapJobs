# Review of RestrictionSpacesOfStations (pull request #9131 at 6d21986)
**Verdict:** accepted

**Summary.** Accepted, with no findings: the fifteen sampled sections, the four headline theorems, the four `Suggested.lean` statements and the supplier addition ClassicalArithmeticCompletion §3.68 all hold against their sources, the supplier sections they cite and instances computed here. The head is the one the previous review read; that review had no findings, and its one small correction (the description calls every roadmap off main a consumer, though three are suppliers) is not repaired and is repeated as C01. There are no format notes. Two questions are left for the human reviewers: the merge order against three suppliers that have no pull request, and the licence of the public formalisation the Lean statements match.

## C01 — The description says that every roadmap the README names off main is a consumer, but three of them are suppliers with no pull request

The dependency paragraph of the description reads: "Roadmaps on main are cited by name; everything else named in the README is a consumer, not a prerequisite", and its list of pull requests that must merge first names three. HyperfiniteLengthCategories, HyperfiniteLengthCategoriesPartII and HyperfiniteLengthCategoriesPartIII are neither on main nor in an open pull request, and they are suppliers: 62 of the 74 cross-roadmap items of the *Needs:* lines cite them (in 1.5–1.7, 2.8–2.10, 3.11–3.13 and 5.17–5.19), and the Conventions (line 31) say that these lines write them without the section sign. A reader who approves from the description does not learn that the roadmap's layers 2, 3 and 5 rest on three roadmaps that the repository cannot yet show, nor that the "0 problem(s)" of the validation line is reached without those citations being read.

The paragraph would be right with one more sentence: "It also rests on HyperfiniteLengthCategories, HyperfiniteLengthCategoriesPartII and HyperfiniteLengthCategoriesPartIII, cited by section; they have no pull request yet and must reach main first."

## Verified sound

Previous review (same head): no findings to check; C01 not repaired (the description is unchanged), raised again above.

| statement | instances tried | values computed (each side) | result | change |
| --- | --- | --- | --- | --- |
| 1.1 sizes; headline (Lean `rowHt_mul_le`, `rowHt_add_le`) | (1, i) over ℚ(i); A = B = (1) over ℚ; empty middle index | N=2, rowHt=log 2≈0.693, entrywise 0; rowHt(A+B)=log 2∈(0, 1]; AB=0, 0≤sum | holds; the +1 is needed | none |
| 1.2 prices; headline (Lean `exists_clears_of_commonPrice_lt`, `commonPrice_mul_le`) | (1/2), (1/4) over ℚ; b = 0; α = ∅ | rowPrice log 2>rowHt 0; log 4=2 log 2 (sharp); b=0 would give 0; α=∅: sInf ℝ=0, laws read 0≤0 | holds; [Nonempty α] not needed in the two Lean laws, as line 87 says | none |
| 1.3 guards, rounding | product identity rederived; d = 1, A = B = (1/2); row (1/n, …, 1/n) | ⌊dA⌉⌊dB⌉ − d⌊dAB⌉ = dE_AB − (E_A⌊dB⌉ + dA·E_B), guards +2 then +3; −1 of weight 1 ≤ e²; weight n against ℓ¹ norm 1 | holds | none |
| 1.4 kits | ℚ; ℚ(i) with b = (1, i); x = 1 + i | H = [[1, 1], [1, −1]], H′ = H/2; (Re+Im)² + (Re−Im)² = 2\|z\|²; har = 2 > √2; scaleCost ≈ 3.386 | holds; constant 2 (or √2) needed | none |
| 1.6 stamps, cells | (1, 2), t = 1; band (1, 3); pair (0, 3) | μ=0.6931, ν=0.5, self=0.5298∈[0.25, 2]; 0.347≤0.5≤0.693; ℓ=1.0986>1; μ_s(0, 3)=log 2 | holds | none |
| 1.7 roofs, parameters | r ≤ u; dg = 2, \|L\|ₕ = 1, n = N | bar moderate at u, against 1 ≺_v(u) bar, so u < r; ent = 2N, area = 2N² | holds | none |
| 1.20 row-sum size | (1; i), (1, i), their product; I = ∅ | N = 1, 2; N((2)) = 2 ≤ 2·1; N(1) = 0 on ∅, 1 otherwise | holds | none |
| 1.21 coordinates, regular representation | basis (1, i) of ℚ(i) | det Ω=−2i, Ω⁻¹=[[1/2, 1/2], [−i/2, i/2]], norms 2, 1; ΩᵀΩ=[[2, 0], [0, −2]], det −4; R(i) entries 1≤2 | holds | none |
| 2.9 free bars (headline) | concavity route; ℤ/p ⊕ ℤ/p⁵; ℤ/p³ ⊕ ℤ/p² ⊕ ℤ/p, B = 3, m = 2 | φ(y)≤φ(2y−a)≤2φ(y), so φ(y)≥0; (B−t)sm−(s−t)Bm=t(B−s)m; 4≥4, p³M≠0; 3<4, 1<2 | holds; ρ_B(U) = 0 needed | none |
| 2.10 exactness | projection (ℤ/p²)² → ℤ/p²; multiplication by p on ℤ/p²; (f) at 0 ≤ r ≤ t | masses 2−1=1; kernel of length 1 needs mass 1/2, dim ρ₁=1/2≠0; (B−r)m−(B−t)m=(t−r)m | holds | none |
| 3.11 projectors, radial views | diag([x ≥ 1], [x ≥ 2], [x ≥ 3]) on k³; max in place of min; p on k², U = k(1, 1) | slice(1, 2) = diag(0, 1, 0), rank 2 − 1; (P(r) − P(l))² = P(r) − P(l); max forces id = 0; leak = 1 | holds | none |
| 3.12 approximate inclusion, sized views | g > G; h ≤ g; slot ((1, 2), 1), k = 1 | tiny at G gives 0, so ⊆ₐ is ≤; v(g)⁻ⁿ≤v(h)⁻ⁿ; leak(V, U)=dim V−dim U+leak(U, V); dim X=res log 2 | holds | none |
| 4.14 charges, kernels, gaps | last law of (c); second law of (d); point decks; m = 0 | ent x+ent(z+my)≤ent(x+my)+ent(z+flip x); bound 2·[ent(x+2my)+δ(x)]−ent x−ent y; 0; −log 2 | holds; m ≥ 1 needed | none |
| 4.15 height b (headline (c)) | S = 0; x = k = point(a); concavity in S | b⁰=0: charge≤b^(mass r)≤mass(r)·ent x; 0≤0; h+(aS+a′T)d=a(h+Sd)+a′(h+Td) | holds | none |
| 4.16 under | point(5) against the fresh deck on {0, 1} | point(5) ≤ x; 5 ∉ support x, so not under | holds | none |
| 5.18 reduction operations | p ∉ labels; U ⊓ V; a rebate term | 0 = 0; dim red U − dim red(U ⊓ V) = D·leak(U, V); dim f(red U) ≤ dim red(fU) = D·dim f(U) | holds | none |
| 5.19 grading on pairs (headline) | w = dim, two lines in a plane; w = dim²; rebate term on U × V | 0+2=1+1; 0+4>2 and (1+1)²≠2; D(leak+dim V)−leak′−D·dim V | holds; product axiom needed | none |
| ClassicalArithmeticCompletion §3.68 (addition) | (iii) at (1, s, B); annihilator of π^(B−j) in R/π^B; B = 1, p on ℤ/p²; ℤ/p ⊕ ℤ/p³ | (B−1)sm−(s−1)Bm=(B−s)m; π^j; kernel and image (1¹), M of type (2); d=0, 2, 3, 4, 4 | holds; π^B M = 0 needed in (iv) | none |
| Lean, padding probe | `simp` with the definitions, `exact?`, `aesop` on each theorem | none of the four closes | not padding | none |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | PressureLawsAndTaggedPackets Conventions | yes (open head) | yes | Arch K as ring maps K → ℂ |
| 1.4 | PressureLawsAndTaggedPackets Conventions | yes | yes | har_σ = Re σ + Im σ, R_K |
| 1.4 | PressureLawsAndTaggedPackets §1.10 | yes | yes | first bullet: K ⊗ ℝ ≅ ℝ^(Arch K), squares sum to 2\|σ(y)\|² |
| 1.5 | HyperfiniteLengthCategories 2.4, 2.5, 3.6, 3.7 (4 rows) | accepted board design only | yes | ids and subjects as the Conventions list them |
| 1.6 | PressureLawsAndTaggedPackets Conventions | yes | yes | bands 0 < a < b |
| 1.6 | HyperfiniteLengthCategories 2.4, 2.5, 3.6, 3.7 (4 rows) | board design only | yes | as for 1.5 |
| 1.6 | HyperfiniteLengthCategoriesPartII 1.2 | board design only | yes | (d) moderate elements |
| 1.7 | HyperfiniteLengthCategories 2.5, 3.6 (2 rows) | board design only | yes | transfer; \|A\|ₕ |
| 1.7 | HyperfiniteLengthCategoriesPartII 1.1, 1.2, 4.12 (3 rows) | board design only | yes | 1.2(c) linear order, v(⊥) = 2; 4.12(a) light sets |
| 2.8 | HyperfiniteLengthCategoriesPartIII 2.4, 2.6, 2.7, 2.8, 3.9, 3.10, 3.12, 3.14 (8 rows) | board design only | yes | 2.8(a) monotone leakage; 3.12(a); 3.14(b) |
| 2.9 | HyperfiniteLengthCategoriesPartII 3.9 | board design only | yes | (c) a legal map attains its maximum on [a, b] |
| 2.9 | HyperfiniteLengthCategoriesPartIII 3.9, 3.12, 3.14 (3 rows) | board design only | yes | 3.9(c): dim 0 gives ⊥, equal dims give equality |
| 2.9 | ClassicalArithmeticCompletion §§3.4, 3.41 and 3.68 (3 rows) | yes (main; §3.68 added by this pull request) | yes | used by the classical half and the Checks only, as the text says |
| 2.10 | HyperfiniteLengthCategoriesPartIII 3.12, 3.13, 3.14 (3 rows) | board design only | yes | 3.12(b), (d); 3.13(a); 3.14(a) |
| 3.11 | HyperfiniteLengthCategoriesPartIII 3.9, 3.12, 3.13 (3 rows) | board design only | yes | 3.12(c) rank–nullity; 3.13(c) endomorphism ring |
| 3.12 | HyperfiniteLengthCategoriesPartII 1.1, 1.2, 2.6 (3 rows) | board design only | yes | 2.6(a): distinct elements differ by a non-tiny value |
| 3.12 | HyperfiniteLengthCategoriesPartIII 1.1, 2.8, 3.10, 3.12, 3.14 (5 rows) | board design only | yes | 1.1(a) vanishing; 2.8(a); 3.10(b) |
| 3.13 | HyperfiniteLengthCategoriesPartII 4.12 | board design only | yes | (b) residue sums |
| 3.13 | HyperfiniteLengthCategoriesPartIII 2.6, 2.7, 3.9, 3.10, 3.12, 4.15, 4.17 (7 rows) | board design only | yes | 4.15(c) block formulas; 4.17(a), (c) |
| 4.14 | PressureLawsAndTaggedPackets §§1.7 and 1.8 | yes | yes | requests, rebates; Q(v, 0, exact(d, f)) ≤ d·ent f |
| 4.14 | PressureLawsAndTaggedPacketsPartV §§1.1 and 1.2 | yes (open head) | yes | 1.2(c) third bullet, both statements; (d); (e) second and last forms |
| 4.14 | SimultaneousArithmeticRealizationPartII §§1.1 and 1.2 | yes (open head) | yes | 1.1(b) preorder, (d) grade, (e) packing; 1.2(d) blocks |
| 4.15 | SimultaneousArithmeticRealizationPartII §§1.1 and 1.2 | yes | yes | budgets, grade with a request, blocks |
| 4.16 | PressureLawsAndTaggedPackets §1.7 | yes | yes | Dom with spectator contexts |
| 4.16 | PressureLawsAndTaggedPacketsPartV §1.1 | yes | yes | (a) representatives |
| 4.16 | SimultaneousArithmeticRealizationPartII §1.1 | yes | yes | Dom gives ≤ |
| 5.17 | HyperfiniteLengthCategoriesPartII 2.6, 4.12 (2 rows) | board design only | yes | R_G; residue sums over light sets |
| 5.17 | HyperfiniteLengthCategoriesPartIII 2.4, 3.14, 4.17 (3 rows) | board design only | yes | 3.14(a) a zone as an object; weights |
| 5.18 | HyperfiniteLengthCategoriesPartII 4.12 | board design only | yes | (b) |
| 5.18 | HyperfiniteLengthCategoriesPartIII 2.6, 2.7, 2.8, 4.15, 4.17 (5 rows) | board design only | yes | 2.7(c); 2.8(a); 4.17(c) |
| 5.19 | HyperfiniteLengthCategoriesPartII 4.12 | board design only | yes | one term ≤ the sum of nonnegative terms |
| 5.19 | HyperfiniteLengthCategoriesPartIII 2.7, 4.17 (2 rows) | board design only | yes | 2.7(d), (e); 4.17(a), with w(U × V) ≤ w(U) + w(V) an axiom |

- Source locators checked against the text: M2 §7.5.5 and Definition 7.52 (p. 160), §10.2.1 (p. 277), Definition 10.13 with the two height requirements (p. 279), Definitions 10.19 (p. 282), 10.20 (p. 283), 16.1.2 and Definition 16.2 (pp. 437–438), Definition 16.3 (p. 438); M1 §3.4.1, Definitions 3.29 (pp. 50–51), 3.30 (p. 51); Con25PID Theorem 5.7 with its proof (p. 16), Example 5.32 (p. 23). Printed page numbers read from the running heads. OAI26lib: 23 files at 25d68c0 (the 20 files of the sampled Locators lines, every declaration named there present, and Bar, BarDepth and QBar/Base for the headlines), no `sorry`; statements read: rowHt, rowHt_mul, rowHt_add, Clear, commonPrice, commonPrice_exists, commonPrice_mul, Kit, Calibrates, Stamp, self, Roof, Sized, Sub.Free, depth_concave, free_of_one, charge, Kernel, gap, gap_change, charge_change, gap_grade, Quote, b, b_grade, Under, under_mk, QBar, QGauge, ht_whereIn, ht_whereIn_plain, red_leak.
- Library declarations opened at the pins (name and file): all 27 Mathlib names of the README's *Needs:* lines and supplier contracts (among them `NumberField.house_mul_le` in NumberTheory/NumberField/House, `Matrix.linfty_opNNNorm_mul` in Analysis/Matrix/Normed, `IsLocalization.exist_integer_multiples_of_finite`, `Real.sInf_of_not_bddBelow`, `Algebra.leftMulMatrix_eq_repr_mul`, `NumberField.house.basis_repr_norm_le_const_mul_house`, `CompleteOrthogonalIdempotents`, `Submodule.gc_map_comap`); for §3.68 `Module.Baer.injective`, `Module.free_of_flat_of_isLocalRing`, `IsLocalization.AtPrime.isDiscreteValuationRing_of_dedekind_domain` and Tau Ceti `TauCeti.length_quotSMulTop_eq_length_torsionBy` and the three `TauCeti.IsDiscreteValuationRing` count lemmas; Tau Ceti `TauCeti.house`, `TauCeti.house_eq_numberField_house`, `Matrix.mulHeight`. The pinned Tau Ceti has no row height, clearing price, length category, deck or rolling action.
- Cross-roadmap citations resolved: 74 *Needs:* items (12 at open heads or on main, 62 against the accepted designs of the three HyperfiniteLengthCategories roadmaps, where every cited id exists with the subject the README gives). Comparison citations found: UnboundedOperators §1.5, GraphConnectivityAndFlows §4.1, SlopesOfHermitianVectorBundles §§1.4 and 1.5, ActivationOfProjectedProducts §4.10, PressureLawsAndTaggedPacketsPartIII §§3.7 and 3.8, PressureLawsAndTaggedPacketsPartIV §2.2, SimultaneousArithmeticRealizationPartIV §2.4, PressureLawsAndTaggedPackets §2.12. LinearFormsInLogarithms §§3.2 and 3.3 on main state neither 1.20 nor 1.21. The supplier addition is one section, §3.68, the next free id after §3.67 at the end of Layer 3, in the form of §3.67; no old line changes, no list line is added, its two source locators are ones both READMEs already give, and it carries no record line.
- Automatic checks, run again: `depcheck: 146 roadmaps, 742 edges, 0 problem(s)`; `sections: 0 finding(s) against f72d124025c6`, with the three open suppliers read at their heads; nothing outside the two folders changes. The unsigned HyperfiniteLengthCategories items are not read by either check.
- Elaboration: `Suggested.lean` gives the four `sorry` warnings and nothing else. The elaborated types of the 9 declarations were compared with 1.1, 1.2 and 1.20: same generality (number field, finite index types, family over a type α, finite and nonempty in the two laws of 1.2(c)); no binder lost.
- Filed text: 19 sections compared (board issue 41560), with the Scope, Owned-elsewhere and end-goal paragraphs; departures: none. The filed additions to LinearFormsInLogarithms §3.2 stand here as 1.20 and 1.21, that roadmap not being citable as a supplier; the filed addition to ClassicalArithmeticCompletion is §3.68, at the end of its layer; 4.14(c), (d) are carried as corrected after design finding F03; 3.11(d), 5.19(d), Con25PID and the remark on α empty in 1.2(c) are additions, each checked above.
- Downstream use: sizes and prices (headline 1; cited by RestrictionSpacesOfStationsPartIII as §§1.1, 1.2), 9 clauses: K → Mathlib `NumberField`; matrices → `Matrix`, `Fintype`; Arch K → `K →+* ℂ`; H → `NumberField.house`; N → 1.20; rowHt, logHouse → 1.1; integrality → `IsIntegral ℤ`; Clears, commonPrice → 1.2; common denominator → `IsLocalization.exist_integer_multiples_of_finite`. Stated in Lean.
- Downstream use: free bars (headline 2), 7 clauses: length category at G → HyperfiniteLengthCategoriesPartIII 2.4; subobjects, dim → PartIII 3.9; R_G → HyperfiniteLengthCategoriesPartII 2.6; rolling action, Ker_t → 2.8; minimum of a legal map → PartII 3.9(c); Free → 2.9; criterion → 2.9(d). Not statable at the pins, as the docstring says.
- Downstream use: grading on pairs (headline 4; PartIII cites §§5.18, 5.19), 7 clauses: weight → HyperfiniteLengthCategoriesPartIII 4.17; where, ⊔ → PartIII 2.6; leak → PartIII 2.7; reduction data, D, δ → 5.17; red on products → 5.18(c); residue sum → HyperfiniteLengthCategoriesPartII 4.12(b); shear → 5.19(d). Not statable at the pins, as the docstring says.

Overlap check: read RestrictionSpacesOfStationsPartIII, SimultaneousArithmeticRealizationPartII, SamplingFromExpandingNetsPartII, SimultaneousArithmeticRealizationPartIV and SamplingFromExpandingNets (no roadmap on main is among the closest); nothing shared. Part III cites §§1.1–1.7, 5.18 and 5.19 of this roadmap; SimultaneousArithmeticRealizationPartII owns budgets, packets and the preorder, which this roadmap cites. A search by object over main and the open pull requests (rolling action, free bar, row height, clearing price, radial view, row-sum size, type (B^m), sized view, regularised height, reduction data) found only consumers of this roadmap and unrelated uses of the words.

Source independence: 12 passages compared with 4 sources (the comparisons of 1.1, 1.4, 1.6, 1.7, 2.9, 4.14, 4.15, 5.17 and 5.19 with M2 and M1, the classical half of 2.9 and the source paragraph of §3.68 with Con25PID, the definition of a gauge with the library's docstrings), none shared beyond formulas; largest share OAI26lib, 19 of the 19 Locators lines and 19 of about 40 source citations; contents compared with OAI26lib's folders: Layers 2, 4 and 5 each restate one folder, Layers 1 and 3 draw on several, the order 1 → 2 → 5 and 1 → 3 is forced by the *Needs:* lines and the layering is the filed text's: independent.

Research link: the README's Summary places this vocabulary in one step of the collection's formal assemblies for zeros of completed L-functions of elliptic curves over ℚ, rank equal to order of vanishing, and finiteness of Ш (OpenAI 2026; OAI26TSF §§7.5.5, 16.1 and OAI26BSD §3.4.1, read). Classical counterpart: modules over a principal ideal domain (Con25PID Theorem 5.7).

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets published mathematics, personal mathematics, and importance and fit: openai/math at 25d68c0 carries all four headlines (RowHt, RowPrice, BarDepth, Flow/Height, QBar/Rebate, read). Field: mathematics (number fields, modular lattices with dimension, entropy-type inequalities). Cited authors (OpenAI, K. Conrad) do not match the pull request's author.

## Not verifiable

- The Locators lines outside the sample were not opened: RC/Square/Fields and HPrime (1.5), RC/HX/Roll and RollOps (2.8), ER/HX/Lucid and ZoneImage (3.13), and the located-only files RC/Analytic/Hartley, RC/Place/Calibrate and Frame (the statement that the collection proves Calibrates with d = 6). Nothing is claimed about them.
- The three HyperfiniteLengthCategories roadmaps could be read only as accepted designs on the board, not in the repository; the 62 citations were checked against those designs.

## Source issues

- none

## For the human reviewers

- Merge order: HyperfiniteLengthCategories and its Parts II and III are above this roadmap in the merge order but are neither on main nor pull requests; 62 of 74 cross-roadmap *Needs:* items cite them, unsigned (README line 31), so no check reads them. Should this pull request wait for them?
- Licence: `rowHt`, `commonPrice` and the four theorems of `Suggested.lean` match in name or statement the public formalisation openai/math, lean/OAI/NumberTheory/RankCircuits/Square/RowHt.lean and RowPrice.lean, at 25d68c0; the filed text reports Apache-2.0 with the copyright placeholder unfilled.
