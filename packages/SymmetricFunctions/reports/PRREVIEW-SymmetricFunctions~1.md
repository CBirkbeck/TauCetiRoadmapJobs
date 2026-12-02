# Review of SymmetricFunctions (pull request #3416 at e090955)

**Verdict:** needs changes

**Summary.** Changes are needed, for two reasons of bookkeeping rather than of mathematics: no false statement was found in the layers, the Checks or `Suggested.lean`, and every Grinberg–Reiner locator holds. First, the README describes a Tau Ceti later than the pinned one: about fifty declarations it cites as Tau Ceti's (the stable ring, its Hall form and Hopf structure, the skew Schur polynomial, Gaussian binomials, pre-λ-structures) are absent at the pin, and `Suggested.lean` says the opposite of the README about them. Second, the Schur case of the stable principal specialization in §3.3 is already a target of FiniteReductiveGroups §5.5 on main. There are three small corrections and four format notes, none blocking; the humans are asked only to note that Macdonald and Stanley, the two most cited sources, could not be read.

## R01 (P2) — The README cites as Tau Ceti's about fifty declarations that the pinned Tau Ceti does not contain, and `Suggested.lean` says of the same objects that they do not exist

A reader who checks the supplier contract "From Tau Ceti" at the pinned commit finds nothing for most of its first, second and last bullets, and the two files of the folder contradict each other: the Summary says "Tau Ceti has Λ with its Schur basis `s_λ`, the generators … the Hopf structure" (README line 4), while the module docstring of `Suggested.lean` says "no carrier of symmetric functions in infinitely many variables exists at the pins", "no skew Schur polynomial", "no Gaussian binomial coefficient", "no λ-ring" (lines 20–27).

At the pin (Tau Ceti `2fd255d`, the `rev` of `lake-manifest.json`) the docstring is the one that is right. `TauCeti/RingTheory/MvPolynomial/Symmetric/` has `Alternant.lean`, `Complete/`, `Defs.lean`, `Elementary.lean`, `Homogeneous.lean`, `NewtonIdentities.lean`, `PowerSum/`, `Schur/`, `Substitution.lean` and no `Stable/`; there is no `TauCeti/RingTheory/LambdaRing/` and no `TauCeti/RingTheory/Polynomial/GaussianBinomial.lean`. A search of the pinned Tau Ceti and Mathlib for each name finds none of: `TauCeti.SymmetricFunction` and everything in its namespace (`specialization`, `schurBasis`, `map`, `esymmAlgEquiv`, `hsymmAlgEquiv`, `psumAlgEquiv`, `omega`, `hallInner`, `instHopfAlgebra`, `splitSpecialization`, `splitSpecialization_comul`, the `comul_of_…` and `antipode_of_…` lemmas, `of_stableSchur_eq_det_hsymmInt`, …), `TauCeti.stableSymmetricSubmodule`, `stableSchur`, `stableEsymm`, `stableHsymm`, `stablePsum`, `stablePsumPart`, `stableFrobeniusCharacteristic`, `stableHallInner_stablePsumPart`, `TauCeti.skewSchurPoly`, `TauCeti.BoundedSkewSSYT`, `TauCeti.SkewStandardYoungTableau`, `TauCeti.gaussianPoly`, `TauCeti.gaussianBinomial`, `TauCeti.PreLambdaStructure` with `lineMonomial` and `adams`. (`hsymmInt` and `esymmInt` exist at the pin only as `MvPolynomial.hsymmInt`, `MvPolynomial.esymmInt` in finitely many variables; `RepresentationTheory/Symmetric/YoungSubgroup` is a file there, not a directory.) These modules do exist on Tau Ceti's current main branch, so the README was written against a later commit than the one the repository pins.

