# Review of NonsymmetricTannakaReconstruction (pull request #3786 at 5fa8bf2)

**Verdict:** needs changes

**Summary.** Changes are needed, for two reasons. The `k`-linear and monoidally `k`-linear structure of `FGComoduleCat k H` for a noncommutative `H` is used by §§1.2, 2.2 and 2.6 but is provided by nobody: the pinned Tau Ceti does not have it and TemperleyLieb §8.2 states it for commutative Hopf algebras only. The summary (and one sentence of §2.0) calls the commutative coend of a symmetric fiber functor an affine groupoid without assuming duals, which fails for the monoid example of §2.1. All seven findings of the previous review are repaired. There are two small corrections and three format notes; one question on Bruguières's flatness statement is left for the author, and nothing for a human to decide.

## R01 (P2) — No one provides the `k`-linear structure on `FGComoduleCat k H` for a noncommutative `H`, which §§1.2, 2.2 and 2.6 use

An implementer cannot state the converse half of the reconstruction theorems, nor build the functor of §2.6, with what the roadmap and its suppliers plan. The Conventions make a (monoidal) fiber functor a `k`-linear functor on a `k`-linear abelian category with `MonoidalPreadditive` and `MonoidalLinear k`. §1.2 takes `B ↦ (FGComoduleCat k B, forget)` as the quasi-inverse of `Coend` for every coalgebra `B`, §2.2 does the same for every bialgebra, and §2.6 applies TemperleyLieb §3.1a's TLCat.lift with target `FGComoduleCat k B(E)`, whose binders there are `[Linear R C] [MonoidalPreadditive C] [MonoidalLinear R C]`.

At the pin, with `k` a field and `H` a ring with `Bialgebra k H`, instance search finds `Preadditive (TauCeti.FGComoduleCat k H)` but fails on `Linear k (TauCeti.FGComoduleCat k H)` and on `MonoidalPreadditive (TauCeti.FGComoduleCat k H)` (also for a commutative Hopf algebra). TemperleyLieb §8.2, at the head this roadmap cites, proves the three instances "For a commutative Hopf algebra `H` over a commutative ring `R`", and its forgetful functor is `R`-linear "for the instances above"; only the monoidal structures on the forgetful functor and on corestriction are stated there for every bialgebra. `B(E)` is noncommutative, and so are the bialgebras the roadmap exists for. Layer 0, which "adds what the noncommutative reconstruction needs on top", does not list them.

The smallest repair is one sentence in §0.1: for a coalgebra `B` over `k`, the instance `Linear k` on `FGComoduleCat k B` with `k`-linear forgetful functor and `k`-linear corestriction; for a bialgebra `H`, `MonoidalPreadditive` and `MonoidalLinear k`; with a line in Scope saying that TemperleyLieb §8.2 has the commutative Hopf case and this roadmap the rest.

## R02 (P2) — A commutative coend is an affine groupoid only when objects have duals; the summary and one sentence of §2.0 omit this

The summary (lines 16–18) says that over a commutative base "a symmetric `ω` on a symmetric `C` has commutative coend: an affine groupoid acting on `Spec B`", and §2.0 (lines 491–493) concludes from `L = L_ab` that `ω̃` is an equivalence with "the representations of the affine groupoid `Spec L`". Neither sentence assumes duals.

Take `B = k` and the roadmap's own example of §2.1: `M = {1, 0}`, `C = Vec_M` with the flip and its forgetful functor, which is symmetric. The coend is `k[M]`, commutative, and `Spec k[M]` has as `A`-points the idempotents of `A` under multiplication: a monoid scheme with no inverses (the point `0` is not invertible). The Conventions have it right (a commutative *Hopf* algebroid is a groupoid), and §2.0 proves invertibility only "when every object of `C` has a right dual". Add that clause to both sentences ("and, when every object has a right dual, an affine groupoid …").

## C01 — §7.1 refers to its "third Check" for the failure without duals; it is the fourth

Line 1171 says "Without duals this fails (third Check)". The third Check is `Coend(ω, ω) = Coend(ω)`; the monoid example is the fourth.

