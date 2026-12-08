# Review of FieldOfNorms (pull request #4656 at dbc05b1)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder has 0 changed lines since `30a5c54`, so this round re-resolved its PadicPeriodRings citations against the supplier as it is at this head (which changed) and read the pull request's title and description against the folder's 14-line change. Every citation still points to the section that states what is cited, and the description describes this folder's change correctly. No finding. Seven small corrections and one format note, none blocking: six corrections and the note are carried in untouched text, and one concerns a stale sentence of the description's validation list. Nothing new is left for a human to decide.

## C01 — Carried, untouched text: the Kummer worked example (README, Worked examples, line 574) identifies its elementary tower by the criterion that 0.5 says does not suffice

"The levels increase strictly, so by 0.5 this is the elementary tower." Section 0.5 states the converse with `b_n → ∞` and ends "Strictly increasing levels alone do not suffice" (line 203). The conclusion holds here by the missing value: `d = 1`, `r_n = 1`, `i_n = p^n/(p − 1)`, so `i_n − i_{n−1} = p^{n−1}` and `b_n = p/(p − 1) + (n − 1) → ∞`. Replace the sentence by "The levels increase strictly and `b_n = p/(p − 1) + n − 1 → ∞`, so by 0.5 `L/K` is APF and this is its elementary tower".

## C02 — Carried, untouched text: the summary (README, line 18) states the tilt comparison for every APF extension; Layer 5 proves it for strictly APF ones

The opening paragraph fixes `L/K` infinite APF and then says "The completed perfection of `X_K(L)` is the tilt of the completion of `L`". Layer 5 opens with "Let `L/K` be an infinite strictly APF extension" (line 476). Insert "for `L/K` strictly APF" in the summary sentence.

## C03 — Carried, untouched text: the proof note of 0.3 (README, line 162) names the integrand of `ψ_{M/K}` where the other index is the one whose monotonicity is used

"The strict part uses the monotonicity of `v ↦ (G_K^0 : (G_K^0 ∩ G_M)G_K(v))`." The integrand of `ψ_{N/K}` factors as `A(v)·B(v)` with `A(v) = (G_K^0 : G_M^0 G_K(v))`, the integrand of `ψ_{M/K}`, and `B(v) = (G_M^0 : (G_M^0 ∩ G_K(v))G_N^0)`. The comparison is `ψ_{N/K}(u) ≤ B(u)·ψ_{M/K}(u)`, from `B(v) ≤ B(u)` under the integral; monotonicity of `A` gives nothing here. Replace the function by `v ↦ (G_M^0 : (G_M^0 ∩ G_K(v))G_N^0)`.

## C04 — Carried, untouched text: the description of `X(i)` in 4.1 (README, line 384) leaves the base field of 2.1 unclear

"`X(i)` is `X_{K'}` of `i` (2.1), after the change of base `X_K(L) = X_{K_n}(L)` (1.6) for the layer `K_n` with `i(K_n) ⊆ K'`." Section 2.1 defines `X_K(τ)` for an embedding between two extensions of one base, and `L` is not an extension of `K'`; also `i(K_n) ⊆ K'` holds for every `n ≤ n_0`, so "the layer" is not determined. What is meant: with `F = i(K_{n_0}) = i(L) ∩ K'`, apply 2.1 over `F` and identify `X_F(L') = X_{K'}(L')` by 1.6; concretely `X(i)(α)_{K'_m} = i(α_{K_{m+n_0}})`, the formula of Wintenberger 2004, 2.7. Saying this in the item would let an implementer write the functor down.

## C05 — Carried, untouched text: the conventions (README, line 102) and the supplier contract (line 711) cite PadicPeriodRings §2.1 for the construction of `C_K`; at this head the construction is in its §1.1

