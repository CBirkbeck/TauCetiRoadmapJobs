# FIX-RT-BreuilKisinModules~1 — repair report

Reviews settled: RT-BreuilKisinModules~1a and RT-BreuilKisinModules~1b (red team round 1, both of head
`e95041a`, both with verdict *accepted*).

Neither review raises a finding (no R or F item): both have verdict *accepted*. Pass a lists four
small corrections (C01–C04) and two format notes (N01–N02); pass b lists three small corrections
(C01–C03) and three format notes (N01–N03). Each item has its own section below. Every one was
checked against the sources and the supplier roadmaps, was found true, and is applied. The
overlapping notes on the letter `c` are settled once.

## RT-BreuilKisinModules~1a/C01 (small correction) — applied

1.3, proof route of (c). Old: "is the first step of the proof of that lemma". New: "is the dual of
the first step … (which gives `A_inf ⊗ T ⊆ M` when the inverse Frobenius preserves `M`), applied to
`M₁(T)^∨` and transported by `φ^{−1}`". Verified at BMS2018, Lemma 4.26 (BMS2018 lines 2030–2037);
values in the table below.

## RT-BreuilKisinModules~1a/C02 (small correction) — applied

1.3, first Check. Old: "both inclusions of (c) are equalities at the left; for `T = ℤ_p` both are
equalities". New: "the left inclusion … is an equality and the right one is strict, because
`φ^{−1}(μ)` is not a unit (`θ(φ^{−1}(μ)) = ζ_p − 1`); for `T = ℤ_p` and `h = 0` both are
equalities".

## RT-BreuilKisinModules~1a/C03 (small correction) — applied

1.2 (a). Old: "for crystalline `V`". New: "for crystalline `V` and `T` stable under `G_K`". This is
the domain of the functor in FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.4.16 on main. The same
problem appeared in *Conventions*, which defined only "semistable lattice" although 1.1, 2.2 and
Layer 7 say "crystalline lattice". Added there: "and 'crystalline lattice' one with `T[1/p]`
crystalline".

## RT-BreuilKisinModules~1a/C04 (small correction) — applied

3.1, fourth Check. Added: "So Liu 2008, Theorem 2.2.1, and Liu 2018, §2.3, which state an
equivalence with the category as defined, are to be read with this essential image." Verified: both
state an equivalence with the whole category (Liu2008 lines 275–277, Liu2018 lines 272–282), and its
definition is the README's (Liu2008 lines 220–229).

## RT-BreuilKisinModules~1a/N01, RT-BreuilKisinModules~1b/N02 (format note) — applied

The twist unit becomes `c_E` throughout: in *Conventions*, the table (`c_E E^{−1} e`, `c_E^{−1} E e`),
the proof route of 1.2 and the first two Checks of 3.2. The exponent in 5.2 becomes `n₀`. The Kummer
cocycle `c(g)`, `c = φ(E)/p` (4.1–4.2) and the descent datum `c` (4.5) stay as they are. No paragraph
now uses two of them.

## RT-BreuilKisinModules~1a/N02 (format note) — applied

Line for `gap:bk-twist-frobenius-pole` under the supplier contracts. Old: "Needed by 1.2." New:
"Needed first by 1.2." The gap's entry in `design/plan.json` is unchanged: its `needs` sentence
matches the README, and `neededBy` already names 1.2.

## RT-BreuilKisinModules~1b/C01 (small correction) — applied

Layer 6, *Examples*. Old: "`𝔖 ⊗_{φ,𝔖} 𝔐` with the filtration of 3.2". New: "`S ⊗_{φ,𝔖} 𝔐 ⊂ 𝒟_𝔐`
with `Fil¹` its intersection with `Fil¹𝒟_𝔐` (3.2)". This is the object of
FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.4.18 (i). Its `Fil¹` is exactly this intersection,
because `Fil¹S_{K₀} ∩ S = Fil¹S` (`S/Fil¹S = 𝒪_K` has no `p`-torsion).

## RT-BreuilKisinModules~1b/C02 (small correction) — applied

Supplier contract from Mathlib, `B_dR`. Old: "both come from PadicPeriodRings §1.5". New: "…
§4.1 (§1.5 for finite `K/ℚ_p`)". §1.5 is stated for finite `K/ℚ_p`, while §4.1 gives the topologies
and the Galois action over a general base. The other citations of §1.5 (the *Needs* of 4.3, the
*Dependencies* of Layer 4, the PadicPeriodRings contract) already pair it with §4.1.

