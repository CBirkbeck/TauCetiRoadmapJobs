# Review of FiniteOperatorCalculus (pull request #4385 at 69a40be)

**Verdict:** accepted

**Summary.** Accepted: no statement, Check, route or sentence of commentary was found false, and the one small correction and one format note of the previous review are both repaired. Every theorem was instantiated again at its degenerate cases (zero ring, `ℚ × ℚ`, `n = 0, 1, 2`, `φ′(0) = 0`, `z = 0`), the Checks were recomputed by hand, the new Tau Ceti inputs were opened at the pin, and every cross-roadmap citation was resolved against its owner as it is now. There is one format note, not blocking. None of the five cited texts could be read from a legal place, so no source locator was verified; that, the overlap of names with the author's own formalisation, and the supplier still in an open pull request are left to the human reviewers.

## N01 — 4.2 does not say over which ring the binomial form of Appell sequences is stated

3.1 and 3.2 each say that the definition is over a commutative ring and "the theorems … are stated over `A`"; 4.2 says neither, while `IsAppell` is declared over a commutative ring and `isAppell_iff` over a `ℚ`-algebra. The equivalence needs the `ℚ`-algebra (the step "`s′₁ = 0`, so `s₁` is constant" fails in characteristic `p`), so the same sentence as in 3.1 would help a reader of 4.2 alone.

## Verified sound

