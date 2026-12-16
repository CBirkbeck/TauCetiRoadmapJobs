# FIX-DESIGN-DonaldsonThomasTheoryDictionary~7

This round repairs review REV-DESIGN-DonaldsonThomasTheoryDictionary~6: F01, C01 and C02. The
review's tables and summary also call F01 "R01"; there is one finding. Each item was checked against
the cited sources and the roadmap's own text, and each is right. Files changed, relative to
`packages/DonaldsonThomasTheoryDictionary/`: `design/README.md`, `design/plan.json` and
`sources.toml`.

## F01 (P2) — applied

8.2 "Quivers with potential": `BPS = pφ_(Tr(W)^ζ_d) IC` became `⊕_(c∈ℂ) pφ_(Tr(W)^ζ_d − c) IC`
(option (b)), which matches PV of 3.2. The section now records DM20 Assumption 2.14 (p. 19), the
ideal condition (p. 33) and DM20's sum over values (p. 19). 7.1 says PV reduces to pφ under that
assumption. A negative-control Check was added (`x³/3 − x`).

## C01 (small correction) — applied

6.2 "Unit and associativity": "(BRI12 Theorem 4.3, cited)" became JOY07A Theorem 5.2 for S̲F̲ and SF,
under Assumption 3.4, which holds for both families (JOY07C p. 13, §4.3, Example 4.16). K(St/𝔐)
inherits it via JOY07A Theorem 3.6 (c) and BRI12 §3.5. BRI12 is marked as smooth projective over
ℂ. Pattern: the Lemma 4.4 Check also cites JOY07A (13).

## C02 (small correction) — applied

Scope, "Related roadmaps": "4.2 does not use them" became "neither 4.2 nor 4.3 states one". 4.2
cites the identification with King's quotient. 4.3 cites REI05 p. 2's reading of `H^(m)_(d,n)` as
King's quotient of framed representations, which gives it quasi-projectivity.

## Evidence for the findings

- **F01, the source.** DM20 Assumption 2.14 (p. 19; DM20 lines 1012–1013) assumes
  `crit(f) ⊂ f⁻¹(0)` for every f whose vanishing cycles DM20 takes. DM20 p. 19 (lines 1017–1019)
  says the assumption can be dropped by using `⊕_(a∈𝔸¹) φ_(f−a)`, which is the repair chosen here.
  DM20 p. 33 (lines 1798–1799) assumes that W lies in the ideal of its cyclic derivatives, so that
  `crit(Tr W) ⊂ Tr(W)⁻¹(0)`. KS11 §7.6 (p. 101; lines 3777–3779) assumes 0 is the only critical
  value and calls the general case similar.
- **F01, why option (b).** Option (a) would narrow 8.2 below what DM20 supports, since DM20 p. 19
  gives the general form. Option (b) keeps every potential and uses the same vanishing cycles as
  PV, from which 7.1 builds P^W. So 7.1 and 8.2 now agree on every W. The README says what DM20
  writes under its assumption; it does not claim more.
- **F01, the pattern.** PAD23 §2.1 (p. 13; PAD23 line 531) assumes throughout that 0 is the only
  critical value of Tr(W). 7.2's "With potential" product uses PAD23 Theorem 2.13, the
  Thom–Sebastiani equivalence on zero fibres, and dropped that hypothesis. The theorem is false
  without it: take the Jordan quiver, `W = x³/3 − x` and d = e = 1. Then `D_sg(𝔐⁰_1) = 0`, because
  the zero fibre `{0, ±√3}` is reduced. But `W(x) + W(y)` has value 0 at its Morse points
  `(1, −1)` and `(−1, 1)`, so its zero fibre has two nodes and a nonzero singularity category. 7.2 now
  states PAD23's hypothesis in DM20's form, cites DM20 p. 33 for the ideal condition and has this
  instance as a Check.
- **F01, the pattern elsewhere.** No other section has the same gap:
  - 10.2 is DL01's zero-fibre Milnor fibre `S_f` on `X₀ = f⁻¹(0)`. KS08 uses it only at the origin,
    where `W^min_E` has value 0.
  - Critical charts of d-critical loci (2.2–2.4, 3.3) have `f = 0` on `R_red`, so PV is `pφ_f` there.
  - 3.2 already sums over values.
