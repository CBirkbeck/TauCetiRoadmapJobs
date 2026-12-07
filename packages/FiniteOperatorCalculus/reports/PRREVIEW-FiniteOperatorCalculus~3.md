# Review of FiniteOperatorCalculus (pull request #4385 at 3040a81)

**Verdict:** accepted

**Summary.** Accepted: no statement, Check, route or sentence of commentary was found false, and the three small corrections and five format notes of the previous review are all repaired at this head. Every theorem was instantiated again at its degenerate cases (zero ring, `ℚ × ℚ`, `n = 0, 1, 2`, `φ′(0) = 0`, `z = 0`), the Checks were recomputed by hand, and every cross-roadmap citation and verbatim copy was resolved against its owner as it is now. There is one small correction and one format note, neither blocking. None of the five cited texts could be read from a legal place, so no source locator was verified; that, the overlap of names with the author's own formalisation, and the suppliers still in open pull requests are left to the human reviewers.

## C01 — The Gregory Check of 5.1 sums from `k = 0`, where its coefficient `(k − 1)!/k!` is not defined

The second Check of 5.1 writes `D = ∑ₖ (−1)ᵏ⁻¹ (k − 1)!/k! (E − I)ᵏ` with no range for `k`. The expansion theorem above it sums over `k ≤ deg r` from `0`, so a reader takes the same range and meets `(−1)!` at `k = 0`. The coefficient the theorem gives there is `(D p₀)(0)/0! = (D 1)(0) = 0`, and for `k ≥ 1` it is `(D (x)ₖ)(0)/k! = (−1)ᵏ⁻¹ (k − 1)!/k!`, as written. Writing `∑_{k ≥ 1}` (or `(−1)ᵏ⁻¹/k`) makes the line true as it stands; the same repair was made to the tree-function formula of 5.4.

## N01 — "Second term" names `s₁` in 6.2 and the term of index `2` in 6.1

The negative control of 6.2 calls `2x + 3` and `2x + 2` the "second term" (they are `s₁`), while that of 6.1 calls `x² + x` and `x² + x + 1` the "second term" (index `2`). Naming the index (`n = 1`, `n = 2`) would remove the ambiguity.

## Verified sound

