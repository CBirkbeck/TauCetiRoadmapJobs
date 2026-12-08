# Review of VertexOperatorAlgebrasAndTensorCategories (pull request #4691 at 572939d)

**Verdict:** needs changes

**Summary.** Changes are needed: two findings, both about the genus-one layer and its use. Layer 5 states Zhu's modular invariance with no hypotheses, and under the only hypotheses in scope there (C₂-cofinite, nonnegatively graded) the statement about ordinary traces is false; and the route to Huang's rigidity in 10.1 uses the Verlinde formula and the modular invariance of traces of products of intertwining operators, which the README states nowhere and schedules after rigidity. The hypotheses of both headline theorems, the HLZ assumptions, the higher Zhu formulas and the restricted higher-level correspondence agree with the sources. There are six small corrections and three format notes, none blocking, and two points for the human reviewers (the relation to the Lean_VOA repository, and that no human mathematical review is claimed).

## R01 (P2) — Layer 5 states Zhu's modular invariance without its hypotheses, and for a C₂-cofinite algebra that is not rational the span of ordinary traces is not modular invariant

Sections 5.2 and 5.3 ask for the "trace-span/modular transformation of the selected ordinary family" and "complete Zhu modularity for the stated ordinary trace family" (lines 317–323). No sentence of Layer 5, its *Needs* line or the Conventions says which vertex operator algebra and which family is meant. The nearest standing hypotheses are those of Layer 4 and of 5.4, "nonnegative grading and C₂ without adding CFT or semisimplicity". An implementer who reads 5.3 with those proves a false statement; one who guesses Zhu's hypotheses cannot tell whether complete reducibility of ℕ-gradable weak modules or semisimplicity of `A(V)` is wanted.

Miyamoto's introduction (math/0209101v2, §1) records the hypotheses: Zhu's theorem assumes `A(V)` semisimple and V C₂-cofinite, and when `A(V)` is not semisimple the space of one-point functions need not be spanned by the trace functions of modules, which is why pseudo-traces are introduced. So "ordinary traces span an `SL₂(ℤ)`-stable space" fails in the generality of 5.4.

The smallest change: open 5.2–5.3 with the hypotheses (V nonnegatively graded, C₂-cofinite, and either `A(V)` semisimple or every ℕ-gradable weak module completely reducible, whichever the roadmap means, with the comparison of 4.2b if both are used), name the family (the finitely many irreducible ordinary modules up to isomorphism), state the conclusion (for `v ∈ V_[k]` the span of `tr_W o(v) q^(L(0)−c/24)` over that family is stable under the weight-k slash action), and add the locator in Zhu's paper. A negative-control Check would fit: without semisimplicity the conclusion is the pseudo-trace statement of 5.4, not this one.

## R02 (P2) — Rigidity in 10.1 is scheduled before the Verlinde formula it is proved from, and the modular invariance of traces of intertwining operators behind that formula is not a target

The statement the roadmap exists for is Huang's theorem, and its clause "rigid" has no complete provider. Section 10.1 asks for evaluation, coevaluation and the triangle identities from Layers 5, 6, 8 and the ordinary case of 9.2. Layer 5 treats traces of modules only (5.1–5.3), and the comparison of the genus-one S with the categorical S and "the Verlinde consumers" appear in 10.3, after 10.1, with no statement.

Huang's proof runs the other way. The introduction of math/0502533v2 (p. 3) says rigidity is proved using a consequence of the Verlinde formula of his paper *Vertex operator algebras and the Verlinde conjecture*, and nondegeneracy from a formula obtained from the same source; §2 says that the Verlinde conjecture rests on his results on intertwining operators and on the modular invariance of the space of q-traces of products of intertwining operators (*Differential equations and intertwining operators*; *Differential equations, duality and modular invariance*). None of the three papers is in the References, and the two-point genus-one theory they contain is not a consequence of Zhu's theorem for modules.

The smallest change: add, before 10.1, a target stating under the headline hypotheses (i) convergence and modular invariance of q-traces of products of intertwining operators among irreducible modules, and (ii) the Verlinde formula in the form 10.1 uses (the action of S diagonalises the fusion rules; the relevant fusing-matrix entries are nonzero), each with its locator in those papers; list that target in the *Needs* of 10.1; and keep in 10.3 only what follows rigidity (nondegeneracy, the identification of the categorical S). I did not open the three papers, so I give no theorem numbers for them.

