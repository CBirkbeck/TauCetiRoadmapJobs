# Review of CohomologyOfGroupSchemesAndCurrentAlgebras (pull request #3783 at e3e2e24)

**Verdict:** needs changes

**Summary.** Needs changes, for two findings, both in the Garland–Lepowsky material. The Summary and the Scope claim the theorem for every subset `J`, while 4.4 states and proves it only for `A_J` of finite type and declares the other parabolics outside the roadmap. One sentence of 4.4 on when `L_J(μ)` is finite-dimensional is false. The five findings of the previous review are repaired, and every other statement I recomputed holds. There are five small corrections and two format notes. The human reviewers have to decide on the sources that could not be read and on the Tau Ceti declarations that exist only past the pinned revision.

## R01 (P2) — The Summary and the Scope claim Garland–Lepowsky for every `J`, but 4.4 states it only for `A_J` of finite type

A reader of the Summary takes away a theorem that no layer states, and the Scope claims ownership of a case that 4.4 excludes in so many words.

- The Summary's headline (lines 30–36) takes "the standard parabolic of any subset `J` of the simple roots".
- The Scope (lines 1110–1112) owns the theorem "for every `J` and every dominant integral `λ`".
- The theorem of 4.4 (lines 763–765) is "for every `J ⊆ I` with `A_J` of finite type", and lines 773–774 add that parabolics whose Levi is of affine or indefinite type "are outside this roadmap".
- The last Check of 4.4 (lines 844–848, "A Levi of affine type") still tests the excluded case and says that "no finite-dimensionality of the Levi is used", against lines 773–774.

The smallest change: add "with `A_J` of finite type" to the Summary headline and to the Scope item, and either remove the affine-Levi Check or reword it as a remark that this case is not claimed. If the general case is wanted instead, 4.4 needs the theorem stated for every `J` with a source that proves it; the two cited (Garland–Lepowsky 1976, Kumar 2002 §3.2) are said by 4.4 itself to cover finite-type Levis only.

## R02 (P2) — "`L_J(μ)` is finite-dimensional exactly when `A_J` is of finite type" is false for weights that vanish on the coroots of `J`

The sentence is in the definitions of 4.4 (lines 755–757). Take `A_J = A_1^(1)` and `μ = 0`, or any `μ` with `μ(h_j) = 0` for all `j ∈ J`: then `f_j v_μ = 0` for every `j ∈ J` and `L_J(μ)` is one-dimensional, although `A_J` is not of finite type. This is the summand of `w = 1`, `λ = 0`, namely `H₀(𝔲_J⁻, k) = k`. The affine-Levi Check of the same section has the correct form ("infinite-dimensional as soon as their level is nonzero").

The smallest change: "finite-dimensional when `A_J` is of finite type", which is all the theorem uses; or "every `L_J(μ)` is finite-dimensional exactly when `A_J` is of finite type".

## C01 — The description still announces Garland–Lepowsky "for every parabolic of every symmetrizable Kac–Moody algebra"

The prose paragraph of the description says this; the head states the theorem for parabolics with Levi of finite type (4.4, lines 763–765), and the description's own opening summary says "with finite-type Levi factors". The right text is "for every parabolic with Levi factor of finite type of every symmetrizable Kac–Moody algebra".

## C02 — The Summary and Conventions 2–3 say Tau Ceti has declarations that the pinned revision lacks

The Summary says the linearly reductive vanishing is "already implemented in Tau Ceti" (lines 57–59) and that the Chevalley–Eilenberg complex is "implemented in Tau Ceti with its relative subcomplex" (lines 61–62). Conventions 2 and 3 say "In Tau Ceti this is `TauCeti.Comodule.Cohomology.cochainComplex`" and name `relativeCochains`. At the pinned revision none of these exists: I searched it for `isZero_cohomology_succ`, `relativeCochains`, `jetHopfAlgebra` and a `LoopGroup` directory and found nothing, and the README's own contracts list them under "later than the pinned revision". A reader who trusts the Summary looks for them at the pin and finds nothing. Saying "in Tau Ceti later than the pinned revision (supplier contracts)" at those places would make the text agree with itself.

## C03 — Several cited results still carry no theorem or section number

A reader cannot check hypotheses against these sources without one. Still unnumbered: Hochschild 1961 (2.5, 3.3, 3.4, References); Hochschild and Serre 1953 (3.1); Cline, Parshall and Scott 1977 and Takeuchi 1979 (2.2); Kumar 1984 (4.4, step 3). The numbers added since the last review (Takeuchi 1972, Garland–Lepowsky, Kostant, Kac, Jantzen, Milne Theorem 3.31) are the model.

