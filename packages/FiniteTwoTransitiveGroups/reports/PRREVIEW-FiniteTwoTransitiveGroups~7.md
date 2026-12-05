# Review of FiniteTwoTransitiveGroups (pull request #3369 at 505b8ea)

**Verdict:** accepted

**Summary.** An incremental re-review of the 19 lines changed since `8716034`, all of them *Needs* and Dependencies lines of the README. Every section and supplier the new lines name is cited by an item of the section or layer concerned, exists on main under the id given, and has a supplier contract; no statement, locator or Lean line changed, and the title and description still describe the change. Accepted: no finding, no small correction, two format notes; the questions for the human reviewers are those of the previous review.

## N01 — The alternative is used over `F̄`, while the declaration named proves reductivity over `𝔽₃`

Unchanged from the previous review. In the closing paragraph of the identification route of §3.5 (README lines 1023–1029) the replacement is "over `F̄`", and the declaration cited is the statement over `ZMod 3`. This is sound, since the pinned notion is geometric, but the declaration an implementer would apply over `F̄` is its neighbour `TauCeti.G2ShortRoot.PrimeField.reductiveCommHopfAlgProperty_baseChange_finiteTypeCarrierAlgebra`; the paragraph could name it as well.

## N02 — The Dependencies of Layer 3 still omit CFSGStatement, which §§3.3 and 3.5 name

The Dependencies of Layer 3 (lines 1144–1148) now list every roadmap its sections cite except one: §3.3 says `PSU₃(q)` "is the group of the index `²A₂(q)` of CFSGStatement" (line 723) and §3.5 identifies `reeGroup m` with `TauCeti.CFSGIndex.Group` at `reeG2 m`. The Dependencies of Layer 5 name "CFSGStatement for the index"; the same four words would complete Layer 3.

## Previous findings

The previous review had no finding and no small correction; its one format note:

- N01 — not repaired: lines 1025–1027 still read "Tau Ceti proves this carrier reductive (`…reductiveCommHopfAlgProperty_finiteTypeCarrierAlgebra`); steps 5 to 7 may be replaced by that decomposition over `F̄`". Written again above as N01; it does not block.

## Verified sound

| Statement | Instances tried | README side | Computed side | Result |
| --- | --- | --- | --- | --- |
| §5.5, the item assuming `AlmostSimpleDegreeStatement` (its *Needs* line gains FiniteGroupInvariants §0.7 for `socle`) | `S₅` on 5 points; `PΓL₂(8)` on 28; `S₄` on 4 | `socle G` nonabelian simple, a row `r` with `socle G ≃* r.Socle`, `n = r.degree` | `socle S₅ = A₅`, row `alternating 5`, degree 5; socle `PSL₂(8)` of order 504, row `psl2_8`, degree 28; `S₄` has normal `V₄`, hypothesis fails, `socle S₄ = V₄` as §0.7's Check says | holds; §0.7 on main defines `socle G` as the join of the minimal normal subgroups |
| §2.4, the items with isomorphisms (its *Needs* line gains §3.3 and SporadicOrders Layer 0) | `PSU₃(3)` on `(ZMod 2)⁶`; `SL₂(13)` on `(ZMod 3)⁶` | order 6048, 63 nonzero vectors; order 2184, 728 nonzero vectors | `27 · 28 · 8 / gcd(3, 4) = 6048`, `2⁶ − 1 = 63`, `6048 / 63 = 96`; `13 · 168 = 2184`, `3⁶ − 1 = 728`, `2184 / 728 = 3` | consistent; the `SU₃(3)` item uses the form of §3.3, the graph-of-isomorphism route uses the order formula of SporadicOrders Layer 0 |
| Dependencies of Layers 2, 3 and 5 against the citations of their items | every supplier citation in lines 266–592, 594–1148, 1313–1586 | Layer 2 adds SporadicOrders Layer 0; Layer 3 adds PrimitiveGroupSocles §1.4, PotentialAutomorphyDworkMotivesPartII §§0.5, 0.7, QuadraticFormInvariantsPartII §0.3; Layer 5 adds CFSGBasicProperties T2, T3, P1 and FiniteGroupInvariants §0.7 | cited at lines 474; 917 and 1034, 680 and 704 and 726, 1107 and 1119; 1379, 1566 | each added entry is cited by an item; one citation still unlisted (N02) |

The rows for all other statements stand as in the previous review, of `8716034`: the diff changes no statement and no Lean line.

