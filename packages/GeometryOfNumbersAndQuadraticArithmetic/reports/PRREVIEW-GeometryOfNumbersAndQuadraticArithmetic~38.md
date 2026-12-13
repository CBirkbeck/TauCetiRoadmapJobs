# Review of GeometryOfNumbersAndQuadraticArithmetic (pull request #3027 at f9436a3)

**Verdict:** accepted

**Summary.** An incremental re-review of the 24 lines of the README changed since `382c87f`; `Suggested.lean` is unchanged. The change does two things: the citations of the unitary groups now read ReductiveGroups 9D.10 (the id the section has at this head, after `main`'s §§9D.1–9D.9), and the `𝔽₂` Arf algebra is cited as GeometricTopology Layer 4.3.1 states it, with no gap token left in the README. Both citations resolve and state what is used; no statement changes. No finding. One small correction and one format note are carried over, none blocking; three facts are left for the human reviewers.

## C01 — Two open pull requests that change this README conflict with this pull request, and the description states no order

A reader of either side cannot tell which is rebased on which. The heads of #4628 and #4629 both change `TauCetiRoadmap/GeometryOfNumbersAndQuadraticArithmetic/README.md` and conflict with this head, no longer in that file but in `TauCetiRoadmap/ReductiveGroups/README.md` (whose §9D.10 this roadmap cites), `TauCetiRoadmap/AutomorphicSpectralTheory/README.md`, `TauCetiRoadmap/ZerosOfLFunctions/README.md` and others; the description of this pull request names neither. Those two rewrite citation style and divide layers across the tree, while this one adds statements, so the lighter course is that they are rebased on this one once it merges. One sentence in the description saying so, or the opposite order if that is intended, would settle it. (#4186, #4189 and #4349, named in the previous review, no longer conflict.)

## N01 — 2.5.7 could name the Tau Ceti theorem that is its inclusion case

Carried over. For a square matrix `A` of nonzero determinant over a principal ideal domain, the pinned Tau Ceti proves `length(Rⁿ/A·Rⁿ) = ord(det A)` (`Matrix.length_quotient_range_mulVecLin_eq_ord_det`, `TauCeti/RingTheory/Length/Determinant.lean`), which is `idx(A, gA) = v(det g)` when `gA ⊆ A`. The `*Needs:*` line of 2.5.7 lists only Mathlib; naming this theorem would tell an implementer that what remains is the integer-valued index without inclusion and its additivity.

## Previous findings

- none: the previous review, of `382c87f`, had no finding.
- C01 of that review (conflicting open pull requests, no stated order) — not repaired: written again above, now with two pull requests.
- C02 of that review (two adders of ReductiveGroups §9D.1) — deferred (D01); see below.
- C03 of that review (inherited `gap:finite-quadratic-arf`) — repaired: the overview, §6.8, the scope paragraph and the supplier contracts cite "GeometricTopology Layer 4.3.1's finite quadratic Arf algebra"; no `gap:` token and no "must provide" remains in the README.
- N01 of that review — written again above.

## Deferred findings

- D01 — resolved: the section is §9D.10 at this head, after `main`'s §§9D.1–9D.9; 2.4.7, the Layer 2 dependencies and the contracts cite 9D.10; no other open head adds a §9D.10.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result | Change |
|---|---|---|---|---|
| 2.4.7, whose statement, proof and `*Needs:*` now cite ReductiveGroups 9D.10 | number field `E/K` against the supplier's hypotheses; n = 1; n ≥ 2; `ℚ(i)/ℚ` | supplier: separable quadratic field extension, n ≥ 1; gives `U(V)`, `SU(V)` simply connected form of `SL_n`, `U(1)`, `det` onto with kernel `SU`. n = 1: `SU` trivial. `(3+4i)/5`: 9/25 + 16/25 = 1 | hypotheses covered (characteristic 0 is separable); what 2.4.7 uses is stated | none |
| §6.8, `wallFormGroupArf` injectivity, citing GeometricTopology 4.3.1's classification over `𝔽₂` | planes `xy` and `x² + xy + y²`; sum of two anisotropic planes; the plane with `μ(e) = μ(f) = 1` | Arf: 0·0 = 0 and 1·1 = 1; two anisotropic planes: 1 + 1 = 0, isometric to two hyperbolic ones (supplier's Check); Wall plane: 1·1 = 1 | supplier states classification by dimension and Arf; values agree with §6.8 | none |
| Supplier contract for GeometricTopology 4.3.1 (zero count, Lagrangian criterion) | m = 1 both planes; m = 2; m = 0 | `xy`: zeros (0,0), (1,0), (0,1) = 3 = 2¹ + 2⁰; anisotropic: 1 = 2¹ − 2⁰; m = 2, Arf 0: 10 = 2³ + 2¹; m = 0 excluded here ("for m ≥ 1"), supplier gives 1 separately. `xy`: `U = ⟨(1,0)⟩` of dimension 1 = m; anisotropic plane: no nonzero zero | contract equals the supplier's statement, clause by clause | none |