## C01 — No statement carries a locator where it is made, and several locators that exist are missing from the References

A reader cannot match a target to its source: the layers contain two locators in all (Miyamoto in 5.4, HLZ VIII §12 in 9.1), and Layers 0, 1, 6, 8 and 10 none. The numbers I checked and that could be placed at the claims: Huang math/0502533v2, Theorem 1.1 (braided tensor category), Theorem 3.8 (rigidity), Theorem 4.6 (modular tensor category) for 10.1–10.3; HLZ VIII, Assumptions 12.1–12.2 and Theorem 12.15 for 9.1–9.2, with Remark 12.3 for the sufficient conditions 8.1 uses; HLZ VI Assumption 10.1 for 9.1; McRae Proposition 2.11 for the equivalence in 4.1 and his §2.3 for the passage of 9.3 from positive energy to ℕ-graded (Huang's 0712.4109 assumes positive energy, Definition 2.5 and Corollary 3.9); Dong–Li–Mason (2.1)–(2.2), Theorems 2.3, 4.9–4.11 for 2.4, 3.4 and 4.2b; Barron–Vander Werf–Yang Theorems 3.1, 3.7, 3.11 and Corollary 3.13 for 3.4. The local-system construction of 1.5 and the ordinary tensor product of 6.2 cite nothing.

## C02 — "Miyamoto's §§5.5, 5.8–5.10" are theorem numbers, not sections

In 5.4 (line 330) and in the References (line 576) the items are Theorem 5.5, Theorem 5.8, Theorem 5.9 and Corollary 5.10 of math/0209101v2; the paper has no sections with those numbers. Write "Theorems 5.5, 5.8, 5.9 and Corollary 5.10".

## C03 — Section 2.4 restricts the higher Zhu algebras to nonnegatively graded V, which the source does not, and the neighbouring sections do not either

Dong–Li–Mason define `A_n(V)` for an arbitrary vertex operator algebra (q-alg/9612010, §2, opening), 2.1 treats negative weights explicitly and 3.0 builds the mode Lie algebra for every bounded-below integer grading. As written, 3.4 for a general V has no `A_n` to induce from. Either state 2.4 for the general conformal VOA of 0.1, or say in one clause what fails without nonnegativity.

## C04 — The Heisenberg example of 4.0 does not need a nonzero level

At level zero the rank-one Heisenberg vertex algebra is the commutative one on `ℂ[a_(−1), a_(−2), …]` with `T a_(−n) = n a_(−n−1)`; `C₂` is the ideal generated by the `a_(−n)`, `n ≥ 2`, and the quotient is again `ℂ[a_(−1)]`, infinite-dimensional. Drop "nonzero-level", or say the example is stated at nonzero level only because that is where 0.3 gives a conformal vector.

## C05 — Layer 8 proves convergence "for each selected category" without naming the hypotheses

Section 8.2 (lines 395–398) lists convergence, continuation and regular-singular expansion with no vertex operator algebra and no class of modules. The two cases the roadmap uses have exact published conditions (HLZ VIII, Remark 12.3): trivial gradings with every object C₁-cofinite and quasi-finite-dimensional, or a semisimple category with finitely many irreducible objects, all C₁-cofinite. State 8.2 once for each, so that 9.3 and Layer 10 can cite a statement.

## C06 — The module docstring of `Suggested.lean` says no formal vertex-algebra carrier exists, while a supplier's file declares one

"Neither library has the canonical formal vertex-algebra state carrier" is true of the pinned libraries, but `TauCetiRoadmap/AffineLieAlgebras/Suggested.lean` on main declares the structure `FormalVertexAxioms`, the carrier this roadmap names as its base. The headlines remain unstatable here, since a roadmap file may not be imported and conformal, module and intertwiner carriers are still absent; the docstring would be accurate if it said that.

## N01 — Two Mathlib names lack their namespace

`normalizedDerivOfComplex` and `serreDerivative` (line 501) are `Derivative.normalizedDerivOfComplex` and `Derivative.serreDerivative` in `Mathlib/NumberTheory/ModularForms/Derivative.lean`.

## N02 — Time-bound wording

The docstring of `Suggested.lean` records the toolchain and two commit hashes and ends "Target signatures are added … as their prerequisite APIs become available"; the README speaks of "older status comments" of the provenance repository (line 541). These describe a moment, not the mathematics.

## N03 — A Check for the Zhu products would catch the usual slips

For 2.1: `u∘1 = (L(−1)+L(0))u` and `u*1 = u`, both by the two-term residue (`Σ_i C(wt u, i) u_(i−2) 1 = u_(−2)1 + wt(u)·u_(−1)1`); an exponent `wt(u)−1` or a denominator `z` in the circle product fails the first.

## Questions for the author

- In 5.4, "the required symmetric finite algebra": which statement supplies the symmetric linear function on the finite-dimensional algebra from which pseudo-traces are taken, and under which hypothesis on V? Miyamoto's Corollary 5.10 is deduced from his Theorem 5.5, so the rational-weight bridge of 5.5 depends on it. I did not read the later literature on this point and could not decide whether Theorem 5.5 can be cited as it stands.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| Check of 4.0 (commutative B, T = 0) | `Y(a,z)b = ab` | `a_(−1)b = ab`, `a_(n)b = 0` otherwise; `C₂ = 0`; quotient B; bracket `a_(0)b = 0` | true; fails for a `u_(−1)` definition of C₂ (quotient 0) | none |
| 4.0 Heisenberg not C₂-cofinite | level 1; level 0 | both: `R_V = ℂ[a_(−1)]`, classes of `a_(−1)^n 1` independent | true; hypothesis unused | C04 |
| 4.0 Poisson quotient | `u_(−m)v`, m ≥ 2; degree | `u_(−m)v = ((T^(m−2)u)/(m−2)!)_(−2)v`; `wt(u_(0)v) = wt u + wt v − 1` | true | none |
| 2.1 Zhu products | u arbitrary, v = 1; wt u < 0 | `u∘1 = u_(−2)1 + wt(u) u_(−1)1 = (L(−1)+L(0))u`; `u*1 = u`; sum finite by truncation | true | N03 |
| 2.4 higher Zhu formulas | against DLM (2.1), (2.2); n = 0 | exponents `wt u + n`, `z^(2n+2)`, `z^(n+m+1)`, sign `(−1)^m C(m+n,n)` agree; n = 0 gives 2.1 | true; generality narrower than source | C03 |
| 2.3 Ω_n | against DLM/BVY convention | `m ≥ wt u + n` ⇔ `u_(wt u −1+k)`, k > n | agree | none |
| Worked example, trivial VOA `ℂ1` | n arbitrary | `1∘_n 1 =` coeff of `z^(2n+1)` in `(1+z)^n = 0`; `1*_n 1 = 1`; `Ω_n(M) = M`; `Ω_1/Ω_0 = 0` | true | none |
| 1.1 bottom recovery | S = 0; S ≤ N(0) zero-mode stable | G = span `u_(n)s`; level-0 part = `o(u)s ∈ S` | true (uses one-mode spanning of generated submodules) | none |
| 3.4 restricted higher correspondence | BVY Thm 3.1, 3.7, 3.11, Cor 3.13 | conditions j = n, n−1; `w = 0 ⇔ Vw ∩ W(n) = 0`; no nonzero submodule factoring through `A_(n−1)` | agree | none |
| 4.1 equivalence gr.-restricted = f.g. weak | McRae Prop 2.11 | hypotheses: ℕ-graded, C₂-cofinite; no `V_0 = ℂ1` | agree | locator, C01 |
| 5.5 rational weights | Miyamoto Cor 5.10 | hypothesis `V = ⊕_(m≥0) V_m`, C₂-cofinite | agree | C02 |
| 5.3 Zhu modularity | hypotheses in scope: C₂, ℕ-graded | Zhu needs `A(V)` semisimple (Miyamoto §1); otherwise traces need not span | hypotheses missing | R01 |
| Headline: Huang's theorem (Summary) | math/0502533v2 abstract, Thm 4.6 | simple; `V_(n) = 0` n<0, `V_(0) = ℂ1`, `V′ ≅ V`; ℕ-gradable weak modules completely reducible; C₂-cofinite | hypotheses agree; route incomplete | R02 |
| Headline: HLZ theorem (9.1–9.2) | HLZ VI Assumption 10.1; VIII 12.1, 12.2, Thm 12.15 | seven items of 10.1, `V ∈ C`, expansion and triple convergence; additive braided monoidal, tensor if abelian | agree | none |
| Headline: C₂ category (7.2, 9.3) | Huang 0712.4109; McRae §2.3 | Huang: positive energy; McRae: extends to ℕ-graded C₂-cofinite | supported at stated generality | locator, C01 |
| Conventions, genus one | Mathlib at the pin | `D = (2πi)⁻¹ d/dτ`, `serreDerivative k F = D F − k/12·E₂·F` | agree | N01 |

- Downstream use: Huang's modular tensor category, 6 clauses: hypotheses → Summary; tensor product → 6.2–6.3; associativity and braiding → 8, 9.2; rigidity → 10.1, route lacks Verlinde formula (R02); twist → 10.2; nondegeneracy → 10.3 with the same gap.
- Downstream use: braided tensor category of grading-restricted generalized modules of an ℕ-graded C₂-cofinite V, 5 clauses: category and finiteness → 4.1; product → 7.2; closure → 7.3; analytic conditions → 8 (C05); real weights → 5.5 and coherence → 9.2–9.3.
- In Lean: no headline statable; the docstring's reasons hold at the pins (only `VertexOperator`, locality and derivative in `TauCeti/Algebra/Vertex`), with the qualification of C06.
- Source locators checked against the text: 33 (Huang 2005: 4; Huang 2007: 4; McRae: 3; Miyamoto: 6; Barron–Vander Werf–Yang: 5; Dong–Li–Mason: 4; Gaberdiel–Neitzke: 2; HLZ II, VI, VII, VIII: 5).
- Library declarations opened: `Derivative.normalizedDerivOfComplex`, `Derivative.serreDerivative` (Mathlib), `VertexOperator.IsLocalOfOrder`, `VertexOperator.derivative` (Tau Ceti).
- Cross-roadmap citations resolved: AffineLieAlgebras A6.1, A6.2, A8.1; RepresentationTheory; PivotalSpherical; ModularFormsPartII, all on main.
- Automatic checks: all passed. Dependency check: `depcheck: 45 roadmaps, 192 edges, 0 problem(s)`. Elaboration of `Suggested.lean`: no message (the file has no declaration, so no `sorry` warning and no signature to compare; the one-tactic probe has nothing to act on).
- Overlap check: read AffineLieAlgebras, PivotalSpherical, ModularFormsPartII, RepresentationTheory (the three closest-roadmap lists are empty); formal vertex algebras, their modules, the Sugawara vector and Fock algebras are owned by AffineLieAlgebras and cited, nothing else shared.

Source independence: 9 passages compared with 8 sources, none shared beyond hypothesis lists and formulas; largest share Miyamoto math/0209101v2, 7 of 23 locators; contents compared with Miyamoto: independent (its material enters only 4.1 and 5.4–5.5). The Lean_VOA repository named as provenance was not read.

Research link: Layer 10 is Huang's theorem (2005/2008) that modules of a rational C₂-cofinite VOA form a modular tensor category; Layers 7–9 are Huang–Lepowsky–Zhang (2010–11) and Huang (2007), used by McRae (2021) for rationality of C₂-cofinite W-algebras. Rests on the README's references and the texts read.

## Not verifiable

- Zhu, JAMS 9 (1996): not fetched; its hypotheses are taken from Miyamoto's account of them.
- Frenkel–Huang–Lepowsky, Mem. AMS 104: not read; cited without a locator.
- Huang's three papers behind R02 (Verlinde conjecture; two on differential equations): not opened; their role is taken from Huang math/0502533v2.
- Carnahan–Miyamoto, Lemma 3.3: known only through McRae §2.3.
- Ownership against open pull requests was checked by searching their READMEs for the objects (Zhu algebra, vertex operator algebra, intertwining operator, modular tensor category, C₂-cofinite, Verlinde); no other roadmap plans them.

## Source issues

- none

## For the human reviewers

- Licence: the README (Secondary provenance) and the description say the plan is based on the Popov–Rastelli Lean_VOA repository (Apache 2.0, pinned commit) and list its module names; the repository was not read, so the layers were not compared with its layout.
- Not tested: `Suggested.lean` has no declaration, so nothing could be compared with that repository's Lean statements.
- The description says the text was written by an AI model at the contributor's direction and that no human or expert mathematical review is claimed.