"`Ĉ` is the completion `C_K` of `AlgebraicClosure K` of PadicPeriodRings §2.1 (`PadicFieldCompletion`)". At this head §2.1 opens "Use `PadicFieldCompletion` and the general action and fixed-point theorems of §§1.1–1.2" and states only the comparison with `ℂ_p`; "Construct `PadicFieldCompletion`, the valued completion `C_K` …" stands in §1.1, and the description's own migration table sends the completed algebraic closure to §1.1 with the comparison in §2.1. Write "the completion `C_K` … of PadicPeriodRings §1.1 (`PadicFieldCompletion`), identified in its §2.1 with Mathlib's `PadicComplex p` …", and in the contract "§§1.1, 2.1, 2.8". The identification itself is correctly placed in §2.1.

## C06 — Carried, untouched text: the conventions (README, line 102) give `Frac W(F̄_p)` as an instance, but that field is not a base field of this roadmap

"This includes finite extensions of `ℚ_p` and `Frac W(F̄_p)`". The sentence is true of the supplier's comparison, but here `K` is a nonarchimedean local field with finite residue field (Conventions, Base fields; Scope, line 657), so every `K` of characteristic `0` in this README is finite over `ℚ_p` and `Frac W(F̄_p)` never occurs as `K`. A reader may take the example as widening the base fields. Would read correctly as: "every `K` of characteristic `0` here is finite over `ℚ_p`, so such an embedding exists; the comparison of §2.1 itself needs no finiteness". The same parenthesis in the contract (line 712) describes the supplier and can stay.

## C07 — The description's validation list says "This repair changes two READMEs", which no longer describes the head

"This repair changes two READMEs", and the line before it compares supplier references "in the two READMEs edited in this repair". The head commit changes one file, `TauCetiRoadmap/PadicHodgeTheory/README.md` (6 lines); the two commits before it change the PadicHodgeTheory and PadicPeriodRings READMEs, and since `30a5c54` five READMEs and `TauCetiRoadmap/BreuilKisinModules/Suggested.lean` changed. A reader cannot tell which edits the validation covered. Name the files the last validation was run on, or say "the latest repairs change the READMEs of PadicHodgeTheory, PadicPeriodRings, BreuilKisinModules, DerivedDeRhamCohomology and SelmerIwasawaCohomology". For this folder the rest of the description is right: its change is the seven citation lines (old §2 to §§2.1, 2.8, with the comparison stated for a specified valued embedding), which "Consumer repairs" and the migration table cover.

## N01 — Carried, untouched text: in 1.4 (README, line 264) the family `s(E)` needs its index set

"Fix an increasing integer family `0 < s(E) ≤ r(E)`" is possible only for `E ⊇ K_1`: for `E = K_0 ≠ K_1`, `i(L/E) = 0` and `r(E) = 0`. The restriction stands on the next clause only; moving it to the family removes the doubt.

## Previous findings

- none to account for: the previous report (of `30a5c54`) had no finding (no R-numbered remark).
- Its C01–C06 and N01 — not repaired (the folder is unchanged): written again above under the same numbers.

## Verified sound

| Statement | Instances tried | Values computed | Result |
| --- | --- | --- | --- |
| 4.2, line 417: `Ĉ(η⁻¹)^{G_K} = 0` by PadicPeriodRings §2.8 as it is at this head | `η = χ_cyc`; `η` unramified with `η(Frob) = 1 + p` | §2.8 item 3: `χ_cyc(I_K)` open in `ℤ_p^×`, infinite, so `H⁰ = 0`. Unramified: `η(I_K) = 1`, `H⁰` one-dimensional, so the infinite-inertia step is needed | sound; §2.8 still states the criterion |
| 4.2, lines 412, 429: fixed fields by PadicPeriodRings §1.2 at this head | `H = G_{K''} ∩ ker η` closed; `H = 1`; `H = G_K` | §1.2: `C_K^H = closure(K̄^H)` for every closed `H ⊆ G_K`; gives `C_K`, `K`, and the completion of the fixed field respectively | sound; §1.2 *Needs* changed only (Ax–Sen estimate now its own target) |
| Conventions, line 102, and contract, lines 711–712: `C_K ≃ PadicComplex p` for a specified valued embedding (§2.1 at this head) | `K/ℚ_p` finite; `Frac W(F̄_p)`; `Frac W(𝔽_p(s)^perf)` | relative algebraic closure of `ι(K)` contains `ℚ̄_p`, dense, completion `ℂ_p`; third has residue field not algebraic over `𝔽_p`, no embedding | true; §2.1 text unchanged since `30a5c54`; pointer for the construction: C05 |

