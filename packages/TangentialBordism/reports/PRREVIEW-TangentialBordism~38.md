# Review of TangentialBordism (pull request #4629 at 84b73bd)

**Verdict:** accepted

**Summary.** An incremental re-review of 73 changed lines since `5ec944d`: all of them are in the generated `STATUS.md` and `PROGRESS.md`, brought in by a merge of `main`, and `README.md` and `Suggested.lean` are unchanged. The merge also moved the Tau Ceti pin, so the docstring's statements about the pin and the build were checked again at the new pin, and they hold; the description's counts (now 2470 sections, 2422 editorial and 48 strengthened, in 86 roadmaps) agree with the record. There is no finding. Accepted with one small correction and one format note, both carried from the previous review and neither blocking; nothing is left for a human to decide.

## C01 — The docstring's Cayley-plane bullets pass over 9.2's transitivity of F₄ on ordered Jordan frames, which is statable at the pins

The module docstring opens its list with "The other headline theorems are not statable at the pins", and its last two bullets (`Suggested.lean`, lines 67–73) account for B3.6's charts, B3.7's diffeomorphism, B3.8 and B3.9. They do not mention the other theorem of 9.2, that F₄ acts transitively on ordered Jordan frames (README line 2478), so a reader cannot tell whether it was judged unstatable or left out. It needs no smooth structure: the pin has `TauCeti.CompactAlbertAlgebra` with `trace`, `trace_one` and `diagIdempotent` (`TauCeti/Algebra/AlbertAlgebra/Compact.lean`), which is all a statement about two triples of pairwise orthogonal trace-one idempotents summing to `1`, and a product-preserving linear equivalence carrying one to the other, uses.

The author would either state it, or add a clause to the bullet saying why it is left out (for instance that it is an intermediate step of B3.7 and not a headline).

## N01 — Three backticked names in Layer 9 and in the LieHighestWeight supplier row are declared nowhere

`compactAlbertAlgebra` (README lines 2316, 2365 and 3483) and `compactAlbertDerivation_complexification`, `compactAlbertDerivation_killing_negDef` (lines 2378–2379 and 3483) occur in no Lean file of the pinned Tau Ceti, also after the pin moved, while the docstring names the carrier as `TauCeti.CompactAlbertAlgebra ℝ`. Using that name for the first, and describing the other two in prose as LieHighestWeight §8.5's derivation base change and negative-definite Killing form, would give the reader something to find. Lines 2316 and 3483 are in sentences this pull request re-pointed; lines 2365 and 2378–2379 are outside its change.

## Previous findings

- none: the previous report (at `5ec944d`) raised no finding. Its C01 and N01 are not repaired (`README.md` and `Suggested.lean` are unchanged) and are C01 and N01 above.

## Verified sound

### Adversarial table

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 9.2 (cited by the re-pointed text): F₄ transitive on ordered Jordan frames, not simply transitive | dimension count; diagonal frame | 16 + 8 = 24; 52 − 24 = 28 = dim Spin(8) = 8·7/2 > 0, so stabilizers are positive-dimensional. Diagonal frame: traces 1+1+1 = 3 = `trace 1` at the new pin. | pass | none |
| Docstring: pins have the compact Albert algebra, no smooth structure on its trace-one idempotents | declarations at the new pin (`9843f4f`) | `structure CompactAlbertAlgebra`, `trace`, `trace_one` (= 3), `diagIdempotent`, `trace_diagIdempotent` (= 1) present; 0 occurrences of `ChartedSpace` or `IsManifold` in the Albert-algebra directories; no Pontryagin class declared. | pass | none |
| Description: 2470 sections in 86 roadmaps, 2422 editorial and 48 strengthened | the record file | 85 roadmap entries, all editorial, `sections` summing to 2422; 48 section entries, all strengthened; 2422 + 48 = 2470; 85 + 1 (ModularIwasawaMainConjecturesPartII, section entries only) = 86. | pass | none |
| Description: 91 READMEs, 15 `Suggested.lean` files, one classification file | file list against `main` | 91, 15, 107 files in all. | pass | none |

The rows for the untouched statements stand as in the previous review, of `5ec944d`.

### Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 9.1 | LieHighestWeight §§8.4–8.5 | yes | yes | no section changed since `5ec944d`; the pull request's re-pointed citation: §8.4 gives `TauCeti.DivisionOctonionReal`, §8.5 the compact Albert algebra |
| 9.2 | LieHighestWeight §8.5 | yes | yes | LieHighestWeight changed since `5ec944d` only in §3.1 (a file path and one removed sentence), not in §§8.4–8.5 |

- **What changed.** Since `5ec944d`: `STATUS.md` and `PROGRESS.md` only (45 insertions, 28 deletions), both identical to `main`'s. Against the merge base the folder's change is as before: 12 README lines (six citations of LieHighestWeight Layer 8 re-pointed to §§8.4–8.5) and the docstring's last bullets; no heading, layer or declaration removed, added or retitled.
- **The pull request's text.** Title and description read against this head. For this folder they say that the docstring names what the pin has and that only citations change in the README: both hold. "LieHighestWeight: 8 → 6" agrees with the headings 8.1–8.6. No supplier is added or dropped here and no section is removed or renumbered.
- **Suppliers touched since `5ec944d`.** LieHighestWeight (two passages of §3.1); StringOrientation unchanged.
- **Library at the pins.** The Tau Ceti pin moved from `f98bd9c` to `9843f4f`. Opened `TauCeti/Algebra/AlbertAlgebra/Compact.lean` (five declarations named above); `realCliffordSpinUnitsRangeLieGroup`, `realCliffordSpinContinuousMulEquivUnitsRange` and `DivisionOctonionReal`, named in 9.2's needs and the supplier row, are still declared.
- **Locators read.** 0: no passage changed; the fifteen targets of the seeded sample lie in untouched text; the README flags no locator as unverified.
- **Automatic checks and build.** The worker's checks all passed. Dependency check: `depcheck: 167 roadmaps, 1167 edges, 0 problem(s)`, no UPWARD, CYCLE or `moved:` line. Section check: `sections: 0 finding(s) against 47be388ce256 (CYCLE, UNRESOLVED and HELD block)`. `lake env lean` on `Suggested.lean` gives twelve `declaration uses sorry` warnings and nothing else.
- **Core key.** `metadata.toml` reads `topic = "math.AT"`, `core = true`.
- Filed text: none found.

Downstream use: not repeated (incremental re-review); no clause changed.

Overlap check: read HomotopySpheres, StringOrientation, CharacteristicClasses; OP², F₄ and its Spin(9) isotropy are StringOrientation S1.5's and are consumed here; the compact Albert algebra is LieHighestWeight §§8.4–8.5's; nothing else shared. No id this README cites is dropped by an open head or defined only by an open revision; the ids two pull requests add to one supplier (AdicSpacesPartII R0.23, ReductiveGroups 3A.8) are not cited here, and the description states both. The other open pull request that changes this folder is named in the description's shared-folders list, and its conflict is in another folder.

Source independence: changed passages only; 0 passages compared with 0 sources, since no passage of the README or of `Suggested.lean` changed since `5ec944d`. Largest share of locators not recounted and contents not compared: the diff adds, removes and reorders no layer.

Research link: The headlines are Thom's realization and unoriented-bordism theorems (Thom 1954), the Atiyah–Bott–Shapiro orientation MSpin → KO (1964) and the Spin-to-KO kernel that Rosenberg–Stolz and Kreck–Stolz (1993) use for positive scalar curvature; from the README's summary and References.

Scope: mainstream mathematics — bordism theory: Thom (Comment. Math. Helv. 28, 1954), Atiyah–Bott–Shapiro (Topology 3, 1964), Kreck–Stolz (Acta Math. 171, 1993), Milnor–Stasheff (Princeton University Press, 1974), as the README's References give them; venues not reopened this round, since the change adds no section, target or source.

## Filed text

Filed text: none found.

## Not verifiable

- The kinds given in the pull request's fingerprint-change record (for this roadmap: two sections, editorial): the worker's fingerprint report could not be made, so they were not checked and are not guessed here.

## Source issues

- none

## For the human reviewers

- none
