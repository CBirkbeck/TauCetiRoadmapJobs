# Review of FiniteTwoTransitiveGroups (pull request #3369 at 8716034)

**Verdict:** accepted

**Summary.** An incremental re-review of the 16 lines changed since `84e4da2`, and a check of the pull request's title and description against this head. Both small corrections of the previous review are repaired: ReductiveGroups Layer 7 is now marked, in the route, the *Needs* line of §3.5, the Dependencies of Layer 3 and the supplier contract, as an alternative to steps 5 to 7, and the description names the new supplier. The added sentence on what the replacement needs is correct. Accepted: no finding, no small correction, one format note; the questions for the human reviewers are those of the previous review.

## N01 — The alternative is used over `F̄`, while the declaration named proves reductivity over `𝔽₃`

In the closing paragraph of the identification route of §3.5 (README lines 1021–1029) the replacement is "over `F̄`", and the declaration cited is `reductiveCommHopfAlgProperty_finiteTypeCarrierAlgebra`, the statement over `ZMod 3`. This is sound, since the pinned notion is geometric, but the declaration an implementer would apply over `F̄` is its neighbour `TauCeti.G2ShortRoot.PrimeField.reductiveCommHopfAlgProperty_baseChange_finiteTypeCarrierAlgebra` (same file, line 85); the paragraph could name it as well.

## Previous findings

The previous review had no finding; its two small corrections:

- C01 — repaired: the description now says "the supplier contracts gain a section for `ReductiveGroups`, and the *Needs* line of §3.5 and the Dependencies of Layer 3 list it as that alternative only."
- C02 — repaired: the *Needs* line reads "as an alternative to steps 5 to 7 of the route identifying `reeGroup m` with the group of the index, ReductiveGroups Layer 7 and …" (lines 1047–1049); likewise lines 1145–1146 and 1817–1818; lines 1026–1029 state what the replacement needs.

## Verified sound

| Statement | Instances tried | README side | Computed side | Result |
| --- | --- | --- | --- | --- |
| §3.5, replacement of steps 5 to 7 by ReductiveGroups Layer 7 (cited by the changed text; the diff changes no statement) | the carrier of type `G₂` over `F̄`, `B_C`, the twelve elements of `W` | needs reductivity, weight torus maximal, `B_C` points of a Borel containing it, `W` representing the Weyl group | Layer 7 bullet: connected reductive, split maximal `T`, Borel `B ⊇ T`, cells indexed by `N(k)/T(k)`; pinned reductivity includes smooth and geometrically connected; `|W| = 1 + 5 + 5 + 1 = 12 = |W(G₂)|`; dimension `2 + 2·6 = 14`; over `F̄` every torus is split | holds; the listed extra inputs are exactly what Layer 7's hypotheses ask |

The rows for all other statements stand as in the previous review, of `84e4da2`: the diff changes no statement and no Lean line.

- Source locators checked against the text: 0 in this round; the diff adds or changes no locator, and the seeded sample falls in no changed passage.
- Library declarations opened at the pin: Tau Ceti `Algebra/Lie/G2/ShortRoot/PrimeField/Reductive.lean` 73 (`reductiveCommHopfAlgProperty_finiteTypeCarrierAlgebra`), 85 (the base-change form), 107; `Algebra/AlgebraicGroup/Reductive/Basic.lean` 71 (`reductiveCommHopfAlgProperty`: smooth, geometrically connected, trivial geometric unipotent radical).
- Cross-roadmap citations resolved on main: ReductiveGroups Layer 7, bullet *Bruhat decomposition* (README 3055–3068; headline `StructureAcceptance.exists_titsSystem_of_isBorel`, `Suggested.lean` 315). ReductiveGroups is on main, so the citation is admissible for a revision.
- Automatic checks: all passed. Dependency check: `depcheck: 42 roadmaps, 349 edges, 0 problem(s)`; no UPWARD or CYCLE line. No change outside the folder.
- Elaboration: `lake env lean` on `Suggested.lean` gives 37 `sorry` warnings and nothing else; the file is unchanged since `84e4da2`.
- Title and description read against the full change from main (453 lines; one heading added, three Lean declarations added and two restated, no layer removed or retitled): each sentence agrees with the head; the added supplier, the §1.2 and §2.1 statements, the §1.3 route through Mathlib (with the corresponding line of the PrimitiveGroupSocles contract dropped) and the §3.5 route are all stated; no supplier is dropped and no declaration removed.

Overlap check: read PrimitiveGroupSocles, CFSGBasicProperties, CFSGStatement, ReductiveGroups, LocalFiniteGroupTheory. The structure of the Ree fixed points: CFSGBasicProperties §5.1, cited; the general Bruhat decomposition: ReductiveGroups Layer 7, cited as an alternative; Burnside's theorem and regular normal subgroups: PrimitiveGroupSocles, cited; the index: CFSGStatement, cited; LocalFiniteGroupTheory shares nothing with the change. Ownership against open pull requests was checked through the overlap facts only (none reported).

Source independence: changed passages only; 4 changed passages compared with 0 sources, since none of them restates a source (they concern a supplier roadmap and a pinned declaration); largest share CameronClassicalGroups and Kantor1985, 8 each of about 28 in-text locators, as in the previous review; the diff adds, removes and reorders no layer, so the arrangement was not compared. DixonMortimer1996, Huppert–Blackburn III, Cameron 1981, Cameron's *Permutation Groups*, Liebeck 1987 and Liebeck–Praeger–Saxl 2010 could not be read.

Research link: Layer 5 states the classification of the finite 2-transitive groups (Cameron 1981; Curtis–Kantor–Seitz 1976; Hering 1974, 1985; Liebeck 1987), and §3.5 identifies the Ree groups of Kemper–Lübeck–Magaard 2001 and Tits 1960 with the classification index. This rests on the README's References.

## Not verifiable

- DixonMortimer1996, Huppert–Blackburn III, Cameron 1981, Cameron's *Permutation Groups* (Table 7.4), Liebeck 1987 and Liebeck–Praeger–Saxl 2010 (cited in §§2.4, 3.3, 3.6, 5.1, 5.3): not among the roadmap's readable sources; the change cites none of them.
- The seeded sample of sections was not reopened against the sources: none of its sections is touched by the change.

Automatic checks set aside as false positives: none failed. One lead for the operator: the citation resolver lists `AlmostSimpleRow.isSimpleGroup_socle` as found nowhere, though `Suggested.lean` declares it.

## Source issues

- none

## For the human reviewers

- Licence: README §3.5 and the Ree definitions of `Suggested.lean` reproduce the matrix entries of KemperLuebeckMagaard2001 lines 207–227, cited; the README says the same generators are in GAP's `grp/ree.gi`, a GPL-licensed file.
- Licence: the description says the changes were written from a Lean implementation of this roadmap by GPT-6.2 (Codex); it is not in the pinned libraries, and `Suggested.lean` was not compared with it.
- Not tested: the tables of §5.1 (Cameron 1981; *Permutation Groups*, Table 7.4) and §5.3 (Liebeck 1987) could not be read, so reuse was not checked; the change does not touch them.
