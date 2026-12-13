# Review of ProetaleCohomologyOfPAdicCurvesAndTowers (pull request #5289 at c804fa7)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 382 changed lines since `c62fffa`. Checked: the repair of the previous finding (the section `s` of the Conventions now extends the Teichmüller section of `K`, which makes `θ ⊗ ι_HK` balanced over `F` and `G_K` act; recomputed on the earlier counterexample), the new route of §4.6 with its two new supplier citations, the four Layer 0 theorems of `Suggested.lean` restated on Tau Ceti's carriers (elaborated, compared with the pinned definitions), and all 115 source locators that replace line numbers of a text extraction, each against the source. No finding. One small correction (the `G_K`-equivariance clause of the Conventions asks more than the uses over `F` need, and cannot be met for some `C`) and one format note on untouched text; neither blocks. Nothing is left for a human to decide.

## C01 — The Conventions require a `G_K`-equivariant section also for tensor products over `F`, where the first condition already suffices, and such a section does not exist for every `C`

The Conventions (line 26) say "Where `G_K` acts on a tensor product over `C̆` or `F`, `s` is moreover `G_K`-equivariant", and prove existence when `C` is the completion of `K̄` or `k_C` is algebraic over `𝔽_p`. A reader of §4.8, which takes any closed subfield `K ⊂ C` and asserts `G_K`-equivariance of `ι_st`, is left with a hypothesis that can be empty.

Over `F` nothing beyond `s|_k = s_K` is needed: `g(W(s)[x]) = [g(s_K(x))] = [s_K(x)]` for `x ∈ k`, because `s_K(x)` is built from the elements `τ(x^{1/p^n})` of `K`; so `G_K` acts `F`-linearly on `B_st^+` and on `B_st^+ ⊗̂_F M`. Over `C̆` equivariance is needed, and it can fail to exist: take `K = ℚ_p`, `L` the completion of `ℚ_p(T)` for the Gauss norm and `C` the completion of `L̄`. An equivariant `s` gives `y = s(t)`, `t` the residue of `T`, fixed by `G_L ⊂ G_K`; then every `(y^{1/p^n})^♯` lies in `C^{G_L} = L` (Ax–Sen–Tate) and has residue `t^{1/p^n}`, which is not in `k_L = 𝔽_p(t)` for `n ≥ 1`.

The smallest change: restrict the clause to tensor products over `C̆`, say that over `F` the condition `s|_k = s_K` already makes `G_K` act, and say that an equivariant `s` exists when `k_C` is algebraic over `k` (the two cases the sentence already proves) and need not exist otherwise.

## N01 — Untouched text: the supplier contracts give line numbers of library files after declaration names

Twenty-eight places in `## Exact supplier contracts` (lines 937–957) write a line number of a Mathlib or Tau Ceti file after a declaration's name. They drift: at the pin `TauCeti.glTitsSystem` is at line 190 of its file, not 195; `TauCeti.glTitsSystemSimpleRep` at 243, not 248; `TauCeti.compositionMultiplicity` at 143, not 144. The name and the file are enough. For a separate pull request.

## Previous findings

- R01 (the section `s` must extend the section determined by `K`) — repaired: "When a complete discretely valued closed subfield `K ⊂ C` with perfect residue field `k` is given, `s` restricts on `k` to the section `s_K(x) = (τ(x^{1/p^n}) mod p)_n`", with existence, uniqueness for `C` the completion of `K̄`, and the earlier counterexample as a witness. Recomputed below. A residual point of wording is C01.
- C01 (§4.6, two steps not cited) — partly repaired: §4.6 and its *Needs:* line now cite AbelianSchemesAndArithmeticModuli §A6.8 and InverseGaloisAndArithmeticFundamentalGroups §IG.0.T1; the identification of crystalline `H¹` of a curve with that of its Jacobian is not repaired: deferred (D01).
- C02 (`Suggested.lean` defined carriers the pinned Tau Ceti has) — repaired: the six local definitions are gone, the four theorems are stated on `TauCeti.TitsSystem.generalizedSteinberg` and `TauCeti.hyperplaneCocycles`, and §§0.3 and 0.5 name the declarations on *In Tau Ceti:* lines.
- N01 (source locators by extraction line) — repaired: no source locator of the README gives a line number; each of the 115 replaced locators was checked (below).

