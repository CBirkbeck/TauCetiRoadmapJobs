# Review of DGAInfinity (pull request #6850 at 0ce4487)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 33 changed lines since `10e0092`. The change is the single supplier addition §5.7 at the end of Layer 5 (`H⁰(tw A)` is triangulated for an `A∞` category with strict identities, with its cones, the reduction to iterated cones, the full-subcategory clause and the DG comparison). I checked its statement, route and Check against Keller's *Introduction*, Sections 4.2 and 7.2–7.6, against the pinned Tau Ceti, and against its one consumer; all hold over a commutative ring, and nobody else states the result. The earlier review's renumbering remark is repaired (the section is now §5.7, after the §5.6 that `main` has gained, and the consumer cites §5.7). No findings: accepted, with two small corrections and two format notes carried over from the earlier review, none blocking. Nothing is left for a human to decide.

## C01 — The description says the change adds several sections to DGAInfinity; it adds one, and does not name it

The sentence "Supplier additions: `TauCetiRoadmap/DGAInfinity` (new sections at the end of a layer, cited from this roadmap; nothing else in those folders changes)" is plural, while the head adds exactly one section to one folder, so a reader of the description cannot tell which statement DGAInfinity gains. Text that would be right: "Supplier addition: `TauCetiRoadmap/DGAInfinity` §5.7, the triangulated homotopy category of `A∞` twisted objects, at the end of Layer 5, cited from 9.1; nothing else in that folder changes."

## C02 — The route of §5.7 points to §2.4 for strictly unital `A∞` modules, which §5.1 defines

The route opens (line 1263) with "The DG category of strictly unital right `A∞` modules (§2.4)". §2.4 defines right `A∞` modules and their DG category with no unitality condition on the module; "strictly unital `A∞` modules" are defined in §5.1 (line 1101). A reader who follows the pointer does not find the object named. The *Needs:* line already lists §5.1, so writing "(§§2.4, 5.1)" there is enough.

## N01 — The *Needs:* line of §5.7 (line 1273) ends "Tau Ceti as above", but the section names no Tau Ceti declaration

It could name what the route uses, `TauCeti.AInfinityRightModule.yonedaHomotopyEquiv` (behind the quasi-full-faithfulness step) and `TauCeti.DGTwistedObject.isTriangulated_oneSided` (through §5.4), or say "Tau Ceti as in §§2.4, 5.4".

## N02 — A suggested extra Check: the one Check of §5.7 has `m_n = 0` for `n ≥ 3`, where §5.4 already decides everything

One that uses the higher operations: the inclusion `Y → Cone(f)` is closed in `tw A` because, in Keller's formula for the twisted `m₁`, the two `m₂` terms cancel and every term `m_n(…, e, …)` with `n ≥ 3` vanishes by strictness of the identity; with merely homotopy identities it need not be closed.

## Verified sound

How the earlier review's remarks stand at this head: its C01 (another pull request's §5.6 at the same place) is repaired: `main` now has "### 5.6 Compact objects form a thick subcategory" and this head's section is "### 5.7 The triangulated homotopy category of `A∞` twisted objects", cited as §5.7 by the consumer. Its C02, C03, N01, N02 are not repaired and are C01, C02, N01, N02 above.

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| §5.7: `H⁰(tw A)` triangulated, commutative `k`, strict identities | `A = k` a field, only `m₂`; `A = ℤ`; no objects | `K^b` of f.d. `k`-spaces ≃ graded f.d. spaces; `K^b` of f.g. free `ℤ`-modules; zero category (only the empty twisted object) | holds | none |
| §5.7: cone on `Y ⊕ X[1]`, `f` the remaining block | Keller's `δ_ij ∈ Hom¹(A_j, A_i)`, zero for `i ≥ j`; `Y` listed first | `f` gives a degree-one block `X[1] → Y`, index (Y, X[1]) above the diagonal; (7.1) for the cone = (7.1) for `X`, `Y` plus `m₁^{tw}(f) = 0` | holds | none |
| §5.7: `r ≥ 1` terms from `r − 1` cones, last term split off; no terms gives zero | `r = 0, 1, 2` | `r = 0`: Hom spaces are empty sums, zero object; `r = 1`: `(A, n)`, 0 cones; `r = 2`: `Cone(δ₁₂ : A₂[−1] → A₁)`, 1 cone; nothing maps into `A_r` | holds | none |
| §5.7: `tw A′ → tw A` strict, fully faithful; image the least iso-closed triangulated subcategory containing `A′` | `A′ = ∅`; `A′ = A`; `A = k`, `A′ = A` | `∅`: image is the zero objects, the least such; `A′ = A`: all of `H⁰(tw A)` by the iterated-cone clause; morphism spaces and `m_n^{tw}` computed in `ZA′ ⊂ ZA` | holds | none |
| §5.7: DG case is §5.4 under §5.2's comparison | one-object DG category | (7.1) with `m_{≥3} = 0`: `m₁δ − m₂(δ, δ) = 0`; `δ ↦ −δ` gives `dδ + δ² = 0`, §5.2's equation | consistent | none |
| §5.7 route: Yoneda quasi-fully faithful on `tw A` over a ring | Tau Ceti's Yoneda lemma at the pin | `yonedaHomotopyEquiv` needs a strict unit with `m₂(x, e) = x`, over a commutative ring; finite level filtration, graded pieces are Yoneda on `ZA` | holds | C02, N01 |
| §5.7 route: homotopy category = `D_∞(A)` over a field; Keller's equivalence | Keller 4.2 (step 3) and 7.5 Theorem, which stand under 7.2's "k a field" | the route claims both "over a field" only; over `ℤ`, `(ℤ →2 ℤ) → ℤ/2` is a quasi-isomorphism with no homotopy inverse | holds | none |
| §5.7 Check | cones of `0` and `id` on `k` | `k ⊕ k[1]` has total dimension 2 ≠ 1, not a shift of `k`; `End(Cone(id)) = 0` in `H⁰` | true | N02 |
| §5.7 id and placement | Layer 5 on `main` ends at §5.6; search of the README for a bare "5.7" | only the new heading carries 5.7; placed after §5.6's Checks, before `### Examples`; old lines unchanged (33 insertions, 0 deletions) | by the rule | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| DGAInfinity §5.7 | DGAInfinity §2.3 | yes | yes | strict identities, full subcategories, strict functors, `H⁰` |
| DGAInfinity §5.7 | DGAInfinity §2.4 | yes | yes, except unitality | modules, their DG category, Yoneda functor; strictly unital modules are §5.1's (C02) |
| DGAInfinity §5.7 | DGAInfinity §5.1 | yes | yes | strictly unital modules; `D_∞(A)` over a field |
| DGAInfinity §5.7 | DGAInfinity §5.2 | yes | yes | `ZA`, `tw A`, one-sided objects, DG comparison |
| DGAInfinity §5.7 | DGAInfinity §5.4 | yes | yes | one-sided DG twisted objects triangulated; least iso-closed envelope |
| TriangulatedGenerationAndDecompositionsDictionary 9.1 | DGAInfinity §5.7 | yes | yes | triangulated `H⁰(tw C)` and the full-subcategory clause, as 9.1(i) uses them |

