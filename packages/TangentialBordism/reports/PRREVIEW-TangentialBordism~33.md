# Review of TangentialBordism (pull request #4629 at 84083f4)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 10 changed lines since `66d1f26`. The five citations of LieHighestWeight Layer 8 that now point to §8.5 (§§8.4–8.5 in 9.1's *Needs:*) were resolved again at this head against LieHighestWeight §§8.4–8.5, StringOrientation S1.5, the other suppliers on the *Needs:* lines of 9.1 and 9.2 and the pinned declarations on 9.2's; each section cited states what is used, so there is no finding. Accepted with two small corrections and one format note, none blocking: the LieHighestWeight row of the supplier contracts still names only §8.4's title, and, in untouched text, the `Suggested.lean` docstring says the compact Albert algebra is not at the pins though the pin has it, and three backticked names resolve nowhere. Nothing is left for a human to decide.

## C01 — The LieHighestWeight row of the supplier contracts names only §8.4's title, yet most of what it lists is in §8.5

The row (line 3483) reads "Layer 8 compact real algebra suppliers", which this pull request makes the title of LieHighestWeight §8.4. A reader who follows it finds there the division octonions and two-generator associativity, but not the rest of what the row lists: the compact Albert algebra with its positive trace form, its Peirce decomposition, primitive = trace-one idempotents, the derivation complexification and the negative-definite Killing form. All of these are in §8.5 ("The formally real Albert supplier"), where the re-pointed *Needs:* lines of 9.1 (line 2360) and 9.2 (line 2490) now send the reader.

Writing "LieHighestWeight §§8.4–8.5 (the compact real algebra suppliers and the formally real Albert supplier)" in the first column would make the row agree with those lines.

## C02 — Untouched text: `Suggested.lean` says the compact Albert algebra is not at the pins, but the pinned Tau Ceti has it

The last bullet of the module docstring (line 67) says no Cayley-plane theorem (B3.6–B3.9) is stated because "the compact Albert algebra is not at the pins". The pinned Tau Ceti has `TauCeti.CompactAlbertAlgebra` in `TauCeti/Algebra/AlbertAlgebra/Compact.lean`, with its Jordan product (under `Invertible (2 : R)`), `trace` and the diagonal frame `diagIdempotent`, and `TauCeti/Analysis/AlbertAlgebra/Compact.lean` adds the 27-coordinate norm. So the reason given is out of date, and 9.2's transitivity of F₄ on ordered Jordan frames has its carrier.

A separate pull request could state that theorem and say, for each remaining Cayley-plane theorem, which carrier the pins actually lack.

## N01 — Untouched text: three backticked names in Layer 9 and in the LieHighestWeight supplier row resolve nowhere

`compactAlbertAlgebra` (lines 2316 and 3483) and `compactAlbertDerivation_complexification`, `compactAlbertDerivation_killing_negDef` (lines 2377–2378 and 3483) are declared in no `Suggested.lean` at this head and nowhere in the pinned Tau Ceti; LieHighestWeight §8.5 calls the carrier J. Naming the pinned `TauCeti.CompactAlbertAlgebra ℝ` for the first, and describing the other two in prose as §8.5's derivation base change and negative-definite Killing form, would give the reader something to find.

## Verified sound