## Deferred findings

- D01 — stands

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| Conventions: `θ ∘ W(s)` restricted to `F` is the inclusion when `s|_k = s_K` | `x ∈ k`, Teichmüller `[x]` | `θ([s_K(x)]) = lim τ(x^{1/p^n})^{p^n} = τ(x)`; inclusion gives `τ(x)` | true | none |
| Conventions: existence of `s` extending `s_K` | transcendence basis of `k_C/k`; separable algebraic step | lifts of nonzero polynomials have nonzero residue, so are units of `O_{C^♭}`; `O_{C^♭}` perfect and henselian | true | none |
| Conventions: uniqueness and equivariance for `C` the completion of `K̄` | `x ∈ k̄`, `g ∈ G_K` | simple root of the lifted minimal polynomial with given residue is unique; `g ∘ s_K ∘ ḡ^{−1} = s_K` on `k` since `g` fixes `τ(x) ∈ K` | true | none |
| Conventions: witness `T ↦ s_K(T)ε` | `k` perfection of `𝔽_p(T)`, `K = F` | `θ(W(s)[T^{1/p}]) = ζ_p τ(T^{1/p})` against `τ(T^{1/p})` | witness correct | none |
| Conventions: equivariance clause | `K = ℚ_p`, `C` completion of the closure of `ℚ_p(T)^` ; tensor over `F` | no equivariant `s` (residue `t^{1/p} ∉ 𝔽_p(t)`); over `F`, `g[s_K(x)] = [s_K(x)]` without it | clause too wide | C01 |
| §4.6 route: equal traces give similar `End⁰(J_s)`-modules | semisimple `B/ℚ`, modules over `ℚ_ℓ` and `W[1/p]` | characteristic polynomials in `ℤ[T]` equal (§RD.7.23), traces `ℚ`-linear; over a common field finite modules of `B ⊗ Ω` are determined by traces in characteristic `0` | true | none |
| §4.6 against CDN-CURVES Théorème 8.12 and its proof | `K/ℚ_p` finite, `C = ℂ_p` | source: same hypotheses; proof splits by weights and uses similarity as `End(J_s)`-representations (CDN-CURVES lines 4542–4561) | supported | none |
| `generalizedSteinberg_isIrreducible` | `d = 0`; `d = 1`, `J = {s}`, `J = ∅` | `d = 0`: `A` trivial, irreducible; `J = {s}`: `A`; `J = ∅`: `LC(ℙ¹(K), A)/A` | consistent with §0.4(a) | none |
| `nonempty_equiv_generalizedSteinberg_iff` | `d = 1` | `A` finite-dimensional, `Sp_∅(A)` infinite-dimensional; both directions hold | true in the instance | none |
| `exists_compositionSeries_generalizedSteinberg_multiplicity_eq_one` | `d = 0`, `d = 1` | lengths `1 = 2⁰`, `2 = 2¹`; `P_∅ = B`, so the carrier is `LC(G/B, A)` | consistent | none |
| `nonempty_equiv_hyperplaneCocycles` | `r = 0`; `d = r = 1`; `r > d` | `r = 0`: `J` all reflections, `ℤ` both sides; `d = r = 1`: `J = ∅`, `LC(ℙ¹)/ℤ` against `f = φ(H₁) − φ(H₀)`; `r > d`: Steinberg against `0`, excluded by `hr` | true in the instances; bound needed | none |
| Lean `J` of `Sp_r` against README `{1, …, d−r}` | index shift `k = i − 1` | `{k : k + r < d} = {0, …, d−r−1}`, that is `s_1, …, s_{d−r}` | agree | none |
| §0.3 against CDN-STEIN §5.2.1 | `Sp_r`, `r > d` | source: `Sp_r = Sp_{{1,…,d−r}}`, `0` for `r > d` (CDN-STEIN lines 1916–1917) | agree | none |
| §0.5 against CDN-STEIN §5.4.1 | cocycle identity, degenerate distributions | source: same identity and vanishing, `Sp_r(ℤ) ≃ LC_c(𝓗^{r+1}, ℤ)`, kernel of the strict surjection (lines 2046–2061) | agree | none |
| §2.4 against CDN-CURVES §0.3.1, Lemme 5.4, Corollaire 5.5 | definition of `Symb_ℓ` | source: sequences with `Div(f_n) ∈ ℓ^n Div`, `f_{n+1}/f_n` an `ℓ^n`-th power, modulo `(h_n^{ℓ^n})`; isomorphism with `H¹_ét(Y, ℤ_ℓ(1))` | agree | none |
| §4.8 against CDN-CURVES §7.1.5, p. 96 | `Ĵ`, `V_p(J)` | source: `x_n = p·x_{n+1}`, `x_n → 0` as `n → −∞`, sequence `0 → V_p(J) → Ĵ → C ⊗_K Lie(J) → 0` | agree; printed page 96 | none |
| §7.1 against STR08 Theorem 4.4 | action on `(o/ϖ^m)^×` | source: `det(g) Nrd(b)^{−1} χ(τ)^{−1}`; `H⁰` sum of `(ω∘det) ⊗ (ω∘Nrd)^{−1} ⊗ (ω∘rec)`, arithmetic Frobenius to a uniformizer | agree | none |
| §7.4 against CDN20 §2.1, Corollaire 2.1, footnote 10; CDN23 §0.3.1 | slope hypothesis | source: supercuspidal means `WD(M)` irreducible of slope `1/2`; footnote 10 gives the unitary central character | agree | none |
| §7.7 against CDN23 §2.3, Remarque 2.15(ii) | `Π_M(V)`, existence of `V` | source: the three duals; Nakajima through `X_n = M^ϖ_n/Γ`, `X₀` of genus `≥ 2` | agree | none |
| §6.10 Check against THO24, introduction | splitting outside the banal case | source: splitting over a finite field of banal characteristic, not in general (THO24 lines 145–146) | agree | none |
| §5.2, §5.5 locators (CDN-STEIN §§1.3, 3.1.1, 3.2.1, 3.2.3, 3.3.1, 3.3.3, Proposition 6.1) | each old extraction line | each falls in the section or statement now cited | agree | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions | PadicPeriodRings §5.7 | yes, at this head | yes: `θ`, `θ_0`, sections, `W(s)`, unramified constants | the relative existence over `k` is argued in the Conventions |
| §§1.2, 1.4, 3.2 *Needs:* | PadicPeriodRings §§5.5–5.7 | yes | yes | — |
| §§1.3, 3.3 *Needs:* | PadicPeriodRings §§7.4–7.5 | yes | yes: eigenspaces of `B_cris^+` over any `C` | — |
| §1.4 *Needs:* | AInfCohomology §AI.0:period-comparison.1 | yes, on `main` | yes: `A_cris → B_dR^+` over every `C` | — |
| §5.3 *Needs:* | CohomologyComparisonsPartII §4.6 | yes, at this head | yes: formal semistable schemes, bounded comparison | — |
| §4.6 *Needs:* | PadicDifferentialEquationsAndRigidCohomology §§RD.7.7, RD.7.23 | yes | yes: §RD.7.23 over `𝔽_q`, endomorphisms over a finite extension covered; `k_C = 𝔽̄_p` here | — |
| §4.6 *Needs:* | PadicDifferentialEquationsAndRigidCohomology §RD.4.38 | yes | yes: rigid–crystalline comparison, smooth proper | unchanged citation |
| §4.6 *Needs:* | AbelianSchemesAndArithmeticModuli §A6.8 | yes, on `main` | yes: `End⁰(A)` finite-dimensional semisimple over `ℚ` | new |
| §4.6 *Needs:* | InverseGaloisAndArithmeticFundamentalGroups §IG.0.T1 | yes, on `main` | yes: `H¹(C_k̄, ℤ/ℓⁿ) ≅ Hom(J_C[ℓⁿ], ℤ/ℓⁿ)` with orientations, rational form; `ℓ ≠ p` | new supplier, earlier in the merge order |
| Layer 4 Dependencies; supplier contracts | the same sections | yes | as above | — |
| Conventions | EndoscopicTransferAndUnitaryTraceComparison §12.7 | yes, on `main` | yes: commuting actions; the diagonal central element does not move the height | prose citation, unchanged |
| §0.1 | ReductiveGroupsPartII RG2.2 | yes, Layer RG2.2 (buildings and group action) | yes: the Bruhat–Tits tree as the rank-one building, apartments and the action | unchanged; section changed in a locator only |
| §0.3 | LocallyAnalyticDistributions §0.0 | yes | yes: locally convex spaces, Banach and Fréchet carriers, completed tensors | unchanged |
| §0.3 | SmoothRepresentationsOfLocalGroups SR.0 | yes, Layer SR.0 | yes: smooth representations of a locally profinite group | unchanged |
| §0.4 | SmoothRepresentationsOfLocalGroups SR.3.4 | yes | yes: the split Iwahori block, with Casselman's irreducibility criterion | unchanged |
| §0.4 | LocallyAnalyticDistributions §0.0 | yes | yes: Banach completions and their topologies | unchanged |
| §1.1 | ClassicalAdicEtaleCohomology §1.3 | yes | yes: the étale–pro-étale comparison along `ν` | unchanged |
| §1.1 | AdicEtaleGeometry A1 | yes, Layer A1 (its §A1.12 is the pro-étale site) | yes: the site and coherence for quasi-compact quasi-separated `X` | unchanged |
| §1.1 | EnhancedDerivedSheaves E2 | yes, Layer E2 | yes: repleteness and derived inverse limits | unchanged |
| §1.2 | LocallyAnalyticDistributions §0.0 | yes | yes: completed tensors, Hausdorff and non-Hausdorff quotients | unchanged |
| §1.2 | PadicPeriodRings §§3.1–3.3, 5.1, 5.5–5.7 | yes, all seven | yes: `B_dR^+` with topology and `t`, `B_cris^+`, `B_st^+`, their topologies, general `C` | unchanged |
| §1.3 | PadicPeriodRings §§3.1–3.3, 5.1, 5.5–5.7, 7.1, 7.4–7.5 | yes | yes: also fixed fields, the fundamental exact sequence, eigenspaces `φ=p^r` over any `C` | unchanged |
| §1.3 | CrystallineCohomology §CR.4.7 | yes; the named unit *Slope decomposition on the existing isocrystal carrier* is in it | yes: slope decomposition over perfect `k` | unchanged |
| §1.3 | VectorBundlesAndIsocrystals Layer 5 | yes; the unit *Dimensions of standard Banach–Colmez spaces* is in it | yes: dimension and height of the standard spaces | unchanged |
| §1.4 | PadicPeriodRings §§3.1–3.3, 5.1, 5.5–5.7 | yes | yes, as for §1.2 | unchanged |
| §1.4 | AInfCohomology §AI.0:period-comparison.1 | yes | yes: `A_crys → B_dR^+` and the `B_crys` maps, with the argument for general `C` | unchanged |
| §1.4 | CohomologyComparisons §4.5 | yes, under the quoted title | yes: finite exponential, cocycle property, `N_norm` | unchanged |
| §2.1 | AdicSpacesPartIII F0 | yes, Layer F0 | yes: formal schemes and their generic-fibre vocabulary | unchanged |
| §2.1 | ClassicalAdicEtaleCohomology §4.6 | yes | yes: semistable formal schemes and Kummer symbols | unchanged |
| §2.3 | TropicalAndBerkovichArithmetic §§2.16–2.17 | yes, both | yes: locally finite triangulations with nodes; triangulated curves and semistable formal models | unchanged |
| §2.3 | AdicSpacesPartIII §R3.7 | yes | yes: proper GAGA | unchanged |
| §2.4 | ClassicalAdicEtaleCohomology §1.4 | yes | yes: `μ_n` twists and the Kummer sequence | unchanged |
| §2.4 | JacobianChallenge Layer D | yes | yes: the Picard functor and scheme, `Pic⁰` of a proper curve | unchanged |
| §3.2 | PadicPeriodRings §§3.1–3.3, 5.1, 5.5–5.7 | yes | yes, as for §1.2 | unchanged |
| §3.2 | PadicDifferentialEquationsAndRigidCohomology §§RD.4.10, RD.4.18, RD.4.38 | yes, all three | yes: rigid cohomology with finiteness, its Frobenius, the rigid–crystalline comparison | unchanged |
| §3.2 | CrystallineCohomology §§CR.5.1, CR.4.7 | yes | yes: log differentials and the Cartier isomorphism; slope decomposition | unchanged |
| §3.3 | PadicPeriodRings §§3.1–3.3, 5.1, 5.5–5.7, 7.5 | yes | yes, as for §1.3 | unchanged |
| §3.5 | AdicSpacesPartIII §R3.4 | yes | yes: quasi-Stein spaces and acyclicity of coherent sheaves | unchanged |
| §4.3 | LocallyAnalyticDistributions §0.CR.6.6 | yes | yes: Stein curves and curve towers, strictness of the limits | unchanged |
| §4.3 | CohomologyComparisons §§4.5, 4.9a | yes, both | yes: uniformizer change; the analytic Hyodo–Kato realization | unchanged |
| §4.3 | CstConjectureForDaggerVarieties §1.5 | yes, on `main` and at this head | yes: the Stein and affinoid diagram | unchanged |
| §4.8 | JacobianChallenge Layer D | yes | yes: the Jacobian scheme | unchanged |
| §4.8 | FiniteFlatGroupsAndIntegralPadicHodgeTheory §§R07.2.25–R07.2.26 | yes, both, at this head | yes: the universal cover `G̃` and its rigidity along nilpotent thickenings | unchanged |
| §4.9 | AbelianSchemesAndArithmeticModuli §§A4.2, A4.CR.7.2 | yes, both | yes: the universal vector extension `E(A)`; crystalline Dieudonné theory | unchanged |
| §4.9 | PadicPeriodRings §§3.1–3.3, 5.1, 5.5–5.6 | yes | yes | unchanged |
| §4.9 | FiniteFlatGroupsAndIntegralPadicHodgeTheory §§R07.2.20, R07.2.28 | yes, both | yes: the covariant Dieudonné module; `Hom` into `B_cris^+`-points over `f`-semiperfect rings | unchanged |
| §5.1 | AdicSpacesPartIV §§F1.7, F1.8 | yes, both | yes: dagger spaces; the dagger–rigid comparison for partially proper and Stein spaces | unchanged |
| §5.1 | ClassicalAdicEtaleCohomology §4.6 | yes | yes: semistable formal schemes | unchanged |
| §5.3 | CohomologyComparisonsPartII §§4.1, 4.4, 4.5 | yes, at this head | yes: Tate lattices, all weights with bounded error, syntomic-étale objects | unchanged (§4.6 has its own row) |
| §5.3 | ClassicalAdicEtaleCohomology §4.6 | yes | yes | unchanged |
| §5.3 | EnhancedDerivedSheaves E2 | yes | yes: derived limits over the Stein covering | unchanged |
| §5.3 | LocallyAnalyticDistributions §0.2 | yes | yes: strict sequences of Fréchet spaces | unchanged |
| §5.4 | LocallyAnalyticDistributions §0.0 | yes | yes | unchanged |
| §5.4 | PadicPeriodRings §§3.1–3.3, 5.1, 5.5–5.6 | yes | yes | unchanged |
| §5.4 | PadicHodgeTheory §0.6 | yes, on `main` | yes: Breuil's `B̂_st^+` with `φ`, `N`, `ι` | unchanged |
| §5.4 | CrystallineCohomology §§CR.5.3, CR.5.4 | yes, both | yes: the log crystalline site; log crystalline cohomology | unchanged |
| §5.5 | CohomologyComparisonsPartII §§4.1–4.5 | yes, all five | yes | unchanged |
| §5.5 | AdicSpacesPartIV §§F1.8–F1.9 | yes, both | yes: dagger–rigid comparison; the overconvergent de Rham complex | unchanged |
| §5.5 | AdicSpacesPartIII §R3.4 | yes | yes | unchanged |
| §5.5 | LocallyAnalyticDistributions §§0.0, 0.2 | yes | yes | unchanged |
| §5.5 | CohomologyComparisons §4.9a | yes | yes; used by the Check only, as the line says | unchanged |
| §5.5 | CstConjectureForDaggerVarieties §1.5 | yes | yes; used by the Check only | unchanged |
| §6.2 | ClassicalAdicEtaleCohomology §1.4 | yes | yes: Kummer sequence and twists | unchanged |
| §6.3 | PadicDifferentialEquationsAndRigidCohomology §§RD.4.29, RD.4.34 | yes, both | yes: Gysin for smooth liftable pairs; rigid cohomology of affine space | unchanged |
| §6.7 | AInfCohomology Layer AI.0:integral, §§AI.1.2, AI.3.1, AI.3.2, AI.6.2 | yes, all five; the unit on the intrinsic Breuil–Kisin twist is in the layer | yes: `A_inf{1}`, `Lη`, integral period sheaves, `AΩ`, semistable `AΩ` | unchanged |
| §6.7 | PrismaticCohomologyPartIII §§6.3, 6.25 | yes, both | yes: étale comparison for perfectoid rings; the `φ=1` variant without inverting `p` or `d` | unchanged |
| §6.7 | ClassicalAdicEtaleCohomology §1.3 | yes | yes | unchanged |
| §6.10 | EndoscopicTransferAndUnitaryTraceComparison §12.12 | yes | yes: the equivariant `RΓ_c` complex and its conventions | unchanged |
| §6.10 | ClassicalAdicEtaleCohomology Layer 8, §9.1 | yes, both | yes: lower shriek and compactifications; overconvergent proper supports for partially proper spaces | unchanged |
| §6.10 | SmoothRepresentationsOfLocalGroups SR.0d, SR.2 | yes, both layers | yes: the derived smooth category; smooth and parabolic induction | unchanged |
| §6.10 | ReductiveGroupsPartII RG2.2 | yes | yes: the building of `PGL_d` | unchanged |
| §7.1 | EndoscopicTransferAndUnitaryTraceComparison §§12.2, 12.3, 12.4, 12.7, 12.11 | yes, all five | yes: tower data, the Lubin–Tate and Drinfeld towers, commuting actions and Weil descent, infinite-level duality | unchanged |
| §7.2 | StableReduction Layer 7 | yes | yes: semistable reduction of curves | unchanged |
| §7.2 | AdicSpacesPartIII §R3.7 | yes | yes | unchanged |
| §7.2 | HilbertModularVarietiesAndShimuraCurves §R18.5.3 | yes | yes: the standard Drinfeld formal model of `Ω` | unchanged |
| §7.2 | TropicalAndBerkovichArithmetic §§2.16, 2.17 | yes | yes | unchanged |
| §7.2 | EndoscopicTransferAndUnitaryTraceComparison §§12.14, 12.19 | yes, both | yes: the central quotient; arithmetic descent in rank two | unchanged |
| §7.4 | EndoscopicTransferAndUnitaryTraceComparison §§12.14, 12.20 | yes, both | yes: central quotient and sectors; supercuspidal cohomology in Dat's conventions | unchanged |
| §7.4 | ClassicalAdicEtaleCohomology §§9.6, 9.7 | yes, both | yes: duality at every valuation rank; proper pairings and traces | unchanged |
| §7.4 | PadicHodgeTheory §5.3 | yes | yes: `D_pst` and Fontaine's recipe | unchanged |
| §7.4 | PadicLocalLanglandsForGL2Qp §6.9 | yes, at this head | yes: de Rham cohomology of the Drinfeld tower (Dospinescu–Le Bras) | unchanged |
| §7.4 | GL2AutomorphicRepresentationsAndTransfer R16.3 | yes, Layer R16.3 | yes: local parameters, supercuspidal ones included | unchanged |
| §7.5 | LocallyAnalyticDistributions §0.0 | yes | yes | unchanged |
| §7.7 | ClassicalAdicEtaleCohomology §§4.1, 4.6, 4.7 | yes, all three | yes: formal étale sites and specialization, semistable symbols, Bloch–Kato–Hyodo filtrations | unchanged |
| §7.7 | CrystallineCohomology §CR.5.1 | yes | yes: log Cartier isomorphism | unchanged |
| §7.7 | ModpRepresentationsOfGL2OverLocalFields §§0.3–0.5, 0.7 | yes, all four, at this head | yes: finite presentation, exact-sequence calculus, coherence for amalgams, five-term criterion | unchanged |
| §7.8 | ModpRepresentationsOfGL2OverLocalFields §§2.4, 2.6 | yes, both | yes: admissible finitely presented representations for `F ≠ ℚ_p`; induced approximation of a lattice | unchanged |
| §7.8 | AdicSpacesPartIII §R3.7 | yes | yes | unchanged |