## C04 — ArithmeticLocallySymmetricSpaces ALS.F.5 is cited for base change of complexes of infinite-dimensional Lie algebras, which it does not state

Step 5 of 4.4 (lines 804–807) and the semisimple reduction of 4.5 (lines 865–866) cite "ALS.F.5's base change" for `𝔲_J⁻` and `t𝔤[t]`. ALS.F.5 proves `C^•(𝔤, V) ⊗_E E′ ≅ C^•(𝔤 ⊗_E E′, V ⊗_E E′)` "for finite-dimensional `𝔤`" and for cochains only. What is used here is weight by weight on finite-dimensional chain complexes, where it is exactness of `− ⊗_ℚ k`. Either say that (no supplier is needed), or add the weightwise base change as an item of 3.1.

## C05 — The hypercohomology statement in `Suggested.lean` holds in every abelian category and for every object in place of the trivial comodule

`nonempty_rationalHypercohomology_addEquiv_of_isZero_homology` says that a complex `D` with cohomology only in degree `b₀` has `Hom(R, D[b₀ + m]) ≅ Extᵐ(R, H^{b₀}(D))`. This follows from `D ≅ H^{b₀}(D)[−b₀]` in the derived category and uses nothing about comodules, invariants, flatness or the bounded-below hypothesis; so as an acceptance test for 1.5 it asks an implementer for none of 1.5's constructions. It did not close with one tactic (`simp`, `rfl`, `infer_instance`, `aesop`), so it is not padding in the strict sense. Would you mark it in its docstring as a consistency check of the two models (`Ext` and derived-category `Hom`), or state instead the normalization of 1.5 for the Hochschild complex once that carrier is at the pin?

## N01 — `Suggested.lean` fixes `HasDerivedCategory.standard` as a local instance and `HasExt.standard` inside the body of `rationalCohomology`

A user with another `HasDerivedCategory` or `HasExt` instance in scope cannot apply the statements directly. Taking `[HasDerivedCategory.{w} (TauCeti.ComoduleCat R A)]` and `[HasExt.{w} …]` as instance binders would state them for every choice.

## N02 — The "Stated below" paragraph of the module docstring has a broken sentence

Lines 35–37 of `Suggested.lean` read "the isomorphism for a finite-dimensional Lie algebra `L` … in characteristic zero, the isomorphism `Hⁿ(L[t], k) ≅ Hⁿ(L, k)`": the first "the isomorphism" is left over.

## Verified sound

Previous review (at 6de8c95), finding by finding:

- R01 (sorry-valued definitions): repaired. `rationalCohomology`, `rationalHypercohomology` and `lieCohomology` now have real bodies (`Ext` in `TauCeti.ComoduleCat`, `ShiftedHom` in the derived category, `Ext` over `UniversalEnvelopingAlgebra`).
- R02 (two owners of the jet-group splitting): repaired differently. The Scope now leaves "jet group schemes over arbitrary bases" to JetSchemesAndArcSpaces Layer 5 and keeps "the case of an affine group over a field of characteristic zero"; JetSchemesAndArcSpaces at its head says the same of this roadmap's 5.1. Reported to the human reviewers.
- R03 (simple versus absolutely simple): repaired. "for absolutely simple `𝔤`" in the Summary, in 5.5, and the Check of 4.3 with the `𝔰𝔩₂(ℂ)` over `ℝ` control.
- R04 (reductive Levi in 3.4): repaired. 3.4 now derives the last isomorphism from "`L`-invariants are exact on rational `L`-modules" and 3.1's semidirect-product identification, which has no semisimplicity hypothesis.
- R05 (characteristic-zero values in Layer 1 Checks): repaired. "in characteristic zero, and `span{x^{p^i}}` … in characteristic `p`".
- C01, C02, C03, C04, C05, C07, C08: repaired. C06: partly (C03 above). N01, N02, N04, N05: repaired; N03: the `letI` are now in definition bodies.

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| 1.2 functoriality | `k[x] → k[x,y]`, char 0 and `p` | primitives `kx ⊆ kx ⊕ ky`; char `p`: `Δ(x^p) = x^p⊗1 + 1⊗x^p`, `span{x^{p^i}}` | sound |
| 1.3 colimit | `A = k[x₁,…]`; constant system | primitives of union = union of primitives, `⊕ kxᵢ` not `∏`; constant: identity | sound |
| 1.4 additive characters | `𝔾_a`, `𝔾_m`, `α_p ⊆ 𝔾_a` | `H¹(𝔾_m) = 0`, `O ≠ k`; top quotient of a unipotent group embeds in `𝔾_a` | sound |
| 1.5 hypercohomology | trivial group; `𝔾_a/ℚ`, `D = ℚ[0]`; one-row `D` | `E₂^{a,b} = 0` for `a ≠ 0`; `x` of weight 1; `D ≅ H^{b₀}[−b₀]` gives `Ext^m` | sound; C05 |
| 2.5 Hochschild–Serre | Frobenius `α_p → 𝔾_a → 𝔾_a`; `𝔾_m ⋉ 𝔾_a` | `y^{p^i} ↦ x^{p^{i+1}}`, restriction `x ↦ x` onto `H¹(α_p) = kx`; invariants of `kx` are 0 | sound |
| 2.6 semidirect | `K = 1`; `𝔾_m ⋉ 𝔾_a`, weight `m`; `Q = 𝔾_a` | `0`; `k` iff `m = 0`; `H¹(𝔾_a) ∋ x ≠ 0` | sound |
| 3.1 supplements | `𝔟 = kh ⋉ ke`; `𝔰𝔩₂` | `d(e^*)(h,e) = −2`, `H¹ = k`, `H² = 0`; `(Λ^*(ke)^*)^h = k`; `k ⊕ k[−3]` | sound |
| 3.2 comparison map | `𝔾_a`, `𝔾_m` | `Φ[1⊗x] = (∂ ↦ ∂x = 1)`; `0 → k` not surjective | sound |
| 3.3 unipotent | `𝔾_a`; `U₃`; `𝔽_p[t]` | `H^{≥2} = 0`; Betti `1,2,2,1`; `t^{p−1}dt` not exact | sound |
| 3.4 connected | `B ⊆ SL₂`; `μ₂ ⋉ 𝔾_a`; `U = 1` | `e^*` of weight `−2`, invariants 0; `(kx)^{μ₂} = 0` vs `kx`; `0` | sound |
| 4.1 currents | perfect `𝔤` | `[t𝔤[t], t𝔤[t]] = t²𝔤[t]`; weight pieces of `Λⁿ` finite-dimensional | sound |
| 4.2 cochain models | `𝔤 = k`; finite-dimensional `M` | `⊕ k(t^m)^*` vs `∏ k`; truncated at `N` ⇒ input weight `< nN`, so graded | sound |
| 4.3 low weights | `𝔰𝔩₂` weight 3; `𝔰𝔩₃`; `𝔰𝔩₂(ℂ)/ℝ` | dims `3, 9, 1`, `H² = 5`; `28 − 8 = 20`; `End = ℂ`, dim 2 | sound |
| 4.4 Garland–Lepowsky | `A = (2)`, `λ = nω`; `λ = −ω`; `J = I`; `A_J` affine, `μ = 0` | `H₁` weight `−n−2 = s·nω`; `1·λ = s·λ = −ω`, `H₁ = 0`; `L(λ)`; `dim L_J(0) = 1` | theorem sound; R01, R02 |
| 4.4 cohomological form | degree 1 of `t𝔤[t]` | highest weight of `(t𝔤)^*` is `θ − δ = s₀·0`, no dual | sound |
| 4.5 Garland, `𝔰𝔩₂` | `n = 1, 2`; scalars | `s₀s₁·0 = −3α₀ − α₁ = 2α − 3δ`; `2w − m(m+2)/4`: `0` at `(m,w) = (2,1), (4,3)`; `2` on `C²_2`; `6` on `C³_3` | sound |
| 4.5 Kumar scalar | `ξ = μ − wδ` | `½(|ρ̂|² − |ρ̂+ξ|²) = h^∨w − (ρ,μ) − ½|μ|² = h^∨w − ½c(μ)` | sound |
| 5.1 jets | `L⁺𝔾_a` | `a_m ↦ λ^m a_m` under `f ↦ f(λ·−)`, weight `+m` | sound |
| 5.2 jet cohomology | `N = 2`, `SL₂`; FGT Theorem A, `n = 2` | `d = 3`; `tr(ad z|𝔫) = (N−1)tr(ad z) = 0`; FGT: generators of degree 3, weights `0, 3` | sound |
| 5.3 arc group | `ω` in `J₂ → J₃`; `L⁺𝔾_m` | `dc = κ(z,[x,y]) − κ(y,[x,z]) + κ(x,[y,z]) = 3κ([x,y],z)`; `⊕_{m≥1} k` | sound |
| 5.4 arc-group theorem | `K = K₂` | `H¹(K₂) = (t²𝔤 ⊕ t³𝔤)^*` (`[L,L] = t⁴𝔤⟦t⟧`), nontrivial action | sound |
| 5.5 low weights | `SL₂`, `M = L(4)`, `𝔰𝔩₂` | `Hom(𝔰𝔩₂, L(4)) = 0`; `(L(4) ⊗ L(4))^G = k`; `Hom(L(4), 𝔰𝔩₂) = 0` | sound |
| Lean hypercohomology | `b₀ < a`; one tactic | both sides `0`; `simp` leaves goals | true; C05 |
| Lean unipotent comparison | `U = 𝔾_a`, `M = k`; one tactic | `k, k, 0` both sides; `simp` leaves goals | true |
| Lean `Hⁿ(L[t]) ≅ Hⁿ(L)` | `L = 0`; `𝔰𝔩₂`; one tactic | `k[X] ⊗ 0 = 0`; full cochains `∏_w`, only weight 0 survives; five tactics fail | true |
| Lean `finrank = 2n + 1` | `n = 0, 1, 2` | `1`, `3`, `5`; `∏_w` has one nonzero factor | true |
| Lean jet `SL₂` | `N = 1`, `N = 2` | `N = 1`: `SL₂`, all zero, so `2 ≤ N` needed; `N = 2`: degree 3 | true |

