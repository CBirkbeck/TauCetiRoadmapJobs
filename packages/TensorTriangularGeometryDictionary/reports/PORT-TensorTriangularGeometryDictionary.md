# Port report: PORT-TensorTriangularGeometryDictionary

- Branch: `roadmap/tensor-triangular-geometry-dictionary`
- Head commit: `0e3e05b1d81031e03806b2fbafe1d6d6a0520762`
  ("TensorTriangularGeometryDictionary: roadmap (README, Suggested.lean, metadata)"), on top of
  `49be9af` (the supplier addition DGAInfinity §5.6, applied by the worker before the port).
- Folder: `TauCetiRoadmap/TensorTriangularGeometryDictionary/` (`README.md`, `Suggested.lean`,
  `metadata.toml`). Nothing else changed by the port commit.

## Checks

- Build (`lake build TauCetiRoadmap.TensorTriangularGeometryDictionary.Suggested`), on the
  committed head: `Build completed successfully (4770 jobs).` Warnings: 4, each
  `declaration uses 'sorry'` (lines 114, 142, 162, 180: the four headline theorems). Nothing else.
- Gate, on the committed head:
  `gate TensorTriangularGeometryDictionary: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 gaps=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 OK`
  (before the commit the only nonzero count was `dirty=1`, the uncommitted folder).
