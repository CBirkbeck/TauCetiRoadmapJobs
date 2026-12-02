# Review of IdelicReciprocityCountsAndCyclotomicClassGroups (pull request #3415 at 3f99e9e)
Folder: `TauCetiRoadmap/ShortGRH/IdelicReciprocityCountsAndCyclotomicClassGroups/`
**Verdict:** accepted

**Summary.** An incremental re-review of the 15 lines changed since `14d8d67`: the introduction of Layer 5 and item (2) of 5.1, which now take the crystalline predicate from PadicPeriodRings §4.3 through CrystallineRepresentationsAndKisinModules §3.1 and §7.2 (g). Both passages arrive with the merge of main and are main's text word for word; the argument that a lattice in a class is potentially crystalline is correct whenever the image of `Γ` in `G_{ℚ_p}` is open. Accepted, with no finding, one small correction (that openness is not said in 5.1) and two format notes; the scope of the family's main source and the folder names are left to the human reviewers.

## C01 — In 5.1 (2), "A lattice in a class is potentially crystalline" is justified by a criterion stated only for groups with open image in `G_{ℚ_p}`, while 5.1 lets `Γ` be any group with a homomorphism to `G_{ℚ_p}`

A reader who takes 5.1 at its stated generality cannot tell what "potentially crystalline" means for a `Γ` whose image is not open, and the justification given does not cover that case. The setting of 5.1 (line 989) is "`Γ` a group with a homomorphism to `G_{ℚ_p}`", and 5.1 (b) adds "when the image of `Γ` in `G_{ℚ_p}` is open" as a separate hypothesis, so openness is not standing. The new sentences (lines 998–1002) apply CrystallineRepresentationsAndKisinModules §7.2 (g) "over `L`". That criterion is for a group over `G_p`, which the Conventions of that roadmap (line 61) define with open image and `K_Γ` finite over `ℚ_p`, and the predicate itself, PadicPeriodRings §4.2–4.3, is formed for a group mapping onto `G_K`. For the trivial group (image `{1}`) every element of `B_max ⊗ Y` is fixed, so `Y` is admissible along every filter and lies in the class `(F, ∅, ∅)`, but its fixed field is `ℚ̄_p` and neither supplier defines the comparison predicate there. With open image the argument is complete: finitely many periods, one `G_L`, `O`-multiples, then §7.2 (g) for the inverse image of `G_L`.

The smallest change: "When the image of `Γ` in `G_{ℚ_p}` is open, a lattice in a class is potentially crystalline: …". The sentence is main's and is not part of this pull request's own change; it could equally be corrected there.

## N01 — Untouched text: README, 3.1 (line 648) and the table of symbols (line 124) use the letter `A` for unrelated objects

`A_v` is a place of `Ω` above `v` in 3.1 and the group of allowed local cocycles in the table of symbols and the overview (line 29), and `A`, `A′` are images of `H¹_f` in Layer 11. Another letter for the groups would remove the clash.

## N02 — The *Needs:* line of 5.1 (line 1030) lists §§3.1–3.7 of CrystallineRepresentationsAndKisinModules but not §7.2, which item (2) now applies

Adding "§7.2 (g) (the comparison criterion)" would let an implementer find the input of the new argument from the dependency line. PadicPeriodRings §4.3, named in the introduction of Layer 5, is reached through §3.1 of that roadmap and needs no line of its own.

## Previous findings

- N01 — not repaired: the letter `A` still names a place of `Ω` (3.1) and a group of local cocycles (table of symbols); written again above as N01. The previous report had no finding and no small correction.

## Verified sound

| Statement | Instance | Values computed | Result |
|---|---|---|---|
| 5.1 (2), new argument: in a class ⇒ potentially crystalline | `Γ = G_{ℚ_p}`, `O = ℤ_p`, `Y = ℤ_p(1)` | one period `t⁻¹ ⊗ e`, fixed by all `g` (`g(t) = χ(g)t`); spans; `L = ℚ_p`; `D_cris` of dimension 1 = `dim V` | true |
| same | `O = ℤ_p × ℤ_p`, `Y = O`, action `(χ, 1)` | `O[1/p]` not a field; periods `t⁻¹ ⊗ e₁`, `1 ⊗ e₂` and their `O`-multiples span; `V = ℚ_p(1) ⊕ ℚ_p` crystalline | true; "without `O[1/p]` a field" is used |
| same, "potentially" needed | `Y = ℤ_p(ψ)`, `ψ` of order 2 cutting out `L = ℚ_p(√p)` | over `G_L`: `1 ⊗ e` fixed, spans; over `G_{ℚ_p}`: `ψ`-eigenspace of `B_max^{G_L} = L_0 = ℚ_p` is `0`, no span | crystalline over `L` only |
| same, supremum of filters | `F ⊔ 𝒩(1)` | a set lies in the supremum iff in `F` and in `𝒩(1)`; so `Fix_{F ⊔ 𝒩(1)} ⊆ Fix_{𝒩(1)} = D_pcris`; spanning gives the near-`1` condition | step valid |
| same, image not open | `Γ = 1` | all of `B_max ⊗ Y` fixed; `Y` in class `(F, ∅, ∅)` (each `HT_γ` infinite, jump `0`); fixed field `ℚ̄_p`; predicate undefined in both suppliers | C01 |
| Layer 5 introduction against its suppliers | CrystallineRepresentationsAndKisinModules §3.1, §7.2 (b), (c), (g); PadicPeriodRings §4.3 | §3.1 defines `MaxAdmissibleAlong`, with `F = {Γ}` and "near `1`" as specialisations; §7.2 (g) assumes no finite dimension or coefficient field; §4.3 defines the comparison-map predicate | passage agrees |
| 5.1 (e) against the jump convention | `ℤ_p(1)`, `c = 1` | `f(χ(g)x) = χ(g)^{−u} g(f(x))` gives `u = −1`; class `{−c} = {−1}`; supplier: single jump `−1` | agree |

