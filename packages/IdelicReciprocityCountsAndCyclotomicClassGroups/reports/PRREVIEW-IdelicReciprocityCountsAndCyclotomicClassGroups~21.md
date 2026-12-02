# Review of IdelicReciprocityCountsAndCyclotomicClassGroups (pull request #3415 at 59c91a9)
Folder: `TauCetiRoadmap/ShortGRH/IdelicReciprocityCountsAndCyclotomicClassGroups/`
**Verdict:** accepted

**Summary.** An incremental re-review of the 11 lines changed since `3f99e9e`, all in item (2) of 5.1: the sentence that a lattice in a class is potentially crystalline now carries the hypothesis that the image of `Γ` in `G_{ℚ_p}` is open, which is the generality at which its justification (CrystallineRepresentationsAndKisinModules §7.2 (g)) is stated; the previous small correction is repaired and the repair introduces nothing new. The title and description were read against this head and describe the folder's change correctly. Accepted, with no finding, no small correction and two format notes carried from the previous review; the scope of the family's main source and the folder names are left to the human reviewers.

## N01 — README, 3.1 (line 648) and the table of symbols (line 124) use the letter `A` for unrelated objects

`A_v` is a place of `Ω` above `v` in 3.1 and the group of allowed local cocycles in the table of symbols, and `A`, `A′` are images of `H¹_f` in Layer 11. Another letter for the groups would remove the clash.

## N02 — The *Needs:* line of 5.1 (line 1030) lists §§3.1–3.7 of CrystallineRepresentationsAndKisinModules but not §7.2, which item (2) applies

Adding "§7.2 (g) (the comparison criterion)" would let an implementer find the input of the argument of item (2) from the dependency line.

## Previous findings

- C01 — repaired: "When the image of `Γ` in `G_{ℚ_p}` is open, a lattice in a class is potentially crystalline: the finite `O`-basis needs only finitely many periods fixed near `1` …" (5.1 (2), lines 998–1003).
- N01 — not repaired: `A_v` is still a place of `Ω` in 3.1 and a group of local cocycles in the table of symbols; written again above as N01.
- N02 — not repaired: the *Needs:* line of 5.1 still reads "§§3.1, 3.2, 3.3, 3.4, 3.6, 3.7"; written again above as N02.

The previous report had no finding (P1 or P2).

## Verified sound

| Statement | Instance | Values computed | Result |
|---|---|---|---|
| 5.1 (2) as changed: open image and in a class ⇒ potentially crystalline | `Γ = 1` (the previous counterexample) | image `{1}` is not open in the infinite profinite `G_{ℚ_p}`; the hypothesis fails, so no claim is made | excluded |
| same | `Γ = G_{ℚ_p}`, `O = ℤ_p`, `Y = ℤ_p(1)` | image open; period `t⁻¹ ⊗ e` fixed by all `g` since `g(t) = χ(g)t`; spans; `L = ℚ_p`; `D_cris` of dimension 1 = rank | true |
| same, "potentially" | `Γ = G_{ℚ_p}`, `Y = ℤ_p(ψ)`, `ψ` quadratic cutting out `L = ℚ_p(√p)` | near `1` (inside `G_L`) `1 ⊗ e` fixed, spans; over `G_{ℚ_p}` the `ψ`-eigenspace of `B_max^{G_L} = ℚ_p` is `0` | crystalline over `L` only; claim true |
| same, `O[1/p]` not a field | `O = ℤ_p × ℤ_p`, `Y = O`, action `(χ, 1)` | periods `t⁻¹ ⊗ e₁`, `1 ⊗ e₂` and `O`-multiples span; `ℚ_p(1) ⊕ ℚ_p` crystalline | true |
| hypothesis against the supplier | CrystallineRepresentationsAndKisinModules Conventions (line 61), §7.2 (g) (line 1782) | a group over `G_p` has open image and `K_Γ` finite over `ℚ_p`; (g) imposes no coefficient field | the new hypothesis is exactly the supplier's |
| text depending on the sentence | 5.1 (b) (line 1013); "In standard terms" of 5.1 (lines 1020–1021); 5.2 (line 1056) | (b) assumes open image itself; the paragraph assumes an open embedding; 5.2 takes `Γ` a Galois group of a finite extension | none made wrong |

