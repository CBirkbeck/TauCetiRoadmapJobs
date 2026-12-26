# FIX-RT-ResolutionInPositiveCharacteristicPartIV~2

Two red-team passes of round 2. Pass a (needs changes) has one finding, one small correction and
two format notes. Pass b (accepted) has two small corrections and four format notes. Pass a's N02
and pass b's N01 are the same note. Each item is settled once below.

## RT-ResolutionInPositiveCharacteristicPartIV~2a/F01 (P2) — applied

4.1: "Prove (OAI26lib, …)" → "Prove, for an anisotropic presentation `P` over `k` (OAI26lib, …)",
as filed §7 and the source (`hP : AnisotropicPresentation p P`) have it. Pattern: the Layer 4
opening's "leading terms have no common nontrivial zero" → "are anisotropic (4.1, 4.3)", now for
infinite `k`, as 4.3 states. No other "Prove" sentence lacks its hypothesis.

## RT-ResolutionInPositiveCharacteristicPartIV~2a/C01 (small correction) — applied

Summary: the sentence on defect fields ("is the closure `F` … such that …") named only some clauses
of 7.1. It now reads "consists of" the closure `F`, a metric ultrapower `Ω` of `F` inside `Z`,
diagonal-stable for a diagonal datum on `Z`, and lifts in `k[t]` of a residue p-basis, "such that"
the residue and arc clauses hold.

## RT-ResolutionInPositiveCharacteristicPartIV~2a/N01 (format note) — applied

Layer 4 Dependencies: 4.1 "compares the hypothesis of (b) with Mac Lane's criterion in the
Conventions of DefectOfValuedFields (comparison)". New contract bullet under DefectOfValuedFields:
"Conventions (separable and regular extensions): Mac Lane's criterion, the comparison for 4.1(b)".
On main the criterion is in that roadmap's Conventions, under "Separable and regular extensions".

## RT-ResolutionInPositiveCharacteristicPartIV~2a/N02, RT-ResolutionInPositiveCharacteristicPartIV~2b/N01 (format note) — not actionable in this package: the second adder of PadicFunctionalAnalysis §1.5 to merge renumbers; this unit must keep 1.5

No change. Layer 1 of PadicFunctionalAnalysis on main still ends with `### 1.4 Finite Banach
modules`. So the rule on additions gives this unit the id 1.5, and the worker refuses any other id.
The clash with the other adders (ArithmeticTensorProductFormulaPartIII,
ActivationOfProjectedProductsPartIII and their packages) is settled by merge order at the port. Both
passes agree that the reason holds.

## RT-ResolutionInPositiveCharacteristicPartIV~2b/C01 (small correction) — applied

Examples of Layer 9: "for `n ≥ 1` they are open in this roadmap" → "for `n ≥ 1` this roadmap
states them without asserting them". This agrees with the layer's opening and with the statuses of
9.1 and 9.2 ("proved in OAI26lib … Nothing here asserts it").

## RT-ResolutionInPositiveCharacteristicPartIV~2b/C02 (small correction) — applied

`IsAdditivePolynomial` → `IsPPolynomial` in `Suggested.lean`: the definition, its use in
`IsAnisotropicPresentation`, and the docstring. That docstring now says the supplier's Conventions
use the same name for this exponent condition. README 4.1: "Lean: `IsPPolynomial` (the exponent
condition, a p-polynomial), …". The prose word "additive" and the OAI26lib locator are unchanged.

## RT-ResolutionInPositiveCharacteristicPartIV~2b/N02 (format note) — applied

Scope and ownership: "MetricUltraproductsOfNormedRings Layer 3 and §§5.3, 5.4, 6.4 and 6.5" →
"MetricUltraproductsOfNormedRings Layer 3 and MetricUltraproductsOfNormedRings §§5.3, 5.4, 6.4 and
6.5". A scan for "Layer N and §" turned up no other mixed list in the README.

## RT-ResolutionInPositiveCharacteristicPartIV~2b/N03 (format note) — applied

6.2(c) gains: "Here distortion is the inequality of 3.1 for the fixed prime `p`, which makes sense
in every normed field; no characteristic is asked of `E`." The statement needs no characteristic.
The route passes a closed condition on polynomial norms to the limit
(MetricUltraproductsOfNormedRings §6.4(b), stated for any normed fields). The filed §4(iii) asks no
characteristic either.

## RT-ResolutionInPositiveCharacteristicPartIV~2b/N04 (format note) — disputed

