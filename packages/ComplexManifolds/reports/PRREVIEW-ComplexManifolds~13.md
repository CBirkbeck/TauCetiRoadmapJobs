# Review of ComplexManifolds (pull request #6292 at 559db08)

**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of the 62 lines changed since `08ac3b5`, together with the pull request's title and description. The four small corrections of the previous review are all repaired: §1.6 now cites Theorem 1.9 of Curry–Lebl for its local case (read at its locator, it supports the statement), its route ends with Tau Ceti's `IsLocalDiffeomorph.diffeomorphOfInjective` (which I checked produces the stated conclusion), `Suggested.lean` states the manifold form, and the description agrees with the head. There are no findings, no small corrections and no format notes. One point is left to the human reviewers: the cited notes state the theorem without proof, so the route of §1.6 was checked by computation only.

## Previous findings

The previous review (of `08ac3b5`) raised no finding. Its four small corrections:

- C01 — repaired: the route now reads "Tau Ceti's `IsLocalDiffeomorph.diffeomorphOfInjective` makes it a biholomorphism onto `range f` that evaluates as `f`", and both names are on the *Needs:* line and in the From Tau Ceti contract with the file `Geometry/Manifold/LocalDiffeomorph/Injective.lean`.
- C02 — repaired: "has nowhere vanishing Jacobian determinant `det f′` (Curry–Lebl, Theorem 1.9, p. 12)", with a References entry giving arXiv:2411.01056v1, §1.5 and the page; the locator is right.
- C03 — repaired: the description now says "with a proof route from Mathlib and Tau Ceti declarations, which the supplier contracts list".
- C04 — repaired: `Suggested.lean` declares `exists_diffeomorph_range_of_injective`, and its module docstring says "It states one: the theorem of §1.6 …. Every other headline theorem … is proved there".

## Verified sound

| Statement | Instances tried | Values computed (README side / other side) | Result | Change |
|---|---|---|---|---|
| §1.6 local case and its new locator | Curry–Lebl Theorem 1.9 at its place (curry-lebl-scv line 390); `n = 1`, `z²`; `(z₁, z₁z₂)` | README: `U ⊆ ℂⁿ` open, `f` injective holomorphic, `det f′ ≠ 0` / source: same hypotheses and conclusion, §1.5, printed page 12; `z²`: `f′(0) = 0`, two-to-one; det `z₁`, line `z₁ = 0` collapsed | locator, hypotheses and statement agree; no proof in the source | none |
| `exists_diffeomorph_range_of_injective` (Lean) against §1.6 (README) | `M = ∅`; `ℂ ↪ OnePoint ℂ`; discrete `ℂ × ℂ → ℂ²` (finrank `1 ≠ 2`); `z ↦ (z², z³)` | range `∅` open, empty diffeomorphism; range `ℂ` open, `Φ = id`; excluded by `hdim`, image not open; excluded by `hdim`, derivative `(0, 0)` at `0` | Lean binders: finite-dimensional `E`, `F`, equal finrank, `ContMDiff … ∞`, injective; equal to the README's; conclusion evaluates as `f` | none |
| Route's last step, with `IsLocalDiffeomorph.diffeomorphOfInjective` | scratch term from a local diffeomorphism `hl` and injectivity | `⟨hl.isOpen_range, hl.diffeomorphOfInjective hinj, hl.coe_diffeomorphOfInjective_apply hinj⟩` elaborates at the Lean statement's conclusion; `hl.image` is `⟨range f, hl.isOpen_range⟩`; no nonemptiness binder | the cited declarations give the conclusion as stated | none |
| One-tactic probe on the Lean statement | `simp`, `rfl`, `infer_instance`, `aesop`, `exact?` | none closes the goal | not padding; the pin does not prove it (no several-variable injectivity theorem under `TauCeti/Geometry/Manifold/Complex` or `TauCeti/Analysis/Complex`) | none |
| Milestone 1 Dependencies, "injective local diffeomorphisms" | §1.6 *Needs:* line | 8 Mathlib names, 6 Tau Ceti names, 0 roadmap sections / Dependencies names the same library areas and "no other milestone" | agree | none |