## C02 — §7.3 uses the two-functor coend and its Galois property on a non-abelian category, a generality that no section states

§7.3 says that by §7.1, "whose bi-Galois statement uses only the duals of `TL(k, δ)`", `Coend(ω_F, ω_E)` is bi-Galois once nonzero. §7.1 is stated for monoidal fiber functors (exact, faithful, on an abelian `C`), and §2.6 extends only the one-functor coend, its product and its antipode to strong monoidal functors on a rigid category. `TL(k, δ)` is not abelian. Would add to §2.6 or §7.1 one sentence: the two-functor coend, its two coactions, its product, and bijectivity of the two Galois maps are constructed for `k`-linear strong monoidal functors on a monoidal category with right duals, without exactness, and nonvanishing is then a separate hypothesis (as §7.3 already treats it).

## N01 — Several results are still cited by the work alone. Takeuchi 1971 is Theorem 11 (the antipode of the free Hopf algebra on the `m × m` matrix coalgebra is not bijective for `m > 1`); Radford 1985, Ulbrich 1989, Dubois-Violette–Launer, Kassel, Majid, Klimyk–Schmüdgen and Bien–Borel have no theorem or section number, and §§5.2 and 6.2 have no source at all.

## N02 — The third Check of §1.0 points to TannakianCategories §2.1, a roadmap that consumes §§1.0 and 2.0 here; the Check stands without the pointer.

## N03 — Bichon 2003 assumes `k` algebraically closed throughout, while §2.6 and the nonvanishing target of §7.3 (`B(E, F) ≠ 0` when the traces agree) carry no field hypothesis. The statements hold over any field (the universal property is formal, and nonvanishing descends from the algebraic closure since `B(E, F) ⊗ k̄` is the same algebra over `k̄`); a clause saying so would tell the implementer which generality is meant.

## Questions for the author

- §2.0 asks for `L` projective and faithfully flat over `B ⊗_k B` when `k` is perfect, `C` rigid with `End(𝟙) = k` and `B ≠ 0`, citing Bruguières 1994 "as summarized in Zbl 0808.18005". Does Bruguières state this for a noncommutative `L` as a `B ⊗_k B`-module under exactly these hypotheses, and with which theorem number? The paper is behind the publisher's paywall and could not be read; TannakianCategories §2.2 relies on this statement.

## Verified sound

