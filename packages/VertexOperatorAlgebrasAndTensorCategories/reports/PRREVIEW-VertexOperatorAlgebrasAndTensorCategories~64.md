# Review of VertexOperatorAlgebrasAndTensorCategories (pull request #6434 at b0040f5)

**Verdict:** accepted

**Summary.** An incremental re-review of the 19 lines changed in 0.2a since `ccadf5a`. The change applies the four remarks of the previous review and nothing else: the written-out antidiagonal condition agrees with the hypothesis of the pinned Tau Ceti lemma, the bound `−B` it is paired with was recomputed, and the two library objects now named in the *Needs:* line exist at the pins where the text says. There is no finding; one small correction, on the description, does not block. The licence question is left for a human, as before.

## C01 — The description does not say that the head revises the README again

The opening section of the description ends "This body-only update changes no README, Suggested.lean or metadata bytes", and the section below it gives the previous documentation head as `ea6a33e`. The head now carries one more README commit, which changes 19 lines of 0.2a: the Laurent derivative is named as Tau Ceti's `LaurentPolynomial.derivative`, the *Needs:* line gains that declaration and Mathlib's scoped convolution action, the sentence on checks before native adoption is dropped, and the antidiagonal tail condition is written out. A reader of the description alone would take the README to be as it was three commits ago.

One sentence would do, for instance: "The head also names Tau Ceti's `LaurentPolynomial.derivative` and Mathlib's scoped convolution action in 0.2a and its *Needs:* line, writes out the native antidiagonal tail condition, and drops the sentence on pre-adoption checks; no target changes."

## Previous findings

- C01 — repaired: "reuse Tau Ceti's existing scalar `LaurentPolynomial.derivative`" (line 108); the *Needs:* line now lists "Tau Ceti `LaurentPolynomial.derivative`; Mathlib's scoped convolution action of `R[ℤ]` on `ℤ → M`" (lines 257–259).
- C02 — repaired: the description now reads "the actual-field locality comparison for every order, the ε-twisted bracket for arbitrary ε, and the two-sum normal-order coefficient dictionary against the native `normalOrder`".
- N01 — repaired: the paragraph ends "Reuse existing carriers and scalar calculus." (line 141); the sentence on native adoption and "OD" is gone.
- N02 — repaired: "for every m,n∈ℤ and N∈ℕ, there is K∈ℕ such that `c(m+N−j,n+j)=0` for every natural j with K≤j" (lines 234–235).

The previous report had no finding (R).

## Verified sound

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| 0.2a native tail condition, as now written out | hypothesis of `TauCeti.FormalDistribution.sum_antidiagonal_choose_eq_sum_range_left` at the pin | lemma: `hc : ∀ j : ℕ, K ≤ j → c (m + N - j) (n + j) = 0`, K implicit per (N, m, n); README: same indices, same quantifier order | agrees | none |
| 0.2a "a source bound B supplies the native tail bound −B" | `T₂f(p,q)=f(−p−1,−q−1)`; B=0, n=−3 | `T₂f(p,q)=0` iff forced when `−q−1<B`, i.e. `q ≥ −B`; so `K = max(0, −B−n)`. B=0, n=−3: K=3; j=3 gives q=0, `f(·,−1)=0` ✓; j=2 gives q=−1, `f(·,0)` free ✓ | holds; K independent of m and N | none |
| 0.2a Laurent Leibniz law, cited by the changed sentence and *Needs:* line | g = T², general f; action `(g•f)n = Σ g_k f(n−k)` | left `(n+1) f(n−1)`; right `2f(n−1) + (n−1) f(n−1)`; residue at n=−1: `(g•F)(−1) = −2f(−2)`, `−(g'•f)(−1) = −2f(−2)` | holds | none |
| *Needs:* of 0.2a: "Tau Ceti `LaurentPolynomial.derivative`" | pinned Tau Ceti, `Algebra/Polynomial/Laurent/Derivative.lean` | `noncomputable def derivative : R[T;T⁻¹] →ₗ[R] R[T;T⁻¹]` in namespace `LaurentPolynomial`; absent from pinned Mathlib | as stated | none |
| *Needs:* of 0.2a: "Mathlib's scoped convolution action of `R[ℤ]` on `ℤ → M`" | pinned Mathlib, `Algebra/MonoidAlgebra/PointwiseSMul.lean` | scoped instance with `smul_apply_addAction`; `LaurentPolynomial R` is `AddMonoidAlgebra R ℤ` | as stated | none |