Previous review (head 3040a81), remark by remark. C01 (the Gregory Check of 5.1 summed from `k = 0`) repaired: the Check now reads "`D = ∑_{k ≥ 1} (−1)ᵏ⁻¹ (E − I)ᵏ/k` … the coefficient `(D (x)ₖ)(0)/k!` is `(−1)ᵏ⁻¹/k` for `k ≥ 1` and `(D 1)(0) = 0` for `k = 0`". N01 ("second term" ambiguous) repaired: 6.1 reads "has term `n = 2` equal to `x² + x`" and 6.2 "term `n = 1` equal to `2x + 3`".

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.1 action, Leibniz, value at 0 | `(2t+t²)(D)x³`; `Dᵏ(xq)`; zero ring | `6x²+6x`; `xDᵏq + kDᵏ⁻¹q`, summing to `x f(D)q + f′(D)q`; `0=0` | true over every commutative ring | none |
| 1.2 `shiftInvariant` | `(E−I)Eᵇx²`; mult. by `x` | `2x+2b+1` both orders; `D(x·x²)=3x²` vs `xD(x²)=2x²` | true; control separates | none |
| 1.3 indicator, representation, isomorphism | `(1−t)⁻¹(D)x³`; mult. by `x`; `ℤ/2`, `x²+x` | `x³+3x²+6x+6`; indicator `0`, operator `≠0`; zero at `0,1`, nonzero | true; Tau Ceti vanishing lemma has `[HasUniqueDiv R]`, values up to `natDegree` | none |
| 1.3 `mem_shiftInvariant_iff`, `isUnit_derivativeActionₗ_iff` | `f=t`; `f=1−t`; zero ring | `D1=0`, `t(0)=0`; inverse `ΣDᵏ`; both sides true | true | none |
| 2.1–2.2 `shefferPoly`, degree, value at 0 | `g=1/(1−2t)`, `φ=3t+t²`; `φ=t²`; ordinary array | `s₁=3x+2`, `s₂=9x²+14x+8`, lead `3ⁿ`; `s₁=0`, `s₂=2x`; entry `(2,1)` is `1/2` | true; unit `φ′(0)` and `[Nontrivial]` needed | none |
| 2.3 operator rule, index shift, bridge | `g=1,φ=σ=t`; `φ=2t`; zero ring | `Dxⁿ=nxⁿ⁻¹`; `IsSheffer` false (`u₁=2`); bridge false without `[Nontrivial]` | true as stated | none |
| 3.1 delta series, kernel and degree | `f(D)x`; `D²x`; `(D+I)x`; constant `p`; zero ring | `f₀x+f₁`; `0`; `x+1`; `natDegree`: `0 = 0−1`; lead `n f₁ a ≠ 0` | true, no domain needed | none |
| 3.2 basic sequences | `f=2t+t²`; `(x)₂` under `I−E⁻¹`; `(x−1)ₙ` | `p₁=x/2`, `p₂=x²/4−x/4`; `2x−2≠2x`; `s₁(0)=−1` | true | none |
| 3.3 `isBinomialType_iff` | `n=1` at `(0,0)`,`(1,0)`; `(sx)ⁿ`; `(1,0)xⁿ`; `xⁿ+1`; zero ring | `d=2ed`, `c+d=ec+2ed`, so `c=ec`, `e=1`; `s` not a unit; `p₀≠1`; `2≠4`; both sides false | true; unit hypothesis necessary | none |
| 3.4 named delta operators (changed route) | `T₄`; `Tₙ(1)`; `DT₂`; `n![tⁿ](eᵗ−1)ᵏ` | `x⁴+6x³+7x²+x`; `1,1,2,5,15,52,203`; `2x+1`; `Σⱼ C(k,j)(−1)ᵏ⁻ʲjⁿ = k!S(n,k)` by Tau Ceti | true; Tau Ceti relations are over `[Ring R]`, degree over nontrivial ring | none |
| 4.1 Sheffer sequences, `S⁻¹pₙ`, identity, lowering corollary | `(x−1)ₙ`; `φ=f`; `Q=D+xD²`; rescaling `cⁿsₙ/s₀`, `f/c` | gf `(1+t)^{x−1}`; `(E−I)T₂=2x+2`; `Qxᵏ=k²xᵏ⁻¹`, `QEx²=4x+2≠4x+4`; `(f/c)(f̄(ct))=t` | true | none |
| 4.2 `isAppell_iff` | `ℚ×ℚ`, `exⁿ`; `s₀=0`; zero ring; derivative of binomial form | Appell with lead `e≠0`; `deg s₁<1`; both sides false; `(n+1−k)C(n+1,k)=(n+1)C(n,k)` | true over non-domains | N01 |
| 5.1 expansion, series form | `T=Eᵃ,Q=D`; `T=D,Q=E−I`, `k=0,1,2`; `T=Eᵃ,Q=E−I` | Taylor; `0, 1, −1/2`; coefficients `(a)ₖ/k!` | true | none |
| 5.2 Pincherle derivative | `E−I`; `D²`; `(TS)′` | `E`; `2D`; `T(Sx−xS)+(Tx−xT)S` | true | none |
| 5.3 factorization, transfer, recurrence | `n=0`; `w=P⁻⁽ⁿ⁺¹⁾xⁿ`; Abel `Q′` | `p₁=x/π₀`; `Q(xw)=npₙ+Q′w` gives `pₙ=Q′w`; `(Q′)⁻¹=(e^{−zt}/(1+zt))(D)` | true | none |
| 5.4 Abel polynomials, identities, tree and Comtet corollaries | `A₃`; `n=1,2`; `x=1,y=2,z=3,n=4`; `a=−x/z`; `r=x²` | `x³−6zx²+9z²x`; `x+y`, `(x+y)²`; `81`; `(−z)ⁿa(a+n)ⁿ⁻¹=x(x−nz)ⁿ⁻¹`; `2au+a(a−2u)=a²` | true | none |
| 6.1–6.2 umbral composition, composition law | `(x)₂∘(x+1)ⁿ` both orders; `(1/(1−t),t+t²)∘(eᵗ,2t)`, `n=1` | `x²+x` vs `x²+x+1`; `2x+2`, wrong order `2x+3` | true; order pinned | none |
| 6.3 Sheffer group | `(1,t)`; `(1,eᵗ−1)`; image both ways; zero ring | `xⁿ`; Touchard, Roman's pair gives `(x)ₙ`; `φ₁f₁=1`; both sets everything | true | none |
| 6.4 subgroups | `n=0`; `(eᵗ,eᵗ−1)`; `(1,t+t²)`; `(1,0)xⁿ∘(0,1)xⁿ`; zero ring | `d₀=d₀²`; `x+y+1≠x+y+2`; `Ds₂=2x+2≠2x`; zero sequence; iff false without `[Nontrivial]` | true | none |
| 6.5 connection constants | three instances; composite order | `h(f̄)=eᵗ−1`, `S(5,3)=25`; `log(1+t)`, `s(5,2)=−50`; `t/(1−t)`, `L(4,2)=36`; `h̄(h(f̄))=f̄` | true | none |

