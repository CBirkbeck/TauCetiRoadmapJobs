# Review of TangentialBordism (pull request #4629 at 70f8b4d)

**Verdict:** accepted

**Summary.** An incremental re-review of the 31 lines changed since `84083f4`: one README line, plus the generated `STATUS.md` and `PROGRESS.md` that came in with the merge of `main`. The README line repairs the previous round's first small correction: the LieHighestWeight row of the supplier contracts now cites §§8.4–8.5, and everything it lists was found in those two sections at this head. There is no finding. Accepted with one small correction and one format note, none blocking, both carried from the previous round and both in untouched text; nothing is left for a human to decide.

## C01 — Untouched text: `Suggested.lean` says the compact Albert algebra is not at the pins, but the pinned Tau Ceti has it

The last bullet of the module docstring (line 67) says no Cayley-plane theorem (B3.6–B3.9) is stated because "the compact Albert algebra is not at the pins". The pinned Tau Ceti has `TauCeti.CompactAlbertAlgebra` in `TauCeti/Algebra/AlbertAlgebra/Compact.lean`, with its `trace` and the diagonal frame `diagIdempotent`. So the reason given is out of date, and 9.2's transitivity of F₄ on ordered Jordan frames has its carrier.

A separate pull request could state that theorem and say, for each remaining Cayley-plane theorem, which carrier the pins actually lack.

## N01 — Untouched text: three backticked names in Layer 9 and in the LieHighestWeight supplier row resolve nowhere

`compactAlbertAlgebra` (lines 2316, 2365 and 3483) and `compactAlbertDerivation_complexification`, `compactAlbertDerivation_killing_negDef` (lines 2378–2379 and 3483) are declared in no `Suggested.lean` at this head and nowhere in the pinned Tau Ceti; LieHighestWeight §8.5 calls the carrier J. Naming the pinned `TauCeti.CompactAlbertAlgebra ℝ` for the first, and describing the other two in prose as §8.5's derivation base change and negative-definite Killing form, would give the reader something to find.

## Previous findings

