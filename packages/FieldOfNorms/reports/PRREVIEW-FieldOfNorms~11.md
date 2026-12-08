# Review of FieldOfNorms (pull request #4656 at 30a5c54)

**Verdict:** accepted

**Summary.** An incremental re-review of the 4 lines changed since `18b4017`. The two edits restate, in the conventions and in the supplier contract, when the completed field `C_K` of PadicPeriodRings is identified with Mathlib's `PadicComplex p`: for every specified valued embedding `K→ℂ_p`, as PadicPeriodRings §2.1 now has it at this head; the statement was recomputed and is true, and it repairs the previous report's C05. No finding. Six small corrections and one format note remain, none blocking: four corrections and the note are carried in untouched text, and two concern the changed sentences (the construction of `C_K` now sits in PadicPeriodRings §1.1, and `Frac W(F̄_p)` is not a base field of this roadmap). Nothing new is left for a human to decide.

## C01 — Carried, untouched text: the Kummer worked example (README, Worked examples, line 574) identifies its elementary tower by the criterion that 0.5 says does not suffice

"The levels increase strictly, so by 0.5 this is the elementary tower." Section 0.5 states the converse with `b_n → ∞` and ends "Strictly increasing levels alone do not suffice" (line 203). The conclusion holds here by the missing value: `d = 1`, `r_n = 1`, `i_n = p^n/(p − 1)`, so `i_n − i_{n−1} = p^{n−1}` and `b_n = p/(p − 1) + (n − 1) → ∞`. Replace the sentence by "The levels increase strictly and `b_n = p/(p − 1) + n − 1 → ∞`, so by 0.5 `L/K` is APF and this is its elementary tower".

## C02 — Carried, untouched text: the summary (README, line 18) states the tilt comparison for every APF extension; Layer 5 proves it for strictly APF ones

The opening paragraph fixes `L/K` infinite APF and then says "The completed perfection of `X_K(L)` is the tilt of the completion of `L`". Layer 5 opens with "Let `L/K` be an infinite strictly APF extension" (line 476). Insert "for `L/K` strictly APF" in the summary sentence.

## C03 — Carried, untouched text: the proof note of 0.3 (README, line 162) names the integrand of `ψ_{M/K}` where the other index is the one whose monotonicity is used

"The strict part uses the monotonicity of `v ↦ (G_K^0 : (G_K^0 ∩ G_M)G_K(v))`." The integrand of `ψ_{N/K}` factors as `A(v)·B(v)` with `A(v) = (G_K^0 : G_M^0 G_K(v))`, the integrand of `ψ_{M/K}`, and `B(v) = (G_M^0 : (G_M^0 ∩ G_K(v))G_N^0)`. The comparison is `ψ_{N/K}(u) ≤ B(u)·ψ_{M/K}(u)`, from `B(v) ≤ B(u)` under the integral; monotonicity of `A` gives nothing here. Replace the function by `v ↦ (G_M^0 : (G_M^0 ∩ G_K(v))G_N^0)`.

## C04 — Carried, untouched text: the description of `X(i)` in 4.1 (README, line 384) leaves the base field of 2.1 unclear

"`X(i)` is `X_{K'}` of `i` (2.1), after the change of base `X_K(L) = X_{K_n}(L)` (1.6) for the layer `K_n` with `i(K_n) ⊆ K'`." Section 2.1 defines `X_K(τ)` for an embedding between two extensions of one base, and `L` is not an extension of `K'`; also `i(K_n) ⊆ K'` holds for every `n ≤ n_0`, so "the layer" is not determined. What is meant: with `F = i(K_{n_0}) = i(L) ∩ K'`, apply 2.1 over `F` and identify `X_F(L') = X_{K'}(L')` by 1.6; concretely `X(i)(α)_{K'_m} = i(α_{K_{m+n_0}})`, the formula of Wintenberger 2004, 2.7. Saying this in the item would let an implementer write the functor down.