Supplier citations of the roadmap's sections:

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1, 2.3, 4.1, 4.2, 5.4 | SpecialFunctionsOrthogonalPolynomialsGeneral 10.3 | yes, on main | yes | `derivativeAction`, `IsSheffer` identical to its Lean; lowering criterion for `u′(0)=1`, `f(0)=1`; Bernoulli and `Heₙ` Sheffer with `u=t` |
| 2.2 | BellPolynomialsAndRiordanArrays 1.1 | yes, open head | yes | triangularity, diagonal `d(0)h′(0)ⁿ` |
| 2.2 | BellPolynomialsAndRiordanArrays 6.1 | yes, open head | yes | `expRiordanArray`, factorial conjugation |
| 2.2, 6.2 | BellPolynomialsAndRiordanArrays 6.2 | yes, open head | yes | fundamental theorem and product for `f(0)=0`; row-polynomial corollary in prose |
| 5.3 | FormalLagrangeInversion 4.1 | yes, on main | yes | existence, uniqueness, reversion for `φψ=1` |
| 5.3 | FormalLagrangeInversion 4.3 | yes, on main | yes | power corollary `n[Xⁿ]fᵏ = k[Xⁿ⁻ᵏ]φⁿ`, `1 ≤ k ≤ n` |
| 5.4 | FormalLagrangeInversion 7.2 | yes, on main | yes | `[Xⁿ]e^{aT} = a(a+n)ⁿ⁻¹/n!`, `n ≥ 1` (prose corollary there) |
| 6.3 | BellPolynomialsAndRiordanArrays 2.1 | yes, open head | yes | group, product law `(d,h)(e,g)=(d·e(h),g(h))` |
| 6.3 | BellPolynomialsAndRiordanArrays 6.3 | yes, open head | yes | exponential matrix, multiplicative and faithful |
| 6.4 | BellPolynomialsAndRiordanArrays 2.3 | yes, open head | yes | both subgroups; isomorphisms with units and formal coordinates |
| 6.5 | BellPolynomialsAndRiordanArrays 6.4 | yes, open head | yes | `[1,eᵗ−1]` in Lean; `[1,log(1+t)]`, `[1,t/(1−t)]` as prose targets; instances only |

- Downstream use: the isomorphism theorem (Summary, first bullet), 5 clauses: `ℚ`-algebra `A` → binders; `A⟦t⟧` → Mathlib `PowerSeries`; shift-invariant operators → 1.2 `shiftInvariant`; `f ↦ f(D)` → 1.1 over SpecialFunctionsOrthogonalPolynomialsGeneral 10.3; algebra isomorphism → `exists_algEquiv_shiftInvariant`.
- Downstream use: binomial type ⇔ basic sequence of a delta operator (Summary, second bullet), 4 clauses: `IsBinomialType` → 3.3; unit coefficient → `Polynomial.coeff`; `IsDeltaOperator` → 3.1; `IsBasicSequence` → 3.2.
- Downstream use: the Sheffer correspondence that BellPolynomialsAndRiordanArrays, *Downstream consumers*, hands over, 6 clauses: `RiordanGroup` → its 2.1 (copy compared with its Lean, identical); row polynomials → 2.1–2.2; delta operator `f̄(D)` → `range_toSheffer` with 4.1; umbral composition → 6.1; product → `toSheffer_mul`; injectivity → `toSheffer_injective`. Scratch statements of Boole's formula, the lowering criterion of 4.1 and the generating-function corollary of 3.3 elaborate with no hypothesis beyond the README's.
- Source locators checked against the text: 0 of about 103 (see Not verifiable).
- Library declarations opened at the pins (Mathlib 9a422c5, Tau Ceti f98bd9c): `Polynomial.eq_zero_of_eval_natCast_eq_zero` and `TauCeti.fwdDiff_iter_pow_apply_zero` (`TauCeti/Algebra/Group/ForwardDiff.lean`); `TauCeti.descPochhammer_natDegree`, `TauCeti.fwdDiff_descPochhammer_succ_eval`, `TauCeti.bwdDiff_ascPochhammer_succ_eval`, `TauCeti.pow_eq_sum_stirlingSecond_mul_descPochhammer_eval` (`TauCeti/RingTheory/Polynomial/Pochhammer.lean`); `bwdDiff` (`TauCeti/Algebra/Group/BackwardDiff.lean`); `Polynomial.taylorExp_smul_derivative'`, `Derivation.taylorExp_apply_eq_sum` (`TauCeti/RingTheory/Derivation/TaylorExp.lean`); `Polynomial.expDerivFactor`; `TauCeti.hermiteHeat`; the Hopf instance on `SymmetricAlgebra`. Each says what the README says of it. No delta-operator, binomial-type, Sheffer, umbral, Pincherle-derivative, Abel- or Touchard-polynomial declaration in either library.
- Cross-roadmap citations resolved: 19 (the eleven rows above, and SpecialFunctionsOrthogonalPolynomialsGeneral 10.1, StirlingLahAndBellNumbers 1.2, 1.3, 1.4, 6.3, ExponentialFormulaAndLabelledStructures 2.2, SpecialFunctionsGamma 4.3, ClassicalArithmeticCompletion 3.38, named as owners), each making the statement it is cited for. The nine local copies agree with their owners' definitions.
- Elaboration: `Suggested.lean` elaborates with 32 `sorry` warnings and nothing else; no `set_option`, no sorry'd data. The 77 elaborated types were read against the README; no section binder is lost (`[Algebra ℚ A]` and `[Nontrivial A]` appear in each type that needs them).
- One-tactic probe on all 32 admitted targets (`rfl`, `simp`, `simp` with the owned definitions unfolded, `infer_instance`): none closes.
- Dependency check: `depcheck: 29 roadmaps, 121 edges, 0 problem(s)`; no change outside the folder. The automatic checks all passed.
- Pull request text: the counts (32 targets, 9 proved, 12 derived, 15 owned definitions, 9 copies), the pins, the Tau Ceti inputs and the supplier list agree with the head; the depends-on block names BellPolynomialsAndRiordanArrays only, as the prose does.