- none: the previous report (at `84083f4`) raised no finding. Of its remarks, C01 (the supplier row naming only §8.4's title) is repaired: line 3483 now reads "§§8.4–8.5 (the compact real algebra suppliers and the formally real Albert supplier)". Its C02 and N01 are not repaired and are C01 and N01 above.

## Verified sound

### Adversarial table

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| Contract row, line 3483: objects listed against §8.4 and §8.5 | each listed object located | §8.4: `TauCeti.DivisionOctonionReal`, positive involution and norm, two-generated subalgebras associative. §8.5: trace form, Peirce, primitive = trace-one, complexification, Killing form. All found. | pass | none |
| §8.4 two-generator associativity (cited by the row) | x=(i,0), y=(j,0); then ℓ=(0,1) added | Two generators span ℍ: (ij)k=−1=i(jk). Three: (ij)ℓ=(0,k), i(jℓ)=(0,−k); not associative, so "two" is sharp. | pass | none |
| §8.5 primitive = trace-one; frames have three members (cited by the row) | E₀; E₀+E₁; 1 | Traces 1, 2, 3; E₀+E₁ splits as two orthogonal idempotents, not primitive; three trace-one members sum to trace(1)=3. | pass | none |
| §8.5 Killing form negative definite (cited by the row) | D≠0 skew for the trace form; so(3) control | ad(D) skew gives trace(ad(D)²)=−‖ad(D)‖²<0 with zero centre; so(3) rotation: eigenvalues 0, ±i, trace of square −2. | pass | none |
| C01: docstring line 67 | pinned Tau Ceti | `structure CompactAlbertAlgebra`, `trace`, `diagIdempotent` present in `Algebra/AlbertAlgebra/Compact.lean`. | C01 | separate pull request |
| N01: three backticked names | all `Suggested.lean` at this head, pinned Tau Ceti | 0 hits for `compactAlbertAlgebra`, `compactAlbertDerivation_*`; the pin has `CompactAlbertAlgebra`. | N01 | separate pull request |

The rows for the untouched statements stand as in the previous review, of `84083f4`.

### Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Supplier contracts, LieHighestWeight row | LieHighestWeight §8.4 (this head) | `### 8.4 The compact real algebra suppliers` | yes: real division octonions with positive involution and norm, associativity of two-generated subalgebras | changed citation |
| Supplier contracts, LieHighestWeight row | LieHighestWeight §8.5 (this head) | `### 8.5 The formally real Albert supplier` | yes: positive-definite trace form, Peirce decomposition, primitive = trace-one idempotents, derivation complexification to split F₄, negative-definite Killing form | changed citation |
| Supplier contracts, LieHighestWeight row | LieGroups Layers 2 and 4 (main) | both layer headings | yes: closed-subgroup charts | unchanged |
| Supplier contracts, LieHighestWeight row | SpinRepresentations Layer 7 (main) | layer heading | yes: real Clifford classification | unchanged |

- **Record.** Against the merge base the folder differs by 12 README lines (six re-pointed citations); the same 10 layers, no heading or Lean declaration removed, added or retitled. `STATUS.md` and `PROGRESS.md` are identical to `main`'s: they arrived with the merge and are not this pull request's change.
- **Suppliers since `84083f4`.** LieHighestWeight changed (layer citations re-pointed to §§7.1, 8.3, 8.4, 8.6; §8.5's *Needs:* extended) and StringOrientation changed (E5 → E5.1/E5.3; one scope sentence removed); neither touches §8.4's or §8.5's statements used here, nor S1.5.
- **Locators read.** 0: the changed line carries no source locator. The fifteen targets of the seeded sample lie in untouched text and were not reopened; the README flags no locator as unverified.
- **Library at the pins.** Opened `TauCeti.CompactAlbertAlgebra`, `trace`, `diagIdempotent` (`TauCeti/Algebra/AlbertAlgebra/Compact.lean`); `TauCeti.DivisionOctonionReal` resolves at the pin.
- **Citations.** 4 cross-roadmap citations of the changed line resolved (table above); the untouched layer citations at lines 2377, 2575, 3105 and 3112 still reach LieHighestWeight Layer 8.
- **Automatic checks and build.** The worker's checks all passed. Dependency check: `depcheck: 38 roadmaps, 148 edges, 0 problem(s)`, no UPWARD, CYCLE or `moved:` line. `lake env lean` on `Suggested.lean` exits with twelve `declaration uses sorry` warnings and nothing else; the file is unchanged since `84083f4`, so the padding probe of the previous review stands.
- **Overlaps.** #2772 and #5417 also change this folder and merge cleanly with this head; the description's shared-folders block lists both. No id this README cites is dropped by an open head. The ids two pull requests add to one supplier (IgusaVarietiesAndTorsionConcentrationPartII §§9.7, 11.10, 11.11; ReductiveGroups §3A.8) are not cited by this folder.
- **The pull request's text.** Read in full from the live description. Its general sentence (citations that name a single section's title or object now name that section; the rest stay layer citations) covers this folder's six re-pointed citations, and its LieHighestWeight entry (8 → 6) gives the sections cited. No sentence contradicts the head; nothing outside `TauCetiRoadmap/` is changed against the base.

Downstream use: not repeated (incremental re-review); the changed line states no new clause.

Overlap check: read HomotopySpheres, StringOrientation, CharacteristicClasses; OP², F₄ and its Spin(9) isotropy are StringOrientation S1.5's and are consumed here; the compact Albert algebra is LieHighestWeight §§8.4–8.5's; the change moves no ownership. Ownership against the open new-roadmap pull requests was not reopened, since the change states no new object.

Source independence: changed passages only; 1 passage compared (the re-pointed contract row) with 0 sources, none shared: it is a citation of another roadmap and carries no source wording. Largest share of locators not recounted and contents not compared: the diff adds, removes and reorders no layer.

Research link: The headlines are Thom's realization and unoriented-bordism theorems (Thom 1954), the Atiyah–Bott–Shapiro orientation MSpin → KO (1964) and the Spin-to-KO kernel that Rosenberg–Stolz and Kreck–Stolz (1993) use for positive scalar curvature; from the README's summary and References.

## Not verifiable

- Nothing in the changed passages.

## Source issues

- none

## For the human reviewers

- none