The rows of the previous review for untouched statements stand as in the previous review, of `14d8d67`.

- Changed passages: both hunks (the introduction of Layer 5, seven lines; 5.1 (2), five lines) read against `14d8d67` and against main; the folder's difference from the merge base is unchanged by them (they are in the merge base), so the pull request's own change to this folder is still the renaming of "odd classes".
- Seeded sample: 5.1 falls in the changed passage and was checked as above; the other fourteen targets lie in untouched text.
- Cross-roadmap citations resolved: 4 (CrystallineRepresentationsAndKisinModules §3.1, line 575, and §7.2 (g), line 1777, at this head; its Conventions on groups over `G_p`, line 61; PadicPeriodRings §4.2 and §4.3, lines 500 and 538, on main).
- Record: 11 layers at the merge base and at the head, none removed, retitled or added; three headings retitled (10.1, 10.7, 11.3), ids and subjects kept.
- Lean: `Suggested.lean` declares nothing (51 lines, one `import Mathlib`, a docstring naming the headlines as not statable); `lake env lean` on it prints nothing; nothing to probe or `#check`.
- Automatic checks: all passed. Dependency check output: `depcheck: 35 roadmaps, 265 edges, 0 problem(s)`; no UPWARD or CYCLE line. PadicPeriodRings is on main and earlier in the merge order.
- Changes outside the folder, against the merge base: 14 files, all in the nine sibling folders and the family index, which are the pull request's own; none elsewhere.
- Title and description: read against this head; no sentence about this folder is contradicted, and the merge adds nothing to the folder's change against the base that the description would have to state.

Overlap check: read GaloisRepresentationsOfUnitaryEigenforms, CongruencesOfTwistedThetaLifts and SelmerBoundsForAnticyclotomicTwists as in the previous review, and CrystallineRepresentationsAndKisinModules §3.1, §7.2 and PadicPeriodRings §4.2–4.3 at this head; nothing shared. The crystalline predicate is owned by PadicPeriodRings §4.3 and the `B_max` admissibility predicates by CrystallineRepresentationsAndKisinModules §3.1; this roadmap cites both and defines neither.

Source independence: changed passages only; 2 passages compared with 0 sources (they cite roadmap sections only, and were compared with CrystallineRepresentationsAndKisinModules §3.1 and §7.2 (g): same argument, own wording); largest share [ShortProof], not opened; no layer added, removed or reordered, so the arrangement was not compared.

Research link: 10.2–10.7 adapt Kolyvagin's method for the Euler system of Gauss sums and Voronoi's congruence to bound class groups and twisted Selmer groups of cyclotomic CM fields; Layer 11 states the route's counts through the Greenberg–Wiles formula, the Bloch–Kato conditions and the Hilbert class field. Rests on the README.

## Not verifiable

- The [ShortProof] locator of 5.1 (`Lib/ClassField/LocalDuality/CrystallineDuality`, `New.Lift.InClass`) was not read: no copy of that repository at its cited commit was at hand, so whether the formal definition assumes an open image was not checked.
- The fourteen sampled targets outside the changed passages were not opened this round: the change does not touch or affect them.
- The part of the description on the regenerated target list (its sizes, the status files) was not checked: it concerns files outside this folder's review.

## Source issues

- none

## For the human reviewers

- Scope: the family's main source, [ShortProof], is a Lean repository at a fixed commit (README, References), not a refereed text; the README says the route proves the Riemann hypothesis for Dirichlet `L`-functions.
- Folder names: the description leaves to the reviewers whether to rename ThetaLiftChainsAndTheSeesawIdentity and CrystallineRepresentationsAndKisinModules; this README cites both by name, so its citations would follow.
- Not tested: wording and arrangement were not compared with [ShortProof] this round; its text was not opened.
