# Review of FiniteOperatorCalculus (pull request #4385 at 3b00eb6)

**Verdict:** accepted

**Summary.** Accepted: no statement, Check or route was found false, and every cross-roadmap citation and library name resolves. Each theorem was instantiated at its degenerate cases (zero ring, `ℚ × ℚ`, `n = 0, 1, 2`, `φ′(0) = 0`, `z = 0`) and the Checks recomputed by hand. There are three small corrections and five format notes, none blocking. None of the five cited texts could be read from a legal place, so no source locator was verified; that and the declared overlap of names with the author's own formalisation are left to the human reviewers.

## C01 — The summary says the map from the Riordan group to Sheffer sequences is injective, but `Suggested.lean` states only the product law and the image

The fifth bullet of the Summary calls `(d, h) ↦ d(t) e^{x h(t)}` "an injective homomorphism onto the Sheffer sequences". The Lean file has `RiordanGroup.toSheffer_mul`, `toSheffer_one` and `range_toSheffer`; injectivity appears only as a prose corollary of 6.3, and the third prose corollary there (the group structure transported along `toSheffer`) rests on it. So one clause of a headline is outside the acceptance test.

It is statable at the pins: on a scratch copy of the file,
`theorem toSheffer_injective : Function.Injective (RiordanGroup.toSheffer : RiordanGroup A → ℕ → A[X])`
elaborates with no further hypothesis. Adding it (with the route already given in 6.3) would close the gap; alternatively the Summary could say "homomorphism onto" and leave injectivity to the layer.

## C02 — Thirteen declarations of `Suggested.lean` are already proved, and the README says the file "is not an exhaustive acceptance test"

The eight "proved API" lemmas (`mem_shiftInvariant`, `eq_zero_of_eval_natCast_eq_zero`, `mk_shefferPoly`, `shefferPoly_one_X`, `shefferPoly_X_mul`, `umbralLinearMap_monomial`, `umbralComp_assoc`, `RiordanGroup.toSheffer_one`) close in a few lines from Mathlib, and the five "proved corollaries" are a few lines from other admitted targets. As targets they ask an implementer for nothing, and the five corollaries will read as proved while depending on `sorry`. The file is meant to hold the headline theorems the finished roadmap is tested against; the sentence in *Scope and ownership* (line 906–908) describes it as something else.

They are clearly labelled, so no statement is wrong. The smallest repair would be one of: keep them and say in the module docstring that they are sanity checks of the definitions, not targets; or move the eight API facts to the README as API bullets (where they already are) and drop them from the Lean file. The sentence in *Scope* would then read that the file states the headlines, and the prose corollaries are README targets.

## C03 — The tree-function coefficient formula in 5.4 is quoted without `n ≥ 1`

The first prose corollary of 5.4 (line 705–706) writes `[tⁿ] e^{aT} = a (a + n)ⁿ⁻¹/n!` with no range for `n`. FormalLagrangeInversion 7.2, which owns it, states it for `n ≥ 1`; at `n = 0` the right side is `a · a⁻¹`, which is not defined for `a = −x/z`. For `n ≥ 1` the substitution gives `(−z)ⁿ (−x/z)(−x/z + n)ⁿ⁻¹ = x (x − nz)ⁿ⁻¹`, as claimed. Add "for `n ≥ 1`"; `A₀ = 1` is the constant term.

## N01 — `Suggested.lean` opens with `module` and sixteen `public import` lines

The house form is the single line `import Mathlib` followed by the individual `TauCeti.*` modules. Replace the thirteen `Mathlib.<submodule>` imports by `import Mathlib` (the three Tau Ceti imports stay).

## N02 — Fifty-five Checks end in "(script)"

The script is not in the folder, so the word tells a reader nothing they can act on, and it is process narrative. Drop it, or say what was computed ("recomputed in exact arithmetic for `n ≤ 6`").

## N03 — `IsDeltaOperator` and `IsBasicSequence` elaborate over any commutative ring

Their bodies do not mention `[Algebra ℚ A]`, so the elaborated types have only `[CommRing A]`, while 3.1 and 3.2 present them over a `ℚ`-algebra. No statement changes (every theorem about them carries the instance); declaring them with `{R : Type*} [CommRing R]`, as `IsBinomialType` and `IsAppell` are, would make the Lean and the prose agree.

## N04 — In the Summary, Abel's identity writes the `k = 0` term as `x(x − kz)ᵏ⁻¹`

At `k = 0` this reads `x · x⁻¹`. Section 5.4 states the identity with `Aₖ(x; z)` and `A₀ = 1`; the Summary could do the same.

## N05 — Three layer comments in `Suggested.lean` carry titles different from the README's