Previous review (head 3b00eb6), finding by finding: C01 (injectivity of `toSheffer` absent from Lean) repaired: `RiordanGroup.toSheffer_injective` is stated and derived, and 6.3 lists it. C02 (proved lemmas presented as targets) repaired by the first option offered: the Conventions and the module docstring call them "sanity statements of the definitions, not targets", and *Scope* now reads "`Suggested.lean` states the headlines". C03 repaired: 5.4 reads "for `n ≥ 1`, … and `A₀ = 1` is the constant term". N01 repaired: the file opens with `import Mathlib` and three `TauCeti.*` modules. N02 repaired: no Check ends in "(script)". N03 repaired: `IsDeltaOperator` and `IsBasicSequence` are declared over `{R} [CommRing R]`, and 3.1, 3.2 say "over a commutative ring". N04 repaired: the Summary gives `A₀ = 1` and `Aₙ` for `n ≥ 1`. N05 repaired: the six layer comments carry the README's titles.

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.1 action, Leibniz, value at 0 | `(2t+t²)(D)x³`; `Dᵏ(xq)`; zero ring | `6x²+6x`; `xDᵏq + kDᵏ⁻¹q` sums to `x f(D)q + f′(D)q`; `0=0` | true over every commutative ring | none |
| 1.2 `shiftInvariant` | `(E−I)Eᵇx²`; mult. by `x` | `2x+2b+1` both orders; `D(x·x²)=3x²` vs `2x²` | true; control separates | none |
| 1.3 indicator, representation, isomorphism | `(1−t)⁻¹(D)x³`; mult. by `x`; `ℤ/2`, `x²+x` | `x³+3x²+6x+6`; indicator `0`, operator `≠0`; zero at `0,1`, nonzero polynomial | true; shift invariance and unique division needed | none |
| 1.3 `mem_shiftInvariant_iff` | `T` commuting with `D`, `k > deg p` | `DᵏTp = TDᵏp = 0`, so both truncated Taylor sums agree | true over `ℚ`-algebras | none |
| 1.3 `isUnit_derivativeActionₗ_iff` | `f=t`; `f=1−t`; zero ring | `D1=0`; inverse `ΣDᵏ`; both sides true | true | none |
| 2.1–2.2 `shefferPoly`, degree, value at 0 | `g=1/(1−2t)`, `φ=3t+t²`; `φ=t²` | `s₁=3x+2`, `s₂=9x²+14x+8`, lead `g₀φ₁ⁿ=3ⁿ`; `s₁=0`, `s₂=2x` | true; unit `φ′(0)` and `[Nontrivial]` needed | none |
| 2.3 operator rule, index shift, bridge | `g=1,φ=σ=t`; `φ=2t`; zero ring | `Dxⁿ=nxⁿ⁻¹`; `IsSheffer` false (`u₁=2`); bridge false without `[Nontrivial]` | true as stated | none |
| 3.1 delta series, kernel and degree | `f(D)x`; `D²`; `D+I`; constant `p`; zero ring | `f₀x+f₁`; `0`; `x+1`; `natDegree 0 = 0−1 = 0`; lead `n f₁ a ≠ 0` | true, no domain needed | none |
| 3.2 basic sequences | `f=2t+t²`; `(x)ₙ` for `I−E⁻¹`; `(x−1)ₙ` | `p₁=x/2`, `p₂=x²/4−x/4`; `2x−2≠2x`; `s₁(0)=−1` | true | none |
| 3.3 `isBinomialType_iff` | `n=1` at `(0,0)`,`(1,0)`; `(sx)ⁿ`; `(1,0)xⁿ`; `xⁿ+1`; zero ring | `d=2ed`, `c=ec` so `e=1`, `d=0`; `s` not unit; `p₀≠1`; `2≠4`; both sides false | true; unit hypothesis necessary | none |
| 3.4 named delta operators | `∇x⁽ⁿ⁺¹⁾`; `T₂`; `PowerSeries.log` at the pin | `(n+1)x⁽ⁿ⁾`; `DT₂=2x+1`; coefficients `(−1)ⁿ⁺¹/n`, i.e. `log(1+t)` | true | none |
| 4.1 Sheffer sequences, `S⁻¹pₙ`, identity, lowering corollary | `(x−1)ₙ`; `φ=f`; `Q=D+xD²`; rescaling `cⁿsₙ/s₀`, `f/c` | gf `(1+t)^{x−1}`; `(E−I)T₂=2x+2`; `QEx²=4x+2≠4x+4`; `(f/c)‾(t/c)=f̄(t)` | true | none |
| 4.2 `isAppell_iff` | `ℚ×ℚ`, `exⁿ`; `s₀=0`; zero ring; derivative of binomial form | Appell with lead `e≠0`; `deg s₁<1`; both sides false; `(n+1)·`binomial form of `n` | true over non-domains | none |
| 5.1 expansion, series form | `T=Eᵃ,Q=D`; `T=D,Q=E−I`, `k=0,1,2` | Taylor; coefficients `0, 1, −1/2` | theorem true; Check lacks `k ≥ 1` | C01 |
| 5.2 Pincherle derivative | `E−I`; `D²`; `(TS)′` | `E`; `2D`; `T(Sx−xS)+(Tx−xT)S` | true | none |
| 5.3 factorization, transfer, recurrence | `n=0`; coefficient of `xᵏ`; `P=Eᶻ` | `p₁=x/π₀`, `p₀=Q′P⁻¹1=1`; `(n−1)!/(k−1)![tⁿ⁻ᵏ]π⁻ⁿ` both sides; `x(x−(n+1)z)ⁿ` | true | none |
| 5.4 Abel polynomials, identities, tree corollary | `DEᶻAₙ₊₁`; `n=1,2`; `a=−x/z` | `(n+1)x(x−nz)ⁿ⁻¹`; `x+y`, `(x+y)²`; `(−z)ⁿa(a+n)ⁿ⁻¹=x(x−nz)ⁿ⁻¹` | true | none |
| 6.1–6.2 umbral composition, composition law | `(x)₂∘(x+1)ⁿ` both orders; `(1/(1−t),t+t²)∘(eᵗ,2t)`, `n=1` | `x²+x` vs `x²+x+1`; `2x+2`, wrong order `2x+3` | true; order pinned | N01 |
| 6.3 Sheffer group | `(1,t)`; `(1,eᵗ−1)`; image both ways; zero ring | `xⁿ`; Touchard; `φ₁f₁=1` so `φ₁` unit; both sets everything | true | none |
| 6.4 subgroups | `n=0`; `(eᵗ,eᵗ−1)`; `(1,t+t²)`; zero ring | `d₀=d₀²`; `x+y+1≠x+y+2`; `Ds₂=2x+2≠2x`; iff false without `[Nontrivial]` | true | none |
| 6.5 connection constants | three instances; composite order | `[1,eᵗ−1]`, `S(5,3)=25`; `[1,log(1+t)]`, `s(5,2)=−50`; `[1,t/(1−t)]`, `L(4,2)=36`; `h̄(h(f̄))=f̄` | true | none |

