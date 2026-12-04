# Review of WeylsLawForDirichletEigenvalues (pull request #3529 at b2aff1e)

**Verdict:** accepted

**Summary.** Accepted: no finding. Every statement was instantiated and recomputed (the box counts, the Weyl constants, the degenerate cases `Ω = ∅`, `λ < 0`, `λ = 0`, `d = 1`, empty boxes, an empty index set), every cited library declaration was opened at the pins, and every Laugesen, Filonov–Levitin–Polterovich–Sher, Freitas–Lagacé–Payette and Frank locator was read in the text. There are two small corrections and two format notes, none blocking. Two sources (Boulton–Levitin and Azarfar's notes) could not be read from a legal place, and three points are left to the human reviewers.

## C01 — Bracketing from outside (2.3) is stated for boxes, while its route proves it for any pieces that carry a Neumann eigenbasis

A reader who wants to bracket by triangles, sectors or any other Lipschitz pieces finds only boxes in 2.3, and the scope paragraph says Neumann counts off boxes are not treated, although nothing in the argument uses the shape of a box. The route of 2.3 (README lines 316–331) uses of each piece only that restrictions land in `H¹_∅` of the piece and that the piece has an orthonormal eigenbasis to which Convention 8 applies. For nonempty bounded Lipschitz pieces that eigenbasis is PDE §4.6 (`exists_hilbertBasis_mixedEigenvalue`, `mixedEigenvalue_spectrum` at `Γ = ∅`), and Laugesen's Theorem 10.3, cited for 2.3, is stated for bounded Lipschitz domains.

The statement as written is true and is all that Layer 3 needs. It would be more useful to state 2.3 for finitely many pairwise disjoint open pieces each carrying such an eigenbasis (bounded Lipschitz pieces through PDE §4.6, boxes through 2.2 with no Lipschitz machinery), and keep the box case as the instance used; or to say in one sentence in 2.3 that the route gives this and why the roadmap stops at boxes.

## C02 — "Countably many images" in the Summary and in the docstring of `IsEuclideanTile` is not what the definition says

The definition (Convention 7, and `Suggested.lean` line 109) asks for a sequence `g : ℕ → …` with `gᵢ(Ω)` pairwise disjoint for `i ≠ j`. For a nonempty `Ω` this forces infinitely many distinct images, so a set that tiles with finitely many copies is not a tile in this sense: for `Ω = ℝ^d`, `g₀(Ω) = g₁(Ω) = ℝ^d` are not disjoint, so `IsEuclideanTile univ` is false although one image covers everything; the same happens for a half-space, which covers with two copies. For bounded `Ω`, the only case 3.3 uses, a tiling needs infinitely many copies and the two readings agree, so no stated result changes.

Either write "a sequence of" (or "infinitely many") in the Summary bullet and the docstring, and note in Convention 7 that sets tiling with finitely many copies are excluded; or index the family by an arbitrary countable type so that the definition matches the words.

## N01 — Two names of another repository are in code font

In "Prior formalization" (lines 559 and 561), `DirichletLaplacian.variationalEigenvalue` and `EuclideanLaplacian.neumannPolyaEigenvalueBenchmark` are names in facebookresearch/atlas-lean, not in Mathlib, Tau Ceti or this roadmap; a reader searching the pinned libraries finds nothing. Plain text, or "its `…`" with the repository named beside each, would avoid the confusion.

## N02 — The first Check of 1.2 uses simplicity of the interval eigenvalues without saying so

`isDirichletEigenvalue_laplacian_intervalDomain_iff` gives the set of eigenvalues `{m²}`; `λ_k = (k + 1)²` also needs each to be simple, which is 2.1 with `d = 1` (or the one-dimensional ODE). A clause naming it would make the "so" complete.

## Questions for the author

- For 3.1 at its stated generality (bounded open, null frontier), the only cited source that claims every dimension without boundary regularity is Azarfar's notes, which I could not read. I believe Reed–Simon, *Methods of Modern Mathematical Physics IV*, Theorem XIII.78, states Weyl's law for bounded open contented sets, which is this hypothesis; I did not open it, so this is a question, not a request: is that the refereed locator, and would you add it?

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| Conv. 3–4 (`mixedEigenvalue`, counts) | `Ω = ∅`; `λ < 0` | defining set empty, `sInf ∅ = 0`; `{k | 0 ≤ λ}` infinite or empty, `Nat.card = 0` both ways | agrees with README | none |
| Conv. 6 `weylTerm` | `λ < 0`, `λ = 0`, `d = 1` | `√λ = 0`, `0^(n+1) = 0`; `d = 1`, `Q = (0, L)`, `λ = (kπ/L)²`: `2·L·k/(2L) = k` | agrees | none |
| Conv. 7 `IsEuclideanTile` | `Ω = ∅`, `Ω = ℝ^d`, half-space, unit cube | `∅`: complement is everything, false; `ℝ^d`: images not disjoint, false; cube: translations by `ℤ^d`, true | docstring wording off | C02 |
| Conv. 8 (a), (b) | `(0, π)`, `M = 0`, `λ` below all `κ_j` | `B₁(u_i, u_j) = (κ_i + 1)δ_ij`; `M = 0`: `λ₀ ≥ κ* > λ`, count `0 = 0` | proof closes; finrank junk harmless | none |
| 1.1 eigenbasis | `Ω = (0, π)`; coercivity constant | `κ = (k+1)²`; `(1 − 0)/(2·1·(4R² + 1)) = 1/(2(4R² + 1))` from the pinned bound | matches | none |
| 1.2 spectrum | `Ω = ∅`; `(0, π)` | `λ₀(∅) = 0`, positivity fails without nonemptiness; `N_D((0, π), λ) = ⌊√λ⌋` | hypotheses needed and present | N02 |
| 1.3 motions, dilations | `(0, 2) = 2·(0, 1)`; `t < 0`; `Ω = ∅` | Rayleigh quotient scales by `t²`: `(π/2)² = π²/4`; both sets empty, `0 = 0/t²` | true | none |
| 1.4 inside bracketing | `(0,1) ∪ (1,2) ⊆ (0,2)`; `U₁ = U₂`; `ι = ∅` | `λ = 4π²`: `2 + 2 ≤ 4`; `λ = π²/2`: `0 + 0 ≤ 1`; overlap: `1 + 1 ≤ 1` false; empty sum `0` | true; disjointness needed | none |
| 2.1 Dirichlet box count | unit square `λ = 10π²`; `(0, π)²` | six `m` with `m₁² + m₂² ≤ 10`; `λ₀ = 2`, `λ₁ = λ₂ = 5` | matches | none |
| 2.2 Neumann box | unit square `λ = 10π²`; normalisation | `13` lattice points with `m ≥ 0`; `∫₀¹ cos²(πx) = 1/2`, so `ε = 2`, and `ε = 1` at `m = 0` | matches | none |
| 2.3 outside bracketing | `(0,2)×(0,1)` by two squares; uncovered case; empty box; `ι = ∅` | `12 ≤ 26`; `(0,2)` by `(0,1)` at `4π²`: `4 > 3`; empty box contributes `0`; `ι = ∅` forces `Ω = ∅` | true; covering needed | C01 |
| 2.4 Pólya for boxes | unit square; unit cube; `d = 1`; `λ = 0`; `λ < 0` | `6 ≤ 5π/2 ≈ 7.85 ≤ 13`; `1 ≤ π√3/2 ≈ 2.72 ≤ 8`; `k = k ≤ k + 1`; `0 = 0 ≤ 1`; `0 ≤ 0 ≤ 0` | true | none |
| 2.5 Weyl for boxes | unit square `s = 10², 10³, 10⁴` | `N_D = 69, 756, 7754`, `N_N = 90, 819, 7955`; ratios `0.879, 0.963, 0.987` and `1.146, 1.043, 1.013` | matches README | none |
| 3.1 Weyl's law | `Ω = ∅`; `(0,1) ∪ (1,2)` | `0 → 0`; `2⌊√λ/π⌋ ≤ N_D ≤ 2⌊√λ/π⌋ + 2`, both `/√λ → 2/π = (ω₁/2π)·2` | true | none |
| 3.2 eigenvalue form | `(0, π)`; unit square | `(k+1)²/(k+1)² = 1 = 4π²/(2π)²`; limit `4π²/π = 4π` | true | none |
| 3.3 Pólya for tiles | unit square `k = 0, 5`; `(0, L)` | `4π ≈ 12.6 ≤ 2π² ≈ 19.7`; `24π ≈ 75.4 ≤ 10π² ≈ 98.7`; `d = 1`: equality `((k+1)π/L)²` | true | none |
| Copied definitions | PDE on main and at its two open heads | `w1pVanishingOnSubmodule` and `mixedEigenvalue` bodies: zero differing lines in each comparison | identical | none |

- Source locators checked against the text: 17 (Laugesen pp. 16, 17, 18, 18–19, 19–20, 58, 59, 58–61, 63, 63–65, 64, 66–67, Proposition 2.1, Lemma 2.2, Theorems 10.1–10.3, 11.1; Filonov–Levitin–Polterovich–Sher p. 3; Freitas–Lagacé–Payette Definition 1.6 p. 6, Theorem 1.8 and Corollary 1.9 p. 7; Frank p. 1); all agree. Printed page numbers equal the file's page positions in Laugesen.
- Library declarations opened at the pins: 24 Tau Ceti and 15 Mathlib names of the supplier contracts, all present in the files named; statements read for `exists_hilbertBasis_forall_isDirichletEigenvalue`, `IsDirichletEigenvalue`, `mul_norm_sq_le_energyFormH1_self_of_subset_ball`, `exists_value_ae_eq_and_energyFormH1_eq_of_laplacian_eq`, `isDirichletEigenvalue_laplacian_intervalDomain_iff`, `W1p.compL`, the two completeness theorems of `SineSeries.lean`, and `ZLattice.covolume.tendsto_card_le_div`.
- Cross-roadmap citations resolved: PDE §§1.8, 4.4, 4.6 (main and both open heads), VariationalMethods §4.4, SpectralManifolds §7.6, MaassForms §5.5, AutomorphicSpectralTheory §4.9, LaplacianSpectraAndSpanningTrees §12.4, ProbabilisticAndMetricNumberTheory §2.4, EigenvalueApproximationAndAdaptiveFiniteElements §3.2, EigenvalueAndSingularValueInequalities, FirstDirichletEigenvalueAndFaberKrahn (open): all exist with the stated subject.
- Dependency check output: `depcheck: 22 roadmaps, 96 edges, 0 problem(s)`; no UPWARD or CYCLE line. Suppliers PDE and VariationalMethods are on main.
- Automatic checks: all passed. Elaboration of a probe copy of `Suggested.lean`: no error or warning other than those of the probe. One-tactic probe (`rfl`, `simp`, `infer_instance`) on the 14 theorems: none closes. Signatures: every theorem carries its binders explicitly (the sections declare only `{n}`); each was compared with its README statement and agrees, including the hypotheses `aᵢ < bᵢ`, boundedness and nonemptiness.
- Downstream use: Weyl's law (Summary, 3.1), 6 clauses: bounded open `Ω` → Mathlib `Opens`, `Bornology.IsBounded`; null frontier → Mathlib `volume`, `frontier`; eigenvalues → Convention 3 (`mixedEigenvalue`, PDE §4.6); count → Convention 4 `dirichletCount`; normalisation `√λ^d` → Mathlib `Real.sqrt`; constant → Mathlib `volume.real (ball 0 1)`. Stated in `Suggested.lean` as `tendsto_dirichletCount`.
- Downstream use: Pólya's inequality for tiles (Summary, 3.3), 5 clauses: bounded open `Ω` → Mathlib; tile → Convention 7 `IsEuclideanTile`; count → Convention 4; bound → Convention 6 `weylTerm`; eigenvalue form → Convention 3. Stated as `dirichletCount_le_weylTerm_of_isEuclideanTile`.
- Headline theorems (3.1, 3.2, 3.3, 2.4, 2.5) are all stated in `Suggested.lean`; none is declared not statable. No `set_option`, no sorried data, one `import Mathlib` and one `TauCeti` module.

Overlap check: read PDE (main and its two open revisions), FirstDirichletEigenvalueAndFaberKrahn, EigenvalueApproximationAndAdaptiveFiniteElements, RegularSturmLiouvilleProblems; shared objects: `H¹_Γ(Ω)`, `mixedEigenvalue`, the mixed eigenbasis on Lipschitz domains, domain monotonicity of `λ_k` and sine products on boxes are PDE's (cited, copied byte for byte, not re-planned); the Dirichlet min–max identification without boundary regularity (1.1–1.2) is this roadmap's; the principal-frequency similarity law is FirstDirichletEigenvalueAndFaberKrahn's, a different object from 1.3. Ownership was checked against the open pull requests through the roadmap search; no other roadmap states a Dirichlet counting function, Weyl's law on Euclidean sets or Pólya's inequality.

Source independence: 10 passages compared with 4 sources (Laugesen, Filonov–Levitin–Polterovich–Sher, Freitas–Lagacé–Payette, Frank), none shared; largest share Laugesen, 12 of 25 citations; contents compared with Laugesen: independent (Layer 1 ↔ Ch. 9–10, Layer 2 ↔ Ch. 2 with parts of 10 and 12, Layer 3 ↔ Ch. 11–12 with Lemma 2.2: not in the source's order, and the order here is forced by 2.1–2.2 needing Convention 8 and 1.2). Boulton–Levitin and Azarfar could not be read.

Research link: Pólya's conjecture, which 3.3 proves for tiles, is the subject of Filonov–Levitin–Polterovich–Sher (2023, balls) and Freitas–Lagacé–Payette (2019); 3.1 is the bracketing case of the Weyl law that Frank (2022), after Rozenblum, treats under minimal assumptions. Rests on the README's references and the three texts read.

## Not verifiable

- Boulton–Levitin, *Trends and Tricks in Spectral Theory* (Theorem 3.1.1 p. 32; §3.2.1, Theorem 3.2.3, §3.2.2 pp. 36–39; display (3.7) p. 39; display (4.5), Conjecture 4.2.6 p. 55): the sources service failed twice on network trouble and the only copy a search found is on a third party's course page, which was not used. Each target citing it also has a Laugesen locator that was read.
- Azarfar, *Weyl's asymptotic law* (definition p. 5, Theorem 5 p. 6): the README's link is to another person's faculty page, which the sources service does not accept; not read.
- The three public formalisations named under "Prior formalization" were not opened; the README's description of them and its statement that nothing was taken were not checked.

## Source issues

- none

## For the human reviewers

- **Licence.** Azarfar's notes are unpublished and are linked in the README's References (last entry) at a faculty page of a person other than their author; the text could not be read and 3.1's "every `d`" locator rests on it.
- **Licence.** The README (Scope and ownership, "Prior formalization") records that facebookresearch/atlas-lean carries a notice excluding use for developing machine-learning models and that lean-dojo/PDEAtlas proves the content of 1.1–1.2; `Suggested.lean` was not compared with either repository.
- **Not tested.** Boulton–Levitin (5 of 25 citations) could not be read from a legal place; its wording and locators were not compared. The source with the largest share, Laugesen, was read in full at every locator.
