# Review of FieldOfNorms (pull request #4656 at a7a9df2)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 12 changed lines since `ffd6ddd`. The six changed lines repoint the citations of PadicPeriodRings from its former §2 to the sections of its reorganised Layer 2; each was resolved against that roadmap at this head (the completed field in §2.1, the character criterion in §2.8, §1.2 unchanged), and the one mathematical step that uses them, the vanishing of `Ĉ(η⁻¹)^{G_K}` in 4.2, was recomputed against §2.8 and against Wintenberger 2004, Prop. 2. No finding. There are four small corrections and two format notes, none blocking; all but one format note concern text this pull request does not touch and are for a separate pull request. Nothing new is left for a human to decide beyond the points recorded at the last full review.

## C01 — Untouched text: the Kummer worked example (README, Worked examples, line 574) identifies its elementary tower by the criterion that 0.5 says does not suffice

"The levels increase strictly, so by 0.5 this is the elementary tower." Section 0.5 states the converse construction as an equivalence with `b_n → ∞` and ends "Strictly increasing levels alone do not suffice" (line 203). The conclusion is true here, but by the missing value: `d = 1`, `r_n = 1`, `i_n = p^n/(p − 1)`, so `i_n − i_{n−1} = p^{n−1}` and `b_n = p/(p − 1) + (n − 1) → ∞`. Replace the sentence by "The levels increase strictly and `b_n = p/(p − 1) + n − 1 → ∞`, so by 0.5 `L/K` is APF and this is its elementary tower".

## C02 — Untouched text: the summary (README, line 18) states the tilt comparison for every APF extension; Layer 5 proves it for strictly APF ones

The opening paragraph fixes `L/K` infinite APF and then says "The completed perfection of `X_K(L)` is the tilt of the completion of `L`". Layer 5 opens with "Let `L/K` be an infinite strictly APF extension" (line 476), and the layer guide of the same overview has the hypothesis. Insert "for `L/K` strictly APF" in the summary sentence.

## C03 — Untouched text: the proof note of 0.3 (README, line 162) names the integrand of `ψ_{M/K}` where the other index is the one whose monotonicity is used

"The strict part uses the monotonicity of `v ↦ (G_K^0 : (G_K^0 ∩ G_M)G_K(v))`." The integrand of `ψ_{N/K}` factors as `A(v)·B(v)` with `A(v) = (G_K^0 : G_M^0 G_K(v))`, the integrand of `ψ_{M/K}`, and `B(v) = (G_M^0 : (G_M^0 ∩ G_K(v))G_N^0)`. The comparison is `ψ_{N/K}(u) ≤ B(u)·ψ_{M/K}(u)`, from `B(v) ≤ B(u)` under the integral; dividing by `A(u)B(u)` gives the inequality between the two ratios. Monotonicity of `A` gives nothing here. Replace the function by `v ↦ (G_M^0 : (G_M^0 ∩ G_K(v))G_N^0)`.

## C04 — Untouched text: the description of `X(i)` in 4.1 (README, line 384) leaves the base field of 2.1 unclear

"`X(i)` is `X_{K'}` of `i` (2.1), after the change of base `X_K(L) = X_{K_n}(L)` (1.6) for the layer `K_n` with `i(K_n) ⊆ K'`." Section 2.1 defines `X_K(τ)` for an embedding between two extensions of one base, and `L` is not an extension of `K'`; also `i(K_n) ⊆ K'` holds for every `n ≤ n_0`, so "the layer" is not determined. What is meant: with `F = i(K_{n_0}) = i(L) ∩ K'`, apply 2.1 over `F` and identify `X_F(L') = X_{K'}(L')` by 1.6; concretely `X(i)(α)_{K'_m} = i(α_{K_{m+n_0}})`, which is the formula of Wintenberger 2004, 2.7. Saying this in the item would let an implementer write the functor down.

## N01 — The changed citations name the range §§2.1–2.8 in four places and §§2.1, 2.8 in the supplier contract

The contract (line 711) is the exact one: `PadicFieldCompletion` and its identification with `PadicComplex p` are PadicPeriodRings §2.1, and `tateSen_character` is §2.8. The range is not wrong (§2.8 is built on §§2.1–2.7), but in the conventions (line 102) it would read better as §2.1, and in the step of 4.2 (line 417) as §2.8, so that a reader lands on the section that holds the named object.

## N02 — Untouched text: in 1.4 (README, line 264) the family `s(E)` needs its index set

"Fix an increasing integer family `0 < s(E) ≤ r(E)`" is possible only for `E ⊇ K_1`: for `E = K_0 ≠ K_1`, `i(L/E) = 0` and `r(E) = 0`. The restriction "for `E ⊇ K_1`" stands on the next clause only; moving it to the family removes the doubt.

## Verified sound

