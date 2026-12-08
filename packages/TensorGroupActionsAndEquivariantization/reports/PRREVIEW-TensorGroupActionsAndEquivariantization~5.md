# Review of TensorGroupActionsAndEquivariantization (pull request #4751 at f4346a3)

**Verdict:** accepted

**Summary.** Accepted, on an incremental re-review of the 4 lines changed since `d9ef877`: the previous review had no finding, and both of its small corrections are repaired without a new problem. The Mathlib name in the *Needs:* line of 3.1 now elaborates at the pin, and the Mathlib contract no longer promises a graded-category carrier that 3.1 says is built here. There is one small correction, about a stale sentence of the description, and no format note; one point is left for the human reviewers.

## C01 — The description still calls `d9ef877` the current head

The third paragraph of the description says "current head `d9ef8771bfc921326986df23bea3c3d997152c94` [CI] passed", while the head is `f4346a3`; the last paragraph then says that the previous head's CI is historical and the current one pending, so the two paragraphs disagree about which head is current. Change the earlier sentence to "previous head `d9ef877…` CI passed", or drop the head hashes from that paragraph, since each goes out of date with the next commit.

## Previous findings

- C01 — repaired: the *Needs:* line of 3.1 (line 190) reads "Mathlib `CategoryTheory.Limits.HasFiniteBiproducts` for extension over finite homogeneous sums"; the name elaborates at the pin.
- C02 — repaired: the contract "From Mathlib and Tau Ceti" (line 301) reads "finite biproducts and existing centre carriers", which agrees with 3.1's "The G-graded category and crossed-braiding carrier are constructed here".

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 3.1 *Needs:* the two Mathlib names | `#check` at the pin | `CategoryTheory.Limits.HasFiniteBiproducts : (C) → [Category C] → [HasZeroMorphisms C] → Prop`; `CategoryTheory.BraidedCategory : (C) → [Category C] → [MonoidalCategory C] → Type` | both exist | none |
| Contract "existing centre carriers" | `#check` at the pin; Conventions line 48 | `CategoryTheory.Center C` and `CategoryTheory.HalfBraiding X` elaborate; the Conventions use `HalfBraiding.β X : A⊗X ≅ X⊗A`, `γ_X = (β X).inv` | a centre carrier exists and is the one the README uses | none |
| Contract against 3.1 on the grading | lines 192–194 beside line 301; search of the README for "graded" | 3.1: graded category and crossed braiding constructed here; contract: no graded carrier named; remaining "graded" at line 254 is a scope deferral | consistent | none |
| 3.1: braiding on `C^G` via `c_{X,Y}` then `u_g^Y ⊗ id_X` (cited by the changed line) | `G = 1` | `C = C_1`, `u_1 = id`, so the braiding is `c_{X,Y}`: the neutral component's own braiding, and `C^G = C` | consistent with "the neutral component is braided" | none |

The rows for untouched statements stand as in the previous review, of `d9ef877`.

- Source locators checked against the text: none added or changed by the diff; the seeded target 3.1 keeps its locators ([EGNO] Definition 8.24.1, Theorem 8.24.3; [DGNO] Theorem 4.44, §4.4.4), verified in the earlier reviews.
- Library declarations opened at the pin: `CategoryTheory.Limits.HasFiniteBiproducts` (`Mathlib/CategoryTheory/Limits/Shapes/Biproducts.lean`, in `namespace CategoryTheory.Limits`), `CategoryTheory.BraidedCategory`, `CategoryTheory.Center`, `CategoryTheory.HalfBraiding`.
- Cross-roadmap citations resolved: none added or changed; no section renumbered, so citations of this roadmap by others are unaffected.
- Dependency check: `depcheck: 50 roadmaps, 196 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed, including the targeted build. Elaboration of `Suggested.lean`: no message (no declaration, no `sorry`); nothing to `#check` against the README and nothing to probe for padding.
- Headlines: unchanged; each lacks the tensor category `C^G` or `D_G` at the pins, as the module docstring says. No change outside the folder.
- Pull request text: read against the head; the supplier list and the follow-up paragraph on the two corrections agree with it; one stale sentence (C01).

Overlap check: read ConcreteFusionCategories, FusionExtensionsAndBrauerPicard, TensorMoritaAndCentres, BraidedFusionAndModularData (open heads) and PivotalSpherical, PresentationsOfMonoidalCategories, OcneanuRigidity (main) as placed by the previous review; the change touches no owned object, and the owners stand as there: module functors with FiniteTensorAndExactModuleCategories §1.1 (cited), equivariant module functors and the G-graded and crossed-braiding carriers with this roadmap.

Source independence: changed passages only; 2 passages compared with 2 sources (DGNO, EGNO), none shared (a library name and a contract clause, neither in a source's wording); largest share EGNO, 21 of 32 locators; the diff adds, removes and reorders no layer, so the earlier contents comparison stands (independent).

Research link: Layer 2 is the Bruguières–Müger de-equivariantization as in Drinfeld–Gelaki–Nikshych–Ostrik 2010, Theorem 4.18; Layer 3 is the Kirillov–Müger correspondence ([EGNO] Theorem 8.24.3; [DGNO] Theorem 4.44, Proposition 4.56), consumed by the extension theory planned in FusionExtensionsAndBrauerPicard. Rests on [EGNO] §8.24 and [DGNO] §4, both read.

## Not verifiable

- Agreement of the numbering of the author's final version of [EGNO] with the printed book: the copy read is marked as the author's final version; the corrections list cites the same numbers and pages for the two entries compared.

## Source issues

- **Misprint** in EGNO at Definition 8.24.1, diagram (8.105), p. 254: the source says the tensorator on the bottom arrow has index `T_g(Y), X`; it should be index `T_h(Y), X`; affects nothing; corrected in print at the authors' corrections list, entry for p. 254.

## For the human reviewers

- **Not tested.** `Suggested.lean` states no target: every headline lacks a carrier at the pins (its module docstring). The README's "Authorship and sources" paragraph (lines 23–26) says the draft was developed with "sol 6.1".
