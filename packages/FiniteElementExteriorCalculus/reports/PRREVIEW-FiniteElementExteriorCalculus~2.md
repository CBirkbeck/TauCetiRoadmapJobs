# Review of FiniteElementExteriorCalculus (pull request #10629 at d3aa788)
**Verdict:** accepted

**Summary.** Accepted: this head repairs both findings of the previous review (the two missing prerequisites are now sections of their supplier roadmaps, and the mixed convergence theorem is stated in `Suggested.lean` in positive degree and in degree zero), and the full pass found no false statement, no unowned prerequisite and no build or ordering defect. The identities, dimension counts, signs, inf-sup constant, error constant and the graded-interval obstruction were recomputed and agree. There are two small corrections and one format note, none blocking. Two facts are left for the human reviewers: the README points at a Tau Ceti revision later than the pinned one, and a Check of §6.4 contradicts a section of another roadmap on main in dimension one.

## C01 — Library declarations of a later Tau Ceti revision are written as if a reader could use them now.

A reader who searches the pinned Tau Ceti for the names under "Tau Ceti implementations" in `TauCetiRoadmap/FiniteElementExteriorCalculus/README.md` (lines 890–914) finds none of them, and §6.4 (lines 635–639) tells an implementer to "reuse Tau Ceti's interval pair directly" although no such pair is at the pin and the section's *Needs* line does not list one. I looked up each name: `W1p.equivWpForm`, `WpForm.valueEquivOfFinrankLE`, `weakExtDerivPMap_apply_value`, `polynomial_deRham_exact`, `rtFamiliesL2`, `rtDivergenceGraph`, `ContinuousLinearMap.mixedHodgeForm`, `ContinuousLinearMap.mixedHodgeSpace`, `TauCeti.infSup_restrict_mixedHodgeForm`, `TauCeti.infSup_restrict_mixedHodgeForm_of_cochainProjection` and `SimplicialMesh.exists_boundedCommutingProjection_div_one` are absent at the pinned revision `f98bd9c3` and present at the linked revision `38ecd6e1` (all fifteen linked files exist there). The *Needs* lines themselves cite only declarations that exist at the pin, so no stated result is affected.

