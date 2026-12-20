# Review of LatticePointEnumeration (pull request #6060 at 4610b53)
**Verdict:** needs changes

**Summary.** Changes are needed for one reason only: a Check in §5.2 states that the set `{(γ, t) | γ ∈ t∅}` is `{(0, 0)}`, while under the roadmap's own convention for dilates it is empty. Every theorem, identity and other Check was recomputed and holds, the EC1, Beck–Robins and Ardila locators were read at the text and agree, and `Suggested.lean` elaborates with `sorry` as its only warning. There are six small corrections and three format notes, none blocking. Two things are left for a human: the Barvinok locators, whose text could not be read, and the relation of the Lean file to the public Axiom formalization.

## R01 (P2) — The first Check of §5.2 says `{(γ, t) | γ ∈ t∅} = {(0, 0)}`; with the roadmap's dilates that set is empty

The Check is the negative control for the hypothesis `P ≠ ∅` that the roadmap adds to Lemmas 4.6.6 and 4.6.7, so a reader takes its two sets as the values to compare, and an implementer who tests the definition of `E_P` against it gets a different answer.

Conventions (line 91) define `mP` as the pointwise scaling `(m : ℝ) • P` and note `0P = {0}` only "for nonempty `P`". For `P = ∅` every dilate is empty, `t = 0` included, so `{(γ, t) | γ ∈ t∅} = ∅`; in the Lean file `latticeCount ∅ 0 = 0` for the same reason. The other half of the Check is right: `γ₁ ≤ −t` and `−γ₁ ≤ 0` force `t = 0`, `γ₁ = 0`, so the monoid of the description is `{((0, c), 0) | c ∈ ℕ}`, and `((0, 1), 0)` is completely fundamental in it. The conclusion (the two sets differ, and the empty set has no vertex) survives.

The smallest change is to replace `{(0, 0)}` by `∅` (line 571).

## C01 — The part letters cited as EC1's are the roadmap's own

EC1 states Lemma 4.5.2 (p. 551), Theorem 4.6.8 (p. 567) and Corollary 4.6.11 (p. 569) without lettered parts. The letters (a)–(d) and (a)–(c) are introduced in §§1.3, 5.3 and 5.4, which is fine there, but the Source line of §4.2 cites "Theorem 4.6.8 (c)–(d), p. 567", §4.1's route cites "Lemma 4.5.2 (c)–(d)", and the docstrings of `mu_coe_coe`, `mu_coe_top_of_interior`, `mu_coe_top_of_boundary`, `exists_ehrhartSeries_mul_prod`, `exists_quasipolynomial_latticeCount` and `rootMultiplicity_one_ehrhart` cite "EC1 Lemma 4.5.2 (b)" and the like. A reader holding the book finds no part (c).

Say once that the lettering is this roadmap's ("in the lettering of §5.3"), or cite the theorem without letters and name the clause (the pole order at `1`).

## C02 — "Mathlib's `IsPolytope` (Mathlib PR #42647)" names a declaration that the pinned Mathlib does not have

In Conventions, Polytopes (line 87), the name in code font reads as a library declaration. The pinned Mathlib has no `IsPolytope` in any namespace, so a reader who searches for it finds nothing, and the pull-request number will not mean anything to a later reader. The roadmap does not use the name anywhere else: `IsRationalPolytope` and `IsLatticePolytope` are stated directly with `convexHull`. Dropping the clause, or saying that the shape is the convex hull of a finite set as a definition proposed for Mathlib, makes the sentence true at the pin.

## C03 — `exists_quasipolynomial_latticeCount` bounds the period by the points of `s`, the README by the vertices

Theorem 4.6.8 (b) of §5.3 says the period divides `lcm_(α ∈ V) den α` over the vertex set `V`. The Lean statement takes any nonempty finite `s` of rational points and asks `N ∣ s.lcm den`. It is true (the vertices lie in `s`), but weaker: for `s = {0, 1/2, 1}` the hull is `[0, 1]`, the README gives period `1`, and the Lean statement is satisfied by `N = 2`. The companion `exists_ehrhartSeries_mul_prod` already carries the hypothesis that every point of `s` is an extreme point of the hull; the same hypothesis here makes the two agree.

## C04 — `latticeCount_zero` is a boundary case that holds for every nonempty set

