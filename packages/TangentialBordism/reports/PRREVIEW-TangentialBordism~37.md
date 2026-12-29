# Review of TangentialBordism (pull request #4629 at 5ec944d)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since `ff00df2` (0 lines), so this round reads the pull request's title and description against this head. No sentence of them is contradicted by this folder, and the counts they give (91 READMEs, 15 `Suggested.lean` files, 48 strengthened and 2421 editorial sections in 86 roadmaps) agree with the tree and with the fingerprint-change record. There is no finding. Accepted with one small correction and one format note, both carried from the previous review and neither blocking; nothing is left for a human to decide.

## C01 — The docstring's Cayley-plane bullets pass over 9.2's transitivity of F₄ on ordered Jordan frames, which is statable at the pins

The module docstring opens its list with "The other headline theorems are not statable at the pins", and its last two bullets (`Suggested.lean`, lines 67–73) account for B3.6's charts, B3.7's diffeomorphism, B3.8 and B3.9. They do not mention the other theorem of 9.2, that F₄ acts transitively on ordered Jordan frames (README line 2478), so a reader cannot tell whether it was judged unstatable or left out. It needs no smooth structure: the pin has `TauCeti.CompactAlbertAlgebra` with `trace`, `trace_one` and `diagIdempotent` (`TauCeti/Algebra/AlbertAlgebra/Compact.lean`), which is all a statement about two triples of pairwise orthogonal trace-one idempotents summing to `1`, and a product-preserving linear equivalence carrying one to the other, uses; the previous review elaborated such a statement with `sorry` as its only warning.

The author would either state it, or add a clause to the bullet saying why it is left out (for instance that it is an intermediate step of B3.7 and not a headline).

## N01 — Three backticked names in Layer 9 and in the LieHighestWeight supplier row are declared nowhere

`compactAlbertAlgebra` (README lines 2316, 2365 and 3483) and `compactAlbertDerivation_complexification`, `compactAlbertDerivation_killing_negDef` (lines 2378–2379 and 3483) occur in no Lean file of the pinned Tau Ceti and in no roadmap's `Suggested.lean` at this head, while the docstring names the carrier as `TauCeti.CompactAlbertAlgebra ℝ`. Using that name for the first, and describing the other two in prose as LieHighestWeight §8.5's derivation base change and negative-definite Killing form, would give the reader something to find. Lines 2316 and 3483 are in sentences this pull request re-pointed; lines 2365 and 2378–2379 are outside its change.

## Previous findings

- none: the previous report (at `ff00df2`) raised no finding. Its C01 and N01 are not repaired (the folder is unchanged) and are C01 and N01 above.

## Verified sound

### Adversarial table

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 9.2 (cited by the re-pointed text): F₄ transitive on ordered Jordan frames, not simply transitive | dimension count; diagonal frame | 16 + 8 = 24; 52 − 24 = 28 = dim Spin(8) = 8·7/2 > 0, so stabilizers are positive-dimensional. Diagonal frame: traces 1+1+1 = 3 = `trace 1` at the pin. | pass | none |
| LieHighestWeight §8.5 as cited in 9.1–9.2: primitive = trace-one idempotents, frames have three members | diag idempotents; sum of two | `trace (diagIdempotent i) = 1`; E₁+E₂ is idempotent of trace 2, not primitive, so trace one is needed; trace(1) = 3 forces three members. | pass | none |
| Docstring: pins have the compact Albert algebra, no smooth structure on its trace-one idempotents | declarations at the pin | `structure CompactAlbertAlgebra`, `trace`, `trace_one`, `diagIdempotent`, `trace_diagIdempotent` present; 0 occurrences of `ChartedSpace` or `IsManifold` in both Albert-algebra directories. | pass | none |
| Description: 2469 sections in 86 roadmaps, 2421 editorial and 48 strengthened | the record file | 85 roadmap entries whose `sections` sum to 2421; 48 section entries, all strengthened; 2421 + 48 = 2469; 86 distinct roadmaps named. Eleven bold "strengthened" in the description; 48 − 11 = 37. | pass | none |
| Description: 91 READMEs, 15 `Suggested.lean` files, one classification file | file list against `main` | 91, 15, 1 (107 files). | pass | none |