The rows of the previous reviews for untouched statements stand as in the previous review, of `30a5c54`.

- Cross-roadmap citations resolved at this head: PadicPeriodRings §1.1, §1.2, §2.1, §2.8 and the range §§2.1–2.8 (nine citing lines of the README); `padicComplex_fixed_closure_eq` and `tateSen_character` are declared in `TauCetiRoadmap/PadicPeriodRings/Suggested.lean`.
- Supplier drift since `30a5c54`: `TauCetiRoadmap/PadicPeriodRings/README.md` changed by 116 lines; in the cited sections only the *Needs* line of §1.2; §§2.2–2.3 gained statements; nothing cited here moved or lost its subject.
- Decision of the human reviewers on PadicPeriodRings numbering applied: each citation checked by subject under the new numbers, not against main's numbers.
- Library declarations opened: none needed; `TauCetiRoadmap/FieldOfNorms/Suggested.lean` is unchanged.
- Elaboration: `lake env lean` on `TauCetiRoadmap/FieldOfNorms/Suggested.lean` gives three `declaration uses sorry` warnings (lines 74, 95, 104) and nothing else. One-tactic probe not rerun: the file is identical to the one probed.
- Dependency check: `depcheck: 45 roadmaps, 156 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all pass on this head. Record check: folder against the merge base `e13c39f` is 7 lines replaced in the README, no heading, layer or Lean declaration removed or renamed.
- Pull request text: title and description read against the folder's change. Checked at the head: 8 layers and 42 numbered sections in PadicPeriodRings; migration rows "§1.1 → §1.1; comparison in §2.1" and "§2 → … character criterion §2.8" agree with this folder's new citations; the `ℂ_p` comparison paragraph agrees with README line 102. One stale sentence: C07.

Seeded sample: no sampled target lies in a changed passage (there is none); the samples stand as verified in the earlier full review.

Downstream use: not rerun (incremental; no statement, hypothesis or supplier interface of this roadmap changes).

Overlap check: read PadicPeriodRings (this head), LocalAnabelianGeometryPartII, FilteredLocalGaloisGroups; nothing shared: the completed field, its comparison with `ℂ_p`, Ax–Sen–Tate and Tate–Sen are owned by PadicPeriodRings and cited here in Scope.

Source independence: changed passages only: 0 passages compared (the folder has no changed passage since `30a5c54`); largest share Wintenberger 1983, 32 of 51 locators; contents not compared, no layer added, removed or reordered.

Research link: The construction is Fontaine–Wintenberger's (Wintenberger 1983); Layer 4 is the full faithfulness of Wintenberger 2004, Thm. 2, which Abrashkin 2010, §7 uses for the local analogue of the Grothendieck conjecture; Layer 5 compares with the Fontaine–Wintenberger theorem for perfectoid fields. Rests on the README and on Wintenberger 2004 as read.

## Not verifiable

- Tate 1967, §3.3 Thm. 2: paywalled, recorded uncertified; used only through PadicPeriodRings §2.8, whose own citation of it agrees.

## Source issues

- none

## For the human reviewers

- **Scope / arrangement.** Unchanged since the last full review: Wintenberger 1983 carries 32 of 51 locators and Layers 0–3 and 5 run in the order of its §§1–4; no layer changed, so the arrangement was not compared again.
- **Decision applied.** The decision of 2026-12-08 on PadicPeriodRings' new numbering was applied: this folder's citations were checked by subject under the new numbers; the head does nothing beyond it in this folder.