| Statement | Instances tried | Values computed, each side | Result |
| --- | --- | --- | --- |
| 0.1 monoidal forgetful functor | probe at the pin, `H` noncommutative | Monoidal instance to `SemimoduleCat` found; to `ModuleCat` not found (TemperleyLieb §8.2); `Linear k`, `MonoidalPreadditive` not found | cites correct; linear structure unowned (R01) |
| 0.2 left duals | `H₄`, `a = x` | `S(x) = −gx`, `S⁻¹(x) = gx`; `a₂T(a₁)`: `T = S` gives `−2gx`, `T = S⁻¹` gives `0 = ε(x)` | true |
| 1.0 coring reconstruction | `R = k`; `R = M_n(k)`, `ω = − ⊗ kⁿ`; `ω = − ⊗ B` | coalgebra case; `col ⊗_k row = M_n(k) = R`, comodules = right `R`-modules; `B ⊗_k B` | true; Hai Thm 2.1.2 matches |
| 1.2 uniqueness, functoriality | `Fun(G,k)`, `v = ev_g` | induced map `b ↦ v⁻¹(b₁) b₂ v(b₃)` = `f ↦ f(g⁻¹·g)`; inclusion `kg → kg ⊕ kh` | true; quasi-inverse needs R01 |
| 1.4 ind-completion | `k[t]`, char 0 | regular comodule = union of `span{1..tⁿ}`; EGNO Ex. 1.9.4(ii) is the ingredient | true |
| 2.0 bialgebroids | `R = k`; `ω₀ ⊗ B`, `G` nonabelian; `Vec_M`, `B = k` | `∇(h) = S(h₁) ⊗ h₂`; `k[G] ⊗ B ⊗ B`, ab = `k[G_ab] ⊗ B ⊗ B`; `Spec k[M]` = idempotents | true with duals; groupoid sentence false without (R02) |
| 2.0 braided ⇒ commutative over `B` | generic `λ, μ, v, w` | `[(μ⊗λ)J⁻¹ω(c) \| J(v⊗w)]` = `[λ\|v][μ\|w]` = `[μ\|w][λ\|v]` | true |
| 2.0 invertibility from one-sided duals | `α : F → G` monoidal, `X` with right dual | transpose of `α_{X*}`: both composites reduce to zigzags, `= id` | true; DM 1.13 is the rigid symmetric case |
| 2.3 antipode from duals | `O(M₂)`; `k[Γ]` | right dual forces `det` a unit in `k[a,b,c,d]`: none; `S(γ) = γ⁻¹` | true |
| 2.4 bijective antipode | Takeuchi `H(M_m(k)^*)`, `m > 1`; `Fun(G,k)` | antipode not bijective (Thm 11); `S² = id` | true |
| 2.5 tensor endomorphisms | `O_q(SL₂)`, `q² ≠ 1`; `k[G]` | `ab = qba` and commutativity give `ab = 0`; `bc = 0`, `ad = 1`, so `b = c = 0`: `k[a^{±1}]`; `k[G_ab]` | true |
| 2.6 `B(E)` as a coend | `E_q`; `E′`; `E = I_n`; swap `P` | `E_q⁻¹ = [[0,−q],[1,0]]`, `δ = −q − q⁻¹`; relations `ca = q ac`, `ad − q⁻¹cb = 1`, `da − q bc = 1`, `db = q bd`; `PᵗE′P = E_q` | true; lift needs R01 |
| 2.6 pairing | generic `E` | zigzags: `Σ E_ki (E⁻¹)_ij = δ_kj`, `Σ (E⁻¹)_ij E_jk = δ_ik`; circle `Σ E_ij (E⁻¹)_ij = tr(Eᵗ E⁻¹)` | true |
| 3.1 conventions | `c(m ⊗ n) = r(m₁,n₁) n₀ ⊗ m₀` | colinearity ⇔ `r(x₁,y₁)x₂y₂ = y₁x₁r(x₂,y₂)`; hexagons ⇔ the two multiplicativity axioms; JS §10 Prop 3 has the same second axiom | true |
| 4.2 first Check | `(ℤ/2)²` over `k̄`, char ≠ 2; over `ℝ` | `H² = ℤ/2` ↔ alternating form; `β(1,1) = −1` pulled back: non-coboundary, symmetric, `r_σ = 1` | true as now stated |
| 4.2 finite-dimensional bialgebras | positive character of a `ℤ₊`-ring | positive eigenvector forces `d_b = ρ(N_b)`: dimensions unique, fiber ≅ forget additively | true |
| 4.4 CQG comparison | `Rep(C₂)` | `Fun(C₂, ℂ)`, dimension 2, on both sides | true |
| 5.2 gradings | `G × 𝔾_m`; `t ↦ diag(t,1)` in `GL₂` | `π = ε ⊗ id` cocentral; weight spaces of the standard representation not subcomodules | true; no source cited (N01) |
| 5.4 Radford | `H₄`; `k[N ⋊ Q]` | `x₁ ⊗ π(x₂) = x ⊗ 1`; `Δ_R(x) = x ⊗ 1 + 1 ⊗ x`; `g·x = −x`; coaction `n ↦ 1 ⊗ n`, flip | true; formulas match AS §§1.2, 1.5 |
| 6.1 criteria | regular module of `A = D^∨`, `A′ ⊂ A` | `A′·1` an `A`-submodule forces `A′ = A`; dual numbers: simple in image, `f` not onto | true both ways |
| 6.2 subcategories | polynomial representations of `GL_n` | `O(M_n)`, `det⁻¹` missing, not `S`-stable; `Coeff(Mᘁ) = S(Coeff M)` | true |
| 7.1 bi-Galois | `Vec_M`; `(ℤ/2)²` over `k̄` | Galois map: `1 ⊗ 0` and `0 ⊗ 0` both to `0 ⊗ 0`; `M₂(k)` has no commutative quotient | true with duals; Check index (C01) |
| 7.2 monoidal Morita | `k[Γ]`, `α` | `(id, α⁻¹) ≅ id` iff `α` a coboundary; Schauenburg Thm 5.5 as restated in Bichon §3 | true; primary source not readable |
| 7.3 Bichon | cap relation; `E = I₃` | `Σ E_ik z_ij z_kl = F_jl`, i.e. `zᵗEz = F`; `q² + 3q + 1 = 0` | true; generality of §7.1 (C02) |
| `exists_coalgEquiv_of_equivalence` | `E = 𝟭`, `Fun(G,k)` | `e = id` works; `α` only in hypotheses | true |
| `bijective_of_corestrict_isEquivalence` | `kg → kg ⊕ kh` | not essentially surjective, not bijective | true |
| `exists_ind_equivalence_comoduleCat` | `k[t]` | `Ind.yoneda ⋙ E ≅ incl` pins the equivalence | true |
| `bialgebra_reconstruction` | twisted fiber on `Rep(G)` | monoidal `α` forces `H ≅ Coend(ω)`: `H = Fun(G,k)` no longer satisfies it | true, pins the coend |
| `exists_antipode_of_rightRigid` | `O(M₂)`, `k[M]` | hypothesis fails for both (no duals) | consistent |
| `antipode_bijective_iff_hasLeftDual` | Takeuchi; `Fun(G,k)` | no left duals / `S² = id` | consistent |
| `fgPointTensorIsoHom_bijective` | `A = 0`; `H` noncommutative | both sides trivial; `φ ∘ S` an algebra map as `A` commutative; injectivity half in Tau Ceti over a PID | new statement |
| `exists_equiv_coquasitriangularStructure_braidedCategory` | formula of the statement | `rid ∘ (comm ⊗ r) ∘ tensorTensorTensorComm` on `m₀⊗m₁⊗n₀⊗n₁` = `r(m₁,n₁) n₀ ⊗ m₀` | matches README |
| `bialgebra_reconstruction_commutative_of_braided` | sVect, parity-forgetting | not braided for Koszul: hypothesis fails; trivial-sign braiding: `k[ℤ/2]` commutative | true |
| `graded_bialgebra_reconstruction` | `k = ℚ(t)`, `σ`-twisted base change | now excluded by `Linear k` on the underlying functor | repaired |
| `exists_closed_subgroup_of_surjective` | `GL₂ → T` | `F` linear follows from `θ` and faithfulness of `ω`; quotient `k[t₁^{±1}, t₂^{±1}]` | true |
| Summary, groupoid sentence | `Vec_M`, `B = k` | `Spec k[M](A)` = idempotents of `A`; `0` not invertible | false without duals (R02) |