Overlap check: read BellPolynomialsAndRiordanArrays, EulerAndNorlundPolynomials, StirlingLahAndBellNumbers, FormalLagrangeInversion, SpecialFunctionsOrthogonalPolynomialsGeneral; nothing shared. `derivativeAction`, `IsSheffer` and the normalized lowering criterion: SpecialFunctionsOrthogonalPolynomialsGeneral 10.3 (cited); Riordan group, exponential arrays, Stirling and Lah arrays: BellPolynomialsAndRiordanArrays (cited; its scope hands the Sheffer correspondence, umbral composition and binomial type to this roadmap, Layers 3, 4 and 6); Stirling and Lah expansions: StirlingLahAndBellNumbers (cited as instances); Appell property of the Euler and Nörlund polynomials: EulerAndNorlundPolynomials (instances of 4.2, stated there directly). Ownership was searched by object across the open roadmap heads and main; no second owner of shift-invariant operators, delta operators, binomial type, the Pincherle derivative, Abel polynomials or umbral composition.

Source independence: 0 passages compared with 0 sources, because none of the five texts could be read; largest share Rota–Kahaner–Odlyzko, 45 of about 103 locators; contents not compared with its text. By the README's own page locators the layers do not run in that article's order (Layer 1 cites pp. 687–694, Layer 3 pp. 687–693, Layer 4 pp. 698–702, Layer 5 pp. 691–696 and 744–745, Layer 6 pp. 708–710), and Layer 2 has no counterpart in it.

Research link: the headline targets are the theorems of Rota–Kahaner–Odlyzko (1973) and Roman (1984), in the Riordan-group form of Shapiro et al. (2022) (README references); Sheffer theory is what SpecialFunctionsOrthogonalPolynomialsGeneral 10.3 and BellPolynomialsAndRiordanArrays (*Downstream consumers*) build on and hand over.

## Not verifiable

- Rota–Kahaner–Odlyzko 1973: the publisher's host is treated as paywalled and no open copy was found (the search also failed on network errors); all its locators unread.
- Roman 1984, Kung–Rota–Yan 2009, Shapiro et al. 2022, Comtet 1974: books with no legal open copy found; all locators unread. This covers every target of the seeded sample (1.1–1.3, 2.1–2.3, 3.2–3.4, 4.1, 4.2, 5.1, 5.2, 6.2, 6.5): their mathematics was checked, their locators and the translation of Roman's convention were not.
- lean-COMB at commit 8341dcc: the repository was not opened; the README's list of what it contains is unchecked.

## Source issues

- none

## For the human reviewers

- **Not tested.** Rota–Kahaner–Odlyzko (1973) has about 45 of the 103 locators; neither it nor the other four sources could be read, so wording and arrangement were not compared with any source text.
- **Licence.** The README (*Prior formalization*) says the author's lean-COMB (Apache-2.0) proves most of the roadmap; several `Suggested.lean` names coincide with names it lists (for example `isBasicSequence_descPochhammer`, `umbralComp_shefferPoly`, `IsBasicSequence.eq_sum_connection`).
- **Supplier in an open pull request.** BellPolynomialsAndRiordanArrays is consumed (2.2, 6.2–6.5, seven local copies) and is still an open pull request; this roadmap merges after it.
