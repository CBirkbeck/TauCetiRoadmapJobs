# Review of DoubleAffineHeckeAlgebras (pull request #4805 at 2b9aace)

**Verdict:** needs changes

**Summary.** Changes are needed: three findings, none of them a false formula. Every convention and closed formula that could be computed (the Y-operators, the eigenvalues and order for `E_a`, the comparison with `D_N^r`, the anti-duality, evaluation symmetry, principal evaluation and the Pieri coefficient) came out as the README states it for N ≤ 4. What blocks is that §2.1 asks for a "norm recurrence" for a scalar product the README never defines and names its intertwiner recurrences without stating them, that §3.3 states no alcove-walk formula and rests on theorems proved under a hypothesis `ℤ^N` does not satisfy, and that two sentences of the Koornwinder paragraph track Sahi's introduction clause by clause. There are six small corrections and four format notes; the two Macdonald books and Yip's thesis could not be read, and one licence question is left for a human.

## R01 (P2) — §2.1 asks for a "norm recurrence" although no scalar product on nonsymmetric polynomials is defined anywhere, and its intertwiner recurrences are named but not stated

An implementer cannot write these targets down: "Prove the rank-one and cyclic intertwiner recurrences, regularity at generic parameters, uniqueness and norm recurrence" (§2.1, line 68–69) gives no formula, and the README contains no form in which `E_a` has a norm. The only forms it mentions are the stable Hall form of MacdonaldPolynomials and, in §3.2, a "finite constant-term norm" of Macdonald 2003 that is called "a different form" and never written; §3.2 then uses "the adjoint recurrences" of this undefined form to reach the Hall norm.