`0 • P = {0}` for every nonempty `P`, so the statement uses nothing about rational polytopes (the hypothesis `hP` is not needed) and asks an implementer for no mathematics of the roadmap. §5.2 already states it in prose. If it is kept as a sanity check on the definition of `latticeCount` at `m = 0`, its docstring could say so.

## C05 — §5.2 uses the positive grading and the levels of §4.2, which its Needs line does not list

The item "the integer system of `P`" asserts that "the grading `α ↦ α_(t₀)` is positive on `E_Φ`" and that the completely fundamental elements "have levels `den α`"; both notions are defined in §4.2. The Needs line of §5.2 lists §§2.1, 3.2, 5.1 only. Adding §4.2 creates no cycle (§4.2 needs §§2.2, 3.1–3.2, 4.1).

## C06 — The pole-order statement of §4.2 does not need `E_Φ ≠ 0`

For `E_Φ = 0` the level series is `1`, a coprime pair with `G · D = N` has `D` constant, and the multiplicity of `1` is `0 = dim C_Φ`. So the hypothesis `hne` of `rootMultiplicity_one_levelSeries`, and "for `E_Φ ≠ 0`" in the pole-order item, can be dropped; the strict degree bound of the item before it does need it, as the README says.

## N01 — Five `<!-- UNVERIFIED … -->` comments remain in the README

They sit on the Barvinok locators of §§1.2, 2.1, 3.1, 3.2, 5.1, 5.3 and on the Handbook page range of the Ardila reference. A reader of the rendered page does not see them, and they are markers of the drafting process. The four Barvinok chapter page ranges agree with the publisher's contents page (Ch. 4 pp. 27–39, Ch. 13 pp. 107–120, Ch. 16 pp. 137–148, Ch. 18 pp. 155–165); the statements inside the chapters were not read (see the question below). Resolve each and remove the comment.

## N02 — Corollary 4.5.16 runs onto p. 559

The Source line of §4.1 gives pp. 557–558 for Lemma 4.5.13, Theorem 4.5.14 and Corollary 4.5.16; the two conditions of the corollary and its proof are on p. 559.

## N03 — The copied `MvPowerSeries.IsRational.frac` picks a presentation by choice

It reproduces the definition of SymbolicMethodAndCombinatorialClasses §2.4 as that roadmap states it, and the value does not depend on the presentation. Nothing is asked here beyond keeping the copy identical to the supplier's if that definition changes.

## Questions for the author

