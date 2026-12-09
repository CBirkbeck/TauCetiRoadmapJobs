# Review of DoubleAffineHeckeAlgebras (pull request #4805 at 36ddf2f)

**Verdict:** needs changes

**Summary.** Changes are needed, for one finding: the alcove-walk expansion that §3.3 now displays is false in this roadmap's own conventions. At N = 2 it does not return the `E_(1,0)` of §2.1 (the Check beside it claims it does) nor `E_(2,0)`; it returns those polynomials with q and t inverted. Everything else that could be computed came out as stated for N ≤ 4: the relations, the Y-operators, the order and the two intertwiner recurrences for `E_a`, the comparison with `D_N^r`, evaluation symmetry, principal evaluation, Pieri and the Hall-norm route. The three findings of the previous review are repaired except for this formula. There is one small correction and two format notes; the two Macdonald books could not be read, which is left to the human reviewers.

## R01 (P1) — The alcove-walk sum of §3.3 does not give the `E_a` of §2.1: at N = 2 it gives `E_(1,0)` and `E_(2,0)` with q and t inverted, and the Check that it reproduces `E_(1,0)` is false

An implementer who proves the displayed expansion proves a formula for a different polynomial, and the Check written to pin the convention ("the negative-fold term contributes `q(t-1)/(qt-1)x₂`", line 205–206) cannot be obtained from the formula above it.

Take N = 2 and a = (1,0). The minimal element is `s_1 r = r s_0`, so g = r, the word is the single affine reflection, `β_1 = -α_1 + δ`, and `c_1 = q·t^⟨α_1,ρ⟩ = qt`. There are two walks. The unfolded one ends at translation by (1,0), with trivial finite direction: it contributes `x_1`, and `C_a = 1`. The folded one ends at `r`, translation (0,1) with finite direction `s_1`, so its weight is `v^1` times a fold multiplier: `(1-t)/(1-qt)` if the fold is positive, `qt(1-t)/(1-qt)` if negative. §2.1 has `q(t-1)/(qt-1) = q(1-t)/(1-qt)`. At q = 3/7, t = 5/2 the three numbers are 21, 45/2 and 9; no monomial `c_1` and neither sign makes them agree. The first, `(1-t)/(1-qt)`, is §2.1's coefficient after `q ↦ q⁻¹, t ↦ t⁻¹`. The same happens at a = (2,0) (g = r², word `s_1 s_0`, `c_1 = q²t`, `c_2 = qt`): the coefficient of `x_2²` in the `E_(2,0)` built from §2.1's recurrences is `q²(1-t)/(1-q²t)` (−27/53 at the same q, t), while the displayed sum gives `(1-t)/(1-q²t)` or `q²t(1-t)/(1-q²t)` (−147/53 or −135/106). The cause is that the sum is Ram–Yip's Theorem 3.1 with `t^{1/2}` renamed `v`, while this roadmap's `π`, q-shift and `Y_i` are the inverse of the convention in which that theorem holds.

The smallest change that I could confirm on both instances (all four walks of `E_(2,0)`, both coefficients, at two values of (q,t)): weight each walk by `v^(-ℓ(φ(p)))` instead of `v^ℓ(φ(p))`, take `C_a = v^(-ℓ(m_a))`, and keep the two multipliers `v⁻¹(1-t)c_k/(1-c_k)` and `v⁻¹(1-t)/(1-c_k)`; the single fold in `E_(1,0)` then carries the first of them and gives `v⁻¹·v⁻¹(1-t)qt/(1-qt) = q(1-t)/(1-qt)`. Whichever form is chosen, the Check should list its walks with endpoint, finite direction and multiplier, so that it tests the formula; `E_(2,0) = x_1² + A·x_1x_2 + q²(1-t)/(1-q²t)·x_2²` is a second instance that separates the two conventions. The symmetric formula for `P_λ` inherits the correction through `C_λ` and the walk weights.

## C01 — §3.3 does not say which side of a wall is positive, so "positive fold" and "negative fold" are not determined