The rows of the previous reviews for the folder's untouched statements stand as in the previous review, of `ccadf5a`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 0.2a | AffineLieAlgebras (canonical all-state formal VA and translation contracts) | yes, on main: A6.1 | yes | A6.1 defines `FormalVertexAxioms` with its translation operator; unchanged by this diff |

- Source locators checked against the text: none due; the changed passages carry no literature locator, the README flags none as unverified, and the eight seeded targets (lines 652, 819, 1007, 1373, 1391, 1652 and the provenance labels) lie in untouched text.
- Library declarations opened at the pin: Tau Ceti `LaurentPolynomial.derivative` (`Algebra/Polynomial/Laurent/Derivative.lean`), `FormalDistribution.sum_antidiagonal_choose_eq_sum_range_left` (`Algebra/Vertex/FormalDistribution.lean`); Mathlib `Algebra/MonoidAlgebra/PointwiseSMul.lean`.
- Cross-roadmap citations resolved: 1 (AffineLieAlgebras A6.1, on main).
- Record comparison: 11 layers at the merge base, none removed, retitled or added; no heading or Lean declaration removed; nothing changed outside the folder.
- Dependency check: `depcheck: 40 roadmaps, 133 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed on this head. `Suggested.lean` is unchanged, elaborates with no message and declares nothing, so no signature comparison or one-tactic probe applied.
- Overlap check: read TensorGroupActionsAndEquivariantization, PrincipalPartsOfVectorValuedModularForms, CertifiedModularFunctionComputation; nothing shared. The two other open pull requests touching this folder merge cleanly with this one.
- Pull request text: title and the whole live description (about 41,000 characters) read against the head; no sentence about the mathematics contradicted; one omission (C01).

Source independence: changed passages only; 4 passages compared with 2 library files at the pins (the changed text cites no literature source), none shared beyond a hypothesis the mathematics forces; no largest-share source recomputed and contents not compared (no layer added, removed or reordered).

Research link: the roadmap plans Zhu's modularity of characters, the Huang–Lepowsky–Zhang logarithmic tensor category theory and Huang's rigidity and modular tensor category theorem for rational C₂-cofinite vertex operator algebras; this change serves the foundations (Layers 0–1) those theorems rest on. Rests on the README's statement of purpose and its sources Hua95, Hua95TensorIV.

Scope: mainstream mathematics — Huang, Commun. Contemp. Math. 10 suppl. 1 (2008) 871–911; Zhu, J. Amer. Math. Soc. 9 (1996) 237–302; Huang, J. Pure Appl. Algebra 213 (2009) 458–475; Huang–Lepowsky–Zhang I, Springer 2014 (later parts arXiv). Venues verified in Crossref's publisher records; texts read on arXiv.

Scope evidence (the previous reports carry no `Scope:` line, so the check was made in full). Field: representation theory of vertex operator algebras, mathematics. Published mathematics: the four venues above carry the ordinary, genus-one and logarithmic headlines; parts II–VIII of Huang–Lepowsky–Zhang are arXiv preprints standing beside that refereed literature. Personal mathematics: the pull request's author is credited in the README with selecting the scope and owns the `Lean_VOA` fork named in the source appendix as implementation material; no headline target or central notion rests on it, and none of the cited papers' authors is the pull request's author. Importance and fit: the targets are the standard construction of modular tensor categories from rational vertex operator algebras; the lowest rung sits on the pinned Tau Ceti `FormalVertexAxioms`, weak modules and formal distributions and on Mathlib's `VertexOperator`.

## Not verifiable

- The description's author-side verification reports (job names, module and endpoint counts, axiom reports, result hashes, the Tau Ceti pull requests it names): nothing in this pull request lets a reader check them, and they are not declarations of this change.

## Source issues

- none

## For the human reviewers

- Licence: the README's source appendix names declarations and files of `jcguu95/Lean_VOA` (Apache-2.0 per the README), including its formal-calculus files, and the description says comparison proofs adapt that material; whether this fits the project's licence is yours to read.