Downstream use: `bialgebra_reconstruction` with its converse (summary, second theorem), 9 clauses: field → Mathlib; small abelian `k`-linear `C` → `EssentiallySmall`, `Abelian`, `Linear`; bilinear `⊗` → `MonoidalPreadditive`, `MonoidalLinear`; strong monoidal exact faithful linear `ω` → Mathlib; `Coend(ω)` bialgebra → §§1.1, 2.1; monoidal equivalence → §2.2; monoidal fiber comparison → `Monoidal.fromInducedMonoidal`, `NatTrans.IsMonoidal`; converse `Coend(forget) ≅ H` → §§1.1, 2.2; `(FGComoduleCat k H, forget)` is a monoidal fibered category → no provider for `Linear k`, `MonoidalLinear k` (R01).

Downstream use: coring and Hopf algebroid reconstruction as TannakianCategories §2.2 consumes it, 7 clauses: `R`-coring, bialgebroid, Hopf algebroid → Conventions (Hai §§1.2, 1.6, 1.8); `Coend_R(ω)` with universal property → §1.0; equivalence → §1.0 (Hai Thm 2.1.2); monoidal and Hopf forms → §2.0 (Hai Thm 2.2.4, Cor 2.2.5, Thm 2.2.6); representability over `B ⊗ B` → §2.0; commutativity for braided `ω` → §2.0; faithful flatness, `k` perfect → §2.0, source not readable (question).