The two fold multipliers differ by the factor `c_k`, and the text fixes the sign of a fold only by "relative to the periodic orientation" (line 169–170) without saying which of the two orientations is meant; "its length-zero sheet" for the starting alcove g is also not a term of the literature. One sentence would do: the walk starts at the alcove of g, and a fold at the wall `H_(γ,j)` is positive when the walk stays on the side where (say) `⟨x,γ⟩ > j`, with the N = 2 walk for (1,0) named as positive or negative accordingly.

## N01 — `b_λ` stands for two things in §3.2

`b_λ(s)` is the explicit local ratio used in the Pieri coefficient, and `b_λ` in "obtain `b_λ=H_λ⁻¹`" is the supplier's scalar `⟨P_λ,P_λ⟩⁻¹`; a clause saying that the result is `b_λ = ∏_s b_λ(s)` would make the Pieri formula and the norm formula visibly consistent.

## N02 — Two sentences describe how the text came about

"rather than replaced by a guessed later theorem number" (References) and "These headlines are not hidden behind opaque stand-ins at the native pins" (Native target signatures) tell a later reader nothing about the mathematics.

## Verified sound

Previous findings, at this head: R01 (undefined norm recurrence, unstated intertwiner recurrences) repaired: §2.1 now displays both recurrences and the non-vanishing claim, "norm recurrence" is gone, §3.2 gives a route through the free-u evaluation that uses only the supplier's stable form. R02 (no alcove formula; irreducibility hypothesis) partly: the sum, root sequence and multipliers are stated and the passage to `ℤ^N` is an owned target, but the sum is wrong (R01 above). R03 (wording after Sahi) repaired: the paragraph "Sahi's six-parameter construction uses the nonreduced root datum…" shares no run of words with Sahi1999 lines 27–32. C01–C06 repaired (docstring of `Y_cross`, module docstring, pinned declarations named in §§2.1–2.2, conventions split by base ring, supplier-baseline paragraph and the "four folders" sentence removed). N01–N04 repaired apart from N02 above.

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.1 cyclic relations in the polynomial model (sample) | N=2,3,4 on monomials of degree ≤2 per variable; q=3/7,t=5/2 and q=−2/3,t=7/5 | `πX_Nπ⁻¹=q⁻¹X_1`, `πT_iπ⁻¹=T_(i+1)`, `π²T_(N-1)π⁻²=T_1`, `T_iX_iT_i=tX_(i+1)`: equal on all test monomials | holds | none |
| 1.2 `Y_i` commute (sample; Lean `Y_commute`) | N=2 abstractly; N=2,3,4 numerically | N=2: both products `t⁻¹ω²`; numerics equal in all cases | holds | none |
| 1.2 `T_i⁻¹Y_iT_i⁻¹=t⁻¹Y_(i+1)` (Lean `Y_cross`) | N=2,3,4 numerically; by unfolding | equal; exponents `i−N`, `i+1−N` | holds by definition; docstring says so | none |
| 1.2 `Y_i(1)=t^(1-i)` | N=2,3,4, t=5/2 and 7/5 | `[1, 2/5, 4/25, 8/125]`; `[1, 5/7, 25/49, 125/343]` both sides | holds | none |
| Lean `Y` at n=0,1 | probe copy of the file | `Y d 0 = π⁻¹`; n=1: `t⁻¹T_0π⁻¹`, `π⁻¹T_0⁻¹`; all elaborate | agrees with Examples | none |
| Example `t^{r(N-1)}e_r(Y)=D_N^r` | N=2,3: `e_1(Y)` on every `P_λ` built; N=2,r=2 on 1 | eigenvalue `Σ q^{λ_i}t^{1-i}` in all cases; `t²·1·t⁻¹ = t` | holds | none |
| 2.1 order and eigenvalues (sample) | all compositions: N=2 deg≤4 (15), N=3 deg≤3 (20), N=4 deg≤2 (15) | monic, eigenvalues `q^{a_i}t^{-l'_a(i)}`; lower terms 20/58/46, none outside ≺; reversed Bruhat direction fails 6/25/26 | holds; direction pinned | none |
| 2.1 two recurrences | same range; every `E_a` built from `E_0=1` by them alone | all 50 results are joint eigenvectors and monic | hold | none |
| 2.1 `E_(0,1)=x_2`, `E_(1,0)=x_1+q(t-1)/(qt-1)x_2` | q=3/7,t=5/2; q=−2/3,t=7/5 | coefficient 9 = 9; 4/29 = 4/29 | holds | none |
| 2.2 symmetrization to `P_λ` (sample) | N=2 (9 λ), N=3 (7 λ): `Σ_w T_w E_λ` normalized | symmetric in every case; `P_(2)`: `m_11` coefficient 30 = `(1-t)(1+q)/(1-qt)` | agrees with supplier's example | none |
| 3.1 anti-isomorphism φ (sample) | N=1 by hand | `Y⁻¹X⁻¹ = qX⁻¹Y⁻¹` ⇔ `YX=qXY`; `Y_i⁻¹(1)=t^(i-1)` matches the evaluation point | consistent | none |
| 3.1 evaluation symmetry | N=2: 81 pairs; N=3: 49 pairs, at `(q^{μ_i}t^{N-i})` | cross-multiplied sides equal in all pairs | holds | none |
| 3.2 principal evaluation (sample) | N=2 (9 λ), N=3 (7 λ) | e.g. `P_(1)`: 7/2, 39/4; `P_(1,1)`: 5/2, 195/8; product formula equal in all | holds | none |
| 3.2 Pieri | N=2: `e_1·P_(1) − P_(2) − (1-q)(1+t)/(1-qt)·P_(1,1)` | remainder 0 | holds | none |
| 3.2 Hall norm route | `p_r`; λ=(1) | `ε_(u,t)ω_(t,q)p_r = (−q)^{-r}ε_(u,q⁻¹)p_r`; `b_(1)=(1-t)/(1-q)`, `H_(1)=(1-q)/(1-t)=⟨p_1,p_1⟩` | holds | N01 |
| 3.3 alcove sum (sample) | N=2: a=(1,0), (2,0), (0,1) | (1,0): 21 or 45/2 vs 9; (2,0), `x_2²`: −147/53 or −135/106 vs −27/53; (0,1): `x_2` | false as displayed | R01, C01 |
| 3.3 source | Ram–Yip Thm 2.2, 3.1, 3.4, Remark 3.2, §2.1 | numbers right; top term `t^{1/2}`-power of the finite part; irreducibility assumed | locators right | none |
| Koornwinder paragraph | Sahi Introduction pp. 267–268 | six parameters p. 267; van Diejen's limits and Askey–Wilson p. 267; five-parameter case p. 268 | supported | none |