The rows for the statements the change does not touch stand as in the previous review, of `382c87f`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.4.7 (statement, proof, `*Needs:*`) | ReductiveGroups 9D.10 | yes, at this head: "9D.10 Unitary groups of Hermitian spaces" (added by this pull request, last unit of Layer 9D) | yes: `U(V)`, `SU(V)` a simply connected semisimple form of `SL_n`, the norm-one torus `U(1)`, `det : U(V) → U(1)` | formerly written 9D.1 |
| 2.4.7 (`*Needs:*`) | AdelicAlgebraicGroups Layer 1, §3.4 (*class-number-finite*), §4.2 (*strong-approximation-sufficiency*) | yes: Layer 1 "adelic points of algebraic groups", §3.4 "Adelic reduction and arithmetic quotients", §4.2 "Strong approximation and arithmetic closures", each label in its section | yes, as in the previous review | untouched words on a changed line |
| Layer 2 Dependencies | ReductiveGroups 9D.10; §§9B.5–9B.8 | yes: 9D.10 as above; 9B.5–9B.8 present ("Orthogonal groups of a quadratic module and the Dickson invariant", "Clifford groups, general spin groups and spin groups") | yes | |
| Layer 2 Dependencies | QuadraticFormInvariants Layers 0–6, 9; GlobalQuadraticForms Layers 5, 6; ClassFieldTheory Layer 6; SchemeAndStackFoundations §2.11; SuccessiveMinima 0.1; AdelicAlgebraicGroups Layer 1, §3.4, §4.2; SpinRepresentations Layer 2 (under RepresentationTheory); Completed IntegralLattices | yes, each heading present at this head | yes, as in the previous review | untouched words on a changed line |
| §6.8 (Arf paragraph, surgery paragraph, `*Needs:*`) | GeometricTopology Layer 4.3.1 | yes: "4.3.1 Quadratic refinements and proper links", paragraph **Finite quadratic Arf algebra** | yes: Arf on a symplectic basis, basis independence, isometry invariance, additivity, plane decomposition, classification by dimension and Arf, zero count for m ≥ 1, the half-dimensional criterion | GeometricTopology is on `main` and is not changed by this pull request |
| §6.8 (`*Needs:*`) | IntegralLattices milestone 6A | yes | yes: indefinite unimodular classification | untouched words on a changed line |
| Scope and ownership; supplier contracts (paragraph and table row) | GeometricTopology Layer 4.3.1 | yes | yes, as above | |
| supplier contracts | ReductiveGroups 9D.10; ReductiveGroupsPartII RG2.3.1, RG2.3.3 | yes | yes | RG2.3 untouched words on a changed line |
| 2.4 (2.4.1 `*Needs:*`; 2.4.2 `*Needs:*`) | QuadraticFormInvariants Layer 6 | yes, on main: "Layer 6: forms over a nonarchimedean local field" (6A–6E) | yes: regular forms over a nonarchimedean local field with 2 invertible, square classes and their count, and the classification by dimension, discriminant and Hasse invariant (6D), which the local isometry relation of 2.4.1 and the unit square classes `R×K×²` of 2.4.2 use | untouched lines of a section the diff changes; 2 invertible covers the number-field completions used, dyadic ones included |
| 2.4 (2.4.1 statement and `*Needs:*`) | GlobalQuadraticForms Layer 6 | yes, on main: "Layer 6: representation and isometry", §6.3 "Hasse–Minkowski isometry" | yes: two regular forms over a number field are isometric exactly when they are at every finite and every real place, which is the rational-space identification with archimedean data that 2.4.1 asks for when the spaces vary | untouched lines |
| 2.4 (2.4.5 `*Needs:*`) | SpinRepresentations Layer 2 (under RepresentationTheory) | yes, on main: "Layer 2: the Pin and Spin groups and the double covers", §2.2 "The native twisted-conjugation homomorphisms" | yes: the homomorphism `Spin(Q) → SO(Q)` by twisted conjugation over a commutative ring with 2 invertible, whose image 2.4.5 takes at each finite place | untouched lines; the image itself is the two Tau Ceti declarations the same line names |
| §6.8 (`rationalFormationParity`: source line and `*Needs:*`) | QuadraticFormInvariants Layer 1 | yes, on main: "Layer 1: hyperbolic planes and Witt theory" | yes: a regular isotropic form splits off a hyperbolic plane, the Witt decomposition into hyperbolic planes and an anisotropic part, and the Witt index as the maximal dimension of a totally isotropic subspace, which give the hyperbolic basis of the determinant argument | untouched lines; over `ℚ`, 2 is invertible as the layer requires |