- §1.2 cites Barvinok, Ch. 16, pp. 137–148, for triangulations without new rays. The publisher's contents page gives that chapter the title "Decomposing a rational cone of an arbitrary dimension into unimodular cones", which is a different construction (it adds rays). Is a triangulation without new rays stated there, and where? I could not read the book: its text is behind the publisher's paywall.
- The Handbook page range pp. 102–105 for Ardila §5.4: which printed pages carry Theorem 5.4.1 and Proposition 5.4.2? I read the arXiv version only (pp. 88–91 there).

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| §1.1 boundary as union of facets | zero cone; ray; line `ℝ`; quadrant | `∂0 = ∅`; `∂ray = {0}`; line has no proper face, `∂ = ∅`; quadrant: two axes | agrees with "union of proper faces" | none |
| §1.2 triangulations; Lemma 4.5.1 | `C = 0`; square cone | `Φ = {0}`; two triangulations, `1+4+5+2 = 12` cones each | holds; pinned `Fan` is finite and closed under faces | none |
| §1.3 Lemma 4.5.2 and Euler relations | `d = 0`; quadrant; square cone with diagonal | `μ(0,1̂) = −1 = (−1)^(0−0+1)`; `μ(C,1̂) = −1`, rays and `0` give `0`; `1−2 = −1`, `μ(diag,1̂) = 1`; `1−4+5−2 = 0` | (c), (d) follow from the relations | none |
| §2.1 monoid, cone, slack variables | `Φ = (1,−1)`; `(1,1)`; `ι = ∅`; `t − 2a − s = 0` | `dim = 1 = 2−1`; `E = {0}`; `E = Ē = {0}`, `d = 0`; CF `(0,1,1),(1,2,0)` ↦ `(0,1),(1,2)` | holds | none |
| §2.2 (4.17), (4.18) | `C = 0`; quadrant; `(1,1,−1,−1)` | `1 = −(−1)·1`; `E = E_C`; `E_abd + E_bcd − E_bd` | holds | none |
| §3.1 Cor 4.5.8, Lemma 4.5.12 | `κ = ∅`; `((2,0),(0,1))`; dependent `((1,0),(1,0))` | `1 = 1`; `D = {(0,0),(1,0)}`, `D̄ = {(1,1),(2,1)}`, `1 + x₁`; 4.5.12 holds, truncated subtraction exact since `β ≤ ∑α` | holds | none |
| §3.2 Prop 4.5.10, Thm 4.5.11 | `(1,1,−2)`; `(0,0,1)`; `(1,1,−1,−1)`; `β = 0` | `D = {0,(1,1,1)}`, `E = (1+x₁x₂x₃)/((1−x₁²x₃)(1−x₂²x₃))`; `Ē = 0`, `D ∤ 1`; four factors, `d = 3`; `0 = 2·0` excluded | holds; leastness for `Ē` needs positivity | none |
| §4.1 Thm 4.5.14, Cor 4.5.16 | `(1,−1)`; `(1,1,−2)`; `Fin m` empty system; `ι = ∅`; `γ` with a negative coordinate | `x₁x₂/(1−x₁x₂) = −E(1/x)`; `Ē = (1,1,1)+E`; `∏x/(1−x) = (−1)^m ∏1/(1−x⁻¹)`; `1 = 1`; Lean set form never holds then | holds; Lean iff equivalent to the README's | none |
| §4.2 finiteness iff, degree bound, pole order | `(1,−1)` with `a = (−1,0)`, `(1,1)`, `(1,−1)`; `Fin 1`; `(1,1,−2)`, `a = (0,0,1)`; `E = 0` | finite, not positive; `1/(1−λ²)`, `deg 0 < 2`; `L(1,1) = 0`; `Ḡ(1−λ) = λ`, degree `1`; `(1+λ)/(1−λ)²`, multiplicity `2`; multiplicity `0` | holds | C06 |
| §5.2 cone over `P`, integer system | `P = ∅` description; `[0,1]×{0}`; `[0,1/2]`; a lattice point | monoid `{((0,c),0)}` against `∅`; positive part empty against `L_relint(2) = 1`; CF `(0,1),(1,2)`; `1` at every `m` | Check 1 misstates one set | R01 |
| §5.3 Thm 4.6.8, 4.6.9 | `[0,1/2]`; `{1/2}`; unit square; lattice point | `⌊m/2⌋+1`, `D = (1−λ)²(1+λ)`, `q(−3) = −1 = −L_relint(3)`; `1,0,1,0`, `q(−m) = L_relint(m)`; `(m−1)² = (−m+1)²`; `N = 1`, `0 < 1` | holds | C03 |
| §5.4 Cor 4.6.11, Prop 4.6.13, Cor 4.6.14 | `[0,1]`; triangle; `(0,0)–(2,2)`; point; `ι = ∅`, `P = ∅` | `1−m = −(m−1)`, printed form `2 ≠ 0`; `1/2`; `2m+1`, `ν = 2`; `p = 1`, `ν = 1`; `p = 0`, volume `0` | holds | none |
| §6.1 magic squares | `n = 0, 1, 2, 3` | `H_0 = 1`; `H_1 = 1`; `r+1`; `6, 21`; `S_3(1) = 4`; `H̄_2(2) = 1`, `H̄_2(1) = 0` | holds | none |
| §6.2 Lemma 4.6.1, Props 4.6.2, 4.6.4 | `n = 0, 1, 2, 3` | `CF(E_0) = ∅`; `H_1(−1−r) = H_1(r)`; `S_2(−2−t) = −S_2(t)`; `H_3`: `6, 21`, zeros at `−1, −2`; `S_3 = 1,4,11,23,42`, `S(−1) = S(−2) = 0`, `S(−3) = −1`; `J − I` is CF | holds | none |
| §6.3 Birkhoff polytope | `n = 1, 2, 3` | `dim Ω_1 = 0`, `L_relint Ω_1(0) = 1 ≠ H̄_1(0) = 0`; `ν(Ω_2) = 1`; `ν(Ω_3) = 1/8`; `dim Σ_n = C(n,2)` | holds | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.2 | ConeComplexesAndSubdivisions §1.4 | yes (main) | yes: the complex of a Tau Ceti fan | |
| 1.2 | ConeComplexesAndSubdivisions §2.1 | yes (main) | yes: subdivisions of the complex of `Ψ` are the fans `Φ` with `IsSubdivision Φ Ψ` | |
| 1.2 | ConeComplexesAndSubdivisions §8.1 | yes (main) | yes: simplicial subdivision with the same rays of a finite cone complex | |
| 1.3 | GradedPosetsAndGeometricLattices §1.1 | yes (this pull request) | yes: `GradeMinOrder ℕ`, graded of rank `n`, lengths of maximal chains | |
| 1.3 | MobiusFunctionsOfLattices §§1.1–1.2 | yes | yes: isomorphic intervals, finite products | boolean value derived from them |
| 3.2 | HadamardProductsAndDFiniteSeries §2.3 | yes | yes: `MvPowerSeries.IsRational` with `Q ≠ 0` | copy in the Lean file agrees |
| 4.1, 4.2 | SymbolicMethodAndCombinatorialClasses §2.4 | yes (this pull request) | yes: `invVars`, `invVars (1 − x^β)`, values of rational series, `invX` | |
| 5.3, 6.2 | SymbolicMethodAndCombinatorialClasses §§2.8–2.9 | yes (this pull request) | yes: quasipolynomials; products with `deg P < ∑ N_j`; multiplicities; reciprocity | §2.9 is over a field of characteristic `0`; used over `ℚ` |
| 5.4 | SymbolicMethodAndCombinatorialClasses §2.3 | yes | yes: the polynomial case | |

