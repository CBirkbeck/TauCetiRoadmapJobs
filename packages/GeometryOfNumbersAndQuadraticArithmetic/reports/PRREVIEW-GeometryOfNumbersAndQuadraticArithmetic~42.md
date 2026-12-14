# Review of GeometryOfNumbersAndQuadraticArithmetic (pull request #3027 at 7a67de5)

**Verdict:** accepted

**Summary.** An incremental re-review of the 56 lines changed since `9b33c79`. All of them are in the two generated status files of the folder (`STATUS.md`, `PROGRESS.md`), which arrive with the merge of `main` and are identical to `main`'s; `README.md` and `Suggested.lean` are unchanged, so no statement, section, supplier or declaration changes. No finding. The earlier small correction is settled by the description as it stands; one format note is carried over, not blocking; three facts are left for the human reviewers.

## N01 — 2.5.7 could name the Tau Ceti theorem that is its inclusion case

Carried over. For a square matrix `A` of nonzero determinant over a principal ideal domain, the pinned Tau Ceti proves `length(Rⁿ/A·Rⁿ) = ord(det A)` (`Matrix.length_quotient_range_mulVecLin_eq_ord_det`), which is `idx(A, gA) = v(det g)` when `gA ⊆ A`. The `*Needs:*` line of 2.5.7 lists only Mathlib; naming this theorem would tell an implementer that what remains is the integer-valued index without inclusion and its additivity.

## Previous findings

