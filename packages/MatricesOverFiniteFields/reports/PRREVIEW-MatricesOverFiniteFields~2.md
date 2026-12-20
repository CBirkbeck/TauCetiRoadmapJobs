# Review of MatricesOverFiniteFields (pull request #6060 at 4610b53)

**Verdict:** accepted

**Summary.** Accepted: no finding. Both findings of the previous review are repaired (the injective-map route of §3.1 now places the summands in decreasing order of exponent, and §3.2 and the Scope now leave Hall's identity at `1/p` with its Durfee-square proof to ArithmeticStatisticsPartIV §3.3 and own only the extension), and every count and identity that was recomputed, by hand or by exhaustive enumeration over 𝔽_2 and 𝔽_3, holds. There are four small corrections and three format notes, none blocking. Two points are left to the human reviewers: the relation of `Suggested.lean` to the Axiom formalization, and the second sources that could not be read.

## C01 — The page given for Ardila's computation of the Möbius function of the subspace lattice is not the page of the arXiv version

The References give "(p. 73)" for the subspace lattice with its Möbius function by Weisner's theorem, flagged as unverified. In arXiv:1409.2562v2, the version the entry names, that computation is item 8 after Proposition 4.5.5 on the page numbered 76; page 73 does not contain it. The pagination of the Handbook was not checked. Citing "§4.5, the examples after Proposition 4.5.5" (as MobiusFunctionsOfLattices §3.1 does with "§4.5.4, item 8") is independent of the version, and the flag can then go.

## C02 — Morrison's theorems are cited by numbers the arXiv version does not have

§2.3 and §3.5 cite "Morrison, Theorem 2.10" (conjugacy classes) and "Theorem 2.3" (diagonalizable matrices). In arXiv:math/0606056v1, the only version that could be opened, theorems are numbered consecutively: the generating function of diagonalizable matrices is Theorem 13, in §2.3, and that of conjugacy classes is Theorem 20, in §2.9; there is no Theorem 2.3 or 2.10. The section numbers the README gives (§§1.2, 1.3, 1.5, 1.9, 1.12, 1.16, 2.1) do agree with that version. If the journal's version numbers its theorems as the arXiv one does, the two locators should read "§2.3, Theorem 13" and "§2.9, Theorem 20"; otherwise say which version the numbers refer to.

## C03 — `natCard_upperTriangularGroup` and `natCard_GL_eq_mul_qFactorial` follow from Tau Ceti in a few lines and ask an implementer for almost nothing

`|B| = q^(n choose 2) (q − 1)ⁿ` closes in six lines from `Subgroup.card_mul_index`, `TauCeti.UpperTriangularGroup.relIndex_upperUnitriangularGroup` and `TauCeti.natCard_upperUnitriangularGroup`, and `|GL_n(𝔽_q)| = q^(n choose 2) (q − 1)ⁿ [n]_q!` then closes in four more from `TauCeti.index_upperTriangularGroup_eq_qFactorial` (both checked on a scratch copy at the pins). §1.3 already says that `|B|` agrees with these lemmas. As the class-size statement of §3.3 now does, their docstrings could say that they are comparisons with the library kept for the form the later sections use; the README statements of §§1.2–1.3, which ask for the proof by counting adapted bases, suffice as targets.

## C04 — The injective-map count of §3.1 has a p-group case on main that the section does not name

§3.1 names ArithmeticStatisticsPartIV §3.3 as the case `R = ℤ` of both counts. The route of HallAlgebraOfFiniteAbelianPGroups §2.1 also derives `|Inj(A_ν, A_λ)|` for finite abelian p-groups, by the same choice of images from the largest exponent downwards (its formula gives 8 for `ℤ/2 × ℤ/4 → ℤ/2 × ℤ/4`, as the Check here does). A reader of both roadmaps should be told that this is the case `R = ℤ`, `W = A_λ` of the count stated here: one sentence in §3.1, and a line under Scope.

## N01 — Seven hidden `UNVERIFIED` comments remain in the README

They stand after the locators into Aigner (§1.1 and References), Macdonald (§§2.1, 3.1, 3.2, 3.3 and References), Green (§2.2) and Ardila (References). They are process notes in the text. The Ardila one is settled by C01; the others could not be checked here either (see below), so the choice is between removing the locators that nobody has read and keeping them without the comments.

## N02 — Two helper definitions of `Suggested.lean` are not named in the README

`monicIrreducibleX` and `conjPart` appear in the statements of `isUnit_iff_orbitType_X`, the Durfee identities and `centralizerCount_eq_prod`; the Conventions could name them beside `MonicIrreducible`.

## N03 — Two `*Needs:*` lines omit §2.1, which their statements use

§3.4 (the monomial `t^(Φ_g)` is built from the orbit type) and §3.5 (the description of the matrices spanned by eigenvectors) use §2.1 and list only §§2.3, 3.3 and §§3.3–3.4. The section is reached through §3.3 in both cases, so no order changes.

## Questions for the author

- Is there a published statement of the injective-map count of §3.1 into an arbitrary finite module W over a principal ideal domain? The `*Source:*` line gives EC1 Theorem 1.10.7 (the case `R = 𝔽_q[X]`, `W = M_e`), Hillar–Rhea (the automorphism count for `R = ℤ`) and Macdonald II §1 (1.6), which is flagged as unverified and which I could not read. The route in the section is complete, so the statement does not depend on the answer.

## Verified sound

Previous findings: R01 repaired (§3.1: "The route places the summands in order of decreasing exponent", with the reason and the increasing-order counterexample as a Check); R02 repaired (§3.2 lists ArithmeticStatisticsPartIV §3.3 on its `*Needs:*` line and derives the polynomial identity from Hall's identity there; the Scope gives "Hall's identity at `q = 1/p` with its proof by successive Durfee squares" to that section). C01, C02, C03, C04, C05 and N01 of that review are applied; of N02 the hidden comments remain (N01 above).

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| §1.1 interval and complement counts | 𝔽_2³; `W = 0`, `W = V`; `k > dim U` | `[2,1]_2 = 3`; 4 complements of a line; 1 and 1; Gaussian coefficient 0 | holds | none |
| §1.2 partial and complete flags, adapted bases | `a = (1,1,1)`, `(1,0,2)`, `k = 0`; n = 0 | 21; `7·[1]![0]![2]! = 21`; `[n]!`; one flag, one basis | holds | none |
| §1.2 `|GL_n|`, §1.3 `|B|` | (n, q) = (2,2), (3,2), (2,3), (3,3) by enumeration | 6, 168, 48, 11232; `|B|` = 2, 8, 12, 216 | holds; near-corollaries of Tau Ceti | C03 |
| §1.3 `flagOf`, quotient by B | `g = 1`; `g′ = g b` | `E`; same initial column spans | holds | none |
| §1.4 uniqueness, relative position, coset sizes | all g in `GL_n(𝔽_q)`, same four (n, q) | cells disjoint, sizes `|B| q^(ℓ(w))` summing to `|GL|`; `dim(E_j ∩ g E_i) = #{k<i : w(k)<j}` for every g, i, j | holds | none |
| §1.4 dictionary with Stanley | `(j P_w)ᵀ` entries | `(i, w(i)) = 1`; 0 right of it; 0 below it since `j_(w(i),w(j′)) = 0` for `i < j′` | w, not `w⁻¹` | none |
| §1.5 Lemma 1.10.14, equidistribution, Prop 1.10.15 | n = 0, 1; same four (n, q) | `q a_0 = q`; `a_1 = 0`; trace uniform on each cell with `w ≠ 1`; `γ_0` = 4, 80, 18, 3726 | holds; `54 ≠ 72` on B | none |
| §2.1 `orbitType` | 0 on K², Jordan block, V = 0, i = 0 | `(1,1)`, `(2)`; ∅; `0 = d·0` | determines the object; `[FiniteDimensional]` lost only by the definition | none |
| §2.2 classification, existence | `diag(1,1)` vs unipotent; n = 0 | `(1,1) ≠ (2)`; all-empty Φ | holds | none |
| §2.3 Prop 1.10.2 | n = 0, 2, 3; q = 2 | 1; 6 with sizes summing to 16; `2+4+8 = 14` | holds | none |
| §3.1 injective maps | `e = (1,2)` into `ℤ/2×ℤ/4`, `ℤ/4×ℤ/4`, by enumeration | 8 and 24, both sides | holds | C04 |
| §3.1 automorphism count, both forms | `e = (2,1)`, Q = 2; empty ι; zero exponents | `(4−2)(8−4) = 8 = 2⁵/4`; 1; unchanged; exponent `Σ m_k h_k = Σ (λ′_k)²` | holds | none |
| §3.2 cleared Durfee identity | n ≤ 10 in ℤ[u], exact division | divisibility holds for every λ; sum equals `uⁿ` | holds | none |
| §3.2 Hall over a PID | n = 0, 1, 2; Q = 2, 4 | 1; `1/(Q−1)`; `2/3`; `1/12 + 1/180 = 4/45` | holds | none |
| §3.2 Euler's product | u = 0; coefficient of x | 1 = 1; `Σ_r uʳ = u/(1−u)` | holds | none |
| §3.3 Thm 1.10.7, Lemma 1.10.5, (1.107) | `(1)`, `(2)`, `(1,1)`; 𝔽_2 classes | `q−1`; `q^(2d)−q^d`; `(q^(2d)−1)(q^(2d)−q^d)`; sizes 6, 2, 3 | holds | none |
| §3.4 Thm 1.10.4 | constant term; coefficient of x; all weights 1 | 1 by `t_(f,∅) = 1`; `Σ_a t/(q−1)`; `16/6` | holds; eventually constant coefficients, any topology | none |
| §3.5 Cor 1.10.6 | q = 2, n = 2, 3 | 8; `168·(2/168 + 1/3) = 58` | holds | none |
| §3.6 Lemma 1.10.9, Cor 1.10.11(a) corrected | `u^k/(u;u)_k` at `u = q^(−d)`; coefficient of x | `q^(d (k choose 2))/∏(q^(di)−1)`; `(q−1)·1/(q−1) = 1` | holds | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §1.2, Conventions | WordAndPermutationStatistics §1.3 | yes (this pull request) | yes: `Multiset.qMultinomial`, `[m.sum]_q! = qMultinomial q m · ∏ [a]_q!` | not at the pins, as the Lean docstring says |
| §§3.1, 3.2 | ArithmeticStatisticsPartIV §3.3 | yes (main) | yes: automorphism count, exact surjection count with largest-first images, Hall partition identity with `f_n` | |
| §2.2 | ClassicalArithmeticCompletion §3.56 | yes (main) | yes: companion block as `Algebra.leftMulMatrix` of the power basis | prose |
| §2.2, Scope | DeligneLusztigTheory §2.1 | yes (main) | yes: classes of `GL_n(𝔽_q)` and their generating function | deferral |
| Scope | ArithmeticStatisticsPartIV §3.2; ClassicalArithmeticCompletion §§3.49, 3.59; HabiroCyclotomicCompletions §1.1; CountingBundlesAndHallAlgebrasOfCurves §1.4; GradedPosetsAndGeometricLattices §1.4; MobiusFunctionsOfLattices §3.1 | yes (main, or this pull request for the last two) | yes | deferrals |

- Source locators checked against the text: 21 in EC1 (every proposition, theorem, lemma, corollary and equation number the sections cite, each on the page the README gives); Fulman §2.1; Hillar–Rhea Theorem 4.1; Morrison §§1.2, 1.3, 1.5, 1.9, 1.12, 1.16, 2.1 (C02 for the two theorem numbers); Ardila (C01).
- Library declarations: all 168 code-font names of the README resolve at the pins; opened `TauCeti.permutationGL` (`LinearAlgebra/Matrix/GeneralLinearGroup/Diagonal/Normalizer.lean`), `TauCeti.mem_unitriangularInversionGroup_iff`, `TauCeti.mem_doubleCoset_permutationGL_iff`, `TauCeti.bruhatCell`, `TauCeti.iUnion_bruhatCell` (`UpperUnitriangular/BruhatCell.lean`), `TauCeti.glTitsSystem` (needs `[Nontrivial kˣ]`), `TauCeti.qPochhammer`, `TauCeti.qPochhammerInvSeries`, `TauCeti.hasSum_inv_tprod_one_sub_mul_pow` (any complete normed field), `TauCeti.natCard_GL`, `TauCeti.nilpotentMass_eq_qPochhammer`. None proves a target as stated; no uniqueness of the double cosets over 𝔽_2 exists at the pin.
- Cross-roadmap citations resolved: 12 sections in 9 roadmaps (table above); consumers LabelledPosetsAndRankSelection and IncidenceAlgebrasAndBinomialPosets cite §§1.1–1.2 as the Downstream section says.
- Dependency check: `depcheck: 52 roadmaps, 176 edges, 0 problem(s)`; no UPWARD or CYCLE line. Section check: `sections: 0 finding(s)`.
- Elaboration: `Suggested.lean` elaborates with 35 `sorry` warnings and nothing else; no `set_option`, no sorried data. Elaborated types compared with the README; the four definitions that lose an instance binder (`orbitType`, `centralizerCount`, `cycleMonomial`, `cycleIndex`) do not need it.
- Probes: `natCard_upperTriangularGroup` and `natCard_GL_eq_mul_qFactorial` close from Tau Ceti lemmas (C03); the other statements need the sections' own work.
- Downstream use: partial-flag count for LabelledPosetsAndRankSelection and IncidenceAlgebrasAndBinomialPosets, 4 clauses: finite field → Conventions; chain of prescribed dimensions → §1.2; q-multinomial → WordAndPermutationStatistics §1.3; `[n]_q!` for complete flags → §1.2 and `card_flag_submodule`.
- Downstream use: cycle index theorem (Kung, Stong), 6 clauses: `I(F)` → `MonicIrreducible`; partitions → `Σ m, Nat.Partition m`; `Φ_M` → §2.1 `orbitType`; `c_f(λ)` → §3.3 `centralizerCount`; `Z_n` → §3.4 `cycleIndex`; convergent product → Mathlib `HasProd` with `PowerSeries.WithPiTopology`.

Overlap check: read FactorizationStatisticsOfRandomPolynomials, CommutingMatricesAndSchursBound, PartitionFunctionAsymptotics, LieGroupsPartII, HallAlgebraOfFiniteAbelianPGroups; no object has two owners. Factorization types of polynomials and the dimension of the commutant stay with the first two; PartitionFunctionAsymptotics and HallAlgebraOfFiniteAbelianPGroups name ArithmeticStatisticsPartIV §3.3 as owner of Hall's identity and of `|Aut A_λ|`, as this roadmap does; LieGroupsPartII owns the Bruhat decomposition of real reductive groups; the p-group injection count in the route of HallAlgebraOfFiniteAbelianPGroups §2.1 is the case named in C04.

Source independence: 12 passages compared with 4 sources (EC1 at Lemma 1.10.14, Props 1.10.2, 1.10.12, 1.10.15 with its proof, Thm 1.10.7 with its proof, Cor 1.10.11, §1.10.3; Fulman §2.1 against §§2.1 and 3.3; Hillar–Rhea Theorem 4.1; Morrison §2.3), none shared beyond formulas; largest share StanleyEC1, 26 of about 50 locators; contents compared with StanleyEC1 §1.10: independent (Layer 1 ↔ §§1.10.2–1.10.3 with Prop 1.7.2, Layer 2 ↔ the first half of §1.10.1, Layer 3 ↔ its second half reordered, with §§3.1–3.2 over a principal ideal domain not in the book).

Research link: The cycle index of `Mat_n(𝔽_q)` is due to Kung (1981) and Stong (1988) and is the tool of Fulman's random matrix theory over finite fields (2002), whose §2.1 states the centralizer orders and both cycle indices; Hall's identity feeds the Cohen–Lenstra masses of ArithmeticStatisticsPartIV §3.3. Rests on Fulman's text and the README.

Scope: mainstream mathematics — headline targets are stated in Stanley, Enumerative Combinatorics vol. 1, 2nd ed., Cambridge University Press 2012 (author's version read) and Fulman, Bull. Amer. Math. Soc. 39 (2002) (arXiv text read); no cited author or repository owner matches the pull request's author; the lowest rung is already in Tau Ceti.

## Not verifiable

- Macdonald, *Symmetric Functions and Hall Polynomials*, II §1 (1.6), III §3 Example 1, IV §2: no legal copy; the numbers the README flags were not checked.
- Aigner, *A Course in Enumeration*, Exercises 1.74 and 5.37: paywalled; not checked.
- Green 1955, §1: the publisher's page refused the request; not checked.
- Kung 1981, Stong 1988, P. Hall 1938: paywalled; cited without a locator inside them.
- Fine–Herstein 1958: no readable copy found; cited without a locator.
- Morrison, journal version: its host is not one the sources service reads; the arXiv version was read instead.
- The Axiom formalization: not read; `Suggested.lean` was not compared with it.

Automatic checks set aside as false positives: the check that the pull request changes nothing outside its roadmap folders reported the file under `goals/fingerprint-changes/` that classifies this pull request's edits to sections of existing roadmaps, which the repository's own rule requires of such a pull request.

## Source issues

- **Error** in StanleyEC1 at Corollary 1.10.11(a), p. 99: the source says the factors are `(1 − q^(rn) xⁿ)` to the power `−β*(n, q)`; it should be `(1 − q^(−rn) xⁿ)`, which the proof derives before an invalid substitution of `1/q` (β* depends on q); affects a stated result.
- **Misprint** in StanleyEC1 at the proof of Lemma 1.10.9, p. 97: the source says the expansion of the product of `(1 − x/q^r)⁻¹` follows from Proposition 1.8.6(c); it should be Proposition 1.8.6(a), as cited in the proof of Corollary 1.10.11(b); affects nothing.
- **Misprint** in StanleyEC1 at the proof of Corollary 1.10.11(a), p. 100: the source says the specialization sets `t_f = 1` if `f ≠ 0`; it should be if `f ≠ z`; affects nothing.
- **Misprint** in StanleyEC1 at the proof of Proposition 1.10.15, p. 104: the source says the whole cell `Γ_id` has `q^(n choose 2) a_n` elements; it should be the elements of trace zero in `Γ_id`, as announced at the start of the proof; affects nothing.

## For the human reviewers

- Licence: the README cites the Axiom Math formalization (Apache-2.0, commit 21382f1) as a reading aid for every section; `Suggested.lean` was not compared with that repository.
- Not tested: Macdonald, Aigner and Green, cited as second sources with locators the README itself flags as unverified, could not be read; EC1, Fulman, Hillar–Rhea, Morrison (arXiv version) and Ardila were.
