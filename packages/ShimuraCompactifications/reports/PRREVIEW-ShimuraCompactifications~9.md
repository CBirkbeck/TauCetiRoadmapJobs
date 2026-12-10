# Review of ShimuraCompactifications (pull request #5133 at 9b1c071)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 431 changed lines since `46f53a0`. The four new sections (0.22, 0.23, 8.58, 8.59) were recomputed on their degenerate cases, Checks and composition laws, every library and roadmap declaration they cite was resolved at the pins, and the coefficient relation of 8.59 was read in Dimitrov, p. 546; nothing false, unsupported or unowned was found, so the folder is accepted. The folder is unchanged since the previous review, so its remarks stand: two small corrections (the completions of 0.22–0.23 should name ScatteringDiagrams §0.3; untouched items that the pinned Tau Ceti already proves) and two format notes, none blocking. One licence question is left to the human reviewers.

## C01 — The completions of 0.22 and of the regular case of 0.23 are also planned in ScatteringDiagrams §0.3 and §4.1, which the text does not name

An implementer of 0.22–0.23 would build a second completion API beside the one ScatteringDiagrams (on `main`) plans, and the sentence of `limit` that the inverse limit as `R`-algebras "is not there" (line 751) reads as "planned nowhere" although it speaks of Tau Ceti only.

ScatteringDiagrams §0.3 gives the completion of a filtered `R`-algebra its `R`-algebra structure and states the comparison it calls *principalCompletionEquiv*: the completion of `MvPolynomial I (AddMonoidAlgebra R M)` along `MvPolynomial.idealOfVars` is `MvPowerSeries I (AddMonoidAlgebra R M)`. With `I = Fin r` and `M = ℤ^s` that is the regular case of 0.23 (line 861). Its §4.1 defines `R[[P]]` for positive-degree data as the completion along the ideals spanned by the monomials of degree at least `k`, which are the ideals `I_S` of `limit` for `S = {ℓ < k}`. The two roadmaps do not own one object: 0.22 takes all functions on a monoid with finite decompositions (no degree is assumed, and its own Check on an uncountable index set has none), and it already names the Tau Ceti declarations where the two meet. A clause in `limit` and in the regular case of 0.23 naming ScatteringDiagrams §0.3 (and §4.1 for the degree completion), with a line under the supplier contracts, would be enough. ScatteringDiagrams does not cite this roadmap, so no cycle arises.

## C02 — Untouched text: 0.19, 8.1–8.3, 8.5, 8.7 and 8.8 are proved in the pinned Tau Ceti but carry no *In Tau Ceti:* line, and `Suggested.lean` restates 8.5 with `sorry`

For a separate pull request, in `README.md` (0.19 and 8.1–8.8) and `Suggested.lean`: a reader takes these items for open work.

| item | Tau Ceti declaration |
|---|---|
| 8.1 | `NumberField.Units.exists_mem_one_lt_and_forall_ne_lt_one` |
| 8.2 | `NumberField.not_isTotallyPositive_iff_exists_lt_zero` |
| 8.3 | `TauCeti.HilbertCusp.exists_mem_sum_lt_of_not_isTotallyPositive` |
| 8.5 | `TauCeti.HilbertCusp.bounded_cusp_support_is_positive` (coefficients in any `MonoidWithZero`) |
| 8.7 | `TauCeti.HilbertCusp.sub_one_mul_apply_zero_eq_zero` |
| 8.8 | `TauCeti.HilbertCusp.apply_zero_eq_zero_of_isLeftRegular` |
| 0.19 | `TauCeti.Toric.completedChartCoeffEquiv` with `TauCeti.Toric.completedChartCoeff_mul` |

The name `TauCeti.Toric.completedChart_coeff` of 0.19 exists nowhere, while the new 0.23 cites the real declaration. With `TauCeti.NumberTheory.ModularForms.Hilbert.Koecher` imported, `exact TauCeti.HilbertCusp.bounded_cusp_support_is_positive hU hd a c ha y hy hbound` closes the 8.5 statement of `Suggested.lean`. The repair is an *In Tau Ceti:* line on each item, and dropping the 8.5 restatement from `Suggested.lean` with the docstring sentence that announces it; the items themselves stay.

## N01 — The Dependencies paragraphs of Layers 0 and 8 do not list the library inputs of the new sections

Layer 0's paragraph (lines 901–905) lacks what 0.22–0.23 use (Tau Ceti `TauCeti.NovikovSeries`, `TauCeti.PositiveDegrees`, `TauCeti.Toric.completedChartCoeffEquiv`; Mathlib `MvPowerSeries`, `HahnSeries`, `AdicCompletion`), and Layer 8's (lines 4372–4376) lacks `TauCeti.HilbertCusp.unitMultiplier` and `TauCeti.CyclotomicPhase.tracePhase`. The needs lines and supplier contracts carry them; a closing sentence in each paragraph would complete it.

