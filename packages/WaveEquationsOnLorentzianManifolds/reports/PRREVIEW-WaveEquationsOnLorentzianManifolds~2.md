# Review of WaveEquationsOnLorentzianManifolds (pull request #5808 at 0149797)

**Verdict:** needs changes

**Summary.** The three mathematical findings of the previous review are repaired, and the repairs are correct: the Cauchy data and the symplectic formula now use the Weitzenböck connection, §6.1 has the estimate in the norms of the data that §7.3 uses, and §6.3's support bound gives spacelike compact solutions. One finding remains, in part: the wrong attributions are gone, but every target still cites a chapter or a whole book and the README still says its sources were never checked, although the theorem numbers are known. There is one small correction and one format note, neither blocking; two points are left for the human reviewers.

## R01 (P2) — The targets still cite chapters and whole works, and the README still says the sources were not checked

A reader who wants the statement behind §3.2, §4.1 or §8.2 is sent to a whole chapter of a book, and is told twice (lines 48 and 1665) that "the sources were not checked against their texts", so no citation in the text can be relied on. This head removed the citations that named the wrong book (§§4.2, 6.1, 7.1, 7.3) and moved §12.1 to Ralston 1982; it did not replace any chapter by a number.

For the five works that can be read openly the numbers are these (arXiv versions; in Bär, Ginoux and Pfäffle `n` is the spacetime dimension, the README's `n + 1`). Bär, Ginoux and Pfäffle (arXiv:0806.1036): Definition 1.2.1, Lemma 1.2.2, Proposition 1.2.4 (§§2.1–2.2); Lemma 1.3.19, Proposition 1.4.2 (§3.1); Lemmas 1.5.5, 1.5.6 (§§1.2, 3.3); Definition 2.2.1, Lemma 2.2.2, Proposition 2.3.1 (§3.2); Propositions 2.4.6, 2.4.11, 2.5.1, Theorem 3.1.1, Corollary 3.1.2 (§4.1); Theorem 2.6.4 (§4.3); Lemma 3.2.2, Theorems 3.2.11, 3.2.12 (§§6.3, 7.2, 8.2); Corollary 3.4.3, Lemma 3.4.4, Theorem 3.4.7 (§§8.1–8.2). Bär 2015 (arXiv:1310.0738): Definitions 3.1–3.2, Theorem 3.8, Corollaries 3.9, 3.12, 3.15, Lemma 3.17, Theorem 3.22 (§8.3); Example 3.5 (§10.3); Example 3.16 (§9.2); Definition 5.1, Theorems 5.3, 5.6, 5.9 (§9.1). Sbierski (arXiv:1311.2477): Theorems 2.1, 2.36, 2.44, 2.50 (§§12.1–12.3). Pfenning: Propositions II.7, II.8, II.12; Sanders, Dappiaggi and Hack: Lemma 2.17 (§10).

Smallest change: put these numbers at the targets in place of "Chapter 1", "Chapter 2", "Chapter 3" and the bare "Bär 2015", "Sbierski 2015", "Pfenning 2009"; give a section or theorem number for each citation of Friedlander, Günther, Ringström, Hawking and Ellis, Alinhac and Christodoulou (or say at the target that the work is cited as a general reference and what is taken from it); and remove the two sentences saying the sources were not checked.

## C01 — Layer 10 still does not say how it meets RelativisticQuantumFieldTheory §1.4

That section owns, on Minkowski space, the Maxwell operator, gauge transformations, the Lorenz-gauge operator and the source constraint. Layer 10 states the same on every globally hyperbolic spacetime, and the README names §§1.1–1.3, 1.8 and 2.14 of that roadmap but never §1.4. One sentence in §10.1 and in the Scope list ("on Minkowski space these are RelativisticQuantumFieldTheory §1.4's") settles the boundary.

## N01 — "Weitzenböck connection" is this roadmap's name

Bär, Ginoux and Pfäffle call it the `P`-compatible connection (after Lemma 1.5.5). A parenthesis at the definition in §1.2 would let a reader match the two; it matters more now that the Conventions fix the Cauchy data by it.

## Previous findings

- R01 — repaired: Conventions, "the Cauchy data of `u` … are `(u|_Σ, ∇_νu|_Σ)` with `∇` the Weitzenböck connection of `P`"; §8.2 names it in the formula and has the `d + iθ dt` negative control.
- R02 — repaired: §6.1 states `D_s[u] ≤ C(D_{s₀}[u] + ∫‖Pu‖_{Hᵏ_T(Σ_r)}dr)` with derivatives along the slices; §7.3 and §9.1 use it.
- R03 — repaired: §6.3, "`u` vanishes outside `J^+(K ∩ J^+(Σ)) ∪ J^−(K ∩ J^−(Σ))` … spacelike compact when `u₀` and `u₁` have compact support and `f` is spacelike compact"; §§7.2, 7.3 follow.
- R04 — partly repaired: wrong attributions dropped (§§4.2, 6.1, 7.1, 7.3), §4.1 now "Chapters 2–3", §12.1 "Ralston 1982"; chapters and "not checked against their texts" remain. Raised again as R01.
- C01 — repaired: `isLorentzian_dualForm` is stated on `LinearMap.BilinForm.dualForm`; the local definition is gone.
- C02 — repaired: "`C = e^{|s−s₀|}` suffices for `k = 0` and `Pu = 0`".
- C03 — repaired: §4.1 adds "`J^+_{Ω′}(x) ∩ J^−_{Ω′}(y)` compact for `x, y ∈ Ω′`".
- C04 — repaired: the file header names the seven sanity checks.
- C05 — repaired: "from local fundamental solutions to global ones".
- C06 — repaired: the description names the monopole charge and Tau Ceti's dual form.
- C07 — repaired: LorentzianGeometry §4.1 is in the `*Needs:*` of §§5.3, 6.1, the Dependencies of Layers 5–6 and the contract list.
- C08 — not repaired: no mention of RelativisticQuantumFieldTheory §1.4. Raised again as C01.
- C09 — repaired: §9.1 says the positive definite metric is chosen "so that the energies of Layer 6 apply", Dirac-type operators going through `D²`.
- N01 — not repaired; written again.
- Questions: Ralston 1982 is now the source of §12.1 (1969 kept for §12.3's localized-energy statement); the uniformity question on §4.2 for odd `N` stands unanswered and concerns untouched text.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Conventions, Cauchy data; §8.2 symplectic form | `E = ℂ` over `ℝ^{1,1}`, `∇ = d + iθ dt`, `Σ = {t = c}` | `(∇_νu, v) − (u, ∇_νv) = ∂ₜū v − ū∂ₜv − 2iθūv`; extra term as the Check says; for `θ = 0` the Wronskian | agrees; BGP08 line 3176 (Lemma 3.2.1) uses the same connection | none |
| §8.2, "preserves `( , )` because `P` is formally self-adjoint" | adjoint of `∇*∇ + B` | `(∇′)*∇′ + B*` with `∇′` the dual connection; uniqueness of §1.2 gives `∇′ = ∇` | agrees with §1.2 Compatibility | none |
| §6.1 tangential estimate | `ℝ^{1,1}`, `k = 1`, `f = a(t)χ(x)`, `a` continuous | right side `∫|a|‖χ‖_{H¹}dr` finite; `[β⁻¹∂ₜ², X] = −X(β⁻¹)∂ₜ² + …`, `∂ₜ²u` replaced by `βPu` plus tangential terms | closes at level `k` without `∂ₜf` | none |
| §6.3 supports, sc source | Minkowski, `supp f = J(B)`, zero data, `Σ = {t = 0}` | `K_+ ⊆ J^+(C′)`, `C′ = B ∪ (J^−(B) ∩ {t ≥ 0})` compact; a point of `Σ \ K` lies outside both sets | `u` spacelike compact | none |
| §7.2, §7.3 supports | same | inherit §6.3; §8.2's last arrow and §10.2's `χ` now have an sc solution | agrees | none |
| §4.1 domains | unit disc of `ℝ^{1,1}`, chord `t + x₁ = c` from `x = (−0.7, 0.7)` | `J^+(x) ∩ J^−(y)` not compact in the disc, so the disc is now excluded | BGP08 lines 2502, 3026, 3122 (Proposition 2.4.11, Theorem 3.1.1, Corollary 3.1.2) | none |
| §9.1 `Hᵏ` item and metric clause | `σ_x∂ₜ + iσ_y∂ₓ` | `D² = □`; §9.2 solves through `D²w = f`, `Dw|_Σ = σ(D)(−ν^♭)∇_νw` when `w|_Σ = 0` | consistent | none |
| `isLorentzian_dualForm` | elaborated type; Tau Ceti lemmas on `dualForm` | `Q.Nondegenerate → BilinForm K (Dual K V)`; pin has `nondegenerate_dualForm`, `IsSymm.dualForm`, no Lorentzian statement | a real target on the library carrier | none |

The rows for untouched statements stand as in the previous review, of `f6b079c`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §1.1 | LorentzianGeometry §1.3 | yes | yes | `b⁻¹(ξ, ξ) = b(ξ^♯, ξ^♯)` |
| §1.1 | LorentzianGeometry §§4.2–4.3 | yes | yes | null hypersurfaces and optical functions; null generators of an optical function are geodesics |
| §1.1 | PseudodifferentialOperators P1.0 | yes | yes | differential operators between bundles and the homogeneous principal symbol on the cotangent bundle |
| §1.1 | SemiRiemannianFoundations §3.2 | yes | yes | geodesic predicate and spray `z' = (v, −Γ_x(v, v))`; the cotangent form is derived in §1.1's route |
| §4.1 | LorentzianGeometry §§5.1, 7.2 | yes | yes | unchanged |
| §4.1 | ComplexKahlerGeometry §§5.1, 5.11 | yes | yes | bundle test sections and distributions (5.1); differential operators acting on them by the density transpose (5.11) |
| §5.3 | LorentzianGeometry §§4.1–4.2 | yes | yes | future unit normal, induced Riemannian metric; null normals |
| §5.3 | DifferentialGeometry Layer 5; LocalVariationalFieldTheory §6.3 | yes | yes | unchanged |
| §6.1 | LorentzianGeometry §§4.1, 6.3, 7.3 | yes | yes | |
| §6.3 | LorentzianGeometry §§7.2–7.3, 7.6 | yes | yes | unchanged |
| §7.1 | LinearHyperbolicCauchyProblems §§7.1, 7.3 | yes | yes | Layer 7's operator with `C_b^∞` coefficients, `a^{jk}` uniformly elliptic: `Hˢ` Cauchy problem (7.1), finite speed `c₀` (7.3); `a^{0j} = 0`, `a^{jk} = βh^{jk}` is covered |
| §7.1 | LorentzianGeometry §7.3 | yes | yes | Cauchy temporal function and splitting `g = −β dt² + h_t`, `β > 0` |
| §7.2 | LorentzianGeometry §7.3 | yes | yes | every smooth spacelike Cauchy surface is a level set of a Cauchy temporal function |
| §7.2 | ComplexKahlerGeometry §5.1 | yes | yes | the inductive-limit topology of compactly supported bundle test sections |
| §7.3 | ComplexKahlerGeometry §§5.1, 5.11 | yes | yes | unchanged |
| §9.1 | LinearHyperbolicCauchyProblems §§6.4–6.5; PseudodifferentialOperators P1.0 | yes | yes | unchanged |
| §12.1 | SemiRiemannianFoundations §§3.2–3.4 | yes | yes | geodesics and exponential map (3.2), their smoothness (3.3), normal neighbourhoods (3.4); the Fermi coordinates of the route are built from these |

- Source locators checked against the text for the changed passages: 6 in Bär–Ginoux–Pfäffle (Lemma 1.5.5, Proposition 2.4.11, Theorem 3.1.1, Corollary 3.1.2, Lemma 3.2.1, Theorem 3.2.11).
- Library declarations opened at the pin: `LinearMap.BilinForm.dualForm`, `nondegenerate_dualForm`, `IsSymm.dualForm` (`TauCeti/LinearAlgebra/BilinearForm/Dual/Form.lean`).
- Elaboration: `Suggested.lean` elaborates, 20 `sorry` warnings and nothing else; 7 definitions and 20 theorems, as the description says.
- Dependency check: `depcheck: 28 roadmaps, 120 edges, 0 problem(s)`.
- No change outside the folder; no `set_option`, no sorried data, no machine path. The description was read against this head: five Tau Ceti modules, 20 theorems, the monopole Check and the §8.2 route all match.

Overlap check: read LorentzianGeometry, CompressibleEulerEquationsPartII and EinsteinConstraintEquations; nothing shared, as in the previous review. Flat Maxwell theory is RelativisticQuantumFieldTheory §1.4's (C01).

Source independence: changed passages only; 4 passages compared with 1 source (Bär–Ginoux–Pfäffle Lemma 3.2.1, Proposition 2.4.11, Theorems 3.1.1 and 3.2.11), none shared; largest share Bär–Ginoux–Pfäffle, 15 of 65 source citations; no layer added, removed or reordered, so the contents comparison stands: independent.

Research link: the layers state the local and global theory of Bär, Ginoux and Pfäffle (2007), the Green-hyperbolic operators of Bär (2015), the Maxwell theory used by Pfenning (2009) and Sanders, Dappiaggi and Hack (2014), and the Gaussian-beam obstruction of Sbierski (2015) to local energy decay on black-hole spacetimes; from those texts as read.

## Not verifiable

- Friedlander 1975, Günther 1988, Ringström 2009, Alinhac 2010, Christodoulou 2000, Hawking–Ellis 1973, Riesz 1949, Dimock 1982, Christodoulou 1986, Ralston 1969 and 1982, Penrose 1965: no legal open copy, as in the previous review; so the new tangential estimate of §6.1 (Ringström) and the sampled §§4.2, 7.1 were checked by computation only.

Automatic checks set aside as false positives: the section comment "Contracts consumed from Tau Ceti and Mathlib" in the Lean file was counted as a heading with no declaration under it; it heads the `#check` lines that pin library declarations.

## Source issues

- none

## For the human reviewers

- **Not tested.** Eleven of the sixteen cited works could not be read, among them every source given for §§5.1–5.3, 6.1–6.2, 7.1, 7.3 and 11.1–11.3; the README says its author checked no source (`TauCetiRoadmap/WaveEquationsOnLorentzianManifolds/README.md`, lines 48 and 1665).
- **Scope.** The description states that five proof routes follow no cited source (§§1.2, 4.2, 6.3, 8.2, 9.2); the statements are standard, the routes are the drafting model's.
