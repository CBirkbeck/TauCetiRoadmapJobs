# Review of PlanarBrownianLoopSoup (pull request #10361 at ea67e45)
**Verdict:** needs changes

**Summary.** Changes are needed on one point: §3.2 states the conformal transport of the two-point path measures `Q_D(x, y)` only for almost every endpoint and only between bounded sets, where the cited source states it for every pair of interior points in any domain, so the roadmap's own object is left with a route-shaped theorem. Every other statement I computed (the normalisations, the one- and two-mark formulas, the diameter bound, the cutoffs, the soup statements) holds, the three sources support what is cited to them, and `Suggested.lean` elaborates with `sorry` as its only warning. There are five small corrections and four format notes, none blocking; one question on unpublished lecture notes is left for the human reviewers.

## R01 (P2) — §3.2 proves the transport of `Q_D(x, y)` only for area-almost every `y` and only for bounded `D` and `V`; the source states it for all interior pairs and all domains

A later roadmap that uses `Q_D(x, y)` at a given pair (its total mass is the Green function up to a constant, LW §3.1.1; LW (3) is used at `z = w` in the source's own proof of Proposition 6) finds no statement it can apply: `Q_transport` says nothing about any particular `y`, and nothing about the half-plane or the plane. The README says the narrowing is chosen for the route ("This makes an almost-everywhere identity … sufficient" in the description; "using only transport at almost every pair of endpoints" in §3.1, line 270). LW §3.2.1, equation (3) (LW line 297) is the identity for every `z, w ∈ D`, including `z = w`, with no boundedness.

Smallest change: keep the almost-everywhere identity as the step §3.3 uses, and add the every-pair statement as a target of §3.2 with its own `*Needs:*`: for every open `D`, conformal bijection `φ : D → V` and `x, y ∈ D`, `(φ_*)_# Q_D(x, y) = Q_V(φ(x), φ(y))`. The boundedness can go at once: restriction to arcs staying in `D_n` gives `Q_{D_n}`, transport commutes with it, and the exhaustion of §3.3 passes to the limit. The passage from almost every `y` to every `y` needs continuity of `y ↦ Q_D(x, y)` on tests that fix a duration window (LW §3.2.2 names the route). State the Lean target in the same generality.

## C01 — The diameter bound of §2.2 does not use boundedness of `D`

"For bounded `D` and `ε > 0`" (line 199) and the hypothesis `hb` of `mass_large` are stronger than the proof sketched: dropping the containment condition and integrating `dt/(2π t²)` from `ε²/X²` gives `|D| · E X² / (2π ε²)` for every measurable `D`, and the inequality is trivial when `|D| = ∞`. Saying "for `D` of finite area" (and dropping `hb`) states what is proved; the corollary on two separated sets then also holds in finite area.

## C02 — Three declarations of `Suggested.lean` ask an implementer for nothing beyond earlier ones

`coe_compactTrace` is proved by `rfl` and restates the definition. `soup_exists` closes in three lines from the σ-finiteness clause of `finite_cutoffs`, `MeasureTheory.Measure.isPoissonRandomMeasure_poissonLaw` and `TauCeti.Probability.IsPoissonRandomMeasure.hasLaw_poissonLaw` (I elaborated this). `soup_restriction` closes likewise from `loop_restrict`, `loop_observables`, `IsPoissonRandomMeasure.restrict` and `.indepFun_restrict`. They are fine as sanity checks of the interface; a docstring on each saying that it is one, and which earlier target carries the content, would tell a reader where the work is.

## C03 — `rep` picks a representative of a loop by choice, and five definitions are built on it

`duration`, `trace`, `compactTrace`, `occupation` and `sendLoop` are defined through `Classical.choose` (line 76). Each is orbit-invariant, and the README says so (line 89), so no statement depends on the choice; but nothing in the file states `duration (unroot r) = r.val.1` or `trace (unroot r) = range r.val.2`, so the definitions are pinned only by the reader's own argument. Either define them by descent along `unroot` (a lift through cyclic equivalence), or state those two identities beside `unroot_eq_iff`, as the third clause of `transport_measurable` does for `sendLoop`.

## C04 — The scope section does not say how §2.1 relates to the Brownian bridges of StochasticCalculus §1.4

StochasticCalculus §1.4 lists Brownian bridges among the transformations of Brownian motion it owns, and nothing in §2.1 (the bridge from `x` to `y` in time `t`, its finite-dimensional densities, the splitting identity) is special to dimension two except the constant in the heat kernel. One sentence in `## Scope and ownership` saying what is owned here (the weighted bridge measures on timed arcs, integrated over the duration) and that the fixed-horizon bridge process is StochasticCalculus §1.4's would prevent a second owner.

## C05 — `Suggested.lean` mixes the headline theorems with the steps of one proof route

Of the 27 admitted statements, the headlines are `loop_mass`, `loop_restrict`, `conformal_invariance`, `finite_cutoffs`, `soup_enumeration`, `soup_exists`, `soup_restriction` and `soup_transport`; `reroot`, `mark_root`, `two_marks`, `bridge_split`, `bridge_disintegration` and `Q_transport` are the route of Layers 2 and 3, and `shift_eval`, `clock_spec`, `bridge_endpoints` are interface lemmas. An implementer who proves conformal invariance by unit weights (LW's proof) would still owe the two-mark formula. The module docstring could name the headlines and say that the rest record one route.

## N01 — Every formula in the README is in TeX delimiters (`$…$`, `$$…$$`, `\begin{aligned}`); the house style is Unicode with code spans, and a display as an indented code block.

## N02 — No theorem of `Suggested.lean` has a docstring, and the module docstring does not say that the file states the headline theorems against the pinned libraries or that all of them are statable.

## N03 — §§1.2, 4.1 and 4.2 carry no locator at the claim, though the sources have them (LW §2 for the clock of a transported curve; LW §5.3 for the soup and its independence under restriction, which is more exact than "Page 21"; Berestycki–Norris (85)–(86)). The LW entry gives the arXiv version only; the article is Probab. Theory Related Fields 128 (2004), 565–588.

## N04 — In the supplier contracts several declarations are written without their namespace (`Measure.poissonLaw` is `MeasureTheory.Measure.poissonLaw`; `IsPoissonRandomMeasure.map`, `.restrict`, `.indepFun_restrict`, `.hasLaw_poissonLaw`, `.ae_isIntegerValued` are in `TauCeti.Probability`), and the `*Needs:*` lines name the same inputs in words ("Tau Ceti martingale maximal inequality") rather than by the declaration the contracts give.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.1 shift, orbit, `unroot_eq_iff` | u=0; u=1; v=1; circle vs reversed circle | shift by 0 and 1 give r since r(0)=r(1); e^{2πi(u+v)}=1 at v=0 forces u∈{0,1}; at 1/4: i vs −i | true; Check true | C03 |
| 1.1 σ-algebra Check | constant loops at 0, durations T | root-membership tests each pick one T: countable–cocountable; {T<1} neither | Check true, tests the definition | none |
| 1.1 section, standard Borel | step k existence | nearest orbit point within 2·2^{-k}; dense point within 2^{-k} of it: 3·2^{-k} from previous; Σ finite | route sound | none |
| 1.2 clock, `clock_spec`, `transport_occupation` | dilation a≠0; g=1 | C(u)=T\|a\|²u, S=\|a\|²T, C⁻¹(vS)=v; A_g(φ_*ℓ)=T∫\|φ′\|²g∘φ; g=1 gives S | true; Check true | none |
| 2.1 bridge, heat, `bridge_split` | covariance; masses; x=y | √t·b(s/t): min(s,s′)−ss′/t; ∫p_s(x,z)p_t(z,y)dz=p_{s+t}(x,y); x=y allowed | true; matches LW §3.1.1 | C04 |
| 2.1 `bridge_disintegration` | x∉D; F=1 | both sides 0; ∫dy Q_D(x,y)(1)=∫P(t<τ_D)dt=E τ_D | true | none |
| 2.2 Λ, Check | full plane, area a, t≥T | a·∫_T^∞ dt/(2πt²)=a/(2πT) | Check true; LW (15) | none |
| 2.2 `mass_large` | \|D\|=∞; ε→0 | \|D\|·E[∫_{ε²/X²}^∞ dt/(2πt²)]=\|D\|E X²/(2πε²); ∞ if \|D\|=∞ | true; `hb` unused | C01 |
| 2.2 `loop_mass` | D=∅; D a ball | 0 and no infinite-mass claim; ∫_0 dt/(2πt²)·P(stay)≥½·∞ | true | none |
| 2.3 `reroot`, `mark_root` | g=1; F=1 on roots in a ball | t·dt/(2πt²)=p_t(x,x)dt; left ∫T dΛ, right ∫_D dx\|Q_D(x,x)\| | true | none |
| 3.1 `two_marks` | g=h=1 | weight T²; (s,t−s) substitution gives two independent durations; p first, q∼Q_D(y,x) in Lean | true; Check true | none |
| 3.2 `Q_transport` | exit argument; finiteness F≤1 | terminal clock A≤σ_V<∞; interior W_A contradicts B_τ∈∂D; both sides ≤E τ_V | true as stated; narrower than LW (3) | R01 |
| 3.3 `conformal_invariance` | D=∅; 1/z on ℂ∖{0}; g=h=1_D\|φ′\|² | 0=0; both sides ∫F·T²dΛ_V; D_n=D∩B(0,n)∩φ⁻¹B(0,n) open, bounded, increasing | true; LW Prop. 6 | none |
| 4.1 cutoffs, `soup_enumeration` | θ=0; θ>0 and a ball B⊆A | N=0 a.s.; Λ_D(inside B)=Λ_B(univ)=∞ so count ∞; cutoff mass ≤θ\|B(0,n+1)\|E X²(n+1)²/(2π) | true | none |
| 4.1 `soup_exists` | probe | closes from σ-finiteness and two library declarations | true | C02 |
| 4.2 `soup_restriction`, `soup_transport` | unit circle, B(1,½); probe | circle meets ball, not inside; restriction closes from `loop_restrict`; transport from `conformal_invariance` up to a.e.-measurability | true; Check true | C02 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 3.2 | StochasticCalculus §7.2 | yes, on main | yes | planar inverse-clock theorem for nonconstant holomorphic F on a connected domain, strict increase before exit, lifetime `∫₀^τ_D \|F′(B_s)\|² ds`, independent extension |

- Downstream use: conformal invariance of `Λ`, 5 clauses: open D, V → Conventions; `φ` holomorphic bijection → `DifferentiableOn`, `BijOn` (Mathlib); `Λ` → §2.2; transport of loops with clock → §1.2 `sendLoop`; equality of measures on `Loop` → §1.1 final σ-algebra.
- Downstream use: the loop soup, its restriction and transport, 5 clauses: intensity `θΛ_D` → §4.1; Poisson random measure → `TauCeti.Probability.IsPoissonRandomMeasure`; `inside U` measurable → §1.1; independence → `IsPoissonRandomMeasure.indepFun_restrict`; image law → `IsPoissonRandomMeasure.map` and §3.3.
- Source locators checked against the text: 9 (LW §3.1.1, §3.2.1 (3), §2 clock, (15), (16), Proposition 6, §5.3 on printed page 21; LawlerBM Proposition 2.1 and Theorem 1, printed pages 17–19; BN §9.4 (85), (86) and the intensity `λ/2`).
- Library declarations opened at the pin: 17, all present (`TauCeti.compactsMeasurableSpace`, `borelSpace_nonemptyCompacts`, `deriv_ne_zero_of_injOn`, `DifferentiableOn.invFunOn`, `wienerMeasure`, `isPreBrownianReal_eval_wienerMeasure`, `standardBrownianBridgeMeasure` with mean, covariance and endpoint laws, `MeasureTheory.Martingale.eLpNorm_biSup_eNorm_le`, `poissonLaw`, `isPoissonRandomMeasure_poissonLaw`, `hasLaw_poissonLaw`, `.map`, `.restrict`, `.indepFun_restrict`, `.ae_isIntegerValued`, `AEMeasurable.exists_ae_occurrence_enumeration_of_cover`, Mathlib `ContinuousMap.measurable_iff_eval`).
- Cross-roadmap citations resolved: 2 (StochasticCalculus §7.2; SpatialPointProcessFoundations §§5.1 and 6.1, both on main).
- Automatic checks: the dependency check reports 169 roadmaps, 1164 edges, 0 problems, no UPWARD or CYCLE line; the section check reports 0 findings; no supplier gap; no change outside the folder; `metadata.toml` has `math.PR` and `core = true`.
- Elaboration: `Suggested.lean` elaborates; 27 warnings, all "declaration uses `sorry`"; no `set_option`, no sorried data; elaborated signatures compared with the README, none lost a binder.
- Overlap check: read ChordalSchrammLoewnerEvolution, PlanarGaussianFreeField, BrownianSnakeExcursions; nothing shared. No other roadmap, open or on main, states a Brownian loop measure or loop soup.
- Filed text: none found.
- Pull request text: the description agrees with the head (one roadmap added, 27 admitted statements, 10 sections, suppliers on the base).

Source independence: 8 passages compared with 3 sources, none shared; largest share LW, 5 of 5 in-layer locators; contents compared with LW: independent (LW's order is notation, bridges and boundary measures, loop measure, bubbles and soup; the roadmap separates conformal invariance into its own layer with a different proof and omits excursions and bubbles).

Research link: The headline targets are the loop measure and soup of Lawler–Werner (2004); their clusters give the conformal loop ensembles of Sheffield–Werner, as Berestycki–Norris §9.4, Theorem 9.10 reports. Rests on the README's sources LW and BN, both read.

Scope: mainstream mathematics — Lawler and Werner, The Brownian loop soup, Probab. Theory Related Fields 128 (2004), 565–588, states the loop measure, Proposition 6 and the soup; venue verified from the arXiv record and a bibliographic search. The pull request's author is not an author of any cited source. Lowest rung: Tau Ceti's bridge, Wiener and Poisson laws.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- Licence: two of the three sources are unpublished lecture notes read on their authors' pages (Lawler, "Brownian measures"; Berestycki–Norris, "Lectures on Schramm–Loewner Evolution", 22 August 2023). Each headline they are cited for is also in the refereed LW.