- Source locators checked at the text: EC1 (author's version of 15 July 2011; printed page equals page marker) 24 numbered statements (Lemma 4.5.1 to Corollary 4.6.14) and every page range of §§1.1–6.3; Beck–Robins 16 (printed page = marker − 16); Ardila 3 (arXiv v2); Stanley 1974 by its title page (Adv. Math. 14, 194–253).
- Library declarations at the pin: 20 of Tau Ceti located and 9 read (among them `TauCeti.Toric.Fan` with `finite_cones` and `mem_of_isFaceOf`, `IsToricCone`, `Fan.support_ofCone`, `Fan.IsSubdivision`, `PointedCone.fg_iff_dualFG` over an ordered field, `isConvexPolyhedron_and_isBounded_iff_convexHull`) and 14 of Mathlib located; `IsPolytope` is absent (C02).
- Cross-roadmap citations resolved: 9 supplier citations (table above), 2 consumers (TensorProductCombinatorics §1.5, ExponentialStructuresAndPartitionLattice), 3 scope references (GroebnerGeometry §§2.6–2.7, IntegerHullsAndChvatalGomoryCuts §1.4, TransferMatrixMethod, an open pull request).
- Dependency check: `depcheck: 52 roadmaps, 176 edges, 0 problem(s)`. Section check: `sections: 0 finding(s)`. Citation-sign check: 0 problems.
- Elaboration: `Suggested.lean` elaborates; 32 warnings, all `declaration uses sorry`; no `set_option`, no sorry'd data. One-tactic probe (`rfl`, `simp`, `infer_instance`) on a copy of the file: none of the 32 theorems closes.
- Signatures: the 66 elaborated types were compared with the README; the only binders not carried are `[DecidableEq ι]` and `[Fintype ι]` on declarations that do not use them; no hypothesis is lost.
- Downstream use: TensorProductCombinatorics §1.5 (enumeration of a simplicial lattice cone), 4 clauses: independent family → `LinearIndependent ℚ`; `M(α)` → `simplicialMonoid`; `D(α)` and its finiteness → `parallelepiped`, `parallelepiped_finite`; identity (4.24) → `genFun_simplicialMonoid_mul_prod`.
- Downstream use: ExponentialStructuresAndPartitionLattice (line-sum matrices), 2 clauses: magic squares of size `n` and line sum `r` with finiteness → §6.1; `H_n(r)` → `magicCount`.
- Downstream use: Ehrhart–Macdonald reciprocity (Summary), 4 clauses: rational polytope → `IsRationalPolytope`; counts → `latticeCount`, `relintLatticeCount`; quasipolynomial → copied `quasipolynomials` (SymbolicMethodAndCombinatorialClasses §2.8); identity → `relintLatticeCount_eq`.

Overlap check: read IntegerHullsAndChvatalGomoryCuts, CombinatorialConvexPolytopes, ScatteringDiagrams, DelaunayTriangulations, ConeComplexesAndSubdivisions, ToricWeakFactorization, and GroebnerGeometry §§2.6–2.7 (AnalyticToricGeometry not read); simplicial subdivision without new rays: ConeComplexesAndSubdivisions §8.1, cited; lattice-normalized measure on an affine span: GroebnerGeometry §2.7 in the difference lattice, here in `W ∩ ℤ^ι`, the difference stated in Scope; minimal Hilbert basis: IntegerHullsAndChvatalGomoryCuts §1.4; nothing else shared.

Source independence: 9 passages compared with 3 sources (EC1, Beck–Robins, Ardila), none shared beyond formulas; largest share EC1, 16 of 52 source-line citations (level with Beck–Robins); contents compared with EC1 §§4.5–4.6: independent (four layers divide §4.5, Ehrhart theory precedes magic squares, the order of §§1.2–4.2 is forced by their Needs lines); Barvinok not read.

Research link: The headline targets are Stanley's theorems on linear Diophantine systems (Stanley 1973, 1974) and the Ehrhart–Macdonald theory (Ehrhart 1962, Macdonald 1971), as EC1 §§4.5–4.6 and Beck–Robins Chs. 3–6 state them; GroebnerGeometry §2.7 and TensorProductCombinatorics §1.5 use lattice-point counts of this kind. Rests on the README's sources and the texts read.

Scope: mainstream mathematics — Stanley, Enumerative Combinatorics 1, 2nd ed. (Cambridge University Press, 2012; author's version read); Beck–Robins, Computing the Continuous Discretely, 2nd ed. (Springer, title page read); Stanley, Adv. Math. 14 (1974), title page read. Combinatorics; no source is the pull request author's.

## Not verifiable

- Barvinok, *Integer Points in Polyhedra*, Chs. 4, 13, 16, 18: only the publisher's contents page is readable; the chapter page ranges agree, the statements were not checked.
- Ardila, Handbook pp. 102–105: the Handbook's printing was not read; the arXiv numbering was.
- Stanley 1973 (Duke Math. J. 40), Ehrhart 1962, Macdonald 1971: cited without locators; texts not read.

Automatic checks set aside as false positives: the report of a change outside the roadmap folders, which is the classification file the repository requires for this pull request's edits to existing roadmaps; the report that `Fan.IsTriangulation` is declared nowhere, which is declared in this roadmap's `Suggested.lean`; nineteen reports of a lost section binder, all `[DecidableEq ι]` or `[Fintype ι]` on declarations that do not use the instance.

## Source issues

- **Misprint** in EC1 at Proposition 4.5.10 (iii), p. 555: the source says the element is not `nβ′` "for some `n ≥ 1`"; it should be for no `n > 1`, as in item (iv); affects a stated result.
- **Gap** in EC1 at the definition of completely fundamental elements, p. 555: the source says nothing excluding `β = 0` and takes `i ∈ ℙ` with `0 ≤ i ≤ n`; it should require `β ≠ 0` and `i ∈ ℕ`; affects nothing.
- **Misprint** in EC1 at §4.5, p. 553: the source says quasigenerators satisfy `α′₁ = q_i α′_i`; it should be `α′_i = q_i α_i`; affects nothing.
- **Misprint** in EC1 at Corollary 4.6.11, p. 569: the source says `i(P, n) = (−1)^d ī(P, n)`; it should be `i(P, −n) = (−1)^d ī(P, n)`; affects a stated result; corrected in print at the proof of Corollary 4.6.14, p. 570.
- **Misprint** in EC1 at the proof of Proposition 4.6.2, p. 562: the source says Corollary 4.6.16, the substitution `x_ij = 1` for `j > 1`, and zeros up to `H_n(n − 1)`; it should be Corollary 4.5.16, `i > 1`, and `H_n(−n + 1)`; affects nothing.
- **Gap** in EC1 at the proof of Theorem 4.6.9, p. 568: the source says the positive solutions of the system of `P` are the points over the relative interior; it should use facet inequalities in the affine span after a translation off the coordinate hyperplanes (fails for `[0,1] × {0}`); affects the proof.
- **Misprint** in Ardila at §5.4, before Proposition 5.4.2 (arXiv v2, p. 90): the source says the lattice is the union of the affine span and `ℤ^d`; it should be their intersection; affects nothing.

## For the human reviewers

- Licence: the README's Provenance section and the description say the Axiom formalization (github.com/AxiomMath/EnumerativeCombinatorics, commit 21382f1, Apache-2.0) was read. In five files of its `Polyhedral/` folder the names differ (`solMonoid`, `cfSet`, `paraSet`, `setGF`); `simplicialInterior` and `invVars` coincide.
- Not tested: Barvinok's book is cited in six Source lines and could not be read; wording and contents were not compared with it.