## N02 — In the Check of 0.22 on `P = ℤ/2` the restriction `R ≠ 0` comes one clause late

"so `f ↦ f(0)` is not multiplicative, and for `R ≠ 0` the series …" (lines 801–803): over the zero ring, which (0-a) allows, the map is multiplicative. Moving "for `R ≠ 0`" before "`f ↦ f(0)`" covers both clauses.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 0.22 ring `R[[P]]` | `P={0}`; `R=0`; `P=ℤ/2` | `e_0 f=f`; `R[[{0}]]=R`; `(1+e_1)(1−e_1)=e_0−e_0=0` | ring laws hold; Checks true for `R≠0` | N02 |
| 0.22 (S), (U), (L) | `{0,a}`, `a+a=a`; submonoid of `ℤ×ℤ/2` on `(1,0),(1,1)` | `(1−e_a)e_a=e_a−e_a=0`; `2x=2y=(2,0)`, `(e_x−e_y)(e_x+e_y)=0` | (U) and the `ℚ`-space clause are needed; (L) ⇒ finite decompositions and (U) | none |
| 0.22 `mapDomain` | `π(0)=a` into `{0,a}`; general `π` | both sides of `π_*(fg)(q)` sum `f(a)g(b)` over `π(a)+π(b)=q`; `e_0↦e_a≠1` | multiplicative; needs `π(0)=0` | none |
| 0.22 `twist` law | general `σ,σ′,α,β,φ,ψ` | value at `αβp`: `φ(βp)·σ(ψ(p))·σσ′(f(p))` | stated character `p↦σ(ψ(p))φ(βp)` correct; `map ρ` law correct | none |
| 0.22 `semiInvariants` | `ℕ`, `φ(n)=(−1)^n` over `ℤ`, `ℤ/4`, `𝔽₂` | `c=1`: `2f(odd)=0`; `c=−1`: `2f(even)=0`; `𝔽₂`: no condition | Check correct; equals `twist f=c⁻¹f` | none |
| 0.22 `isUnit_iff`, `isLocalRing` | relation "`p=a+b`, `a≠0`"; `ℤ[[x_1,x_2]]` | transitive by (S), irreflexive by (U), finitely many predecessors; `1−x_1−x_2` unit, `2+x_1` not | well founded; correct | none |
| 0.22 base change | `ℤ→ℚ`, `N=ℚ` | `∑xⁿ/n!` has unbounded denominators | finite presentation needed | none |
| 0.22 `limit`, `adicCompletion`, `isNoetherianRing` | divisors of `p`; f.g. `P` with (L) | divisor sets finite and closed; non-sums of `n` nonzero elements: finite, closed; `ℓ≥nε` on `J_0^n` | systems cofinal; `ℕ^k→P` has finite fibres | C01 |
| 0.22 `toNovikovSeries`, `isDomain` | `I→₀ℕ`, `I` uncountable; pin `finite_lt`, `instIsDomain` | `⋃_k{ℓ≤k}` countable; `mker ℓ=0`, residue = constant coefficient | matches `NovikovSeries` structure and its `NoZeroDivisors R[H]` hypothesis | none |
| 0.23 general cone | cone on `(1,0),(1,2)`, `v=(2,1)` | `(a,b)=(−b)(2,−1)+(a+2b)(1,0)` for `b<0`; `ℓ`-values `1,2,3`; `v=3/2·(1,0)+1/2·(1,2)` | Check correct | none |
| 0.23 degenerate | `σ=0`; ray in rank 2 | `J=0`, completion `R[M]`; `P_σ=ℕ×ℤ`, `0=(0,b)+(0,−b)` | correct | none |
| 0.23 against 0.19 | `r=1`; quadrant, `∑x_1^k` | `t^h∈(x)^{rh}`; `h=1`: infinitely many `(k,0)∉(1,1)+ℕ²` | injective; equal for `r=1`, differ for `r≥2`, `R≠0` | C01 |
| 0.23 change of complement | `θ:M′→F_σ` | `c_pe_p=(e_{−θ(p)}c_p)e_{p+θ(p)}`; `χ(0)=e_0=1` | twist, then `mapDomain`; constant term fixed | none |
| 8.58 trace finiteness | `ℚ(√5)`, `Tr≤3`, `(a+b√5)/2` | `a=1`: none; `a=2`: `1`; `a=3`: `b=±1` | Check correct | none |
| 8.58 not finitely generated | `ℚ(√5)` | summands of `1` have norm in `(0,1)`; `(3+√5)/2=((1+√5)/2)²` | atoms `vⁿξ_0` distinct; `g>1` needed (8.1) | none |
| 8.58 unit action | `x=−1`, `(1+√5)/2`; `Λ=ℤ√2`; `Λ=0` | `(1−√5)/2<0`; `Λ_+=∅` | nonzero fractional ideal needed | none |
| 8.59 coefficient relation | Dimitrov, display after (5), p. 546 (`Dimitrov line 959`) | `a_{u²εξ}=ε^{κ/2}u^κ·ζ^{Tr}·a_ξ` over `(u,ε)∈o_C^×` | equals 8.40, 8.56 and `semiInvariants c` | none |
| 8.59 cocycle | general `g,h` | `h^*∘g^*`: character `ξ↦σ_h(φ_g(ξ))φ_h(a_gξ)` | equals the twisted law of 8.56 and `tracePhase_add_mul` | none |
| 8.59 degenerate | `ξ=0`; `g∈X^*`; `b′=b`; `F=ℚ` | `a_0=c_ga_0`; `Tr(ξτ_g)∈ℤ`; `e=1`; `q⁻¹∉L_R[[ℕ]]` | matches 8.7, 8.11 | none |
| 8.5 (`Suggested.lean`) | one-tactic probe | closed by `exact` with the Tau Ceti theorem | proved at the pin | C02 |
| 8.55 (`Suggested.lean`) | `#check` | proper, flat, lfp, geometrically reduced and connected; every `g`, every open | matches README; file unchanged | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.23 | AnalyticToricGeometry Layer 0 | yes (completed roadmap, item 6) | yes: dual semigroups and Gordan's lemma, `IsToricCone.fg_dualSemigroup` | already a supplier |
| 8.59 | SchemeAndStackFoundations §§2.5–2.6 | yes | yes: cohomology of quasi-compact separated schemes and filtered colimits, as 8.11 uses it | those sections are untouched by this pull request |

