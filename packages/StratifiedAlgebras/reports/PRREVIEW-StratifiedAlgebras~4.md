# Review of StratifiedAlgebras (pull request #3393 at 489f689)
Folder: `TauCetiRoadmap/RepresentationTheory/StratifiedAlgebras/`
**Verdict:** accepted

**Summary.** Accepted: no finding, no small correction and no format note. This is an incremental re-review of 0 changed lines since `489f689`; the round read the pull request's title and description against the head, and every sentence that can be checked against the files holds (a new roadmap, four admitted and four proved theorems, the sections named, the pinned toolchain, the link count). Left for the human reviewers, as before: S4.4 and the Artin form of the reciprocity in S1.3 rest on the README's own argument, and [Fri04] could not be read.

## Previous findings

- none: the previous report, of this same head, has no finding, no small correction and no format note; the folder has not changed since.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| Lean `globalDimension_le_one_iff_forall_linearOrder` (S8.3), cited by the description as an admitted target | zero ring; `k`; `k[ε]/(ε²)`; path algebra of `1 → 2`; two-vertex algebra with `pi = 0` | zero ring: no simple, `I` empty, both sides hold. `k`: kernel 0, empty flag, gldim 0; both hold. Dual numbers: `Δ = A`, `ε` a nonzero non-iso endomorphism, gldim ∞; both fail. | consistent in each instance | none |
| the same, both directions on two labels | `1 → 2` with both total orders; `pi = 0` algebra with `1 < 2` | `1 → 2`: `1<2` gives `Δ = L₁, L₂`, kernel `L₂ = Δ(2)`; `2<1` gives `Δ = P₁, L₂`, `End = k`; gldim 1. `pi = 0`: `Δ(2) = P₂`, `End = ⟨e₂, ip⟩`, `(ip)² = 0`; gldim 2 | iff holds: QH for all orders with gldim 1; one order fails with gldim 2 | none |
| Description: "four admitted statements … have proofs" | count in `Suggested.lean` | 8 `theorem`s; `sorry` at lines 137, 158, 165, 171 (S6.2, S2.3, S8.3, S8.4); `moduleTrace_le_ker_iff`, `standardKernel_le_ker_iff`, `essentialLE_le`, `essentialLE_antisymm` proved | description agrees with the head | none |
| Description: semisimple and nonsplit examples; S8 calculations | README S4.4, worked examples, S8 | `𝕜 × 𝕜` with one versus two strata in S4.4; the `ℝ`/`ℂ` triangular algebra with `2 · 1 = 1 · 2`; `Δ₁ = P₁, Δ₂ = L₂` and the `S_k(2,2)` corner of dimension five in S8 | description agrees with the head | none |
| Description: "all 14 relative links and anchors"; "Lean 4.36.0-rc2"; "at `489f689`" | README links, toolchain file, head | 15 relative links, 14 distinct targets, all present on main with their anchors; toolchain `v4.36.0-rc2`; head `489f689` | description agrees with the head | none |

The rows for the untouched statements stand as in the previous review, of `489f689`.

- Pull-request text: title and every paragraph of the description read against the head and the folder's change (637 lines added, 24 headings, 19 declarations, nothing removed); no sentence contradicted, no removal, renumbering or dropped supplier to state.
- Cross-roadmap citations resolved on main: ArtinAlgebras §7.2 and §7.5, QuiverRepresentations §4.1, StablePeriodicCurved §2.7, EtaleDualityAndPerverseSheaves §2.2, TiltingTheory T0.3; the description's supplier pull request is the TiltingTheory roadmap, now on main.
- Elaboration: `Suggested.lean` elaborates with four `sorry` warnings and the output of its one `#check`; nothing else.
- Automatic checks: all pass on this head. Dependency check against the candidate merge order: `depcheck: 35 roadmaps, 262 edges, 0 problem(s)`; no UPWARD or CYCLE line. The pull request changes only the two files of the folder.
- Source locators: none rechecked; no passage changed and the seeded sample falls in no changed passage.
- Overlap check: read TiltingTheory, ArtinAlgebras, NoncommutativeFlatness, QuiverRepresentations, SpeciesAndHereditaryArtinianRings, BiserialAlgebras; nothing shared. No other roadmap, on main or open, states quasiheredity, heredity chains, stratifications, Ringel duality or essential orders; TiltingTheory says it does not depend on a highest weight roadmap.

Source independence: changed passages only; no passage changed, so 0 passages compared with 0 sources; largest share KR17 and Fri04, 8 each of about 90 locators; no layer added, removed or reordered, so the arrangement stands as compared before (KR17: independent); Fri04 could not be read.

Research link: The targets are the theory of Cline–Parshall–Scott 1988, Dlab–Ringel 1989/1992 and Ringel 1991, its stratified extensions (Ágoston–Happel–Lukács–Unger 2000, Frisk–Mazorchuk 2006) and current work on essential orders and recollements (Krause 2017, Flores–Kimura–Rognerud 2022, Conde–Külshammer 2026); README references and the texts read.

## Not verifiable

- The description's continuous-integration run and its "topic validator, its six tests": not opened; they are the author's process, and the build was repeated here instead.
- [Fri04] (S1.2 table, S1.3, S1.4, preorder parts of S5.2 and S5.3): the journal's host is in no licence class for the sources service.
- [MSX], [DRQ89], [R91], [CPS88], [APT], [DR92], [Fri07]: not readable from a legal place; no passage citing them changed.

## Source issues

- none

## For the human reviewers

- Scope: S4.4 (least order on fixed strata) and the Artin-algebra reciprocity of S1.3 rest on a proof route of the README's own; the README says [Fri07] and [FKR] do not contain them. The route was checked by hand in an earlier review.
- Licence: [DRQ89] and [R91] link the DOI and a Bielefeld University Library record on `noah.nrw`; [Fri04] links the journal's article page; [MSX] links a copy on a coauthor's site. The first two hosts could not be classified.
- Not tested: [Fri04] shares the largest count of locators (8, with KR17) and could not be read; wording and arrangement were not compared with it.
- The description says OpenAI Codex adapted an AI-assisted draft and prepared this revision, and asks for subject-area review of S4.4 and the S8 recognition interfaces.