No change. The rule on additions allows added lines only in the new unit or in the supplier's lists
(suppliers, consumers, references, Dependencies). The layer's `### Examples` is none of these, so
the Checks cannot move there. Checks inside a unit are the supplier's own style:
PadicFunctionalAnalysis §0.3 on main carries its own `**Checks.**`. Pass b found both Checks true.

## Evidence

- **F01.** Filed §7, Statement: "Let k have characteristic p and P be an anisotropic presentation.
  (i) … (iv) …". The README's (a) is the filed (i) and its (b) is the filed (iv). Without the
  hypothesis, `P = (X^p, −X^p)`, `x = (X, X)` gives `Σ P_i(x_i) = 0` with `x` nonconstant and
  `x(0) = 0`, so both clauses of (a) fail. `P = (0)` refutes (b). Both counterexamples are now
  outside the statement. The Check "Anisotropy is needed in (a)" stays as the negative control.
- **F01, pattern scan.** Every "Prove" sentence of the README (23) was read with its section's
  opening. Each one either states its hypotheses in the sentence or in a leading "Let …", or sits
  under a standing hypothesis of its layer (Layer 3: `F` of characteristic `p`; 5.2: "Fix a frame
  action"). 4.2, 4.4 and 5.3 already name the anisotropic presentation. The Summary's "split through
  additive polynomials with anisotropic leading terms" is accurate.
- **C02.** On main, AdditivePolynomialsAndWoundUnipotentGroups gives `IsPPolynomial` in its
  Conventions ("A *p-polynomial* … (`IsPPolynomial`)") as the same exponent condition, in any family
  of variables. It keeps `IsAdditivePolynomial` (§1.1) for the identity. No README or Lean file of
  another board package or open head uses this roadmap's Lean name (grep). `design/plan.json` names
  `IsAdditivePolynomial` only in an OAI26lib locator (`where`), and that locator is unchanged.

## Adversarial pass on the changed statements

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 4.1(a), for an anisotropic presentation | `P = (X^p − X)` over `𝔽_p(t)`, `x = X²` | `Σ = X^(2p) − X²`, of degree `2p`, not constant | consistent: nonconstant `x` gives a nonconstant sum | F01 |
| same | `P = (X^p, tX^p)` over `𝔽_p(t)`, `x = (X, 1)` | leading terms `y_1^p + t y_2^p` vanish only at `0` (`t ∉ 𝔽_p(t)^p`); degree-`p` coefficient `1·1^p = 1 ≠ 0` | true | none |
| same | `(X^p, −X^p)`, `x = (X, X)` | leading terms vanish at `(1, 1)`, so not anisotropic | outside the statement; Check kept | none |
| same, second clause | `P = (X)`, `x = (c)`, `c ∈ k` | `x` constant, so `x = x(0) = 0` | true | none |
| 4.1(b) | `P = (X^p, aX^p)`, `a` in a p-basis `z`, `L = k(a^(1/p))` | zero `(a^(1/p), −1)` over `L`; `a ∈ L^p`, so `z` is not p-independent in `L` | hypothesis fails; Check true | none |
| same | `P = (0)` | not a presentation over `k` (nonzero required) | outside the statement | F01 |
| Layer 4 opening | `f = x^p + b^p y^p`, `k` infinite | 4.3 gives `(X^p)`, anisotropic | agrees with 4.3, which asks `k` infinite | sentence restricted to infinite `k` |
| Summary, defect field | the clauses of 7.1 | ground `k` perfect with all radii; `F` the closure, `(tᵢ)` a p-basis; `F ⊆ Ω` a metric ultrapower, `Ω` diagonal-stable; markers in `k[t]` with residues a p-basis of `κ_F`; (defect); (no potent arc) | all seven clauses named | C01 |
| 6.2(c), any characteristic | `E = ℚ` (characteristic `0`) with the absolute value, `p = 2`, `Ω = ℚ^U ≅ ℝ`; `x = (2)` and `x = (−2)` | for `(2)` the p-sums `c_0² + 2c_1²` are at least each term, on `ℚ` and on `ℝ`: distortion `1` on both sides; for `(−2)`, `c = (√2, 1)` gives the sum `0` and a term `2` in `ℝ`, and `(q_m, 1)` with `q_m → √2` gives sums tending to `0` with terms tending to `2` in `ℚ`: no finite distortion on either side | true; nothing about characteristic `p` is used | N03 |
| same | `E = 𝔽_p((t))`, `x = (t)`, distortion `1`; diagonal onto | `j(x) = (t)` in `Ω ≅ E`, distortion `1` | true | none |
| `IsPPolynomial` | `X^p + X`; `X²` with `p = 3`; `0`; `1` | exponents `p` and `1 = p⁰`: yes; `2`: no; empty support: yes; exponent `0`: no | the README's 4.1 notion (nonzero asked in `IsAnisotropicPresentation`) | renamed only |
| Layer 9 Examples | `n = 0`; `n ≥ 1` | (defect) fails for the empty family, so 9.1 holds; the hypothesis of 9.2 fails | "states them without asserting them" matches the statuses | C01 of pass b |

## Checks

- **Elaboration.** From the content checkout, `lake env lean` on
  `packages/ResolutionInPositiveCharacteristicPartIV/Suggested.lean`: exit 0, about 10 s. Eight
  warnings `declaration uses 'sorry'` (lines 103, 138, 201, 256, 277, 303, 364, 417), nothing else.
  No `TauCeti.*` object file was missing.
- **Signatures.** I elaborated two scratch copies, the file at the round's start and the file now,
  each with `#check @name` for all 30 declarations. With locations stripped, the outputs differ in
  one line: `IsAdditivePolynomial : ℕ → {R : Type u_1} → [inst : CommRing R] → Polynomial R → Prop`
  became `IsPPolynomial : …` with the same type. `IsAnisotropicPresentation` keeps its type. No
  binder was lost.
- **Dependency check.**

```text
depcheck: 145 roadmaps, 717 edges, 0 problem(s)
```

  No UPWARD, CYCLE or `moved:` line. The counts went up from round 1's 141/694 as main gained
  roadmaps. DefectOfValuedFields was already a supplier, so the new comparison in Layer 4 adds no
  roadmap.
- **Section check.**

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: MetricUltraproductsOfNormedRings (#7675 at bab5dad); ResolutionInPositiveCharacteristicPartV (#7897 at 7146d9a)
sections: 0 finding(s) against f9ae68175bc1 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

No gate failures were listed for this round.

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 4.1 | AdditivePolynomialsAndWoundUnipotentGroups §§1.1 and 3.6 | yes, on main (`### 1.1 The additive identity`, `### 3.6 Principal parts and Tits' lemma`) | yes | additive ⇔ p-polynomial when `p = 0`; Tits' lemma (1) ⇒ (2) for route step 1 |
| 4.1 | DerivedDeRhamCohomology §0.23 | yes, on main (`### 0.23 p-bases and the dimension of differentials`) | yes | p-bases of fields, for (b) |
| 4.1 (Dependencies) | DefectOfValuedFields, Conventions | yes, on main (Conventions, "Separable and regular extensions") | yes | comparison: Mac Lane's criterion, linear disjointness from `K^(1/p)` |
| 6.2 | MetricUltraproductsOfNormedRings §§2.4, 3.1, 3.6, 6.4 and 6.5 | yes, open head (`### 2.4`, `### 3.1`, `### 3.6`, `### 6.4 Polynomial norms and specialisation`, `### 6.5 Finite p-bases and their distortion`) | yes | §6.4(b) passes a closed condition on polynomial norms in any normed fields, as (c) needs with no characteristic |

## For the maintainer

- Renamed Lean name: `IsAdditivePolynomial` → `IsPPolynomial` (4.1). No other roadmap, package or
  open head cites the old name. No section id, addition, `additions.json` entry, `plan.json` entry
  or `metadata.toml` line changed.
- PadicFunctionalAnalysis §1.5 still has other adders (two open pull requests and two packages):
  the second to merge renumbers its addition and its citations.
- The licence questions in both passes' "For the human reviewers" sections list no finding, and
  nothing was changed for them.

## Beyond the filed text

- The Layer 4 Dependencies sentence and the contract bullet on Mac Lane's criterion (the comparison
  that 4.1's prose already made).
- The clause in 6.2(c) saying that distortion needs no characteristic.

## Filed text

| filed | where | carried |
|---|---|---|
| §7, Statement (i) and (iv) | 4.1(a), (b) | same: the filed hypothesis "P an anisotropic presentation" is now carried, where the README had dropped it; the Lean name of the additive notion is `IsPPolynomial` |
| §7, preamble (anisotropic leading terms) | Layer 4 opening | reworded: the opening now uses the filed notion and the filed scope of (iii) (`k` infinite) |
| §4(iii) | 6.2(c) | same statement; a clause says that no characteristic is asked, as the filed text asks none |
| §5 (defect fields) | Summary | the Summary now names every clause of the filed definition; 7.1 is unchanged |
| §14(a), (b) | Layer 9, Examples | reworded: "open in this roadmap" → "states them without asserting them"; statuses unchanged |
