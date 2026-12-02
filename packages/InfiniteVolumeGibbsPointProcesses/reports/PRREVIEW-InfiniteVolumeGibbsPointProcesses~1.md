# Review of InfiniteVolumeGibbsPointProcesses (pull request #3441 at cfa88b0)

**Verdict:** needs changes

**Summary.** Changes are needed: three findings. The boundary-condition measure `Qₙ` of 5.3 is defined with the wrong truncation, so the two-type representation stated there is false (P1); the Georgii–Nguyen–Zessin equivalence of 3.4 drops the stability hypothesis that both its source and its finite-volume supplier assume, so its converse direction is unsupported (P2); and the Conventions' sentence on `β = 0` is false on `E 0` by the README's own computation (P2). There is one small correction and no format note. The licence of the prior formalisation and the unread printed sources are left to the human reviewers.

## R01 (P1) — With `Qₙ` as defined in 5.3, the second marginal of the two-type Widom–Rowlinson law is not `Qₙ`

The targets "Two-type representation", "Random-cluster representation" and "Intensity gap" of 5.3 all rest on the sentence (README line 882) "Let `Qₙ` be the law on `Λ_n` with density proportional to `z^{#x} e^{−z|Λ_n ∩ L_R(x)|}`", with `Pₙ` "the same law conditioned on no point in `Λ_n ∖ Λ̃_n`". An implementer who takes these definitions cannot prove the two-type representation, and the intensity gap is then stated for the wrong pair of measures.

Integrate out the first type in the two-type density `1_A z^{#γ¹} z^{#γ²}`: the admissible `γ¹` avoid `L_R(γ²)` and avoid `Λ_n ∖ Λ̃_n`, so the second marginal has density proportional to `z^{#x} e^{−z|Λ_n ∩ (L_R(x) ∪ (Λ_n ∖ Λ̃_n))|}`, that is to `z^{#x} e^{−z|Λ̃_n ∩ L_R(x)|}`. The two exponents differ by `z|L_R(x) ∩ (Λ_n ∖ Λ̃_n)|`, which is not constant in `x`: for `d = 1`, `n > R` and `x = {n}`, the weight of `x` relative to `∅` is `z e^{−zR}` under the README's `Qₙ` and `z e^{−zR/2}` under the second marginal. The source has the truncated set in `Qₙ` and the full window in `Pₙ` (Dereudre2019 lines 1313–1316, the two displays before (5.33)).

Smallest change: define `Qₙ` with density proportional to `z^{#x} e^{−z|Λ̃_n ∩ L_R(x)|}`, and `Pₙ` with density proportional to `1{x ∩ (Λ_n ∖ Λ̃_n) = ∅} z^{#x} e^{−z|Λ_n ∩ L_R(x)|}` (it is no longer "the same law conditioned"). The route of "Boundary-condition measures" is unaffected, since both truncations agree with `widomRowlinsonEnergy R` for `Δ` at distance at least `2R` from the boundary.

## R02 (P2) — The converse direction of the GNZ characterisation (3.4) is stated without stability, which neither its source nor its supplier covers

`isInfiniteGibbs_iff_gnz` is stated in the README (line 628) and in `Suggested.lean` (line 619) for a "non-degenerate, hereditary, measurable energy of finite range" and `z ≥ 0`, with no `IsStableEnergy`. The locator is Dereudre's Theorem 5.2, where an energy function is stable by definition (Dereudre2019 lines 204–212, 920–923) and `z > 0`. The route for the converse applies "the finite-volume Georgii–Nguyen–Zessin characterisation of FiniteGibbsPointProcesses §5.2 … to the DLR law given the outside"; that characterisation (`map_eq_gibbsLaw_iff_gnz` at the head of that roadmap) is stated for a non-degenerate, hereditary, stable, measurable energy on a window and `z > 0`, and for the free law `gibbsLaw`, not for the conditional energy `y ↦ H(y ∪ c) − H(c)`, which need not be stable. So nothing cited proves "GNZ ⇒ Gibbs" at the stated generality. The README records the same drop as an adaptation in 6.3 but not here.

