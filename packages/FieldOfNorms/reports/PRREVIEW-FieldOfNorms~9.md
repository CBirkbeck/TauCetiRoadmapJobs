# Review of FieldOfNorms (pull request #4656 at 18b4017)

**Verdict:** accepted

**Summary.** An incremental re-review of the 4 lines changed since `a7a9df2`. The two edits narrow two citations of PadicPeriodRings from the range §§2.1–2.8 to the section that holds the named object (§2.1 for the completed field, §2.8 for the character criterion); both were resolved against that roadmap at this head, and the vanishing step of 4.2 that rests on §2.8 was recomputed. No finding. Five small corrections and one format note remain, none blocking: four corrections and the note are carried from the previous report in text this change does not touch, and one concerns the sentence around the changed citation in the conventions. Nothing new is left for a human to decide.

## C01 — Carried, untouched text: the Kummer worked example (README, Worked examples, line 574) identifies its elementary tower by the criterion that 0.5 says does not suffice

"The levels increase strictly, so by 0.5 this is the elementary tower." Section 0.5 states the converse with `b_n → ∞` and ends "Strictly increasing levels alone do not suffice" (line 203). The conclusion holds here by the missing value: `d = 1`, `r_n = 1`, `i_n = p^n/(p − 1)`, so `i_n − i_{n−1} = p^{n−1}` and `b_n = p/(p − 1) + (n − 1) → ∞`. Replace the sentence by "The levels increase strictly and `b_n = p/(p − 1) + n − 1 → ∞`, so by 0.5 `L/K` is APF and this is its elementary tower".

## C02 — Carried, untouched text: the summary (README, line 18) states the tilt comparison for every APF extension; Layer 5 proves it for strictly APF ones

The opening paragraph fixes `L/K` infinite APF and then says "The completed perfection of `X_K(L)` is the tilt of the completion of `L`". Layer 5 opens with "Let `L/K` be an infinite strictly APF extension" (line 476). Insert "for `L/K` strictly APF" in the summary sentence.

## C03 — Carried, untouched text: the proof note of 0.3 (README, line 162) names the integrand of `ψ_{M/K}` where the other index is the one whose monotonicity is used

"The strict part uses the monotonicity of `v ↦ (G_K^0 : (G_K^0 ∩ G_M)G_K(v))`." The integrand of `ψ_{N/K}` factors as `A(v)·B(v)` with `A(v) = (G_K^0 : G_M^0 G_K(v))`, the integrand of `ψ_{M/K}`, and `B(v) = (G_M^0 : (G_M^0 ∩ G_K(v))G_N^0)`. The comparison is `ψ_{N/K}(u) ≤ B(u)·ψ_{M/K}(u)`, from `B(v) ≤ B(u)` under the integral; monotonicity of `A` gives nothing here. Replace the function by `v ↦ (G_M^0 : (G_M^0 ∩ G_K(v))G_N^0)`.

## C04 — Carried, untouched text: the description of `X(i)` in 4.1 (README, line 384) leaves the base field of 2.1 unclear

"`X(i)` is `X_{K'}` of `i` (2.1), after the change of base `X_K(L) = X_{K_n}(L)` (1.6) for the layer `K_n` with `i(K_n) ⊆ K'`." Section 2.1 defines `X_K(τ)` for an embedding between two extensions of one base, and `L` is not an extension of `K'`; also `i(K_n) ⊆ K'` holds for every `n ≤ n_0`, so "the layer" is not determined. What is meant: with `F = i(K_{n_0}) = i(L) ∩ K'`, apply 2.1 over `F` and identify `X_F(L') = X_{K'}(L')` by 1.6; concretely `X(i)(α)_{K'_m} = i(α_{K_{m+n_0}})`, the formula of Wintenberger 2004, 2.7. Saying this in the item would let an implementer write the functor down.

## C05 — The conventions (README, line 102) say that `Ĉ` is identified with `PadicComplex p` "for `K` of characteristic `0`"; PadicPeriodRings §2.1 identifies it only for finite `K/ℚ_p`

"For `K` of characteristic `0`, `Ĉ` is the completion `C_K` … of PadicPeriodRings §2.1 (`PadicFieldCompletion`), identified there with Mathlib's `PadicComplex p`." Now that the citation points at §2.1 alone, a reader who follows it finds the identification stated "for finite `K/ℚ_p`" only, and it cannot hold more widely: for `K = W(k)[1/p]` with `k` the perfect closure of `𝔽_p(t)`, the residue field of `C_K` is transcendental over `𝔽_p`, that of `ℂ_p` is `𝔽̄_p`. The supplier contract of this README (line 711) already has the restriction. Write "identified there, for `K/ℚ_p` finite, with Mathlib's `PadicComplex p`". No stated result uses the wider reading: 4.2 applies §2.8 on `C_K` itself.

## N01 — Carried, untouched text: in 1.4 (README, line 264) the family `s(E)` needs its index set

"Fix an increasing integer family `0 < s(E) ≤ r(E)`" is possible only for `E ⊇ K_1`: for `E = K_0 ≠ K_1`, `i(L/E) = 0` and `r(E) = 0`. The restriction stands on the next clause only; moving it to the family removes the doubt.

## Previous findings