- none: the previous review, of `9b33c79`, had no finding.
- C01 of that review (conflict with #4629, no stated order) — repaired: the description's "Shared folders" paragraph reads "No order is fixed against a pull request listed under “Also changed by”: whichever of the two merges second is rebased onto the first", and lists #4629 so for this roadmap.
- N01 of that review — not repaired: the `*Needs:*` line of 2.5.7 reads "Mathlib `Module.length`, `Submodule.exists_smith_normal_form_of_le`"; written again above.

## Verified sound

The diff changes no statement; the rows are for two statements the changed status text cites (0.2.4, reported as proved past the pin, and 3.1.3, named as the frontier of Layer 3).

| Statement | Instances tried | Values computed (each side) | Result | Change |
|---|---|---|---|---|
| 0.2.4, `det Gram(b)·det Gram(d) = 1` for biorthogonal real bases | `n=0`; `n=1`, `b=(2)`; `n=2`, `b=(1,0),(1,1)`; `b=(2,0),(0,3)`; control: `d` outside the span of `b` in `ℝ³` | empty: `1·1`; `4·¼ = 1`; `d=(1,−1),(0,1)`: `det[[1,1],[1,2]]·det[[2,−1],[−1,1]] = 1·1`; `36·(1/36)`; control `b=e₁,2e₂`, `d=e₁+e₃, e₂/2`: `4·½ = 2 ≠ 1` | holds for bases; the status file's "d in the span of b" is the hypothesis the control shows is needed | none |
| 3.1.3, `finite_hermitian_isometry_formula`: `q^{n(2m−n)} ∏_{i<n+a}(1−(−q)^{i−m})` | `m=n=1, a=0`, `q=2, 3`; `m=n=1, a=1`; `m=2, n=1, a=1, q=2` | `2·(3/2) = 3 = q+1` norm-one elements of `𝔽₄`; `3·(4/3) = 4`; factor `i=1` is `1−1 = 0`: no isotropic vector on an anisotropic line; `8·(3/4)·(3/2) = 9 = (q²−1)(q+1)` nonzero isotropic vectors | README, Lean signature (product over `range (n + dim ker B)`) and the status file's formula agree | none |

The rows for the statements the change does not touch stand as in the previous review, of `9b33c79`.

No section of the README changed, so no `*Needs:*` citation of another roadmap is new or altered; the table of the previous review stands, and the dependency check was run again:

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| none changed | — | — | — | `README.md` is byte-identical to `9b33c79`; the citations of §3.3 were resolved in the previous review |

- Change read: `git diff 9b33c79 HEAD` on the folder touches `STATUS.md` (47 lines) and `PROGRESS.md` (9 lines) only; both equal `main`'s copies. They are generated; their new entries name declarations of Tau Ceti `7b8485a`, later than the pin `f98bd9c` (`Matrix.det_gram_mul_det_gram_eq_one`, `Matrix.hermitianEmbeddingCount`, the finite-field Arf theorems are absent at the pin), so no item of the README owes a declaration name and no `Suggested.lean` statement is proved at the pin by them.
- Library declarations opened at the pin: 2 (`TauCeti.IntegralHermitianLattice` with constructor `ofCarrier`, `TauCeti/LinearAlgebra/SesquilinearForm/IntegralHermitianLattice/Basic.lean`, the name 2.7.1 uses; `Matrix.length_quotient_range_mulVecLin_eq_ord_det`, used in `TauCeti/RingTheory/DiscreteValuationRing/Length.lean`, for N01).
- Pins: `lake-manifest.json` and `lean-toolchain` unchanged since `9b33c79`.
- Record: against the merge base the folder's README and Lean file differ by 397 lines, 0 layer ids lost, Layer 2a added; no `gap:` token and no "must provide" in the README.
- Elaboration: `Suggested.lean` elaborates at the pins with 23 `sorry` warnings and no error; no `set_option`.
- Automatic checks: all passed. Dependency check: `depcheck: 29 roadmaps, 132 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Changes against the base outside `TauCetiRoadmap/`: none. The files changed outside the folder since `9b33c79` are those of `main`, merged into the branch.
- The pull request's text: its sentence on this roadmap (Layer 2a; §§2.4.7–2.4.8, 2.7.4–2.7.7, 2.9.2, 2.9.3a, §2.12 with 2.12.1–2.12.4, §2.9 retitled; §§2.2.6, 2.5.7; §§3.2.8–3.2.9) agrees with the head; this round adds or drops no supplier, section or declaration.

Overlap check: read HermitianFormsAndLattices, HermitianKTheoryOfPoincareCategories, GeneralAlgebraicKTheory as in the previous review; Landherr's theorem, special genera, neighbours, Jordan splittings and hermitian local densities are owned here and cited as corollaries by HermitianFormsAndLattices; nothing shared with the other two. The change of this round adds no object. This roadmap cites neither of the two ids (AlgebraicModuliForArithmeticGeometry §7.10.3, AutomorphicLFunctionsAndLocalFactors §AL.3.9.7) that this pull request and another open one both add to other roadmaps. #2772 and #5417 merge cleanly with this head; #4629 conflicts in a README of the RiemannHypothesisForDirichletLFunctions family, not in this folder.

Source independence: changed passages only; the change holds no roadmap prose and no locator (generated status text), so 0 passages were compared with 0 sources; largest share and contents as in the previous review (Kirschmer 2016, 20 of 55 locators in the pull request's change to this folder; independent), no layer being added, removed or reordered since. The body of Voight2026 was not read.

Research link: Layer 2a and 2.4.7–2.4.8, 2.7.4–2.7.7, 2.12, 3.2.8–3.2.9 state Landherr's classification (1936), Jacobowitz's local theory (1962), Shimura's special genera (1964) and the Gan–Yu densities (2000), used by the hermitian mass formula (Gan–Hanke–Yu 2001; Kirschmer 2016, Chapter 4) and Kudla's coherent collections (1997). Rests on the README's sources and Kirschmer 2016.

## Not verifiable

- Voight2026 (Theorem 9.4.9, Lemma 9.5.3, Definition 9.6.1, Lemma 9.6.4, cited by 2.2.6 and 2.5.7; Definition 9.7.13, cited by 3.3.1): the book's text is not among the texts held for this roadmap. Not touched by this round's change.
- Landherr 1936, Jacobson 1940, Jacobowitz 1962, Shimura 1964, Kneser 1957, O'Meara 1963, Scharlau 1985, Knus 1991, Witt 1937, Gan–Yu 2000, Hironaka 1998, Braun 1941, Kudla 1997, Harris–Kudla–Sweet 1996, Hoffmann 1991, Schiemann 1998: no open legal copy was read; as in the previous review, and not touched by this round's change.
- The seeded sample: none of its fifteen targets lies in a changed passage (the README did not change); its locators were not read again.

## Source issues

- none

## For the human reviewers

- Decision applied (published theorems live in the general roadmaps): Landherr's theorem, on `main` in HermitianFormsAndLattices §§3.1–3.2, is stated here in 2a.1–2a.2; those sections remain there as corollaries citing 2a.1–2a.2, and both `Suggested.lean` files declare the Gram-matrix statements, each in its own namespace.
- The change's most-cited source, Kirschmer 2016, is a Habilitationsschrift on its author's page (README References); the refereed sources it quotes for these theorems (Landherr 1936, Jacobowitz 1962, Shimura 1964, Gan–Yu 2000) are paywalled and were not read.
- Not tested: the body of Voight2026, cited for 2.2.6 and 2.5.7, was not read (only its errata list, in an earlier review); its wording was not compared.
