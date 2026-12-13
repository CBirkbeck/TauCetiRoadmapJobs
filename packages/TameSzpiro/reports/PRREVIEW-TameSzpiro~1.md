# Review of TameSzpiro (pull request #5539 at 15b9e51)

**Verdict:** needs changes

**Summary.** Changes are needed, for two reasons, neither of which is an error in the mathematics: every identity, exponent and Check of the README was recomputed and holds. `Suggested.lean` states none of the roadmap's three headline theorems although all are statable at the pins, and the local theorem of §1.2 is stated only for `ℤ` at `p ≥ 5` although its statement and its route are those of any discrete valuation ring with perfect residue field of characteristic not 2 or 3. There are three small corrections and three format notes, none blocking. No cited source could be read legally, and the main source is a preprint one day old: both are left to the human reviewers.

## R01 (P2) — `Suggested.lean` states none of the headline theorems, although each is statable at the pins

The file is the roadmap's acceptance test, and as it stands a finished roadmap is tested against nothing: its three theorems are proved arithmetic on a reduction symbol and two free natural numbers, and its module docstring says that the agreement with Tate's algorithm "is a separate target in §1.2". The headlines are the agreement of the numerical tests with the reduction symbol (§1.2), the primitive radical divisibility `R⁶ ∣ 6⁶ (A/G)² (B/G)³ P` (§2.2), and the conditional height estimate (§3.1, the display of the Summary). Every carrier they need is at the pin: `WeierstrassCurve.reductionSymbol` over `Localization.AtPrime v.asIdeal` (the form `WeierstrassCurve.algorithmicConductor` uses), `WeierstrassCurve.reducedMinimalModel`, `TauCeti.AbcConjecture`, Mathlib's `c₄`, `c₆`, `Δ`, `Nat.factorization` and `Nat.primeFactors`.

A probe statement of this shape elaborates against `TauCeti.AlgebraicGeometry.EllipticCurve.Szpiro` with `sorry` as its only warning:

```lean
theorem probe_symbol (E : WeierstrassCurve ℚ) [E.IsElliptic] (W₀ : WeierstrassCurve ℤ)
    (hW : W₀.baseChange ℚ = reducedMinimalModel E) (v : HeightOneSpectrum ℤ)
    (p : ℕ) (hp : v.asIdeal = Ideal.span {(p : ℤ)}) (h5 : 5 ≤ p) :
    E.reductionSymbol (Localization.AtPrime v.asIdeal) = .IStar 0 ↔
      (p : ℤ) ∣ W₀.c₄ ∧ W₀.Δ.natAbs.factorization p = 6 := by
  sorry
```

and so does a bound `∃ C, ∀ E W₀, W₀.baseChange ℚ = reducedMinimalModel E → max(|c₄|³, c₆², 1728|Δ|) ≤ C * ∏ p ∈ …, p ^ …` under `(h : AbcConjecture)`. The attempt showed one thing the prose hides: `integralModel ℤ (reducedMinimalModel E)` does not elaborate without an `IsIntegral` instance, so the statements quantify over an integral equation `W₀` with `W₀.baseChange ℚ = reducedMinimalModel E`.

The smallest change: state, each with `sorry`, (i) the symbol at `p ≥ 5` equals `s` if and only if `s.tameInvariantTest p |c₄| v_p(Δ)` on such a `W₀`, with `v_p(G) = s.tameGcdOrder`; (ii) the divisibility of §2.2; (iii) the estimate of §3.1 from `TauCeti.AbcConjecture`, with the class products defined by a real body (a product over `W₀.Δ.natAbs.primeFactors` filtered by `5 ≤ p` of `p ^ (g_s + (1 + ε/6) t_s)` at the symbol `s` of `p` is enough). The four definitions already in the file are the ones these statements need.

## R02 (P2) — §1.2 is stated for `ℤ` at a prime `p ≥ 5`, but its statement and its route are those of a general discrete valuation ring

A library user with a curve over a number field, or over a local field of residue characteristic at least 5, gets nothing from §1.2, although nothing in it is special to `ℤ`. The section asks "For an integral equation over ℤ minimal at p≥5 with nonsingular generic fibre" for the symbol to be read from `d = v(Δ)` and divisibility of `c₄`. The route it gives uses only a uniformiser, the terminal conditions and unit scaling of `c₄` and `Δ`; the valuation arithmetic that makes the ten tests exhaustive and disjoint on minimal equations (recomputed below for every `d`) uses only `c₄³ − c₆² = 1728Δ` with 2 and 3 units. The pinned objects are already general: `WeierstrassCurve.reductionSymbol R` and `WeierstrassCurve.IsTateTerminal` are defined for any discrete valuation ring `R` with perfect residue field.

