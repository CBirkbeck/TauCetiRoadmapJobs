# Review of LogicAndDefinabilityInNumberTheoryPartII (pull request #4867 at bc16063)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 8 changed lines since `a0d9a08`. The change replaces the declared gap for the cyclic Hasse norm theorem over global function fields with citations of ArithmeticGaloisDuality §R02.3.6, a unit this pull request adds. That unit states, for every finite cyclic separable extension of global function fields, the equivalence the gap asked for, and Rumely's norm-form predicates in 0.7 need nothing more. The dependency check and the elaboration are clean. Accepted, with one small correction in untouched text: Theorem 7.6's *Needs:* line omits the bi-interpretation gap its last step uses. That point was raised before and is carried over here. There are no format notes, and nothing is left for a human to decide.

## C01 — Untouched text: README, 7.6: the *Needs:* line omits the transitivity of bi-interpretability that its last step uses

The route of 7.6 ends "7.5 transfers to `K`, and composition (LogicAndDefinabilityInNumberTheory §0.2) concludes" (line 1320), and its *Needs:* line reads "5.7, 6.9, 7.4, 7.5; LogicAndDefinabilityInNumberTheory §0.2" (line 1328). The step goes from `K` bi-interpretable with `R_T` (7.5) and `R_T` bi-interpretable with ℤ (7.4) to `K` bi-interpretable with ℤ. That needs bi-interpretations to compose, homotopies included, and this README does not attribute that to §0.2. It requests it as part of gap:biinterpretation-homotopy ("with closure under composition", line 1492). So an implementer reading 7.6 does not learn that the step waits on that contract. The smallest repair is to add "and gap:biinterpretation-homotopy" to the *Needs:* line of 7.6. If the open revision that replaces this gap with LogicAndDefinabilityInNumberTheory §0.5 merges first, cite §0.5(d) instead, as the earlier review of that revision asked. This text is not changed here, so it is a remark for a separate pull request.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result |
|---|---|---|---|
| 0.7, *Needs:* changed (function-field case of Rumely's valuation predicates) | `𝔽₂(t)` with `l = 3`; `𝔽_p(t)` with Kummer degree `l ≠ p` | Rumely uses Kummer `K(b^{1/l})/K`, `l` prime ≠ char, `μ_{2l} ⊆ K` (p. 198); for `𝔽₂(t)`, `μ₆ ⊆ 𝔽₄(t)`, a constant quadratic extension (0.4); norm theorem for cyclic `L/K` (Prop. C, p. 200) | covered by §R02.3.6 |
| §R02.3.6, cited unit, quadratic test | `F = 𝔽_q(t)`, `q` odd, `L = F(√t)`, `c` a nonsquare constant | norm group at `t = 0` is `F_v^{×2} ∪ −tF_v^{×2}`; `ord c = 0`, residue nonsquare, so in neither coset; same at ∞; `(t, c)` ramified at 2 places, an even number | `c` is not a global norm; Check holds |
| §R02.3.6, constant extension and `L = F` | `L = 𝔽_{q²}F`; `L = F` | `N(x) = x^{q+1}` on cyclic `𝔽_{q²}ˣ`: image of order `(q²−1)/(q+1) = q−1`, onto `𝔽_qˣ`; `L = F`: `N = id` | both Checks hold |
| §R02.3.6, scope against the gap | Artin–Schreier `α^p − α = t` over `𝔽_p(t)`; biquadratic | AS: pole of order 1 at ∞, prime to `p`, so cyclic of degree `p` and separable, in scope; `(ℤ/2)²` is not cyclic, outside (cf. 25 in `ℚ(√13, √17)/ℚ`, ClassFieldTheory Layer 13 Check) | scope equals the gap's |
| Contract §R02.3.6 (line 1520) against the gap's `needs` | clause by clause | cyclic `L/K` ✓; global function fields ✓; `x ∈ Kˣ` ✓; global norm ⇔ local norm at every place ✓; the unit adds independence of `w ∣ v` | every clause provided |
| Layer 0 Dependencies (line 383); Scope bullet (line 1452) | against 0.7's *Needs:* | each names §§R02.3.2, R02.3.6; occurrences of the closed gap token in the README: 0 | consistent |
| 7.6 (C01) | `𝔽₂(t)` | `R_T = 𝔽₂[t]`; `K ≈ R_T` (7.5), `R_T ≈ ℤ` (7.4); `K ≈ ℤ` needs closure under composition, requested in the gap (line 1492) | statement holds; *Needs:* incomplete |

- Previous review (of the other revision of this roadmap): no finding. Its C01 is not repaired here. The lines are `main`'s text, untouched by this change, so it is carried over as C01, adapted to this head, where §0.5 does not exist. Its C02 concerned that revision's own title and does not apply. Seeded sample: none of the 15 targets lies in changed or affected text, since 0.7's statement is unchanged.
- Sources: 2 locators read against the text. Rumely §2 opens on printed p. 198 with norm forms of cyclic Kummer extensions (rumely lines 135–151). Proposition C, the Hasse norm theorem for cyclic extensions of global fields, is on printed p. 200 (lines 221–244).
- Library: Tau Ceti `cyclicHasseNorm` and `isGlobalNorm_iff_isLocalNormEverywhere` (`TauCeti/NumberTheory/ClassFieldTheory/Global/HasseNorm/Basic.lean`) carry `[NumberField K] [NumberField L]`. So the pin has no function-field form, and the citation is not a duplication.
- Cross-roadmap: ArithmeticGaloisDuality §R02.3.6 and its inputs resolve at this head. The inputs are §R02.3.2 *Function-field places, ideles and `S`-units* and *The class formation of a global function field*, whose item 2 gives `H¹ = 0` for each layer. The unit cites nothing of this roadmap. On `main`, no other roadmap states the function-field theorem: ClassFieldTheory Layer 13 and GlobalQuadraticForms treat number fields.
- Declared gaps: gap:function-field-cyclic-hasse-norm is closed by §R02.3.6, which states its `needs` in full; the four others are untouched.
- Automatic checks: all passed. Dependency check: `depcheck: 47 roadmaps, 195 edges, 0 problem(s)`. No file changed outside the folders the pull request owns. 24 distinct gap tokens leave the tree, matching the title.
- Elaboration: `lake env lean` on `Suggested.lean` gives 9 `declaration uses sorry` warnings and nothing else. The file is unchanged since the merge base, so the padding probe and the binder comparison were not repeated.

Downstream use: 0.7 `exists_formula_valuationSubring_ne_top`, 6 clauses: Kronecker dimension one → 0.1 `kroneckerDimension`, Mathlib `Field.FG`; ring formula and semantics → Mathlib `FirstOrder.Language.ring`, `FirstOrder.Ring.CompatibleRing`; fibres as non-trivial valuation subrings → Mathlib `ValuationSubring`; number-field norm theorem → ClassFieldTheory Layer 13 (Tau Ceti `cyclicHasseNorm`); function-field norm theorem → ArithmeticGaloisDuality §R02.3.6; primes in prescribed classes and finite-extension interpretation → Chebotarev Layer 10, FunctionFieldArithmetic §5.8, LogicAndDefinabilityInNumberTheory §0.4.

Overlap check: read QuadraticFormInvariantsPartII, AdicCoefficientsAndComparisonsPartII, AxKochenErshov, LocalUniformization, plus GlobalQuadraticForms and ClassFieldTheory for the norm theorem. The function-field cyclic Hasse norm theorem belongs to ArithmeticGaloisDuality §R02.3.6 alone; nothing else the change touches is shared. The three other open pull requests that change this roadmap conflict with this one only in other folders. The description states the order with the one that also closes gaps here.

Source independence: changed passages only. 4 changed lines (two citation lists, a scope bullet, a contract sentence) were compared with 1 source (rumely §2, pp. 198–200). The contract sentence shares only the forced statement of the theorem. The largest share is dittmann_pop, unchanged by this change. No layer was added, removed or reordered, so the contents were not compared.

Research link: Layers 7–8 are Dittmann–Pop's bi-interpretability theorem (2023, Theorem 1.2), built on Aschenbrenner–Khélif–Naziazeno–Scanlon (2020) and Rumely's uniform definitions in global fields (1980). Together they give a single sentence characterizing each finitely generated field, the strong form of Pop's elementary-equivalence-versus-isomorphism problem (Pop 2002, 2017). This rests on the README summary and rumely §2.

## Not verifiable

- kato_hasse, merkurjev_suslin, moret_bailly, lenstra_cm: uncertified, cited by locator only; untouched by this change.

## Source issues

- none

## For the human reviewers

- none