- Source locators checked against the text: 1. The seeded sample falls in the changed passages only at §5.5, whose one locator (Kantor, §5, proof of Theorem 3, p. 73) is at Kantor1985 lines 276–300: printed page 73, the 3- and 4-transitive groups read off the list of Section 2. The diff adds or changes no locator.
- Library declarations opened at the pin: none new; the diff names no declaration.
- Cross-roadmap citations resolved on main, 8: SporadicOrders Layer 0 (stabilizer chains); PrimitiveGroupSocles §1.4 (multiply transitive groups with a regular normal subgroup); PotentialAutomorphyDworkMotivesPartII §0.5 (finite unitary groups) and §0.7 (uniqueness of Hermitian forms over finite fields); QuadraticFormInvariantsPartII §0.3 (Witt decomposition and cancellation in characteristic two); FiniteGroupInvariants §0.7 (the socle); CFSGBasicProperties Layers 3 (T2), 5 (T3) and 6 (P1). All are on main, so admissible for a revision; each already had a `### From` contract, and the diff adds none.
- §2.4 now needs §3.3: §3.3 needs §§1.1 and 1.3 only, so the forward reference creates no cycle; the Dependencies of Layer 2 already stated it.
- Automatic checks: all passed. Dependency check: `depcheck: 51 roadmaps, 230 edges, 0 problem(s)`; no UPWARD or CYCLE line. No change outside the folder.
- Elaboration: `lake env lean` on `Suggested.lean` gives 37 `sorry` warnings and nothing else; the file is unchanged since `8716034`.
- Title and description read against the full change from main (462 lines; one heading added, three Lean declarations added and two restated, no layer removed or retitled): each sentence agrees with the head. The 19 new lines add no supplier and drop none (they list suppliers the contracts already had), so the description leaves nothing unstated.

Overlap check: read PrimitiveGroupSocles, CFSGBasicProperties, CFSGStatement, ReductiveGroups, LocalFiniteGroupTheory. The socle: FiniteGroupInvariants §0.7, cited; regular normal subgroups and Burnside's theorem: PrimitiveGroupSocles, cited; simplicity of the unitary, Suzuki, Ree and sporadic groups: CFSGBasicProperties, cited; the index: CFSGStatement, cited; the general Bruhat decomposition: ReductiveGroups Layer 7, cited as an alternative; LocalFiniteGroupTheory shares nothing with the change. Ownership against open pull requests was checked through the overlap facts only (none reported).

Source independence: changed passages only; 5 changed passages compared with 0 sources, since each is a list of section and roadmap names and restates no source; largest share CameronClassicalGroups and Kantor1985, 8 each of about 28 in-text locators, as in the previous review; the diff adds, removes and reorders no layer, so the arrangement was not compared. DixonMortimer1996, Huppert–Blackburn III, Cameron 1981, Cameron's *Permutation Groups*, Liebeck 1987 and Liebeck–Praeger–Saxl 2010 could not be read.

Research link: Layer 5 states the classification of the finite 2-transitive groups (Cameron 1981; Curtis–Kantor–Seitz 1976; Hering 1974, 1985; Liebeck 1987), and §3.5 identifies the Ree groups of Kemper–Lübeck–Magaard 2001 and Tits 1960 with the classification index. This rests on the README's References.

## Not verifiable

- DixonMortimer1996, Huppert–Blackburn III, Cameron 1981, Cameron's *Permutation Groups* (Table 7.4), Liebeck 1987 and Liebeck–Praeger–Saxl 2010 (cited in §§2.4, 3.3, 3.6, 5.1, 5.3): not among the roadmap's readable sources; the change cites none of them.
- The seeded sample outside §5.5 was not reopened against the sources: the change touches only the *Needs* and Dependencies lines of those sections, which carry no locator.

Automatic checks set aside as false positives: none failed. One lead for the operator: the citation resolver lists `AlmostSimpleRow.isSimpleGroup_socle` as found nowhere, though `Suggested.lean` declares it.

## Source issues

- none

## For the human reviewers

- Licence: README §3.5 and the Ree definitions of `Suggested.lean` reproduce the matrix entries of KemperLuebeckMagaard2001 lines 207–227, cited; the README says the same generators are in GAP's `grp/ree.gi`, a GPL-licensed file.
- Licence: the description says the changes were written from a Lean implementation of this roadmap by GPT-6.2 (Codex); it is not in the pinned libraries, and `Suggested.lean` was not compared with it.
- Not tested: the tables of §5.1 (Cameron 1981; *Permutation Groups*, Table 7.4) and §5.3 (Liebeck 1987) could not be read, so reuse was not checked; the change does not touch them.
