# Review of IrregularSingularitiesOfLinearSystems (pull request #3491 at 5656c4e)

**Verdict:** accepted

**Summary.** Accepted: the extension to coefficients in a commutative ring (Layer 1) and to holomorphic families with values in a local Banach algebra `B` (Layers 2–4) was recomputed statement by statement, including the gluing along uniformly generic arcs with moving anti-Stokes directions and the dual-number Checks, and no stated result is false or unsupported. There are three small corrections and no format note, none blocking: the Summary's classification sentence drops the clause that the gauge carries one family of sectorial solutions to the other, §3.4 applies the uniqueness of §2.6 to families over sets that §2.6 does not cover, and the consumer paragraph cites §1.3 for an isotropy statement with coefficients in `B` that §1.3 makes only over `ℂ`. For the humans: the Borel–Ritt theorem with values in a complete space is in AsymptoticExpansions §1.6 only at the head of an open revision, the split with PainleveEquations §4.1 is theirs to confirm, and the published Loday-Richaud volume and Wasow could not be read.

## C01 — The Summary's classification sentence is true only if the gauge is asked to carry the one family of sectorial solutions to the other.

The Summary says that two families "are equivalent by a gauge `G(z, u)` … with `G(0, u) = 1` exactly when the Stokes matrices of their sectorial solutions on a common chain of arcs agree". Read for given sectorial solutions on arbitrary arcs, the "only if" fails: take the Euler system twice (`A′ = A`, `G = 1`), a chain with one arc inside `(π/2, 3π/2)`, and on that arc `F′ = [[1, f + c e^(1/z)], [0, 1]]` against `F = [[1, f], [0, 1]]` (both sectorial there by the non-uniqueness Check of §2.6); the two Stokes matrices into that arc differ by `c` in the entry `(0, 1)`. §4.1 and its Lean statement are right, because they ask that `G` carry `F` to `F′`. Adding "and carrying the one family of sectorial solutions to the other" to the Summary sentence (or "on arcs of opening larger than `π/r`", where the solutions are unique) makes it the statement of §4.1.

## C02 — The route of §3.4 applies the uniqueness of §2.6 to families over sets for which §2.6 is not stated.

§3.4 and `sectorialSolutions_agree_iff_isConvergent` quantify over families on an arbitrary subset `V ⊆ U` (a single point is allowed), and the route for "convergent implies agreement" compares such a family with the sum of `T(u)` "at each `u` separately" by §2.6. §2.6 and `sectorialSolution_unique` are stated for two families over the open set `U` of `IsNormalFormFamily`, so they do not apply to a family that exists only over `V`. The mathematics is not in doubt: the argument of §2.6 is pointwise in `u` (the constant `C(u)` with `C_ij(u) exp(q_i − q_j)` flat on an arc longer than `π/r`), and I checked that it uses neither the openness of `U` nor the joint holomorphy. The smallest change is to state §2.6 for two families over any subset `V ⊆ U`, as §3.4 already does, in the README and in the Lean signature (`V ⊆ U`, conclusion for `u ∈ V`); or to say in the route of §3.4 that the argument of §2.6, not its statement, is used at the single parameter.

## C03 — The consumer paragraph cites §1.3 for the formal isotropy with values in `B`, which §1.3 states only over `ℂ`.

