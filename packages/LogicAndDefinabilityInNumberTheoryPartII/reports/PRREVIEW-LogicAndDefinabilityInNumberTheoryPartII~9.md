# Review of LogicAndDefinabilityInNumberTheoryPartII (pull request #4867 at 7183661)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 8 changed lines since `a0d9a08`. The change replaces the declared gap for the cyclic Hasse norm theorem over global function fields by citations of ArithmeticGaloisDuality §R02.3.6, a unit this pull request adds; I read that unit at this head, checked its statement and proof route against what 0.7 needs from Rumely's norm-form predicates, and reran the dependency check and the elaboration, all clean. Neither this folder nor the cited unit has changed since the head the previous review read. Accepted, with one small correction in untouched text (the *Needs:* line of 7.6 omits the bi-interpretation contract its last step uses), carried over from the previous review; no format notes, and nothing is left for a human to decide.

## C01 — Untouched text: README, 7.6: the *Needs:* line omits the closure of bi-interpretability under composition that its last step uses

An implementer reading 7.6 does not learn that its final step waits on a declared contract. The route ends "7.5 transfers to `K`, and composition (LogicAndDefinabilityInNumberTheory §0.2) concludes" (line 1320), and the *Needs:* line reads "5.7, 6.9, 7.4, 7.5; LogicAndDefinabilityInNumberTheory §0.2" (line 1328). The step passes from `K` bi-interpretable with `R_T` (7.5) and `R_T` bi-interpretable with ℤ (7.4) to `K` bi-interpretable with ℤ, which needs bi-interpretations, homotopies included, to compose. This README does not take that from §0.2: it requests it in gap:biinterpretation-homotopy ("with closure under composition", line 1492), and 7.1, 7.5 and 8.1 name that gap on their *Needs:* lines while 7.6 does not.

The smallest repair is to add "and gap:biinterpretation-homotopy" to the *Needs:* line of 7.6. This pull request does not change that text, so the remark is for a separate pull request.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result |
|---|---|---|---|
| 0.7, *Needs:* changed (function-field case of the valuation predicates) | `𝔽₂(t)`, `l = 3`; `𝔽_p(t)`, Kummer degree `l ≠ p` | Rumely uses `K(b^{1/l})/K`, `l` prime ≠ char, `μ_l ⊆ K` (p. 198), cyclic and separable; `μ₃ ⊄ 𝔽₂(t)`, so pass to `𝔽₄(t)` (0.4); norm theorem: Prop. C, p. 200 | covered by §R02.3.6 (finite cyclic `L ⊆ F^s`) |
| §R02.3.6, statement, quadratic case | `F = 𝔽₃(t)`, `L = F(√t)`, `x = −1` | unit norms `a² − t b²` at `t = 0` reduce to `a² ∈ {1}` in `𝔽₃ˣ`; `−1` is a nonsquare | `−1` is not a local norm at `t = 0`, so not a global norm; both sides false |
| §R02.3.6, statement, cubic case in characteristic 2 | `F = 𝔽₄(t)`, `L = F(t^{1/3})`, `x = ω` of order 3 | totally tamely ramified at `t = 0`: unit norms have residue in `(𝔽₄ˣ)³ = {1}`; `ω ≠ 1` | not a local norm; both sides false |
| §R02.3.6, degenerate cases | `L = F`; `L = 𝔽_{q²}F`, `x ∈ 𝔽_qˣ` | `L = F`: `N = id`, both sides true for all `x`; constant extension: `N(y) = y^{q+1}` maps `𝔽_{q²}ˣ` onto `𝔽_qˣ` (image order `(q²−1)/(q+1) = q−1`), unramified everywhere so units are local norms | both sides true |
| §R02.3.6, proof route | idele `b` with `y_v` at one `w ∣ v`, 1 elsewhere | `ord_v N(y) = f·ord_w(y)`, so `x ∈ O_vˣ` forces `y_v ∈ O_wˣ`: `b` is an idele; `N_G(b)_v = N_{L_w/F_v}(y_v) = x`; `Ĥ⁻¹(G, C_L) ≅ H¹(G, C_L) = 0` gives injectivity of `Ĥ⁰(G, Lˣ) → Ĥ⁰(G, J_L)` | route sound; inputs are §R02.3.2 and ClassFieldTheory Layer 0 |
| Contract sentence for §R02.3.6 (line 1520) against the unit | clause by clause | cyclic `L/K` ✓; global function fields ✓; `x ∈ Kˣ` ✓; norm ⇔ local norm at every place ✓; unit adds independence of `w ∣ v` | the contract claims no more than the unit states |
| Layer 0 Dependencies (line 383); scope bullet (line 1452) | against 0.7's *Needs:* (line 186) | all three name §§R02.3.2, R02.3.6; occurrences of the closed gap's token in the README: 0 | consistent |
| 7.6 (C01) | `𝔽₂(t)` | `R_T = 𝔽₂[t]`; `K ≈ R_T` (7.5) and `R_T ≈ ℤ` (7.4) give `K ≈ ℤ` only with composition of bi-interpretations, requested at line 1492 | statement holds; *Needs:* incomplete |