The smallest change: state §1.2 for a discrete valuation ring `R` with perfect residue field of characteristic not 2 or 3 and a minimal equation over `R`, with the tests of §1.1 read on the valuations (`v(c₄) = 0`; `v(c₄) ≥ 1`; `1 ≤ v(c₄) ≤ 2`; `v(c₄) ≥ 3`; and `v(Δ) = d_s`), together with `min(3v(c₄), 2v(c₆)) = g_s`; then the statement over `ℤ` at `p ≥ 5`, which Layers 2 and 3 use, is its case `R = ℤ_(p)`, and the natural-number test of §1.1 stays as that case's form.

## C01 — The route for the common factor in §1.2 omits the row `IV`

The sentence "The I₀* and II* rows require p²∣c₄ and p⁴∣c₄ respectively for the claimed gcd orders" (line 106) leaves out a third row whose test is too weak for its gcd order. With `G = gcd(A, D)` one has `v_p(G) = min(3v(c₄), d)`; at `IV` the test gives only `v(c₄) ≥ 1` and `d = 4`, and `v(c₄) = 1` would give 3, not `g = 4`. (It cannot occur: `v(c₆²) = 3` is odd. So the row needs `p² ∣ c₄` exactly as `I₀*` does.) Add `IV` to the sentence beside `I₀*`.

## C02 — The proved declarations of `Suggested.lean` ask an implementer for nothing

`tameGcdOrder_le_discriminantOrder` closes by `cases s <;> simp`, `tameGcdOrder_add_tameRadicalWeight` by `rfl` after a case split, and the six `example`s compute values, three of them the Check of §1.1 at `d = 8`. `tame_primitive_radical_bound` is the real local step of §2.2, but it is a statement about a symbol and two free natural numbers. Once the headlines of R01 are stated, would you mark these as sanity checks of the definitions in a comment, or keep the inequality and leave the value computations to the README's Checks, where they already stand.

## C03 — §§1.1, 2.1 and 2.2 carry no source locator, and §1.2 cites [T, S] without a step

A reader cannot tell which statement of [H] each target is: [H, §§1–2] is named only in the scope paragraph and [H, §2] in §3.1. Give at each target the theorem, table or section number of [H] it restates, and in §1.2 the steps of [S, IV §9] that the terminal conditions for each row come from.

## N01 — Mathematics is written in LaTeX throughout

Every formula of the README is between dollar signs, with `\mathbb`, `\prod`, `_{…}` and `^{…}`. The house style is Unicode with code spans (`v_p(G) ≤ 21`, `H ≤ C_ε ∏_T R_T^(g_T + (1 + ε/6) t_T)`) and indented code blocks for displays.

## N02 — Form of the Lean file

The declarations live in `TauCeti.ReductionSymbol`, the library's own namespace, where a later library declaration of the same name would clash; the roadmap's namespace is `TauCetiRoadmap.TameSzpiro` (dot notation survives with `open`, or with the symbol as an explicit argument). Two theorems have no docstring. The README names none of the four definitions, so §1.1's table cannot be matched to `tameDiscriminantOrder`, `tameGcdOrder`, `tameRadicalWeight` and `tameInvariantTest`: one clause in §1.1 would do.

## N03 — Two attributions in the supplier lists