- **C01.**
  - BRI12 §4 (p. 16; BRI12 lines 626–631) is for coherent sheaves on a smooth projective variety
    over ℂ.
  - JOY07A Theorem 5.2 (p. 32; JOY07A line 1725) gives unit and associativity for S̲F̲(Obj A) and
    SF(Obj A). Definition 5.1 (p. 31) shows that these two algebras need only Assumption 3.4;
    Assumption 2.11 concerns its variants with motivic coefficients.
  - JOY07C p. 13 (JOY07C lines 592–593) says that Configurations I §§9–10 verify Assumption 3.7 in
    its examples. These are quivers with relations, mod-KQ/I (§4.3, p. 21; lines 997–1003), and
    coh(P) for a projective K-scheme P (Example 4.16, p. 22; lines 1050–1052). JOY07C p. 11 (lines
    489–502) shows that Assumption 3.7 is JOY07A's Assumption 3.4 plus noetherianity.
  - JOY07A Theorem 3.6 (c) (p. 13; lines 601–605) makes `(a₁, a₂)` of finite type.
  - BRI12 §3.5 (p. 15; lines 576–620) gives pushforward, finite-type pullback, base change and
    Künneth on K(St/−).
  - The Cartesian squares of diagram (13) (JOY07A pp. 15–16; lines 699–781) identify both triple
    products with the stack of 3-step filtrations.
- **C02.** REI05 p. 2 (REI05 lines 64–71) reads `X^s` as King-stable representations of the framed
  quiver. 4.3 states no character quotient.

## Checks

- **Dependency check.** Run after the last edit:

  ```
  candidate: DonaldsonThomasTheoryDictionary is not in the merge order yet; checked as if placed after MinimalModelProgramDictionary (the intake inserts it when its design is accepted)
  depcheck: 37 roadmaps, 155 edges, 0 problem(s)
  ```

  No UPWARD or CYCLE line. The edge count is the same as at the reviewed head, because no `*Needs:*`
  line changed.
- **Citations.** `roadmaps resolve` on the README (main 36dba3e, 319 open heads) reports no
  cross-roadmap citation and no Lean name that it cannot find.
- **plan.json.** The scratch sync script regenerated the statements, API statements, tests and
  locators of 6.2, 7.1, 7.2 and 8.2 from the README. The same script run on the unedited README
  reproduces the plan byte for byte. By hand:
  - 7.2's second hypothesis became "W a potential on Q with `Crit(Tr(W_d)) ⊆ Tr(W_d)⁻¹(0)` on
    `Rep_d(Q)` for every d".
  - Two tests were added, both of kind `non-example`: `thom_sebastiani_needs_zero_critical_value`
    (7.2) and `sum_over_critical_values_needed` (8.2).

  `validate_plan` returns `[]`. The summary counts 12 layers, 39 targets, 175 tests and 5 gaps, all
  5 for suppliers.
- **sources.toml.** `cited_for` gains 7.2 for DM20 and 6.2 for JOY07C. A script confirmed that every
  key's `cited_for` equals the set of layer sections that cite it. Nothing was fetched: every text
  used is in the cache. All printed pages were read from the running heads or feet of those pages:
  DM20 pp. 19 and 33, PAD23 p. 13, KS11 p. 101, JOY07A pp. 13, 15–16 and 32, JOY07C pp. 13, 21 and
  22, BRI12 p. 15.
- **Lean.** There is no `Suggested.lean` at the design stage, so nothing was elaborated or
  `#check`ed.
- **Form.** No added line is longer than 100 characters. The added text has no LaTeX, machine path,
  extraction line number or process wording. No section id, layer id or heading changed.

## Adversarial pass on the new text

