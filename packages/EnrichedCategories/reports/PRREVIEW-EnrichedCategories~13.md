# Review of EnrichedCategories (pull request #5440 at 928ca29)

**Verdict:** accepted

**Summary.** Accepted. The folder is unchanged since the head the previous review read, and the description now says how EnrichedCategories differs from the folder approved earlier: each of its four bullets was read against the README at this head and is accurate, as is its closing sentence that no definition or theorem changes and `Suggested.lean` is untouched. There is no finding and no small correction; one format note is carried over, not blocking. Kelly–Lack and Hovey remain unread, which, with the licence status of the journal's site, is left to the human reviewers.

## N01 — Four names in code font in §4.1.1 are declared nowhere

`HasTensor K X`, `HasCotensor K X`, `HasTensors V C` and `HasCotensors V C` (§4.1.1, line 232) are in code font like the declared names of Layer 1, but `Suggested.lean` does not declare them, so a reader who searches for them finds nothing. Writing them as proposed names ("classes we call …") would tell the two kinds apart.

## Questions for the author

- §7.2.2 (line 398) takes from Kelly–Lack, Prop. 2.4 an uncountable regular `κ` with `V` locally κ-presentable, `𝟙_ V` κ-presentable and κ-presentable objects closed under `⊗`, for `V` not assumed symmetric. Does Prop. 2.4 state it without symmetry? The article could not be read (below). The fact holds at this generality by a direct argument, so only the wording of the citation is in question.

## Previous findings

- C01 — repaired: the description now has the paragraph "EnrichedCategories differs from the folder approved in #4664 as follows", with four bullets (§1.3.1 locator, first Check of §7.2, needs line of §8.1.4 and "From Tau Ceti", Scope and GeneralizedCohomology §G2.11) and "No definition or theorem of the README changes".
- N01 — not repaired: §4.1.1 (line 232) is unchanged; written again above as a format note.
- The question on Kelly–Lack, Prop. 2.4: the text is unchanged and the question stands.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| Description, bullet 1 ↔ §1.3.1 (lines 128–135) | one-object Ab-categories `f : R → S`; `ℤ → ℚ` | `f` bijective: `G = conj_u ∘ f⁻¹` a ring map, `GF ≅ 1` via `u`; `ℤ → ℚ`: hom map not iso, no equivalence | bullet matches the README; clause true | none |
| Description, bullet 2 ↔ first Check of §7.2 (lines 426–428) | `V` sets, graph with one loop, `κ = ℵ₀` | free category has hom `ℕ`, infinite, so `T` does not preserve finitely presentable graphs; uncountable `κ` needed; small categories still locally finitely presentable | bullet matches; Check true | none |
| Description, bullet 3 ↔ needs line of §8.1.4 (lines 465–467), "From Tau Ceti" (lines 561–565) | declarations at the pin; search for a closed instance | `koszulSymmetricCategory` in `Algebra/Homology/Monoidal/Braiding.lean`; `tensorLeftInternalHomComplexAdjunction` in `Algebra/Homology/InternalHomComplex/Adjunction.lean`; `MonoidalClosed` on cochain complexes: 0 hits in either library | bullet matches | none |
| Description, bullet 4 ↔ Scope (lines 516–524) | GeneralizedCohomology on main | §2.11 "Enriched, quasicategorical and monoidal foundations (G2.11)" present; README sentence names §3.2.1, §3.3.1, §6.2.1 | bullet matches | none |
| Description, closing sentence | commits of the folder since the combining commit | one commit, README only, 19 insertions and 6 deletions, all in the four places listed; `Suggested.lean` 0 lines | true | none |
| Description, "Seven new roadmaps … EnrichedCategories (with its own `metadata.toml`)" | folder against the base | folder absent on the base; 3 files added (README 597, `Suggested.lean` 231, `metadata.toml` 1 lines); 36 headings, 17 declarations added, 0 removed | true | none |
| §4.1.1 names (N01) | `Suggested.lean` | `HasTensor`, `HasCotensor`, `HasTensors`, `HasCotensors`: 0 declarations | form | N01 |

