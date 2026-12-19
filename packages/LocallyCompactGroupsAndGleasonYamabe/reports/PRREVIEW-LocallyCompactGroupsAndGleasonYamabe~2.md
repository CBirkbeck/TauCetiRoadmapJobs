# Review of LocallyCompactGroupsAndGleasonYamabe (pull request #7210 at a14c66a)
**Verdict:** accepted

**Summary.** Accepted: this head repairs both findings of the previous review (the commutator identity of §2.1 and the restated compact-group results of §3.1) and all ten of its smaller remarks, and a full second pass over the statements, the Lean file and the suppliers found no new finding. There is one small correction, not blocking: four README items are immediate from declarations of the pinned Mathlib and Tau Ceti that the README does not name. Nothing is left for a human to decide.

## C01 — Four README items follow in a few lines from pinned declarations that the README does not name

An implementer who follows the routes as written would rebuild library results. Each of the following was opened at the pin; the first two were also checked by elaborating a short proof.

- **Discrete kernels (§1.3, second item, line 297).** The route goes through the local Lie structure item. At the pin, `Subgroup.isLocalHomeomorph_quotientMk` (`TauCeti/Topology/Covering/Quotient.lean`) says that the projection by a discrete subgroup of a topological group is a local homeomorphism, and `IsLocalHomeomorph.lieGroup_chartedSpaceComap` (`TauCeti/Geometry/Manifold/Algebra/LieGroup.lean`) pulls a Lie group structure back along a locally homeomorphic homomorphism. Together they give the item in three lines: `⟨d, hp.chartedSpaceComap, hp.lieGroup_chartedSpaceComap fun _ _ ↦ rfl⟩` elaborates.
- **Quotients (§0.1, line 106).** The item cites RepresentationTheory/LieGroups §6.2 only. The pin has `Subgroup.lieGroup_quotientOfIsClosed` (`TauCeti/Geometry/Lie/Subgroup/NormalQuotient.lean`); with `TauCeti.exists_chartedSpace_euclideanSpace_lieGroup` it gives `IsLieTopologicalGroup (G ⧸ N)` in five lines, which elaborate.
- **The orbit map (§4.2, line 853).** "Prove first … by the Baire category theorem" is Mathlib's `isOpenMap_smul_of_sigmaCompact` (`Mathlib/Topology/Algebra/Group/OpenMapping.lean`): for a σ-compact group acting continuously and transitively on a Hausdorff Baire space the orbit map is open, so the continuous bijection `G ⧸ stabilizer G x₀ → M` is a homeomorphism.
- **σ-compact open subgroups (§0.3, second item, line 171).** `IsSigmaCompact.exists_openSubgroup` (`TauCeti/Topology/Algebra/Group/OpenSubgroup/SigmaCompact.lean`) is the first sentence of the item.

Would you name these declarations in the four items, on their *Needs:* lines and in the supplier contracts, as §0.1 already does for the closed-subgroup item, and shorten the route of the discrete-kernels item to the deduction above?

## Previous findings

- **R01 (commutator identity of §2.1): repaired.** Line 426 now reads "`‖⁅g⁻¹, h⁻¹⁆‖_ψ = sup_x |∂_g ∂_h ψ x - ∂_h ∂_g ψ x|`", step 4 of the route applies the bound to `g⁻¹`, `h⁻¹`, and a third Check records the `S₄` instance. Recomputed: `∂_g∂_hψ − ∂_h∂_gψ = τ_(g*h)ψ − τ_(h*g)ψ`, with sup norm `‖g⁻¹h⁻¹gh‖_ψ`; in the Check `⁅g, h⁆ = (0 2)(1 3)` and `g⁻¹h⁻¹gh` sends `0 ↦ 3`.
- **R02 (§3.1 restating three pinned results): repaired.** §3.1 opens "The Tau Ceti library proves the Peter–Weyl small-kernel theorem …" and names the three declarations; the closed-embedding item is no longer a target; the Summary, §2.3, the scope list and "From Tau Ceti" name them. All four cited declarations exist at the pin.
- **C01–C08: repaired.** The two padding theorems and the two unused definitions are gone from the Lean file; `exists_lieGroup_of_chartedSpace` carries the dimension and `isEmbedding_pi_quotient_of_almostConnected` the inverse-limit clause; §3.3 is retitled "Metrizable locally compact groups …"; the route of Proposition 1.5.9 uses the right-invariant `‖g * h⁻¹‖_*`; the "followed throughout" sentence is gone; the `ℤ_[p]` Check has its range; §1.1 has the two locators.
- **N01, N02: repaired.** The ten proposed names are in prose; the three Tau Ceti names carry their namespace; the file of `Subgroup.connectedComponentOfOne` is right.
- The seven source issues recorded in the previous review stand unchanged; none is new.