Downstream use: joint eigenfunctions `E_a` (§2.1; the supplier MacdonaldPolynomials names them as owned here), 6 clauses: `Y_i` → §1.2 and Lean `Y`; `T_i` on Laurent polynomials → AffineHeckePolynomialRepresentations §1.3; π-action → §1.2; order ≺ → §2.1 with pinned `CoxeterSystem.BruhatLE`; `l'_a` → §2.1; generic q,t → Conventions.
Downstream use: closed Hall norm and principal evaluation (§3.2; MacdonaldPolynomials §2.3 cites §3.2 for the closed value of `b_λ`), 5 clauses: `P_λ` → MacdonaldPolynomials §1.2; Hall form and `b_λ` → MacdonaldPolynomials Conventions; `ω_(q,t)` and inversion → MacdonaldPolynomials §2.1; arm and leg → §3.2; base change → Conventions. Not statable at the pins without the supplier's carriers; the module docstring says so.
Downstream use: alcove-walk expansion of `E_a` (§3.3), 5 clauses: `E_a` → §2.1; walks and root sequence → §3.3; `c_k` → §3.3 with `Y_i(1)` of §1.2; walk weight and `C_a` → §3.3, wrong as written (R01); fold sign → not fixed (C01).

Overlap check: read FiniteGelfandPairsAndZonalPolynomials, MacdonaldPolynomials, AffineHeckePolynomialRepresentations, JackIntegralTransforms, KazhdanLusztigCombinatorics; `E_a`, alcove walks, closed evaluation, Pieri and norm formulas: owner DoubleAffineHeckeAlgebras (MacdonaldPolynomials hands them down); `P_λ`, `D_N^r`, Hall form, `ω_(q,t)`: owner MacdonaldPolynomials; `X,T` generators and the Demazure–Lusztig action: owner AffineHeckePolynomialRepresentations; nothing shared with the other three.