- The 12 changed lines read one by one against the previous head: 5 replace "9D.1" by "9D.10" (six occurrences), 7 drop the gap token or the "must provide" wording around GeometricTopology 4.3.1. No other word changes.
- ReductiveGroups at this head: Layer 9D has §§9D.1–9D.9 from `main` and §9D.10 from this pull request; that README's own mentions (overview, references) say §9D.10. No citation of the unitary groups as 9D.1 remains in the tree.
- GeometricTopology 4.3.1 read in full at this head (identical to `main`): the carrier is `QuadraticForm (ZMod 2) V` with nondegenerate polar form, which is the Mathlib `QuadraticMap` the contract names.
- Record: no layer or item removed or renumbered by this round; against the merge base the folder differs by 397 lines, 0 layer ids lost, Layer 2a added.
- Elaboration: `Suggested.lean` elaborates at the pins with 23 `sorry` warnings and no error.
- Automatic checks: all passed. Dependency check: `depcheck: 36 roadmaps, 159 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Changes against the base outside roadmap folders: none.
- The pull request's text: its sentence on this roadmap (Layer 2a; §§2.4.7–2.4.8, 2.7.4–2.7.7, 2.9.2, 2.9.3a, §2.12 with 2.12.1–2.12.4, §2.9 retitled; §§2.2.6, 2.5.7; §§3.2.8–3.2.9) agrees with the head; this round adds or drops no supplier, section or declaration.

Overlap check: read HermitianFormsAndLattices, HermitianKTheoryOfPoincareCategories, GeneralAlgebraicKTheory as in the previous review; Landherr's theorem, special genera, neighbours, Jordan splittings and hermitian local densities are owned here and cited as corollaries by HermitianFormsAndLattices; nothing shared with the other two. The change of this round adds no object; the `𝔽₂` Arf algebra stays GeometricTopology's.

Source independence: changed passages only; the 12 changed lines hold no source locator and no new prose (a supplier id and the wording of one supplier citation), so 0 passages were compared with 0 sources; largest share and contents as in the previous review (Kirschmer 2016, 20 of 55 locators in the pull request's change to this folder; independent), no layer being added, removed or reordered since. The body of Voight2026 was not read.

Research link: Layer 2a and 2.4.7–2.4.8, 2.7.4–2.7.7, 2.12, 3.2.8–3.2.9 state Landherr's classification (1936), Jacobowitz's local theory (1962), Shimura's special genera (1964) and the Gan–Yu densities (2000), used by the hermitian mass formula (Gan–Hanke–Yu 2001; Kirschmer 2016, Chapter 4) and Kudla's coherent collections (1997). Rests on the README's sources and Kirschmer 2016.

## Not verifiable

- Voight2026 (Theorem 9.4.9, Lemma 9.5.3, Definition 9.6.1, Lemma 9.6.4, cited by 2.2.6 and 2.5.7; Definition 9.7.13, cited by 3.3.1): the book's text is not among the texts held for this roadmap. Not touched by this round's change.
- Landherr 1936, Jacobson 1940, Jacobowitz 1962, Shimura 1964, Kneser 1957, O'Meara 1963, Scharlau 1985, Knus 1991, Witt 1937, Gan–Yu 2000, Hironaka 1998, Braun 1941, Kudla 1997, Harris–Kudla–Sweet 1996, Hoffmann 1991, Schiemann 1998: no open legal copy was read; as in the previous review, and not touched by this round's change.
- The seeded sample: none of its fifteen targets has a statement or a locator in the changed lines; their locators were not read again.

## Source issues

- none

## For the human reviewers

- Decision applied (published theorems live in the general roadmaps): Landherr's theorem, on `main` in HermitianFormsAndLattices §§3.1–3.2, is stated here in 2a.1–2a.2; those sections remain there as corollaries citing 2a.1–2a.2, and both `Suggested.lean` files declare the Gram-matrix statements, each in its own namespace.
- The change's most-cited source, Kirschmer 2016, is a Habilitationsschrift on its author's page (README References); the refereed sources it quotes for these theorems (Landherr 1936, Jacobowitz 1962, Shimura 1964, Gan–Yu 2000) are paywalled and were not read.
- Not tested: the body of Voight2026, cited for 2.2.6 and 2.5.7, was not read (only its errata list, in an earlier review); its wording was not compared.