- Source locators checked against the text: 3 (KellerIntro2001 Section 7.5 Theorem, line 936; Section 7.6, lines 951–1025; Section 4.2, line 539), with the field hypothesis of Section 7.2 (line 883). None of the seeded sample's targets lies in the changed or affected text.
- Library declarations opened at the pin: `TauCeti.AInfinityRightModule.yonedaHomotopyEquiv` (TauCeti/Algebra/Homology/AInfinity/Module/Right/Yoneda.lean), `TauCeti.DGTwistedObject.isTriangulated_oneSided` and `TauCeti.DGTwistedObject.isLeast_isoClosure_oneSided` (TauCeti/CategoryTheory/DG/Twisted/OneSided.lean). The pinned Tau Ceti has twisted objects for DG categories only, none for `A∞` categories, so §5.7 duplicates nothing.
- Cross-roadmap citations resolved: 5 (the consumer's lines 1024, 1043, 1048, 1072, 1289, all to §5.7).
- Record: no layer or item of the README at the merge base is removed or retitled; the change is insertions only. The head merges cleanly with `main` as it is now.
- Overlap check: read LocalizationOfDGCategories, DGAndStableInfinityCategories, HochschildHomologyAndHKR, ZigzagPreprojective, RationalHomotopyModels; nothing shared (LocalizationOfDGCategories cites DGAInfinity §5.4 for the DG envelope and states nothing on `A∞` twisted objects). The two other open pull requests that change this folder merge cleanly with this one.
- Automatic checks: all pass for this folder. Elaboration of `Suggested.lean` (unchanged by the diff): three `sorry` warnings, nothing else.
- Dependency check: `depcheck: 43 roadmaps, 152 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Downstream use: TriangulatedGenerationAndDecompositionsDictionary 9.1(i) for an `A∞` category, 4 clauses: triangulated `H⁰(tw C)` → §5.7; twisted objects over the full subcategory on `𝒢` → §§2.3, 5.2; least iso-closed triangulated subcategory containing `𝒢` → §5.7's full-subcategory clause; objects of `C` as one-term twisted objects → §5.2.

Source independence: changed passages only; 5 passages (the statement, the cone sentence, the iterated-cone clause, the route, the Check) compared with 1 source (KellerIntro2001, Sections 7.1, 7.5, 7.6), none shared beyond forced terms ("strict fully faithful `A∞` functor"); all 3 locators of the changed text are KellerIntro2001's; contents not compared, since the diff adds, removes or reorders no layer.

Research link: §5.7 is the `A∞` form of the Bondal–Kapranov envelope; over a field it is Keller's equivalence of `H⁰(tw A)` with `tria A` (Keller 2001, Section 7.5). The consumer states generation of wrapped Fukaya categories (Ganatra–Pardon–Shende 2024) in it. Rests on Keller's text and the two READMEs.

Scope: mainstream mathematics — the added section is Keller, Introduction to A-infinity algebras and modules, Section 7.5 Theorem (Homology, Homotopy and Applications 3 (2001), venue as the README gives it; text read in its arXiv version 2), extending Bondal–Kapranov's DG case; no cited author matches the pull request's author; Tau Ceti already has the DG twisted objects and the `A∞` Yoneda lemma.

## Not verifiable

- none

Automatic checks set aside as false positives: when run by hand, the check for changes outside the folder reports the three files of TriangulatedGenerationAndDecompositionsDictionary, the pull request's own new roadmap, which is not a change outside its folders.

## Source issues

- none

## For the human reviewers

- none
