# Review of CohomologyOfGroupSchemesAndCurrentAlgebras (pull request #3783 at 05de91a)

**Verdict:** accepted

**Summary.** Accepted: no finding. The two findings of the previous review (Garland–Lepowsky claimed for every `J`; the false sentence on finite-dimensionality of `L_J(μ)`) are repaired, and every statement I recomputed holds, including the corrected sign of the boundary formula in 4.4. The Garland–Lepowsky theorem was read this round in the paper itself (Theorems 8.5 and 8.6) and agrees with 4.4. There are three small corrections and one format note, none blocking, and one question on a Jantzen locator. The human reviewers have to decide on the sources that could not be read and on the Tau Ceti declarations that exist only past the pinned revision.

## C01 — `trivialComodule` in `Suggested.lean` is the pinned `TauCeti.ComoduleCat.trivial`

The file defines the trivial comodule again, and the supplier contracts name only `TauCeti.Comodule.trivial` and `TauCeti.ComoduleCat.of`, so a reader takes it for an object the library lacks. The pinned Tau Ceti has `TauCeti.ComoduleCat.trivial R C` in `Algebra/Coalgebra/Comodule/Trivial`, with the same body; in a scratch copy of the file, `trivialComodule R A = TauCeti.ComoduleCat.trivial R A` closes by `rfl`. Using the library's name in `rationalCohomology` and in the jet-group statement, and naming it in "From Tau Ceti (pinned revision)", removes the duplicate.

## C02 — The Summary's sentence on jet groups lacks the hypothesis `G ≠ 1` that 5.2 has

The Summary says, for `G` connected semisimple, "Each jet group `J_N G` … has nonzero higher cohomology for `N ≥ 2`". For the trivial group `J_N G = 1` and all higher cohomology vanishes; 5.2 states the result "for `G ≠ 1` connected semisimple", and the description says "nontrivial groups". Adding "for `G ≠ 1`" to the Summary makes it the statement of 5.2.

## C03 — Several cited results still carry no theorem or section number

A reader cannot check hypotheses against these sources without one. Unnumbered, as in the previous review: Hochschild 1961 (2.5, 3.3, 3.4, References); Hochschild and Serre 1953 (the product theorem of 3.1); Cline, Parshall and Scott 1977 and Takeuchi 1979 (2.2); Kumar 1984 (4.4, step 3). The numbered citations of the same README (Takeuchi 1972, Garland–Lepowsky, Kostant, Kac, Jantzen) are the model.

## N01 — The last sentence of Layer 1's Examples draws a conclusion that does not follow

"Over `𝔽_p` the same group has `H²(𝔾_a, 𝔽_p) ≠ 0` (Jantzen I.4.27), so nothing in Layer 1 sees the characteristic": the first clause shows the answer depends on the characteristic. What is meant, I take it, is that Layer 1's statements hold in every characteristic while the values differ; would you say that instead?

## Questions for the author

- 1.3 and the References cite Jantzen I.4.17 for "directed colimits of coefficients". In the 1985 preprint of Part I (the text ReductiveGroups 1.1 cites, and the only one I could read), §4.17 is the base-change statement with the universal coefficient sequence over a Dedekind ring, and no paragraph of chapter 4 states that cohomology commutes with directed colimits of coefficients; the other seven Jantzen locators agree with the preprint. Is I.4.17 of the 1987 book the direct-limit lemma? I could not read the book to check.

## Verified sound

Previous review (at e3e2e24), remark by remark:

- R01 (Garland–Lepowsky for every `J`): repaired. Summary: "a subset `J` of the simple roots whose Cartan submatrix `A_J` is of finite type"; Scope: "for every `J` with `A_J` of finite type"; the affine-Levi Check is gone.
- R02 (`L_J(μ)` finite-dimensional "exactly when"): repaired. "finite-dimensional when `A_J` is of finite type".
- C01 (description): repaired, "for every parabolic with Levi factor of finite type". C02 (pinned revision): repaired, Convention 10 and "later than its pinned revision" in the Summary and Conventions 2–3. C04 (ALS.F.5 base change): repaired, "homology commutes with the exact functor `− ⊗_ℚ k`". C05 (hypercohomology statement): repaired, the statement is removed and the docstring says why. C03: not repaired (C03 above). N01, N02: repaired (`HasExt` is a binder; the sentence is mended).

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| 1.1 presentation | non-injective transitions; finite-dimensional `M` | coefficients lift to some `Aᵢ`; finitely many axioms hold at a later `j` | sound |
| 1.2 functoriality | `k ⊗ O(G)`, trivial coefficients | `d(1⊗a) = 1⊗a − Δa + a⊗1`, `d⁰ = 0`: `H¹` = primitives; `k[x] → k[x,y]`: `kx ⊆ kx ⊕ ky` | sound |
| 1.3 colimit | `A = k[x₁, …]`; constant system | `⊕ kxᵢ`, not `∏`; identity | sound |
| 1.5 hypercohomology | trivial group; one-row `D`; `G ⋊ T` | `E₂^{a,b} = 0` for `a ≠ 0`; `H^{b₀+m} = H^m(G, H^{b₀})`; `O = H ⊗ R[Λ]` flat | sound |
| 2.1 quotients | `N = G`, `N = 1`; `μ_p ⊆ μ_{p²}`; `k[x₁, …]/(x₂, …)` | `B = k`, `A`; `k[t^p]`, rank `p`; `B = k[x₂, …]`, `A = B[x₁]` | sound |
| 2.3 Shapiro | `C = k`; `q = id` | `Ind M = M ⊗ A`, `Hⁿ = 0` for `n > 0`; identity | sound |
| 2.4 invariants to quotient | `N = G`; `N = 1` | `M^G` over `k`; `M` over `A` | sound |
| 2.5 five-term | Frobenius `α_p → 𝔾_a → 𝔾_a` | `y^{p^i} ↦ x^{p^{i+1}}`; kernel of restriction `span{x^{p^i}, i ≥ 1}` = image; onto `kx` | sound |
| 2.6 semidirect | `K = 1`; `𝔾_m ⋉ 𝔾_a`, weight `m`; `Q = 𝔾_a` | `0`; `k` iff `m = 0`; `x ≠ 0` so linear reductivity needed | sound |
| 3.1 supplements | `𝔟 = kh ⋉ ke`; `𝔯 = 𝔤` | `d(e^*)(h,e) = −2`, `d(h^*) = 0`: `H¹ = k`, `H² = 0`; `H^*(𝔤,𝔤) = k` | sound |
| 3.3 unipotent | `𝔾_a`; `U₃`; `𝔽_p[t]`; infinite-dimensional `V` | `k, k, 0`; Betti `1,2,2,1`; `t^{p−1}dt` not exact; `C^n(𝔤, V ⊗ O) = V ⊗ C^n(𝔤, O)` | sound |
| 3.4 connected | `B ⊆ SL₂`; `μ₂ ⋉ 𝔾_a`; `U = 1` | `e^*` weight `−2`, invariants `0`; `0` vs `kx`; `0` | sound |
| 4.1 currents | perfect `𝔤` | `[t𝔤[t], t𝔤[t]] = t²𝔤[t]`; weight pieces of `Λⁿ` finite-dimensional | sound |
| 4.2 cochains | `𝔤 = k`; finite-dimensional graded `M`; continuity | `⊕ k(t^m)^*` vs `∏ k`; graded = truncated cochains; uniform `N` from finitely many basis elements below degree `N` | sound |
| 4.3 low weights | `𝔰𝔩₂` weight 3; `𝔰𝔩₃` | dims `3, 9, 1`, `H² = 5`; `28 − 8 = 20` | sound |
| 4.4 boundary formula | `p = 1, 2`, left module | `∂∂(x₁∧x₂⊗v) = x₂x₁v − x₁x₂v + [x₁,x₂]v = 0`; with sign `(−1)^{i+j}` it is `−2[x₁,x₂]v` | sound |
| 4.4 Garland–Lepowsky | `A = (2)`, `λ = nω`; `λ = −ω`; `J = I`; dominance of `w·λ` | `H₁` weight `−n−2 = s·nω`; `1·λ = s·λ`, `H₁ = 0`; `L(λ)`; `⟨λ+ρ, w⁻¹α_j^∨⟩ − 1 ≥ 0` | sound |
| 4.4 grading by `Q/Q_J` | fixed coset | non-`J` coordinates fixed, so weights lie in `λ − γ₀ − Q_{J,+}` | sound |
| 4.5 Garland, `𝔰𝔩₂` | `n = 1, 2`; general `n` | `s₀·0 = α − δ`; `s₀s₁·0 = −3α₀ − α₁ = 2α − 3δ`; `Φ_w = {kδ − α, k ≤ n}`, sum `n(n+1)/2·δ − nα` | sound |
| 4.5 Kumar scalar | `ξ = μ − wδ`; `𝔰𝔩₂` | `h^∨w − (ρ,μ) − ½|μ|² = h^∨w − ½c(μ)`; `2w − m(m+2)/4`: `0` at `(2,1), (4,3)`, `2` on `C²_2`, `6` on `C³_3` | sound |
| 5.1 jets | `L⁺𝔾_a` | `a_m ↦ λ^m a_m`, weight `+m` | sound |
| 5.2 jet cohomology | `N = 2, 3`, `SL₂`; `G = 1` | `d = 3, 6`; `tr(ad z|𝔫) = (N−1)tr(ad z) = 0`; Fishel–Grojnowski–Teleman: weights `0,3` and `0,4,5`; `G = 1`: all zero | sound; C02 |
| 5.3 arc group | `ω` in `J₂ → J₃`; `L⁺𝔾_m` | `dc = 3κ([x,y],z)`; no weight-3 generator at `N = 3`; `⊕_{m≥1} k` | sound |
| 5.4 kernels | `K = K₂` | `H¹(K₂) = (t²𝔤 ⊕ t³𝔤)^*`, invariants `0 = H²(J₂SL₂)` | sound |
| 5.5 low weights | `SL₂`, `M = L(4)`, `𝔰𝔩₂` | `Hom(𝔰𝔩₂, L(4)) = 0`; `Hom(L(4), L(4)) = k`; `Hom(L(4), 𝔰𝔩₂) = 0` | sound |
| Lean unipotent comparison | `U = 𝔾_a`, `M = k`; one tactic | `k, k, 0` both sides; not closed | true |
| Lean `Hⁿ(L[t]) ≅ Hⁿ(L)` | `L = 0`; `𝔰𝔩₂`; one tactic | both `k` in degree 0; cochains `∏_w`, weight `w > 0` acyclic; not closed | true |
| Lean `finrank = 2n + 1` | `n = 0, 1, 2`; one tactic | `1, 3, 5`; one nonzero weight per degree; not closed | true |
| Lean jet `SL₂` | `N = 1`, `N = 2`; one tactic | `N = 1`: all zero, so `2 ≤ N` needed; `N = 2`: degree 3; not closed | true |
| Lean `trivialComodule` | against `TauCeti.ComoduleCat.trivial` | equal by `rfl` | C01 |

