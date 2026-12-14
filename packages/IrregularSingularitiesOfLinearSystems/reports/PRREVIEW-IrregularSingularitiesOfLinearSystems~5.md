# Review of IrregularSingularitiesOfLinearSystems (pull request #3491 at e156b55)

**Verdict:** accepted

**Summary.** Accepted: the three small corrections of the previous review are repaired and the repairs were recomputed. The formal isotropy of §1.3 is now stated, with a correct proof route, over a commutative `ℂ`-algebra with unit leading differences; the uniqueness of §2.6 is stated over any set of parameters `V ⊆ U`, in the README and in the Lean signature, which is what §3.4 uses; and the Summary's classification sentence now asks the gauge to carry the one family of sectorial solutions to the other. There is no finding and no small correction, and one format note (an optional Check). The questions left for a human are those of the previous review.

## N01 — The unit hypothesis of the isotropy target of §1.3 has no negative control.

The hypothesis "`Λᵢ(0) − Λⱼ(0)` a unit of `R`" is what the extension from `ℂ` to `R` turns on, and "nonzero" is the plausible wrong variant. A Check that separates them, if one is wanted: over the dual numbers with `Λ = (ε, 0)` and any `r ≥ 1`, the constant matrix with `U₀₁ = ε` and all other entries `0` satisfies `X^(r+1) U′ = 0 = (ε − 0) ε = Λ U − U Λ` and is not diagonal.

## Previous findings

- C01 — repaired: the Summary now reads "with `G(0, u) = 1` and carrying the one family of sectorial solutions to the other, exactly when the Stokes matrices … agree", which is the statement of §4.1.
- C02 — repaired: §2.6 reads "any set `V ⊆ U` of parameters (a single point allowed), two families of sectorial solutions over `V` … coincide at every `u ∈ V`"; `sectorialSolution_unique` takes `hV : V ⊆ U` and concludes for `u ∈ V`.
- C03 — repaired: the isotropy target of §1.3 is stated for "a commutative `ℂ`-algebra (`ℂ` itself, or the algebra `B` of Layers 2–4)" with unit differences, with its route; the Dependencies of Layer 1 and the build guide say so.

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| 1.3 formal isotropy over a commutative `ℂ`-algebra `R` | off-diagonal entry with lowest coefficient `c` at order `v`; diagonal entry; `r = 0`; zero ring; dual numbers with non-unit difference | order `v`: left side starts at `v + r > v`, right gives `(Λᵢ(0) − Λⱼ(0)) c = 0`, so `c = 0`; diagonal: `k cₖ = 0`, `k` invertible; `r = 0`: `X·(−X⁻²) = −X⁻¹`; `Λ = (ε, 0)`, `U₀₁ = ε`: `0 = ε·ε` | true; unit and `r ≥ 1` both needed; no degree bound on `Λⱼ` needed |
| 2.6 uniqueness over `V ⊆ U` (sample) | `V = U` (the earlier statement); `V = {u}`; `V = ∅`; opening exactly `π/r` | at fixed `u`: `det F₁` is a unit on the connected sector (scalar linear equation, unit near `0`), `F₁⁻¹F₂ = E C E⁻¹`, `C_ij e^(qᵢ − qⱼ)` flat on an arc longer than `π/r` forces `C_ij = 0`; uniform expansion over `{u}` is the pointwise one; vacuous on `∅`; Euler `c e^(1/z)` on `(π/2, 3π/2)` | true; the earlier statement is the case `V = U` |
| 3.4 triviality (cites 2.6) | family over `V ⊆ U`, single point | the route's comparison with the sum of `T(u)` over `V` is now an instance of §2.6 as stated, with the same `V`, `R ≤ ρ` and opening `> π/r` | true; route and statement agree |
| Summary, classification sentence (cites 4.1) | Euler system twice, `G = 1`, `F′ = F E C E⁻¹` on a narrow arc | the added clause excludes the pair whose Stokes entries differ by `c`; the sentence has the hypotheses of `stokesMatrices_eq_iff_exists_gauge` | true |

The rows of the previous review for the untouched statements stand as in the previous review, of `5656c4e`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Downstream consumers, Not owned here (the sentences C03 concerned) | PainleveEquations §4.1 | main | yes | "horizontal formal automorphisms are constant diagonal" at a generic unramified pole, with thickened points; a boundary, not a supply |

The changed sections themselves (§§1.3, 2.6, the Summary, the build guide, the Dependencies of Layer 1) cite no other roadmap: their *Needs:* lines name Mathlib and §§2.1, 2.3, 2.4 only.