## Verified sound

| statement | instances tried | values computed (each side) | result | change |
|---|---|---|---|---|
| 0.1 predicate, Checks | discrete ℝ; ℝ; ℚ; `ℤ_[p]`; locally Euclidean ⇒ T2 | `d = 0`; `d = 1`; ℚ not locally compact; `p^nℤ_p` small; chart domain separates points, T0 group is T2 | true | none |
| 0.1 quotients | closed normal `N` | probe: `lieGroup_quotientOfIsClosed` + Euclidean re-modelling gives the predicate for `G ⧸ N` | true; in library | C01 |
| 0.2 `L(G)` | Circle; `ℤ_[p]`; dual of discrete ℚ; values at `1/n` | `φ(2π) = φ(0)`; `L = 0`; `L = Hom(ℚ, ℝ) = ℝ`, image a dense proper path component; `{1/n}` generates ℚ, dense | true | none |
| 0.3 Birkhoff–Kakutani | ℝ, `V_n = (−4^(−n), 4^(−n))`; affine group | `V_(n+1)³ = 3·4^(−n−1) ⊆ V_n`; `ψ ∈ (√|x|, 2√|x|]`; escape fails once `√n > 4C`; conjugates of translation `b` are all `ab` | Checks true | none |
| 1.1 definitions | `C ↦ C' ≥ C`; discrete metric; Circle; `ℤ_[p]`; max metric | conditions shrink, bounds weaken; only `g = 1` has `‖g‖ ≤ 1/2`; `‖gⁿ‖ = n‖g‖` for `n‖g‖ ≤ π`; `p^(−(k+m)) < p^(m−k)/C ⇔ C < p^(2m)` | true | none |
| 1.1 conjugation | `h g h⁻¹ = ⁅h, g⁆ * g` | `‖hgh⁻¹‖ ≤ C‖g‖‖h‖ + ‖g‖` | true | none |
| 1.2 `L(G)` finite-dimensional | Banach `E`; discrete `G` | norm metric Gleason with `C = 1`, `L = E` infinite-dimensional; `L = 0`, `U = {1}` | Checks true | none |
| 1.3 discrete kernels | `ℤ ⊆ ℝ`; any discrete normal `Λ` | probe: comap charts along `G → G ⧸ Λ` give the predicate in three lines | true; in library | C01 |
| 1.3 Theorem 1.3.9 (headline) | kernel of `Ad` on `G⁰`; reduced Heisenberg | elements commuting with `exp V`, which generates `G⁰`: centre `Z`; `G⁰ ⧸ Z` linear, `Z` abelian NSS | route consistent | none |
| 2.1 identities | (1.50), (1.51); `S₄` Check | `τ_h(f⋆ψ) = (τ_h f)⋆ψ` by `y ↦ h⁻¹y`; `ψ(y⁻¹g⁻¹x) = τ_(y⁻¹gy)ψ(y⁻¹x)`; left side 0, right side 1 at `g*h` | true | none |
| 2.1 route | step 1 with `‖g‖ ≤ ε`, `‖y‖ ≤ 2ε`; step 3 | `‖(y⁻¹gy)^i‖ ≤ 5ε`; largest `j` with `j‖k‖ ≤ 1/C` gives `‖k^j‖ ≥ 1/(2C²) > 5ε` unless `j = n`; disjoint supports give `‖·‖_φ = sup φ` | true | none |
| 2.2 escape norm | ℝ, `U = [−1,1]`; `ℤ_[p]`, `U = pℤ_p`; comparability; weak Gleason | `1/(⌊1/|x|⌋+1) ∈ [|x|/2, |x|)`; 0 on `U`, 1 off; `1/(⌊n/N⌋+1) ≤ N/(n+1)`; `‖gⁿ‖ ≥ 1/C² − ‖g‖/C` | true | none |
| 2.2 (1.56) | right-invariant `dist_*` | `dist_*(x, g⁻¹x) = ‖x x⁻¹ g‖_* = ‖g‖_*`; `ψ x > 0` gives `x u⁻¹ ∈ U₀` | true | none |
| 2.3 NSS ⇔ Lie, von Neumann, extensions (headlines) | ℚ; Banach `E`; discrete ℝ → ℝ; `G ⧸ (K₁ ⊓ K₂)` | NSS, not locally compact, not Lie; Lie with `d = 0`; injects into `G⧸K₁ × G⧸K₂` | true | none |
| 3.1 compact groups | `ℤ_[p]`; `K = ker π` | `G ⧸ K` compact Lie totally disconnected, so finite, `K = p^nℤ_p`; `G ⧸ K → U(n)` injective from compact | true | none |
| 3.2 Proposition 1.5.12 | preimage of image of `U₃NU₃`; `ℕ → Circle` | `U₃N = NU₃` gives `U₃NU₃N = U₃NU₃`; coordinates `i < k` trivial | true | none |
| 3.3 finite trapping, Proposition 1.5.13 | compact `G`; `φ 1` | subgroups in the preimage of an NSS neighbourhood lie in `K`; `φ 1 ≥ μ(U ∩ U⁻¹)` | true | none |
| 3.4 Gleason–Yamabe (headline) | `A ⋊ ℤ`, `A = ℤ → ZMod 2`; item 2 | shift-invariant `K ⊆ {x 0 = 0}` is trivial; `K ⊓ N` normal in `G'`, finitely many conjugates | true | none |
| 3.4 inverse limit (headline clause) | `A ⋊ ℤ` without the hypothesis; almost connected `G` | only `K = A` has Lie quotient, map to ℤ not injective; cosets `g_K K` compact, directed, nonempty intersection | true; hypothesis needed | none |
| 4.1 Hilbert's fifth problem (headline) | `n = 0`; chart `x ↦ x³`; step 4 | discrete, Lie; `(a^(1/3) + b^(1/3))³` not smooth; `σgσh(σ(gh))⁻¹ ∈ K_m` constant on connected `V × V` | true | none |
| 4.2 transitive actions (headline) | `n = 0`; `ℤ_p × ℝ`; discrete ℝ | point, `G` trivial; not faithful; Lie of dimension 0, orbit map not open | true; orbit map in Mathlib | C01 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.1, 0.3, 1.1, 2.2 | LocallyCompactAbelianGroups §0.4 | yes (this head) | yes: predicate, subgroups, products, open subgroups, extensions, Lie ⇒ NSS | — |
| 1.3, 2.3 | LocallyCompactAbelianGroups §§0.4, 2.5 | yes | yes: (1) ⇔ (5), identity component `ℝ^m × 𝕋^n` | — |
| 0.1 | LieGroups §§2.2, 6.2 (the roadmap RepresentationTheory/LieGroups) | yes (main) | yes: closed subgroups; smooth quotient | pin also has the quotient theorem (C01) |
| 0.2 | LieGroups §0.3 (the roadmap RepresentationTheory/LieGroups) | yes | yes: bijection Lie algebra ↔ one-parameter subgroups | — |
| 1.3 | LieGroups §§0.3, 0.4 (the roadmap RepresentationTheory/LieGroups) | yes | yes: the bijection; `lieExp` on `GL_n(ℝ)` is the matrix exponential | — |
| 4.1 | LieGroups §§0.3, 3.1, 6.2 (the roadmap RepresentationTheory/LieGroups) | yes | yes: Lie map of a continuous homomorphism; quotient | — |

