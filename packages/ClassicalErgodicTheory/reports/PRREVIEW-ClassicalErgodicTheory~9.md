# Review of ClassicalErgodicTheory (pull request #6303 at ca3a4ca)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 526 changed lines since `c5d46a6`. I checked the ten new sections (§§0.9–0.11, 2.5a, 2.5b, 3.4a, 5.7, 8.7–8.9), the amended passages of the Conventions and §§0.1, 8.1 and 8.4, every library declaration and supplier section they cite, and every Check, computing each value. All of it is correct except one thing. In §0.11 a "rank-one factor" need not be faithful. Spatzier–Vinhage's Definition 1.3, the notion's source, requires faithfulness. Without it, the map to a point counts as a rank-one factor of every action with a `ℤ` factor, so the "no non-Kronecker rank-one factor" hypothesis can never hold for such actions. That is one finding (P2). There are also two small corrections (one on untouched text) and one format note, none blocking, and nothing for a human to decide beyond the bullets at the end.

## R01 (P2) — §0.11 drops the faithfulness that Spatzier–Vinhage require of a rank-one factor, so every action with a `ℤ` factor has one

The literature uses the notion as an irreducibility hypothesis ("no non-Kronecker rank-one factor"). With the definition as written, that hypothesis fails for every action of `ℝ^k × ℤ^ℓ` with `ℓ ≥ 1`, so a statement written with this term would be vacuous there. In §0.11 (line 597) a rank-one factor only asks that the action of `B` be locally free: "for an action of `B` on a manifold `Y` ... that is *locally free*". Faithfulness is a separate adjective. The section's third Check (line 644) says it outright: along a surjection onto `ℤ` the map to a point "is one, `ℤ` being discrete, but not a faithful one". Projecting `ℝ^k × ℤ^ℓ` onto one `ℤ` coordinate gives such a factor for every action with `ℓ ≥ 1`, and the point is not a torus, so the factor is not Kronecker.

Spatzier–Vinhage (arXiv:1901.06559v4, Definition 1.3, p. 2) require a "locally free, faithful" action of `B`, which excludes the trivial `ℤ`-action on a point. Their Main Theorem 1.9 (p. 4) assumes that no finite cover has a non-Kronecker `C^(1,θ)` rank-one factor. Their own definition does have a defect. Read literally it makes Kronecker factors faithful, which §0.11's item 2 correctly shows is impossible. So dropping faithfulness for Kronecker factors is reasonable, but not for all rank-one factors.

The smallest repair is one of these two:

- Define a rank-one factor as one whose action of `B` is locally free and faithful, or is a Kronecker factor. Then the third Check reads "along a surjection onto `ℤ` it is not a rank-one factor, the trivial action not being faithful".
- Keep the definition and add one sentence with the locator. It would say that Spatzier–Vinhage's rank-one factors (Definition 1.3) are the faithful ones here, and that their hypothesis "no non-Kronecker rank-one factor" reads "no faithful rank-one factor" here.

With the second option, the description's list of definitions that depart from the papers should name this one too.

## C01 — The ten new sections cite no source, although several of their definitions come from research papers

A reader cannot check a definition against its paper. That is how R01 went unnoticed: §0.11 names neither Spatzier–Vinhage nor the place where rank-one and Kronecker factors are defined. Wherever a definition or result is taken from a source, a locator would help:

- §0.11: the rank-one and Kronecker factors (arXiv:1901.06559, Definition 1.3, p. 2).
- §0.9 item 3: the isomorphism theorem (Sarig2023, Theorem A.2, p. 136, already in the references).
- §§2.5a–2.5b: the upper Banach density and multiplicatively large sets.
- §§8.7–8.9: the convention for equilibrium measures of potentials bounded above.

## C02 — Untouched text: `Suggested.lean`, `naturalExtensionEquiv`, three deprecated lemma names (lines 112, 114 and 118)

At the pinned Mathlib the file elaborates, but besides the `sorry` warnings it gives three deprecation warnings: `measurable_subtype_coe` is deprecated in favour of `measurable_subtypeVal`. The next Mathlib bump will turn these into errors. Renaming the three occurrences fixes it. This pull request does not change the file; the repair belongs in a separate pull request.

## N01 — Twelve proposed names in code font are declared nowhere

The new sections write these names in code font, and none of them is declared in `Suggested.lean` or in the pinned libraries:

- `IsStandardProbabilitySpace` and `IsStandardNonatomicProbabilitySpace`
- `upperDensityAlong` and `upperBanachDensity`
- `occupationMeasure`, `periodicMeasures` and `flowPeriodicMeasures`
- `erealIntegral`, `variationalPressure` and `flowVariationalPressure`
- `IsVariationalEquilibriumState` and `IsFlowVariationalEquilibriumState`

A reader cannot tell them from library names. The README on `main` does the same with some of its own names. Saying once that these are proposed names would settle it.

## Verified sound

| Statement | Instances | Values computed | Result |
| --- | --- | --- | --- |
| §0.9 Check 1: completed Lebesgue measure is not mod-0 isomorphic to an uncompleted standard Borel probability | a null Cantor set `C` inside the conull range of the backward map | `2^𝔠` subsets of `C` pull back to distinct Borel sets; a standard Borel σ-algebra has `𝔠` members | Check true |
| §0.9 item 3, standard nonatomic ⇔ standard and `NoAtoms` | countable–cocountable 0–1 measure on `[0,1]` | singletons null, but `univ` is an atom (pinned `NoAtoms` is genuine atomlessness); not standard | both sides false |
| §0.9 item 4, Check 3 | `(1/2)λ|[0,1] + (1/2)δ₂` | `x ↦ x/2` gives `λ|[0,1/2]` (mass of `[0,t]` is `t`); `2 ↦ −1`; `c = 1/2`, `a₀ = 1/2` | holds |
| §0.9 item 5 | measurable `f` with `f_*μ = ν` | preimage of `B' ∪ N`, `N ⊆` null `N'`, is `f⁻¹B' ∪` subset of null `f⁻¹N'` | holds |
| §0.10 Check 1 | flows `x+2t`, `y+t` on `ℝ/ℤ` | along `ψ t = 2t` the identity works; along `id`, `t = 1/2` gives `h x = h x + 1/2` | holds |
| §0.10 Check 2 | `h x = x³`; `x ↦ 2x`, `y ↦ 8y` | `h(2x) = 8x³`; `h 0 = 0`; `2h′(0) = 8h′(0)` or `h′(0)/8` ⇒ `h′(0) = 0` | holds |
| §0.10 item 4 | automorphisms of `ℝ^k × ℤ^ℓ` | identity component kept: `(v,0) ↦ (Lv,0)`, `(0,n) ↦ (Bn,Cn)`; bijective iff `L` invertible, `C ∈ GL(ℓ,ℤ)` | holds |
| §0.10 Check 4 and item 6 | `x|x|^θ`, `x³` | `f′ = (1+θ)|x|^θ`; `f″ ~ |x|^(θ−1)`; `3(n+1)² − 3n² = 6n+3`; local ⇔ compact Hölder via pairs `→ x` | holds |
| §0.11 item 1 | translations by `H = range χ` on `𝕋^d` | `H̄` proper ⇒ its ε-neighbourhood ≠ `𝕋^d`, Haar of `H̄` invariant ≠ volume | equivalence holds |
| §0.11 item 2 | `B` σ-compact noncompact, `χ` bijective | `MonoidHom.isOpenMap_of_sigmaCompact` (Baire T2 target) ⇒ homeomorphism ⇒ `B` compact, contradiction | holds |
| §0.11 Checks 1–2 | `ℤ²` on `𝕋²`; flow `(t, √2t)` | `c α ∈ ℤ` impossible; `χ(n) = (0, √2n)` dense in `{0}×𝕋`; `t, √2t ∈ ℤ ⇒ t = 0` | holds |
| §0.11 rank-one factor (R01) | point, `ρ : ℤ² → ℤ` first coordinate | `B = ℤ`, stabilizer `ℤ` discrete ⇒ rank-one here; Spatzier–Vinhage need faithful, trivial action excluded | differs from source |
| §2.5a initial segments and boxes | `s + {0..n}`; `d = 2`, `s = (1,0)` | `2 min s (n+1)`; `2((2n+1)² − 2n(2n+1)) = 2(2n+1)`; parity count `E²+O² = 2n²+2n+1` | holds |
| §2.5a `ℕ+` | `Φ_n`, `I_n` | `#(sΦ_n ∩ Φ_n) = ∏(n+1−a_i)`; `#(2I_n ∩ I_n) = ⌊(n+1)/2⌋`, ratio → 1 | holds |
| §2.5a comparison with `ArithmeticFamily` | heights `n`, `‖v‖` | members of height `≤ X` are `F ⌊X⌋₊`, `B ⌊X⌋₊`; limsup over real `X` equals limsup over `n` | holds |
| §2.5b Check 2 | `A = ⋃ {k³..k³+k}` | windows of length `k+1` inside `A` ⇒ `d* = 1`; count `≲ n^(2/3)/2` ⇒ density 0 | holds |
| §3.4a, weights of §8.4's measures | period `n ∣ p` | `S_p φ = (p/n) S_n φ`, constant on the orbit; orbit weight `n exp((p/n) S_n φ)` | holds |
| §3.4a Check 2 | swap of `a, b`, `N = 3` | `(2δ_a + δ_b)/3`, image `(2δ_b + δ_a)/3` ≠ it | holds |
| §5.7 and §8.4 change | forbid `01`, `11`; `A 0 0 = A 1 0 = true` | `X = {0^∞, 10^∞}`, `σ '' X = {0^∞}`; no `i` with `A i 1` | holds |
| §5.7 largest one-sided subspace, left extension | `⋂ σ^[n] '' X` | fibres of `σ` have `#α` points; nested nonempty compacta; prefixes with recurrent letter `a` give `a·y ∈ X` | holds |
| §8.7 integral and Check 3 | `φ = −1/x` on `(0,1]`; `∫φ⁻ = ∫φ⁺ = ∞` | `∫⁻ (0−φ)⁺ = ∞` ⇒ `−∞` (Bochner 0); sup over `M` gives `−∞`, matching `⊤ + ⊥ = ⊥` | holds |
| §8.8 item 2 | `h_ν = ⊤`, `∫φ dν > −∞` | free energies `≤ C` a.e. ⇒ `h_(ν_x) ≤ C − ∫φ dν_x` integrable, contradicting `∫⁻ h_(ν_x) = ⊤` | holds |
| §8.8 item 3 bound | `φ ≡ −∞`, `⨆h = ⊤` | right side `⊤ + ⊥ = ⊥`; each `ν` gives `h + ⊥ = ⊥` | holds |
| §8.8–8.9 Checks | identity on `[0,1]`, `φ = x` off 1, `φ 1 = 0`; `{a,b}` with `φ b = −∞` | `P = 1`, `∫φ dν < 1` as `1−φ > 0`; `P = 0`, only `δ_a` | holds |
| §8.9 items 1 and 3 | continuous `φ`; `P` real, `⨆h < ⊤` | `∫φ` finite ⇒ definedness automatic, §7.1 identifies `P`; `f ≤ P`, `∫ f = P` ⇒ `f = P` a.e. | holds |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §8.1 item 1 | ArithmeticDynamics §2.7 | yes (main; §2.7 unchanged by the pull request) | yes: for continuous `T` on nonempty compact metric `X`, Borel, invariant `μ`: `(h_μ(T) : EReal) ≤ coverEntropy T univ`, so `h_μ < ⊤` when `h_top < ⊤` | untouched text; the SFT case is covered as a compact metrizable space |
| §8.8 | GeometryOfNumbersAndQuadraticArithmetic §4.2 | yes (main) | yes: `measureEntropy μ T` valued in `[0, ∞]` | coerced to `EReal` |
| §8.8 item 2, Check 1 | ArithmeticDynamics §2.7 | yes (main; unchanged by the pull request) | yes: ergodic components on nonempty standard Borel `X` with `h_μ = ∫⁻ h_(μ_x)`, and `h_μ ≤ coverEntropy` | |
| §8.9 | ArithmeticDynamics §2.7 | yes | yes: Goodwyn's inequality and ergodic components | |
| §2.5a (comparison) | ArithmeticStatisticsPartI §0.1 | yes (main) | yes: relative densities with inclusive cutoff, `ofNat` | Tau Ceti declarations at the pin |
| §5.7 (comparison) | DimerModelsAndLozengeTilings §4.4 | yes (main) | yes: closed `Γ`-invariant sets of `I → S` | sets agree for `Γ = I = ℤ` |
| Layer 8 Dependencies | GeometryOfNumbersAndQuadraticArithmetic §4.2 | yes | yes | |