- Source locators checked against the text: 115 replaced locators (CDN-CURVES, CDN-STEIN, CDN20, CDN23, CDN-DUKE, CN-I, GK05, GK05-RT, GK14, STR08, THO24), each old extraction line mapped to its section, statement, footnote or printed page; all agree. Twelve statements read in full at their locators (table).
- Library declarations opened at the pin: `TauCeti.TitsSystem.steinbergRelations`, `steinbergRelations_le_comap`, `generalizedSteinberg` (`TauCeti/RepresentationTheory/Smooth/GeneralizedSteinberg.lean`), `TauCeti.locallyConstantRep`, `TauCeti.Hyperplane`, `TauCeti.hyperplaneCocycles`, `hyperplaneCocycles_eq_bot`, `nonempty_equiv_hyperplaneCocycles_zero`, `TauCeti.glTitsSystem`, `glTitsSystemSimpleRep`, `TauCeti.compositionMultiplicity`. Neither §0.4(a) nor the case `0 < r ≤ d` of §0.5 is proved there.
- Elaboration of `Suggested.lean`: `sorry` warnings only, at lines 73, 87, 102 and 125. Elaborated types compared with §§0.4–0.5: every binder is explicit in each signature, none lost. One-tactic probe decided by reading: each theorem needs Casselman, Grosse-Klönne or Schneider–Stuhler; none is padding.
- Record against the merge base: 8 layers, none removed, retitled or added; one heading added (the new supplier subsection); six Lean definitions removed, all realised by the Tau Ceti declarations the README now names.
- Dependency check: `depcheck: 36 roadmaps, 172 edges, 0 problem(s)`; no UPWARD or CYCLE line. The automatic checks all pass.
- Overlaps: #5417 also changes this roadmap and merges cleanly; no cited id is dropped or defined only by an open revision; this pull request drops none. The shared new id AlgebraicModuliForArithmeticGeometry §7.10.3 is not cited by this folder.
- Title and description against this head: the note on this roadmap states the section extending the Teichmüller section, the two new citations of §4.6 with the new supplier, the restatement of the four theorems on Tau Ceti's carriers and the replaced locators; all agree with the folder.
- Downstream use: not rerun (a review of a change). The four Lean headlines keep their README statements; clause providers: `Sp_J` → `TauCeti.TitsSystem.generalizedSteinberg`; `P_J` → `TauCeti.TitsSystem.standardParabolic`; multiplicity → `TauCeti.compositionMultiplicity`; cocycles → `TauCeti.hyperplaneCocycles`.