- Source locators checked against a text: 4. Takeuchi 1972 Theorems 3.1 and 4.3 (through saracco2023 lines 712–715 and skryabin2025 line 17); Kac Theorem 11.7 (through kac2023 lines 214–215 and kmp2007 lines 3528–3531); Fishel–Grojnowski–Teleman Theorem A (fgt2008 lines 179–181), which also attributes `H^•(𝔤[z], 𝔤; ℂ) = ℂ` to Garland–Lepowsky (line 292).
- Library declarations opened at the pin: 30 names of "From Tau Ceti (pinned revision)" found, among them `smoothUnipotentCommHopfAlgProperty` (`Algebra/AlgebraicGroup/Unipotent/Basic`: smooth and geometric points unipotent), `instHasTrivialRadicalSl`, `coordinateInl`, `exists_isCompl_of_isKilling`; `jetHopfAlgebra`, `relativeCochains`, `isZero_cohomology_succ` and `LoopGroup` absent, as the README says.
- Cross-roadmap citations resolved on main: ReductiveGroups 1.1, 3 (Takeuchi 1972 Theorems 3.1 and 4.3, Milne Theorem 3.31), 5, 5P, 6A; SpectralSequencesAndConvergencePartII 1.5, 2.2(i)–(v), 2.3–2.5, 3.1–3.3; ALS.F.5, ALS.4.5; AffineLieAlgebras A1.1–A1.2; FormalConnectionsOpers F3.1, F4.3; KacMoody Conventions, 0.1, 1.1, 1.4, 2.2, 2.3 (its `A_1^(1)` Check lists `s₁s₀`, the inverse of `s₀s₁` here), 3.2–3.4; MotivesAndAlgebraicCycles 6.3; RationalHomotopyModels 4.2; CohomologyOfGroups 6.2. At open heads: JetSchemesAndArcSpaces Layer 5, ElementarySubgroupsOfChevalleyGroups Layer 4.
- Dependency check: `depcheck: 50 roadmaps, 245 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean`: five warnings, all `sorry`; no error. `#check @name` for the 18 declarations: `[Module.Flat R A]` is absent from `trivialComodule`, `tangentLieAlgebra` and `differentiatedModule`, whose types and bodies do not need it; every theorem keeps its hypotheses.
- One-tactic probe: none of the five sorried theorems closes. `nonempty_lieCohomology_currentAlgebra_sl₂_iso` is proved from the general statement and says so.
- No change outside the folder; no machine path or pull-request number in the files.
- Downstream use: `H^*(L⁺G, k) = k`, `G` connected semisimple, characteristic 0 (5.4), 7 clauses: field → Mathlib; semisimple, linearly reductive → ReductiveGroups 6, 6A; `L⁺G`, `K_N` → FormalConnectionsOpers F3.1 and Tau Ceti later than the pin; rational cohomology → ReductiveGroups 1.1; colimit → 1.3; jet cohomology → 2.6, 3.3, 5.1; vanishing of invariants → 4.5.
- Downstream use: Garland–Lepowsky (4.4), 7 clauses: `𝔤(A)` on `H_k` → KacMoody 1.1; `𝔤_J`, `𝔲_J⁻` → 4.4 with KacMoody 0.1, 1.1; `A_J` finite type → 4.4 (R01); `ᴶW` → KacMoody 2.3, inverted; `L(λ)`, `L_J(μ)` → KacMoody 3.1–3.2; chain complex and homology → 4.4; positive forms → 4.4 step 2.
- Downstream use: Hochschild–Serre (2.5), 5 clauses: normal Hopf ideal → Tau Ceti `HopfIdeal.IsNormal`; `G/N` → 2.1; `G/N`-module `H^q(N, M)` → 2.4; injectives → ReductiveGroups 1.1, 2.2; spectral sequence → SpectralSequencesAndConvergencePartII 3.1–3.3.