The supply itself is sound, because each of these objects is a target of a roadmap on main that the README already names: SchurWeyl §7.1 (skew tableaux, the skew Schur polynomial, standard skew tableaux), §§7.5–7.7 (the stable ring, Hall form, ω, Frobenius characteristic, Hopf structure), SchemeKTheoryOperations §6.2.1 (pre-λ-structures, the line-monomial structure) and ArithmeticStatisticsPartIV §3.2 (Gaussian binomials). The smallest change that makes the text true at the pin: in the Summary write that RepresentationTheory/SchurWeyl provides Λ with these structures (the fourth paragraph already says so); in "From Tau Ceti" keep the declarations the pin has (the finite Schur theory, tableaux, `zPart`, the Weyl-module dimension) and state the others under the three roadmap contracts by section, naming the objects in prose, with SchurWeyl §7.1 added for the skew Schur polynomial and the skew standard tableaux; and in the `*Needs:*` lines and Conventions cite those sections for the same objects. If instead the repository's pin moves to a commit that has these modules before this is merged, the README becomes right and the docstring of `Suggested.lean` wrong: its "not statable" list must then go, and the stable-ring headlines (the dual-basis criterion, the coproduct formula, the skew Jacobi–Trudi identity, the principal specializations of `e_r` and `h_r`) become statable and are owed. Either way the two files must describe the same commit.

## R02 (P2) — The value of the stable principal specialization on Schur functions (§3.3) is already a target of FiniteReductiveGroups §5.5 on main

Two roadmaps would own one identity, and an implementer of either would not know of the other. §3.3 asks to prove "`ps_q(s_λ) · ∏_(u ∈ λ) (1 − q^(h(u))) = q^(n(λ))`" (README line 516). On main, `TauCetiRoadmap/RiemannHypothesisForDirichletLFunctions/FiniteReductiveGroups/README.md`, §5.5, line 1668, makes the same identity part of its target: the `q`-hook formula in Λ, `s_μ(1, t, t², …) = t^{n(μ)} ∏ (1 − t^{h})⁻¹` in `ℤ[[t]]`, with the route through the bialternant at `x_i = t^{i−1}` and the finite formula `s_μ(1, …, t^{N−1}) = t^{n(μ)} ∏ (1 − t^{N+c})/(1 − t^{h})`, which is the hook-content formula of §3.2 here. Neither README mentions the other, and the scope section here does not list it.

A roadmap on main is earlier than an open one, so the citation goes from here to there. The smallest repair: in "Scope and ownership" name FiniteReductiveGroups §5.5 as stating the `q`-hook formula in `ℤ[[t]]`, and in §3.3 either cite it for the Schur case, or keep the statement and say in one clause how it differs (here it is a value of the specialization `ps_q` constructed over every commutative ring R, deduced from the polynomial identity of §3.2 in `ℤ[q]`, which that roadmap uses only inside a route). The map `ps_q`, its values on `e_r`, `h_r`, `p_r` and the comparison with `ps_(n,q)` are not stated there and stay here.

## C01 — The count at `q = 1` in §3.2 is already proved at the pin, so as a target it asks for nothing new

§3.2 asks to "Deduce at `q = 1` that `Nat.card (TauCeti.BoundedSSYT n λ) · ∏_u h(u) = ∏ (n + j − i)`" (line 489). At the pin, `TauCeti.finrank_weylModuleOfShape` (`RepresentationTheory/ClassicalGroups/WeylModule/Character.lean:120`) identifies the dimension of the Weyl module with `Nat.card (BoundedSSYT n μ)`, and `TauCeti.finrank_weylModuleOfShape_eq_prod_div` (`WeylModule/Dimension.lean:85`) with `TauCeti.weylDimension_weightOfShape_mul_prod_hookLength` (`ClassicalGroups/HookContent.lean:139`) give the product, with the same treatment of diagrams with more than n rows. The sentence already says the result "agrees with" the library theorem; it would read correctly as a Check of the `q`-formula against that theorem, with the three declarations named in the supplier contract.

## C02 — `IsQuasisymmetric` and the two theorems about it state no headline

In `Suggested.lean`, `isQuasisymmetric_of_isSymmetric` and `isQuasisymmetric_fundamentalQuasisymmetric` (lines 112 and 128) are closure facts about a predicate that no headline statement uses: Gessel's expansion and the major-index formula are stated with `fundamentalQuasisymmetric` and `descents` only. Neither closes in one tactic, so they are not empty, but as acceptance tests they ask an implementer for API rather than for a result of the roadmap. If they are kept as sanity checks that the predicate and the definition of `F` are the intended ones, their docstrings would say so; otherwise they belong in §5.1 as prose targets.

