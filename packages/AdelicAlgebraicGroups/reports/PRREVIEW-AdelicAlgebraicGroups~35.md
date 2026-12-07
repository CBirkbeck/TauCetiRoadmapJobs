# Review of AdelicAlgebraicGroups (pull request #4172 at 5efe96e)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 102 changed lines since `f141f54`. I checked the new §§1.6 and 5.4, the edited passages of §§1.2, 3.4 and 5.2, the build guide, Layer 5's Dependencies, the consumer table and the supplier contracts, and every passage that cites them. There is one finding. §5.2 still asks for "the local comap and product formulas of §5.4", but §5.4 defines its local levels from §5.2's, so the cycle that moving the item out of §1.5 was meant to break survives inside Layer 5. There are three small corrections (two sentences of the description, and a stale line in Layer 1's Dependencies) and two format notes, none blocking. Nothing is left for a human to decide.

## R01 (P2) — §5.2 still asks for §5.4's local formulas, while §5.4 is built from §5.2, so the two sections still need each other

The pull request moves *local-congruence-levels* to the new §5.4 so that it comes after §5.2. The build guide now says the levels of §5.2 come before §5.4's local factors (line 67). But in the list of things the item *number-field-congruence-levels* in §5.2 must prove, the edited line 4940 still includes "and the local comap and product formulas of §5.4". §5.4 is what defines those local levels: "the subgroup comaps of §5.2's number-field levels along `ι_v`" (lines 5197–5198). Its *Needs:* line lists §5.2 (line 5206). So §5.2's target cannot even be stated before §5.4, and §5.4 cannot be done before §5.2. The result is also owned twice, once in each section. The dependency check does not see this only because §5.2's *Needs:* line leaves out §5.4. Listing §5.4 there would close the cycle §5.2 → §5.4 → §5.2. On `main` the same clause pointed at §1.5, so the edit changed the number and kept the cycle.

The smallest repair is to delete ", and the local comap and product formulas of §5.4" from §5.2's list on line 4940. If you want to keep the pointer, add "§5.4 derives the local comap and product formulas from these levels" instead. The ownership sentence on line 4945 ("… and the local formulas are this roadmap's") can stay: the roadmap does own them, in §5.4.

## C01 — The description gives the §3.4 reordering the wrong way round

The description says: "`AdelicAlgebraicGroups` §3.4: the remark that KleinianGroups states the Bianchi case follows the *Needs:* sentence". That was the order on `main`, where the remark came after "*Needs:* AA.1.3; AA.1.5; AA.1.2.". At this head the *Needs:* sentence comes after the remark (README line 2758). It would be right as: "§3.4: the *Needs:* sentence now follows the remark that KleinianGroups states the Bianchi case, so the remark is not read as a need."

## C02 — The description does not mention that the open pull request #3391 conflicts with this one in this README

Both pull requests edit the ClassicalArithmeticCompletion row of **Downstream consumers** (line 5261). This one rewrites its ids as `§k.n`; #3391 rewrites its §7.44 clause. The two heads do not merge cleanly in `TauCetiRoadmap/AdelicAlgebraicGroups/README.md`. The description names the order for #3027 and #1411 but not for this one. Something like this would do: "#3391 also edits the ClassicalArithmeticCompletion row of AdelicAlgebraicGroups' Downstream consumers; whichever merges second re-applies the other's change to that row."

## C03 — Layer 1's Dependencies still list Tau Ceti's congruence subgroups, which after the move only Layer 5 uses

Once the local-factor item leaves §1.5, no item of Layer 1 uses `TauCeti.HopfAlgebra.congruenceSubgroup`. Yet Layer 1's Dependencies still name "adelic base change and congruence subgroups" (line 1056). They are now used by §§5.2 and 5.4, and Layer 5's Dependencies (lines 5234–5238, which this pull request edits) do not list them. A reader who reads the Dependencies to find where the congruence kernels are used is sent to the wrong layer. The fix is to move "congruence subgroups" from the Tau Ceti clause of Layer 1's Dependencies to that of Layer 5's.

## N01 — The new §1.6 item has no locator and is not marked as this roadmap's own deduction

Other corollaries in this README say they are "an owned deduction". The identification it relies on, `(Res_{F/ℚ} G)(ℝ) ≅ G(F_∞)`, is the archimedean isomorphism among (2) in [Borel] §1.4, p. 8. Either would do as the locator (lines 1038–1043).

## N02 — The build guide still defines `AA.k.n` as the citation form, while the edited *Needs* clauses use `§k.n`

Line 83 says "`AA.k.n` is a subsection of this roadmap". The edited passages now use `§k.n`, and most untouched ones still use `AA.k.n`. One added clause ("… and `§k.n` likewise") would cover both forms.

## Previous findings