I believe the statement is true as written (a probability measure whose conditional laws satisfy the equation has a finite normalisation automatically), and every consumer (the intensity bound, the hard-core intensity, 3.5, 6.1–6.3) uses only the forward direction, which needs no stability. Smallest change, either: add stability and `z > 0` to the equivalence in the README and in `isInfiniteGibbs_iff_gnz`, and say that the forward direction, which the later sections use, holds without them; or keep the generality, record the drop as an adaptation, and add as a target of 3.4 the converse for the conditional energy given an outer configuration without stability (with the argument for the finiteness of the normalisation and the case `z = 0`).

## R03 (P2) — "At `β = 0` the only infinite-volume Gibbs measure is the Poisson process of intensity `z`, for every energy" is false on `E 0`

The Conventions (line 155, "Gibbs weight and `β = 0`") and the first Check of 3.2 (line 543) assert this with no restriction on `d`, while the definitions and several theorems (simplicity, uniqueness) are stated for every `d`. On `E 0` the DLR equation on the whole space gives the law that puts a single point at the origin with probability `(e − 1)z / (1 + (e − 1)z)` (`0.1466` at `z = 0.1`, the value the Dimension paragraph computes, line 178) and is simple; the Poisson process of intensity `z` there has `N({0})` Poisson, with multiple points, and by `ae_isSimple_of_isInfiniteGibbs` it is not a Gibbs measure. Smallest change: "for `d ≥ 1`" in both sentences. The Check of 1.1 that Lebesgue measure on `[0, 1]^d` has no atoms (line 214) needs the same two words.

## C01 — The cubes of the comparison in 4.2 touch when `s = 1/4`

The route of `criticalIntensity_le` says "These cubes are disjoint", and the Check (line 804) that `s ≤ 1/4` keeps the cubes of perpendicular adjacent edges disjoint. For `d ≤ 4` one has `s = 1/4`, the midpoints are exactly `1/4` apart in the maximum norm, and closed cubes of side `1/4` share boundary points. The independence the route needs survives, since the overlap is Lebesgue-null; say "half-open cubes" or "cubes with disjoint interiors, whose common boundary is null".

## Questions for the author