- Previous points: 3 small corrections, all repaired; no repair introduced a problem.
- Source locators checked against a text: 1 in the changed passages, in content, in the author's 2014 preprint of Loday-Richaud (LodayRichaud2016 lines 3182–3192, Definition 4.3.7 there, the published Definition 3.5.1 and the sentence on distinct `qⱼ`); the page 103 cited in §2.6 has no counterpart there (below).
- Library declarations opened at the pin: `LaurentSeries.derivative` (`Mathlib/RingTheory/LaurentSeries.lean`), defined for a module over any semiring, so it covers Laurent series over `R`.
- Cross-roadmap citations resolved: 1 (table above); the citations of the untouched sections stand as in the previous review.
- Dependency check: `depcheck: 28 roadmaps, 116 edges, 0 problem(s)`; no upward or cyclic line. Nothing is changed outside the folder against main.
- Elaboration: `Suggested.lean` elaborates with 24 `sorry` warnings, no error and no other warning. `#check @sectorialSolution_unique` shows `IsNormalFormFamily r ρ U χ A T Λ → ∀ {V}, V ⊆ U → … → ∀ u ∈ V, ∀ ζ ∈ logSector a b R, F₁ ζ u = F₂ ζ u`, as §2.6 states; every instance binder is kept.
- One-tactic probe on the changed theorem (`rfl`, `simp`, `simp_all` with the definition unfolded, `infer_instance`): none closes it.
- Pull-request text against the head: the description already says the isotropy is over a commutative `ℂ`-algebra "so that it covers the thickenings `B`"; 18 + 6 theorems, 24 `sorry`, pins and suppliers agree; nothing the change makes wrong.

Overlap check: read BorelSummabilityAndResurgence, AsymptoticExpansions, PainleveEquations, QDifferenceIsomonodromy; `logSector`, Gevrey asymptotics, `k`-summability, Cauchy–Heine, Ramis–Sibuya and the Euler series: BorelSummabilityAndResurgence; asymptotic expansions, Ritt, Borel–Ritt and the rank-one second-order theory: AsymptoticExpansions; rank-two decorated connections and Stokes-filtered local systems: PainleveEquations; the `q`-difference analogue: QDifferenceIsomonodromy; matrix systems of general `n` in families: this roadmap. No open pull request changes this roadmap or drops an id it cites.

Source independence: changed passages only; 3 passages (the isotropy statement, its route, the uniqueness statement) compared with 1 source (the 2014 preprint of Loday-Richaud), none shared: the statement over `R` and its coefficient argument are not in the source. Largest share Loday-Richaud, as in the previous review; the arrangement was not compared again, since no layer was added, removed or reordered. The published volume and Wasow were not read.

Research link: The headline targets are the Malgrange–Sibuya classification and the single-level summability of formal solutions as in Loday-Richaud 2016, with the sectorial lifting that Sabbah 2013 uses for the Riemann–Hilbert correspondence, in the family form PainleveEquations §4.1 needs; rests on the README and the two texts read.

## Not verifiable

- Loday-Richaud, LNM 2154 (2016): paywalled; read in the author's 2014 HAL preprint, with chapters numbered one higher. The page numbers of the changed passages (pp. 91, 92 in §1.3; p. 103 in §2.6) are unverified, and the sentence cited at p. 103 was not found in the preprint.
- Wasow, *Linear Turning Point Theory* (1985): paywalled; cited by locator only (no changed passage cites it).

Automatic checks set aside as false positives: the section comment "Supplier contracts from Mathlib" of `Suggested.lean` was reported as a header with no declaration under it; it heads the `#check` lines that pin library declarations, which is their permitted use.

## Source issues

- none

## For the human reviewers

- **Merge order.** §2.3 consumes Borel–Ritt with values in a complete normed space as AsymptoticExpansions §1.6; main's §1.6 states it for complex coefficients only, and the open revision #3508 (same author) adds the general form. The description says so.
- **Scope.** The README says PainleveEquations §4.1 on main "duplicates the analytic core of this roadmap; each roadmap owns its own statements"; the description announces a separate pull request making §4.1 consume this roadmap. Whether to merge before that is yours to decide.
- **Not tested.** The source with the largest share of locators (Loday-Richaud, LNM 2154) was read only in the author's 2014 HAL preprint; wording and arrangement were compared with that preprint, not the published volume.
- **Licence.** *Prior formalization* names the author's repository lean-CKMA (Apache 2.0) and says none of the material is formalized there; the repository was not opened.