- Source locators checked: Dimitrov, the relation after equation (5) and Définition 8.4, pp. 546–547 (`Dimitrov lines 954–991`). The new sections cite no source of their own.
- Seeded sample: only 0.23 lies in changed text (no source; computed above); 0.19 and 8.56, which 0.23 and 8.59 rest on, were read against the new text; the other targets lie in untouched, unaffected sections.
- Library declarations resolved at the pins: 62 names (Tau Ceti `NovikovSeries` 27, `PositiveDegrees` 4, `Toric` 4, total positivity and cusp units 12, `CyclotomicPhase` 2; Mathlib 11); definitions opened: `NovikovSeries`, `PositiveDegrees`, `twist`, `domCongr`, `instIsDomain`, `isUnit_residue_iff`, `supportedSubalgebra`, `unitMultiplier`, `tracePhase_add_mul`, `MvPowerSeries.toAdicCompletionAlgEquiv`, `ringConvolution_eq_sum_mulAntidiagonal`.
- Previous review: it had no finding; its two small corrections and its format note are unrepaired, since the folder is unchanged, and are C01, C02 and N01 above.
- Record: all 9 layers of the merge-base README are present, no item removed, three old lines changed only by an appended sentence; 0.22, 0.23, 8.58, 8.59 are new ids.
- Automatic checks: all passed. Dependency check: `depcheck: 34 roadmaps, 170 edges, 0 problem(s)`.
- Elaboration: `Suggested.lean` gives two `sorry` warnings only; `#check` of both declarations agrees with 8.5 and 8.55; no binder lost.
- Pull request text: the table row for this roadmap and the note on 0.22 agree with the head; no Lean change, no supplier added by this folder.

Overlap check: read AutomorphicBundles, PerfectoidShimuraVarieties, HodgeTateAndCanonicalSubgroups and, by object, ScatteringDiagrams; filtered completions of monoid algebras: ScatteringDiagrams §0.3 (C01); Novikov series: Tau Ceti, cited by 0.22; nothing else shared. The eight open pull requests that also change this roadmap merge cleanly with this one.

Source independence: changed passages only; 5 passages compared with 1 source (8.59 items 1–2 and 8.58 item 2 against Dimitrov pp. 546–547, 0.23 against 0.19's locator §2), none shared beyond the forced coefficient formula; largest share Dimitrov; contents not compared, since the change adds, removes and reorders no layer.

Research link: 8.58–8.59 present Dimitrov's (2004) ring of `q`-expansions (Définition 8.4, Proposition 8.5) as semi-invariants in the series ring of the totally positive cone; 0.23 describes the completed toric charts in which Dimitrov's and Lan's (2013) expansions live. Rests on the README's summary and Dimitrov pp. 546–547.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- Licence: the description says the list of sections came from surveying a public Lean development (github.com/liubaiying101/extended-riemann-hypothesis-totally-real-CM, pull request 12) and that nothing was ported. This folder adds no Lean; its proposed names were not compared with that repository.