- 5.1: Dereudre's Lemma 5.2 gives no proof and refers to Georgii and Küneth. Which statement there is meant, and does it cover a local energy bounded below only at configurations of finite energy, without stability? I could not read that paper.
- 2.1 and 2.3: is Daley and Vere-Jones's Theorem 12.2.IV stated for random measures of finite intensity with both almost sure and `L¹` convergence, as cited? I could not read the book; the routes given through the two ergodic suppliers stand on their own.
- 1.3: the sentence that in Georgii's Definition (15.13) "the specific entropy is the infimum of the normalised entropies" could not be checked against the text.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.1 `localConfig`, `cube`, `lawIntensity` | `2δ_a`; `n = 0`; `E 0`; `δ_{δ_x}` | `{a}`; volume `0` (`d ≥ 1`), `1` on `E 0`; intensity `1` or `0` | holds | Lebesgue Check needs `d ≥ 1` (R03) |
| 1.2 topology of local convergence | Dereudre2019 lines 638–649; `F = 1`; laws `Pₙ` | definition matches; `∫1 dP = (P univ).toReal`; entropy `≈ 2n log n` | holds | none |
| 1.3 cube and specific entropy | Poisson `t = 3`, `ζ = 1`; `δ_∅`; `ζ = 0`; `E 0`; `n = 0` | `1.29584`; `ζ(2n)^d`; set `{δ_∅}`; Bernoulli family; ratio `0/0 = 0` | holds | none |
| 1.3 limit equals supremum | `Λ_{mn}` as `m^d` translates of `Λ_n` | ratio at `mn` ≥ ratio at `n` by superadditivity | holds | none |
| 2.1 counts over cubes | tempering of `[-n, n]^d`; `E 0`; Poisson | constant `2^d`; limit `γ({0})` itself; variance `λ/(2n)^d` | holds; supplier §4.2 read | none |
| 2.2 ergodic case | `E 0`; lattice plus uniform shift | count a.s. constant equals mean; ratio `1` | holds | none |
| 2.3 convex windows | `W − W ⊆ (2D/ε)W`; `E 0`; `a_n ≤ 0` early | tempering constant `(2D/ε)^d`; ratio `γ({0})/1`; only the tail matters | holds | none |
| 2.4 Palm sums | `ρ = 0`; `E⁰g = ∞`; `E 0`; Poisson isolated points | both sides `0`; limit `∞`; `c·g(cδ₀)` both sides; `λe^{−λ\|B\|}` | holds | none |
| 3.1 `dlrWeight_filter_cthickening` | `R ≤ 0`; `Δ = ∅`; `β = 0`; first step to `∞` | thickening is closure, weight independent of outside; `1 = 1`; `z^{#y}`; both `0` | holds | none |
| 3.2 Gibbs measures, simplicity | `z = 0`; `β = 0`; `E 0`; `δ_∅` with `H = 0` | `δ_∅`; Poisson for `d ≥ 1`; Bernoulli `0.1466` at `z = 0.1`; `1 ≠ e^{−z\|Δ\|}` | holds | `β = 0` sentence needs `d ≥ 1` (R03) |
| 3.3 entropy bound, existence | `H = 0.4n + 0.15n(n−1)`, `z = 3`, `β = 0.7`, `\|Λ\| = 2`; `ζ = 0.01`; `E 0` grid | KL `0.486563 ≤ 4.53470`; KL `10.5118 > 0.02`; largest KL minus bound over 1920 parameter sets is `≤ 0` | holds; Dereudre2019 lines 689–742, 837–912 | none |
| 3.4 GNZ equivalence | `z = 0`; `β = 0`; hard core with a close pair outside `Δ`; `E 0` | `δ_∅`; Mecke equation; close pairs have probability `0`; fails without `d ≥ 1` | forward holds; converse unsupported without stability | R02 |
| 3.4 hard-core intensity | hard rods `z = 2, R = 1`; `z = 10, R = 0.5`; `β = 0` | `ρ = 0.460220 = z·P(void)`; `1.140423 ≥ 0.909091`; `ρ = z ≠ ze^{−z\|B\|}` | holds | none |
| 3.5 `J`-function identities | hard rods `r = 1, 1.5, 3`; `r < 0`; `ρ = ∞`; `H = ∞·1{0 ∈ x}` | `0.460220, 0.196193, 0.015200`; `z/ρ = 4.345751`; `0 ≠ ρ`; `0·∞` junk; `ze^{−z\|B\|} ≠ 0` | holds | none |
| 4.1 threshold, zero-one law, scaling | `E 0`; `d = 1`; `r = 0`; `d = 2, r = 1` | `∞`; `∞`; `∞`; `1.4363/4 = 0.3591`; `z₂ = 1.1281/(π/4) = 1.4363`, `z₃ = 0.6530` | holds; Dereudre2019 lines 1185–1190 | none |
| 4.2 bounds | `d = 2, 3, 4` | `1/π = 0.3183`, `16 log 3 = 17.578`; `0.2387`, `70.311`; `1/2 + s√d = 0.8536, 0.9330, 1` | holds | cubes touch at `s = 1/4` (C01) |
| 5.1 domination | `H = 0`; `z = 0`; `\|Δ\| = 0`; `β = 0` | diagonal coupling; both `δ_∅`; both `δ_∅`; intensity `z` | holds on instances | question on the primary source |
| 5.2 uniqueness | threshold algebra; `E 0`; `z = 0`; `d = 1` | `ze^{−Cβ}R'^d < z_d` for some `R' > R` iff `z < z_d e^{Cβ}/R^d`; law determined; `δ_∅`; every `z` | holds; Dereudre2019 lines 1191–1278 | none |
| 5.3 Widom–Rowlinson | `d = 1`, `x = {n}`; `z = 2, #x = 3, A = 1.7`; `c = 2, 3, 4`; boundary merge count | `ze^{−zR}` against `ze^{−zR/2}`; `0.266986` both; `2e^{−c}` vs `2^{−c}`: `0.2707 > 0.25`, `0.0996 ≤ 0.125`, `0.0366 ≤ 0.0625`; at most `K − 1` | representation false as stated | R01 |
| 6.1 contrast | Poisson, `f = 1`; `f = 1{ξ₁ > 0}`; `z = 0` | limit `z* − z`; `(z* − z)/2` or `z* − z` by window; sum alone | holds; Dereudre2019 lines 1627–1638 | none |
| 6.2 Takacs–Fiksel consistency | `K = 0`; Poisson `K = 1, f = 1`; non-measurable `θ̂` | `D = {θ*}`; zero set `z = z*`; convergence on the uniform-convergence event | holds; Dereudre2019 lines 1641–1679 | none |
| 6.3 pseudolikelihood consistency | `H = 0`; hard core; void probability | second contrast `≡ 0`; `h = ∞` excluded; `E[e^{−\|B\|}/Z] > 0` | holds; Dereudre2019 lines 1838–1886 | none |

