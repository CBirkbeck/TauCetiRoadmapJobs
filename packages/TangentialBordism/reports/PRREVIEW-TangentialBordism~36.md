# Review of TangentialBordism (pull request #4629 at ff00df2)

**Verdict:** accepted

**Summary.** An incremental re-review of the 63 lines changed since `70f8b4d`. The only change that is this pull request's own is the last bullet of the `Suggested.lean` module docstring, which repairs the previous round's small correction: it now says that the pins have the compact Albert algebra and names what the Cayley-plane theorems actually lack, and each of its claims about the pins was confirmed. The rest (`STATUS.md`, `PROGRESS.md`, the `core = true` key) came in with the merge of `main`. There is no finding. Accepted with one small correction and one format note, neither blocking; nothing is left for a human to decide.

## C01 — The docstring's Cayley-plane bullets pass over 9.2's transitivity of F₄ on ordered Jordan frames, which is statable at the pins

The module docstring opens its list with "The other headline theorems are not statable at the pins" and its last two bullets (`Suggested.lean`, lines 67–73) account for B3.6's charts, B3.7's diffeomorphism, B3.8 and B3.9. They do not mention the other theorem of 9.2, that F₄ acts transitively on ordered Jordan frames (README line 2478, named in the guide to the layers at line 69), so a reader cannot tell whether it was judged unstatable or left out. It needs no smooth structure: a statement over `TauCeti.CompactAlbertAlgebra ℝ` with two triples of pairwise orthogonal idempotents of `trace` one summing to `1`, concluding a linear equivalence that preserves the product and carries one triple to the other, elaborates against `TauCeti.Analysis.AlbertAlgebra.Compact` with `sorry` as its only warning.

The author would either state it, or add a clause to the bullet saying why it is left out (for instance that it is an intermediate step of B3.7 and not a headline).

## N01 — Three backticked names in Layer 9 and in the LieHighestWeight supplier row resolve nowhere

`compactAlbertAlgebra` (README lines 2316, 2365 and 3483) and `compactAlbertDerivation_complexification`, `compactAlbertDerivation_killing_negDef` (lines 2378–2379 and 3483) are declared in no `Suggested.lean` at this head and nowhere in the pinned Tau Ceti, while the docstring now names the carrier as `TauCeti.CompactAlbertAlgebra ℝ`. Using that name for the first, and describing the other two in prose as LieHighestWeight §8.5's derivation base change and negative-definite Killing form, would give the reader something to find. Lines 2316 and 3483 are in sentences this pull request re-pointed; lines 2365 and 2378–2379 are outside its change.

## Previous findings

- none: the previous report (at `70f8b4d`) raised no finding. Of its remarks, C01 (the docstring said the compact Albert algebra is not at the pins) is repaired: the bullet now reads "the pins have the compact Albert algebra `TauCeti.CompactAlbertAlgebra ℝ` … but no smooth structure on its trace-one idempotents". The repair leaves one theorem unaccounted for, C01 above. Its N01 is not repaired and is N01 above.

## Verified sound

### Adversarial table

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| Docstring: pins have `TauCeti.CompactAlbertAlgebra ℝ` with trace form, Jordan product, diagonal idempotents | declarations opened at the pin | `structure CompactAlbertAlgebra`, `Mul` instance (needs ½), `trace`, `diagIdempotent`, `trace_diagIdempotent = 1`, `trace_one = 3`, inner product `trace (A * B)`. All present. | pass | none |
| Docstring: no smooth structure on trace-one idempotents | search of both Albert-algebra directories and of the library for a Cayley plane | 0 hits for `ChartedSpace`, `IsManifold`, `ModelWithCorners` there; 0 files naming a Cayley plane. Only: idempotents of trace t lie on the sphere of radius √t. | pass | none |
| Docstring: no Pontryagin classes of real vector bundles | every "Pontryagin" name in both pins | Pontryagin duals, Pontryagin product on loop homology, Pontryagin–Thom collapse, a formal `PowerSeries.pontryaginSeries`; no class of a bundle, no Chern or Stiefel–Whitney class. | pass | none |
| Docstring: B3.8's witness fixes `u` by `p₂ = 6u` (9.3) | u ↦ −u; signature from p₂, p₄ | (381·39 − 19·36)/14175 = (14859 − 684)/14175 = 1; u ↦ −u gives p₂ = −6u, p₂² and p₄ unchanged, signature still 1. So p₂, not the signature, fixes u. | pass | none |
| Docstring: B3.9's formula for `p(T HP^k)` (9.4) | k = 1, 2 | k=2: (1+6u+15u²)(1−4u+16u²) = 1+2u+7u²; (7·7−4)/45 = 1. k=1: (1+4u)(1−4u) = 1 in ℤ[u]/(u²), p₁(S⁴)=0. | pass | none |
| C01: 9.2's transitivity on ordered Jordan frames | probe statement over `CompactAlbertAlgebra ℝ`; diagonal frame | Elaborates, `sorry` the only warning. Diagonal frame: three idempotents, traces 1+1+1 = 3 = trace(1); a transposition of two of them is the README's t = ±1 pair. | C01 | optional |