The previous review raised no finding. Its one small correction, C01, asked that the ClassicalArithmeticCompletion row record AA.3.4 as a supply of §7.26. That is repaired: the row reads "ClassicalArithmeticCompletion, §§7.26, 7.44 | §3.4 the norm-one group `SL₁(D)` of a central division algebra; …" (line 5261). It was already in that form on `main` at `f141f54`; this head only changes the id form.

## Verified sound

| Statement | Instances tried | Values on each side | Result; change |
|---|---|---|---|
| §1.2 *Archimedean points are a Lie group…* (edited: number-field clause and §1.4 need dropped) | `𝔾_m`, `μ_2`, `SL₂`/`PGL₂` over `ℝ` | `ℝ^×`: 2 components; `{±1}`: 2, dimension 0; `PGL₂(ℝ)`: 2 vs `SL₂(ℝ)`: 1; [Witte Morris] A4.6 p. 435 (finitely many components of Zariski closed subsets of `SL(ℓ,ℝ)`) | true; §1.4 no longer needed; none |
| §1.6 *Archimedean points of a group over a number field* (new) | `F=ℚ`; `F=ℚ(i)`, `G=𝔾_m`; `F=ℚ(√2)`, `G=𝔾_m`; `G=μ_2`, signature `(r₁,r₂)` | `G(ℝ)`; `ℂ^×` connected; `(F⊗ℝ)^× = (ℝ^×)²`, 4 components; `{±1}^{r₁+r₂}`; Res finitely presented by Tau Ceti `instFinitePresentation` | true; locator missing, N01 |
| §1.4 *Local factors of restriction of scalars* (cited by §1.6) | `E=F`, base `ℚ`, `v=∞` | `Res(ℝ) ≃ ∏_{w\|∞} G(F_w)`; [Borel] §1.4 (2), printed p. 8: `G'_∞ ≅ G_∞` | supports §1.6; none |
| §5.2 *number-field-congruence-levels*, edited clause "local comap and product formulas of §5.4" | the local levels `K_v`, `K₀,v`, `K₁,v` | defined only in §5.4 (l. 5197) as comaps of §5.2's levels; §5.4 needs §5.2 (l. 5206) | 2-cycle; R01 |
| §5.2 Checks (unchanged, in the edited item) | `N` proper, `[[1,1],[0,1]]`; `N=0` | `c=0`, `d−1=0`: in `K₁(N)`; `b=1∉NÔ_F`: not in `K(N)`; `K(0)={I₂}`, not open | true; none |
| §5.4 *local-congruence-levels* (moved) | `F=ℚ(i)`, `v=(1+i)`, `N=(2)`, `N𝒪_v=ϖ²𝒪_v`; `p=5=(2+i)(2−i)`, `N=(2+i)` | upper unipotent: in local `K₁`, not in local `K` (`b=1∉ϖ²𝒪_v`); lower: `c=1`, in neither; factor at `(2−i)` is `GL₂(𝒪_v)`, at `(2+i)` proper | true; none |
| Build guide line 67, "§5.2 preceding §5.4's local factors" | against §5.2 line 4940 | the guide puts §5.2 first; §5.2's statement uses §5.4 | contradicted; R01 |
| §3.4 *levelArithmetic* (only the *Needs:* sentence moved) | `GL₁/ℚ`: `ℤ̂^×`, `K(3)`; `G_a/ℚ`: `ℤ̂` vs `{0}` | `ℚ^×∩ℤ̂^× = {±1}`; `−1∉1+3ℤ̂`, so `{1}`; `ℤ` vs `{0}`: infinite index; Milne Lemma 5.13 on printed p. 57 | unchanged and true; description C01 |
| Downstream consumers table (ids rewritten) | 9 slugs | resolve to §0.1 (2), §0.4 (2), §4.2 (2), §4.4, §5.2, §5.4; AL.2 and R16.1.3 at this head cite §1.5 for product levels and §5.4 for `ι_v` | resolves; C02 for the conflict |
| Layer 5 Dependencies, added sentence | §5.4 *Needs:* | "§5.4 uses the number-field congruence levels of §5.2": §5.4 lists §5.2 | true; C03 for the omitted Tau Ceti clause |
| Headline `finite_classes` (unchanged) | `GL₁`, `U=Ô^×`, `F=ℚ(√−5)` | double cosets = class group, 2 elements | true; none |
| Headline `finite_volume_iff` (unchanged) | `GL₁/ℚ`; `SL₂/ℚ` | `X*_ℚ ≠ 0`, `ℚ^×\𝔸^× ⊇ ℝ_{>0}`: infinite; `X* = 0`: finite | true; none |
| Headline `exists_compact_normOne_iff` (unchanged) | `GL₁`; `SL₂/ℚ` | no unipotents, `F^×\𝔸^1` compact; `[[1,1],[0,1]] ∈ SL₂(ℚ)`, not compact | true; none |
| Headline `hasStrongApproximation_of_simplyConnected` (unchanged) | `SL₁` of a definite quaternion algebra over `ℚ`, `S=∞` | `SL₁(ℝ)=SU(2)` compact: hypothesis fails; `G(ℚ)` discrete in `G(𝔸_f)`, not dense | hypothesis needed; none |
| Headline `isCoveringMap_levelMap` (unchanged) | `GL₂/ℚ`, `U=K(3)` neat, `U′=K(9)` | degree `[K(3):K(9)] = \|ker(GL₂(ℤ/9)→GL₂(ℤ/3))\| = 3⁴ = 81` | consistent; none |