- Source locators checked against the text: 31 in Dereudre (arXiv version, numbering agrees with the printed one after the chapter prefix `5.`), 1 in Calka (Calka2019 lines 1396–1403).
- Library declarations opened at the pin: `Finset.instMeasurableSpace` (Mathlib `MeasureTheory/MeasurableSpace/Constructions.lean` line 1050, generated by membership tests, so coarser); `TauCeti.klDiv_eq_klDiv_fst_add_lintegral_condKernel` (`InformationTheory/KullbackLeibler/ChainRule.lean` line 175, needs `StandardBorelSpace` and `Nonempty`); the two variational lemmas (`Variational.lean` lines 202, 378).
- Cross-roadmap citations resolved: SpatialPointProcessFoundations §§1.1–1.3, 2.1, 7.1, 7.2, 7.4, 8.1–8.3; GeometryOfNumbersAndQuadraticArithmetic §4.2; ClassicalErgodicTheory §2.5; BernoulliPercolation §6.3; StochasticOrders §2.2 (all on main); FiniteGibbsPointProcesses §§1.1–1.3, 4.1, 4.3, 5.1–5.3, 6.3 (open head).
- Local copies: 15 declarations compared with SpatialPointProcessFoundations' and 15 further with FiniteGibbsPointProcesses', all identical; the pinned Tau Ceti has none of these objects.
- Elaboration: `Suggested.lean` elaborates with 34 `sorry` warnings and no other warning or error; the elaborated types were compared with the README statements, nothing changed; the binders dropped are on the copied definitions only.
- One-tactic probe on a copy of the file (`simp`, `rfl`, `infer_instance`): none of the 34 statements closes.
- Dependency check output: `depcheck: 42 roadmaps, 347 edges, 0 problem(s)`; no change outside the roadmap folder.
- Headline theorems: all 34 named headlines are stated; the 10 unnamed ones are listed in the module docstring.