Say in the opening sentence of that subsection that the links are to a revision later than the pinned one, and reword the §6.4 sentence so that the interval pair is named as existing at that revision (the section's own construction already covers `n = 1`).

## C02 — `exists_realizations` holds for every set `Ω`, so it does not test §3.2.

In `TauCetiRoadmap/FiniteElementExteriorCalculus/Suggested.lean`, line 315, the theorem asks only for a family of submodules `G` whose members are the pairs satisfying `weakPair`, and for each mesh a family `S` whose members satisfy the condition of `realizesSpace`. Both conditions are closed under addition and scalar multiplication for any `Ω` (the integrals in `weakPair` are of an `L²` class against a bounded compactly supported test form), so the submodules with these carriers exist without `hopen`, `hlip` or `[NeZero n]`; a scratch statement `∃ G : Graphs Ω, realizesGraph Ω G` for arbitrary `Ω` elaborates with the carrier `{p | weakPair Ω k p.1 p.2}` and `Iff.rfl`, leaving only the three closure goals. The content of §3.2 (a broken polynomial field has a weak derivative exactly when it assembles; finite dimension and closedness of the image) is not in the statement.

If it is kept as a well-definedness statement for the carriers used by the later theorems, say so in its docstring and drop the unused hypotheses; or state instead one consequence of §3.2 on these carriers, for example that each `S k` is finite dimensional.

## N01 — The References cite three Mathlib pull requests by number.

`TauCetiRoadmap/FiniteElementExteriorCalculus/README.md`, lines 951–953: the numbers describe the state of Mathlib on one day and will read as stale once those changes land or close. Name the Mathlib declarations or modules that the roadmap follows instead.

## Verified sound

| Statement | Instances tried | Left side / construction | Right side / comparison | Result | Change |
| --- | --- | --- | --- | --- | --- |
| 1.1 dimensions | n=2,k=1,r=1; homogeneous n=2,s=1,k=1 | 2 coefficients × 3 monomials = 6; 2 × 2 = 4 | binom(2,1)binom(3,2)=6; binom(2,1)binom(2,1)=4 | agree | none |
| 1.1 Check | u = x dy − y dx | du = dx∧dy − dy∧dx | 2 dx∧dy | agree | none |
| 1.2 Koszul identity | u = x dy (s=k=1) | dκu = d(xy); κdu = x dy − y dx | sum 2x dy = (s+k)u | agree | none |
| 1.2 trimmed dimension | triangle T₁¹, T₂¹; tetrahedron T₁ | span(dx,dy,x dy−y dx)=3; 8; 4,6,4,1 | binom(1,1)binom(3,1)=3; binom(2,1)binom(4,1)=8; formula 4,6,4,1 | agree | none |
| 1.2 centre independence | κ_a − κ_b | ι_(x−a) − ι_(x−b) | ι_(b−a) | agree | none |
| 1.3 compatible sequences | P₁⁰→P₁¹→P₀² on a triangle; dimension one | x dx closed, primitive x²/2 not affine | target P₁¹ needs source index 2; 1D forces P_(s+1)⁰→P_s¹ | wrong pair fails, as stated | none |
| 1.3 `preceding` | three README instances | `.trimmed 0`, `.full 3`, `.full 1` by `rfl` in scratch | T₁→P₀, P₃→T₃, P₁→T₁ | agree | none |
| 2.1 moment table | triangle P₁¹, T₁¹, T₂¹ | edge tests T₁⁰ (2 each), P₀⁰ (1 each), P₁⁰ (2 each) + interior P₀¹ (2) | 6, 3, 8 = space dimensions | agree | none |
| 2.1 sign | standard triangle, two vertices swapped | ∫dx∧dy = 1/2 | −1/2 | agree | none |
| 2.3 commutation, L² obstruction | u = x² on [0,1]; bumps on [0,1/j] | (Iu)′ = 1; ‖bump‖₂→0 | mean of 2x = 1; interpolant 1−x, norm 1/√3 | agree | none |
| 3.1 assembly count | two triangles sharing an edge | 3+3−2 vertices, 3+3−1 edges | 4, 5 | agree | none |
| 3.3 proxy sign | (ι_v vol)∧η, η a one-form | (−1)^(n−1) η∧ι_v vol | η∧ι_v vol = η(v) vol from ι_v(η∧vol)=0 | agree | none |
| 3.4 Whitney normalisation | w₁₂ on [0,e₁,e₂]; k=0; k=n | edge [e₁,e₂]: ∫dt = 1; λ_f(b_f)=1; n!·(1/n!) | 1; 1; 1 | agree | none |
| 3.4 `reduce_whitney` zero clause | range f ≠ range g | λ of the missing vertex vanishes on g, other terms carry its dλ | trace 0, integral 0 | agree | none |
| 4.1 Check | d = 2 on ℝ | ambient 1/2; graph √5|x| ≤ c_P·2|x| | √(1+1/4) = √5/2 | agree | none |
| 4.2 Check | d(x,y)=x, line ℝ(1,1) | dP(1,0) = 1/2 | Qd(1,0) = 1 | commutation fails, as stated | none |
| 4.3 gap | ℝ→ℝ²→0, π(x,y)=(ay,y) | μ = ‖(−a,0)‖ = |a| | gap = |a|/√(1+a²) ≤ |a| | agree | none |
| 5.1 inf-sup constant | test y = (Kσ−2w, Ku+dτ+p, Kp−q), K=1+c_P² | B(x,y) ≥ ‖σ‖_V²+‖u‖_V²+‖p‖² after absorbing 2(σ,w)_V | ‖y‖ ≤ max(2K, 3K+1, K+1)‖x‖ | constant (3K+1)⁻¹ as stated | none |
| 5.2 Check | incoming (1,1)ᵀ, M=diag(1,2) | (1,1)M(2,−1)ᵀ = 0 | (1,1)M(1,−1)ᵀ = −1 | agree | none |
| 5.3 residual identity | u = P_Bu + u_⊥, q_h ∈ ℌ_h | (u,q_h) = (P_Bu, q_h) | (P_Bu − πP_Bu, q_h − P_ℌq_h), since πP_Bu ∈ B_h ⊥ q_h, P_ℌq_h ⊥ B | agree | none |
| 5.3 Check | tilted line, f=(1,0) | σ=1, u=(1,0), p=0 | u_h=0, p_h = a(a,1)/(1+a²) | agree | none |
| `mixed_quasiOptimal` | E=F=ℝ, a=id, b=0, X=Y=0, c=M=1 | error |ℓ| for load ℓ | C·infDist(σ,X) = C|ℓ|, C = 2·(1+21·7) = 296 | holds; not vacuous | none |
| `mixedErrorConstant` | general c, M | sum error ≤ (1+21D)·comparison + 3D·residual | (1+M)(1+21D) covers both, D = 3(1+(cM)²)+1 | sufficient | none |
| 6.2 Check | b=1−2x, a=1/2 | x(1−2t)+t±t/2 | [t/2, 1−t/2] for 0<t<1/2 | agree | none |
| 6.4 graded obstruction | cell of length δ, w=√δ | ‖v_w−v_δ‖² = 2(w−δ)³/(24w²)+δ(w−δ)²/(12w²) | (w−δ)²/(12w); middle jump ≤ √δ·C·δ^(−1/4) = Cδ^(1/4) | 1 ≤ C′Cδ^(1/4) fails as δ→0 | none |
| 6.4 Check | Q = 3P/4 | (Q restricted)⁻¹Q = (4/3)(3/4)P | P | agree | none |
| 7.1 Check | g dx on [0,1]; u=x² | dH(g dx) = g dx − (∫g)dx; H(du) = x²−x | u − WRu with w₀₁ = dx; x² − x | agree | none |
| 7.2 orders | P_r⁰→T_r¹; Whitney one-forms | a₀ = r, a₁ = r−1 | orders r+1 and r; x dx ∉ T₁¹ so degree 0 | agree | none |
| 7.2 case a_j = 0 | m=1, piecewise linear v | ‖v−I_Kv‖ = ‖(v−c)−I_K(v−c)‖ ≤ C‖v−c‖ | ≤ Ch_K‖∇v‖ | route closes | none |
| 7.3 `mixed_convergence` | top degree k+1 = n; f = 1, k = 0 | `weakPair` at degree n forces du = 0; u=u_h=0, p=p_h=1 | README: (du,dv) vanishes at top; error 0 | agree | none |
| `weakPair` sign | k=0 and k=1 | `-(-1)^k` evaluates to −1, +1 (scratch `norm_num`) | d(u∧φ) = du∧φ + (−1)^k u∧dφ, library Leibniz rule | agree | none |
| `exists_realizations` | arbitrary Ω | carriers closed under + and · | no use of openness or Lipschitz hypothesis | unconditional | C02 |
| `exists_uniform_projections` | degrees k > n | S k = 0 forces P k = 0 | G n = {(u,0)}, so (P n x, 0) ∈ G n | consistent | none |
| `inclusion_iso` | interval, degrees 0 and 1 | B∩Z_h = 0, B+Z_h = constants; B∩Z_h = P₀, B+Z_h = L² | B_h = 0, Z; B_h = P₀, Z = L² | agree | none |
| Worked interval | f = x − 1/2 | u′ = x/2 − x²/2, mean 1/12−1/24−1/24 = 0 | −u″ = x − 1/2; c = ∫(x−1/2)x = 1/12 | agree | none |
| Worked ring, tetrahedron | 8,16,8; 4,6,4,1 | ranks 7,8; 3,3,1 | Betti 1,1,0; 1,0,0,0 | agree | none |

- Earlier findings at this head. R01 (prerequisites not supplied): repaired; §3.1 now cites "GalerkinMethodsAndLagrangeFiniteElements §2.2, §2.2.1" and §3.3 "SobolevDifferentialForms §1.2, §3.5, §3.7", both new sections are in this pull request and state what is used; the later-revision links are now under References and not on a *Needs* line (C01 remains). R02 (convergence headline absent): repaired by `mixed_convergence` and `mixed_convergence_zero`. Earlier C01 (three `rfl` examples): repaired, they are Checks of §1.3. Earlier N01 (TeX) and N02 (docstrings): repaired.
- Source locators checked against the text this round: AFW10 Theorems 3.1–3.2, 3.4–3.6, 3.8–3.9, Lemma 3.10, (18), (22), (31), §§3.1.3, 3.3, Theorems 5.1–5.5, 5.7–5.9, §§5.1.3–5.1.4, 5.5, 5.6, (73), (74), (76); AFW06 Theorems 3.1–3.4, 4.1, 4.8–4.10, 4.12–4.14, Lemmas 4.5–4.7, 4.11, 4.24, 5.1, 5.4–5.5, Theorems 5.2, 5.6, 7.4, 7.10, Corollary 7.5, (4.3), §§4.1, 4.5, 4.6, 4.9, 5.1–5.4; EG Lemmas 2.1, 3.1–3.2, 6.1, Theorem 3.3, §§2.1, 5.2, 6. All 15 sampled sections rest on these.
- Library declarations opened at the pins: every Tau Ceti and Mathlib name on a *Needs* line and in the two supplier-contract lists (32 Tau Ceti, 7 Mathlib spot checks), among them `SimplicialMesh.HasConnectedStars` and `IsShapeRegular` (`TauCeti/NumericalAnalysis/FiniteElement/Mesh.lean`), `HasWeakExtDerivOn` (`TauCeti/Analysis/Sobolev/DifferentialForm/WeakExtDeriv.lean`), `ContinuousAlternatingMap.wedge` with its determinant normalisation (`TauCeti/Analysis/Normed/Module/Alternating/Wedge/Specializations.lean`), `extDeriv_pairedWedge`, the two cochain-projection estimates (`TauCeti/NumericalAnalysis/Galerkin/CochainProjection.lean`). None of the roadmap's targets is proved at the pin.
- Cross-roadmap citations: all 42 cited sections resolved (40 rows below, one row covering a range of three); all six suppliers are on main, the two new sections are in this pull request.
- Lean: `Suggested.lean` elaborates at the pins with eight `sorry` warnings and nothing else; a scratch copy with `#check @name` for the new and changed declarations shows the three `CompleteSpace` instances in `mixed_quasiOptimal` and every binder of the two convergence theorems; no `set_option`, no sorried data, no `example`. No sorried theorem closes by one tactic; `exists_realizations` is decided by reading (C02).
- Automatic checks: the dependency check and the section check pass (outputs below); no supplier gap; the folder changes no existing fingerprint; `metadata.toml` has `topic = "math.NA"` and `core = true`; outside the three roadmap folders and the fingerprint record the pull request changes nothing.
- Pull request text: title and description agree with the head (new seven-layer roadmap, six suppliers, the two supplier sections, eight `sorry` warnings, convergence in positive degree and degree zero); no correction.
- Filed text: none found.

Dependency check: `depcheck: 163 roadmaps, 1130 edges, 0 problem(s)`.

Section check: `sections: 0 finding(s) against ece7efb6978e (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | SobolevDifferentialForms §1.1 | yes | yes | Gram covector fibre |
| 1.1 | SobolevPolynomialApproximation §1.2 | yes | yes | evaluated total-degree polynomials |
| 1.2 | SobolevPolynomialApproximation §1.6 | yes | yes | polynomial Poincaré lemma |
| 2.1 | GalerkinMethodsAndLagrangeFiniteElements §2.1 | yes | yes | reference simplex, cell map |
| 3.1 | GalerkinMethodsAndLagrangeFiniteElements §2.2 | yes | yes | meshes, incidence |
| 3.1 | GalerkinMethodsAndLagrangeFiniteElements §2.2.1 | yes, added here | yes | connected stars from a Lipschitz domain |
| 3.2 | SobolevDifferentialForms §2.1 | yes | yes | weak exterior derivative |
| 3.2 | SobolevDifferentialForms §3.1 | yes | yes | graph spaces |
| 3.2 | SobolevDifferentialForms §3.4 | yes | yes | closed operator |
| 3.2 | SobolevDifferentialForms §5.1 | yes | yes | tangential trace |
| 3.2 | SobolevDifferentialForms §5.4 | yes | yes | gluing criterion, Lipschitz pieces |
| 3.2 | MixedAndNonconformingFiniteElements §4.2 | yes | yes | facets and normals |
| 3.3 | GalerkinMethodsAndLagrangeFiniteElements §4.1 | yes | yes | Lagrange space |
| 3.3 | GalerkinMethodsAndLagrangeFiniteElements §4.2 | yes | yes | conformity |
| 3.3 | MixedAndNonconformingFiniteElements §§4.1–4.3 | yes | yes | Raviart–Thomas, moments, Nédélec, polynomial complex |
| 3.3 | MixedAndNonconformingFiniteElements §6.1 | yes | yes | `rtFamilies`, divergence conformity |
| 3.3 | SobolevDifferentialForms §1.2 | yes | yes | Hodge star |
| 3.3 | SobolevDifferentialForms §3.5 | yes | yes | degree zero and top degree |
| 3.3 | SobolevDifferentialForms §3.7 | yes, added here | yes | equivalence for locally integrable fields |
| 3.3 | IncompressibleFluids §1.1 | yes | yes | weak divergence |
| 4.1 | SobolevDifferentialForms §6.1 | yes | yes | Hilbert complexes, Hodge decomposition |
| 4.3 | EigenvalueApproximationAndAdaptiveFiniteElements §1.2 | yes | yes | gap and projection formula |
| 5.1 | GalerkinMethodsAndLagrangeFiniteElements §1.1 | yes | yes | Banach–Nečas–Babuška |
| 5.2 | MixedAndNonconformingFiniteElements §8.1 | yes | yes | discrete Poincaré, discrete inf-sup |
| 6.1 | GalerkinMethodsAndLagrangeFiniteElements §2.1 | yes | yes | affine scaling |
| 6.1 | GalerkinMethodsAndLagrangeFiniteElements §2.2 | yes | yes | overlap, neighbour diameters |
| 6.1 | GalerkinMethodsAndLagrangeFiniteElements §4.1 | yes | yes | nodal hats |
| 6.1 | GalerkinMethodsAndLagrangeFiniteElements §5.3 | yes | yes | inverse estimates |
| 6.3 | SobolevDifferentialForms §2.1 | yes | yes | weak test identity |
| 6.3 | SobolevDifferentialForms §4.1 | yes | yes | pullback commutes with weak d |
| 7.1 | SobolevDifferentialForms §6.2 | yes | yes | maximal complex |
| 7.1 | SobolevDifferentialForms §7.4 | yes | yes | closed range, finite harmonics |
| 7.2 | GalerkinMethodsAndLagrangeFiniteElements §4.2 | yes | yes | conforming scalar space |
| 7.2 | GalerkinMethodsAndLagrangeFiniteElements §5.1 | yes | yes | needs 1 ≤ k, r ≤ k+1, d < rp: a₀ ≥ 1 in 1D, m ≤ a₀+1, 1 < 2m |
| 7.2 | GalerkinMethodsAndLagrangeFiniteElements §5.2 | yes | yes | needs 1 ≤ k, s ≤ k, connected stars: degree max(1,a_j), s = m−1 |
| 7.2 | SobolevPolynomialApproximation §1.3 | yes | yes | seminorms |
| 7.2 | SobolevPolynomialApproximation §4.1 | yes | yes | Bramble–Hilbert |
| 7.2 | SobolevPolynomialApproximation §5.1 | yes | yes | point evaluation for kp > n |
| 7.3 | SobolevDifferentialForms §6.2 | yes | yes | maximal complex |
| 7.3 | SobolevDifferentialForms §7.4 | yes | yes | closed range, finite harmonics |

Headline theorems (from the Summary and Layers 5–7): quasi-optimality with the harmonic correction (§5.3, `mixed_quasiOptimal`); one uniformly `L²`-bounded commuting family for a compatible sequence (§6.4, `exists_uniform_projections`); cohomology isomorphism on every mesh (§7.1, `inclusion_iso`); convergence for every `L²` load (§7.3, `mixed_convergence`, `mixed_convergence_zero`). All four are stated. The Whitney normalisation (`exists_whitney`, `reduce_whitney`) is kept as the convention witness.

Downstream use: uniform cochain projections, 7 clauses: bounded Lipschitz polyhedron → Conventions, Tau Ceti `Set.IsLipschitzDomain`; conforming mesh → GalerkinMethodsAndLagrangeFiniteElements §2.2; connected stars → its §2.2.1; compatible orders → §1.3, `compatible`; realisation in `L²` → §3.2, `realizesSpace`; shape regularity and the 1D adjacent-length bound → §§6.1–6.4; one family commuting in all degrees → `hasUniformCochainProjections`.

Downstream use: cohomology isomorphism on every mesh, 6 clauses: weak differential → SobolevDifferentialForms §§2.1, 6.2, `realizesGraph`; assembled subcomplex → §3.2; injectivity → §§4.2, 6.4; smooth representatives and Dupont homotopy → §§6.3, 7.1; closed boundaries → SobolevDifferentialForms §7.4; both directions → `inclusionIsoCriterion`.

Downstream use: mixed convergence, 7 clauses: `L²` load → `Ambient`; graph pairs → `realizesGraph`; continuous and discrete equations → §§5.1–5.2, `SolvesAt`, `SolvesField`; harmonic spaces → `harmonics`; mesh size to zero → `SimplicialMesh.meshSize`; graph approximation → §7.2; conclusion → §7.3, `mixed_convergence`.

Overlap check: read MixedAndNonconformingFiniteElements, GalerkinMethodsAndLagrangeFiniteElements, EigenvalueApproximationAndAdaptiveFiniteElements and SobolevDifferentialForms on main (the open revision that touches them drops no cited id); the first owns the vector elements, the standalone divergence projection, the discrete Poincaré inequality and the discrete inf-sup statement (cited in §5.2, not restated), the second meshes and scalar interpolation, the third the gap, the fourth weak forms and Hilbert complexes; this roadmap owns the form families `P_r^k`, `T_r^k` (which MixedAndNonconformingFiniteElements leaves outside its scope), their assembly, the Whitney comparison and the simultaneous projections. No open pull request plans the same objects.

Source independence: 24 passages compared with 3 sources (AFW10, AFW06, EG), none shared; largest share AFW10, 22 of 50 source mentions in the layers; contents compared with AFW10: independent (its §5.1–5.2 are split over Layers 1–3, its §3.3–3.4 are Layers 4–5 placed after them, its §5.5–5.6 are Layers 6–7 with a different proof of the cohomology comparison; the *Needs* lines force 1→2→3→6→7 and 4→5→7).

Research link: the headline targets are the stability, quasi-optimality and cohomology results of Arnold–Falk–Winther (2006, Theorems 5.6, 7.4; 2010, Theorems 3.4, 3.9, 5.9, §5.6), read in the sources; Christiansen–Winther (2008) and Arnold–Guzmán (2021) continue the bounded-projection line, by the README.

Scope: mainstream mathematics — numerical analysis; AFW06, Acta Numerica 15 (2006), verified from its title page, and AFW10, Bulletin of the AMS 47 (2010), by its AMS DOI, carry the headline targets; no cited author matches the pull request's author; the lowest layer rests on pinned covectors, polynomials and meshes.

## Filed text

Filed text: none found.

## Not verifiable

- CW §§3–5 and Corollary 5.3, and Arnold (SIAM 2018) Theorems 5.3–5.4: publisher pages are not open; not read. The statements they are cited for were checked against AFW06, AFW10, EG and the pinned declarations instead.
- Dupont's lecture notes: subscription only; not read.
- AFW09 §§4–5, Licht Lemma 7.7 and Remark 7.12, Lunardon §§3–5, Arnold–Guzmán Assumption 2.4, Ern–Guermond I Theorem 23.12: not reopened this round; the sentences citing them are unchanged apart from notation since the previous review, which read them.

Automatic checks set aside as false positives: the warning that `whitney` is defined by choice; `exists_whitney` fixes every value of the chosen form by an explicit formula, so the choice selects a uniquely determined element, and a direct definition would need a sorried membership proof inside a definition.

## Source issues

- **Error** in AFW06 at Theorem 5.6, printed p. 67: the source says the approximation order reaches r+1 for both the full and the trimmed spaces of index r; it should stop at r for trimmed forms of positive degree; affects a stated result; corrected in print at AFW10 Theorem 5.9.

## For the human reviewers

- The README links Tau Ceti at revision `38ecd6e1`, later than the pinned `f98bd9c3`; there the library already has declarations for parts of §§5.1–5.2 and 6.4 (`TauCeti/NumericalAnalysis/Galerkin/Mixed/HodgeLaplacian.lean`, `.../RaviartThomas/Interval.lean`). At the pin they are absent.
- The Check of §6.4 (verified) shows that no uniformly bounded commuting pair exists on graded interval meshes; MixedAndNonconformingFiniteElements §6.2 on main states such a pair for shape-regular families in every dimension, its own Check using `d = 1`.