## C05 — The conventions (README, line 102) and the supplier contract (line 711) cite PadicPeriodRings §2.1 for the construction of `C_K`; at this head the construction is in its §1.1

"`Ĉ` is the completion `C_K` of `AlgebraicClosure K` of PadicPeriodRings §2.1 (`PadicFieldCompletion`)". A reader who opens §2.1 at this head finds "Use `PadicFieldCompletion` and the general action and fixed-point theorems of §§1.1–1.2" and then only the comparison with `ℂ_p`; the sentence "Construct `PadicFieldCompletion`, the valued completion `C_K` …" now stands in §1.1 (this pull request moved it there together with the general Ax–Sen–Tate theorem of §1.2). Write "the completion `C_K` … of PadicPeriodRings §1.1 (`PadicFieldCompletion`), identified in its §2.1 with Mathlib's `PadicComplex p` …", and in the contract "§§1.1, 2.1, 2.8". The identification itself is correctly placed in §2.1.

## C06 — The new sentence of the conventions (README, line 102) gives `Frac W(F̄_p)` as an instance, but that field is not a base field of this roadmap

"For `K` of characteristic `0`, `Ĉ` is … identified … whenever a valued embedding `K→ℂ_p` is specified. This includes finite extensions of `ℚ_p` and `Frac W(F̄_p)`". The sentence is true of the supplier's comparison, but here `K` is a nonarchimedean local field with finite residue field (Conventions, Base fields), and Scope says "Every base field here is a nonarchimedean local field" (line 657); so every `K` of characteristic `0` in this README is finite over `ℚ_p`, has a valued embedding, and `Frac W(F̄_p)` never occurs as `K`. A reader may take the example as widening the base fields. Would read correctly as: "every `K` of characteristic `0` here is finite over `ℚ_p`, so such an embedding exists; the comparison of §2.1 itself needs no finiteness". The same parenthesis in the contract (line 712) describes the supplier and can stay.

## N01 — Carried, untouched text: in 1.4 (README, line 264) the family `s(E)` needs its index set

"Fix an increasing integer family `0 < s(E) ≤ r(E)`" is possible only for `E ⊇ K_1`: for `E = K_0 ≠ K_1`, `i(L/E) = 0` and `r(E) = 0`. The restriction stands on the next clause only; moving it to the family removes the doubt.

## Previous findings

- none to account for: the previous report (of `18b4017`) had no finding (no R-numbered remark).
- Its C05 (identification with `PadicComplex p` stated beyond what §2.1 then gave) — repaired: "identified there with Mathlib's `PadicComplex p` whenever a valued embedding `K→ℂ_p` is specified", which is what §2.1 states at this head; the repair leaves C05 and C06 above.
- Its C01–C04 and N01 — not repaired (text untouched): written again above under the same numbers.

## Verified sound

| Statement | Instances tried | Values computed | Result |
| --- | --- | --- | --- |
| Conventions, line 102: `C_K ≃ PadicComplex p` for a specified valued embedding `ι : K→ℂ_p` | `K/ℚ_p` finite; `K = Frac W(F̄_p)`; `K = Frac W(𝔽_p(s)^perf)` | relative algebraic closure `L` of `ι(K)` in `ℂ_p` is algebraically closed, contains `ℚ̄_p`, dense; `K` complete so the valuation on `L` is the unique extension; completion of `L` is `ℂ_p`. Third: residue fields `𝔽_p(s)^perf` vs `F̄_p`, no embedding, hypothesis fails as stated | true; agrees with PadicPeriodRings §2.1 and its three Checks |
| Same sentence against this roadmap's base fields | `K` char `0`, `IsNonarchimedeanLocalField` | residue field finite, so `[K:ℚ_p] = e·f < ∞`; embedding always exists; `Frac W(F̄_p)` has infinite residue field, excluded by Scope line 656 | true, example outside scope: C06 |
| Supplier contract, lines 711–712 (changed) | PadicPeriodRings §§1.1, 2.1, 2.8 at this head | construction of `PadicFieldCompletion` in §1.1; comparison for any valued embedding in §2.1; character criterion item 3 and `tateSen_character` in §2.8 | identification and §2.8 resolve; construction pointer: C05 |
| 4.2 (cites the changed contract): `Ĉ(η⁻¹)^{G_K} = 0` via §2.8, and fixed fields via §1.2 | `η = χ_cyc`; `η` unramified with `η(Frob) = 1 + p` | §2.8 item 3 unchanged in content: infinite `η(I_K)` gives `H⁰ = 0`; unramified `η`: invariants one-dimensional, so the infinite-inertia step is needed; §1.2 now states `C_K^H = closure(K̄^H)` for every closed `H ⊆ G_K`, covering `H = G_{K''} ∩ ker η` | sound |