## RT-BreuilKisinModules~1b/C03 (small correction) — applied

1.4, Check. Gao's sentence (§1.4.6; Gao2023 lines 433–435) is about `χ_p^{−1}`, which is `ℤ_p(−1)`
here. New: "`ℤ_p(−1)` has weight `−1` here and weight `+1` for Gao; its module `𝔖{−1}` is effective
with zero order exactly `1`, which is Gao's statement …; dually `𝔖{1}`, the module of `ℤ_p(1)`, is
not effective."

## RT-BreuilKisinModules~1b/N01 (format note) — applied

3.1, third Check. Old: "is not `S_{K₀}`-linear, as Breuil's definition requires". New: "is a
derivation over `N`, as Breuil's definition requires, and not `S_{K₀}`-linear". The clauses are in a
different order from the note's suggestion. In the suggested order, "as Breuil's definition
requires" still follows "not linear" and allows the same misreading.

## RT-BreuilKisinModules~1b/N03 (format note) — applied

6.3. Added after the citation of Gao 2023, Proposition 7.1.11: "its statement only: the independence
is Liu 2018, Proposition 4.2.1". Gao's proof gets the independence from his Theorem 7.3.4, which lies
outside this roadmap. Liu2018 lines 712–714 confirm that Proposition 4.2.1 is the independence
statement.

## Questions for the author (answered)

- **RT-BreuilKisinModules~1a, weak admissibility in the Galois comparison of 3.1.** The hypothesis is
  not needed.
  - Liu 2018, §2.3 (Liu2018 lines 272–286) states `Hom_{Fil,φ,N}(D, B⁺_st) ≅ Hom_{S,Fil,φ,N}(𝒟(D), B̂⁺_st)`
    for every positive `D`. Liu 2008, Theorem 2.2.1 states `V_st(D) ≅ V_st(𝒟(D))` on all of `MF(φ, N)`,
    the positive filtered modules (Liu2008 lines 205–208, 272–277).
  - The README's proof route uses no admissibility. Neither does Breuil 1998's proof of
    Proposition 4.1.1.2 (Breuil1998 lines 1182–1209), which is written for a strongly divisible
    lattice.
  - Under rule 7 of the adversarial pass an unused hypothesis is a small correction, so it is dropped.
    Old: "For weakly admissible `D` there is a `G_K`-equivariant isomorphism". New: "For every
    effective `D` there is …".
  - The only consumer (3.3 (b), with `D = D_st(V)`) is unaffected. Instances computed are in the table
    below.
  - The design record `design/plan.json` still lists "weak admissibility for the Galois comparison"
    among the hypotheses of 3.1. This job may edit only its `gaps` list there.
- **RT-BreuilKisinModules~1b, the convention of 4.5 (b).** The README's convention is checked and
  consistent.
  - Du–Liu's diagram (14) (DuLiu2026 lines 1580–1592) sends `i₁` to `ι_γ = γ ∘ ι` and `i₂` to `ι`.
    With that order, Theorem 4.2.11 (2) (lines 1502–1509) makes the evaluation `f_γ`, from
    `M ⊗_{ι_γ} W(L̂♭)` to `M ⊗_ι W(L̂♭)`, the linearised action of `γ`.
  - Remark 2.4.2 (lines 870–875) uses the opposite order (`x ↦ u` first, then `x ↦ εu`), which is
    the order of the README's 4.3.
  - With the README's order the base change of the descent datum goes from `ι₀` to `γ ∘ ι₀`. It is
    therefore the inverse of the linearisation, as 4.5 (b), 5.2 (iii) and 7.3 (b) say.
  - The parenthetical of 4.5 (b) now names its locators. Old: "(Du–Liu send the first of the two
    maps … through `γ`, and so obtain the linearised action itself)". New: "(Du–Liu's diagram (14),
    in their §4.3, sends the first of the two maps `𝔖 → A^{(2)}` through `γ`, the reverse of the order
    of 4.3 and of their Remark 2.4.2, and so their Theorem 4.2.11 (2) obtains the linearised action
    itself)".

## Checks