- Downstream use: Gleason–Yamabe, 6 clauses: locally compact T2 group → Mathlib classes; `U ∈ 𝓝 1` → Mathlib; open `G'` → `Subgroup`, `IsOpen`; compact normal `K ≤ G'` → `Subgroup.Normal`, `IsCompact`; `K ⊆ U` → coercion; `G' ⧸ K` Lie → §0.1.
- Downstream use: NSS ⇔ Lie, 3 clauses: locally compact T2 group → Mathlib; NSS → `TauCeti.HasNoSmallSubgroups`; Lie → §0.1.
- Downstream use: Hilbert's fifth problem, 3 clauses: topological group → Mathlib; locally Euclidean → `ChartedSpace (EuclideanSpace ℝ (Fin n))`; Lie of dimension `n` → existential atlas over `Fin n`, stated in the Lean file.
- Source locators: the 15 sampled sections against Tao's preliminary version; 22 numbered statements read at their place this round (Definitions 1.3.8, 1.5.1, 1.5.10; Theorems 1.1.13, 1.1.17, 1.3.4, 1.3.9, 1.3.16, 1.4.14, 1.5.5, 1.5.7, 1.6.1, 1.6.2, 2.6.1; Propositions 1.5.12–1.5.14, 1.6.5; Exercises 1.1.6, 1.5.13, 1.6.5; Example 1.5.11), all supporting the statements as written; the rest stand as checked on the previous head, their text unchanged.
- Library declarations opened at the pin: 38 (24 Tau Ceti names and 9 Mathlib names of the supplier contracts, all present in the files named, and the five further ones of C01).
- Cross-roadmap citations resolved: 13, all found, on main and at this head.
- Build: elaboration of `Suggested.lean` gives 17 `sorry` warnings and no error. One-tactic probe (`rfl`, `simp`, `infer_instance`, `trivial`) closes none of the 17 theorems. Elaborated types of the 22 declarations compared with the README: the four definitions drop only `[IsTopologicalGroup G]`, which their bodies do not use; no theorem lost a hypothesis.
- Dependency check: `depcheck: 49 roadmaps, 171 edges, 0 problem(s)`. No change outside the six folders of the pull request.
- Pull request text: the title and the paragraph on this roadmap agree with the head (new roadmap, the three Tau Ceti results cited, not restated).