Overlap check: read PadicLocalLanglandsForGL2QpPartII, CstConjectureForDaggerVarieties, PadicHodgeTheory; nothing shared. The carriers of §§0.3 and 0.5 are Tau Ceti's and are named, not restated; no other roadmap declares the four theorem names.

Source independence: changed passages only; 9 passages compared with 6 sources (Conventions, §§0.3, 0.5, 2.4, 4.6, 4.8, 7.1, 7.4, 7.7 with CDN-CURVES, CDN-STEIN, STR08, CDN20, CDN23, THO24), none shared; largest share CDN-CURVES; contents not compared, since no layer is added, removed or reordered.

Research link: Layers 3–5 are the fundamental diagrams of Colmez–Dospinescu–Nizioł (CDN-CURVES 2021, CDN-STEIN 2018); Layers 6–7 apply them to Drinfeld half-spaces and the Drinfeld tower (CDN20 2017, CDN23 2022), used by PadicLocalLanglandsForGL2QpPartII and Thorne (THO24). Rests on the README's summary and sources.

## Not verifiable

- SS91, IS01, DS01, NAK84, KM74 and BW00: settled as uncertified and not read; the change alters no statement cited to them.

## Source issues

- **Misprint** in CDN-CURVES at §8.2.5, printed p. 107: the source says the group law of `WD_Y` has the factor `p^{deg g₁}` on `λ₂`; it should be `p^{−deg g₁}`, as the relation `Ng = p^{deg g}gN` stated a few lines later requires; affects nothing.
- **Error** in CDN-STEIN at §5.2.2, printed p. 38: the source says the dual of `Sp_J(Λ)` is the inverse limit of the duals of `LC(X_{n,J}, Λ)`; it should be the limit of the duals of their images in `Sp_J(Λ)`, the former being the dual of `LC(X_J, Λ)`; affects nothing.

## For the human reviewers

- none
