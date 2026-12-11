# Review of Polylogarithms (pull request #5277 at 010f360)

**Verdict:** accepted

**Summary.** An incremental re-review of the 16 lines changed since `7dd32de`. One sentence is this pull request's own: the close of §3.9, which names the resolution §§3.4 and 3.7 use as the decorated-flag complex at `k=N−2` and says where the stabilization compatibility belongs; it agrees with Goncharov–Rudenko, Theorem 7.1 and (133)–(134), and repairs the previous C02. The other fifteen lines (§2.6 and the HabiroNahmSeries sentence) are `main`'s text, arrived by the merge of `main`; they are identical to `main` and I found them correct. There are no findings. One small correction (the description still treats #4811 as open) and two format notes carried from the previous review; none blocks, and nothing is left for a human to decide.

## C01 — The description still names #4811 as an open pull request that edits Polylogarithms, but #4811 has merged and this head contains it

Under "Other open pull requests that edit these READMEs" the description says "#4811 edits Polylogarithms, AnticyclotomicLocalUnits and PadicMeasuresIwasawaAlgebras", and its bullet on the eight kept tokens says the consumers "are edited by #4811 and #4856. They become citations once those have merged." #4811 merged into `main` on 2026-12-11 and `main` is merged into this head: §2.6 of this README and its HabiroNahmSeries consumer sentence are that pull request's text, now on `main`, not a pending edit. A reader would look for a conflict or an ordering that no longer exists.

For this roadmap the right text is: drop Polylogarithms (and #4811) from the list of open pull requests editing these READMEs, and say that ZagierConjecturePolylogarithms keeps its token only because #4856, still open, edits it.

## N01 — §3.9's first Check relies on §3.4, which its *Needs:* line does not list

The Check identifies the case `k=1` with genericVectorConfig and `C_m(N)` of §3.4, and the new closing sentence of §3.9 also refers to §§3.4 and 3.7; the *Needs:* line (line 508) lists only Mathlib. "§3.4 (used by the Checks only)" would record the edge.

## N02 — The Mathlib declarations §3.9 introduces are absent from the supplier contracts

`MvPolynomial.funext`, `CochainComplex.isKProjective_of_projective`, `CochainComplex.IsKProjective.Qh_map_bijective`, `CategoryTheory.ProjectiveResolution` and `groupHomology` are not named under "From Mathlib and Tau Ceti" (line 1532). One sentence there would keep that list complete.

## Previous findings

The previous review (at `7dd32de`) had no finding (no R item). Its small corrections and format notes:

- C01 — repaired: the description now reads "Four existing sentences of suppliers are corrected", in both places, and lists this roadmap's scope sentence among them.
- C02 — repaired: §3.9 now ends "The acyclic generic resolution of §3.4 and the decorated-flag resolution of §3.7 are this complex for `N≥3` and `k=N−2` … not to decoratedFlagComparison."
- N01 — not repaired: the *Needs:* line of §3.9 still lists Mathlib only; repeated above as N01.
- N02 — not repaired: the five Mathlib names are still absent from the supplier contracts; repeated above as N02.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §3.9, new sentence: resolution of §§3.4, 3.7 is the complex at `k=N−2`, `N≥3` | GR Theorem 7.1 with weight `n=3`, `p≥0` (GR lines 2878–2902); `N=3`; weight four | source: flags of length `p+1` in dimension `n+p`; `n=3` gives `k=N−2`, `N≥3`; `N=3`: `k=1`, vectors; `n=4` gives `N−3`, as the consumer uses | true; `1≤k≤N` holds | none |
| same sentence: target rows | (134): quotient dimension `n+p−d`, `d≤p` | dimension `≥n=3`, so rows `q≥3`, the rows §3.4's weight-three Bigrassmannian keeps | consistent with §3.4 | none |
| same sentence: where stabilization belongs | §3.4 (line 329), §3.7 (line 450), §3.9 "No compatibility between different ranks" | §3.4 names stabilizedConfigurationComparison; §3.7 asks compatibility of configurationHomologyMap_i; §3.9 asserts none | no contradiction left between the three sections | repairs previous C02 |
| §2.6 weightTwoRegulator_injective (text of `main`) | `F=ℚ`; `ℚ(√−3)`; chain of maps | `ℚ`: `r₂=0`, target `ℝ⁰`, `B(ℚ)⊗ℚ=0`; `K₃⊗ℚ≃K₃^ind⊗ℚ≃B_ℚ`, then injective `r_Bo,ℚ`, then nonzero scalar and isomorphism | composite of injectives; rational only | none |
| §2.6 blochRational_restriction_injective | `E/F` infinite algebraic; `ℚ(√−3)⊂ℚ(ζ₁₂)` | every `σ` extends to `E`; class zero in `B(E)_ℚ` gives all σ-coordinates zero, so zero over `F`; two extensions of the identity, both complex, not conjugate | true, finiteness of `E/F` not needed | none |
| §2.6 Check, `ℚ(√−3)` | `w=e^{iπ/3}`, `2·Σ Im(wᵏ)/k²` | computed `2.0298832128`; README `2.0298832` | true | none |
| §2.6 Check, cubic `x³+x−1` | real root `0.6823278`; complex root `−0.3411639+1.1615414i` | `1−x=x³`, so `x∧(1−x)=3·x∧x=0`; `D`(real)`=0`; `D`(complex)`=0.7915833303` via `D(x)=−D(1/x)` | true; real embedding alone misses the class | none |
| §2.6 Check, `B(ℚ)` of order six | K3BlochGroups §6.6 | supplier: over `ℚ` the sequence is `0→ℤ/4→ℤ/24→ℤ/6→0` | true | none |

The rows of the previous review for untouched statements stand as in the previous review, of `7dd32de`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §3.9, new sentence | no other roadmap | — | — | cites [GR] and §§3.4, 3.7 of this README |
| §2.6 | K3BlochGroups §3.5 | yes, on main | yes | boundary and its kernel |
| §2.6 | K3BlochGroups §§3.8, 3.13–3.16 | yes, on main | yes | §3.16: the convention maps are isomorphisms over `ℤ[1/2]` and `ℚ` |
| §2.6 | K3BlochGroups §4.20 | yes, on main | yes | natural Suslin sequence; `K₃^ind⊗ℚ≃B⊗ℚ` for infinite fields |
| §2.6 | K3BlochGroups §6.6 | yes, on main | yes | `K₃(F)⊗ℚ≃K₃^ind(F)⊗ℚ` for number fields; `B(ℚ)≅ℤ/6` |
| §2.6 | BorelRegulators §2.3 | yes, on main | yes | "r_Bo,ℚ is injective"; kernel on the integral group is torsion |
| Downstream consumers, HabiroNahmSeries sentence | HabiroNahmSeries (consumer) | yes, on main | yes | its supplier list names Polylogarithms §§2.1, 2.3 and 2.6 |

- Source locators checked: 1 in the changed text ([GR] §7.1, Theorem 7.1 and (133)–(134), printed p. 63; GR lines 2867–2904). Of the seeded sample, §3.4 is cited by the changed sentence and its [GR] (130)–(134) locator was read on p. 63; the other fourteen targets are untouched.
- Library declarations opened at the pin: none new; the change names no library declaration.
- Cross-roadmap citations resolved: 10 section citations (K3BlochGroups §§3.5, 3.8, 3.13–3.16, 4.20, 6.6; BorelRegulators §2.3) and 1 consumer (HabiroNahmSeries), all on main.
- Automatic checks: all passed. Dependency check output: `depcheck: 28 roadmaps, 139 edges, 0 problem(s)`.
- Elaboration: `lake env lean` on `TauCetiRoadmap/Polylogarithms/Suggested.lean` (unchanged) gives 8 `sorry` warnings and nothing else.
- Record: against `main` the folder differs by §3.9, one consumer sentence and one scope sentence (27 lines); no layer, item or heading removed or retitled. §2.6 and the HabiroNahmSeries sentence are byte-identical to `main`. Outside the pull request's own folders it changes nothing.
- Overlaps: no id this README cites is dropped by an open pull request; the open pull requests that touch this folder merge cleanly with it, and the others conflict only in other folders.

Overlap check: read ZagierConjecturePolylogarithms, MotivicEtaleKTheory and K3BlochGroups (all on main). Decorated flags with their generic complexes and comparison maps: owner Polylogarithms §3.9, ZagierConjecturePolylogarithms owning only the maps from them. Bloch groups and the rational `K₃` comparison: owner K3BlochGroups, cited by §2.6; the rational injectivity of the weight-two regulator: owner Polylogarithms §2.6. Nothing has two owners.

Source independence: changed passages only; 3 passages compared (the new sentence of §3.9, the route and the Checks of §2.6) with 1 source (GR §7.1, p. 63), none shared; §2.6 cites no source text. Largest share G95, 35 of 189 bracketed citations; arrangement not compared, since no layer is added, removed or reordered.

Research link: §3.9 states the generic decorated-flag complexes that Goncharov–Rudenko (2026, §7.1, Theorem 7.1) map to the Bigrassmannian in their proof of Zagier's conjecture on `ζ_F(4)`; the roadmap's headline is Goncharov's weight-three theorem ([G95]). Rests on the README summary and GR §7.1.

## Not verifiable

- none

## Source issues

- **Misprint** in GR at §7.1, after (129), printed p. 62: the source sums the face maps of `C_m(n)` over indices 1 to m although it numbers the vectors from 0; it should sum over 0 to m−1 with sign `(−1)ˢ`; affects nothing.

## For the human reviewers

- none
