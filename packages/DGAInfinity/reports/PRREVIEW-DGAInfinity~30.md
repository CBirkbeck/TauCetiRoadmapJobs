# Review of DGAInfinity (pull request #6850 at 3b71ffd)

**Verdict:** accepted

**Summary.** An incremental re-review of the two lines changed since `0ce4487`, and a reading of the pull request's title and description against this head. The one change makes the route of §5.7 point to §§2.4 and 5.1 for strictly unital right `A∞` modules, which is where they are defined; it is correct and touches no statement. The description now names the single supplier addition (§5.7, end of Layer 5, cited from 9.1 of the new roadmap) and agrees with the head. No findings: accepted, with two format notes carried over from the earlier review, none blocking. Nothing is left for a human to decide.

## N01 — The *Needs:* line of §5.7 (line 1273) ends "Tau Ceti as above", but the section names no Tau Ceti declaration

It could name what the route uses, `TauCeti.AInfinityRightModule.yonedaHomotopyEquiv` (behind the quasi-full-faithfulness step) and `TauCeti.DGTwistedObject.isTriangulated_oneSided` (through §5.4), or say "Tau Ceti as in §§2.4, 5.4".

## N02 — A suggested extra Check: the one Check of §5.7 has `m_n = 0` for `n ≥ 3`, where §5.4 already decides everything

One that uses the higher operations: the inclusion `Y → Cone(f)` is closed in `tw A` because, in Keller's formula for the twisted `m₁`, the two `m₂` terms cancel and every term `m_n(…, e, …)` with `n ≥ 3` vanishes by strictness of the identity; with merely homotopy identities it need not be closed.

## Previous findings

The previous report (of `0ce4487`) had no finding (no R01); its small corrections and format notes stand as follows.

- C01 (earlier) — repaired: the description now reads "Supplier addition: `TauCetiRoadmap/DGAInfinity` §5.7, the triangulated homotopy category of `A∞` twisted objects, at the end of Layer 5, cited from §9.1 of this roadmap; nothing else in that folder changes."
- C02 (earlier) — repaired: line 1263 now reads "The DG category of strictly unital right `A∞` modules (§§2.4, 5.1) is closed under shifts and under cones"; §5.1 (line 1100) defines strictly unital `A∞` modules. No new problem.
- N01 (earlier) — not repaired: "*Needs:* §§2.3–2.4, 5.1–5.2, 5.4; Tau Ceti as above." It is N01 above.
- N02 (earlier) — not repaired: §5.7 has the one Check, with only `m₂` nonzero. It is N02 above.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| §5.7 route, first step: strictly unital right `A∞` modules form a DG category closed under shifts and cones (the sentence the changed pointer sits in) | pointer targets §2.4 (line 661) and §5.1 (line 1100); `A = k` a field with only `m₂`; cone of `id` on `k` | §2.4: right modules and their DG category, no unitality; §5.1: "define strictly unital `A∞` modules"; for `A = k` these are complexes of `k`-spaces, cone of `id_k` is `k ⊕ k[1]` with invertible block, contractible | pointer correct, statement holds | none |

The rows for the untouched statements stand as in the previous review, of `0ce4487`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| DGAInfinity §5.7 | DGAInfinity §2.4 | yes | yes | right `A∞` modules, their DG category, the Yoneda functor |
| DGAInfinity §5.7 | DGAInfinity §5.1 | yes | yes | strictly unital `A∞` modules; `D_∞(A)` over a field |
| TriangulatedGenerationAndDecompositionsDictionary 9.1 | DGAInfinity §5.7 | yes | yes | triangulated `H⁰(tw A)`, cone triangles, the full-subcategory clause; the consumer's supplier list says the same |

- The diff since `0ce4487`: one line of `TauCetiRoadmap/DGAInfinity/README.md` (line 1263), a section pointer; no heading, statement, source, Check or Lean declaration changes; nothing changed outside the folder since `0ce4487`.
- The pull request's text against the head: title and description read in full. The supplier-addition sentence agrees with the head (one heading added, "### 5.7", placed after §5.6's Checks and before `### Examples` of Layer 5; 33 insertions, 0 deletions against the base; the consumer cites §5.7 in its 9.1, lines 1024, 1042–1048, 1072, and lists it under its DGAInfinity contracts). "Outside the folder the diff has one path" agrees with the diff against the base (the DGAInfinity README and the three files of the new roadmap). No sentence is contradicted by the head and no change of this folder is left unstated.
- Record: no layer or item of the README at the merge base is removed or retitled; insertions only.
- Source locators: none in the changed line; none of the seeded sample's targets lies in the changed or affected text.
- Overlap check: read LocalizationOfDGCategories, DGAndStableInfinityCategories, HochschildHomologyAndHKR, ZigzagPreprojective, RationalHomotopyModels; nothing shared (as in the previous review; the change adds no object). The two other open pull requests that change this folder merge cleanly with this one, and the description's merge-order block names both.
- Automatic checks: all pass. Elaboration of `Suggested.lean` (unchanged): three `sorry` warnings (lines 101, 114, 125), nothing else.
- Dependency check: `depcheck: 45 roadmaps, 158 edges, 0 problem(s)`; no UPWARD or CYCLE line.

Source independence: changed passages only; 1 passage (the pointer on line 1263) compared with 1 source (KellerIntro2001, Sections 4.2 and 7.6), nothing shared; the changed text adds no locator (the 3 locators of §5.7 are KellerIntro2001's); contents not compared, since the diff adds, removes or reorders no layer.

Research link: §5.7 is the `A∞` form of the Bondal–Kapranov envelope; over a field it is Keller's equivalence of `H⁰(tw A)` with `tria A` (Keller 2001, Section 7.5). The consumer states generation of wrapped Fukaya categories (Ganatra–Pardon–Shende 2024) in it. Rests on Keller's text and the two READMEs.

Scope: mainstream mathematics — the added section is Keller, Introduction to A-infinity algebras and modules, Section 7.5 Theorem (Homology, Homotopy and Applications 3 (2001), venue as the README gives it; text read in its arXiv version 2), extending Bondal–Kapranov's DG case; no cited author matches the pull request's author; Tau Ceti already has the DG twisted objects and the `A∞` Yoneda lemma.

## Not verifiable

- none

Automatic checks set aside as false positives: the citation resolver lists the name `TauCetiRoadmap.DGAInfinity.InternalGrading.IsHomogeneous` (README line 235) as declared nowhere, but `Suggested.lean` declares it (line 81, `def InternalGrading.IsHomogeneous` inside the roadmap's namespace); the resolver does not join a dotted declaration name to its namespace.

## Source issues

- none

## For the human reviewers

- none
