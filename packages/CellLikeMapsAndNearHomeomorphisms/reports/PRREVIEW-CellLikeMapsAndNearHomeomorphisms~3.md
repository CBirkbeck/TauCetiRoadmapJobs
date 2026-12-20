# Review of CellLikeMapsAndNearHomeomorphisms (pull request #7209 at a11c053)
**Verdict:** accepted

**Summary.** Accepted: the folder is unchanged since the head the previous review accepted, and the pull request's title and description, read against this head, say nothing the head contradicts and leave no change of this folder unstated; the one small correction of the previous review (the sentence on imports) is repaired. There are one small correction (the folder's `metadata.toml` lacks the `core = true` line) and three format notes carried over, none blocking. Nothing is left for a human to decide.

## C01 — `metadata.toml` does not say that the roadmap is core

`TauCetiRoadmap/CellLikeMapsAndNearHomeomorphisms/metadata.toml` holds the single line `topic = "math.GN"`. The repository's README on main, under "Filing a roadmap", asks a roadmap in topology to add `core = true` after its topic, and the general topology roadmaps on main do so (for example `TauCetiRoadmap/ArcwiseConnectedness/metadata.toml`). Workers that choose a roadmap for themselves choose among the core ones only, so without the line this roadmap is passed over. Add the line `core = true` under the topic.

## N01 — Sections 2.2, 3.1, 3.2, 4.1 and 4.3 carry no source locator

As in the previous review: these five sections give no locator at their claims, although the References list the two books of Sakai and van Mill's Chapter 7 that treat them. A locator at each claim would let a reader check the hypotheses.

## N02 — The local copy of the ANR predicate orders its binders differently from the supplier's

`AbsoluteRetracts.IsAbsoluteNeighborhoodRetract` (`Suggested.lean` line 36) states `∃ U hU r, IsOpen U ∧ …`; the supplier's file and the copies in `HilbertCubeAndZSets` and `HilbertSpaceManifolds` state `∃ U (_ : IsOpen U) hU r, …`. The two are equivalent. No file imports two of them at this head, so nothing depends on it; the supplier's order would make the bodies identical.

## N03 — In the Checks of §3.2 the fold has one fibre that is a single point

Line 384 says of the squaring map and of the fold of `[0, 1]` that "their fibres have two points". The fold's fibre over `0` is one point; "each has fibres with two points" says what is meant.

## Previous findings

The previous report had no finding (R); its small correction and format notes are accounted for here.

- C01 — repaired: the description now reads "those of `CellLikeMapsAndNearHomeomorphisms` and `HilbertCubeManifolds` import Mathlib and `TauCeti.Topology.Homotopy.MappingCylinder`", which is what lines 3–4 of `Suggested.lean` import.
- N01 — not repaired: §§2.2, 3.1, 3.2, 4.1, 4.3 still have no locator (N01 above).
- N02 — not repaired: line 39 still reads `∃ (U : Set Z) (hU : range e ⊆ U) (r : C(U, X)), IsOpen U ∧ …`; its consequence is gone, since no file imports two copies (N02 above).
- N03 — not repaired: line 384, "their fibres have two points" (N03 above).

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Description: imports of the five `Suggested.lean` files | header of each file at this head | AbsoluteRetractsAndExtensors: Mathlib + 4 Tau Ceti modules; this folder and HilbertCubeManifolds: Mathlib + `TauCeti.Topology.Homotopy.MappingCylinder`; the other two: Mathlib alone; no roadmap module imported | description true | none |
| Description: "restates the predicates of its suppliers" | this folder's namespace `AbsoluteRetracts`, lines 30–65 | 5 definitions (ANR, AR, open cover, `𝒰`-close, `𝒰`-homotopic); ANR body equivalent to the supplier's line 39–43 (`IsOpen U` moved from binder to conjunct) | description true | N02 |
| Description: "No existing roadmap is changed"; "adds five roadmaps" | diff against the merge base | 15 files, all added, 3 in each of the 5 folders; none of the 5 folders is on main; 0 paths outside them | description true | none |
| Description's bullet for this roadmap | the 11 section headings; the supplier contracts | each topic named is a section (§§1.1–1.4, 2.2, 3.1, 3.2, 4.1, 4.3); suppliers AbsoluteRetractsAndExtensors, AlgebraicTopology §8.11, FourManifolds §3.2 are exactly the three `From TauCetiRoadmap.*` subsections | description true | none |
| §4.3 against the supplier's changed §3.4 (cone of the empty space is a point) | `f⁻¹y = ∅` | fibre of `MappingCylinder f → Y` over `y` is the cone on `∅`, one point `mkBase y`: cell-like; agrees with the supplier's new sentence | holds | none |
| §4.1, §4.2 against the supplier's changed §§3.2, 3.3 | Hanner's domination statement; nerve domination; the characterisation's new universe clause | §3.2 statement unchanged (locator added); §3.3 first item, the one §4.2 uses, unchanged; universe clause is on the characterisation only, which this roadmap does not cite | holds | none |
| §3.1 against the supplier's changed §1.2 (ball radii) | `ℕ → unitInterval` | still listed as an AR in §1.2; the change is to balls only | holds | none |