Overlap check: read KacMoody, ReductiveGroups, AffineLieAlgebras and JetSchemesAndArcSpaces; the constant-jet splitting and unipotence of truncation kernels are shared with JetSchemesAndArcSpaces, which owns the general case while this roadmap keeps the case of an affine group over a field of characteristic zero, each naming the other; Kostant's theorem is owned by ArithmeticLocallySymmetricSpaces ALS.4.5 and not restated; nothing else shared.

Source independence: 5 passages compared with 5 sources (saracco2023, skryabin2025, kac2023, kmp2007, fgt2008), none shared beyond statements of under a dozen words; largest share Jantzen 1987, 10 of about 35 locators; contents not compared with Jantzen, whose text and contents page could not be read. The layers (functoriality and colimits, normal subgroups, Lie comparison, currents, jets) follow their `*Needs:*` lines (1.3 → 2.6 → 3.3 → 4.5 → 5.4).

Research link: Layer 4 is the theorem of Garland and Lepowsky (1976) in Kumar's form (1984, 2002) with Garland's 1975 case for `t𝔤[t]`; Layer 5 borders the strong Macdonald theorem of Fishel, Grojnowski and Teleman (2008, Theorem A), which the Scope excludes. Rests on the README's References and on the Fishel–Grojnowski–Teleman text, which I read.

## Not verifiable

- Jantzen 1987, I.2.11, I.3.9, I.4.2(1), I.4.9, I.4.16, I.4.17, I.4.27, I.6.6(3) (1.3, 1.5, 2.5, 2.6): no legal copy found.
- Hochschild 1961 (2.5, 3.3, 3.4): the journal's page gave no downloadable text.
- Garland 1975, Theorem 3.2 (4.5): the publisher refused the download.
- Garland and Lepowsky 1976, Theorems 8.5 and 8.6; Kumar 2002, §§3.2 and 3.4; Kumar 1984; Kostant 1961, Theorem 5.14 (4.4): paywalled or not found.
- Hochschild and Serre 1953 (3.1); Cline, Parshall and Scott 1977 and Takeuchi 1979 (2.2); Milne 2017, Theorem 3.31 (2.1): paywalled. Takeuchi 1972 and Kac 1990 were checked only through the open restatements the References name.
- The declarations under "From Tau Ceti (later than the pinned revision)": only the pinned revision is available.

Automatic checks set aside as false positives: the report of TeX syntax in the boundary formula of 4.4, which stands inside a code span that runs over two lines.

## Source issues

- none

## For the human reviewers

- Not tested: Jantzen 1987 has the largest share of locators (10 of about 35) and could not be read; neither wording nor arrangement was compared with it.
- Licence and access: Hochschild 1961, Garland 1975, Garland–Lepowsky 1976, Kumar 1984 and 2002, Kostant 1961 could not be read; their locators are unchecked.
- The README's contracts list about 40 Tau Ceti declarations "later than the pinned revision" (comodule cohomology, relative and continuous Chevalley–Eilenberg cochains, jet and positive-loop Hopf algebras); they are absent at the pin and could not be checked.
- 5.1 states the splitting `J_N G = G ⋉ (K₁/K_N)` and the unipotence of `K₁/K_N` over a field of characteristic zero; the open JetSchemesAndArcSpaces roadmap (5.1–5.2) proves them over every base. Each README names the other; whether both should stand is yours to decide.