The previous review of this folder (at ff785d3) raised no finding. Between that head and this one, this folder, `RepresentationTheory/LieHighestWeight` and `StringOrientation` are unchanged; its two small corrections and its format note are not repaired and are C01, C02 and N01 above (C01's row quoted there; C02 and N01 lie in untouched text).

### Adversarial table

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| Line 2315 / S1.5: trace-one idempotents of §8.5's compact algebra are bounded | compact vs split carrier | Compact: ‖A‖²=trace(A∘A)=trace(A)=1 (pinned `norm_sq_eq_trace_of_isIdempotentElem`). Split: N(x)=0, x≠0 gives unbounded A_t of trace 1. | pass | none |
| Line 2444: §8.5 primitive = trace-one; complete primitive frames have three members | E₀; E₀+E₁; 1 | Traces 1, 2, 3; E₀+E₁ splits, not primitive; primitive traces sum to trace(1)=3. Baez §3.4: rank = trace. | pass | none |
| §8.5 `trace(L_A)=9 trace(A)` (used via line 2490's derivations) | A=1; A=E₀ | L₁=id on 27 dimensions: 27=9·3. L_{E₀}: Peirce dimensions 1, 16, 10 with eigenvalues 1, ½, 0: 1+8=9=9·1. | pass | none |
| 9.2 tangent witness 4[L_x,L_E](E)=x, with §8.5's commutator derivations | x in the ½-Peirce space of E | x∘E=x/2, E∘(x/2)=x/4; x∘(E∘E)−E∘(x∘E)=x/4; times 4 is x. Zero map excluded. | pass | none |
| 9.1 *Needs:* §8.4 division octonions (not the split Zorn algebra) | i=(i,0), j=(j,0), ℓ=(0,1) | (ij)ℓ=(k,0)(0,1)=(0,k); i(jℓ)=(i,0)(0,j)=(0,ji)=(0,−k). Non-associative; N(1,0)=1, split idempotent has norm 0. | pass | none |
| 9.2 ordered-frame transitivity (line 2444 inside it): dimension counts | Spin(9), OP², frames | C(9,2)=36; 52−36=16; frame orbit 16+8=24; stabilizer 52−24=28=C(8,2)=dim Spin(8): transitive, not simply. | pass | none |
| C01: contract row, line 3483 | row's objects against §8.4 and §8.5 | §8.4: octonions, two-generator associativity. §8.5: Albert algebra, trace form, Peirce, primitive = trace-one, complexification, Killing form. Row names §8.4's title only. | C01 | first column |
| C02: docstring line 67 | pinned Tau Ceti | `TauCeti.CompactAlbertAlgebra` (structure), `trace`, `diagIdempotent`, Mul under `Invertible (2 : R)` all present in `Algebra/AlbertAlgebra/Compact.lean`. | C02 | separate pull request |
| N01: three backticked names | search of all `Suggested.lean` at this head and pinned Tau Ceti | 0 hits for `compactAlbertAlgebra`, `compactAlbertDerivation_*`; pin has `CompactAlbertAlgebra`. | N01 | separate pull request |

### Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 9.1 | StringOrientation S1.5 (this head) | `### 1.5 The Cayley plane (S1.5)` | yes: OP² as trace-one idempotents of J₃(𝕆), F₄, Spin(9) isotropy, cells S⁸∪e¹⁶, H*(OP²;ℤ)=ℤ[u]/(u³) | S1.5 takes J₃(𝕆) from LieHighestWeight's two supplier sections by title |
| 9.1 | LieHighestWeight §§8.4–8.5 (this head) | `### 8.4 The compact real algebra suppliers`, `### 8.5 The formally real Albert supplier` | yes: §8.4 division octonions, two-generator associativity; §8.5 compact Albert algebra, fixed 27-coordinate topology | changed citation |
| 9.1 | AlgebraicTopology Layers 4 and 6 (main) | both layer headings | yes: cellular homology; cup products | unchanged |
| 9.2 | StringOrientation S1.5 (this head) | as above | yes: compact connected F₄ of dimension 52, smooth transitive action, Spin(9) isotropy at diag(1,0,0) by the real spin representation | |
| 9.2 | SmoothBundlesConnections B1.4 (main) | `### B1.4 Slices, quotients and homogeneous spaces` | yes | |
| 9.2 | LieGroups Layers 2 and 4 (main) | both layer headings | yes: closed-subgroup theorem; integration for simply connected groups | |
| 9.2 | LieHighestWeight §8.5 (this head) | as above | yes: commutators `[L_A,L_B]` are derivations, primitive = trace-one, frames of three, complexification to split F₄, negative-definite Killing form | changed citation |
| 9.2 | SpinRepresentations Layer 7 (main) | layer heading | yes: real Clifford classification | |
| Supplier contracts, StringOrientation row | LieHighestWeight §8.5 (this head) | as above | yes: the compact Albert algebra whose trace-one idempotents form OP² | changed citation |

- **Record.** Merge base and head have the same 10 layers; no heading or Lean declaration removed, added or retitled. The diff re-points five citations and removes no item.
- **Locators read.** 1: Baez §3.4 (baezOctonions lines 1297 and 1420), rank of a projection equals its trace, behind the §8.5 statement cited at line 2444. The changed lines carry no source locator of their own.
- **Library at the pins.** Opened `TauCeti.CompactAlbertAlgebra`, `trace`, `diagIdempotent` (`TauCeti/Algebra/AlbertAlgebra/Compact.lean`) and `norm_sq_eq_trace_of_isIdempotentElem` (`TauCeti/Analysis/AlbertAlgebra/Compact.lean`); all ten Tau Ceti names on 9.2's *Needs:* line resolve in the pinned Tau Ceti.
- **Citations.** 9 cross-roadmap citations of the changed sections resolved (table above). The untouched layer citations at lines 2377, 2575, 3105 and 3112 still reach Layer 8; line 3112's "leaves this theorem to this roadmap's B3" matches §8.5's pointer to §§9.1–9.2.
- **Automatic checks and build.** The worker's checks passed. Dependency check: `depcheck: 29 roadmaps, 126 edges, 0 problem(s)`, no UPWARD, CYCLE or `moved:` line. `lake env lean` on `Suggested.lean` exits 0 with twelve `declaration uses sorry` warnings and nothing else.
- **Padding probe.** On a scratch copy, each of the twelve `sorry`s replaced by `first | rfl | trivial | infer_instance | simp | aesop`: all twelve fail (eleven unsolved goals, one where aesop makes no progress). The file has no section `variable` and no `set_option`, and the diff does not touch it.
- **Overlaps.** #2772 and #5417 also change this folder and merge cleanly with this head; the description's merge-order block lists both. No id this README cites is dropped by an open head.
- **The pull request's text.** The description's general sentence (citations that name a single section's title or object now name that section; the rest stay layer citations) describes this folder's change, and its LieHighestWeight entry (8 → 6) gives the sections cited. No sentence contradicts the head.

Downstream use: not repeated (a review of the change); the one affected statement, 9.2's transitivity of F₄ on ordered Jordan frames, 4 clauses: carrier J → LieHighestWeight §8.5; trace-one, orthogonal, summing to 1 → §8.5; F₄ transitive on OP² with Spin(9) isotropy → StringOrientation S1.5; SO(9) transitive on S⁸ → pinned `CliffordAlgebra.spinToSpecialOrthogonal_surjective_of_posDef`.

Overlap check: read HomotopySpheres, StringOrientation, CharacteristicClasses; OP², F₄ and its Spin(9) isotropy are StringOrientation S1.5's and are consumed here; the compact Albert algebra is LieHighestWeight §§8.4–8.5's; the change moves no ownership. Ownership against the open new-roadmap pull requests was not reopened, since the change states no new object.

Source independence: changed passages only; 5 passages compared (the five re-pointed lines) with 1 source (Baez), none shared: they are citations of another roadmap and carry no source wording. Largest share of locators not recounted and contents not compared: the diff adds, removes and reorders no layer.

Research link: The headlines are Thom's realization and unoriented-bordism theorems (Thom 1954), the Atiyah–Bott–Shapiro orientation MSpin → KO (1964) and the Spin-to-KO kernel that Rosenberg–Stolz and Kreck–Stolz (1993) use for positive scalar curvature; from the README's summary and References.

## Not verifiable

- Nothing in the changed passages. The fifteen targets of the seeded sample all lie in untouched text the change does not affect and were not reopened; the README flags no locator as unverified.

Automatic checks set aside as false positives: the check that a pull request changes nothing outside the reviewed roadmap's folder (so that edits to other roadmaps cannot pass unseen), rerun without this pull request's list of the folders it owns, reported its 86 other changed READMEs as changes outside the folder. Each is a folder this pull request owns, with a review of its own, and the run that knew the list passed.

## Source issues

- none

## For the human reviewers

- none