The recurrences themselves are determined by the README's conventions, and I computed them (exact arithmetic, N = 2 up to degree 4 and N = 3 up to degree 3, q = 3/7, t = 5/2). With `y_j(a) = q^{a_j} t^{-l'_a(j)}`: for `a_i < a_(i+1)`, `t·E_(s_i a) = (T_i + (1-t)/(1 - y_(i+1)(a)/y_i(a)))·E_a`; and `E_(a_2,…,a_N,a_1+1) = q^{-a_1}·x_N·ω(E_a)`. At N = 2 the first gives `E_(1,0) = x_1 + q(t-1)/(qt-1)·x_2` from `E_(0,1) = x_2`, as the README says.

The smallest change: state the two recurrences in §2.1 (the ones above, or the author's own), with the non-vanishing of `1 - y_(i+1)/y_i` for generic q,t as the regularity claim; and either define the scalar product on Laurent polynomials whose norms are meant (its weight, the involution on q,t it uses, and that the `Y_i` are unitary or self-adjoint for it) and state the norm recurrence under each intertwiner, or remove "norm recurrence" from §2.1 and say in §3.2 which adjointness, for which form, the Hall-norm proof uses.

## R02 (P2) — §3.3 states no alcove-walk formula, and the Ram–Yip theorems it cites are proved for a lattice on which the finite Weyl group acts irreducibly, which `ℤ^N` under `S_N` is not

§3.3 asks to "Prove the nonsymmetric E-expansion by iterating the intertwiners, then obtain the symmetric formula" and gives the locators Theorems 2.2, 3.1 and 3.4 of arXiv:0803.1146v1. The theorem numbers are right (RamYip2008 lines 241, 311, 347). But §2.1 of that paper assumes that `W_0` acts irreducibly on `ℂ ⊗ 𝔥_ℤ` (RamYip2008 line 99), its worked cases are types A_1 and A_2 (§4), and its Hecke generators satisfy `T² = (t^{1/2} - t^{-1/2})T + 1` (line 201). The roadmap's lattice is `ℤ^N` with the central direction kept, its generators have eigenvalues `t, -1`, and its `E_a` are the eigenfunctions of §2.1. So the cited theorems do not state the result this section needs, and the section does not state it either: the reader is given neither the walks, nor the weight of a fold, nor the sum.

The smallest change: write the expansion in this roadmap's conventions (the set of walks for the minimal-length element attached to `a`, the weight of a positive and of a negative fold in terms of `q`, `t` and the root sequence, and the resulting sum for `E_a`, then for `P_λ`), and say that the passage from Ram–Yip's irreducible setting and normalization to `GL_N` is proved here, as §1.1 already says for Macdonald's presentation. One computed instance pins it: the two walks giving `E_(1,0) = x_1 + q(t-1)/(qt-1)·x_2` at N = 2.

## R03 (P2) — Two sentences of the Koornwinder paragraph follow Sahi's introduction clause by clause

The roadmap is published under the project's licence, so its sentences must be its own. The sentence beginning "Every symmetric Macdonald polynomial of classical type A, B, C, D and the two BC families is obtained from Koornwinder polynomials by a suitable limiting procedure" and the clause on Askey–Wilson polynomials that follows it (lines 148–151) reproduce, in the same order, the two sentences of Sahi1999 lines 27–32 (printed p. 267): the same opening four words, the same list of types, the same closing five words ("by a suitable limiting procedure"), then the one-variable case.

A version in the roadmap's own words, saying the same mathematics: "Koornwinder's family sits above the type-A polynomials of this roadmap. By van Diejen's degeneration results, which Sahi's introduction recalls (p. 267), the symmetric Macdonald polynomials of the root systems A_N, B_N, C_N, D_N and of both BC_N variants are limits of Koornwinder polynomials, and in one variable the family is that of Askey and Wilson."

## C01 — `Y_cross` holds by unfolding the definition of `Y`, so as a target it asks an implementer for nothing

With `Y_i = t^{i-N} T_i⋯T_(N-1) ω T_1^{-1}⋯T_(i-1)^{-1}`, the product `T_i^{-1} Y_i T_i^{-1}` is `t^{i-N} T_(i+1)⋯T_(N-1) ω T_1^{-1}⋯T_i^{-1} = t^{-1} Y_(i+1)` letter for letter: no relation of `CyclicData` is used, only that scalars are central. (A single `simp [Y]` does not close it, because of the list bookkeeping.) If it is kept as a check that the power of `t` in `Y` is the intended one, its docstring could say so; the statement that needs the relations is `Y_commute`.

## C02 — The module docstring of `Suggested.lean` does not say which headline theorems are not statable, nor what each lacks

It names "PBW/faithful polynomial models and nonsymmetric eigenfunctions" as README targets and is silent on the symmetrization to `P_λ`, the evaluation symmetry, the principal evaluation, Pieri and norm formulas, and the alcove-walk expansion. A reader cannot tell whether these were forgotten. One clause each would do: the formulas for `P_λ` need `P_λ` and `D_N^r`, which MacdonaldPolynomials §§1.1–1.2 plans and no pinned library has; `E_a` and the faithful representation need the Laurent-polynomial action of AffineHeckePolynomialRepresentations §1.3; PBW needs the affine quotient that roadmap transports.

## C03 — The Bruhat order and the symmetrizer's normalizing scalar, listed as needs without an owner, are in the pinned Tau Ceti

§2.1 needs "finite Bruhat order" and §2.2 "finite Hecke symmetrizer", and §2.2 asks to "compute its nonzero generic normalization"; none names a supplier, so they read as unowned. At the pin, `CoxeterSystem.BruhatLE` (`TauCeti/GroupTheory/Coxeter/Bruhat.lean`) is the order, and `TauCeti.TypeAHeckeAlgebra.parabolicEigenSum` with `parabolicEigenSum_q_mul_self` (`TauCeti/Algebra/TypeAHeckeAlgebra/Symmetrizer.lean`) is the symmetrizer with its quasi-idempotence scalar `∑ q^{2ℓ(w)}`; under `T_i = vU_i` (the library's `q` is this roadmap's `v`) that sum is `∑_w T_w` with scalar `∑_w t^{ℓ(w)}`. Cite them, and keep as this roadmap's own target only what is new: that the symmetrizer's image in the polynomial representation is the symmetric Laurent polynomials.

## C04 — The conventions fix `K = ℚ(q,v)` for every statement, while the Lean statements are over an arbitrary field and the supplier's `P_λ` lives over `ℚ(q,t)`

The relations, the commutation of the `Y_i` and PBW need only that `q` and `t` are units (the supplier says so for its own presentation), and `Suggested.lean` states `Y_commute` for any field `k` and any `q t : kˣ`; genericity is needed from §2.1 on. The conventions could say which statements hold over any commutative ring with `q, t` units and which need generic parameters, and that `P_λ` of MacdonaldPolynomials §1.2 is used after the base change `ℚ(q,t) → ℚ(q,v)`, `t ↦ v²`.

## C05 — "Roadmap suppliers were read at main commit `ee5214c…`" is not what a reader finds: neither supplier is on main

AffineHeckePolynomialRepresentations and MacdonaldPolynomials exist only at the heads of their own open pull requests; main has no folder of either name. The sentence (line 188) should say that they are cited as they stand at those heads, or be removed with the rest of that paragraph (N02).

## C06 — The description's sentence "The official topic checker accepts all four folders" does not describe this change

The pull request adds one folder (three files under `TauCetiRoadmap/DoubleAffineHeckeAlgebras/`). Text that would be right: "The topic checker accepts this folder."

## N01 — TeX-style exponents and subscripts outside code spans

Fifteen places (lines 11, 36, 40, 41, 49, 70, 91, 93, 97: `v^{-1}`, `π^{-1}`, `T_i^{-1}`, `t^{1-i}`, `q^{ν_i}t^{N-i}` and the like) are written with `^{…}` in running prose; put them in code spans or in Unicode.

## N02 — Process text in the README and a docstring

The section "Supplier baseline and native statements" records commit hashes, a toolchain version, "checked on OD only" and "the PR description"; the references say "the retrieved version"; the docstring of `CyclicData` says "before its roadmap supplier has been implemented". A reader a year on needs none of it.

## N03 — Form of `Suggested.lean`

`Y` has no docstring; the module docstring has no title and does not say that the README is the roadmap; none of the four Lean names (`CyclicData`, `Y`, `Y_commute`, `Y_cross`) appears in the README, so §1.2 cannot be matched to its formal statements.

## N04 — Typography

Missing spaces in several places ("indices1≤i≤N", "on1", "Theorem2.2", "CUP2003", "pp45–48", "Mathematics150"); and `l'` denotes the co-leg in §3.2 and `l'_a(i)` in §2.1 (they agree on partitions; a word saying so would help).

## Questions for the author

- §3.2 says Macdonald 1995 VI.6 proves "the symmetric evaluation (6.17)". Is (6.17) the formula displayed in §3.2 for `P_λ(1,t,…,t^{N-1})`, or the specialization with a free parameter `u`, the displayed one being (6.11)? I could not read the book (no legal copy found).
- The locators (4.7.4)–(4.7.5) and (2.7.5) of Macdonald 2003, and the statement that its weights in (2.7.5) are `-a`: same obstacle. The printed page ranges given in the references are consistent with the publisher's chapter page ranges, which is all I could compare.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.1 cyclic relations hold in the polynomial model (sample) | `π f = f(x_2,…,x_N,x_1/q)`, N=1..4 | `πX_Nπ⁻¹=q⁻¹X_1` by hand; N=2: `π²` scales both variables by `q⁻¹`, commutes with `T_1` | holds | none |
| 1.2 `Y_i` commute (sample; Lean `Y_commute`) | N=2,3 abstractly; N=1..4 on monomials, q=3/7,t=5/2 and q=−2/3,t=7/5 | N=2: both products `ω²`; N=3: `T_1T_2T_1T_2⁻¹ω²` vs `T_2T_1ω²`, equal by braid; numerics all equal | holds | none |
| 1.2 `T_i⁻¹Y_iT_i⁻¹=t⁻¹Y_(i+1)` (Lean `Y_cross`) | general N by unfolding; N≤4 numerically | exponents `i−N` and `i+1−N` differ by one; equal on all test monomials | holds by definition | C01 |
| 1.2 `Y_i(1)=t^{1-i}` | N=2,3,4, t=5/2 | `[1, 2/5, 4/25, 8/125]` both sides | holds | none |
| Example N=1: `Yf(x)=f(qx)`, `YX=qXY` | q=3/7 | `Y x = (3/7)x`; from `πXπ⁻¹=q⁻¹X`, `π⁻¹X=qXπ⁻¹` | holds | none |
| Example N=2: `Y_1=t⁻¹T_1ω`, `Y_2=ωT_1⁻¹` | Lean `Y` at n=1 unfolded in a probe copy of the file | `Y d 0 = t⁻¹·T_0·π⁻¹`, `Y d 1 = π⁻¹·T_0⁻¹` both elaborate by `simp` | agrees with README | none |
| Lean `Y` at n=0 | probe copy of the file | `Y d 0 = π⁻¹` | the quantum-torus case | none |
| Example `t^{r(N-1)}e_r(Y)=D_N^r` on symmetric polynomials | N=2,3, all r, `m_λ` for λ=∅,(1),(2),(11),(21) | equal in every case; N=2,r=2 on 1: `5/2 = t` | holds | none |
| 2.1 order and eigenvalues (sample) | all compositions: N=2 deg≤4, N=3 deg≤3, N=4 deg≤2 | joint eigenvector with eigenvalues `q^{a_i}t^{-l'_a(i)}` exists in span of `x^a` and `x^b`, `b≺a`, every case | holds | none |
| 2.1 `E_(0,1)=x_2`, `E_(1,0)=x_1+q(t-1)/(qt-1)x_2` | symbolic by hand; q=3/7,t=5/2; q=−2/3,t=7/5 | coefficient 9 = 9; 4/29 = 4/29; reversed Bruhat direction would need `(1,0)≺(0,1)`, false here | holds; order direction pinned | none |
| 2.1 intertwiner recurrences (unstated) | N=2 (4+10 cases), N=3 (6+10) | `tE_(s_i a)=(T_i+(1-t)/(1-y_(i+1)/y_i))E_a`; `E_(a_2..a_N,a_1+1)=q^{-a_1}x_Nω E_a` | both hold | R01 |
| 2.2 symmetrization to `P_λ` (sample) | eigenvalue match via `D_N^r` row; N=2,3 | `e_r(q^{λ_i}t^{N-i})` on both sides | consistent with MacdonaldPolynomials §1.1 diagonal | C03 |
| 3.1 anti-isomorphism φ (sample) | N=1..4, images of all relations with `φ(π⁻¹)=t^{N-1}X_1⁻¹T_1⁻¹⋯T_(N-1)⁻¹` | reversed relations hold on all test monomials; N=1: `Y⁻¹X⁻¹=qX⁻¹Y⁻¹` | holds | none |
| 3.1 evaluation symmetry | N=2, λ,μ ∈ {∅,(1),(2),(11),(21)}, usual and inverse points | all 10 pairs equal at both point sets | holds | none |
| 3.2 principal evaluation (sample) | N=2: λ=(1),(2),(2,1) | `1+t`; `329/4 = 329/4`; `35/4 = 35/4` | holds | none |
| 3.2 Pieri coefficient | μ=(1), r=1, λ=(1,1),(2) | `(1-q)(1+t)/(1-qt)` from `e_1²` expansion and from the product; `1` for (2) | holds | none |
| 3.2 Hall norm | λ=(1); `b_λ` direction | `(1-q)/(1-t)` = `⟨p_1,p_1⟩` of the supplier's form | holds | none |
| 3.3 alcove walks (sample) | Ram–Yip Thm 2.2, 3.1, 3.4 opened | numbers right; standing hypothesis irreducible `W_0`-action; `T²=(t^{1/2}−t^{−1/2})T+1` | source setting differs | R02 |
| Koornwinder paragraph | Sahi p. 267–268, §3 | six parameters, pages and section right; two sentences track the source | wording | R03 |

Downstream use: joint eigenfunctions `E_a` (§2.1), 6 clauses: `Y_i` → §1.2 and Lean `Y`; `T_i` on Laurent polynomials → AffineHeckePolynomialRepresentations §1.3; π-action → §1.2; order ≺ → §2.1 with pinned `CoxeterSystem.BruhatLE`; `l'_a` → §2.1; generic q,t → Conventions.
Downstream use: `P_λ` as normalized symmetrization and `D_N^r = t^{r(N-1)}e_r(Y)` (§2.2), 4 clauses: symmetrizer → pinned `parabolicEigenSum`; `P_λ` → MacdonaldPolynomials §1.2; `D_N^r` → MacdonaldPolynomials §1.1; normalization → monicity.
Downstream use: closed Hall norm and principal evaluation (§3.2; MacdonaldPolynomials §2.3 names them as owned here), 4 clauses: `P_λ` → MacdonaldPolynomials §1.2; Hall form → MacdonaldPolynomials Conventions; arm and leg → §3.2; generic field → Conventions with the base change of C04. Not statable at the pins without the supplier's carriers (C02).

Overlap check: read FiniteGelfandPairsAndZonalPolynomials, MacdonaldPolynomials, AffineHeckePolynomialRepresentations; closed evaluation, norm and Pieri formulas, `E_a` and alcove walks: owner DoubleAffineHeckeAlgebras (MacdonaldPolynomials hands them down); `P_λ`, `D_N^r`, Hall form: owner MacdonaldPolynomials; `X,T` generators and the Demazure–Lusztig action: owner AffineHeckePolynomialRepresentations; nothing shared with FiniteGelfandPairsAndZonalPolynomials, which states it takes no norm formula from here.

Source independence: 7 passages compared with 2 sources (Sahi1999, RamYip2008), one shared (R03); largest share Macdonald2003, about 19 of 35 locators; contents compared with Macdonald2003 at chapter level only (publisher's contents page): Layer 1 draws on Ch. 3–4, Layer 2 on Ch. 5, Layer 3 on Ch. 5 with Macdonald1995 VI and Ram–Yip, no one-to-one run; its section list and text could not be read.

Research link: Layers 1–3 are the type-`GL_N` case of Cherednik's double affine Hecke algebra route to Macdonald's conjectures, and §3.3 is the Ram–Yip (2008) alcove-walk formula generalizing Haglund–Haiman–Loehr; rests on the README's references and the introduction of RamYip2008.

- Source locators checked against the text: 5 (Ram–Yip Theorems 2.2, 3.1, 3.4; Sahi Introduction pp. 267–268 and §3).
- Library declarations opened at the pin: `CoxeterSystem.BruhatStep`, `CoxeterSystem.BruhatLE` (`TauCeti/GroupTheory/Coxeter/Bruhat.lean`); `parabolicEigenSum`, `parabolicEigenSum_q_mul_self`, `parabolicEigenSum_neg_inv_mul_self` (`TauCeti/Algebra/TypeAHeckeAlgebra/Symmetrizer.lean`).
- Cross-roadmap citations resolved at the suppliers' open heads: AffineHeckePolynomialRepresentations §§1.1, 1.2, 1.3; MacdonaldPolynomials §§1.1, 1.2, 2.1, 2.2; all exist with the cited content.
- Dependency check: `depcheck: 50 roadmaps, 193 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean`: two `sorry` warnings and nothing else; `#check @name` on all four declarations, no binder lost.
- One-tactic probe: `simp [Y]` closes neither theorem; the three unfoldings of `Y` at n = 0, 1 elaborate.
- Automatic checks: all passed except the TeX-syntax scan (N01); no change outside the folder.
- No `set_option`, no sorry'd data, no import of another roadmap.

## Not verifiable

- Macdonald, *Affine Hecke Algebras and Orthogonal Polynomials* (2003): every locator of §§1.1, 1.2, 2.1, 2.2, 3.1, 3.2 into it; no legal copy (publisher's page is not open).
- Macdonald, *Symmetric Functions and Hall Polynomials* (1995), VI.6 and VI.9, equations (6.17), (6.19), (6.24): no legal copy (publisher's page refused).
- Yip's 2010 thesis, Chapter 2: no legal copy found.
- Cherednik's lecture excerpt, Definition 5.1 and (5.22): the only copy named is on another person's website, which is not a place I may read it from.
- So of the seven sampled targets, the source locators of 1.1, 1.2, 2.1, 2.2, 3.1 and 3.2 were not checked against the text; their mathematics was checked by computation (table above).

## Source issues

- none

## For the human reviewers

- Licence: the README cites a lecture excerpt by I. Cherednik "hosted on Arun Ram's website" (`TauCetiRoadmap/DoubleAffineHeckeAlgebras/README.md` lines 182–184), a third party's copy; it is used only as a convention check.
- Not tested: Macdonald2003, the source with the largest share of locators (about 19 of 35), could not be read; wording and section-level arrangement were not compared with it, only its chapter list.
- Scope: the README credits drafting to an AI system ("sol 6.1", lines 199–200); the subject itself has a refereed literature (Macdonald 1995, 2003; Sahi, Annals 1999).
