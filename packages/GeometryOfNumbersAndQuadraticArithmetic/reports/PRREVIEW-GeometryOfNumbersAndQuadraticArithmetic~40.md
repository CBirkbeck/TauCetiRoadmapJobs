# Review of GeometryOfNumbersAndQuadraticArithmetic (pull request #3027 at 9b33c79)

**Verdict:** accepted

**Summary.** An incremental re-review of the 2 lines of the README changed since `f9436a3`; `Suggested.lean` is unchanged. The one changed line is the `*Needs:*` line of 3.3.8, which now reads "§3.3 (item 3.3.7)" where it read "3.3.7"; the item is in §3.3 and defines the local types that 3.3.8 evaluates, so the citation is true and no statement changes. No finding. One small correction and one format note are carried over, none blocking; three facts are left for the human reviewers.

## C01 — An open pull request that changes this README conflicts with this pull request, and the description states no order

A reader of either side cannot tell which is rebased on which. The head of #4629 changes `TauCetiRoadmap/GeometryOfNumbersAndQuadraticArithmetic/README.md` and conflicts with this head, not in that file but in `TauCetiRoadmap/RiemannHypothesisForDirichletLFunctions/BaseChangeAndGaloisRepresentationsForUnitaryGroups/README.md`. The description lists #4629 among the pull requests that also change this roadmap ("Also changed by #4629 (roed-math), #5417 (roed-math), #2772 (CBirkbeck)") and gives no order for it. #4629 divides layers into sections across the tree, while this one adds statements, so the lighter course is that it is rebased on this one once it merges. One sentence in the description saying so, or the opposite order if that is intended, would settle it. (#4628, named in the previous review, is merged and no longer conflicts; #5417 and #2772 merge cleanly with this head.)

## N01 — 2.5.7 could name the Tau Ceti theorem that is its inclusion case

Carried over. For a square matrix `A` of nonzero determinant over a principal ideal domain, the pinned Tau Ceti proves `length(Rⁿ/A·Rⁿ) = ord(det A)` (`Matrix.length_quotient_range_mulVecLin_eq_ord_det`, `TauCeti/RingTheory/Length/Determinant.lean`), which is `idx(A, gA) = v(det g)` when `gA ⊆ A`. The `*Needs:*` line of 2.5.7 lists only Mathlib; naming this theorem would tell an implementer that what remains is the integer-valued index without inclusion and its additivity.

## Previous findings

- none: the previous review, of `f9436a3`, had no finding.
- C01 of that review (conflicting open pull requests, no stated order) — partly repaired: one of the two is merged; written again above for #4629, whose conflict is now in one README of the family.
- N01 of that review — not repaired: the `*Needs:*` line of 2.5.7 reads "Mathlib `Module.length`, `Submodule.exists_smith_normal_form_of_le`"; written again above.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result | Change |
|---|---|---|---|---|
| 3.3.8, `maximalLocalMassFactor`, whose `*Needs:*` line now cites "§3.3 (item 3.3.7)" | odd rank, `q=2, r=1`, types `I`, `IIPlus`, `IIMinus`; even rank, `q=2, r=2`, types `I`, `II`, `III`; type `zero`; `q=3, r=1` odd | odd: `(2²−1)/(2·3) = 1/2`, `(2+1)/2 = 3/2`, `(2−1)/2 = 1/2`, equal to the Check; even: `(1·3)/6 = 1/2`, `(3·5)/6 = 5/2`, `1/2`; zero: 1; `q=3`: `8/8 = 1`, `2`, `1` | formula and Check agree; denominators 2 and `2(q+1)` nonzero | none |
| 3.3.7, `MaximalMassLocalType`, the item the changed line cites | the seven cases against the types 3.3.8 evaluates, by parity of rank | 3.3.7, odd rank: `zero`, `I`, `IIPlus`, `IIMinus`; even rank: `zero`, `I`, `II`, `IIIPlus`, `IIIMinus`. 3.3.8 gives a value for exactly these, each parity | the cited item supplies every type 3.3.8 uses; it stands in §3.3 (between the headings of 3.3 and 3.4) | none |

The rows for the statements the change does not touch stand as in the previous review, of `f9436a3`.

