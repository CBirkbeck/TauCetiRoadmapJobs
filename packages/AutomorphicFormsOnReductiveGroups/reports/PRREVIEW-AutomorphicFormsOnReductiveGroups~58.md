# Review of AutomorphicFormsOnReductiveGroups (pull request #4629 at 7bbc75a)
**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since `d6ad8f0`, and this round reads the pull request's title and description against the folder's change and this head. What the description says of this roadmap's own change agrees with the 47 changed lines, and it now states an order against #3027 and #4856. Accepted with two small corrections, neither blocking: the description's account of the clash with #4856 no longer matches that pull request's head, and the pinned Tau Ceti already proves the one theorem `Suggested.lean` states. No format note; nothing is left for a human to decide.

## C01 — The description's sentence on #4856 describes an earlier head of that pull request

A maintainer who rebases one of the two on the other is told to expect one clash and meets ten. The description says: "#4856 keeps the two gap citations of Layer 2's Dependencies, which this pull request replaces, and appends sentences to that paragraph, the one place in this roadmap where the two conflict."

A trial merge of this head with #4856 at `453ffe3` (common base `05dde72`) gives nine conflicts in `TauCetiRoadmap/AutomorphicFormsOnReductiveGroups/README.md` and one in `Suggested.lean`. #4856 no longer keeps the gap citations: it replaces them by the pinned Tau Ceti declarations (`Representation.IsGFinite`, `Representation.gFiniteSubmodule`, `ContRepresentation.dense_gFiniteSubmodule`) where this pull request names CompactGroupsPartII §2.1. The places are: the paragraph of How to read the build on the topology-free predicate; §2.1's opening paragraph, its table, the sentence on the Banach theorem's inputs and its *Needs:* paragraph; Layer 2's Dependencies; the Downstream consumers paragraph on §2.1; one paragraph of Scope and ownership; the contract paragraph for CompactGroupsPartII §2.1; and the module docstring of `Suggested.lean`, where #4856 also drops the file's one theorem.

Text that would be right: "#4856 replaces the citations of `gap:banach-gfinite-density` by the pinned Tau Ceti declarations where this pull request names CompactGroupsPartII §2.1, and drops the theorem of `Suggested.lean`; the two conflict in How to read the build, §2.1 (three passages and the *Needs:* paragraph), Layer 2's Dependencies, the downstream consumers, Scope and ownership, the contract paragraph for §2.1 and the module docstring." The sentence on #3027 (head `5181fd7`) still holds: eight conflicts in the README, at the places it lists, and one in the docstring.

## C02 — The pinned Tau Ceti proves `compactFinite_dense_locallyConvex`, so the file's one statement asks an implementer for nothing

`Suggested.lean` states §2.1's locally convex density with `sorry` (line 47), and §2.1 does not say that the library has it. At the pin (Tau Ceti `f98bd9c`), `ContRepresentation.dense_gFiniteSubmodule_of_locallyConvexSpace` in `TauCeti/RepresentationTheory/Compact/LocallyConvex/GFiniteDensity.lean` proves density of `π.toRepresentation.gFiniteSubmodule` for a compact group, real or complex scalars and a complete Hausdorff locally convex space, assuming only that each orbit map `g ↦ π g v` is continuous. A probe copy of the statement closes from it: joint continuity gives orbit continuity by composing with `k ↦ (k, v)`, and the set of the statement equals the submodule's carrier by `Representation.mem_gFiniteSubmodule` and `Representation.isGFinite_iff`. The hypothesis `[T2Space K]` is not used.

