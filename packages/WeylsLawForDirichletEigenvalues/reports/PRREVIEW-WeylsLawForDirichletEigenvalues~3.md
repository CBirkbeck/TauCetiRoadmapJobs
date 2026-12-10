# Review of WeylsLawForDirichletEigenvalues (pull request #3529 at f28dbaa)

**Verdict:** accepted

**Summary.** Accepted: no finding. The previous review's finding is repaired (the eigenvalues, spaces and boxes are now the pinned Tau Ceti's, and the two theorems the library proves are cited instead of planned), and every statement, route, Check and Laugesen, Filonov–Levitin–Polterovich–Sher, Freitas–Lagacé–Payette and Frank locator was recomputed or read at this head. There are two small corrections and two format notes, none blocking. Two sources (Boulton–Levitin, Azarfar) could not be read legally, and three points are left to the human reviewers.

## C01 — The route of 1.3 re-derives the invariance of `H¹_Γ` under rigid motions and dilations, which the pinned Tau Ceti states

An implementer following the route of 1.3 would prove again, by hand ("a generator `φ` goes to `φ ∘ g` … by continuity … and `g⁻¹` gives the inverse map", lines 146–148, and "Generators and the inverse map `x ↦ x/t` are handled as for rigid motions", lines 154–156), two statements the pin already has. `TauCeti.W1p.compAffineIsometryEquivL_mem_w1pVanishingOnSubmodule_iff` (`Analysis/Sobolev/W1p/BoundaryPart/ChangeOfVariables.lean`) says that for `U = g⁻¹(V)`, `u ∘ g ∈ W^{1,p}_{g⁻¹(Γ)}(U)` exactly when `u ∈ W^{1,p}_Γ(V)`. For dilations `Analysis/Sobolev/W1p/Dilation.lean` has the dedicated map `TauCeti.W1p.compSMulL` for `c ≠ 0` and `U = (c • ·)⁻¹(V)`, with value `u(c • ·)` and gradient `c • (∇u)(c • ·)` (`W1p.value_compSMulL_ae`, `W1p.gradient_compSMulL_ae`), and `W1p.compSMulL_mem_w1pVanishingOnSubmodule_iff` for the boundary part `(c • ·)⁻¹(Γ)`; with `U = Ω`, `V = tΩ` and the part `tΓ` this is exactly the step the route needs, without the bounds `‖DΦ‖ ≤ L`, `c ≤ |det DΦ|` of `W1p.compL`.

Naming these in the route and in the `*Needs:*` line of 1.3 (and in "From Tau Ceti") is enough; the statement of 1.3 is not in the library (no theorem at the pin relates `mixedEigenvalue` or `dirichletEigenvalue` of `g(Ω)` or `tΩ` to that of `Ω`) and stays as it is.

## C02 — The closing paragraph of 2.3 lists what the route uses of each piece and omits boundedness

The paragraph after the route of 2.3 (lines 323–326) says the route "uses of each `Q_i` only that it is open, that restrictions land in `H¹_∅(Q_i)`, and that `H¹_∅(Q_i)` carries a complete family". The route also uses that each `Q_i` is bounded: its second sentence gets "`Ω` is bounded" from `Ω ⊆ closure(⋃ Q_i)` (line 306), and everything after that (Convention 3, attainment by `isLeast_dirichletEigenvalue`) is applied to a bounded `Ω`. A reader who states the generalisation from this paragraph would drop a hypothesis the written proof needs. Add "bounded" to the list (or "and that `Ω` is bounded").

## N01 — The units of Layer 1 are numbered 1.3 and 1.4, with no 1.1 or 1.2

A reader of the README alone looks for two sections that are not there. Since the roadmap is not yet on main the numbers are free to start at 1.1; or one clause in the layer's opening sentence could say that the numbering begins at 1.3. Either is the author's choice.

## N02 — The locator for Pólya's theorem in 3.3 would be more exact as "Laugesen, pp. 66–67"

Page 66 has the conjecture and the sentence that Pólya proved the Dirichlet part for tiling domains; what a tiling domain is (congruent copies under translations, rotations and reflections) is on p. 67.

## Previous findings