Overlap check: read FiniteGibbsPointProcesses, SpatialCoxAndClusterProcesses, PointProcesses, PointProcessLikelihood, GibbsSpecificationsGeneralSpinAndPseudolikelihood, RandomClosedSetsAndBooleanModels, SpatialPointProcessFoundations, GibbsMeasuresAndTheIsingModel, MarkovRandomFieldsAndAutoModels; nothing shared (percolation of the Boolean model is left to this roadmap by RandomClosedSetsAndBooleanModels; finite-volume Gibbs measures are FiniteGibbsPointProcesses').

Source independence: 20 passages compared with 2 sources (Dereudre, Calka), none shared beyond formulas; largest share Dereudre, 39 of 56 locators; contents compared with Dereudre §§2.1–2.8, 3.2–3.3: independent (Layers 2 and 4 have no counterpart section, 3.1–3.4 reorder §§2.2–2.5, §2.6 is left out). Daley and Vere-Jones, Georgii, Chiu–Stoyan–Kendall–Mecke and Møller–Waagepetersen could not be read.

Research link: The targets are the existence, uniqueness, phase-transition and estimator-consistency theorems of Dereudre (2019), with compactness from Georgii (2011) and Georgii–Zessin (1993); the README's boundary list names the continuations (Dereudre–Drouilhet–Georgii; Coeurjolly–Dereudre–Drouilhet–Lavancier). Rests on the README and on Dereudre's text.

## Not verifiable

- Daley and Vere-Jones (2008), Theorem 12.2.IV, Proposition 12.2.II, Corollary 12.2.V, Proposition 13.4.I: paywalled; the publisher's page was the only place found.
- Georgii (2011), (4.2), (4.6), (4.9), (15.8), (15.12)–(15.14): no legal copy found.
- Chiu, Stoyan, Kendall and Mecke (2013), §3.3.4 and (3.110): no legal copy found; the two derived values were recomputed from the quoted constants.
- Møller and Waagepetersen (2004), Proposition 6.3: not fetched; the README cites it by number only.
- Georgii–Küneth (1997), Georgii–Zessin (1993), Guyon (1995): cited through Dereudre, not read.
- Dereudre's printed page numbers: the arXiv version was read, whose pagination differs; theorem, definition and equation numbers were checked.

Automatic checks set aside as false positives: two hits for a name the project does not cite as a supplier, both inside the file path `MSSS/PointProcesses/Palm.lean` of the prior formalisation, which is a directory of another repository and not a roadmap citation.

## Source issues

- **Misprint** in Dereudre2019 at proof of Lemma 5.3 (arXiv Lemma 3), second case of the construction: the source says the dominating Poisson process on the remaining cells has intensity `z e^{Cβ}`; it should be `z e^{−Cβ}`, as in the statement; affects nothing.
- **Misprint** in Dereudre2019 at proof of Proposition 5.10 (arXiv Proposition 10), last display: the source says the mean count in the ball is `v_d R^r` times the intensity; it should be `v_d R^d`; affects nothing.
- **Error** in Dereudre2019 at proof of Theorem 5.5 (arXiv Theorem 5), after the bound on the local energy of the random-cluster process: the source says that process dominates a Poisson process of intensity `2z e^{−c_d}`; it should be `z 2^{−c_d}`, the bound at inverse temperature `log 2`; affects the proof (the choice of `z`; harmless for `c_d ≥ 3`).
- **Gap** in Dereudre2019 at Theorem 5.2 (arXiv Theorem 2): the source says the equivalence holds for any probability measure, while its Definition 5.8 requires stationarity, which the equation does not express; it should be stated for stationary measures or for the DLR equations alone; affects a stated result.

## For the human reviewers

- Licence: the README (Prior formalization) says the targets of Layers 3–6 are stated in the author's repository lean-MSSS; I did not open that repository or read its licence, and did not compare `Suggested.lean` with its files.
- Not tested: Dereudre's chapter, the source with the largest share of locators, was read in its arXiv version (1701.08105); wording and arrangement were compared with that text, not with the printed chapter.
- Licence: four printed sources (Daley and Vere-Jones; Georgii; Chiu, Stoyan, Kendall and Mecke; Møller and Waagepetersen) could not be read, so the wording of Layers 1 and 2 was not compared with them.