*Downstream consumers* (line 899) and *Not owned here* (line 949) say that the formal isotropy of PainleveEquations §4.1 at a generic unramified pole, "for a family … with values in a finite nilpotent thickening `B`", is the case `n = 2` of §1.3. §1.3 is over `ℂ⸨X⸩`, and the Dependencies of Layer 1 say so ("§§1.3–1.5 are stated over `ℂ`"), so a reader who wants the thickened statement finds no target for it. It is true with the same proof: over `R⸨X⸩` for a commutative `ℂ`-algebra `R`, with `r ≥ 1` and unit differences `Λᵢ(0) − Λⱼ(0)`, the lowest coefficient `c` of an off-diagonal entry satisfies `(Λᵢ(0) − Λⱼ(0)) c = 0`, so the entry vanishes, and a diagonal entry has `X^(r+1) U′ = 0`, so it is constant. Either state the isotropy target of §1.3 over such `R`, or drop §1.3 from the two sentences about `B`.

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| 1.1 block splitting over `R` (sample) | `[[1,X],[0,0]]` at `r = 0, 1`; `A₀ = 1` two blocks; empty block; zero ring | `r=0`: `t₁ = t₁ + 1`; `r=1`: `tₙ = −(n−1)!`; Sylvester operator `L` has `L·Q(L) = p_b(A_a)·`, a unit | true; needs `r ≥ 1`, coprimality |
| 1.2 normal form over a `ℂ`-algebra (sample) | `diag(2,−1)+z[[1,2],[3,4]]+z²[[0,1],[−1,0]]`; `[[1+ε,X],[0,0]]`; `[[ε,X],[0,0]]` | `b₀ = 2,1,2,5/3`; `b₁ = −1,4,−2,−3`; `T₀₁ = −2/3,−11/9,−43/27`; `tₙ = −(n−1)!(1−nε)`; `ε t₁ + 1 = 0` | true; all Checks agree |
| 1.3 Laurent solutions, classification (sample) | `c = mX^r`, `X^r/2`, `X^(r+1)`; `r = 0` pairs; gauge `X⁻¹` | `X²·(−X⁻²) = −X·X⁻¹`; `exp X` solves degree `r+1`; `2 − 3 = −1` at `r = 0` | true for all `r` |
| 1.3 isotropy over `B` (C03) | unit difference, `r ≥ 1` | lowest coefficient `c`: `(Λᵢ(0) − Λⱼ(0)) c = 0` gives `c = 0`; diagonal `U′ = 0` | true over `R`; stated only over `ℂ` |
| 1.5 determinant (sample) | Euler; `r = 0`; singular `T` excluded by `T(0) = 1` | `X^(r+1)(det T)′ = (tr A − tr B) det T` via adjugate; `det = 1` for Euler | true for all `r` |
| 2.1 sectors, expansions, flatness (sample) | `U = {u}`; empty subarc; `a = 0`; `Re = 0` direction; `r = 0`; dual numbers | product filter with `𝓟{u}` is a pushforward; ratios `1.1·10⁻²², 24.2, 801, 215`; `exp(ε/z) = 1 + ε/z` | true |
| 2.2 anti-Stokes, generic, uniformly generic (sample) | Euler; `(0, 1+u/2)`; `(0, u)`; arc of length `> 2π/r` | directions within `π/6` of `0, π`; Stokes arcs need `α ∈ (π/3−ε, 2π/3+ε)`; at `u = −i/2`, `[0, π] ⊂ (−π/6, 7π/6)` | both Lean Checks true |
| 2.3 local existence (sample) | `H`-equation; three path cases; family Euler | `z^(r+1)H′ = ΛH − HΛ − G⁻¹K(1+H)`; zeros of `g`, `g′` are `π/(2r)` apart; `tₙ = (−1)^(n−1)(n−1)! u⁻ⁿ` | statement standard; route plausible |
| 2.4 gluing with moving directions | pair flat on overlap for some `u ∈ V`; side fixed at `u₀`; closedness of both index sets | left: `α₀ − π/2r < a₀ − ε/2` forces `α(u) − π/2r < a₀`; right set closed since `f + g ≤ 0` at the smaller left zero | true; factorization unique, uniform decay on closed subarcs |
| 2.5 existence with Gevrey bound | empty arc; `n ≤ 1`; family Euler arc `(−π/4, 5π/4)` | generic vacuously; scalar `T` convergent; enlarged arc `(−π/3, 4π/3)` needs `α ∈ (π/6, 5π/6)`, none | true; Ramis–Sibuya hypotheses met |
| 2.6 uniqueness (sample) | opening exactly `π/r`; nilpotent `C_ij`; single point `V` | `4.5·10⁻⁹⁹, 5.1·10⁻⁴⁰⁵`; `C_ij e^(χq)` flat forces `e^(χq)` flat; proof pointwise | true; C02 on its use |
| 2.7 expansions are formal solutions | `F = 0`; `F D`; coefficients in `B` | `(c, Λ)` and `(T, Λ)` both satisfy §1.2, differences units since residues nonzero | true; needs `c₀ = 1` |
| 2.8 Gevrey order (sample) | arc `(0, π/2r)` with margin `< π/4r`; `z³f′ = f + z` | length `< π/r`, generic for every `u`; `945/√(11!) = 0.1496` | true |
| 3.1 Stokes matrices (sample) | Euler at `π`; nilpotent entries; disjoint sectors | `f₂ − f₁ = −2πi e^(1/z)`, so `S₀₁ = −2πi`; `−cos φ > 0` near `π`; strict order gives unitriangular | true |
| 3.2 direction and rotation (sample) | overlap `(α ± π/2r)` | `S̃ = e^(−2πiL) S e^(2πiL)` from `E(ζ) = E(ζ − 2πi) e^(2πiL)` | true |
| 3.3 monodromy (sample) | Euler `L = 0`; `m = 0`; `deg Λ > r` | `[[1,−2πi],[0,1]]⁻¹ = [[1,2πi],[0,1]]`, matches `f(ζ+2πi) = f + 2πi e^(1/z)`; vacuous at `m = 0` | true; identity theorem suffices |
| 3.4 triviality | `U = ∅`; `n ≤ 1`; Euler; arcs `(α_k − π/2r + η, α_{k+1} + π/2r − η)` | overlaps `(α ± (π/2r − η))` nonempty, margin `η`; sum of `T` continues to `|z| < ρ` | true both ways |
| 4.1 classification (sample), Summary (C01) | `A′ = A` Euler, `F′ = F E C E⁻¹` on a narrow arc; arcs overlapping two apart | Stokes entries differ by `c` with `G = 1`; `sector ν ∩ sector ν+2 ⊂ sector ν+1`; `A′(0) = A(0)` at `z = 0` | §4.1 and Lean true; Summary loose |
| 4.2 realization (sample) | all `S = 1`; `m = 1`; borderline pattern at `u₀` | `m = 1` contradicts openings `< 2π`; `arg(evᵢ − evⱼ)` pluriharmonic, so entry `≡ 0` or direction constant | true |
| 5.1 summability (sample) | Euler at `0` and `π`; `θ` not anti-Stokes | closed arc of length `π/r` contains a Stokes arc only if `θ = α`; open enlargement by `η` needs `|α − θ| < η` | true; no converse claimed |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions, 2.1 | BorelSummabilityAndResurgence §2.1 | main | yes | `logSector` body identical to the owner's |
| 2.3, 2.7 | AsymptoticExpansions §1.5 | main | yes | Ritt's theorem; the pinned Tau Ceti declaration has values in a normed space |
| 2.3 | AsymptoticExpansions §1.6 | main, and the open revision #3508 | on main for `ℂ` only; with values in a complete space at the head of #3508 | the description names that revision |
| 2.4 (Check) | BorelSummabilityAndResurgence §4.3 | main | yes | jump `2πi c exp(−ω/x)`, `c = 1`, `ω = −1` |
| 2.5 | BorelSummabilityAndResurgence §§2.1, 2.6 | main | yes | Ramis–Sibuya in a complete space, `p ≥ 2`, openings `< 2π` |
| 2.8 | BorelSummabilityAndResurgence §2.1 | main | yes | Gevrey asymptotic series are Gevrey, `α < β`, `ρ > 0` |
| 4.2 | BorelSummabilityAndResurgence §2.6 | main | yes | Cauchy–Heine on sectors of opening `< 2π`, values in a complete space |
| 5.1 | BorelSummabilityAndResurgence §§2.1, 3.1, 4.4 | main | yes | `k`-sum on a closed arc with `β − α ≥ π/k` |
| Beyond | BorelSummabilityAndResurgence §5.3 | main | yes | not consumed |
| Scope | PainleveEquations §§1.1, 4.1; PadicDifferentialEquationsAndRigidCohomology §RD.6.52a; FormalConnectionsOpers §6.2; ComplexComparisonPartII C5.6; AsymptoticExpansions §§1.1, 10.4 | main | yes | boundaries, not supplies |