The changed line itself cites no other roadmap: its `*Needs:*` names an item of this roadmap and two prerequisites in words that the previous head had already. The section it stands in, §3.3, cites these roadmaps on lines this round does not change; each was resolved again at this head:

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 3.3 (number-ring finiteness, trace-lattice deductions, class finiteness) | IntegralLattices 0E, 2A–2G (2A, 2C, 2G singly) | yes: Layer 0 and Layer 2 carry the labels; "2G. Reduction and finiteness of classes (native)", and 2A–2E named as native labels in Layer 2 | yes: finitely many vectors of bounded norm (2A), finite automorphism group of a definite lattice (2C), finitely many classes of given rank and determinant (2G), which the trace lattice uses | untouched lines |
| 3.3 (archimedean volume, `*Needs:*` of the pinned gauge Jacobian) | IntegralLattices §7E | yes: "7E. The archimedean factor" | yes: the bi-invariant metric with `E_ij − E_ji` orthonormal, the sphere fibration and the Euclidean volume of `SO(n)` | untouched lines |
| 3.3 (`*Needs:*` of the mass–Tamagawa comparison) | AdelicAlgebraicGroups Layer 2, Layer 3 | yes: "Layer 2: characters, quotient measures and Tamagawa measures" (§2.4 "Gauge forms and Tamagawa normalization"), "Layer 3: reduction and arithmetic quotients" (§3.4 "Adelic reduction and arithmetic quotients") | yes: Tamagawa measure from a gauge form, quotient measures, finite volume of the adelic quotient, also for an indefinite form | untouched lines |
| 3.3 (`*Needs:*` of the orthogonal Tamagawa number) | AdelicAlgebraicGroups Layers 1–3 | yes: Layer 1 "adelic points of algebraic groups", Layers 2 and 3 as above | yes | untouched lines |
| 3.3 (Weil operators; quaternion Tamagawa number) | AnalyticNumberTheoryPartII §§5.3g–5.3h | yes: "§5.3g Local characters, self-dual measures and Fourier inversion", "§5.3h Adelic Schwartz–Bruhat functions and Poisson summation" | yes: §5.3h is stated for a finite-dimensional space over a number field with a nondegenerate pairing, which covers `V` with the polar pairing and `D_𝔸` | untouched lines |
| 3.3 (source line of the quaternion Tamagawa number) | ClassFieldTheory (Hilbert 90, idèle-class quotient) | yes: the idèle class group `C_K` and Hilbert 90 are in its text | yes, as named in words | no section number is given; a source line, not a `*Needs:*` |
| 3.3 (rank three; `*Needs:*` of the orthogonal Tamagawa number) | QuadraticFormInvariants Layer 2; Layers 1–2 and 5–6 | yes: "Layer 1: hyperbolic planes and Witt theory", "Layer 2: quaternion algebras and the four-fold splitting criterion", "Layer 5: the Brauer-valued invariants", "Layer 6: forms over a nonarchimedean local field" | yes: Witt cancellation and isotropic splitting, the even Clifford quaternion algebra in rank three, local classification | untouched lines |
| 3.3 (`*Needs:*` of the `O`/`SO` class comparison) | QuadraticFormInvariants Layer 1 | yes, as above | yes: reflections generate the orthogonal group of a regular form over a field | untouched lines |
| 3.3 (`*Needs:*` of the local type invariants) | QuadraticFormInvariants Layers 5–6 | yes, as above | yes: Hilbert symbols, Hasse invariant, forms over a nonarchimedean local field | untouched lines |
| 3.3 (`completedDedekindZeta_eq_factor_mul`, statement, source and `*Needs:*`) | LFunctions Layer 0 `AnalyticLFunctionData.gammaFactor`; Layer 3 `dedekindZetaC`, `dedekindZetaC_eq`, `completedDedekindZeta`, `completedDedekindZeta_eq`, `completedDedekindZeta_one_sub`, `dedekindZetaData`, `eventuallyEq_of_meromorphic_of_eqOn_halfPlane` | yes: "Layer 0: completed L-function data", "Layer 3: Dedekind zeta"; each name is in that README | yes: continuation, agreement with Mathlib's `dedekindZeta` on `Re s > 1`, the functional equation `s ↦ 1 − s`, propagation of an identity from a half-plane | at the pin the two agreement theorems are `dedekindZetaC_eq_dedekindZeta` and `completedDedekindZeta_eq_mul_dedekindZeta`; the README uses LFunctions' own short names |
| 3.3 (same item) | LFunctions Layer 5 | yes: "Layer 5: finite-order Hecke L-functions" | yes: the continued L-function of a finite-order Hecke character, here `η_{E/K}`, and its value at `1 − r` | untouched lines |
| 3.3 (same item) | AnalyticNumberTheoryPartI §2.7 | yes: "2.7 Quadratic zeta factorization and the residue quotient" | yes: `ζ_E(s) = ζ_F(s) L_f(s, η)` on `Re s > 1` for a quadratic extension of number fields, ramified factors included | this pull request changes that folder, not §2.7's statement |
| 3.3 (pinned gauge Jacobian, statement and `*Needs:*`) | ReductiveGroups Layer 9; §§9B, 9B.6 | yes: "Layer 9: pinned Chevalley–Demazure group schemes over ℤ", "9B. Pinned groups and their explicit carriers", "9B.6 Orthogonal groups of a quadratic module and the Dickson invariant" | yes: root maps, cocharacter lattice, the pinned split `SO` | untouched lines |
| 3.3 (same item) | DifferentialGeometry 12.1, 12.4 | yes: "12.1 Metrics", "12.4 Volume form, density, measure" in Layer 12 | yes: Riemannian metrics, and the density and measure of a metric | untouched lines |
| 3.3 (smooth integral stabilizer model, the item after the changed line) | ReductiveGroupsPartII RG2.3.1, RG2.3.3 | yes: "RG2.3.1 smooth affine models and their closures", "RG2.3.3 Bruhat–Tits and parahoric group schemes" | yes: the smooth affine model, its special-fibre quotient and schematic closure; this is where the "smooth integral stabilizer models" of the changed `*Needs:*` line come from | untouched lines |