## C03 — The description does not say that the README's Tau Ceti names are those of a commit later than the pin

The description says "Every Tau Ceti and Mathlib name in the supplier contracts against current sources", and elsewhere that "the pinned Tau Ceti has no carrier of symmetric functions in infinitely many variables". A reader has to put the two together to learn that the supplier contracts were checked against Tau Ceti's main branch and not against the pin (R01). The text that would be right: "…against Tau Ceti's main branch; about fifty of them are not in the pinned commit". The same list of unchecked locators names "Lascoux–Leclerc–Thibon", which is not among the README's references; the six-author paper of Gelfand, Krob, Lascoux, Leclerc, Retakh and Thibon is.

## N01 — The Mathlib paragraph of the supplier contracts carries a pull-request number (line 1125)

"`MvPolynomial.esymmAlgEquiv`, pull request #6593": the declaration name with its file (`RingTheory/MvPolynomial/Symmetric/FundamentalTheorem.lean`) says the same thing and does not date.

## N02 — None of the sixteen names declared in `Suggested.lean` appears in the README

A reader cannot go from a prose target (the Gale–Ryser theorem in §1.3, the hook-content formula in §3.2, MacMahon's formula in §3.5, Gessel's expansion and the major-index formula in §5.3) to its formal statement. Naming the declaration at each of those targets would connect the two files.

## N03 — The second commutation rule of §2.1 is stated for unquantified m (line 303)

`e_m^⊥ ∘ h_n = h_n ∘ e_m^⊥ + h_(n−1) ∘ e_(m−1)^⊥` needs `m ≥ 1`, or the convention `e_k = 0` for `k < 0` that the text gives for `h_k` only.

## N04 — Aguiar–Bergeron–Sottile assume more than "over a field" (§5.5, line 1032)

Their combinatorial Hopf algebras have finite-dimensional homogeneous components as well (AguiarBergeronSottile line 53). The statement here rests on Grinberg–Reiner, Theorem 7.1.3, so nothing changes; the parenthesis would be exact as "over a field, with finite-dimensional components".

## Verified sound