- **Elaboration.** `lake env lean packages/BreuilKisinModules/Suggested.lean`, run from the content
  checkout, exits 0 with no output (6.6 s). The file is unchanged by this round.
  - It declares nothing, so the `#check @name` comparison had no declaration to compare. No scratch
    file was elaborated, and nothing changed.
  - Its docstring is still accurate after the edits. The six headline theorems it names (1.2, 2.1, 2.2,
    5.4–5.5, 6.2, 7.3) and the carriers each lacks are untouched by the corrections.
- **Dependency check.** The command of the brief prints:

      depcheck: 50 roadmaps, 249 edges, 0 problem(s)

  There is no UPWARD, CYCLE or `moved:` line. No supplier was added; the only new citations are
  PadicPeriodRings §4.1 (already a supplier section) and locators into Du–Liu, Liu 2018 and Gao.
- **Citations.** `roadmaps resolve` on the edited README finds no cross-roadmap citation and no Lean
  name found nowhere.
- **Ownership.** No construction was added, so no new ownership question arises. `scratch/overlaps.md`
  lists no open pull request that changes this roadmap and no dropped id.
- **Gate failures.** None were listed for this round.

## The adversarial pass on the changed statements

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.2 (a), `T` `G_K`-stable | `T = ℤ_p(1)`; domain of §R07.4.16 | §R07.4.16 sends `ℤ_p(1)` to `𝔖{1}` = `𝔐(ℤ_p(1))` (1.1); `ι₀` and `ι₁` realise the same `T` (*Conventions*); a lattice that is only `G_∞`-stable is outside the supplier's domain | true; ill-typed without the hypothesis | hypothesis added |
| 1.3 proof route, dual step | `ℤ_p(−1)`, `h = 1`; `ℤ_p(1)` | `M₁^∨ = μ^{−1}(A_inf ⊗ T^∨)`; `φ^{−1}(μ^{−1}) = ξμ^{−1} ∈ μ^{−1}A_inf`, so the inverse Frobenius preserves `M₁^∨`; the step gives `A_inf ⊗ T^∨ ⊆ M₁^∨`, and dualising gives `M₁ = μ(A_inf ⊗ T) ⊆ A_inf ⊗ T`; `φ^{−1}` gives `M₀ ⊆ A_inf ⊗ T`. For `ℤ_p(1)`: `φ^{−1}(μ) ∉ μA_inf`, so the step does not apply, and indeed `M₁ = μ^{−1}(A_inf ⊗ T) ⊄ A_inf ⊗ T` | true | wording |
| 1.3 (c) second inclusion via `𝔐(T)^∨ ⊗ 𝔖{−h}` | `ℤ_p(−1)`, `h = 1` | `𝔐(T^∨(−1)) = 𝔖{1} ⊗ 𝔖{−1} = 𝔖`; `M₀(ℤ_p) = A_inf ⊆ A_inf`; dualised, `φ^{−1}(μ)(A_inf ⊗ T) ⊆ M₀(T)`, with equality | true | none |
| 1.3 first Check | `ℤ_p(−1)`, `h = 1`; `ℤ_p`, `h = 0, 1` | `θ(φ^{−1}(μ)) = ζ_p − 1`, of valuation `1/(p−1) > 0`, hence `φ^{−1}(μ) ∉ A_inf^×`. Left side `=`, right side `⊊`. `ℤ_p`, `h = 0`: `A_inf = A_inf = A_inf`. `h = 1`: `φ^{−1}(μ)A_inf ⊊ A_inf` | true as reworded | reworded |
| 1.4 Check (sign) | `ℤ_p(−1)`, `ℤ_p(1)` | Gao: `HT(χ_p) = −1`, so `χ_p^{−1}` has weight `+1`. Here `𝔖{−1}`: `φ(𝔐) = E𝔐`, so `E¹𝔐 ⊆ φ(𝔐)`, `E⁰𝔐 ⊄ φ(𝔐)`, giving zero order `1` and effective. `𝔖{1}`: `φ(𝔐) = E^{−1}𝔐 ⊄ 𝔐` | true; agrees with the table rows | reworded |
| 3.1 third Check | `N(e₁) = e₀` | `N_𝒟(u ⊗ e₁) = −u ⊗ e₁ + u ⊗ e₀`; an `S_{K₀}`-linear map would give `u ⊗ e₀`; the difference is `−u ⊗ e₁ ≠ 0` | true | reworded |
| 3.1 fourth Check, source remark | constant filtration on `S_{K₀}` | axioms hold (`det φ = 1`, `Fil^i = 𝒟`); `f_π(Fil^i 𝒟) = K ≠ 0` for every `i`; Liu's `D` has `Fil^i D_K = 0` for large `i` | true | sentence added |
| 3.1 Galois comparison, every effective `D` | `D = K₀`, jump `0` (w.a.); `D = K₀e`, `φ(e) = pe`, jump `0` (not w.a.); `D = K₀e`, `φ(e) = e`, jump `1` (not w.a.) | `(B̂⁺_st)^{N=0} = B⁺_cris` (since `(1+X)f′ = 0` forces `f′ = 0`). First case: both sides `ℚ_p`. Second: both sides `(B⁺_cris)^{φ=p}`, the filtration condition being automatic. Third: both sides `(B⁺_cris)^{φ=1} ∩ Fil¹ = ℚ_p ∩ Fil¹ = 0` | true in each | hypothesis dropped |
| 3.2 Checks with `c_E` | `𝔖{−1}`, `h = 2`; `ℤ_p ⊕ ℤ_p(−1)`, `h = 1` | `A = c_E^{−1}E`, `B = c_E E`, `AB = E²`; the coordinate of `s(1 ⊗ e)` is `s/(c_E E)`, which lies in `E^{−2}Fil²` iff `sE ∈ Fil²` iff `s ∈ Fil¹`. `y₂ = x₂/c_E ∈ E^{−1}Fil¹S_{K₀}` for every `x₂`, as `E ∈ Fil¹` | true | rename only |
| 4.5 (b) parenthetical | `γ = τ̃`; README order vs (14) | README: `e_γ∘i₁ = ι₀` and `e_γ∘i₂ = γ∘ι₀`, so `c` goes from `ι₀` to `γι₀`, the inverse of `a ⊗ m ↦ aγ(m)`. Du–Liu (14): `e_γ∘i₁ = γ∘ι`, so `f_γ` goes from `γι` to `ι`, which is the linearisation | consistent | locators added |
| 5.2 exponent `n₀` | `j = 0, 1, p` | `v_p(p^{j−h}/j!) = j − h − v_p(j!) ≥ j − h − (j − 1) = 1 − h ≥ −h` for `j ≥ 1`, and `= −h` at `j = 0` | true | rename only |
| Layer 6 *Examples* | `G = μ_{p^∞}` (`T = ℤ_p(−1)`); `G = ℚ_p/ℤ_p` (`T = ℤ_p`) | `Fil¹S_{K₀} ∩ S = Fil¹S`. For `μ_{p^∞}`: `Fil¹ = S(1 ⊗ e)` (as `c_E^{−1}E ∈ Fil¹S`) and `𝓜/Fil¹ = 0`. For `ℚ_p/ℤ_p`: `Fil¹ = Fil¹S·(1 ⊗ e)` and `𝓜/Fil¹ = 𝒪_K`. Modulo `Fil¹S`: `𝒪_K ⊗ φ*𝔐 = φ*𝔐/Eφ*𝔐 = M_dR(T)` | true | object corrected |
| Mathlib contract, `B_dR` | general `K` vs finite `K` | PadicPeriodRings §4.1 (general base, by the §1.5 construction on `C_K`); §1.5 restricted to finite `K/ℚ_p` | true | locator corrected |
| *Conventions*, "crystalline lattice" | 1.1 bullet, 2.2, Layer 7 intro | each use is a `G_K`-stable lattice in a crystalline representation (2.2's design hypothesis says so) | consistent | definition added |

## For the maintainer

- No Lean name changed or was added: `Suggested.lean` still declares nothing. No section, layer or
  target id changed. The roadmaps that cite this one are unaffected.
- The design record `design/plan.json` (outside the `gaps` list, which this round may not change
  otherwise) still has the older wording for 1.2 ("For crystalline V") and 3.1 ("weak admissibility
  for the Galois comparison"). The README is the roadmap.
- The "Source issues" sections of both reviews and the "For the human reviewers" section of pass a
  ask for no change here; none was made. Neither review contains text that reads as an instruction
  outside its role.