- The changed line read against the previous head: "3.3.7" became "§3.3 (item 3.3.7)"; no other word changes. `main` has the same line, word for word, so this round's change is the merge of `main`.
- Source locators: the changed line keeps its source line (Kirschmer Definition 3.1; Gan–Hanke–Yu Tables 3–4, Proposition 6.12) unchanged; not read again.
- Library declarations opened at the pin: 1 (`Matrix.length_quotient_range_mulVecLin_eq_ord_det`, `TauCeti/RingTheory/Length/Determinant.lean`, for N01).
- Record: no layer or item removed or renumbered by this round; against the merge base the folder differs by 397 lines, 0 layer ids lost, Layer 2a added. No `gap:` token and no "must provide" in the README.
- Elaboration: `Suggested.lean` elaborates at the pins with 23 `sorry` warnings and no error.
- Automatic checks: all passed. Dependency check: `depcheck: 35 roadmaps, 157 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Changes against the base outside roadmap folders: none. The files changed outside the folder since `f9436a3` are those of `main`, merged into the branch.
- The pull request's text: its sentence on this roadmap (Layer 2a; §§2.4.7–2.4.8, 2.7.4–2.7.7, 2.9.2, 2.9.3a, §2.12 with 2.12.1–2.12.4, §2.9 retitled; §§2.2.6, 2.5.7; §§3.2.8–3.2.9; the two declarations `hermitian_congr_iff_forall_place` and `exists_hermitian_localizations_iff`) agrees with the head; this round adds or drops no supplier, section or declaration.

Overlap check: read HermitianFormsAndLattices, HermitianKTheoryOfPoincareCategories, GeneralAlgebraicKTheory as in the previous review; Landherr's theorem, special genera, neighbours, Jordan splittings and hermitian local densities are owned here and cited as corollaries by HermitianFormsAndLattices; nothing shared with the other two. The change of this round adds no object. This roadmap cites neither of the two ids that this pull request and another open one both add to other roadmaps.

Source independence: changed passages only; the changed line holds no new prose and no new locator (a section sign and the word "item" before an id), so 0 passages were compared with 0 sources; largest share and contents as in the previous review (Kirschmer 2016, 20 of 55 locators in the pull request's change to this folder; independent), no layer being added, removed or reordered since. The body of Voight2026 was not read.

Research link: Layer 2a and 2.4.7–2.4.8, 2.7.4–2.7.7, 2.12, 3.2.8–3.2.9 state Landherr's classification (1936), Jacobowitz's local theory (1962), Shimura's special genera (1964) and the Gan–Yu densities (2000), used by the hermitian mass formula (Gan–Hanke–Yu 2001; Kirschmer 2016, Chapter 4) and Kudla's coherent collections (1997). Rests on the README's sources and Kirschmer 2016.

## Not verifiable

- Voight2026 (Theorem 9.4.9, Lemma 9.5.3, Definition 9.6.1, Lemma 9.6.4, cited by 2.2.6 and 2.5.7; Definition 9.7.13, cited by 3.3.1): the book's text is not among the texts held for this roadmap. Not touched by this round's change.
- Landherr 1936, Jacobson 1940, Jacobowitz 1962, Shimura 1964, Kneser 1957, O'Meara 1963, Scharlau 1985, Knus 1991, Witt 1937, Gan–Yu 2000, Hironaka 1998, Braun 1941, Kudla 1997, Harris–Kudla–Sweet 1996, Hoffmann 1991, Schiemann 1998: no open legal copy was read; as in the previous review, and not touched by this round's change.
- The seeded sample: of its fifteen targets only "3.3 Finite stabilizers, genus classes and mass" holds the changed line, whose statement and locators did not change; the sample's locators were not read again.

## Source issues

- none

## For the human reviewers

- Decision applied (published theorems live in the general roadmaps): Landherr's theorem, on `main` in HermitianFormsAndLattices §§3.1–3.2, is stated here in 2a.1–2a.2; those sections remain there as corollaries citing 2a.1–2a.2, and both `Suggested.lean` files declare the Gram-matrix statements, each in its own namespace.
- The change's most-cited source, Kirschmer 2016, is a Habilitationsschrift on its author's page (README References); the refereed sources it quotes for these theorems (Landherr 1936, Jacobowitz 1962, Shimura 1964, Gan–Yu 2000) are paywalled and were not read.
- Not tested: the body of Voight2026, cited for 2.2.6 and 2.5.7, was not read (only its errata list, in an earlier review); its wording was not compared.