| Statement | Instances tried | Values on each side | Result |
|---|---|---|---|
| 1.1 product rule, vanishing in few variables | `m_1²`; `m_1 m_11`; one variable | `m_2 + 2m_11` (pairs: 1, 2); `m_21 + 3m_111`; `m_11 ↦ 0`, `m_2 ↦ x²` | true |
| 1.2 bases, forgotten basis | degree 2 over ℤ, 𝔽₂ | det `[[1,−1],[1,1]] = 2`; `p_2 = p_1²` mod 2; `ω m_2 = −p_2`, `ω e_2 = h_2 = m_2 + m_11` | true; GR 2.4.1, 2.4.3 at lines 3054, 3158 |
| 1.3 `N`, `M`, `L`, Gale–Ryser | n = 2 | `M_((2),(2)) = 0`, `(1,1)` does not dominate `(2)`; `L_(11,11) = 2`, `L_(11,2) = 1`, `L_(2,11) = 0` | true |
| 1.4 series identities | coefficient of `t²` | `3h_3 = p_1h_2 + p_2h_1 + p_3` | true; GR Ex. 2.5.21, 2.5.26 at lines 4107, 4142 |
| 1.5 dual-basis criterion | `u = As`, `v = Bs` over any R | `Σ u⊗v = C_n ⇔ AᵀB = I ⇒ A, B invertible, ABᵀ = I` | true without basis hypothesis |
| 1.5 `h⊗m`, `m⊗m` | n = 2 | `h_2⊗(m_2+m_11) + (h_11−h_2)⊗m_11 = h_2⊗m_2 + h_11⊗m_11`; `⟨m_2,m_2⟩ = 2` | true; GR 2.5.1, 2.5.15, 2.5.17 |
| 2.1 adjoints, Bernstein, straightening | `α = (1,2)`, `(0,2)`; `B_1(h_1)` | det `[[h_1,h_2],[h_1,h_2]] = 0`; `h_2 − h_1² = −s_11`, `β = (1,2)`, sign −1; `h_1² − h_2` | true; GR 2.5.14, Def. 2.8.1, Ex. 2.9.1 |
| 2.1 commutation rules | Leibniz with `h_i^⊥h_n = h_(n−i)`, `e_1^⊥h_n = h_(n−1)`, `e_i^⊥h_n = 0` (i ≥ 2) | both rules follow for m ≥ 1 | true (N03) |
| 2.2 skew Schur, coproduct | `(2,1)/(1)`; `(2,2)/(1)`; `Δs_21` | `s_2 + s_11 = h_1²`; `s_21`; five terms as in the Example | true; GR Def. 2.3.1, Ex. 2.3.4, 2.3.5, 2.3.7, Prop. 2.8.3, Cor. 5.2.22 |
| 2.3 Jacobi–Trudi, Giambelli, ribbons | `(2,1)/(1)`, l = 2; `(2,2)`; `r_21`, `r_12`; hook a = 0, b = 1 | `h_1²`; `s_21s_1 − s_2s_11 = s_22`; both `h_2h_1 − h_3`; `h_1e_1 − h_2 = s_11` | true; GR Thm 2.4.6 (line 3198) needs `ℓ(λ), ℓ(μ) ≤ l`, implied by `μ ≤ λ` |
| 2.4 skew Cauchy | `λ = μ = (1)`, a = b = 1; bidegrees | left `2 s_1⊗s_1`; right `s_1⊗s_1 + C_1`; degrees `(k+|μ|−|τ|, k+|λ|−|τ|) = (a,b)` | true; GR Ex. 2.5.11 |
| 3.1 convolution inverse | evaluation at x | `h_1 ↦ −x`, `h_n ↦ 0` (n ≥ 2), `e_n ↦ (−x)ⁿ` | true |
| 3.2 hook-content | `(2,1)`, n = 2; `(1,1)`, n = 1; q = 1, n = 3; n = 0 | `(q+q²)[3] = q[2][3]`; `0 = 0`; `8·3 = 3·4·2`; `0 = [0]` | true |
| 3.3 stable principal specialization | `s_11`, `s_21`; truncation n > k | `q/((1−q)(1−q²))`; `q + 2q² + 3q³ + 5q⁴ + …`; variables `q^i`, i ≥ n, give degree ≥ n | true; duplicated on main (R02) |
| 3.4 exponential specialization | `h_1·h_1`; `s_21` | `C(2,1) = 2`; `2t³/6` | true |
| 3.5 MacMahon, bijection | (1,1,1); (1,2,1); (2,2,2) at q = 1; entries | `1+q = [2]`; `[2][3] = (1+q+q²)[1][2]`; `240/12 = 20`; `i ≤ T(i,j) ≤ c+i` | true; weight shift `b·a(a−1)/2 = n(λ)` |
| 4.1 Adams operations, `V_n` | `ψ_2`; `ω ψ_n` on `p_λ`; `V_n p_m` | `p_2 − p_1² = −2e_2`; sign ratio `(−1)^((n−1)k)`; `⟨p_k, V_n p_(nk)⟩ = nk` gives `n p_k` | true; GR Ex. 2.9.9, 2.9.10 |
| 4.2 λ-structure, universal property | a = d, −1, line u; `λ²(1+q)`, `λ²(2)` | `C(d,n)`, `p_n ↦ d`; `(−1)ⁿ`, `h_n ↦ 0` (n ≥ 2), `p_n ↦ −1`; `q`, `1` | true; degree of `λʲ` of degree-n element is jn |
| 4.3 plethysm, ω rule, uniqueness | `h_2[h_2]`, `e_2[h_2]`; `p_λ[p_μ]` | `s_4+s_22`, `s_31`, difference `m_4+m_22`, sum `h_2²`; ratio `∏(−1)^((λ_i−1)d)` | true; uniqueness uses torsion-freeness of `Λ_ℤ` |
| 4.4 substitutions | `1+q`; `2`; `−1`; `1−q`; `X(1−t)` at t = 1 | `1+q+q²`, `q`, `1+q²`; `3`, `2`; `−1`, `0`; `1−q`; `h_2 − h_1² + e_2 = 0` | true |
| 4.5 Ω, Littlewood | degree 2; degree 4; unique μ for Pieri | `h_2+e_2`, `h_2`, `e_2`; `s_4+s_22`; `μ_(2i−1) = μ_(2i) = λ_(2i)` | true |
| 4.6 internal product | `s_21∗s_21`; `δ(h_1²)` | character `(4,0,1)`: multiplicities 1, 1, 1; `h_1²⊗h_1²` | true; GR Ex. 2.9.4, Rem. 2.9.5 |
| 4.7 cycle index | 4-cycle group, 2 colours; `h_2[h_2]` | `(16+4+4)/4 = 6`; `m_4+m_31+2m_22+2m_211+3m_1111` | true |
| 5.1 QSym | `M_1M_1`; `M_1M_11`; `F_1F_1`; `S(M_11)` | `M_2+2M_11`; `M_21+M_12+3M_111`; `F_2+F_11`; `M_11+M_2` | true; GR 5.1.7, 5.1.11, 5.2.4, 5.2.8, 5.2.15 |
| 5.2 P-partitions | chain both labellings; antichain | `F_2`, `F_11`; `F_2+F_11` | true; GR 5.2.10, 5.2.11 (lines 9092, 9138) |
| 5.3 Gessel, maj, comaj | `(2,1)`; `(2,2)`; `F_11(1,q,…)` | maj 2, 1, comaj 1, 2; `(q²+q⁴)[3][2][2] = q²[4]!`; `q/((1−q)(1−q²))` | true |
| 5.4 NSym duality | n = 3, `α = β = (2,1)` | `021` self-inverse; `120⁻¹ = 201` with descent `{1}`; count 1 = `⟨s_21,s_21⟩` | true; GR 5.4.2, 5.4.3, 5.4.10 |
| 5.5 universal property | `B = Λ`, `h_2`, `e_2` | `M_2+M_11`; `M_11` | true; ABS Thm 4.1 (line 58), GR Thm 7.1.3 (line 13994) |
| Lean `sum_hsymmPart_mul_msymm` | d = 0, n = 0 and n > 0; d = e = 1 | `1 = 1`; `0 = 0`; `(xy)ⁿ` | true; not at the pin (pin has the `s⊗s` form, `Schur/Cauchy.lean:71`) |
| Lean `sum_schur_mul_schur_transpose` | d = e = 1 | `xy` for n = 1, 0 for n ≥ 2 | true |
| Lean `exists_zeroOne_matrix_iff_dominates` | n = 0; `μ = ν = (2)` | r = c = 0, both sides true; no matrix, `(1,1)` does not dominate `(2)` | true; `kostkaNumber`/`Dominates` argument order read at `Kostka.lean:298`, `Dominance.lean:70` |
| Lean hook-content | n = 0, `μ = ∅`, `(1)`; `(2,1)`, n = 2 | `1 = 1`; `0 = qInt 0`; as 3.2 | true; `diagramSchurPoly` is the tableau sum (`Schur/Basic.lean:176`) |
| Lean `sum_planePartition_mul_prod` | a = 0; c = 0; (1,2,1) | `1 = 1`; one term; `1+q+q²` | true; `Antitone` on the product order is the stated condition |
| Lean Gessel, `descents`, `majorIndex` | `(1,1)`, `(2)`, d = 2; `μ = ∅` | `x_0x_1` with D = {0}; `h_2` with D = ∅; `1 = 1` | true; D = {s − 1} matches the Conventions |
| Lean `IsQuasisymmetric` and two theorems | k = 0; `M_21` | trivial; `x_0²x_1` present, `x_0x_1²` absent | true (C02) |