`Int.gcd_ediv_gcd_ediv_gcd` is listed under Mathlib but is in Lean core (`Init.Data.Int.Gcd`). The scope paragraph cites "*Elliptic curves*" by title: the roadmap is `EllipticCurves`, and what is used is its Layer 4 (Tate's algorithm), Layer 4.5a (minimal equations) and Layer 8 (the Szpiro and abc statements and their implications).

## Questions for the author

- Is the table of §1.1 with §1.2 the classical reading of the Kodaira type from `(v(c₄), v(c₆), v(Δ))` in residue characteristic not 2 or 3 (Papadopoulos, J. Number Theory 44 (1993), Tableau I; Silverman, *The Arithmetic of Elliptic Curves*, 2nd ed., Table 15.1), restated with `v(c₆)` eliminated? I could open neither text. If so, a locator into one of them would give §1.2 a refereed source for its statement.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| §1.1 tests exhaustive and disjoint on minimal inputs | `d = 1…12`, `v(c₄) = 0,1,2,3,≥4` | `d=8`: v=0 `I₈`, v=2 `I₂*`, v≥3 `IV*`, v=1 gives `v(c₆²)=3` impossible; `d=5`, v≥1 impossible; `d=10`, v=3 gives 9 odd | holds | none |
| §1.1 `g_s ≤ d_s` and `g_s + t_s` | all ten rows | sums: 0; 6,6,6,6,6; 12,12,12,12; strict `g<d` only at Iₙ (0<n), Iₙ* (6<n+6) | holds | none |
| §1.1 `d_s + 1 −` component count | all ten rows, pin `componentCount (I n) = max 1 n` | 0; `n+1−n=1`; 3−1, 4−2, 5−3, 7−5, `n+7−(n+5)`, 9−7, 10−8, 11−9, all 2 | holds | none |
| §1.1 Check | `p=5, d=8, x=1, 25, 0` | `I₈`; `5∣25`, `125∤25` → `I₂*`; `125∣0` → `IV*` | holds | none |
| §1.2 `v_p(G) = g_s`, rows II to I₀* | `min(3v(c₄), 2v(c₆))` | II min(≥3,2); III min(3,≥4); IV min(≥6,4); I₀* 6, forced by `d=6` | holds | C01 (IV needs `p²∣c₄`) |
| §1.2 `v_p(G) = g_s`, rows Iₙ* to II* | `min(3v(c₄), 2v(c₆))` | Iₙ* (6,6); IV* (≥9,8); III* (9,≥10); II* (≥12,10) | holds | none |
| §1.2 Check | `y²=x³+5⁴`; `y²=x³+25x` | `c₄=0`, `Δ=−2⁴3³5⁸`, `G=c₆²`, `v₅=8`; `c₄=−48·25`, `c₆=0`, `Δ=−2⁶5⁶`, `v₅(G)=6` | holds | none |
| §2.1 `v₂(G) ≤ 21`, `v₃(G) ≤ 16` | `u=4`, `u=9` in the pinned implication | `4⁴∣27c₄ ⇔ 2⁸∣c₄`, `4⁶∣54c₆ ⇔ 2¹¹∣c₆`: max(3·7, 2·10)=21; `3⁵`, `3⁹`: max(3·4, 2·8)=16 | holds | none |
| §2.1 Check | `y²=x³+25x` | globally minimal (`v₂(Δ)=6`), `U=5⁶`, `t(I₀*)=0` so `P=1` | holds | none |
| §2.2 triple | signs, `c₄<0` | `c₆² + 1728Δ = c₄³`; `gcd(B,D)=gcd(A,B)`; `g<e ⇒ a=b` | holds | none |
| §2.2 `6r+5g ≤ 2a+3b+t_s`, unstarred rows | extremal `(a,b)`; good prime with `p∣c₄` | I₀ (3,0): 6≤6; Iₙ: 6≤6; II: 16≤16; III: 21≤21; IV: 26≤26 | holds, tight | none |
| §2.2 same inequality, starred rows | extremal `(a,b)` | I₀* (6,6): 30≤30, (6,8): 36≤36, (9,6): 36≤36; Iₙ*: 36≤36; IV*: 46≤46; III*: 51≤51; II*: 56≤56 | holds, tight | none |
| §2.2 at 2 and 3 | any `a,b ≥ g` | `6r+5g ≤ 6+5g ≤ 2a+3b+6` | holds | none |
| §2.2 Check | `(6,6,6)`, `(6,6,8)` | `r=0`: 30≤30; `r=1`, `t=6`: 36≤36; undivided radical in the first case: 36≤30 false | holds | none |
| §3.1 absorption | general `ε`; `ε=6` | `1−5η = 36/(36+5ε)`, `(1+η)/(1−5η) = 1+ε/6`, `6(1+η)/(1−5η) = 6+ε`; `G ≤ 2²¹3¹⁶U ≤ 6²¹U`; `η=1/11`, `P²`, exponents 6 and 18 | holds | none |
| §3.1 case `AB=0` | `c₄=0`; `c₆=0` | `G=B=D=H`; `G=A=D=H`; bound from `K,P ≥ 1` | holds | none |
| Summary headline | `I₀*`, `Iₙ*` | `6+(1+ε/6)·0 = 6`; `6+(1+ε/6)·6 = 12+ε` | agrees with §3.1 | R01 (absent from Lean) |
| Scope: two-term height | signed identity | `D ≤ A+B ≤ 2 max(A,B)`, so `H/2 ≤ max(A,B) ≤ H` | holds | none |
| `tame_primitive_radical_bound` (Lean) | against §2.2 | hypotheses are `g = g_s`, `g<e ⇒ a=b` with `e = d_s`; `r=0` iff `a=b=d_s=g_s` | same statement; proved in the file | C02 |
| `tameInvariantTest` (Lean) | against the table | `I 0`: `d=0`; `I (n+1)`: `¬p∣x`; `IStar (n+1)`: `p∣x ∧ ¬p³∣x`; starred triple: `p³∣x` | same as table | N02 |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Scope and ownership | EllipticCurves (Layers 4, 4.5a, 8), by title | yes, on main | yes: Tate's algorithm, minimal equations, Szpiro and abc statements with abc ⇒ modified Szpiro | no section given (N03) |

- Downstream use: the height estimate of the Summary, 7 clauses: `E/ℚ` elliptic → Mathlib `WeierstrassCurve ℚ`, `IsElliptic`; globally minimal integral equation → Tau Ceti `reducedMinimalModel` with an integral `W₀`; `H` → Mathlib `c₄`, `c₆`, `Δ`; symbol at `p` → Tau Ceti `reductionSymbol` at `Localization.AtPrime`; classes and `R_T` → §2.1; `g_T`, `t_T` → §1.1; abc → `TauCeti.AbcConjecture`. Every clause has a provider; the Lean statement is absent (R01).
- Downstream use: the agreement of §1.2, 4 clauses: minimal equation at `p` → Tau Ceti `IsMinimal`, `IsTateTerminal`; symbol → `reductionSymbol`; test → `tameInvariantTest`; `p ≥ 5` over `ℤ` → narrower than the carriers (R02).
- Source locators checked against the text: 0 of 4 ([H, §§1–2], [O, Theorem A], [T], [S, IV §9]); none readable.
- Library declarations opened at the pin: 17 (Tau Ceti `ReductionSymbol`, `componentCount`, `algorithmicOggExponent` in `TateAlgorithm/Reduction/Symbol.lean`; `reductionSymbol`, `reductionSymbol_eq_iff`, `reductionSymbol_smul`, `natCast_algorithmicOggExponent` in `Reduction/Curve.lean`; `IsTateTerminal` in `TateAlgorithm/Terminal.lean`; `reducedMinimalModel`, `isReducedMinimal_reducedMinimalModel` in `MinimalModel/Reduced.lean`; `integralModel`; `IsGlobalMinimal.dvd_six_of_pow_dvd` in `MinimalModel/DiscriminantIdeal.lean`; `Nat.factorization_radical_apply`; `AbcConjecture`, `abcConjecture_iff`; `AbcConjecture.algorithmicModifiedSzpiroConjecture`; Mathlib `WeierstrassCurve.c_relation`, `Nat.factorization_gcd`, `Nat.factorization_le_iff_dvd`, `Real.rpow_mul`). All exist with the statements used.
- Duplication by object: the pin has discriminant bounds per symbol (`TateAlgorithm/Discriminant.lean`, `LateDiscriminant.lean`) but no reading of the symbol from `c₄`, no class products and no weighted bound; EllipticCurves on main has none of them either.
- Cross-roadmap citations resolved: 1. Dependency check: `depcheck: 36 roadmaps, 147 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `Suggested.lean` elaborates with no warning and no `sorry`; no `set_option`, no sorry'd data; the seven elaborated signatures were compared with the README and none lost a binder. The automatic checks reported only the LaTeX syntax (N01).
- Overlap check: read TruncatedCountingAndTheAbcConjecture, ConsecutiveCubeLayers, EllipticCurves; `TauCeti.AbcConjecture` is used by this roadmap and by TruncatedCountingAndTheAbcConjecture and owned by neither (Tau Ceti); nothing else shared.
- Source independence: 0 passages compared with 0 sources (no cited text could be read); largest share [H], 2 of 5 locators; contents not compared with [H], whose text and table of contents could not be read.
- Research link: the headline refines, by reduction type at primes at least 5, Oesterlé's implication from abc to the modified Szpiro conjecture (Oesterlé 1988, as cited in the pinned `Szpiro` module), following Henriksson's 2026 preprint; this rests on the README and the pinned module's docstring, not on a source read.

## Not verifiable

- [H] §§1–2 (weights and the conditional estimate): the DOI is not in Crossref and the Zenodo record is on a host the sources service does not classify.
- [O] Theorem A: a PDF in a GitHub repository, host not classified.
- [T] pp. 33–52 and [S] Chapter IV §9: Springer, paywalled.
- [AA], [CH], [SA]: code repositories and an archive, not opened; the scope paragraph's sentences about them (that [SA] shows the common factor divides 1728 for semistable equations, that [AA] uses a component count) were not checked.

## Source issues

- none

## For the human reviewers

- Scope: the main source [H] is a single-author Zenodo preprint dated 12 December 2026 that credits an AI system for the main contributions to its proof; no refereed source is cited for the headline theorems of §§1.2–3.1.
- Scope: [O] is an unrefereed preprint in a GitHub repository titled *The abc conjecture*; the README uses it only for an explicit constant, calls its bound "proposed", and assumes abc as a hypothesis.
- Licence: the pull request description says `Suggested.lean` follows the author's own formalisation `ad-he-nx/szpiro-lean`; its licence was not read. [AA], [CH] and [SA] are cited for comparison only.
- Not tested: [H] has the largest share of the locators and neither its text nor its table of contents could be read, so wording and arrangement were not compared with it.