- Change against the merge base: `README.md` only (57 insertions, 45 deletions). Two headings added (§1.6, §5.4), none removed or retitled, and no layer removed, retitled or added. *local-congruence-levels* keeps its slug, statement and Checks (moved from §1.5 to §5.4). `Suggested.lean` is identical to `main`'s.
- Source locators checked against the text: 6. [Borel] §1.4 (2), p. 8; [Borel] §1.7, p. 8; [Milne] §4, p. 42; [Milne] Lemma 5.13, p. 57; [Witte Morris] Theorem A4.6, p. 435 (one locator cited twice). The README flags no unverified locator. The other seeded sections (§§0.3, 1.1, 2.1, 2.2, 2.5, 3.1, 3.3, 3.6, 3.7, 4.1, 4.5, 4.6, 5.3) lie outside the changed and affected passages and were not read again.
- Library declarations opened: Tau Ceti `WeilRestriction.instFinitePresentation` (`TauCeti/RingTheory/WeilRestriction/Basic.lean`) and `WeilRestriction.homHomeomorph` (`TauCeti/Topology/Algebra/PointTopology/WeilRestriction.lean`).
- Cross-roadmap citations resolved: AutomorphicLFunctionsAndLocalFactors AL.2 and GL2AutomorphicRepresentationsAndTransfer R16.1.3 cite §§1.5, 5.2, 5.4 for what those sections state. KleinianGroups Layer 3 cites §3.4. No roadmap on `main` cites §1.5 for *local-congruence-levels*, and none cites §1.2 for the number-field clause now in §1.6. Within this README, §3.4's arithmetic lattices item uses §1.2 for `𝐇(ℝ)` over `ℚ`, which needs no §1.6.
- Files outside the folder: all lie in the folders this pull request names as its own.
- Dependency check: `depcheck: 51 roadmaps, 252 edges, 0 problem(s)`, with no UPWARD or CYCLE line. The cycle of R01 is invisible to it, because §5.2's *Needs:* line omits §5.4.
- Automatic checks: all passed. `lake env lean TauCetiRoadmap/AdelicAlgebraicGroups/Suggested.lean` exits 0 with 19 warnings, all ``declaration uses `sorry` ``, and no error. The file is unchanged, so the one-tactic probe and the `#check @` signature comparison had nothing new to test. The 5 signature leads are definitions whose bodies need no `NumberField` or group instance; the theorems over them carry those instances.
- Open pull requests on this folder: #3391 conflicts (C02). #3027 merges cleanly here; its new §1.5a cites §1.5's product levels and §1.4's `GL_n` item, both still in place.
- The downstream-use check is part of a full review and was not repeated for this review of the change.

Overlap check: read GlobalFields, ReductiveGroupsPartII, ReductiveGroupsPartIII (on `main`). The open list is ReductiveGroupsPartII at five heads, and the results-and-headings list is empty. GlobalFields cites §§0.1, 0.4 (owner AdelicAlgebraicGroups). ReductiveGroupsPartIII cites §4.3 (owner AdelicAlgebraicGroups). ReductiveGroupsPartII RG2.0.3 owns the local congruence kernels `𝒢(O)_n`; §5.4 defines its local levels as comaps of §5.2's global levels and does not restate RG2.0.3. Nothing shared with §1.6 or §5.4.

Source independence: changed passages only: 4 passages compared (§1.2's edited sentence, §1.6, §5.4, §5.2's edited line) with 3 sources (borel, milne, witte-morris), none shared. Largest share borel, 48 of 304 bracketed locators. No layer is added, removed or reordered (two sections are added within layers), so the arrangement was not compared.

Research link: Layer 3's adelic reduction theory (finite class numbers, finite volume, compactness) is Borel (1963), and AA.4.2 is the Kneser–Platonov strong approximation theorem as stated by Rapinchuk (2012) and Arthur (2005). Bakker–Klingler–Tsimerman (2018) and Orr (2016) use the Siegel-set and height results. This rests on the README's sources and the previous reviews' reading of borel, rapinchuk and arthur.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
