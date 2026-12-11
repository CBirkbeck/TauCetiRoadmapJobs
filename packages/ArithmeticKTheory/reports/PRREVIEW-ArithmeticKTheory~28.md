# Review of ArithmeticKTheory (pull request #4811 at e402987)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since `340fcd3`, so this round read the pull request's title and description, as they stand now, against this head. Accepted, with no finding: every sentence of the description that bears on this roadmap agrees with the head, and the new count of 78 closed gap declarations (77 slugs) is the count the READMEs give. One carried format note does not block. Nothing is left for a human to decide.

## N01 — Untouched text: a section label of another roadmap is set in code font

In "From TauCetiRoadmap.EtaleCohomologyFoundations" (line 4803), `VanishingCycles.etaleTateTwists` is the label of EtaleCohomologyFoundations F.0.3, not a declaration of a Lean file or of a pinned library; in code font a reader searches for a declaration and finds none. Plain text would do.

## Previous findings

- The review of `340fcd3` had no finding (no R-numbered remark). Its N01 is not repaired and is repeated as N01. Its question on the count of closed gap declarations is answered by the description as it stands: "A declaration is one roadmap's `gap:<slug>`", 78 declarations carrying 77 slugs, which is what the READMEs show (below).

## Verified sound

| Statement | Instance | Values computed (left side / right side) | Result |
| --- | --- | --- | --- |
| Title and opening paragraph: 78 gap declarations closed, 77 slugs | READMEs at the merge base `8d192db` against this head, per roadmap | 85 (roadmap, slug) pairs disappear, 77 distinct slugs; 7 pairs are suppliers of the Dirichlet-L family naming a consumer's slug, not declaring it: 85 − 7 = 78 / description: 78 and 77 | agrees |
| Description: only `gap:complete-adams-series` is declared twice | the 8 slugs that disappear from two READMEs | declared twice: 1 (CountingBundlesAndHallAlgebrasOfCurves, MotivicStructuresInModuliOfCurves); named by a supplier beside its declarer: 7 / description: 1 | agrees |
| Description: this roadmap's two declarations | folder diff against `main` | `gap:connective-c2-homotopy-orbit-spectral-sequence` → StableHomotopyKTheory §7.35; `gap:number-ring-witt-signature` → GeometryOfNumbersAndQuadraticArithmetic §6.12 / table of new units lists §7.35 and §6.12; both new at this head, absent on `main` | agrees |
| Description: "ArithmeticKTheory §3.5 states instead the injectivity of `W^q(R) → W^s(R)`, and its route re-derives the Lagrangian step of 6.12.2" | §3.5 at this head; 6.12.2 | §3.5: field Lagrangian intersected with the projective lattice, then 2q(x)=b(x,x)=0 ⇒ q(x)=0 / 6.12.2: `Λ ∩ P` a Lagrangian of `(P,B)`, for `W^s(R) → W^s(K)` | agrees |
| GeometryOfNumbersAndQuadraticArithmetic 6.12.1 as §3.5 and the supplier paragraph cite it | F=ℚ, S=∅, r₁=1 | diag(1,−1): signature 1−1=0, and ℤ(1,1) is a Lagrangian (b=1·1−1·1=0, rank 1 of 2, primitive), so the class is 0 / kernel finite; ⟨1⟩ ↦ 1, image rank 1 = r₁ | holds |
| StableHomotopyKTheory §7.35 as the description states it | G=C₂ trivial on Hℤ, bounded below with b=0 | bottom edge: (π₀)_(C₂)=ℤ / π₀(Hℤ∧BC₂₊)=H₀(ℝP^∞;ℤ)=ℤ; total degree n has pieces p=0..n | holds |

Rows for the untouched statements stand as in the previous review, of `340fcd3`.

- Folder diff since `340fcd3`: 0 lines. No statement, Check, citation or Lean declaration of this folder changed; the fifteen seeded targets lie in unchanged text and were not re-read. No changed section cites another roadmap, so there is no table of citations of changed sections.
- Suppliers of the sections this folder's change against `main` cites: GeometryOfNumbersAndQuadraticArithmetic §6.12 (6.12.1 states additivity, vanishing on metabolic spaces, the value on the unit line, S-enlargement, field transport, finite kernel and image of rank r₁, each clause of the supplier paragraph) is unchanged since `340fcd3`; StableHomotopyKTheory changed by one line since, the source line of §7.23, which this roadmap does not cite for that locator (its range §§7.1–7.28 names the section, whose statement is unchanged); §7.35 is unchanged.
- The pull request's text: title, opening paragraph, the sentences on §7.35, §6.12 and 6.12.2, the table of new units and the merge-order line for this roadmap were read against the head (6 checks, the table above); the description beyond the quoted cut was read only where it names this roadmap. Change against `main` in this folder: 60 lines of `README.md`, no heading and no Lean declaration removed or added, which the description does not contradict.
- Dependency check: `depcheck: 28 roadmaps, 140 edges, 0 problem(s)`; no UPWARD, no CYCLE.
- Automatic checks: all passed; the only note is the bare `import Mathlib` (form, not raised). Elaboration of `TauCetiRoadmap/ArithmeticKTheory/Suggested.lean`: `declaration uses sorry` at lines 67, 73, 98, 115, nothing else. No declaration changed, so the `#check @name` comparison and the one-tactic probe were not rerun.
- Overlaps: no id cited here is dropped or defined only by an open revision; this pull request drops no id of this roadmap; the open pull requests that conflict with #4811 do so in other folders, and the description gives an order for this roadmap. Every file the pull request changes lies in one of its own roadmap folders.
- Source locators checked this round: none (no changed passage carries one). Library declarations opened: none (the change names none).

Overlap check: read KTheoryFiniteLocalFields, CyclotomicClassGroupsAndStickelberger, ArithmeticKTheoryPartII (closest by vocabulary; the list by results is empty); nothing shared. The homotopy-orbit spectral sequence has the single owner StableHomotopyKTheory §7.35; the signature theorem, GeometryOfNumbersAndQuadraticArithmetic §6.12.1.

Source independence: changed passages only; no passage of the folder changed since `340fcd3`, so 0 passages compared with 0 sources; largest share of locators the K-book, as on `main`; arrangement not compared, since no layer is added, removed or reordered.

Research link: The changed text feeds §3.5's finite generation of L- and Grothendieck–Witt groups of number rings, after Calmès–Dotto–Harpaz–Hebestreit–Land–Moi–Nardin–Nikolaus–Steimle (2020), Corollaries 2.3.16–2.3.19, beside Quillen's finite generation and Borel's (1974) ranks of K-groups of rings of integers; README overview and `hermitian` pp. 47–48.

## Not verifiable

- The sentences of the description about the pull request's other folders: outside this folder's review, not checked here beyond the count of gap declarations.

## Source issues

- none

## For the human reviewers

- none