Overlap check: read LocallyCompactAbelianGroups (main and this head), RepresentationTheory/LieGroups, LatticesInLieGroups and AmenableGroups; `HasNoSmallSubgroups` and the commutative case are owned by LocallyCompactAbelianGroups §§0.4, 2.5 and cited here; one-parameter subgroups and the closed-subgroup theorem of Lie groups by RepresentationTheory/LieGroups §§0.3, 2.2 and cited here; nothing else shared. A search of every open head and of main finds no other roadmap stating Gleason metrics, subgroup trapping, the Gleason–Yamabe theorem or Hilbert's fifth problem.

Source independence: 20 passages compared with 1 source (the statements read this round and the routes of §§2.1, 2.2, 3.2 and 4.1 against the source's proofs), none shared beyond formulas and standard terms; largest share Tao14, all but five of the locators; contents compared with Tao14: independent (the layer order is forced by the *Needs:* lines 2.1 → 1.1, 2.2 → 2.1, 2.3 → 2.2 and 1.3, 3.2 → 3.1 and 2.3, 3.4 → 3.2 and 3.3, 4.1 → 3.4; Layer 1 takes another route than the source's Section 1.3).

Research link: the Gleason–Yamabe theorem of Layer 3 is the input of Breuillard–Green–Tao's structure theorem for approximate groups and of Gromov's polynomial-growth theorem; Layer 4 gives the solved cases of the Hilbert–Smith conjecture (Montgomery–Zippin). Rests on the source (Tao14, preface and Sections 1.10, 2.7), not on the README.

Scope: mainstream mathematics — Gleason (Ann. of Math. 56, 1952), Montgomery–Zippin (Ann. of Math. 56, 1952), Yamabe (Ann. of Math. 58, 1953), presented in Tao, Hilbert's Fifth Problem and Related Topics (AMS, 2014); venues read from the book's title page and bibliography; no cited author is the pull request's author.

## Not verifiable

- The published book's chapter and section numbers (`Ch. k`, `§k.j`): only the preliminary version was read; they are checked through its contents and the correspondence the References state.
- Gleason (1950, 1952), Kuranishi (1950), Montgomery–Zippin (1952, 1955) and Yamabe (1953) were not read; they carry no locator and are cited for attribution.

## Source issues

- none

## For the human reviewers

- none