Layer 2 ("the Sheffer polynomials of a pair of series"), Layer 3 (adds "and binomial type") and Layer 5 (omits the Pincherle derivative) differ from the README headings. Use the README's titles.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.1 action of power series (`derivativeActionₗ_algebra`, `eval_zero_…`, Leibniz) | `(2t+t²)(D)x³`; `k=0`; zero ring; `q=0` | `6x²+6x` both sides; `(f(D)xᵏ)(0)=k!fₖ`; `t(D)1=0=D1`; Leibniz `0=0` | true over every commutative ring | none |
| 1.2 `shiftInvariant`, `taylor_mem_shiftInvariant` | `(E−I)Eᵇx²`; mult. by `x` | `2x+2b+1` both orders; `D(x·x²)=3x²` vs `xD(x²)=2x²` | true; negative control separates | none |
| 1.3 indicator, representation, isomorphism | `(1−t)⁻¹(D)x³`; mult. by `x`; `ℤ/2`, `x²+x` | `x³+3x²+6x+6`; indicator `0` but operator `≠0`; vanishes at `0,1`, nonzero | true; needs shift invariance and unique division | none |
| 1.3 `mem_shiftInvariant_iff` (commute with `D`) | `T` commuting with `D`, `deg Tp` vs `deg p` | `D^{deg p+1}Tp = T D^{deg p+1}p = 0`, so `deg Tp ≤ deg p` over `ℚ` | finite Taylor sum legitimate; true | none |
| 1.3 `isUnit_derivativeActionₗ_iff` | `f=t`; `f=1−t`; zero ring | `D1=0` not injective; inverse `Σ Dᵏ`; both sides true | true | none |
| 2.1–2.2 `shefferPoly`, degree, value at 0 | `g=1/(1−2t)`, `φ=3t+t²`; `φ=t²` | `s₁=3x+2`, `s₂=9x²+14x+8`, lead `3ⁿ`, `sₙ(0)=n!2ⁿ`; `s₁=0`, `s₂=2x` | true; unit `φ′(0)` needed; `[Nontrivial]` needed | none |
| 2.3 operator rule, index shift, bridge | `g=1,φ=t,σ=t`; `φ=t²` (deg `sₙ<n`); `φ=2t`; zero ring | `Dxⁿ=nxⁿ⁻¹`; terms `k>deg sₙ` vanish both sides; `IsSheffer` false (`u₁=2`); `IsSheffer` false vs equality true | true with stated hypotheses | none |
| 3.1 delta operators (`…_iff`, kernel/degree) | `E−I`; `D²`; `D+I`; constant `p`; zero ring | `(E−I)x=1`; `D²x=0`; `x+1` not constant; `natDegree 0 = 0−1 = 0`; iff true both sides | true, no `[Nontrivial]` needed | none |
| 3.2 basic sequences | `f=2t+t²`; `(x−1)ₙ` for `E−I`; `(x)ₙ` for `I−E⁻¹` | `p₁=x/2`, `p₂=x²/4−x/4`; `s₁(0)=−1`; `2x−2≠2x` | true; each condition excludes a wrong model | none |
| 3.3 `isBinomialType_iff` | `(sx)ⁿ` over `ℚ[s]`; `(1,0)xⁿ` over `ℚ×ℚ`; `xⁿ+1`; zero ring | binomial, `s` not unit, not basic; `p₀=(1,0)≠1`; `2≠4`; both sides false | true; unit hypothesis necessary; converse route gives `e=1`, `d=0` | none |
| 3.4 named delta operators | `∇x⁽ⁿ⁺¹⁾`; `T₂` under `log(1+D)` and `D`; `PowerSeries.log` at the pin | `(n+1)x⁽ⁿ⁾`; `DT₂=2x+1≠2x`; `log` is `log(1+X)`, inverse `exp−1` | true | none |
| 4.1 Sheffer sequences, `S⁻¹pₙ`, Sheffer identity | `(x−1)ₙ` for `E−I`; `φ=f` instead of `f̄`; `Q=D+xD²` | gf `(1+t)^{x−1}`, `E sₙ=(x)ₙ`; `(E−I)T₂=2x+2≠2x`; indicator `t`, `QEx²=4x+2≠4x+4` | true; `hQ` in the iff is needed (`S=1` otherwise) | none |
| 4.2 `isAppell_iff` | `ℚ×ℚ`, `e xⁿ`; `s₀=0`; char `p` | Appell, lead `s₀(0)≠0`; `deg s₁<1`; fails in char `p` (Lean has `ℚ`-algebra) | true over non-domains | none |
| 5.1 expansion theorem, series form | `T=Eᵃ,Q=D`; `T=D,Q=E−I` | Taylor; `(D(x)ₖ)(0)=(−1)ᵏ⁻¹(k−1)!` (Gregory) | true | none |
| 5.2 Pincherle derivative | `E−I`; `D`; `D²`; product rule | `E`; `I`; `2D` not invertible; `TSx−xTS` both sides | true over every commutative ring | none |
| 5.3 transfer formulas | `P=I`; `P=Eᶻ`, `n=1` | `xⁿ⁺¹`; `(1+zD)Eᶻ(x−2z)=x=A₁`; `x(1−2zD)x=x(x−2z)=A₂`; coefficient match `(n−1)!/(k−1)![tⁿ⁻ᵏ]π⁻ⁿ` | true | none |
| 5.4 Abel polynomials, Abel's identity | `n=1,2`; `z=0`; `DEᶻ(x−2z)²`; tree-function form | `x+y`; `y²+2x(y+z)+x(x−2z)=(x+y)²`; binomial theorem; `2(x−z)=2s₁`; `x(x−nz)ⁿ⁻¹` for `n≥1` | true; `n=0` of the tree formula undefined | C03 |
| 6.1 umbral composition | `(x)ₙ∘(x+1)ⁿ` and reverse; Touchard `∘ (x)ₙ` | `x²+x` vs `x²+x+1`; `xⁿ` | true, not commutative | none |
| 6.2 composition law | `(1/(1−t),t+t²)`, `(eᵗ,2t)`, `n=1`; `g=1,f=t` | `2x+2` both sides; wrong order `2x+3` | true; order pinned | none |
| 6.3 Sheffer group | `(1,t)`; `(1,eᵗ−1)`; image both inclusions; injectivity | `xⁿ`; Touchard (Roman's pair gives `(x)ₙ`); `h̄(h)=t`, `φ′(0)` unit; statable, elaborates | true | C01 |
| 6.4 subgroups | `ℚ×ℚ`: `e xⁿ ∘ e′xⁿ`; zero ring; `(eᵗ,eᵗ−1)` | `0`, not Appell; LHS false, RHS true (so `[Nontrivial]` needed); `d≠1` | true | none |
| 6.5 connection constants | `(xⁿ,(x)ₖ)`; `((x)ₙ,xᵏ)`; `(x⁽ⁿ⁾,(x)ₖ)` | `[1,eᵗ−1]`, `S(5,3)=25`; `[1,log(1+t)]`, `s(5,2)=−50`; `h(f̄)=t/(1−t)`, `L(4,2)=36` | true; order of composite pinned | none |

- Downstream use: the isomorphism theorem (Summary, first bullet), 5 clauses: `ℚ`-algebra `A` → section binders; `A⟦t⟧` → Mathlib `PowerSeries`; shift-invariant operators → 1.2 `shiftInvariant`; `f ↦ f(D)` → 1.1 over SpecialFunctionsOrthogonalPolynomialsGeneral 10.3; algebra isomorphism → `exists_algEquiv_shiftInvariant`.
- Downstream use: binomial type ⇔ basic sequence of a delta operator (Summary, second bullet), 4 clauses: `IsBinomialType` → 3.3; unit coefficient → `Polynomial.coeff`; `IsDeltaOperator` → 3.1; `IsBasicSequence` → 3.2.
- Downstream use: the Sheffer correspondence named in BellPolynomialsAndRiordanArrays, *Downstream consumers*, 5 clauses: `RiordanGroup` → its 2.1 (local copy, compared verbatim); row polynomials → 2.1–2.2 `shefferPoly`; umbral composition → 6.1; product → `RiordanGroup.toSheffer_mul`; image → `range_toSheffer`; injectivity → prose only (C01).
- Source locators checked against the text: 0 of 69 (see Not verifiable).
- Library declarations opened at the pins: `PowerSeries.log` and `subst_log_exp_sub_one` (`Mathlib/RingTheory/PowerSeries/Log.lean:49, 147`), `PowerSeries.substInvOfIsUnit` (`Mathlib/RingTheory/PowerSeries/Substitution.lean:567`), `HasUniqueDiv.of_module_rat` (`Mathlib/Algebra/Module/Rat.lean:127`), `fwdDiff_iter_eq_sum_shift` (`Mathlib/Algebra/Group/ForwardDiff.lean:137`), `Derivation.taylorExp_apply_eq_sum` (`TauCeti/RingTheory/Derivation/TaylorExp.lean:183`), `TauCeti.descPochhammer_natDegree` (`TauCeti/RingTheory/Polynomial/Pochhammer.lean:65`); all 59 `#check` lines elaborate.
- Duplication by object: no shift-invariant, delta-operator, binomial-type, Sheffer, Appell, Pincherle, umbral, Touchard or Abel-polynomial declaration in Mathlib (1b1ccf4) or Tau Ceti (2fd255d); the vanishing lemma of 1.3 is not in the pinned Tau Ceti.
- Cross-roadmap citations resolved: 20 (SpecialFunctionsOrthogonalPolynomialsGeneral 10.1, 10.3; BellPolynomialsAndRiordanArrays 1.1, 2.1, 2.3, 6.1–6.4; FormalLagrangeInversion 4.1, 4.3, 7.2; StirlingLahAndBellNumbers 1.2, 1.3, 1.4, 6.3; ExponentialFormulaAndLabelledStructures 2.2; SpecialFunctionsGamma 4.3; ClassicalArithmeticCompletion 3.38), each making the statement it is cited for; the nine local copies agree with their owners' definitions.
- Elaboration: `Suggested.lean` elaborates with 40 `sorry` warnings and nothing else; no `set_option`, no sorry'd data. Elaborated types compared with the README for all 77 declarations (one difference, N03).
- One-tactic probe on six admitted targets: none closes by `rfl` or `simp` with the definitions unfolded (only the shift half of `taylor_mem_shiftInvariant` does).
- Dependency check: `depcheck: 51 roadmaps, 247 edges, 0 problem(s)`; no change outside the folder.

Overlap check: read BellPolynomialsAndRiordanArrays, EulerAndNorlundPolynomials, StirlingLahAndBellNumbers, FormalLagrangeInversion, SpecialFunctionsOrthogonalPolynomialsGeneral; nothing shared. `derivativeAction`, `IsSheffer` and the normalized lowering criterion: SpecialFunctionsOrthogonalPolynomialsGeneral 10.3 (cited); Riordan group, exponential arrays, Stirling and Lah arrays: BellPolynomialsAndRiordanArrays (cited, and it hands the Sheffer correspondence, umbral composition and binomial type to this roadmap); Stirling and Lah expansions: StirlingLahAndBellNumbers (cited as instances); the Appell property of the Euler and Nörlund polynomials: EulerAndNorlundPolynomials (instances, no general notion).

Source independence: 0 passages compared with 0 sources, because none of the five texts could be read; largest share Rota–Kahaner–Odlyzko, 33 of 69 locators; contents not compared with its text. By the README's own page locators the layers do not run in that article's order (Layer 1 cites pp. 687–694, Layer 3 pp. 687–693, Layer 4 pp. 698–702, Layer 5 pp. 691–696 and 744–745, Layer 6 pp. 708–710), and Layer 2 has no counterpart in it.

Research link: the headline targets are the theorems of Rota–Kahaner–Odlyzko (1973) and Roman (1984), with the Riordan-group form of Shapiro et al. (2022) (README references); Sheffer theory is the stated prerequisite of Meixner's classification of orthogonal Sheffer polynomials (SpecialFunctionsOrthogonalPolynomialsGeneral README, beyond-scope list).

## Not verifiable

- Rota–Kahaner–Odlyzko 1973: the publisher's host is treated as paywalled by the sources service and a co-author's page failed on a certificate error; all 33 locators unread.
- Roman 1984, Kung–Rota–Yan 2009, Shapiro et al. 2022, Comtet 1974: books with no legal open copy found; all locators unread. This covers every target of the seeded sample (1.1–1.3, 2.3, 3.1, 3.3, 3.4, 5.1, 5.2, 5.4, 6.1–6.5): their mathematics was checked, their locators were not.
- lean-COMB at commit 8341dcc: the repository was not opened; the README's list of what it contains is unchecked.

Automatic checks set aside as false positives: the section comment "Supplier declarations named in the README" was flagged as having no declaration under it, but it heads the block of `#check` lines that pin library declarations, which is allowed.

## Source issues

- none

## For the human reviewers

- **Not tested.** Rota–Kahaner–Odlyzko (1973) has 33 of the 69 locators; neither it nor the other four sources could be read, so wording and arrangement were not compared with any source text.
- **Licence.** The README (*Prior formalization*) says the author's lean-COMB (Apache-2.0) proves most of the roadmap; several `Suggested.lean` names coincide with names it lists (for example `isBasicSequence_descPochhammer`, `umbralComp_shefferPoly`, `IsBasicSequence.eq_sum_connection`).
- **Suppliers in open pull requests.** Three suppliers (BellPolynomialsAndRiordanArrays, FormalLagrangeInversion, StirlingLahAndBellNumbers) are new roadmaps still in open pull requests by the same author; this one cannot merge before the first two.