The rows of the previous review for untouched statements stand as in the previous review, of `18b4017`.

- Cross-roadmap citations resolved at this head: PadicPeriodRings §1.1 (construction of `PadicFieldCompletion`), §1.2 (general Ax–Sen–Tate; `padicComplex_fixed_closure_eq` in its `Suggested.lean` is the `ℚ_p` closed-subgroup form, as the contract says), §2.1 (comparison with `PadicComplex p`), §2.8 (`tateSen_character`, infinite-image branch).
- Supplier drift since `18b4017`: PadicPeriodRings README changed by 158 lines and its `Suggested.lean` by 12 (comments); Layer 1 now general-base, construction of `C_K` moved from §2.1 to §1.1, §2.1 comparison widened from finite `K/ℚ_p` to any valued embedding. Section ids §§1.2, 2.1–2.8 keep their subjects.
- Library declarations opened: none needed; `TauCetiRoadmap/FieldOfNorms/Suggested.lean` is unchanged since `18b4017`.
- Elaboration: `lake env lean` on `TauCetiRoadmap/FieldOfNorms/Suggested.lean` gives three `declaration uses sorry` warnings (lines 74, 95, 104) and nothing else. One-tactic probe not rerun: the file is identical to the one probed.
- Dependency check: `depcheck: 45 roadmaps, 194 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all pass on this head. The diff against the base outside the pull request's own roadmap folders is empty.
- Seeded sample: no sampled target lies in the changed passages (conventions and supplier contract); the samples stand as verified in the earlier full review. 4.2, which rests on the changed contract, was recomputed (table).
- Pull request text: the title and description concern PadicPeriodRings; they state the `ℂ_p` comparison for a specified valued embedding with both examples and that consumer citations are updated, which is this folder's change. Nothing to correct for this folder.

Downstream use: not rerun (incremental; no statement, hypothesis or supplier interface of this roadmap changes).

Overlap check: read PadicPeriodRings (this head), LocalAnabelianGeometryPartII, FilteredLocalGaloisGroups; nothing shared: the completed field, its comparison with `ℂ_p`, Ax–Sen–Tate and Tate–Sen are owned by PadicPeriodRings and cited here in Scope, and this change moves no ownership.

Source independence: changed passages only: 2 passages compared with PadicPeriodRings §§1.1, 2.1 (no published source is cited in them), none shared beyond the example names; largest share Wintenberger 1983, 32 of 51 locators; contents not compared, the diff adds, removes or reorders no layer.

Research link: The construction is Fontaine–Wintenberger's (Wintenberger 1983); Layer 4 is the full faithfulness of Wintenberger 2004, Thm. 2, which Abrashkin 2010, §7 uses for the local analogue of the Grothendieck conjecture; Layer 5 compares with the Fontaine–Wintenberger theorem for perfectoid fields. Rests on the README and on Wintenberger 2004 as read.

## Not verifiable

- Tate 1967, §3.3 Thm. 2: paywalled, recorded uncertified; used only through PadicPeriodRings §2.8, whose own citation of it agrees.

## Source issues

- none

## For the human reviewers

- **Scope / arrangement.** Unchanged since the last full review: Wintenberger 1983 carries 32 of 51 locators and Layers 0–3 and 5 run in the order of its §§1–4; this change touches no layer, so the arrangement was not compared again.