- Downstream use: the isomorphism theorem (Summary, first bullet), 5 clauses: `ℚ`-algebra `A` → binders; `A⟦t⟧` → Mathlib `PowerSeries`; shift-invariant operators → 1.2 `shiftInvariant`; `f ↦ f(D)` → 1.1 over SpecialFunctionsOrthogonalPolynomialsGeneral 10.3; algebra isomorphism → `exists_algEquiv_shiftInvariant`.
- Downstream use: binomial type ⇔ basic sequence of a delta operator (Summary, second bullet), 4 clauses: `IsBinomialType` → 3.3; unit coefficient → `Polynomial.coeff`; `IsDeltaOperator` → 3.1; `IsBasicSequence` → 3.2.
- Downstream use: the Sheffer correspondence that BellPolynomialsAndRiordanArrays, *Downstream consumers*, hands over, 6 clauses: `RiordanGroup` → its 2.1 (copy compared with its Lean, identical); row polynomials → 2.1–2.2; delta operator `f̄(D)` → `range_toSheffer` with 4.1; umbral composition → 6.1; product → `toSheffer_mul`; injectivity → `toSheffer_injective`. Scratch statements of the 2.2 coefficient formula, Boole's formula and "basic implies Sheffer and binomial type" elaborate with no hypothesis beyond the README's.
- Source locators checked against the text: 0 of about 68 (see Not verifiable).
- Library declarations opened at the pins: `PowerSeries.log`, `PowerSeries.subst_log_exp_sub_one` (`Mathlib/RingTheory/PowerSeries/Log.lean`), `TauCeti.FormalCoordinate` (`TauCeti/RingTheory/PowerSeries/Coordinate/Basic.lean`), `Polynomial.taylorExp_smul_derivative'`, `Derivation.taylorExp_apply_eq_sum` (`TauCeti/RingTheory/Derivation/TaylorExp.lean`), `TauCeti.descPochhammer_natDegree` (`TauCeti/RingTheory/Polynomial/Pochhammer.lean`); all `#check` lines elaborate. No Sheffer, umbral, delta-operator, binomial-type, Appell, Pincherle, Abel-polynomial or Touchard declaration in Mathlib (1b1ccf4) or Tau Ceti (2fd255d).
- Cross-roadmap citations resolved: 20 (SpecialFunctionsOrthogonalPolynomialsGeneral 10.1, 10.3; BellPolynomialsAndRiordanArrays 1.1, 2.1, 2.3, 6.1–6.4; FormalLagrangeInversion 4.1, 4.3, 7.2; StirlingLahAndBellNumbers 1.2, 1.3, 1.4, 6.3; ExponentialFormulaAndLabelledStructures 2.2; SpecialFunctionsGamma 4.3; ClassicalArithmeticCompletion 3.38), each making the statement it is cited for; the nine local copies agree with their owners' definitions character for character apart from the docstrings.
- Elaboration: `Suggested.lean` elaborates with 32 `sorry` warnings and nothing else; no `set_option`, no sorry'd data, a single `import Mathlib` and three `TauCeti.*` modules. The 78 elaborated types were read against the README; no binder lost.
- One-tactic probe on all 32 admitted targets (`rfl`, `simp`, `simp` with the owned definitions unfolded, `infer_instance`): none closes.
- Dependency check: `depcheck: 48 roadmaps, 208 edges, 0 problem(s)`; no change outside the folder. The automatic checks all passed.
- Pull request text: the counts (32 targets, 10 proved, 12 derived, 15 owned definitions, 9 copies), the nine routes, the pins and the supplier list agree with the head.