- Source locators checked against a text: 13. Garland–Lepowsky 1976, Theorems 8.5 and 8.6 (GDZ scan, its text lines 1378–1404: `S` of finite type, quasisimple `X` of dominant integral highest weight, `H_j(𝔲⁻, X) ≅ ⊕ M(w(μ+ρ) − ρ)` over `w ∈ W_S¹` of length `j`, inequivalent summands, weight space `Λ^j(𝔲⁻)_{−⟨Φ_w⟩} ⊗ X_{wμ}`); its introduction (lines 146–152) for Garland's case `𝔞 ⊗ ℂ[x, x⁻¹]` with trivial coefficients. Takeuchi 1972, Theorems 3.1 and 4.3 (GDZ scan, lines 45–52, 391–396). Jantzen, 1985 preprint of Part I: 2.11, 3.9, 4.2, 4.9, 4.16, 4.27, 6.6(3) agree; 4.17 differs (question above). Fishel–Grojnowski–Teleman, Theorem A (arXiv v1, lines 179–181) and its attribution of `H^•(𝔤[z], 𝔤; ℂ) = ℂ` to Garland–Lepowsky (line 292).
- Library declarations opened at the pin: 27, among them `TauCeti.ComoduleCat.trivial` and `Comodule.trivial` (`Algebra/Coalgebra/Comodule/Trivial`), the `Abelian` instance under `[Module.Flat R C]` (`Comodule/Abelian`), `fixedSubcomodule`, `Hom.fixedMap`, `cofree`, `Hom.cofreeEquiv`, `induced`, `inducedEquiv`, `ComoduleCat.corestrict`, `IsLinearlyReductive`, `GrpObj.Action.coordinateHopfAlgebra` (over a commutative ring), `coordinateAlgEquiv`, `coordinateInl`, `smoothUnipotentCommHopfAlgProperty`, `exists_isCompl_of_isKilling`, `instHasTrivialRadicalSl`, `exists_finiteType_injective_range_contains`, `WeilRestriction`; Mathlib `LieAlgebra.ExtendScalars.instBaseLieAlgebra`, `HasExt` (a `Prop`), `Functor.mapExtAddHom`, `DerivedCategory.Plus`. Absent at the pin, as the README says: `jetHopfAlgebra`, `positiveLoop…`, `relativeCochains`, `isZero_cohomology_succ`, `faithfullyFlat_of_forall_finiteType`, continuous cochains above degree two, any Kac–Moody algebra.
- Cross-roadmap citations resolved on main: ReductiveGroups 1.1, 2, 3 (Takeuchi 1972 and Milne Theorem 3.31 as cited there), 5, 5P, 6A; SpectralSequencesAndConvergencePartII 1.5, 2.2–2.5, 3.1–3.3; ALS.F.5, ALS.4.5; AffineLieAlgebras A1.1–A1.2; FormalConnectionsOpers F3.1, F4.3; KacMoody 0.1, 0.2, 1.1–1.5, 2.1–2.3 (its `A_1^(1)` Check lists `s₁s₀`, the inverse of `s₀s₁` here), 3.1–3.4, 4.4; MotivesAndAlgebraicCycles 6.3; RationalHomotopyModels 4.2; CohomologyOfGroups 6.2. At open heads: JetSchemesAndArcSpaces Layer 5, ElementarySubgroupsOfChevalleyGroups Layer 4; TwoKacMoodyAlgebras cites 4.1 here as a consumer.
- Dependency check: `depcheck: 50 roadmaps, 245 edges, 0 problem(s)`; no UPWARD or CYCLE line. Every supplier is on main.
- Elaboration of `Suggested.lean`: four warnings, all `sorry`; no error. The automatic checks all passed. Elaborated types of the 16 declarations compared with the README: `[Module.Flat R A]` is absent from `trivialComodule`, `tangentLieAlgebra` and `differentiatedModule`, whose types and bodies do not need it; every theorem keeps its hypotheses.
- One-tactic probe (`rfl`, `simp`, `infer_instance`, `simp_all`, `aesop`): none of the four sorried theorems closes. `nonempty_lieCohomology_currentAlgebra_sl₂_iso` is proved from the general statement and says so.
- No change outside the folder; no machine path or pull-request number in the files. The description agrees with the head sentence by sentence.
- Downstream use: `H^*(L⁺G, k) = k`, `G` connected semisimple, characteristic 0 (5.4; from the Summary), 7 clauses: field → Mathlib; semisimple, linearly reductive → ReductiveGroups 6, 6A; `L⁺G`, `K_N` → FormalConnectionsOpers F3.1 and Tau Ceti later than the pin; rational cohomology → ReductiveGroups 1.1; colimit → 1.3; jet cohomology → 2.6, 3.3, 5.1; vanishing of invariants → 4.5. Not statable at the pin (no positive-loop Hopf algebra), as the docstring says.
- Downstream use: Garland–Lepowsky (4.4; from the Summary), 7 clauses: `𝔤(A)` on `H_k` → KacMoody 1.1; `𝔤_J`, `𝔲_J⁻` → 4.4 with KacMoody 0.1, 1.1; `A_J` of finite type → 4.4; `ᴶW` → KacMoody 2.3, inverted; `L(λ)`, `L_J(μ)` → KacMoody 3.1–3.2; chain complex and homology → 4.4; positive forms → 4.4 step 2. Not statable at the pin (no Kac–Moody algebra).
- Downstream use: Hochschild–Serre (2.5; from the Summary), 5 clauses: normal Hopf ideal → Tau Ceti `HopfIdeal.IsNormal`; `G/N` → 2.1; `G/N`-module `H^q(N, M)` → 2.4; injectives → ReductiveGroups 1.1, 2.2; spectral sequence → SpectralSequencesAndConvergencePartII 3.1–3.3.