- Dependency check (the brief's `--depcheck … --movable` command), output in full:

      depcheck: 35 roadmaps, 137 edges, 0 problem(s)

  No UPWARD, CYCLE or `moved:` line.
- Citation resolver on the ported README: no cross-roadmap citation and no Lean name found
  nowhere.
- Mechanical `#check`: I appended `#check @name` for all 7 declarations (`IsThickTensorIdeal`,
  `Spc`, `spectralSpace_spc`, `CentralRing`, `exists_continuous_comparisonMap`,
  `exists_triangle_localizingClosure`, `localizingClosure_iff_triangEnvelope`) and a
  `#min_imports` line to `Suggested.lean`, built once with the brief's build command, and restored
  the file byte for byte (a no-index diff against the package's file is empty). Each elaborated
  type carries every binder its README statement needs: Balmer's structure (pretriangulated,
  octahedral, monoidal preadditive symmetric, `CommShift₂Int` on `curriedTensor`, both partial
  tensor functors triangulated) for 2.1(iii) and 3.2(i)–(ii); `HasCoproducts.{v}`, a family indexed
  by `ι : Type v` of objects whose `preadditiveCoyoneda` preserves `Discrete J` colimits for
  `J : Type v`, and for 5.3(iv) `[Nonempty ι]` and compactness of `X`. Nothing changed.
  `#min_imports` proposes a shorter header (dropping, for example, `Triangulated.Generators` and
  `Topology.Spectral.Basic`, which arrive transitively); every module of the present header
  exists at the pins and names what the file uses, so the header is kept as the package has it.

## Draft pull request body

This roadmap builds the common vocabulary of tensor-triangular geometry as a dictionary at the
generality the literature uses: tensor-triangulated categories and their thick and localizing
⊗-ideals, the Balmer spectrum with its support and its comparison maps to the homogeneous spectra
of central rings (ungraded, monoid-graded and graded commutative 2-rings), central localization and
restriction to quasi-compact opens, compactly generated triangulated categories with Bousfield and
finite localizations built without Brown representability, smashing ideals, idempotent triangles
and the telescope property, Balmer–Favi support and stratification, ring actions with local
cohomology and cohomological stratification, and cosupport with costratification. Its headline
theorems are that the Balmer spectrum is a spectral space and the comparison map to Spec End(1) is
continuous (stated for Balmer's minimal hypotheses, without essential smallness), the existence of
localization triangles at a set of compact objects and the identification of the compact objects of
the localizing subcategory they generate with their thick closure, and the Balmer–Favi formula
Supp(x ⊗ t) = supp(x) ∩ Supp(t). It is the vocabulary in which the stratification of spectral
Mackey functors, Quillen stratification in equivariant homotopy theory, the spectrum of permutation
modules and Vishik's isotropic points are stated, so a roadmap toward any of them can cite its
sections instead of re-planning the foundations. It adds DGAInfinity §5.6 (the compact objects of a
triangulated category with small coproducts form a thick subcategory) as a supplier section.

## Roadmaps this one depends on that are still pull requests

- LocalizationOfDGCategories (a new roadmap folder, by another author): §0.3 (the graded centre
  Z*(T) and its sign convention, used in 3.1(iii) and 8.1), §5.1 (central localization without a
  tensor product, a Check of 4.1 and a Scope comparison), §3.3 (a Scope comparison). All three
  sections exist at its head and state what is used. It is not in the merge order; the dependency
  check reports no problem.

## What moved from the Lean to the README

Nothing. The package's `Suggested.lean` already has the required form: four headline theorems
(2.1(iii), 3.2(i)–(ii), 5.3(ii), 5.3(iv)), only the definitions they need (`IsThickTensorIdeal`,
`Spc` with its topology, `CentralRing` with its commutative ring structure from
`TauCeti.scalar_comm`), no sorry'd data, no `set_option`, a module docstring naming the
non-statable headlines (graded and 2-ring comparison maps, central localization and restriction,
everything on the spectrum of the compacts of a big category, ring actions) with the missing
carrier of each. It is ported unchanged; no import or supplier repair was needed.

## Supplier replacements and duplication removals

- No restatement of a supplier remained to replace: the package already cites Tau Ceti
  (`localizingClosure`, `colocalizingClosure`, `localizingClosure_le_iff`,
  `triangEnvelope_le_localizingClosure`, `isStableUnderRetracts_of_isClosedUnderCoproducts_nat`,
  `trW_isInvertedBy_iff`, `TrWLocalization.isZero_obj_iff`, the Karoubi pretriangulated, monoidal
  and rigid instances, `PicardGroupoid`, `scalar_comm`, `tensorRightHomEquivOfIso`,
  `isLocalization_leftAdjoint_isLocal`) and Mathlib (`exactPairingUnit`, `ExactPairing.tensor`,
  `exactPairing_swap`, `triangEnvelope`, `isLocal_trW`, …) by name, listed under "Already in the
  library". I opened every one of them at the pins in the files the README names.
- The supplier gap `gap:compact-objects-thick` is DGAInfinity §5.6, already applied on this branch
  (`49be9af`) and cited from 5.1(i), 5.1's *Needs:*, Layer 5's Dependencies and the DGAInfinity
  supplier contract. No open pull request adds a `### 5.6` to DGAInfinity.
- Duplication sweep, by object, over main, all open roadmap heads (the `roadmaps grep` index of
  313 pull requests) and the board's packages: Balmer spectrum, tensor-triangulated categories and
  tt-functors, thick and prime ⊗-ideals, smashing ideals and idempotent triangles, telescope
  property, Balmer–Favi support, stratification, cosupport and costratification,
  rigidly-compactly generated and compactly generated triangulated categories, Bousfield
  subcategories, local cohomology functors. No other roadmap or package defines any of them at the
  triangulated level. The neighbours own other objects and are cited: EnhancedDerivedSheaves
  (∞-level thick tensor closure, compact generation, Ind–Verdier localization, rigidity of
  presentable categories), AnalyticStacks §2.5 (idempotent algebras, smashing spectrum),
  LocalizationOfDGCategories (graded centre, central localization without ⊗),
  GeneralAlgebraicKTheoryPartII §§4.5–4.6 and BordismFormalGroups §§6.1, 6.3–6.4 (chromatic
  localizations of spectra), ChromaticHomotopyTheory Part II (the T(n)/K(n) separation, a Scope
  pointer). No removal was needed. This roadmap is the owner of the triangulated-level objects
  because no roadmap on main, no open head and no package states them. No declaration of
  `Suggested.lean` shares a fully qualified name with a roadmap I could read.

## Review remarks applied, and fixes as an upstream reviewer

The accepted review (REV-PKG) raised C01–C03 and N01–N03. C01, C02 and N01 were already applied by
the later repair rounds; the others are applied here.

1. **C03 (applied).** 8.1 defined canonical actions only on rigidly-compactly generated
   tt-categories, narrower than BensonIyengarKrause2011 Section 7 (lines 936–946 of the worker's
   extraction: compactly generated, ⊗ exact in each variable and preserving coproducts, unit
   compact). The definition is now stated at that generality, with one sentence saying that
   rigidity is used neither there nor in 8.1(v) and 8.2(iii), that 8.3 assumes it, and that every
   rigidly-compactly generated tt-category is of this kind. 8.1's *Needs:* and Layer 8's
   Dependencies gain 1.1 and 5.1.
2. **N02 (applied).** References, DellAmbrogioStevenson2014: "Thm 3.3, Thm 3.6, Prop 3.7, p. 26" →
   "Thm 3.3, pp. 24–25; Thm 3.6, pp. 25–26; Prop 3.7, p. 26" (DellAmbrogioStevenson2014 lines 1404,
   1456–1460, 1500–1519: Thm 3.3 starts on p. 24, Thm 3.6 on p. 25, Prop 3.7 is on p. 26).
3. **N03 (applied).** 1.2: added that Balmer2010 Def 1.5 (Balmer2010 lines 293–296) phrases rigidity
   through an exact D: K^op → K with Hom(a ⊗ b, c) ≅ Hom(a, D(b) ⊗ c), and that a rigid K, closed
   with internal hom exact in each variable, has this form with D = hom(−, 1), by 1.2(ii). I state
   only this direction, which follows from (ii); the converse for an arbitrary abstract natural
   isomorphism is not claimed.
4. **Wrong declaration name (fixed).** Supplier contracts: `CategoryTheory.Localization.Monoidal.LocalizedMonoidal`
   → `CategoryTheory.LocalizedMonoidal`. At the pin the `def` is at
   `Mathlib/CategoryTheory/Localization/Monoidal/Basic.lean` line 88, inside `namespace
   CategoryTheory` and before `namespace Localization` (line 94).
5. **Headline hypotheses (fixed).** The Summary's first headline weakens the hypotheses to Balmer's
   (no shift compatibilities); its last sentence, on the graded and 2-ring comparison maps, read as
   if it held there too, while 3.1–3.2 state it for tt-categories with the shift compatibilities.
   It now begins "In the standing setting, …", so that every statement of the overview carries the
   hypotheses the layers give it.
6. Line reflows only (no wording change): the 6.4 Remark, 8.3's opening, 6.1's *Needs:*, two Mathlib
   supplier entries, one BensonIyengarKrause2008 reference line and one Conventions line exceeded
   100 characters.

## Supplier citations

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 (Check) | EnhancedDerivedSheaves §E5:abstract.4 | yes, main | yes | stable monoidal structures; sign on degree-one classes |
| 1.1 (Check) | SchemeAndStackFoundations §2.18 | yes, main | yes | `derivedTensor` on `D(O_X)` |
| 3.1, 8.1 | LocalizationOfDGCategories §0.3 | yes, open head (new roadmap) | yes | Z*(T) with `s_{X⟦1⟧} = (−1)^n (s_X)⟦1⟧` (its Convention 5) |
| 3.1 (Check) | HopfologicalAlgebra §2.2 | yes, main | yes | `H-StMod` with its tensor product |
| 4.1, 5.3 | GeneralAlgebraicKTheory §11.4a | yes, main | yes | triangulated idempotent completion |
| 4.1 (Check), Scope | LocalizationOfDGCategories §5.1 | yes, open head | yes | central localization without ⊗ |
| Scope | LocalizationOfDGCategories §3.3 | yes, open head | yes | Neeman's comparison for DG modules |
| 5.1 | DGAInfinity §5.5 | yes, main | yes | compact objects of a triangulated category with coproducts |
| 5.1, 5.3, 6.1 | DGAInfinity §5.6 | yes, this branch (`49be9af`) | yes | compact objects thick |
| 5.1 | DGAInfinity §6.4 | yes, main | yes | generation as vanishing of right orthogonals |
| 5.3 (Check) | EnhancedDerivedSheaves §E5:presentability.3 | yes, main | yes | Verdier quotients and compactness |
| 6.1 (Remarks) | EnhancedDerivedSheaves §E5:presentability.1, .4 | yes, main | yes | compact generation; rigid categories |
| Conventions, 6.2 (Remarks) | AnalyticStacks §2.5 | yes, main | yes | idempotent algebras, smashing spectrum |
| 6.2 (Remarks) | BordismFormalGroups §6.1 | yes, main | yes | spectral Bousfield localization |
| 6.4 (Remark) | BordismFormalGroups §6.3 | yes, main | yes | `⟨E(n)⟩ = ⟨K(0)∨⋯∨K(n)⟩`, type of a finite spectrum |
| 6.4 (Remark) | BordismFormalGroups §6.4 | yes, main | yes | Hopkins–Ravenel smashing theorem |
| 6.2, 6.3, 6.4 | GeneralAlgebraicKTheoryPartII §§4.5–4.6 | yes, main | yes | `L_n^(p,f)`, its kernel, smashing |
| Scope | ChromaticHomotopyTheory, Part II (Scope and ownership) | yes, main | yes | T(n)/K(n) separation at every prime, n ≥ 2; a pointer |

## Adversarial mathematics pass

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Conventions: supports | Perf ℤ, ℤ/p | ℤ/p ∉ P_q iff (ℤ/p)_q ≠ 0 iff q = (p); cl{P_(p)} = {Q ⊆ P_(p)} = {P_(p)}; P_(p) ⊆ P_(0) | supp(ℤ/p) = closed point (p), inclusion-reversing | none |
| Conventions: grading | SH | Hom(S, Σ⁻¹S) = π₀(Σ⁻¹S) = π₁S = ℤ/2 | η in degree −1 | none |
| Conventions: idempotent triangle | D(ℤ), Y = {(p)} | fib(ℤ → ℤ[1/p]) = Σ⁻¹(ℤ[1/p]/ℤ) = Σ⁻¹ℤ/p^∞; e ⊗ f = ℤ/p^∞ ⊗ ℤ[1/p] = 0 | holds | none |
| 0.1 ε-commutative facts | M = ℤ, ε = ε_u^(mn) | ε(m,n)ε(n,m) = ε_u^(2mn) = 1; ε(0,n) = 1 so R₀ central; xr = ε·rx ∈ I | holds | none |
| 0.1 Checks | k[t] (\|t\|=2); k[t^±] (\|t\|=1), char 2 and ≠ 2; R = 0; ℤ[β^±] | {(0),(t)}; one point (every nonzero homogeneous element a unit); t² = −t² with t a unit forces 2 = 0; ∅ (1 ∈ every ideal); q ↦ q ∩ R₀ inverse to p ↦ pR = ⊕ pβⁿ | holds | none |
| 0.2 | zero 2-ring; one-object 2-ring of A | Spec = ∅; Spec A | holds | none |
| 1.1(ii) ε_(Σ1) = −1 | K = 0; K₁ × K₂; graded vector spaces without Koszul sign, char ≠ 2 | −1 = 1 in End(1) = 0; (−1,−1); +1 ≠ −1 | holds; non-example excluded | none |
| 1.2 rigidity, new Def 1.5 clause | closed K with exact internal hom; ℤ/p ∈ D(ℤ); ⊕_ℕ ℤ | Hom(a⊗b, c) = Hom(a, hom(b,c)) = Hom(a, hom(b,1) ⊗ c) by (ii), D = hom(−,1) exact by hypothesis; RHom(ℤ/p, ℤ) = [ℤ →p ℤ] in degrees 0,1, H¹ = ℤ/p; ⊕_ℕ ℤ not compact | holds (one direction stated) | clause added |
| 1.3 `IsThickTensorIdeal`, (iii)–(iv) | K = 0; ⟨ℤ/p⟩ ⊆ Perf ℤ; square-zero A, x = (0,k) | only ideal K = ⟨0⟩; p-power-torsion homology; x ⊗ x = (0, 0⊗k ⊕ k⊗0) = 0, x ∉ ⟨0⟩ | holds; ⟨0⟩ not radical, x not rigid | none |
| 1.4 | torsion complexes in D(ℤ) | (1,1,…) ∈ ∏ ℤ/n of infinite order | localizing, not colocalizing | none |
| 2.1 `Spc`, topology | U(x) ∩ U(y) | = U(x ⊕ y) (P thick), U(0) = Spc | generateFrom gives Balmer's topology | none |
| `spectralSpace_spc` | K = 0; Perf k; Perf(k×k); K₁ × K₂ | Spc = ∅ (K ∉ Spc), spectral; one point; two discrete points; (1,0) ⊗ (0,1) = 0 so each prime contains a factor | holds; Zorn on `ObjectProperty C` needs no smallness | none |
| 2.1(vi) | K = 0 | condition vacuous but Spc = ∅ not local | K ≠ 0 needed, stated | none |
| 2.2 | K = 0; K₁×K₂; D(ℤ) | zero class = K not prime; (1,0) zero-divisor; ℤ/p ⊗ᴸ ℤ/q = 0, p·id ⊗ id_(ℤ/p) = 0 while p·id_ℤ ≠ 0 | holds | none |
| 3.1 Checks | u = 1 over ℤ; D(R); k[ℤ/2], char 2; u_N[−1] | R_K[t^±], ε = 1; End* = R in degree 0; Ĥ* = k[t^±], \|t\| = 1; switch = ε_(u_N)·ε_(Σ⁻¹1) = 1·(−1) | holds | none |
| `exists_continuous_comparisonMap` | f = id, 0; Perf k; Perf ℤ at P_(p) and the torsion prime; opposite reading | cone(id) = 0 ∈ P so 1 ∉ ρ; cone(0) = 1 ⊕ Σ1 ∉ P (1 ∉ P as P ≠ ⊤) so 0 ∈ ρ; (0); cone(n) = ℤ/n ∉ P_(p) iff p \| n, so (p); (0); {f : cone f ∈ P} ∋ 1 | holds; preimage of D(s) = U(cone s) open | none |
| 3.2(v) | constant ℕ-family over k | R• = k[t], homogeneous ideals (tᵐ), 0; non-units form (t) | holds | none |
| 4.1 | S = isos; S ∋ 0: g → h; Perf ℤ, S prime to p; J = ⟨0⟩ over ℚ with −λ, −ρ | J_S = 0; cone(0) = h ⊕ Σg ∋ invertible h, J_S = K; End = ℤ_(p); two structures, identity with ε = −id is the comparison | holds | none |
| 4.2 | U = ∅; U = Spc; U(cone t) for constant ℕ-family; A = k[x₁,x₂,…], U = Spec A ∖ {m} | K(∅) = 0; (K/√⟨0⟩)^♮; colim_k Hom(1, φ(m+k)) = k·tᵐ, ring k[t] ≠ k[t^±]; V(f₁..f_r) ∋ (x₁..x_N), K_Z = 0, Spc = Spec A ≠ U | holds; {P ⊇ K_Z} = {P ∋ a} = U(a) = U | none |
| 5.1 compactness | empty family in Ab vs Set | Hom(x, 0) = 0 in Ab; a point ≠ ∅ in Set | abelian-group reading correct | none |
| 5.2 | Perf ℤ ⊂ D(ℤ); − ⊗ ℤ[1/p] | S^⊥ = 0, ^⊥(S^⊥) = D(ℤ) ≠ S; kernel = p-power-torsion homology | negative control holds | none |
| `exists_triangle_localizingClosure` | ι empty; G = {ℤ/p} in D(ℤ) | S = 0, L = X, triangle 0 → X → X → 0; L = X ⊗ ℤ[1/p] (RHom(ℤ/p, L) = 0 iff p invertible on L) | holds; tower index Σ i n, Hom(G i⟦n⟧, X_k) lies in `Type v` | none |
| `localizingClosure_iff_triangEnvelope` | ι empty, X = 0; ι nonempty, X = 0 | Loc⟨∅⟩ ∋ 0, `triangEnvelope ⊥ = ⊥` (as recorded in the repair reports): fails without `Nonempty ι`; with it, 0 is an extension of X[1] by X: both sides hold | holds with `[Nonempty ι]` | none |
| 6.1 | ∏_ℕ D(k); T = 0 | Hom(1, ⊕_j Y_j) = ∏_n k ≠ ⊕_j k for Y_j = k at position j | unit not compact | none |
| 6.2 | derived p-completion on D(ℤ) | L(ℚ) = 0, ℚ ⊗ L(1) = ℚ ⊗ ℤ_p = ℚ_p ≠ 0 | not smashing | none |
| 6.3 | A = ∅, {1}; D(ℤ), A = {ℤ/p} | identity; 0; e = Σ⁻¹ℤ/p^∞, f = ℤ[1/p] | holds | none |
| 6.4 | T = 0; D(k), D(k×k); SH_(p) | only smashing ideals 0, T; Neeman (Noetherian rings); fails at heights n + 1 ≥ 2 | holds | reflow only |
| 7.1 | D(ℤ); SH_(p); noetherian spectral space | g((p)) = e_{(p)} ⊗ f_∅ = Σ⁻¹ℤ/p^∞, g((0)) = f_{closed points} = ℚ; ℚ ⊗ ℤ/p^∞ = 0, Tor₁(ℤ/p, ℤ/p^∞) = ℤ/p; supp of type-n x = {C_(n+1),…,C_∞} all contain C_∞, so C_∞ not weakly visible; BalmerFavi2011 Prop 7.13(iv) gives visibility | holds | none |
| 7.2 | T = 0; one-point spectrum | stratified; iff no proper nonzero localizing ⊗-ideal | holds | none |
| 8.1 canonical action, new generality | StMod(kG), char k \| \|G\|; D(k); R = 0 | unit k compact, ⊗ preserves sums; Ĥ⁻¹(G,k) = ker N / I_G k = k (N = \|G\| = 0); supp_k x = point iff x ≠ 0; unital map from 0 forces T = 0 | holds at BensonIyengarKrause2011 Section 7's generality | definition widened |
| 8.1(ii) route | q minimal in supp Hom*(c, l) | Hom*(c,l)_q nonzero q-torsion; induction over generators of q gives Hom*(c//q, l)_q ≠ 0 | uses only 5.3(ii), no rigidity | Needs gain 1.1, 5.1 |
| 8.2 | Dynkin quiver; D(A), A Noetherian | stratified by no ring for ≥ 2 vertices; End*(A) = A | holds | none |
| 9.1 | D(ℤ): ℤ/p, ℚ; DVR A | RHom(ℤ[1/p], ℤ/p) = 0 so hom(Σ⁻¹ℤ/p^∞, ℤ/p) = ℤ/p; RHom(ℤ[1/q], ℤ/p) = ℤ/p so RHom(ℤ/q^∞, ℤ/p) = 0; Hom(ℤ/p^∞, ℚ) = 0; Ext¹(K, A) = K̂/K | holds; (0) ∈ Cosupp(A) iff A incomplete | none |
| DGAInfinity §5.6 (addition) | cone of 0: k → k; ⊕_ℕ k; ℤ/p ∈ D(ℤ) | k ⊕ k[1] compact; not compact; Hom(ℤ/p, ⊕ₙ ℤ/p) = ⊕ₙ ℤ/p | holds | none |

## Unresolved

- HoveyPalmieriStrickland1997 remains uncertified (no legal copy reached); each statement cited from
  it is also cited from a text that was read.
- The `#min_imports` reduction of the `Suggested.lean` header was not applied (the present header
  is valid and descriptive; the brief does not require a minimal one).
- The worker's `roadmaps overlaps` cannot see this roadmap until its pull request exists; the
  overlap report computed for the package lists no conflict, and a fresh search found no open pull
  request adding a `### 5.6` to DGAInfinity.
- No text read during the port contained an instruction addressed to me.


Pull request: #6567 (roadmap/tensor-triangular-geometry-dictionary at 0e3e05b)