Source independence: 7 passages compared with 2 sources (Sahi1999, RamYip2008), none shared; largest share Macdonald2003, about 22 of 36 locators; contents compared with Macdonald2003 by the chapter numbers of the README's own locators only (Layer 1 cites Ch. 3–4, Layer 2 Ch. 2 and 5, Layer 3 Ch. 3–5 with Macdonald1995 VI.6 and Ram–Yip: no one-to-one run); its text and table of contents could not be read.

Research link: Layers 1–3 are the `GL_N` case of Cherednik's double affine Hecke algebra proof of Macdonald's evaluation, duality and norm conjectures (Macdonald 1995, 2003), and §3.3 is the Ram–Yip (2008) alcove-walk formula; rests on the README's references and the text of RamYip2008.

- Source locators checked against the text: 7 (Ram–Yip Theorems 2.2, 3.1, 3.4, Remark 3.2, the irreducibility hypothesis of §2.1; Sahi Introduction pp. 267–268 and its six-parameter algebra).
- Library declarations opened at the pin: `CoxeterSystem.BruhatLE`, `bruhatLE_iff_exists_sublist_wordProd_eq`, `BruhatLE.mul_simple_of_isRightDescent` (`TauCeti/GroupTheory/Coxeter/Bruhat.lean`); `TauCeti.TypeAHeckeAlgebra.parabolicEigenSum`, `parabolicEigenSum_q_mul_self` (`TauCeti/Algebra/TypeAHeckeAlgebra/Symmetrizer.lean`).
- Cross-roadmap citations resolved: AffineHeckePolynomialRepresentations §§1.1–1.3 and MacdonaldPolynomials §§1.1, 1.2, 2.1, 2.2 at their open heads; TypeAHeckeAlgebras on main; all exist with the cited content (`T_iX_iT_i=tX_(i+1)`, `T_i(X_i)=X_(i+1)`, the diagonal of `D_N^r`).
- Dependency check: `depcheck: 48 roadmaps, 176 edges, 0 problem(s)`; no UPWARD or CYCLE line. Both suppliers are open pull requests that add new roadmaps.
- Elaboration of `Suggested.lean`: two `sorry` warnings and nothing else; `#check @name` on all four declarations, no binder lost; README and Lean agree on generality (commutative ring, q and t units).
- One-tactic probe: `simp [Y]` and `rfl` close neither theorem; the three unfoldings of `Y` at n = 0, 1 elaborate.
- Automatic checks: all passed; no change outside the folder; no `set_option`, no sorry'd data, no import of another roadmap.
- The description was read against the head: no sentence contradicted.

## Not verifiable

- Macdonald, *Affine Hecke Algebras and Orthogonal Polynomials* (2003): every locator of §§1.1, 1.2, 2.1, 2.2, 3.1, 3.2 into it, including (2.7.5), (4.7.4)–(4.7.5) and the statement that its weights in (2.7.5) are `-a`; no legal copy in the sources cache.
- Macdonald, *Symmetric Functions and Hall Polynomials* (1995), VI.6, equations (6.11), (6.11′), (6.17)–(6.19), (6.24) and printed pp. 335–341; no legal copy in the sources cache. The formulas attributed to them were checked by computation (table above).
- Yip's 2010 thesis, Chapter 2: not in the sources cache; cited as supplementary only.
- Of the seven sampled targets, the source locators of 1.1, 1.2, 2.1, 2.2, 3.1 and 3.2 were therefore not checked against the text; their mathematics was.
- The anti-isomorphism of §3.1 was checked on the relations only at N = 1 in this round.

## Source issues

- none

## For the human reviewers

- Not tested: Macdonald2003, the source with the largest share of locators (about 22 of 36), could not be read; wording and section-level arrangement were not compared with it. The description says its pages were read from the author's own copy.
- Scope: `TauCetiRoadmap/DoubleAffineHeckeAlgebras/README.md` lines 264–266 credit the original drafting to an AI system ("sol 6.1"); the subject has a refereed literature (Macdonald 1995, 2003; Sahi, Annals 1999; Ram–Yip).