- R01 (the pinned Tau Ceti has the carriers the roadmap copied and proves 1.1–1.2): repaired. `Suggested.lean` imports `TauCeti.Analysis.PDE.Spectrum.Mixed.MinMax` and `TauCeti.Analysis.PDE.Spectrum.Box`, declares no copy, and states its twelve theorems on `TauCeti.PDE.dirichletEigenvalue`, `mixedEigenvalue` and `boxDomain`; Convention 3 cites the library theorems; Scope has "In Tau Ceti and not restated".
- C01 (routes re-derive library steps): repaired for 2.1, 2.2, 1.4 and Convention 8, which now name the box sine modes, `mixedEigenvalue_laplacian_eq_of_complete` and `dirichletEigenvalue_laplacian_le_of_domain_le`. The same kind of point remains for 1.3 (C01 above).
- C02 (a supplier entry with a wrong file): repaired; the entry is gone, and every file named in the two supplier lists holds its declaration at the pin.
- C03 ("copied verbatim" in the description and Convention 2): repaired; the description says the definitions were replaced by Tau Ceti's.
- C04 (2.3 stated for boxes only): repaired by the paragraph after the route, up to C02 above.
- C05 ("countably many images"): repaired; Summary, Convention 7 and the docstring say "a sequence of affine isometries".
- N01 (another repository's names in code font): repaired. N02 (simplicity in the interval Check): repaired; the Check now cites `dirichletEigenvalue_laplacian_intervalDomain`.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| Conv. 3–4 eigenvalues and counts | `Ω = ∅`; `(0, π)`; `λ < 0` | `∅`: defining set empty, `sInf ∅ = 0`, indices all of `ℕ` or none, `Nat.card = 0`; `(0, π)`: `λ_k = (k+1)²`, `N_D = ⌊√λ⌋` | true | none |
| Conv. 6 `weylTerm` | `λ ≤ 0`; unit square `λ = 10π²` | `√λ = 0`, term `0` (`d ≥ 1`); `π·(√10/2)² = 5π/2 ≈ 7.854` | true | none |
| Conv. 7 tile | `Ω = ∅`; `Ω = univ` | `∅`: uncovered set is `ℝ^d`, not a tile; `univ`: `g₀(Ω) ∩ g₁(Ω) ≠ ∅`, not a tile; bounded case is the one used | consistent | none |
| Conv. 8 (a), (b) | library lemma hypotheses read; `J` infinite | (a) needs Hilbert basis, any index, `κ_j < c ⇒ ⟂`; (b) `eq_of_complete` needs `ℕ` index, monotone `κ`: supplied by the listing | route complete | none |
| 1.3 rigid motions and dilations | `(0,2) = 2·(0,1)`; `t < 0`; `Ω = ∅`; translate of `(0, π)` | `((k+1)π/2)² = (k+1)²π²/4`; Rayleigh quotient scales by `t²` for either sign; `0 = 0/t²`; `(k+1)²` both sides | true | C01 (route only) |
| 1.4 bracketing from inside | `(0,1) ∪ (1,2) ⊆ (0,2)` at `4π²`, `π²/2`; `U₁ = U₂`; `Ω = ℝ^d` | `2+2 = 4`; `0+0 ≤ 1`; `1+1 ≤ 1` fails without disjointness; unbounded `Ω`: all `λ_k = 0`, count junk `0 < N_D(ball)` | true; hypotheses needed | none |
| 2.1 Dirichlet count of a box | unit square `10π²`; `(0,π)²`; `λ < 0` | six `m`: sums `2,5,5,8,10,10`; `λ₁ = λ₂ = 5`; `0 = 0` | true | none |
| 2.2 Neumann spectrum of a box | unit square `10π²`; normalisation; `m = 0` | `13` points; `∫₀ᴸ cos² = L/2` (`m ≥ 1`), `L` (`m = 0`), so `ε = 2, 1`; `c₀ = ‖Q‖^(−1/2)`, `μ₀ = 0`; boundary terms carry `sin(πm)=0` | true | none |
| 2.3 bracketing from outside | `(0,2)×(0,1)` by two squares; `(0,2)` by `(0,1)`; empty boxes; `ι = ∅` | `12 ≤ 26`; `4 > 3` without covering; empty box counts `0`; null open `Ω` is `∅`, `0 ≤ 0` | true | C02 (commentary) |
| 2.4 Pólya for boxes | unit square `10π²`; `d = 1`, `λ = (kπ/L)²`; `λ = 0`; `λ < 0`; unit cube `3π²` | `6 ≤ 7.854 ≤ 13`; `k = k ≤ k+1`; `0 = 0 ≤ 1`; `0,0,0`; `1 ≤ π√3/2 ≈ 2.721 ≤ 8` | true | none |
| 2.5 Weyl for boxes | unit square `s = 10², 10³, 10⁴`; Mathlib hypotheses | `N_D = 69, 756, 7754`, `N_N = 90, 819, 7955`, ratios `0.879, 0.963, 0.987` and `1.146, 1.043, 1.013`; `F(ry) = r^d F(y)` for `r ≥ 0` incl. `r = 0` | true | none |
| 3.1 Weyl's law | `Ω = ∅`; `(0,1) ∪ (1,2)`; fat-Cantor complement | `0 → 0`; `2⌊√λ/π⌋ ≤ N_D ≤ 2⌊√λ/π⌋ + 2`, limit `2/π = C₁·2`; with `‖∂Ω‖ > 0` the route gives only `‖closure Ω‖`, so the hypothesis is used | true | none |
| 3.2 eigenvalue form | `(0, π)`; unit square; `Ω = ∅` | ratio `(k+1)²/(k+1)² = 1 = 4π²/(2π)²`; limit `4π`; `c = 0` on `∅`, so nonemptiness is used | true | none |
| 3.3 Pólya for tiles | unit square `k = 0, 5`; `(0, L)`; `λ < 0` | `4π ≈ 12.57 ≤ 2π² ≈ 19.74`; `24π ≈ 75.40 ≤ 10π² ≈ 98.70`; `((k+1)π/L)²` both sides; `0 ≤ 0`; `(2(R−D))^d ≤ #I_R·V` gives `#I_R ≥ 1` | true | none |
| Summary bullets | against 3.1–3.3, 2.4–2.5 with the index shift | `λ_k` (from 1) = Lean `λ_{k−1}`; `k ≥ 1` ↔ `k + 1`; same hypotheses | agree | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Convention 8 | VariationalMethods §4.4 | yes, on main ("Courant–Fischer on the form domain") | yes, as attribution; the inputs are the two Tau Ceti lemmas | not a supplier edge |
| 2.1 (Source line) | PDE §4.4 | yes, on main | yes: products of sines on a product of intervals | not in `*Needs:*` |
| Scope | PDE §1.8, §4.4, §4.6 | yes, on main | yes; §4.4 has the sentence that Weyl's law is not a target | boundary |
| Scope | EigenvalueApproximationAndAdaptiveFiniteElements §3.2; SpectralManifolds §7.6; MaassForms §5.5; AutomorphicSpectralTheory §4.9; LaplacianSpectraAndSpanningTrees §12.4; ProbabilisticAndMetricNumberTheory §2.4; EigenvalueAndSingularValueInequalities | yes, all on main, headings as described | yes | boundary |
| Scope | FirstDirichletEigenvalueAndFaberKrahn (open pull request, no section) | yes, at its open head, Layer 2 §2.1 | yes: `[0, ∞]`-valued principal frequency with its own similarity law | boundary, not a supplier |

- Downstream use: Weyl's law (3.1, the README's first headline), 5 clauses: bounded open `Ω` → `Opens` and `Bornology.IsBounded`; `|frontier Ω| = 0` → Mathlib `frontier`, `volume`; `N_D` → `dirichletCount` on Tau Ceti `dirichletEigenvalue`; `ω_d|Ω|/(2π)^d` → `volume.real` of the unit ball and of `Ω`; limit → `Tendsto … atTop`. Instantiated on `boxDomain a b` with `isBounded_boxDomain`: no further argument needed.
- Downstream use: Pólya's inequality for tiles (3.3), 4 clauses: bounded open `Ω` → as above; tile → `IsEuclideanTile` (Convention 7); counting bound → `dirichletCount`, `weylTerm`; eigenvalue bound → `dirichletEigenvalue`. The second component applied at `k = 0` elaborates.
- Source locators checked against the text: 16 in Laugesen (pp. 16–20, 58–67, all exact; printed page numbers equal the file's), 1 in Filonov–Levitin–Polterovich–Sher (p. 3), 3 in Freitas–Lagacé–Payette (Definition 1.6 p. 6, Theorem 1.8 and Corollary 1.9 p. 7, `d ≥ 2`), 1 in Frank (p. 1).
- Library declarations opened at the pins: all 50 Tau Ceti and 14 Mathlib names checked (the supplier lists and the names the routes use) resolve; hypotheses read for `mixedEigenvalue_laplacian_eq_of_complete`, `mul_norm_sq_le_re_apply_self_of_forall_inner_eq_zero`, the `dirichletEigenvalue` block of `Analysis/PDE/Spectrum/MinMax.lean`, `ZLattice.covolume.tendsto_card_le_div`, the box, interval, extension and change-of-variables lemmas.
- Elaboration: `Suggested.lean` gives 12 `sorry` warnings and nothing else. One-tactic probe (`rfl`, `simp`, `infer_instance`, `simp` with the four definitions unfolded) on each of the 12 theorems: none closes. Elaborated signatures compared with the README statements: all 16 agree, no binder lost.
- Dependency check: `depcheck: 30 roadmaps, 140 edges, 0 problem(s)`; no UPWARD or CYCLE line. The automatic checks all passed at this head; no change outside the roadmap folder.
- Duplication by object: no theorem at the pin on eigenvalues under isometries or dilations, no counting function, no Neumann cosine basis of a box in dimension above 1, no Weyl or Pólya statement; in the roadmaps, counting laws exist only for manifolds, automorphic spectra and metric graphs, as the Scope says.

Overlap check: read PDE (main, and its three open revisions), FirstDirichletEigenvalueAndFaberKrahn, SquaredRectanglesAndElectricalNetworks; `H¹_Γ(Ω)`, the min–max eigenvalues and the box sine eigenfunctions are PDE's (implemented in Tau Ceti and cited here), the principal frequency and its similarity law are FirstDirichletEigenvalueAndFaberKrahn's; counting functions, 1.3 for every `λ_k`, bracketing, Weyl's law and Pólya's inequality have this roadmap as their only owner.

Source independence: 11 passages compared with 4 sources, none shared beyond formulas; largest share Laugesen, 16 of 28 locators; contents compared with Laugesen (Chapters 2, 10, 11, 12): independent, since Layer 2 draws on Chapters 2, 10 and 12 and Layer 3 on 2, 11 and 12, in the order the `*Needs:*` lines force. Boulton–Levitin and Azarfar could not be read.

Research link: 3.3 is Pólya's theorem for tiles, the known case of Pólya's conjecture studied by Filonov–Levitin–Polterovich–Sher (2023, balls) and Freitas–Lagacé–Payette (2019); 3.1 is the bracketing case of the law Rozenblum proved for all open sets of finite measure, as Frank (2022) recalls. Rests on the README's references and the four texts read.

## Not verifiable

- Boulton–Levitin, *Trends and Tricks in Spectral Theory* (IVIC, 2007): no legal copy found; its 5 locators (1.4, 2.3, 2.5, 3.1, 3.2) were not checked. Each stands beside a Laugesen locator that was.
- Azarfar, *Weyl's asymptotic law* (notes): no legal copy found; the "every `d`, contented domains" locator of 3.1 was not checked. The statement of 3.1 rests on the route, which was checked step by step.
- The three public formalisations named under "Prior formalization" were not opened.

## Source issues

- none

## For the human reviewers

- **Licence.** Azarfar's notes are unpublished and the README's last reference links them on a faculty page of a person other than their author; the text could not be read from a legal place.
- **Licence.** The README (Scope, "Prior formalization") records that facebookresearch/atlas-lean carries a notice excluding use for developing machine-learning models; `Suggested.lean` was not compared with that repository or with lean-dojo/PDEAtlas.
- **Not tested.** Boulton–Levitin (5 of 28 locators) could not be read; wording and locators were not compared with it. The source with the largest share, Laugesen, was read at every locator and its contents compared.