Downstream use: `Coend(ω_E) ≅ B(E)` (§2.6), 6 clauses: `TL(k, δ)` and its universal property → TemperleyLieb §§2.6, 3.1a; `B(E)` → §2.6 (Mathlib `FreeAlgebra`, `RingQuot`); self-dual comodule `V` → §2.6; target `FGComoduleCat k B(E)` with `Linear`, `MonoidalPreadditive`, `MonoidalLinear` → no provider (R01); coend on a non-abelian rigid category → §2.6; universal property of `B(E)` → Bichon Prop 2.2(ii).

- Source locators checked against the text this round: 34. Hai (arXiv v2): (1.28), §1.8 with its Remark, (2.1), §2.1 definition, Lemma 2.1.1, Thm 2.1.2, Thm 2.2.4, Cor 2.2.5, Thm 2.2.6. Bichon (arXiv): Thm 1.1, Props 2.1–2.3, `E_q`, Def 3.1, Props 3.3–3.4, Remark ending §3. Bichon–Dubois-Violette: remark after Thm 5, §3 for `m = 2`. Andruskiewitsch–Schneider: Def 1.2, (1.4), (1.5), §1.5. EGNO: Ex. 1.9.4, Ex. 1.9.6, Def 1.8.3, Prop 1.8.17, Thm 1.10.1, Rem 5.2.4, Prop 5.3.1, Cor 5.3.7, Rem 5.3.8, Prop 5.3.15, Thm 5.4.1, Rem 5.4.2–5.4.3, Ex. 5.14.2, Prop 5.14.4. Joyal–Street §8 Prop 3, §10 Prop 3. Deligne–Milne Prop 1.13. Takeuchi Thm 11.
- Library declarations opened at the pins: Mathlib `Monoidal.fromInducedMonoidal` (`CategoryTheory/Monoidal/Transport`), `HopfObj` (`CategoryTheory/Monoidal/Hopf_`), `rigidCategoryOfRightRigidCategory` (`CategoryTheory/Monoidal/Rigid/Braided`), `GroupLike`, `Coalgebra.Repr`; Tau Ceti `FGComoduleCat` monoidal, preadditive, corestriction and right-rigid files, `fgPointTensorIsoHom` and `fgPointTensorIsoHom_injective` (`Representation/Tannaka/Monoidal`), `fgPointTensorIsoEquiv` (needs `CommRing H`), `ComoduleAlgebra` (right-sided), `inverseAntipode`, `FiniteHopfModuleCat.rigidCategory`. No Yetter–Drinfeld modules, corings, bialgebroids or coquasitriangular structures at either pin.
- Cross-roadmap citations resolved: TemperleyLieb §§2.6, 3.1a on main and §8.2, Layer 8 at the open revision the description names; QuantumGroupsAtRootsOfUnity §10.2 at its open head (cup `v₀ ⊗ v₁ − q v₁ ⊗ v₀`, cap values `−q⁻¹`, `1`: match); HopfologicalAlgebra §7.3 on main; TannakianCategories (open) §§2.1, 2.2 and its scope, as consumer. The citations to MotivesAndAlgebraicCycles, QuantumGroups, ReductiveGroups, PivotalSpherical and PresentationsOfMonoidalCategories are unchanged since the previous review, which resolved them.
- Previous findings: R01–R07 repaired (linearity added to the graded statement; monoidal comparisons, the `Ind.yoneda` clause and the component clause added; right duals assumed in §7.1 and in the summary's tensor-automorphism sentence; the `(ℤ/2)²` Check restricted and its real counterexample added; MotivesAndAlgebraicCycles §6.6 cited; library lemmas named in Layer 0; the braided correspondence and the closed-subgroup theorem stated, unstatable headlines named). C01–C07, C09 and N01, N03 repaired; C08 partly (N01 here).
- Dependency check: `depcheck: 50 roadmaps, 247 edges, 0 problem(s)`. The automatic checks all passed.
- Elaboration: `Suggested.lean` elaborates with `sorry` as the only warning (13 theorems, one structure). Elaborated types compared with the README: no binder lost. One-tactic probe decided by reading: no declaration restates a definition or follows from one library lemma.
- Ownership against open pull requests, by object (Yetter–Drinfeld modules, coquasitriangular structures, bi-Galois objects, cotensor products, bialgebroids): only this roadmap and its consumer TannakianCategories name them, apart from HopfologicalAlgebra §7.3's diagonal Yetter–Drinfeld ambient, which the Scope section delimits.

Overlap check: read TannakianCategories, TemperleyLieb, QuantumGroupsAtRootsOfUnity, HopfologicalAlgebra. Corings, bialgebroids and Hopf algebroid reconstruction over a base: this roadmap, consumed by TannakianCategories §2.2. Monoidal forgetful functor and monoidal corestriction: TemperleyLieb §8.2. Linear structure of comodule categories: TemperleyLieb §8.2 for commutative Hopf algebras, no owner otherwise (R01). `Tilt_q(sl₂)` and its Temperley–Lieb comparison: QuantumGroupsAtRootsOfUnity §10.2. Bicharacter-braided ambient and diagonal bosonization: HopfologicalAlgebra §7.3; general Yetter–Drinfeld modules and Radford's theorem: this roadmap.

Source independence: 16 passages compared with 8 sources (EGNO, Hai, Bichon, Bichon–Dubois-Violette, Andruskiewitsch–Schneider, Joyal–Street, Deligne–Milne, Takeuchi), none shared beyond formulas the mathematics forces (the biproduct formulas, the relations of `B(E)`, the three conditions of semi-transitivity); largest share EGNO, 65 of about 139 source mentions; contents compared with EGNO: independent (Layers 0, 4, 5, 7 and §§1.0, 2.0, 2.6 have no EGNO chapter; the order of Layers 1–3 is forced by the *Needs:* lines of §§2.1 and 3.2). Bruguières 1994 and Deligne 1990 could not be read.

Research link: Layers 1–2 are the reconstruction theorems of Etingof–Gelaki–Nikshych–Ostrik 2015 (§§1.10, 5.4) and, over a base, of Phùng Hồ Hải 2008 after Deligne 1990 and Bruguières 1994; Layer 7 is Ulbrich 1989 and Schauenburg 1996, with Bichon 2003 as its example. Rests on the README and on EGNO, Hai and Bichon, read.

## Not verifiable

- Bruguières 1994 (§§1.0, 2.0): the publisher's page refuses access; Théorème 5.2 is confirmed only through Hai's citation of it, and the flatness statement not at all.
- Deligne 1990, 1.12 and 1.14–1.15 (Conventions, §2.0): no legal copy found by the sources service.
- Ulbrich 1989, Schauenburg 1996, Radford 1985: recorded as cited by locator only. Schauenburg's Theorem 5.5 was read as restated in Bichon 2003, §3; Radford's theorem as restated in Andruskiewitsch–Schneider, §1.5. Whether Ulbrich or Schauenburg assume a bijective antipode remains unchecked.
- Schauenburg 2000, Dubois-Violette–Launer 1990, Kassel, Majid, Klimyk–Schmüdgen, Bien–Borel 1992: not fetched; the formulas attributed to them were recomputed (the relations of `O_q(SL₂)` and of `B(E_q)`, the abelianization).

## Source issues

- **Misprint** in EGNO at Remark 5.4.3, p. 98: the source says the example of a non-invertible antipode contradicts "Corollary 5.3.15" in infinite dimension; it should be Proposition 5.3.15; affects nothing.
- **Error** in EGNO at Exercise 1.9.6, p. 13: the source says pushforward along a coalgebra map is surjective (Definition 1.8.3, simple objects only) exactly when the map is; it should require every object to be a subquotient, as the group-like inclusion into the dual-numbers coalgebra shows; affects a stated result.
- **Misprint** in Bic at Proposition 3.4, p. 6 of the arXiv version: the source states the trace condition with the matrix `E` for the algebra `B(E_q, F)`; it should be the trace of `F ᵗF⁻¹`, as its §4 uses; affects nothing.

## For the human reviewers

- none