- Previous review: it left no finding, small correction or format note open; nothing to repair.
- Source locators checked against a text: 12, in content, in the author's 2014 preprint of Loday-Richaud (LodayRichaud2016 lines 3026, 3084, 3094, 3119, 3127, 3190, 3228, 3299–3313, 3622, 3688, 4863, 4959) and Sabbah2013 line 6591.
- Library declarations opened at the pins (Mathlib 9a422c5, Tau Ceti f98bd9c): `HasAsymptoticExpansion` (`Expansion/Basic.lean`), `isBigO_deriv_of_isBigO_sector` (`Ritt.lean`, values in a normed space), `exists_hasAsymptoticExpansion_sector` (`BorelRitt.lean`, complex coefficients), and the twelve Mathlib declarations of the supplier contracts, each in the file named; no sector, Gevrey, summability or Stokes declaration exists at the pins.
- Cross-roadmap citations resolved: 20 section citations of 7 roadmaps, table above.
- Dependency check: `depcheck: 29 roadmaps, 121 edges, 0 problem(s)`; no upward or cyclic line. Nothing changed outside the folder.
- Elaboration: `Suggested.lean` elaborates with 24 `sorry` warnings, no error and no other warning; `#check @name` for all 46 declarations compared with the README: theorems keep every instance binder, definitions drop only instances they do not use (`CompleteSpace`, `IsLocalRing`, `FiniteDimensional`).
- One-tactic probe (`rfl`, `simp`, `infer_instance`, `simp` with the definitions unfolded) on the 24 sorried theorems: none closes.
- Pull-request text against the head: 18 + 6 theorems, 24 `sorry`, twelve prose headlines, pins and suppliers agree.
- Downstream use: Malgrange–Sibuya classification (Summary; §§4.1, 4.2), 6 clauses: families with normal form → `IsNormalFormFamily`; chain → `IsArcChain`; sectorial solutions → §2.5 and translation by `2πi`; Stokes matrices → §3.1; gauge → §4.1; realization → §4.2.
- Downstream use: `r`-summability of `T` (Summary; §5.1), 4 clauses: `T` → §1.2; non-anti-Stokes direction → §2.2; sum with Gevrey bound → §2.5; `k`-sum → BorelSummabilityAndResurgence §§2.1, 3.1 (absent at the pins, as the module docstring says).
- Downstream use: PainleveEquations §4.1 at a generic unramified pole (Downstream consumers), 5 clauses: existence → §§2.3–2.5; overlap uniqueness → §2.6; Stokes classification → §4.1; inverse construction → §4.2; formal isotropy with values in `B` → none (C03).