- none to account for: the previous report (of `a7a9df2`) had no finding (no R-numbered remark).
- Its format note N01 (the range §§2.1–2.8 at lines 102 and 417) — repaired: "PadicPeriodRings §2.1 (`PadicFieldCompletion`)" and "of PadicPeriodRings §2.8, `tateSen_character`".
- Its C01–C04 and N02 — not repaired (text untouched): written again above as C01–C04 and N01.

## Verified sound

| Statement | Instances tried | Values computed | Result |
| --- | --- | --- | --- |
| Conventions, `Ĉ = C_K` of PadicPeriodRings §2.1 (changed line 102) | `K/ℚ_p` finite; `K = W(k)[1/p]`, `k` perfect closure of `𝔽_p(t)` | §2.1 at this head constructs `PadicFieldCompletion` for general `K`; identifies with `PadicComplex` for finite `K/ℚ_p` only; second instance: residue fields differ | citation resolves; C05 on the clause |
| 4.2, `Ĉ(η⁻¹)^{G_K} = 0` by PadicPeriodRings §2.8, `tateSen_character` (changed line 417) | `η = χ_cyc`; `η` unramified, `η(Frob) = 1 + p`; `p = 2` | `C(−1)^{G_K} = 0`, agrees with item 1; unramified: `η(I_K) = 1`, invariants one-dimensional, so the infinite-inertia step is needed; `ℤ_2^× = ±1 × (1 + 4ℤ_2)` | sound |
| 4.2, image hypothesis of §2.8 item 3 | closed subgroups `H` of `ℤ_p^× ≅ μ × ℤ_p` | infinite closed `H`: `H ∩ (1 + 2pℤ_p) = ` some `p^k ℤ_p`-image, open in `H`; else `H` finite | sound |
| §2.8 statement beside its Lean form in PadicPeriodRings `Suggested.lean` | infinite branch of `tateSen_character` | hypothesis: range finite or open subgroup `≃ ℤ_p`; conclusion `∀ x` invariant `→ x = 0`: the `H⁰` part cited | sound |

The rows of the previous review for untouched statements stand as in the previous review, of `a7a9df2`.

- Cross-roadmap citations resolved at this head: PadicPeriodRings §2.1 (heading "The general completed field and Ax–Sen–Tate", holds `PadicFieldCompletion`), §2.8 (heading "Tate–Sen cohomology and the character criterion", item 3 and `tateSen_character`), §1.2 (`padicComplex_fixed_closure_eq`); the remaining ranges §§1.2, 2.1–2.8 (Scope, Dependencies, References) and the contract §§2.1, 2.8 are unchanged and consistent.
- Supplier drift since `a7a9df2`: PadicPeriodRings changed in §§4.1–5.2 and one comment of its `Suggested.lean` (ideal-based period rings); §§1.2, 2.1, 2.8 and the three cited declarations are unchanged.
- Library declarations opened: none needed; `Suggested.lean` of this folder is unchanged.
- Elaboration: `lake env lean` on `TauCetiRoadmap/FieldOfNorms/Suggested.lean` gives three `declaration uses sorry` warnings (lines 74, 95, 104) and nothing else. One-tactic probe not rerun: the file is identical to the one probed.
- Dependency check: `depcheck: 53 roadmaps, 236 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all pass on this head. Files changed outside the folder since `a7a9df2` all lie in the pull request's other roadmap folders, each with its own review.
- Seeded sample: of the sampled targets only 4.2 falls in changed text; its source step (Wintenberger 2004, Prop. 2) is unchanged and was verified in the previous review; the others are untouched.
- Pull request text: the title and description concern PadicPeriodRings and say the affected consumer citations are updated; this folder's change is exactly that. Nothing to correct for this folder.

Downstream use: not rerun (incremental; no statement, hypothesis or supplier interface changes).

Overlap check: read PadicPeriodRings (this head), LocalAnabelianGeometryPartII, FilteredLocalGaloisGroups; nothing shared: the completed field, Ax–Sen–Tate and Tate–Sen are owned by PadicPeriodRings and cited here in Scope, and this change moves no ownership.

Source independence: changed passages only: 2 passages compared with PadicPeriodRings §§2.1, 2.8 and 1 source (Wintenberger 2004, Prop. 2), none shared (the changes are section numbers); largest share Wintenberger 1983, 32 of 51 locators; contents not compared, the diff adds, removes or reorders no layer.

Research link: The construction is Fontaine–Wintenberger's (Wintenberger 1983); Layer 4 is the full faithfulness of Wintenberger 2004, Thm. 2, which Abrashkin 2010, §7 uses for the local analogue of the Grothendieck conjecture; Layer 5 compares with the Fontaine–Wintenberger theorem for perfectoid fields. Rests on the README and on Wintenberger 2004 as read.

## Not verifiable

- Tate 1967, §3.3 Thm. 2: paywalled, recorded uncertified; used only through PadicPeriodRings §2.8, whose own citation of it agrees.

## Source issues

- none

## For the human reviewers

- **Scope / arrangement.** Unchanged since the last full review: Wintenberger 1983 carries 32 of 51 locators and Layers 0–3 and 5 run in the order of its §§1–4; this change touches no layer, so the arrangement was not compared again.