The rows for the untouched statements stand as in the previous review, of `70f8b4d`.

### Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| none | none | n/a | n/a | the change since `70f8b4d` touches no section and no *Needs:* line; the six citations this pull request re-pointed (to LieHighestWeight §§8.4–8.5) stand as tabulated in the previous review, and those two sections are unchanged since |

- **What changed.** Since `70f8b4d`: 7 lines of the `Suggested.lean` docstring (the pull request's own), `core = true` in `metadata.toml`, and generated `STATUS.md` and `PROGRESS.md` text (the last three are `main`'s, brought by the merge). Against the merge base the folder differs by 12 README lines and that docstring; 10 layers, no heading or declaration removed, added or retitled.
- **Library at the pins.** Opened `TauCeti/Algebra/AlbertAlgebra/Compact.lean` (`CompactAlbertAlgebra`, `trace`, `trace_one`, `diagIdempotent`, `trace_diagIdempotent`), `TauCeti/Analysis/AlbertAlgebra/Compact.lean` (`inner_def`, `norm_sq_eq_trace_of_isIdempotentElem`, `contDiff_mul`), `TauCeti/RingTheory/PowerSeries/PontryaginSeries.lean`.
- **Locators read.** 0: the changed passage carries no source locator; the fifteen targets of the seeded sample lie in untouched text and were not reopened; the README flags no locator as unverified.
- **Automatic checks and build.** The worker's checks all passed. Dependency check: `depcheck: 127 roadmaps, 593 edges, 0 problem(s)`, no UPWARD, CYCLE or `moved:` line. Section check: `sections: 0 finding(s)`. `lake env lean` on `Suggested.lean` gives twelve `declaration uses sorry` warnings and nothing else; no declaration changed, so the padding probe of the earlier review stands.
- **Core key.** `metadata.toml` reads `topic = "math.AT"`, `core = true`: right for a topology roadmap.
- **Overlaps.** No id this README cites is dropped by an open head, and none it cites is defined only by an open revision. The other open pull requests that touch this folder merge cleanly with it in this folder. The ids two pull requests add to one supplier (ReductiveGroups §3A.8, SchemeAndStackFoundations §§0.32–0.34) are not cited here.
- **The pull request's text.** The description's sentence that this roadmap's `Suggested.lean` docstring names what the pin has describes the change; its LieHighestWeight entry (8 → 6) gives the sections cited. No sentence contradicts this folder at this head. Outside `TauCetiRoadmap/` the pull request adds only its fingerprint-change record.
- Filed text: none found.

Downstream use: not repeated (incremental re-review); the changed docstring states no new clause.

Overlap check: read HomotopySpheres, StringOrientation, CharacteristicClasses; OP², F₄ and its Spin(9) isotropy are StringOrientation S1.5's and are consumed here; the compact Albert algebra is LieHighestWeight §§8.4–8.5's; the change moves no ownership.

Source independence: changed passages only; 1 passage compared (the rewritten docstring bullets) with 0 sources, none shared: it describes the pinned library and carries no source wording. Largest share of locators not recounted and contents not compared: the diff adds, removes and reorders no layer.

Research link: The headlines are Thom's realization and unoriented-bordism theorems (Thom 1954), the Atiyah–Bott–Shapiro orientation MSpin → KO (1964) and the Spin-to-KO kernel that Rosenberg–Stolz and Kreck–Stolz (1993) use for positive scalar curvature; from the README's summary and References.

Scope: mainstream mathematics — bordism theory: Thom (Comment. Math. Helv. 28, 1954), Atiyah–Bott–Shapiro (Topology 3, 1964), Kreck–Stolz (Acta Math. 171, 1993), Milnor–Stasheff (Princeton University Press, 1974), as the README's References give them; venues not reopened this round, since the change adds no section, target or source and the previous report carries no such line.

## Filed text

Filed text: none found.

## Not verifiable

- The kinds given in the pull request's fingerprint-change record: the worker's fingerprint report could not be made, so they were not checked and are not guessed here.

## Source issues

- none

## For the human reviewers

- none