Overlap check: read BorelSummabilityAndResurgence, AsymptoticExpansions, PainleveEquations, QDifferenceIsomonodromy; `logSector`, Gevrey asymptotics, `k`-summability, Cauchy–Heine, Ramis–Sibuya and the Euler series: BorelSummabilityAndResurgence; asymptotic expansions, Ritt, Borel–Ritt and the rank-one second-order theory: AsymptoticExpansions; rank-two decorated connections and Stokes-filtered local systems: PainleveEquations; the `q`-difference analogue: QDifferenceIsomonodromy; matrix systems of general `n` in families: this roadmap. No open pull request changes this roadmap or drops an id it cites.

Source independence: 7 passages compared with 2 sources (the 2014 preprint of Loday-Richaud and Sabbah), none shared; largest share Loday-Richaud, 33 of 43 mentions; contents compared with the preprint's table of contents: independent (Layer 2 draws on three chapters and on Wasow; Stokes matrices precede the classification here and follow it there). The published volume and Wasow were not read.

Research link: The headline targets are the Malgrange–Sibuya classification and the single-level summability of formal solutions as in Loday-Richaud 2016, with the sectorial lifting that Sabbah 2013 uses for the Riemann–Hilbert correspondence, in the family form PainleveEquations §4.1 needs; rests on the README and the two texts read.

## Not verifiable

- Loday-Richaud, LNM 2154 (2016): paywalled; read in the author's 2014 HAL preprint, with chapters numbered one higher and a shorter chapter on systems. Every page number, and the locators with no counterpart there (p. 103; Lemma 3.4.3 and its remark; Proposition 3.5.8; Lemma 3.5.13; Theorem 3.5.14; §3.5.4; Definition 7.3.4, Theorem 7.3.5), are unverified.
- Wasow, *Linear Turning Point Theory* (1985): paywalled; §2.3 and Theorem 3.3-1 with pp. 42–44 are cited by locator only.
- Sabbah, Theorem 12.5: read in arXiv v5; page 181 of the published volume was not checked.
- Numerical values of Checks not recomputed here: the constant `0.389 · 3ᴺ` of §2.5 and the multi-digit agreements of §§2.3, 2.4, 3.1 and 3.3.

Automatic checks set aside as false positives: the section comment "Supplier contracts from Mathlib" of `Suggested.lean` was reported as a header with no declaration under it; it heads the `#check` lines that pin library declarations, which is their permitted use.

## Source issues

- none

## For the human reviewers

- **Merge order.** §2.3 consumes Borel–Ritt with values in a complete normed space as AsymptoticExpansions §1.6; main's §1.6 states it for complex coefficients only, and the open revision #3508 (same author) adds the general form. The description says so.
- **Scope.** The README says PainleveEquations §4.1 on main "duplicates the analytic core of this roadmap; each roadmap owns its own statements"; the description announces a separate pull request making §4.1 consume this roadmap. Whether to merge before that is yours to decide.
- **Not tested.** The source with the largest share of locators (Loday-Richaud, LNM 2154) was read only in the author's 2014 HAL preprint; wording and arrangement were compared with that preprint, not the published volume.
- **Licence.** *Prior formalization* names the author's repository lean-CKMA (Apache 2.0) and says none of the material is formalized there; the repository was not opened.