The text was not changed in this round, so this does not block. The repair that keeps the record: §2.1 keeps its statement and names the declaration on a line `` *In Tau Ceti:* `ContRepresentation.dense_gFiniteSubmodule_of_locallyConvexSpace` ``; `Suggested.lean` drops the restatement and its docstring says that the pin proves the headline of §2.1. (#4856 makes this change; see C01.)

## Deferred findings

- D01 — stands

## Previous findings

The previous report (of `d6ad8f0`) had no finding; its small correction is accounted for here.

- C01 — repaired, with one clause now out of date: the description says "#3027 and #4856 also change this README … In each pair the second to merge is rebased on the other"; its account of the #4856 clash is C01 above.

## Verified sound

| Statement | Instances | Values computed | Result |
|---|---|---|---|
| `compactFinite_dense_locallyConvex` (§2.1; touched by C02) | probe against the pin; `K = 1` | probe elaborates with no error from the pinned theorem; for trivial `K` each orbit span is `ℂv`, the set is all of `E`, dense | true; already proved at the pin (C02) |
| Same statement, hypotheses | joint continuity against orbit continuity | `k ↦ (k,v)` continuous, so joint ⇒ orbit continuity; the pinned theorem has no `T2Space` on the group | Lean hypotheses are at least the pin's; no change needed for truth |
| §4.1 *Needs:* (named in the description): in characteristic zero an algebraic subgroup of `𝔾_a` is trivial or `𝔾_a` | `k = ℚ`; control `k = 𝔽_p` | additive polynomials in char 0 are `cX`: kernel `0` or all; char `p`: `X^p` has kernel `α_p`, neither | true as stated; the characteristic hypothesis is needed |

The rows of the previous reports for untouched statements stand as in the previous review, of `d6ad8f0`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §4.1 *Needs:* (named in the description) | ReductiveGroups §5.1 | yes, at this head ("5.1 Unipotent groups") | yes | as in the previous review |
| Downstream consumers (named in the description) | AutomorphicGaloisRepresentationsPartII §AG2.0.9 | yes, on `main` ("AG2.0.9 Rationality of the good Hecke polynomials") | yes | consumer of §5.7's rationality |
| §2.1 and its contract (named in the description) | CompactGroupsPartII §2.1 | yes, on `main` ("2.1 G-finite vectors in Banach representations") | yes | as in the previous review |
| §2.2 and its contract (named in the description) | LieHighestWeight §9.2 | yes, at this head ("9.2 Reductive enveloping centers and the actual invariant maps") | yes | as in the previous review |

- Pull request text: the live description was read in full (65,022 characters; three passages name this roadmap). Against the folder's change from the merge base `05dde72` (README 39 lines, `Suggested.lean` 8 lines, 0 headings and 0 declarations added or removed, 8 layers on both sides): "no layer is divided" holds; the §4.1 *Needs:* change, the Milne reference (README line 1426) and the consumer citation of §AG2.0.9 (line 1349) are as described; no `gap:` token remains in the README. The title describes the pull request as a whole.
- Trial merges at this head: #3027 at `5181fd7`, 8 README conflicts and 1 in `Suggested.lean`, as the description says; #4856 at `453ffe3`, 9 and 1 (C01); #5417 reported as merging cleanly.
- Library declarations opened at the pin: 3 (`ContRepresentation.dense_gFiniteSubmodule_of_locallyConvexSpace`; `Representation.IsGFinite` and `Representation.gFiniteSubmodule` in `TauCeti/RepresentationTheory/GFinite.lean`).
- Source locators opened: 0 this round; no target of the seeded sample lies in a changed passage, since the folder did not change.
- Cross-roadmap citations resolved: 4 (the table).
- Changes outside the folder: every path the pull request changes lies in a roadmap folder or family index it owns.
- Automatic checks: all passed (the bare `import Mathlib` note is not a remark). Dependency check: `depcheck: 43 roadmaps, 151 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `TauCetiRoadmap/AutomorphicFormsOnReductiveGroups/Suggested.lean` gives the single `sorry` warning (47:8). D01 checked: CompactGroupsPartII's consumer entry on `main` (lines 1351–1357) still has the sentence on the supplier gap; that folder is not among this pull request's.

Overlap check: read AutomorphicSpectralTheory, AutomorphicLFunctionsAndLocalFactors, GL2AutomorphicRepresentationsAndTransfer as in the previous review; nothing shared. No id cited here is dropped by an open pull request and this pull request drops none here; #3027 and #4856 conflict with this head in this folder and the description states the order (C01 for the extent).

Source independence: changed passages only; the folder did not change since `d6ad8f0`, so 0 passages compared; largest share Bernstein–Krötz, 22 of about 90 named locators (count carried from the earlier review); no layer added, removed or reordered, so contents not compared.

Research link: Layer 2's Casselman–Wallach globalization follows Bernstein–Krötz (2014); Flath factorization (§3.5) and Clozel's rationality theorem (1990, §5.7) feed the rationality argument of Allen–Calegari–Caraiani–Gee–Helm–Le Hung–Newton–Scholze–Taylor–Thorne (2023, §7.1) that AutomorphicGaloisRepresentationsPartII §AG2.0.9 states. Rests on the README's references and §AG2.0.9 as read.

Scope: mainstream mathematics — automorphic forms and real reductive groups: Bernstein–Krötz, Israel J. Math. 199 (2014); Vogan, Ann. of Math. 120 (1984); Kostant, Ann. of Math. 74 (1961); Lapid, Israel J. Math. 112 (1999), venues verified in Crossref's records; Borel–Jacquet and Flath, Proc. Sympos. Pure Math. 33 (1979), as the README gives them. No cited author is the pull request's author.

## Not verifiable

- Borel–Jacquet, §1.1, p. 189 and §4.1, p. 194 (untouched text): no readable copy, as in the previous reviews.
- The printed page numbers 285 and 299 of the Milne locators: the theorem numbers were read in the text earlier, the printed pages were not read from the pages themselves.
- The description's totals for the whole pull request (the section-check counts) were not recounted.

## Source issues

- none

## For the human reviewers

- none