- Source locators checked against the text: 34 in Grinberg–Reiner (arXiv v7), 1 in Aguiar–Bergeron–Sottile; all found at the cited numbers and supporting the statements.
- Library declarations opened at the pin: 14 (among them `Kostka.lean:298`, `Dominance.lean:70`, `Schur/Basic.lean:176`, `Schur/Cauchy.lean:71`, `StandardTableau/Basic.lean:37`, `HookContent.lean:139`, `WeylModule/Dimension.lean:85`, `WeylModule/Character.lean:120`, `RimHook.lean:111`, `SkewTableau.lean:78`); 183 backticked names searched, about fifty absent (R01).
- Cross-roadmap citations resolved on main: SchurWeyl §§4.4, 7.2, 7.5, 7.6, 7.7; SchemeKTheoryOperations §§6.2.1–6.2.2; ArithmeticStatisticsPartIV §3.2; HabiroNahmSeries §5.1; HabiroCyclotomicCompletions §1.1; SmoothRepresentationsOfLocalGroups §SR.4.3; all exist and say what is claimed.
- Dependency check: `depcheck: 42 roadmaps, 350 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `Suggested.lean` elaborates at the pins with nine `sorry` warnings and nothing else; no `set_option`, no sorry'd data, imports as required; the sixteen elaborated types were compared with the README statements, none lost a binder.
- One-tactic probe on a copy: none of the nine theorems closes with `rfl`, `simp`, `simp` with the definitions unfolded, or `infer_instance`.
- No change outside the roadmap folder.
- Overlap check: read SchurWeyl (main and its open revision), NonintersectingPathsAndLGV, HallAlgebraOfFiniteAbelianPGroups, TypeAHeckeAlgebras, CountingBundlesAndHallAlgebrasOfCurves, and FiniteReductiveGroups; shared: the `q`-hook formula in `ℤ[[t]]`, owner FiniteReductiveGroups §5.5 (R02); MacMahon's formula at `q = 1` is only an Example in NonintersectingPathsAndLGV, which excludes `q`-analogues; nothing else shared.

Source independence: 40 passages compared with 2 sources (Grinberg–Reiner, Aguiar–Bergeron–Sottile), none shared beyond formulas; largest share Macdonald, 21 of 66 source mentions in the layers; Macdonald's text and contents page could not be read, and the comparison of contents rests on the README's own locators (Layer 1 cites I.2, I.6, I.7, I.4; Layer 2 cites I.5, I.3; Layer 3 cites I.2, I.3, I.5; Layer 4 cites I.8, I.2, I.5, I.7; Layer 5 none): not a run of chapters in order, independent as far as could be tested.

Research link: Layer 5 states the terminal-object theorem of Aguiar, Bergeron and Sottile (2006, Theorem 4.1, read) and the QSym–NSym duality of Gelfand et al. (1995) and Malvenuto–Reutenauer (1995), per the README's references; Layer 4's plethystic calculus is the kind consumed on main by CountingBundlesAndHallAlgebrasOfCurves and MotivicStructuresInModuliOfCurves (their READMEs).

## Not verifiable

- Macdonald, *Symmetric Functions and Hall Polynomials*: no legal copy (publisher page refused); all its locators, including those of the sampled §§1.1–1.3, 2.1, 2.2, 3.3, 3.5, 4.2–4.5, unchecked.
- Stanley, *Enumerative Combinatorics* 2 (and 1, §3.15): no legal copy; all its locators unchecked.
- Gessel, *Multipartite P-partitions…*, Theorem 1: no legal copy; Grinberg–Reiner (line 9142) attributes the proof of the fundamental theorem to that theorem.
- Zelevinsky §4.20, Knutson Chapter I, Loehr–Remmel, Malvenuto–Reutenauer: paywalled, cited by locator only.
- Luoto–Mykytiuk–van Willigenburg, Chapter 3: no legal copy found.
- Gelfand et al., *Noncommutative symmetric functions*: text fetched from arXiv; the README gives no locator in it, so nothing was compared.

## Source issues

- none

## For the human reviewers

- **Not tested.** Macdonald has the largest share of the citations (21 of 66 in the layers) and Stanley the second (18); neither text nor contents page could be read, so wording and arrangement were not compared with them.
- **Scope of the pin.** The repository pins Tau Ceti `2fd255d` (4 November 2026); the README cites modules that exist only on Tau Ceti's later main branch (R01). Whether the pin moves before this merges decides which of the two repairs applies.