The rows for untouched statements stand as in the previous review, of `08ac3b5`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §1.6 (changed) | no other roadmap | — | — | its *Needs:* line names Mathlib and Tau Ceti declarations only |
| Downstream consumers (untouched, cites the changed §1.6's user) | PELModuliPartII §10.2 | yes, at this head (its lines 2115, 2161, 2200, 2335) | yes: the injective lift between manifolds of dimension `n − 1` is a biholomorphism onto an open subset | a consumer, not a supplier |

- Source locators checked against the text, 1: Curry–Lebl Theorem 1.9, §1.5, printed page 12 (curry-lebl-scv line 390; the page's own foot reads 12). The README flags no locator as unverified; the seeded sample (§§1.4, 2.1, 3.1–3.3, 4.4, 5.1, 6.1, 6.3, 6.4, 6.6, 7.1, 7.3, 7.4, 7.6) lies in untouched text the change does not affect.
- Library declarations opened at the pins, 9: `IsLocalDiffeomorph.diffeomorphOfInjective` and `coe_diffeomorphOfInjective_apply` (`TauCeti/Geometry/Manifold/LocalDiffeomorph/Injective.lean`), `TauCeti.deriv_ne_zero_of_injOn` (`TauCeti/Analysis/Complex/Conformal/LocalDegree.lean`), `DifferentiableOn.analyticOnNhd_of_finiteDimensional` (`TauCeti/Analysis/Complex/CauchyIntegralPolydisc.lean`), the two inverse-function theorems (`TauCeti/Geometry/Manifold/Complex/InverseFunction.lean`), and Mathlib's `IsLocalDiffeomorph.isOpenMap`, `isOpen_range`, `image` (`Mathlib/Geometry/Manifold/LocalDiffeomorph.lean`).
- Elaboration: `Suggested.lean` elaborates with the `sorry` warning only; the elaborated type of its one declaration keeps every binder (no section variables are used). No `set_option`, no sorried data.
- Dependency check: `depcheck: 36 roadmaps, 138 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed; the one note is about the bare `import Mathlib`, which is not a remark.
- The record: 7 milestones at the merge base, all kept under their ids and titles; one item added (§1.6), none removed; the diff since `08ac3b5` adds, removes and renumbers no heading.
- Overlap leads: no dropped id, no id only a revision defines; the one other open pull request touching this folder is listed as merging cleanly with this one.
- Title and description: "62 sections in seventeen roadmaps" recounted from the table (17 rows, 62 sections; 24 in eight roadmaps, ComplexManifolds §1.6 among them); the ComplexManifolds row and bullet read against the head, each sentence agrees (new §1.6, the Mathlib and Tau Ceti route, the Curry–Lebl citation and References entry, no proof in the notes, the new `Suggested.lean` declaration and docstring, PELModuliPartII §10.2(i) as user).

Overlap check: read ComplexTori, ComplexKahlerGeometry, SmoothBundlesConnections; nothing shared. ComplexManifolds remains the owner of the several-variable injectivity statement; the one-variable case is Tau Ceti's `TauCeti.deriv_ne_zero_of_injOn`, cited.

Source independence: changed passages only; 3 passages (the local statement of §1.6, the docstring of `exists_diffeomorph_range_of_injective`, the Check with `z ↦ (z², z³)`) compared with 1 source (curry-lebl-scv, Theorem 1.9 and Example 1.5), none shared beyond the statement the mathematics forces; largest share demailly-agbook, unchanged apart from the one new locator; the diff adds, removes and reorders no layer, so contents were not compared again.

Research link: foundational infrastructure for complex manifolds; §1.6 is the step PELModuliPartII §10.2(i) uses for the complex boundary charts of toroidal compactifications of unitary Shimura varieties (Bruinier–Howard–Kudla–Rapoport–Yang 2020, as cited there). Rests on the README and on PELModuliPartII's README.

## Not verifiable

- A published proof of §1.6's local case: the cited notes state Theorem 1.9 and say only that the proof reduces to one variable; no text readable here proves it.
- The roadmap's textbook references other than Demailly and the Curry–Lebl notes: not legally readable here; none is cited in a changed passage.

Automatic checks set aside as false positives: the citation resolver's one lead, `MulAction.isManifold_quotient_of_contMDiffConstSMul` in the References entry for the mathlib4 pull request on quotients of manifolds (untouched text); it is a declaration of that external pull request, not of the pins, so it is expected not to resolve.

## Source issues

- none

## For the human reviewers

- Not tested: §1.6's only source, the Curry–Lebl lecture notes (arXiv:2411.01056v1, Theorem 1.9), states the local theorem without proof; the README's route was checked by computation only, against no published proof.
