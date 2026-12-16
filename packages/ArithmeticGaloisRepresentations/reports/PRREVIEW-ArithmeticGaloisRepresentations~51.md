# Review of ArithmeticGaloisRepresentations (pull request #6292 at 559db08)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since `711d69a` (0 lines), so this round read the pull request's title and description against the head. Every sentence they make about this roadmap agrees with the head: the six new sections, the two new suppliers and their contract subsection, the sections added to existing suppliers, the division of the stability statements with PadicHodgeTheory §3.8, and the §7.4 comparison, whose arithmetic was recomputed. The previous review's small correction and its note on a repeated bullet are repaired in the description. Accepted; no small correction and three format notes carried over, none blocking, and nothing is left for a human to decide.

## N01 — `deRham_iff_potentiallySemistable` is in code font in §5.13a (line 3825), in Layer 5's Dependencies (line 3883) and in the supplier contracts (line 6360), but is declared nowhere

Carried over. NoncommutativeAndEquivariantIwasawa §F.6.3 gives it as a proposed name; "the de Rham ⇔ potentially semistable theorem of §F.6.3" would not suggest a declaration.

## N02 — §1.18 ("the Lean carries `ψ` with the hypothesis …", line 1098) and §2.8 ("the Lean reads them as …", line 2232) describe Lean forms that `Suggested.lean` does not contain

Carried over. "A formal statement would carry …" says what is meant.

## N03 — Untouched text: the References entry for Neukirch (line 6517) lists only Ch. VII, §§7–8

Carried over. §2.1 cites Neukirch Ch. I §9 and Ch. II §§3, 6, 8, 9; for a separate pull request.

## Previous findings

The previous review, of `711d69a`, had no finding (R). Its small correction and format notes:

- C01 — repaired: the description now reads "ArithmeticGaloisRepresentations §2.10 was not compared with their wording, and §5.13a only with the definition in (I), §5.1, read in its HAL preprint"; §4.1 is no longer named.
- N01 — not repaired (folder unchanged): N01 above.
- N02 — not repaired (folder unchanged): N02 above.
- N03 — not repaired (folder unchanged): N03 above.
- N04 — repaired: the bullet on CrystallineCohomology §§CR.6.4–CR.6.5 "also state what their frames and admissible lifts use" now occurs once in the description.

## Verified sound

| Statement | Instances and computed values | Result |
| --- | --- | --- |
| Title and first sentence: "62 sections in seventeen roadmaps", "38 … in twelve", "24, in eight" | Table: 17 rows; 14+1+5+6+2+1+4+5+5+3+3+3+2+3+3+1+1 = 62; definitions 5+1+5+6+2+1+4+5+5+2+1+1 = 38 (12 roadmaps); route 9+1+2+3+2+3+3+1 = 24 (8 roadmaps) | Holds |
| Table row for this roadmap: 1.18, 1.19, 2.8, 2.9, 2.10, 5.13a | Headings the head adds against the merge base: exactly these six, plus the contract subsection for PadicPeriodRings and NoncommutativeAndEquivariantIwasawa | Holds |
| Description, §7.4: trace form "weaker for small odd ℓ" | `n` even, `ℓ = n + 1`: scalar `±1` has trace `±n ≡ ∓1` mod `ℓ`, `|a − b| = n > 1`: trace form holds, balance fails. `n = 4`, `ℓ = 5`: trace `4 ≡ −1` | Holds |
| Description, §7.4: comparison with the adjoint oddness of GlobalGaloisDeformationsPartII §0.2 | `a² + b² − 1 = n(n−1)/2` with `a + b = n` gives `(a − b)² = 2 − n`: `n = 1`: 1; `n = 2`: 0 (`a = b = 1`); `n ≥ 3`: negative. Complex: `n² − 1 = n(n−1)/2` iff `n = 1` | Holds |
| Description: "2.10 leaves stability under tensor operations, and 5.13a … and finite restriction, to the new 3.8" | Head, build guide (lines 96–97) and Scope (lines 5883–5885): §3.8 tensor operations for both, finite restriction for §5.13a; §2.10 proves restriction for semistability itself | Holds |

The rows for the untouched statements stand as in the previous review, of `711d69a`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §§2.10, 5.13a | PadicPeriodRings §§7.2–7.3 | yes (headings 7.2, 7.3) | yes, as in the previous review | on main; merge base names the roadmap once, head 19 times |
| §5.13a | NoncommutativeAndEquivariantIwasawa §F.6.3 | yes | yes, as in the previous review | absent from the README at the merge base: a new supplier, as the description says |
| §2.9 | ReductiveGroupsPartII RG2.5.2 | yes | yes: the L-group | roadmap already a supplier at the merge base |
| build guide, Scope | PadicHodgeTheory §3.8 | yes, at this head | yes | downstream, not a need |
| §7.4 | GlobalGaloisDeformationsPartII §0.2 | yes ("Odd G-valued residual representations") | yes | a comparison, not a need |

- Folder against `711d69a`: empty diff. Against the merge base: `README.md` only, 361 insertions and 12 deletions, no heading removed, no layer removed, retitled or added, no Lean declaration changed.
- Title and description read in full from the live pull request (127 lines): the title, the opening paragraph, the table row, the bullet on this roadmap under "Notes for review", the two bullets under "Not included, and open points" and the shared-folder line; each agrees with the head.
- Cross-roadmap citations resolved: 5, as in the table. No file outside the folders the pull request owns is changed.
- Dependency check: `depcheck: 36 roadmaps, 150 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line. The worker's automatic checks all passed at this head.
- Elaboration of `Suggested.lean` (unchanged): 20 `declaration uses sorry` warnings and nothing else. No declaration added or restated, so no `#check` comparison or one-tactic probe was needed.
- Seeded sample: none of its sections changed since `711d69a`; no source locator added.

Overlap check: read ArtinRepresentations, PotentialAutomorphyInfrastructurePartII, NeronModelsAndSemistableAbelianVarieties. Shared: virtual classes over `ℂ` (ArtinRepresentations §1.6's ring is §1.19's `R_ℂ(G_F)`); the general notion is this roadmap's, ArtinRepresentations being downstream, and §1.19 states the identification. Nothing else shared, as in the previous review. Open pull request #5417 changes this folder and merges cleanly; the description's shared-folder list names it.

Source independence: changed passages only; the folder has no changed passage since `711d69a`, so 0 passages compared with 0 sources; arrangement not compared (no layer added, removed or reordered).

Research link: the roadmap supplies the Galois-representation language of Serre's modularity conjecture (Serre 1987; Khare–Wintenberger 2009) and of automorphy lifting (Clozel–Harris–Taylor 2008; Calegari–Geraghty 2018); §5.13a is the "geometric" hypothesis of Khare–Wintenberger 2009 (I) §5.1 and §7.4's oddness that of Calegari–Geraghty §8.4. Rests on the README's summary and those two texts.

## Not verifiable

- Khare–Wintenberger 2009 (I) was read, in the previous review, in its HAL preprint; that "§5.1, p. 7" is also the place in the Inventiones edition was not checked.
- Khare–Wintenberger 2009 (II): settled as uncertified; not needed by the text checked.

## Source issues

- none

## For the human reviewers

- none