| Statement | Instances tried | Values computed | Result |
| --- | --- | --- | --- |
| 4.2, `Ĉ(η⁻¹)^{G_K} = 0` by PadicPeriodRings §2.8 item 3 (changed line 417) | `η = χ_cyc`; `η` unramified with `η(Frob) = 1 + p`; `p = 2` | `C(−1)^{G_K} = 0` agrees with item 1; unramified: `η(I_K) = 1`, invariants one-dimensional, so the infinite-inertia step is needed; `ℤ_2^× = ±1 × (1 + 4ℤ_2)` | sound |
| 4.2, hypothesis of the criterion on the image | closed subgroups of `ℤ_p^× ≅ μ × ℤ_p` | infinite closed `H`: `H ∩ (1 + 2pℤ_p)` is some `p^kℤ_p ≅ ℤ_p`, of finite index, hence open in `H`; otherwise `H` finite | sound |
| 4.2 against Wintenberger 2004, Prop. 2 (w2004 lines 249–258) | the source's two steps | ramified by the fixed field of `ker η`; then vanishing by Tate's Thm. 2, so `log u_n = 0`; README routes Tate through §2.8 | sound |
| Conventions, `Ĉ = C_K` of §2.1 (changed line 102) | `K/ℚ_p` finite | §2.1 at this head: constructs `PadicFieldCompletion`, identifies it with `PadicComplex` for finite `K/ℚ_p` | sound; N01 |
| Contract §1.2, `padicComplex_fixed_closure_eq` (context of the change) | `H = 1`; `H = G_{ℚ_p}`; `H = G_{K''} ∩ ker η` | `ℂ_p`; `ℚ_p`; closed in `G_{ℚ_p}` since `K''/ℚ_p` finite, fixed points the completed fixed field | sound |
| Contract §§2.1, 2.8 (changed line 711) | statement beside §2.8 item 3 | same hypotheses: continuous `η : G_K → 𝒪_K^×`, image finite or with open `ℤ_p`, `η(I_K)` infinite gives `H⁰ = 0` | sound |
| Kummer example (C01) | `d = 1`, `r_n = 1` | `i_n − i_{n−1} = p^{n−1}`, `b_n = p/(p − 1) + n − 1` | sound; C01 on the justification |
| 0.3 strict part (C03) | integrand of `ψ_{N/K}` | `A(v)B(v)`; `ψ_N(u) ≤ B(u)ψ_M(u)`; ratio for `N` at most ratio for `M` | sound; C03 on the note |
| 1.4 family `s(E)` (N02) | `E = K_0 ≠ K_1` | `i(L/K_0) = 0`, `r(K_0) = 0`, no integer `0 < s ≤ 0` | sound for `E ⊇ K_1`; N02 |

- Source locators checked against the text: Wintenberger 2004, Prop. 2 and its proof, 2.6–2.7 and Thm. 2 (w2004 lines 244–290). The seeded sample falls in changed text only at 4.2; the other sampled sections are untouched and were verified at the last full review.
- Cross-roadmap citations resolved (8 occurrences, 4 sections): PadicPeriodRings at this head §1.2 (`padicComplex_fixed_closure_eq`), §2.1 (`PadicFieldCompletion`), §2.8 (`tateSen_character`, and Tate 1967, §3.3, Thms. 1 and 2 as its source), and the range §§2.1–2.7 as the stated construction order of §2.8. At the merge base the same content stood under §1.2 and the unnumbered §2.
- Record: the README at the merge base and at this head have the same six layers and the same headings; no item, Check or declaration is removed. `Suggested.lean` is unchanged.
- Elaboration: `lake env lean` on `TauCetiRoadmap/FieldOfNorms/Suggested.lean` gives three `declaration uses sorry` warnings and nothing else. The one-tactic probe was not rerun: the file is identical to the one probed at the last full review.
- Dependency check: `depcheck: 51 roadmaps, 230 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all pass on this head. The files changed outside the folder are the pull request's other roadmap folders, each with its own review.
- Earlier review: it had no finding; its four small corrections and one format note lie in untouched text and stand as C01–C04 and N02.
- Pull request text: the title and description are about PadicPeriodRings and say that consumer citations are updated to the new sections; that is what this folder's change is.

Downstream use: not rerun (a review of a change; no statement, hypothesis or supplier interface changes).

Overlap check: read PadicPeriodRings (this head), LocalAnabelianGeometryPartII, FilteredLocalGaloisGroups; nothing shared: the completed field, Ax–Sen–Tate and Tate–Sen are owned by PadicPeriodRings and cited here in Scope, and this change moves no ownership.

Source independence: changed passages only: 6 passages compared with 1 source (Wintenberger 2004, Prop. 2) and with PadicPeriodRings §§2.1, 2.8, none shared (the changes are section numbers); largest share Wintenberger 1983, 32 of 51 locators; contents not compared, the diff adds, removes or reorders no layer.

Research link: The construction is Fontaine–Wintenberger's (Wintenberger 1983); Layer 4 is the full faithfulness of Wintenberger 2004, Thm. 2, which Abrashkin 2010, §7 uses for the local analogue of the Grothendieck conjecture; Layer 5 compares with the Fontaine–Wintenberger theorem for perfectoid fields. Rests on the README and on Wintenberger 2004 as read.

## Not verifiable

- Tate 1967, §3.3 Thm. 2: paywalled, recorded uncertified; used only through PadicPeriodRings §2.8, whose own citation of it agrees.
- Wintenberger 2004, Prop. 2: the displayed formulas of the statement are missing from the text layer; the conclusion was read from the proof (w2004 lines 252–258).
- Wintenberger 1983, 1.2.4: not reread for C03, which rests on the computation.

## Source issues

- none

## For the human reviewers

- **Scope / arrangement.** Unchanged since the last full review: Wintenberger 1983 carries 32 of 51 locators and Layers 0–3 and 5 run in the order of its §§1–4; this change touches no layer, so the arrangement was not compared again.