The rows of the previous review for the untouched statements stand as in that review, of `a823b94`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 3.1 | AbsoluteRetractsAndExtensors §1.2 | yes (this pull request, changed since `a823b94`) | yes | `ℕ → unitInterval` an AR, unchanged |
| 4.1 | AbsoluteRetractsAndExtensors §3.2 | yes (changed) | yes | Hanner's domination theorem, statement unchanged |
| 4.2 | AbsoluteRetractsAndExtensors §§3.2, 3.3 | yes (changed) | yes | domination by the nerve of a locally finite cover, unchanged |
| 4.3 | AbsoluteRetractsAndExtensors §3.4 | yes (changed) | yes | mapping cylinders; the added cone sentence agrees with the empty-fibre case |

No section of this folder changed; the rows are for the cited supplier sections that changed. The other citations stand as in the previous review.

- Folder diff since `a823b94`: 0 lines. Supplier `AbsoluteRetractsAndExtensors` changed in its Conventions and §§1.2, 1.4, 3.1, 3.2, 3.3, 3.4, 4.3; the 11 sections this roadmap cites (§§1.1–1.3, 2.1–2.4, 3.2–3.4, 5.1) all exist at this head with the statements used.
- Description: 7 sentences bearing on this folder or on the whole pull request checked against the head; none contradicted, no change of this folder left unstated (it adds the roadmap; nothing removed or renumbered).
- Dependency check: `depcheck: 53 roadmaps, 180 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Section check: `sections: 0 finding(s)` against the merge base.
- Automatic checks: all passed on this head. Elaboration of `Suggested.lean`: 16 `sorry` warnings and nothing else.
- Overlap: no other open pull request changes this roadmap, none drops an id it cites.

Overlap check: read WhiteheadTorsionAndSCobordism, TopologicalManifolds, PeanoContinuaAndHahnMazurkiewicz, MetrizationTheorems, DiffeomorphismGroupsOfThreeManifolds (open) and ImplicitAtlases (main), as in the previous review; nothing shared (the lists are the same and the folder is unchanged).

Source independence: changed passages only: none (0 changed lines), so 0 passages compared; the previous review's comparison stands (9 passages with 3 sources, none shared; largest share Torunczyk1981, 4 of 18 locators; contents independent). The books of Sakai and van Mill were not readable.

Research link: Layers 1–4 are the tools of Toruńczyk's characterisations of Hilbert cube and Hilbert space manifolds (Toruńczyk 1978, 1981, corrected 1985) and of cell-like approximation between ANRs (Haver 1975; Lacher 1977). This rests on the README's Summary and on Torunczyk1981 §§1–2, where Theorem 1.5 is applied.

Scope: mainstream mathematics — headline sources: Toruńczyk, Fund. Math. 111 (1981), 125 (1985), 101 (1978), venue read from the journal's own scans; Haver, Pacific J. Math. 58 (1975); Brown, Proc. AMS 11 (1960); Stone, Proc. AMS 7 (1956), as cited, not re-read. General topology; no source by the pull request's author.

## Not verifiable

- Nothing new this round: no locator changed. The texts the previous review could not read (van Mill 1989; Brown 1960; Stone 1956; Lacher 1977; Haver 1975; the two books of Sakai) remain unread.

## Source issues

- none

## For the human reviewers

- none