- **Library declarations opened at the pins: 30.** Mathlib: `NoAtoms`, `IsAtom` (`Typeclasses/NoAtoms.lean`), `NullSingletonClass`, `Measure.completion`, `NullMeasurableSpace`, `StandardBorelSpace`, `Flow.fromIter`, `Homeomorph.flow`, `Flow.IsSemiconjugacy`, `Flow.IsFactorOf`, `Flow.restrict`, `MonoidHom.isOpenMap_of_sigmaCompact`, `MulAction.IsTopologicallyTransitive`, `Subshift`, `shift`, `Subshift.ofForbidden`, `LanguageOn`, `empiricalMeasure`, `EReal.add_bot`, `EReal.toENNReal`, `birkhoffSum`, `ContinuousMulEquiv`, `Diffeomorph`, `writtenInExtChartAt`, `LieGroup`, `Subadditive.tendsto_lim`. Tau Ceti: `Mod0MeasureIso`, `exists_mpModNull_equiv_unitInterval`, `CkHolderLocSpace`, `Flow.minimalPeriod`, `amenable_iff_exists_seq`, `ArithmeticFamily.upperDensity`/`ofNat`, `wordsOf`, `instIsManifoldPi`, `Homeomorph.conjFlow`.
- **Source locators:** the new sections carry none; the seeded targets in the change (§§0.9, 0.11, 2.5a, 5.7, 8.8, 8.9) were checked by computation above; the other nine seeded targets lie in untouched, unaffected text. Spatzier–Vinhage arXiv:1901.06559v4 read at Definition 1.3, Remark 1.4 (p. 2) and Theorem 1.9 (p. 4); Sarig2023 Definition A.2 and Theorem A.2 (lines 6518–6521, 6620–6621); Hochman2012 lines 594–602, 1995–2001.
- **Elaboration:** `lake env lean` on `Suggested.lean`: 39 `sorry` warnings, 3 deprecation warnings (C02), no error. `Suggested.lean` is unchanged since the merge base and no statement it formalizes changed, so the elaborated signatures were not re-examined.
- **Dependency check:** `depcheck: 24 roadmaps, 105 edges, 0 problem(s)`; no UPWARD or CYCLE line. New suppliers are on `main` only.
- **Changes outside the folder:** none beyond the folders the pull request owns.
- **Previous review** (of `e3c5108`): accepted, no open findings; nothing to re-check.
- **Downstream use:** FactorRigidity's measured actions on standard probability spaces, 4 clauses: probability on a measurable space → §0.9; standard Borel model → Mathlib `StandardBorelSpace`; mod-0 isomorphism → Tau Ceti `Mod0MeasureIso`; completion → Mathlib `Measure.completion`.
- Overlap check: read HyperbolicDynamicsAndThermodynamicFormalism, MathematicalBilliards, PrimeOrbitTheoremForSuspensionFlows, PeriodicPointsOfHyperbolicToralAutomorphisms, ProbabilisticAndMetricNumberTheory, DimerModelsAndLozengeTilings; nothing shared. HyperbolicDynamics consumes this roadmap's pressure and equilibrium states and defines none of the new objects; PrimeOrbitTheorem owns only the suspension semiflow over one-sided SFTs; Dimer §4.4 owns general-index subshifts, which §5.7 compares with and does not restate.
- Source independence: changed passages only: 5 passages compared with 3 sources (§0.9 with Sarig2023 lines 6518–6521 and 6620–6621 and with Hochman2012 lines 594–602; §0.11 with Spatzier–Vinhage, Definition 1.3; §2.5a boxes with Hochman2012 lines 1995–2001; §5.7 with Hochman2012 line 2117), none shared beyond standard terms ("compact extension of ℝ or ℤ", "locally free", "Lebesgue space"); largest share Sarig2023, 31 of 73 source mentions; the diff adds, removes and reorders no layer, so the contents were not compared again.
- Research link: §0.11 states the rank-one and Kronecker factors in which Spatzier–Vinhage (2019–2022) phrase their classification of totally Cartan actions; §0.9 is the setting of FactorRigidity's measured actions; §§7–8 carry the variational principle and Bowen's uniqueness theorem; rests on the README and Spatzier–Vinhage arXiv:1901.06559.

## Not verifiable

- The papers behind §§2.5a–2.5b, 3.4a and 8.7–8.9 are not named in the README or the description, so they could not be read; the statements were checked by computation instead.
- The published (JAMS) numbering of Spatzier–Vinhage was not compared with arXiv v4.

## Source issues

- **Gap** in Spatzier–Vinhage (arXiv:1901.06559v4) at Definition 1.3, p. 2: requires every rank-one action to be faithful and calls a transitive translation action on a torus a Kronecker rank-one factor; it should exempt Kronecker factors from faithfulness, since a noncompact rank-one group cannot act faithfully and transitively by translations on a torus (open mapping); affects nothing.

## For the human reviewers

- **Licence.** Spatzier–Vinhage was read from its arXiv version (arXiv:1901.06559v4) to check §0.11; it is not in the roadmap's source manifest.
- **Scope.** Sarig2023, Hochman2012 and Creutz, the lecture notes with the largest share of locators, are unpublished notes hosted on author pages; the new sections cite no source at all (C01).
