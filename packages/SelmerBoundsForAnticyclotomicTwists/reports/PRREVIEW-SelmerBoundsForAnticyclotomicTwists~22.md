# Review of SelmerBoundsForAnticyclotomicTwists (pull request #3533 at c7633b6)
Folder: `TauCetiRoadmap/ShortGRH/SelmerBoundsForAnticyclotomicTwists/`
**Verdict:** accepted

**Summary.** An incremental re-review of the 39 lines changed since `0310cfa`, with the pull request's title and description read against this head. Accepted: there is no finding. The change renames the modules to "Breuil–Kisin modules" and replaces the disclaimer by two sentences on how `𝒩(L)` and `N(L)` are related to the supplier's §§5.6 and 5.8; I checked both sentences against the supplier at this head and they hold. There is no small correction and there are two format notes, both carried over and neither blocking. Two facts are left for the human reviewers: the identification on which the new name rests is a statement of the supplier that the formal proof does not contain, and the description calls the pull request a draft.

## N01 — The overview writes `W(ℂ_p^♭)` where the overview's prime is `ℓ`

In the overview (`README.md`, line 31) the gloss uses `ℂ_p`, while every other sentence of the overview speaks of the prime `ℓ`; `p` is introduced only in the Conventions, and `p = ℓ` is said in Layer 6. Writing `W(ℂ_ℓ^♭)` there, or adding "(with `p = ℓ`)", would keep the overview readable cold. Carried from the previous review; the sentence was rewritten and kept the symbol.

## N02 — Untouched text: the *Origin* lines of 4.4 and 6.1 cite Bloch and Kato (1990) without a locator

In `README.md`, 4.4 and 6.1. Carried from the previous review; the section or page each draws on would let a reader find it. For a separate pull request.

## Previous findings

The previous review had no finding (no R01); its other remarks are accounted for here.

- N01 — not repaired: overview, "Both are submodules of `W(ℂ_p^♭) ⊗ L`"; the overview's prime is still `ℓ`. N01 above.
- N02 — not repaired: 4.4 and 6.1 still cite "Bloch and Kato (1990)" with no section or page; untouched text, N02 above.
- The previous naming question for the human reviewers is settled by the change: "quasi-Kisin" occurs 0 times in the folder at this head, and the two references it needed (Moon; Du, Liu, Moon and Shimizu) are cited nowhere else and were removed with it.

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| Overview and 3.3a: "§5.8 there characterises [`N(L)`] as the elements of its `A_inf`-span on which every form takes values in `𝒦₀`" | supplier §5.6 (`N(L) = M(L)^𝒦`), §5.8 first statement and (c) | `M(L)^𝒦 = {x ∈ M(L) : λ(x) ∈ 𝒦_0 ∀λ}`; (c): `M(L) = A_inf·N(L)`; hence `N(L) = (A_inf·N(L))^𝒦` | true |
| 3.3a: "`𝒩(L)` is obtained from the Breuil–Kisin module … by the localisation … which allows products of elements `φ^a(E)`" | `x ∈ 𝒩(L)`, `r = Π φ^{a_i}(E) ∈ S`; both inclusions | `x ∈ 𝒩(L)` ⇒ `rx ∈ M(L)`, `μ(rx) = rμ(x) ∈ 𝒦₀` ⇒ `rx ∈ N(L)`; `rx ∈ N(L)` ⇒ `μ(x) = r⁻¹μ(rx) ∈ 𝒦₀` (a field, `r ≠ 0`) | `𝒩(L) = ⋃_r r⁻¹N(L)`: true |
| Overview: "Both are submodules of `W(ℂ_p^♭) ⊗ L`" | supplier §5.6 ambient module; 3.3a `M(L) = 𝕎 ⊗ L` | `N(L) ⊆ M(L) ⊆ W(C♭) ⊗ L`; `𝒩(L) ⊆ 𝒩_A(L) ⊆ 𝕎 ⊗ L`; `E` is a unit of `W(C♭)` (not divisible by `p`) | true |
| 3.3a: `𝒩(L)` "consists, like the Breuil–Kisin module of … §5.6, of elements on which every form takes values in … `𝒦₀`"; it is `…JumpLattice.kisinLoc` | [ShortProof] `Lib/PadicHodge/Kisin/Modules.lean` at the cited commit | `kisinLoc := valueFieldPoints kisinLocAinf`; `kisinModule := valueFieldPoints kisinAinf`; `valueFieldPoints Q = {x ∈ Q : μ x ∈ valueField 0}` | name and description right |
| 3.3 *Needs* (label only changed): §§2.3, 5.6, 5.7, 5.8, 5.9; clause (3) `E^a·φ` maps `N(L)` into itself | supplier headings at this head; §5.8 (h) | all five sections present; (h) first inclusion `E^a φ(N(L)) ⊆ N(L)`, the second inclusion is new and is not used here | citation resolves; paraphrase still true |
| 3.7 *Needs* (label only changed): §5.9 membership criterion | supplier §5.9 (b), second sentence | `x ∈ N(L)` iff `τ^N x ∈ A_inf ⊗ L` and `E^n λ(x)` in the image of `S_B` for crystalline `λ` | agrees |
| Supplier order | dependency check | `depcheck: 22 roadmaps, 101 edges, 0 problem(s)` | no UPWARD, no CYCLE |