Overlap check: read KacMoody, ReductiveGroups, AffineLieAlgebras and JetSchemesAndArcSpaces; the constant-jet splitting and unipotence of truncation kernels are shared with JetSchemesAndArcSpaces, which owns the general case while this roadmap keeps the case of an affine group over a field of characteristic zero, each naming the other; Kostant's theorem is owned by ArithmeticLocallySymmetricSpaces ALS.4.5 and not restated; the Takeuchi correspondence in finite type is ReductiveGroups Layer 3's and is extended here, not restated; nothing else shared.

Source independence: 8 passages compared with 4 sources (Garland–Lepowsky 1976, Takeuchi 1972, Jantzen's 1985 preprint, Fishel–Grojnowski–Teleman), none shared beyond formulas and statements of under a dozen words; largest share Jantzen, 10 of about 35 locators; contents compared with the preprint of Part I (chapters on schemes, group schemes, induction, cohomology, quotients, factor groups, distributions, finite groups, Frobenius kernels, reduction mod `p`): independent, no run of layers matches its chapters. The 1987 book itself could not be read.

Research link: Layer 4 is the theorem of Garland and Lepowsky (1976, Theorems 8.5–8.6) by Kostant's Laplacian in Kumar's form (1984, 2002), with Garland's 1975 case for `t𝔤[t]`; Layer 5 borders the strong Macdonald theorem of Fishel, Grojnowski and Teleman (2008, Theorem A), which the Scope excludes. Rests on the README's References and on the two texts, which I read.

## Not verifiable

- Jantzen 1987 (the book cited): only the 1985 preprint of Part I was read; I.4.17 differs there.
- Hochschild 1961 (2.5, 3.3, 3.4) and Hochschild and Serre 1953 (3.1): no legal copy reached.
- Garland 1975, Theorem 3.2 (4.5): not read; Garland–Lepowsky's introduction confirms the content, not the number.
- Kumar 2002, §§3.2 and 3.4; Kumar 1984; Kostant 1961, Theorem 5.14 (4.4): paywalled or not found.
- Cline, Parshall and Scott 1977 and Takeuchi 1979 (2.2); Milne 2017, Theorem 3.31 (2.1); Kac 1990, Theorem 11.7 (4.4, not re-read this round): paywalled.
- The declarations under "From Tau Ceti (later than the pinned revision)": only the pinned revision is available.

## Source issues

- none

## For the human reviewers

- Not tested: Jantzen 1987 has the largest share of locators (10 of about 35); only its 1985 preprint (MPIM archive) was read, and wording and arrangement were compared with that.
- Licence and access: Hochschild 1961, Hochschild–Serre 1953, Garland 1975, Kumar 1984 and 2002, Kostant 1961 could not be read; their locators are unchecked. Garland–Lepowsky 1976 and Takeuchi 1972 are open GDZ scans.
- The README's contracts list about 40 Tau Ceti declarations "later than the pinned revision" (comodule cohomology, relative and continuous Chevalley–Eilenberg cochains, jet and positive-loop Hopf algebras); they are absent at the pin and could not be checked.
- 5.1 states the splitting `J_N G = G ⋉ (K₁/K_N)` and the unipotence of `K₁/K_N` over a field of characteristic zero; the open JetSchemesAndArcSpaces roadmap (Layer 5) states them over every base. Each README names the other; whether both should stand is yours to decide.