The rows for the untouched statements stand as in the previous review, of `efc5d69`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| (no section changed) Downstream consumers | Parts MonoidalModelCategories, EnrichedHomotopyTheory, BousfieldLocalization, this pull request at this head | yes | their "From TauCetiRoadmap.EnrichedCategories" contracts list exactly the sections this README names (§1.3.1, §2.2.1, §4.2.1, §4.2.2; §1.2.2, §3.2.1, §4.2.3, §6.2.1, §7.1.1, §7.1.2, §7.2.1–§7.2.3; §4.2.1, §4.2.2, §6.2.2) | consumers; re-read because those folders changed since `efc5d69` |

- Change since `efc5d69`: the folder differs by 0 lines. Five files changed in sibling folders of this pull request; the only ones touching this roadmap are in Part EnrichedHomotopyTheory, whose `Suggested.lean` no longer imports this roadmap's module (no `.lean` file imports it now) and whose citations of this roadmap's sections are unchanged.
- Library declarations opened at the pin: 2 (the two Tau Ceti names of §8.1.4), plus a search of both libraries for a `MonoidalClosed` instance on cochain or homological complexes (none).
- Cross-roadmap citations resolved: GeneralizedCohomology §G2.11 on main; the three consumer contracts at this head.
- Dependency check: `depcheck: 35 roadmaps, 147 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed; the one note (a bare `import Mathlib`) is form only. The pull request changes nothing outside this folder, the ModelCategoryTheory folders and their family index.
- Elaboration: `lake env lean` on `Suggested.lean` gives six `sorry` warnings (lines 140, 192, 200, 209, 217, 225, all theorems) and no error; no `set_option`.
- Title: names the Model Category Theory family and the seven combined pull requests; the description's list supplies EnrichedCategories as a roadmap of its own. Nothing in either contradicts this head.

Overlap check: read GeneralizedCohomology, ModelCategories and WeakFactorizationSystems on main (the overlap lists are unchanged: no shared pull request, no dropped id, no close roadmap by results); GeneralizedCohomology §G2.11 plans the simplicial case of §3.2.1, §3.3.1, §6.2.1, this roadmap owns the general base and the Scope says so; Part ReedyCategories owns the set-weighted `W ∗_A X`. Nothing else shared.

Source independence: changed passages only: the folder has no changed passage, so 0 passages compared this round; the previous review's comparison stands (18 passages with 3 sources, none shared; largest share Kelly, 31 of 44 locators; contents compared with Kelly: independent). No layer was added, removed or reordered. Kelly–Lack and Hovey could not be read.

Research link: Layer 7 is the categorical input of Muro (2015) and Lurie, HTT §A.3.2, for the Dwyer–Kan model structure on enriched categories, with Kelly–Lack (2001) for local presentability; Layers 1–6 are Kelly's (1982, reprint 2005) theory that Parts MonoidalModelCategories and EnrichedHomotopyTheory use. Rests on the README's references and on Kelly, Muro and HTT as read.

## Not verifiable

- That the folder at the combining commit equals the folder approved in #4664: that pull request's head was not among the texts available; the description's differences were checked against the commits of this pull request.
- Kelly–Lack, Prop. 2.4, Thm 3.3, Lemmas 4.2, 4.3, Prop. 4.4, Thm 4.5 (§7.2.2): the journal's host is in no licence class of the source service, and no other legal copy is known.
- Hovey, Defs 4.1.6, 4.1.12, 4.1.13 (§4.2.1): AMS monograph, no legal copy.
- Dwyer–Kan, §7 (§7.1.2): paywalled, recorded as uncertified.
- Muro's numbering in the journal version: only arXiv v4 was read.

## Source issues

- none

## For the human reviewers

- **Licence.** The Kelly reprint and the Kelly–Lack article are on the journal's own site, tac.mta.ca. The source service holds a copy of the reprint from that host but classifies the host in no licence class, so Kelly–Lack could not be fetched.
- **Not tested.** Kelly–Lack (six locators, all in §7.2.2) and Hovey (three definitions in §4.2.1) could not be read; wording was not compared with them.
- **Scope.** The folder differs from the one approved in #4664 in four places of the README (25 lines), which the description now lists. Whether the earlier approval carries over is yours to decide.