The rows of the previous review for untouched statements stand as in that review, of `0310cfa`.

- Source locators checked against the text: 1 ([ShortProof] `New.Lift.KummerChart.JumpLattice.kisinLoc`, read in the repository at the cited commit). Of the seeded sample, 3.3a and the *Needs* line of 3.3 meet the changed passages and were checked as in the table; the other sampled targets are untouched.
- Library declarations opened: none (the diff touches no Lean; `Suggested.lean` declares nothing, so there is no `#check` comparison and no one-tactic probe).
- Cross-roadmap citations resolved at this head: CrystallineRepresentationsAndKisinModules §§2.3, 5.6, 5.7, 5.8, 5.9, Layer 7, and 7.6 (d) as the description uses it.
- Elaboration of `Suggested.lean` with `lake env lean`: no output, exit 0. The worker's automatic checks all passed.
- Record against main: 0 headings removed or added, 0 layers removed or retitled, 0 Lean declarations changed; the folder differs from main by 31 lines, all in the passages above.
- Changes of the pull request outside its three ShortGRH locations (this folder, CrystallineRepresentationsAndKisinModules, the family index): none. The family index changes two lines, the supplier's title and "Breuil–Kisin modules over Kummer charts and frames", both as at this head.
- Title and description read against this head: the sentence on this folder ("follow the name … with a pointer to 5.6 and the value-field description worded as the characterisation of 5.8") holds; against main no reference, heading or supplier of this folder is added or dropped; no small correction.
- Overlap check: read CongruencesOfTwistedThetaLifts, CrystallineRepresentationsAndKisinModules, IdelicReciprocityCountsAndCyclotomicClassGroups; `N(L)` is owned by CrystallineRepresentationsAndKisinModules §5.6 and cited here, `𝒩(L)` is owned here (3.3a); nothing else shared.

Source independence: changed passages only: 3 passages (the overview gloss, the two sentences of 3.3a) compared with 1 source ([ShortProof], `Lib/PadicHodge/Kisin/Modules.lean`, which is code), none shared; largest share [ShortProof], as in the previous review; no layer added, removed or reordered, so contents not compared.

Research link: Layers 2–5 bound twisted Selmer groups for the congruence argument of CongruencesOfTwistedThetaLifts; Layer 6 restates them for Bloch–Kato Selmer groups (Bloch–Kato 1990). Rests on the README's overview and references.

## Not verifiable

- That `N(L)` is a Breuil–Kisin module in the literature's sense (the supplier's first statement of §5.8 and 7.6 (d)): it belongs to CrystallineRepresentationsAndKisinModules and has its own review; this folder cites it and was checked only for agreeing with it.
- Bloch–Kato (1990), cited without a locator in 4.4 and 6.1: not opened.
- The seeded-sample targets other than 3.3 and 3.3a (1.1, 1.2, 1.4, 2.5, 2.6, 3.6, 3.7 apart from its *Needs* label, 4.5, 4.8, 5.4, 6.1, 6.2, 6.3): untouched text, not re-checked in this incremental re-review.

## Source issues

- none

## For the human reviewers

- Naming: this folder now calls `N(L)` a Breuil–Kisin module on the strength of the supplier's first statement of §5.8, which, as that section says, the formal proof does not contain.
- Status: the description says the pull request "is a draft for the experts to read; it is not ready to merge".
- Scope: 45 lines of `README.md` carry locators into [ShortProof], an unrefereed Lean repository at a pinned commit; most *Origin* lines read "particular to this proof".
- Not tested: [ShortProof] has the largest share of the locators; three of its files have been read over the reviews, and wording and arrangement were not compared with the rest.