The rows for the untouched statements stand as in the previous review, of `ff00df2`.

### Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 9.1 | LieHighestWeight §§8.4–8.5 | yes | yes | no section changed since `ff00df2`; re-read as the pull request's re-pointed citation: §8.4 gives `TauCeti.DivisionOctonionReal`, §8.5 the compact Albert algebra |
| 9.2 | LieHighestWeight §8.5 | yes | yes | derivations, primitive = trace-one idempotents, three-member frames, negative-definite Killing form are all in §8.5; LieHighestWeight is unchanged since `ff00df2` |

- **What changed.** Nothing in the folder since `ff00df2`. Against the merge base: 12 README lines (six citations of LieHighestWeight Layer 8 re-pointed to §§8.4–8.5) and the docstring's last bullets; no heading, layer or declaration removed, added or retitled.
- **The pull request's text.** Title and description read against this head. For this folder they say that the docstring names what the pin has and that only citations change in the README: both hold. "LieHighestWeight: 8 → 6" agrees with the six headings 8.1–8.6. No supplier is added or dropped here and no section is removed or renumbered, so nothing is left unstated.
- **Suppliers touched since `ff00df2`.** StringOrientation changed by three citation lines (GeneralizedCohomology G2.5, EllipticCohomology E5.5), none in S1.3, S1.5, S2.2, S2.3 or S5.3's statements as consumed here.
- **Library at the pins.** Opened `TauCeti/Algebra/AlbertAlgebra/Compact.lean` (five declarations named above).
- **Locators read.** 0: no passage changed; the fifteen targets of the seeded sample lie in untouched text; the README flags no locator as unverified.
- **Automatic checks and build.** The worker's checks all passed. Dependency check: `depcheck: 168 roadmaps, 1168 edges, 0 problem(s)`, no UPWARD, CYCLE or `moved:` line. Section check: `sections: 0 finding(s)`. `lake env lean` on `Suggested.lean` gives twelve `declaration uses sorry` warnings and nothing else.
- **Core key.** `metadata.toml` reads `topic = "math.AT"`, `core = true`.
- Filed text: none found.

Downstream use: not repeated (incremental re-review); no clause changed.

Overlap check: read HomotopySpheres, StringOrientation, CharacteristicClasses; OP², F₄ and its Spin(9) isotropy are StringOrientation S1.5's and are consumed here; the compact Albert algebra is LieHighestWeight §§8.4–8.5's; nothing else shared. No id this README cites is dropped by an open head or defined only by an open revision; the ids two pull requests add to one supplier are not cited here.

Source independence: changed passages only; 0 passages compared with 0 sources, since no passage changed since `ff00df2`. Largest share of locators not recounted and contents not compared: the diff adds, removes and reorders no layer.

Research link: The headlines are Thom's realization and unoriented-bordism theorems (Thom 1954), the Atiyah–Bott–Shapiro orientation MSpin → KO (1964) and the Spin-to-KO kernel that Rosenberg–Stolz and Kreck–Stolz (1993) use for positive scalar curvature; from the README's summary and References.

Scope: mainstream mathematics — bordism theory: Thom (Comment. Math. Helv. 28, 1954), Atiyah–Bott–Shapiro (Topology 3, 1964), Kreck–Stolz (Acta Math. 171, 1993), Milnor–Stasheff (Princeton University Press, 1974), as the README's References give them; venues not reopened this round, since the change adds no section, target or source.

## Filed text

Filed text: none found.

## Not verifiable

- The kinds given in the pull request's fingerprint-change record (for this roadmap: two sections, editorial): the worker's fingerprint report could not be made, since the head conflicts with the branch it merges into, so they were not checked and are not guessed here.

## Source issues

- none

## For the human reviewers

- none