- Previous review: no finding to repair. Its C01 lies in untouched text and is not repaired; it is carried over as C01. The folder and ArithmeticGaloisDuality are unchanged between the head it read and this one.
- Seeded sample: none of the 15 targets lies in changed or affected text (0.7's statement is unchanged; only its *Needs:* line changed), so none was rechecked.
- Sources: 2 locators read against the text: Rumely §2 opens on printed p. 198 with norm forms of cyclic Kummer extensions (rumely lines 135–151); Proposition C, Hasse's norm theorem for cyclic extensions of global fields, is on printed p. 200 (rumely lines 232–234).
- Library: Tau Ceti `cyclicHasseNorm` and `isGlobalNorm_iff_isLocalNormEverywhere` (`TauCeti/NumberTheory/ClassFieldTheory/Global/HasseNorm/Basic.lean`) stand under `[NumberField K] [NumberField L]`, so the pin has no function-field form and the citation of §R02.3.6 duplicates nothing.
- Cross-roadmap: 3 citations resolved at this head: ArithmeticGaloisDuality §R02.3.6 (present, and its consumer list names 0.7 of this roadmap), §R02.3.2, ClassFieldTheory Layer 13. On `main` no roadmap states the function-field theorem (the only mentions there are this roadmap's former gap lines).
- Record: 0 headings removed or added, 9 layers kept with their titles, 0 Lean declarations changed.
- Dependency check: `depcheck: 36 roadmaps, 176 edges, 0 problem(s)`; no UPWARD, CYCLE or moved line. No file is changed outside the roadmap folders the pull request owns. Automatic checks: all passed.
- Elaboration: `lake env lean` on `Suggested.lean` gives 9 `declaration uses sorry` warnings and nothing else. The file is identical to the merge base's, so the one-tactic probe and the binder comparison were not repeated.

Downstream use: 0.7 `exists_formula_valuationSubring_ne_top`, 6 clauses: Kronecker dimension one → 0.1 `kroneckerDimension`, Mathlib `Field.FG`; ring formula and its semantics → Mathlib `FirstOrder.Language.ring`; fibres as proper valuation subrings → Mathlib `ValuationSubring`, 0.3; number-field norm theorem → ClassFieldTheory Layer 13 (`cyclicHasseNorm`); function-field norm theorem → ArithmeticGaloisDuality §R02.3.6; primes in prescribed classes and finite-extension interpretation → Chebotarev Layer 10, FunctionFieldArithmetic §5.8, LogicAndDefinabilityInNumberTheory §0.4.

The pull request's text: the title's count and the table of new units (ArithmeticGaloisDuality §R02.3.6 among them) agree with this folder's change; the description says the change is to README files only and names the other open pull request that also edits this README, with the rule for which is updated; nothing in it is contradicted by this head.

Overlap check: read QuadraticFormInvariantsPartII, AdicCoefficientsAndComparisonsPartII, AxKochenErshov, LocalUniformization (and ClassFieldTheory, GlobalQuadraticForms for the norm theorem); the cyclic Hasse norm theorem for global function fields is owned by ArithmeticGaloisDuality §R02.3.6 alone, the number-field form by ClassFieldTheory Layer 13; nothing else the change touches is shared. The three other open pull requests that change files of this pull request conflict with it only in other folders.

Source independence: changed passages only; 4 changed passages (two citation lists, a scope bullet, a contract sentence) compared with 1 source (rumely §2, pp. 198–200), none shared beyond the forced statement of the theorem; largest share dittmann_pop, untouched by the change; no layer added, removed or reordered, so contents were not compared.

Research link: Layers 7–8 are Dittmann–Pop's bi-interpretability of finitely generated fields with ℤ (2023, Theorem 1.2), resting on Aschenbrenner–Khélif–Naziazeno–Scanlon (2020) and Rumely's uniform definitions in global fields (1980), and answering Pop's elementary-equivalence-versus-isomorphism question (Pop 2002, 2017) in strong form; from the README summary and rumely §2.

## Not verifiable

- kato_hasse, merkurjev_suslin, moret_bailly, lenstra_cm: paywalled, cited by locator only; none is cited in the changed passages.
- Milne, *Class Field Theory*, Chapter VIII Theorem 3.1, which §R02.3.6 of the supplier cites for the number-field proof it adapts: not opened in this review, which checked the unit's argument directly instead.

## Source issues

- none

## For the human reviewers

- none