The rows of the previous review for untouched statements stand as in the previous review, of `3f99e9e`.

- Changed passage: one hunk (5.1 (2), six lines for five) read against `3f99e9e`; no statement of (a)–(f), no heading, no citation and no Lean line changes.
- Seeded sample: none of the fifteen targets lies in the changed passage or cites it.
- Cross-roadmap citations resolved: 2 (CrystallineRepresentationsAndKisinModules §7.2 (g), line 1782, and its Conventions on groups over `G_p`, line 61, at this head).
- Record: 11 layers at the merge base and at the head, none removed, retitled or added; three headings retitled (10.1, 10.7, 11.3), ids and subjects kept.
- Lean: `Suggested.lean` declares nothing (one `import Mathlib`, a docstring naming the five headlines as not statable, an empty namespace); `lake env lean` on it prints nothing and exits 0; nothing to probe or `#check`.
- Automatic checks: all passed. Dependency check output: `depcheck: 35 roadmaps, 265 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Changes outside the folder, against the merge base: 14 files, all in the nine sibling folders and the family index, which are the pull request's own; none elsewhere.
- Title and description against the folder's change (66 lines: 34 insertions, 32 deletions): the renaming of odd classes to odd cocycles in 10.1, 10.7, 11.3 and the passages that cite them; the new sentence of 10.1 (1) on the word *odd*, with `Sha_0(O, ν)`; the docstring bullet with "for `e > 0`"; the openness hypothesis of 5.1 (2); "the last five bullets" are five corrections; fifteen section headings and one title retitled across the family (counted: 15 and the title in its two files); five `Suggested.lean` files changed; no layer, section number or Lean declaration removed. Each agrees with the head.

Overlap check: read GaloisRepresentationsOfUnitaryEigenforms, CongruencesOfTwistedThetaLifts and SelmerBoundsForAnticyclotomicTwists as in the previous review, and CrystallineRepresentationsAndKisinModules Conventions and §7.2 at this head; nothing shared. The crystalline predicate is owned by PadicPeriodRings §4.3 and the `B_max` admissibility predicates by CrystallineRepresentationsAndKisinModules §3.1; this roadmap cites both and defines neither.

Source independence: changed passages only; 1 passage compared with 0 sources (it cites a roadmap section only, and was compared with CrystallineRepresentationsAndKisinModules §7.2 (g): own wording); largest share [ShortProof], not opened; no layer added, removed or reordered, so the arrangement was not compared.

Research link: 10.2–10.7 adapt Kolyvagin's method for the Euler system of Gauss sums and Voronoi's congruence to bound class groups and twisted Selmer groups of cyclotomic CM fields; Layer 11 states the route's counts through the Greenberg–Wiles formula, the Bloch–Kato conditions and the Hilbert class field. Rests on the README.

## Not verifiable

- The [ShortProof] locator of 5.1 (`Lib/ClassField/LocalDuality/CrystallineDuality`, `New.Lift.InClass`) was not read: no copy of that repository at its cited commit was at hand, so whether the formal definition assumes an open image was not checked.
- The fifteen sampled targets were not opened this round: the change does not touch or affect them.
- The description's sentences on the other nine folders, on the family index ("in four places") and on the regenerated target list were not checked beyond the counts above: they concern files outside this folder's review.

## Source issues

- none

## For the human reviewers

- Scope: the family's main source, [ShortProof], is a Lean repository at a fixed commit (README, References), not a refereed text; the README says the route proves the Riemann hypothesis for Dirichlet `L`-functions.
- Folder names: the description leaves to the reviewers whether to rename ThetaLiftChainsAndTheSeesawIdentity and CrystallineRepresentationsAndKisinModules; this README cites both by name, so its citations would follow.
- Not tested: wording and arrangement were not compared with [ShortProof] this round; its text was not opened.