Overlap check: read BellPolynomialsAndRiordanArrays, EulerAndNorlundPolynomials, StirlingLahAndBellNumbers, FormalLagrangeInversion, SpecialFunctionsOrthogonalPolynomialsGeneral; nothing shared. `derivativeAction`, `IsSheffer` and the normalized lowering criterion: SpecialFunctionsOrthogonalPolynomialsGeneral 10.3 (cited); Riordan group, exponential arrays, Stirling and Lah arrays: BellPolynomialsAndRiordanArrays (cited; it hands the Sheffer correspondence, umbral composition and binomial type to this roadmap, Layers 3, 4 and 6); Stirling and Lah expansions: StirlingLahAndBellNumbers (cited as instances); Appell property of the Euler and Nörlund polynomials: EulerAndNorlundPolynomials (instances; it sends the general theory to SpecialFunctionsOrthogonalPolynomialsGeneral 10.3).

Source independence: 0 passages compared with 0 sources, because none of the five texts could be read; largest share Rota–Kahaner–Odlyzko, 32 of about 68 locators; contents not compared with its text. By the README's own page locators the layers do not run in that article's order (Layer 1 cites pp. 687–694, Layer 3 pp. 687–693, Layer 4 pp. 698–702, Layer 5 pp. 691–696 and 744–745, Layer 6 pp. 708–710), and Layer 2 has no counterpart in it.

Research link: the headline targets are the theorems of Rota–Kahaner–Odlyzko (1973) and Roman (1984), in the Riordan-group form of Shapiro et al. (2022) (README references); Sheffer theory is what SpecialFunctionsOrthogonalPolynomialsGeneral 10.3 and BellPolynomialsAndRiordanArrays (*Downstream consumers*) build on and hand over.

## Not verifiable

- Rota–Kahaner–Odlyzko 1973: the publisher's host is treated as paywalled by the sources service, and a co-author's page failed twice on a certificate error; all its locators unread.
- Roman 1984, Kung–Rota–Yan 2009, Shapiro et al. 2022, Comtet 1974: books with no legal open copy found; all locators unread. This covers every target of the seeded sample (1.1–1.3, 2.2, 2.3, 3.1, 3.3, 3.4, 4.2, 5.3, 5.4, 6.1, 6.3–6.5): their mathematics was checked, their locators and the translation of Roman's convention were not.
- lean-COMB at commit 8341dcc: the repository was not opened; the README's list of what it contains is unchecked.

## Source issues

- none

## For the human reviewers

- **Not tested.** Rota–Kahaner–Odlyzko (1973) has about 32 of the 68 locators; neither it nor the other four sources could be read, so wording and arrangement were not compared with any source text.
- **Licence.** The README (*Prior formalization*) says the author's lean-COMB (Apache-2.0) proves most of the roadmap; several `Suggested.lean` names coincide with names it lists (for example `isBasicSequence_descPochhammer`, `umbralComp_shefferPoly`, `IsBasicSequence.eq_sum_connection`).
- **Suppliers in open pull requests.** BellPolynomialsAndRiordanArrays and FormalLagrangeInversion are consumed and still open; the generated depends-on block also lists StirlingLahAndBellNumbers, which the description's prose says is named only as owner of instances.