| statement | instances | computed values | result | change |
|---|---|---|---|---|
| 8.2 BPS as a sum over values | Jordan quiver, d = 1, `W = x³/3 − x` | `W′ = x² − 1`, critical points ±1, values `W(1) = −2/3`, `W(−1) = 2/3`, zeros 0, ±√3; sum: `ℚ_(1) ⊕ ℚ_(−1)`, rank 2; zero fibre only: support `{±1} ∩ {0, ±√3} = ∅`, so 0 | sum needed | new Check |
| 8.2 agreement with 7.1 | same W, atlas `𝔸¹ → 𝔐_1 = 𝔸¹ × B𝔾_m` | `P^W_1(𝔸¹) = PV_(𝔸¹, W) = ℚ_(1) ⊕ ℚ_(−1)`, equal to BPS above | agree | in Check |
| 8.2 under DM20's assumption | `W = x³/3 = (x/3)·x²`; `W = x`; `W = 0` | `Crit = {0}`, value 0: rank 2 at 0, as in the x³ Check of 3.2; `Crit = ∅` and `∂W = 1` (unit ideal): 0 either way; `pφ_(−c) = 0` for c ≠ 0, so `ℚ_(𝔸¹)[1]` | only c = 0 contributes | Checks |
| 8.2 finiteness of the sum | `x³/3 − x` on `M_1 = 𝔸¹` | nonzero summands at c = ±2/3 only | finite | none |
| 8.2 μ-genericity in the Check | Jordan quiver | `χ_Q(m, n) = mn − mn = 0` | every ζ generic | none |
| 7.1 PV under Assumption 2.14 | `t : 𝔸¹ → 𝔐_1`, `W = x³/3` against `x³/3 − x` | `f(Crit) = {0}`, so `PV = pφ_f(ℚ[1])` of rank 2; `f(Crit) = {∓2/3}`, so `PV ≠ pφ_f(ℚ[1]) = 0` | the clause is sharp | none |
| 7.2 TS equivalence needs the hypothesis | Jordan, d = e = 1, `W = x³/3 − x` | `D_sg(𝔐⁰_1) = 0` (reduced zero fibre; `W′(0) = −1`, `W′(±√3) = 2`); `W(1) + W(−1) = 0`, Hessian `diag(2, −2)`, two nodes, so `D_sg ≠ 0` | false without it | hypothesis and Check |
| 7.2 hypothesis keeps the old Checks | `W = 0`; `W = x³/3` | `Crit = Rep_d`, value 0; the zero fibre of `(x³ + y³)/3` is singular only at (0, 0), inside `X₀ × Y₀` | consistent | none |
| 6.2 associativity, general A | `A = Vect_K`; `P = Spec K[x]/(x²)` | `(δ₁δ₁)δ₁ = (1 + 𝕃)(1 + 𝕃 + 𝕃²)δ₃ = δ₁(δ₁δ₁)` = class of complete flags in `K³`; coh(P) is covered by JOY07C Example 4.16 (Ex. 9.2) and not by BRI12 Theorem 4.3 | holds; old citation too narrow | bullet and locator |
| 6.2 unit | `δ₀ * δ₁` | `𝔐(2)` over `(𝔐₀, 𝔐₁)` is `𝔐₁`, so `δ₁` | unit | none |
| Scope, King quotients | 4.3 | 4.3 states no `X//_θ G` and cites REI05 p. 2 | sentence was false, now true | C02 |

## Supplier citations of the changed sections

The changed sections are 6.2, 7.1, 7.2, 8.2 and the Scope paragraph. Their `*Needs:*` lines are
unchanged. The table was checked again on main (36dba3e).

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 6.2 | ComplexComparisonPartII §C3.2c | yes ("Algebraicity of the coherent-sheaf stack") | yes | — |
| 6.2 | SchemeAndStackFoundations §4.14 | yes ("Hilbert and Quot schemes") | yes | — |
| 7.1 | QuiverRepresentations §4.1 | yes ("Projective resolutions and native Ext") | yes | — |
| 7.1 | GrothendieckEulerForms §5.8 | yes ("Quiver comparison") | yes | — |
| 7.1 | AlgebraicTopology Layer 6 | yes ("cohomology, products, and manifold duality") | yes | — |
| 7.1, 8.2 | SchemeAndStackFoundations §1.33 | planned addition (gap `good-moduli-space`, Layer 1) | as the contract states it | Layer 1 still ends at §1.32 on main |
| 7.2 | SchemeAndStackFoundations §1.22, §2.18 | yes ("Quasi-coherent modules on stacks", "Derived categories of quasi-coherent complexes") | yes | — |
| 7.2 | EnhancedDerivedSheaves E5:presentability.3 | yes ("Verdier quotients, compactness and group actions") | yes | — |
| 7.2 | StablePeriodicCurved §2.4, Layer 7 | yes ("… and the singularity category"; "matrix factorizations") | yes | — |
| 8.2 | MixedHodgeModulesAndIrregularHodgeTheory §1.3 | yes ("Middle perverse sheaves") | yes | §1.4 ("Betti nearby and vanishing cycles") is reached through 3.2 |

## Notes for the maintainer

- **No names change for other roadmaps.** No section id, layer id, Lean name or supplier addition
  changed.
- **No new owned object.** The condition `Crit(Tr W_d) ⊆ Tr(W_d)⁻¹(0)` is the sources' own
  hypothesis (DM20, KS11, PAD23), stated where they use it. The BPS sheaf is still owned here.
  Ownership against the open pull requests listed in the brief was not affected.
- **What 8.2 does not claim.** 8.2 does not say that the summands with c ≠ 0 vanish under DM20's
  assumption for general d, which would make DM20's definition literally equal to this one. That
  is true: at a polystable point with nonzero value, the descended potential is a coordinate of a
  smooth factor, by Luna's étale slice theorem. But no roadmap states Luna's theorem; it is only
  cited, through Alper–Hall–Rydh, in SchemeAndStackFoundations' references. The README therefore
  says only what DM20 writes, and the Checks show the agreement for d = 1.
- **Human-review questions.** The review's section for the human reviewers raises scope and
  licence questions. Nothing was changed for them.
