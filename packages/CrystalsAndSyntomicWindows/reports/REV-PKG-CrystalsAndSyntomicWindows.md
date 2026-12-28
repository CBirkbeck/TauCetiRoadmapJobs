<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/48300#issuecomment-8141174699 -->
Review (claude) of 2056722

Verdict: needs_changes

**Source independence:** 12 passages compared with 4 sources (the sampled sections against the 18 formal-library files read, Milne III §5, Asok §§3–4, the manuscript's §§1.2 and 13), none shared: the README is prose and the library is Lean code, and no sentence of Milne, Asok or the manuscript recurs; largest share OAI26lib, 43 of 53 locators; contents compared with OAI26lib's folders: independent (Layer 1 draws on LaurentSeries, WeakCompletion and two CrystallineCohomology files, Layer 2 on WeakCompletion, InfinitesimalLifting and CrystallineCohomology; the order 1.5 → 2.3(h) → 3.4 and 1.6 → 1.1(c) is forced by the needs). The Lean file's names and statement differ from the library's `Box.lean` (index `I → Fin p` against a structure `Box`, an existence statement against a definition).

**Research link:** the sequence of 3.4 is a step of the formal proof, in OpenAI's 2026 collection, that the Birch–Swinnerton-Dyer formula over global function fields follows from finiteness of one primary part of `Ш`; the nearest published statement is Milne 2006, III Theorem 5.1. Rests on the README's Summary and on OAI26lib and MilneADT as read.

**Scope:** in scope by a maintainers' decision — Decision 1, "Roadmaps whose headline targets and central notions are carried", meets the published-mathematics test for OAI26lib (unrefereed Lean development, which carries 3.4 and the box algebra). Field: arithmetic geometry. No source is the pull-request author's. Fit: uses Tau Ceti's weak completions, Witt vectors, abelian schemes. 3.7 is this roadmap's own general form (see the human reviewers).

**For the human reviewers:** this review raises 4 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The first Check of 3.7 says the kernel of Frobenius of an ordinary elliptic curve over a field `K` of characteristic `p` is `μ_p`; over a field that is not separably closed it is only a twisted form of `μ_p`.

   A reader who takes the parenthesis at its word will conclude that `ker V`, its Cartier dual, is the constant group `ℤ/p`, and so that the solution scheme `t^p = mt` has `p` rational points over `K`; neither holds in general. In the first Check of 3.7 (`packages/CrystalsAndSyntomicWindows/README.md`, line 1217) the curve `C` is over "a field `K` of characteristic `p`" and the text reads "the kernel of `F` being the connected `μ_p`".

   Take `p = 5` and `C : y² = x³ + x` over `𝔽_5`. Its affine points are `(0, 0)`, `(2, 0)`, `(3, 0)` (at `x = 1` and `x = 4` the right side is `2` and `3`, non-squares), so `C(𝔽_5)` has `4` points and the trace of Frobenius is `5 + 1 − 4 = 2`, prime to `5`: `C` is ordinary. Here `C^(p) = C`, and the rational points of `ker V` lie in `C(𝔽_5)[5] = 0`, so `ker V` is étale of order `5` with one rational point and is not `ℤ/5`; its Cartier dual `ker F` is therefore not `μ_5`. In the notation of the Check, `m` is a unit with `m ≠ 1` (the equation `t⁵ = mt` has only the root `0` in `𝔽_5`).

   The conclusion of the Check (étale exactly when `m ≠ 0`, `α_p` exactly when `m = 0`) is unaffected. The smallest change is to replace "the connected `μ_p`" by "connected of multiplicative type, a form of `μ_p`"; on the curve above this reads correctly, since a form of `μ_5` split by `𝔽_25` is what occurs.

**Summary.** The package needs one change before it is accepted: a Check of 3.7 identifies the Frobenius kernel of an ordinary elliptic curve over an arbitrary field of characteristic `p` with `μ_p`, which fails over a field that is not separably closed (R01, P2). Everything else I tested holds: the statements carry the filed text, the sampled locators resolve, the one Lean theorem elaborates with `sorry` as its only warning and is not padding, and every cited library declaration exists at the pins. There are four small corrections and four format notes, none blocking.

## C01 — The last step of 3.4(h), and of 3.7 after it, uses two facts that its line of needs does not name, although the pinned Tau Ceti has both.

Part (3) of 3.4(h) (line 1112) says that a nonempty smooth scheme over the separably closed residue field has a rational point and that this point lifts to an `R`-point because `R` is henselian. The line of needs of 3.4(h) lists Mathlib `HenselianLocalRing` and Tau Ceti `TauCeti.IsStrictlyHenselianLocalRing`, which are definitions and give neither fact, so an implementer cannot tell whether they are to be proved here. Both are in the pinned Tau Ceti: `AlgebraicGeometry.Scheme.Hom.denseRange_rationalSections` (`TauCeti/AlgebraicGeometry/Morphisms/Smooth/RationalPoint.lean`: rational sections of a smooth scheme over a separably closed field are dense) and `TauCeti.HenselianLocalRing.comp_surjective_of_smooth` (`TauCeti/RingTheory/Henselian/SmoothSection.lean`: over a henselian local ring every residue-field point of a smooth algebra lifts), the second applied on an affine open neighbourhood of the point. Add the two names to the line of needs of 3.4(h) and to "From Tau Ceti".

The route of 3.7 ends "as in 3.4(h)(3)" and its field-fibre step ends "as in 3.4(g)", while its line of needs lists 3.4(a), (b), (d) only (the Dependencies of the layer say "3.7 uses 3.4"). List there the two declarations above in place of the reference to 3.4(h), since 3.4(h) as a whole is not used.

## C02 — The first Check of 2.3(h) says that `w·v = 0` over `S = 𝔽̄_p[w]/(w^p)` forces `v = 0`; that holds when `R` is a field, which the Check does not say.

In the Check (line 919) `v` is an element of `R` and its image in `S` is meant. For `R = S`, the identity map and `v = w^(p−1) ≠ 0` one has `w·v = w^p = 0`, so the sentence is not true for every `R`; the totality statement itself is unaffected, since it quantifies over all local `S`. For `R = 𝔽̄_p` (or any field mapping to `S`) the image of `v` is a constant and the sentence holds. Insert "for `R` a field" (the Check already speaks of `v = 1`).

## C03 — The id `4.26` that the package gives its addition to SchemeAndStackFoundations is taken, for other statements, by four open pull requests and four other board packages.

`TauCetiRoadmap/SchemeAndStackFoundations/README.md` on main ends Layer 4 with `### 4.25` (line 9153) and mentions no `4.26`, so the id is the next free one today and the unit is placed and formed as the layer's last unit is (a `###` heading, a `*Needs:*` line of the same shape). Pull requests 7690, 7915, 8268 and 8589 each define a different `§4.26` at their heads, and so do the packages DivisorClassesOnSurfacesOverFiniteFieldsPartII, ResolutionInPositiveCharacteristic, TwistedBundlesAndHermitianPencilsPartII and TwistedBundlesAndHermitianPencilsPartV. The second to merge renumbers its addition and its citations (here lines 619, 637, 756, 1303 and 1419).

## C04 — The parenthesis on Tau Ceti's abelian schemes in 3.7 reads as if commutativity and a relative dimension were part of that structure.

Line 1150 says "(Tau Ceti `TauCeti.AlgebraicGeometry.AbelianScheme`, whose group law is commutative, of constant relative dimension `g`)". The structure at the pin (`TauCeti/AlgebraicGeometry/AbelianScheme/Basic.lean`) is a group object that is proper and smooth with geometrically connected fibres, and its docstring says that no commutativity and no dimension is part of the data. Commutativity is the theorem of AbelianSchemesAndArithmeticModuli §A1.2(2), and constant relative dimension `g` is a hypothesis of 3.7. Say so: "commutative by AbelianSchemesAndArithmeticModuli §A1.2(2); assume its relative dimension is constant, equal to `g`", and add §A1.2 to the needs of 3.7.

## N01 — Process wording in the README.

"come before this roadmap in the merge order" (Conventions, line 90), "The family cites it as `§4(c)`" (1.5, line 662), "plans to use" throughout Downstream consumers, and "nothing was built for it" (line 54) describe the state of the work, not the mathematics.

## N02 — Thirty-two lines of needs name a supplier without a section ("the section of AbelianDualityAndLiftingPartII that the Dependencies of this layer list for this clause").

A reader of one section must go to the layer's Dependencies to learn which section is meant. The Dependencies paragraphs do carry every id, so nothing is lost; put the ids back on the lines of needs once the three suppliers can be read by the tools.

## N03 — The addition to SchemeAndStackFoundations cites Jouanolou and Asok in full inside its route.

The supplier cites sources by key with an entry under its References (`BC22, Corollary 2.3.5(c)` in §4.25). Give the two works keys in that form and add their entries to the supplier's References.

## N04 — 1.2(f) uses "Mathlib's prime filtrations of finite modules over a Noetherian ring" without the declaration's name.

It is `IsNoetherianRing.induction_on_isQuotientEquivQuotientPrime` (`Mathlib/RingTheory/Ideal/AssociatedPrime/Finiteness.lean`); name it in the route and on the line of needs.

## Verified sound

**Principles.** No route-specific shortcut (1.5 is over every ring and every integer `p > 1`; 3.7 is over every base of characteristic `p`); no roadmap re-planned; supply runs one way (dependency check below); no algorithm; `Suggested.lean` has no sorried data and no `set_option`; no machine path or pull-request number in the six files.

**Elaboration.** `lake env lean` on `packages/CrystalsAndSyntomicWindows/Suggested.lean` at the pins: one warning, "declaration uses `sorry`" at `exists_basis_boxMonomials`, nothing else. The elaborated types of the 3 declarations were compared with 1.5: all binders (`[CommRing R]`, `[Fintype I]`, `1 < p`, `a`) are in the signatures; none lost.

**Headline theorems and padding.** Three headlines in the Summary: the sequence of 3.4, the sequence of 3.7, the box algebra of 1.5. The third is stated; the first two are named in the module docstring as not statable, with the missing carriers (universal vector extensions with coordinates, `E(A)`, Verschiebung over a base, lifts of homomorphisms). I checked the reason: neither pinned library has these, and `TauCetiRoadmap/AbelianSchemesAndArithmeticModuli/Suggested.lean` declares no universal vector extension. One-tactic probe on the one sorried theorem: `simp`, `rfl`, `infer_instance`, `exact?` and `aesop` each fail; it is not padding. The two definitions are needed to state it.

**Backticked names.** The README's own names `boxIdeal`, `BoxAlgebra`, `exists_basis_boxMonomials` are declared in the Lean file; no other backticked identifier is presented as this roadmap's.

**Library declarations opened at the pins (all found, file given).** Mathlib: `Function.periodicPts` (Dynamics/PeriodicPts/Defs.lean), `surjective_of_mkQ_comp_surjective` (RingTheory/AdicCompletion/Functoriality.lean; `[IsPrecomplete I M] [IsHausdorff I N]`, as the README says), `WittVector.teichmuller`, `WittVector.frobenius_bijective` (`[PerfectRing R p]`), `WittVector.equiv`, `WittVector.frobenius_frobeniusRotation` (reads `frobenius x * a₁ = x * a₂`; with `a₁ = 1`, `a₂ = 1 + p^m` it is `a_W(x) = (1 + p^m)x`), `WittVector.RecursionBase.solution_ne_zero`, `WittVector.isUnit_of_coeff_zero_ne_zero`, `Ideal.mem_iInf_smul_pow_eq_bot_iff` (`[IsNoetherianRing R] [Module.Finite R M]`), `HenselianRing`, `HenselianLocalRing`, `Bialgebra.IsPrimitiveElem`, `AlgebraicGeometry.isAffine_of_isAffineOpen_basicOpen` (Morphisms/Affine.lean), `AlgebraicGeometry.IsAffineOpen`, `Algebra.FormallySmooth`, `Algebra.Smooth`, `AlgebraicGeometry.Smooth`, `AlgebraicGeometry.Etale`, `DualNumber`, `LaurentPolynomial`, `LaurentSeries`, `AdicCompletion`, `IsAdicComplete`, `Derivation`, `Module.FaithfullyFlat`, `Module.Basis`. Tau Ceti: `TauCeti.Dagger.weakCompletion` (a subalgebra of the `π`-adic completion for `[Algebra.FiniteType O S]`, any `O` and `π`, no valuation), `.quotientPowEquiv`, `.map`; `LaurentPolynomial.instIsPrincipalIdealRing`; `TauCeti.DeltaRing.IsFrobeniusLift` (`p : ℕ`, no primality, as 1.1(l) needs); `WittVector.p_mem_nonZeroDivisors_iff_isReduced`; `TauCeti.WittVector.surjective_sum_mul_iterate_frobenius` (with `f = d`, `s = {0, 1}`, `a_0 = 1`, `a_1 = −1` the map is `x − φ^d x` and the hypothesis is `constantCoeff 1 ≠ 0`); `TauCeti.WittVector.frobenius_eq_self_iff` (domain), `padicConstants_injective` (`[Nontrivial k]`), `constantsMod_injective`, `frobeniusMod_eq_self_iff` and `exact_constantsMod_artinSchreierMod` (perfect domain), `artinSchreierMod_surjective` (perfect, absolutely integrally closed), `WittVector.surjective_map_sub_mul_map` (perfect); `MonomialOrder.IsGroebnerBasis.basisQuotient` and `MonomialOrder.isGroebnerBasis_span_of_isRemainder_sPolynomial_zero` (both under "nonzero members have unit leading coefficients", over a commutative ring); `TauCeti.IsStrictlyHenselianLocalRing`; `AlgebraicGeometry.isIso_of_etale_of_universallyInjective_of_surjective`; `TauCeti.AlgebraicGeometry.AbelianScheme`; `AlgebraicGeometry.Scheme.relativeFrobeniusCommGrpHom`; `TauCeti.GroupScheme.surjective_langMap`; `TauCeti.AlphaP.powerBasis`; `TauCeti.AmiceRing`. The namespaces the README writes agree with the files in each case.

**Sources, the seeded sample.** The author flagged no locator as unverified.
- 1.1, 1.2, 1.5, 1.6, 2.3 (OAI26lib). I read the files LaurentSeries/Defs, GWDefs, Weak, Window, Bound; WeakCompletion/Interpolation, LiftPoint, JetProjective, Fiberwise, Taylor; CrystallineCohomology/Box, Scalar, PC, VectorPC, Vtil, ASProof, ASSpec; InfinitesimalLifting/UniversalLift, at the commit of the manifest. Every declaration name the README gives for these files is there (about 110 names), and the statements agree where I compared them: `order_bound` (Bound.lean; hypothesis "order `≥ 0` on the subring", conclusion with `−c·n`, for a natural number `p`), `GW.Support` (`c*n < i.natAbs`), `project` and `proj_mul_σ` (Window.lean; the sum `Σ_k coeff(i − p·k)·a_W(proj x k)` under `c*n ≤ j`), `growth_derivation`, `weakD` (Weak.lean), `basis`, `independent_x`, `Solves`, `exists_map` (Box.lean, under `1 < p`, any commutative ring), the four fields of `class AS` (ASSpec.lean: `vtil_injective`, `exact_pc`, `pc_surjective` under `[StrictHenselian R]`, `totality` over local `S`), which are (1)–(4) of 3.4.
- 3.4, 3.7 (MilneADT). III, Theorem 5.1 is on printed page 267 (MilneADT line 9602): the sequence `0 → N^D → ω_N → ω_N^(p) → 0` for `N` finite flat of height one, the last map the Verschiebung map minus the relative Frobenius (line 9599); Lemma 5.3 (line 9615) is the criterion by geometric fibres over a Noetherian base. Both as the README says.
- 3.4 (OAI26TCD). Section 1.2 on printed page 2 (line 61, point counts at good reduction); Definition 13.3 on page 63 (line 3145); Lang's theorem `[45, Theorem 1]` in the proof of Lemma 13.7 on page 67 (line 3321); `FV = VF = p` in Section 13.3.1 on page 69 (line 3441).
- The addition (Asok09). Proposition 4.3 (line 104) and Remark 4.4 (line 122) are Thomason's form for a family of sections with affine non-vanishing loci and the torsor remark; Corollary 3.2 there attributes the device to `[Jou73]` Lemma 1.5.

**Supplier citations.** Each citation was opened where the supplier can be read: main for the roadmaps on main, the head of pull request 8589 for DivisorClassesOnSurfacesOverFiniteFieldsPartII, and the accepted designs on the board for AbelianDualityAndLifting, AbelianDualityAndLiftingPartII and NeronModelsAndHeights (see Not verifiable).

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1(a), (b) | NeronModelsAndHeights §1.1 (a) | yes, accepted design | yes: `𝔽_p[T, T⁻¹]`, `𝔽_p((T))`, coefficient maps, `ι_0`, `ι_∞` over every ring, injective | |
| 1.1(c), (e), (j), 1.2(a)–(d), (g), (h), 1.6 | AbelianDualityAndLiftingPartII §1.1 (a) | yes, accepted design | yes: linear growth ("products of at most `n + 1` elements of `s`"), `W/pⁿW ≅ A/pⁿA`, unique extension, regularity of `p`, test and dagger-finite rings, `C = A` gives the `p`-adic completion; its Comparison identifies the finitely generated case with `TauCeti.Dagger.weakCompletion` | |
| 1.1(c), (f)–(i), (l) | AbelianDualityAndLiftingPartII §1.1 (b) | yes | yes: reduction means onto with kernel `pR` | |
| 1.2(a) | AdicSpacesPartIV Layer F1, section on weak completeness relative to a subring | not on main; planned by AbelianDualityAndLiftingPartII (its design, supplier contracts) | yes: the integral clause is stated there | by layer and title; unit not readable |
| 1.2(i), (j), 2.3(d), (f), (g), (i), 3.4 headline | AbelianDualityAndLiftingPartII §1.2 (b), (c) | yes | yes: vector extensions with coordinates (`q` onto on points, `i` injective onto `ker q`), normalised cocycles, universality, universal vector extension (projective abelian scheme, `n` the relative dimension, `E` smooth); the Comparison with `E(A)` is proved there | |
| 1.2(i) | AbelianDualityAndLiftingPartII §3.5 (d) | yes | yes: second statement, lifting for a smooth ring map along `φ` onto with kernel in the radical of `pR`; `(R, ker φ)` henselian | |
| 1.2(i), (j) | SchemeAndStackFoundations §4.26 | the unit this package adds | yes | C03 |
| 1.2(j) | SchemeAndStackFoundations §0.14 | yes, main line 1445 | yes: *henselian_smooth_lifting* for a henselian pair and a smooth algebra | |
| 2.3(a), (g) | AbelianDualityAndLifting §1.1 (g) | yes | yes: `Tan(G, s)`, module structure, semilinear base change, linear maps from homomorphisms | |
| 2.3(a)–(c), 3.4(b), (h) | AbelianDualityAndLiftingPartII §1.1 (c) | yes | yes: homomorphisms over `(s, t)` and their Cartesian description | |
| 2.3(b), (c), (i), 3.7 | AbelianDualityAndLifting §3.5 (a) | yes | yes: `V_c` for `G` smooth, `V∘F = [pⁿ]`, `F∘V = [pⁿ]`, uniqueness | |
| 2.3(f), 3.4(a) | DivisorClassesOnSurfacesOverFiniteFieldsPartII §1.1 | yes | yes: points, commutative group schemes over a field, Lie algebras by dual numbers | |
| 2.3(g) | SchemeAndStackFoundations Layer 3, section on tangent modules of a group scheme over a base | not on main; planned by AbelianDualityAndLifting (its Addition 8) | yes, as that design states it | by layer and title; unit not readable |
| 2.3(g) | NeronModelsAndSemistableAbelianVarieties Layer 1, section on the Lie bundle | not on main; planned by NeronModelsAndHeights (its addition (A3)) | named there | by layer and title; unit not readable |
| 3.4(a), headline | AbelianDualityAndLifting §1.1 (a) | yes | yes: groups over a base; (a3) projective abelian schemes | |
| 3.4(b) | AbelianDualityAndLifting §2.3 | yes | yes: isogenies, degree over a field | |
| 3.4(g), headline, 3.7 | AbelianDualityAndLifting §3.5 (c) | yes | yes: degree `(pⁿ)^(dim A)` over a field | |
| 3.4(h) | SchemeAndStackFoundations §2.9 | yes, main line 5215 | yes: `𝔾_a` on the big site | |
| 3.7 | AbelianSchemesAndArithmeticModuli §§A0.3 and A4.2 | yes, main lines 284 and 1716 | yes: `O_T → (π_T)_*O_{A_T}` an isomorphism; `E(A)`, `Hom(ω_{A^∨}, F) ≅ Ext¹(A, V(F))`, base change, uniqueness among maps inducing `V(u)` | |
| 3.7 last Check | AbelianDualityAndLifting §3.5 (b); AbelianSchemesAndArithmeticModuli §A3.5 | yes; yes, main line 1339 | yes | |
| addition §4.26 | SchemeAndStackFoundations §§0.1, 0.2, 2.3, 2.6 | yes, main lines 139, 196, 4831, 4982 | yes: relative spectra, torsor classes, vanishing of quasi-coherent cohomology on affine schemes | |

Comparison citations (used by no route) also resolve on main: AdicSpacesPartIV §F1.5 (line 3526, over a complete discrete valuation ring), PadicDifferentialEquationsAndRigidCohomology §§RD.0.4 and RD.0.5 (lines 273, 298), ReductiveGroupsPartII §RG2.3.7 (line 4871), ReductiveGroups §7a.2 (line 3663), AdditivePolynomialsAndWoundUnipotentGroups §§1.4, 3.3, 3.4 (lines 257, 478, 538), and the last Check of AbelianSchemesAndArithmeticModuli §A4.2 (`ψ(t) = t^p − at`).

**Supplier order.** Dependency check: `depcheck: 179 roadmaps, 1072 edges, 0 problem(s)` (no UPWARD, no CYCLE). Section check: `sections: 0 finding(s)`, with the citations of DivisorClassesOnSurfacesOverFiniteFieldsPartII read at the head of the pull request that adds it. No `gap:` token and no "must provide" line anywhere. The planned statement `weak-completion-derivations` is written as 1.6, a section of its own that says where it belongs (AdicSpacesPartIV Layer F1, whose relevant section is itself still an addition of another package, so it cannot be added there). TransferToTheTorus, where the filed text placed Jouanolou's device, is not in the merge order; writing the device as an addition to SchemeAndStackFoundations is the right repair.

**The addition (Jouanolou's device).** It belongs to SchemeAndStackFoundations Layer 4 by the filed text; no roadmap on main, no board package and neither pinned library states it (searched "Jouanolou": hits are Bertini and resultants only). It is general (a family of sections with affine non-vanishing loci), not shaped by this consumer. Computed: for `X = ℙ^m`, `L_j = O(1)`, `s_j = x_j`, a point of `X̃` over `x` is `λ ∈ (L_x)^{m+1}` with `Σ λ_j x_j = 1`, that is a pair (line `x`, covector `y`) with `y·x ≠ 0` up to scaling: the complement of the incidence divisor, fibres `𝔸^m`; for one section on `ℙ¹`, `m = 0`, `F = 0` and `X̃ = X_{x_0} = 𝔸¹`, not onto. The affineness argument (`Σ f_j = 1`, `D(f_j)` a basic open of the affine `π⁻¹(X_{s_j})`) matches the hypotheses of `isAffine_of_isAffineOpen_basicOpen`. Its sources carry locators the consumer's README gives. No record line, no gap.

**Adversarial table (sampled targets, headlines, targets of the remarks).**

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.1(a) convention `φ = a⁻¹` | `𝔽_8`, `α³ = α + 1` | `α⁴ = α² + α`; `a(α² + α) = α⁴ + α² = α` | holds | none |
| 1.1(c) `δσ = pσδ` | `T⁻¹`, `p = 2`; wrong model `d/dT` at `T` | `−2T⁻²` both sides; `pT^(p−1)` against `p` | holds; wrong model excluded | none |
| 1.1(d) `c_i` | `1/(1 − pT)`; `T·T⁻¹` | `c_i = p^i`; `c_0 = 1` against `0·0` | holds | none |
| 1.1(e) `ev_u` | `u = 1`, `p = 2`; `𝔽_4` | `1/(1 − 2) = −1`; `[u]² = [u²] ≠ [u]` | holds | none |
| 1.1(f)(ii) via Tau Ceti | `s = {0, 1}`, `a = (1, −1)`, `f = d` | sum is `x − φ^d(x)`; `constantCoeff 1 = 1 ≠ 0`; `0 < d` | hypotheses met | none |
| 1.1(f)(vi) | `m = 0`, `p = 2`; `n ≤ m`; `p` odd, `m = 0` | `2` not a unit of `W_n`, `n ≥ 1`; `x = 1`; `λ = 2` a unit, covered by the general clause | holds | none |
| 1.1(g) periodic subring, saturation | `x, y` with periods `m₁, m₂`; `A = k((T))`, `p = 0` | `f^(m₁m₂)` fixes both mod `pⁿ`; `px = 0` periodic, `x` not | holds; regularity needed | none |
| 1.1(h) sign at `∞` | `T` | `ι_∞(δT) = T⁻¹`; `δ_∞(T⁻¹) = (−1)(−1)T⁻¹` | holds with `ε_∞ = −1` | none |
| 1.1(j) order bound, supports | `n = 0`; `1/(1 − pT)` | `a = 0` serves; support `1` (zero for `|i| > n − 1`), not `0` (`n = 2`, `i = 1`: `p ≠ 0` mod `p²`) | holds | none |
| 1.1(k)(ii) | `j = 0`, `g = 1`; general `j` | both `ι_v(1)` in the tail of order `0`; prescriptions `i < j` and `i > −j` overlap exactly on the window and cover `ℤ` iff `j ≥ 1` | holds; `j > 0` needed | none |
| 1.1(k)(iii) | `p = 2`, `n = 1`, `b = T`, `j = 2`, `x = (1, 0)`; index algebra | both sides `(0, 0, 1)`; `(ι_∞b·σx_∞)_{−i} = Σ_k b_{i−pk} a_W((x_∞)_{−k})`; `|i − pk| > (p − 1)j ≥ cn` for `|k| ≥ j` | holds | none |
| 1.1(l) | `p = 3`, `ℤ/9`; `p = 0` | `D(3, 0) = 0`; the lift condition is then `σ(x) = 1`, only in the zero ring | holds (vacuous at `p = 0`) | none |
| 1.2(b), (c) | `A = 𝔽_p` | `S = 𝔽_p[X]`, `ker δ = (X²)`; `x − i(x(0)) ∈ uS` from (b) with `f = id`, `g = i∘ev_0` | holds | none |
| 1.2(e) jets | `m = 0, 1`; `ℤ[x]/(2x)`; the preimage of `I/I^m` in `P/(X)^m` | `0`, `R`; `ℤ ⊕ (ℤ/2)x`; it is `(X)/(X)^m` because `R` injects for `m ≥ 1` | holds | none |
| 1.2(f) | `ℤ`, `f = 2`; zero ring | `𝔽_2 ⊗ f = 0`; hypothesis empty, `M = N = 0` | holds | none (N04) |
| 1.2(g) | `A = R × R`, `ε(x) = 0` | `(x)^m = (x)`, `x ↦ 0` in every jet, fibre `k × k` | domain hypothesis needed | none |
| 1.2(i), (j) | `𝔾_m` over `ℤ`: `(ℤ_5, (5))`, `(ℤ, (5))`; `p = 0` | units lift; `2 ∈ 𝔽_5^×` has no lift from `{±1}`; `(R, nilradical)` henselian | holds | none |
| 1.5 box algebra; `exists_basis_boxMonomials` | `p = 1`, `a = 1`; `p = 0`; `I = ∅`; `ℤ/4`, `a = 0`; two variables; zero-divisor coefficients | `R[x]` not of rank `1`; `Fin 0` index against `R[x]/(1 − ax)`; `R`, one monomial; roots `0, 2`; `x₁⁴ = x₁`, four maps to `𝔽_4`; `S(g_i, g_j) = L_j g_i − L_i g_j`, leading monomials `lm(L_j)x_i^p ≠ lm(L_i)x_j^p` because the `g` are monic | holds for `p > 1` over every commutative ring; README and Lean agree | none |
| 1.6 derivations | `T d/dT` on `Σ p^m T^m`; `d/dT` | `Σ m p^m T^m = pT/(1 − pT)²`; `p/(1 − pT)²` | holds | none |
| 2.3(b) | `𝔾_a`, `𝔾_m` over `𝔽_p` | `V = 0`; `V∘Fr = Fr`, so `V = id` after cancelling | holds | none |
| 2.3(h) totality Check | `R = S = 𝔽̄_p[w]/(w^p)`, `v = w^(p−1)` | `w·v = 0`, `v ≠ 0` | Check needs `R` a field | C02 |
| 3.4 headline over `𝔽_p` | counting | `|E| = pⁿ|A|`, `|im pc| = pⁿ|A|/|A| = pⁿ` | `pc` onto, consistent | none |
| 3.4(a) | `0 → 𝔾_a → 𝔾_a²`; `0 → 𝔾_a → 𝔾_a` | `2 + 0 ≠ 1`, `g` not smooth; `1 + 0 = 1`, smooth | dimension hypothesis needed | none |
| 3.4(d) | functional for exponent `b` on `w^d`, `|d| ≤ |b|` | `∏ b_j!` at `d = b` (nonzero as `b_j < p`), `0` otherwise; needs only `Δ`, `e` algebra maps and `1 ∉ span(w_i)` (from `e`) | holds; maximal-degree term kills a relation | none |
| 3.7 rigidity, (b) | `D = V_E − E(V)` | lies over `0`, restricts to `−V(u_V)` on vectors; rigidity gives `D = 0`, `u_V = 0` | holds | none |
| 3.7 first Check | `y² = x³ + x` over `𝔽_5` | 4 points, trace `2`, `ker V(𝔽_5) = 0`, so `ker F` is not `μ_5` | parenthesis false | R01 |
| 3.7 last Check | `N = ker F_{A^∨}` | `N^D = ker V`, `ω_N = ω_{A^∨}`; Milne's map is Verschiebung minus Frobenius, here Frobenius minus `M` | holds up to the sign stated | none |

**Duplication audit.** Mathlib and Tau Ceti were searched by object for the box algebra (only the case `α_p`, `TauCeti.AlphaP.powerBasis`, and the general standard-monomial basis, both cited), for weak completions (cited), Frobenius lifts (cited), the Witt-vector clauses (cited) and henselian lifting (C01). A search of the pins by the constants and docstrings of the three Lean declarations returns unrelated statements only. No statement of this package is stated by a roadmap on main; the comparisons name the nearest ones.

Overlap check: read GroebnerGeometry, ComprehensiveGroebnerSystemsAndCovers, GroebnerEliminationAndBezout, DivisorClassesOnSurfacesOverFiniteFieldsPartII, DivisorClassesOnSurfacesOverFiniteFieldsPartIII; nothing shared (GroebnerEliminationAndBezout owns the coprime-leading-monomial criterion over rings without zero divisors, which 1.5 does not use: it computes the remainder directly for monic generators over every ring; commutative groups over a field and their Lie algebras are owned by DivisorClassesOnSurfacesOverFiniteFieldsPartII and cited).

**Downstream use.**
- Downstream use: the Artin–Schreier sequence of 3.4 (the filed headline), 7 clauses: abelian scheme over `Spec k` → AbelianDualityAndLifting §1.1 (a); universal vector extension of rank `n` → AbelianDualityAndLiftingPartII §1.2 (c); `p = 0` in `R`, `t = Frob∘s` → 2.3 preamble; points `A(t)`, `E(s)` → Conventions of AbelianDualityAndLifting; `ṽ` → 2.3(i); `pc` → 2.3(h); strictly henselian → `TauCeti.IsStrictlyHenselianLocalRing`. Not statable in Lean at the pins (carriers absent), as the docstring says.
- Downstream use: the sequence of 3.7, 6 clauses: abelian scheme over `S` → `TauCeti.AlgebraicGeometry.AbelianScheme`; `E(A)` and `V(ω_{A^∨})` → AbelianSchemesAndArithmeticModuli §A4.2; `A^(p)`, relative Frobenius → `AlgebraicGeometry.Scheme.relativeFrobeniusCommGrpHom`; Verschiebung → AbelianDualityAndLifting §3.5 (a); smooth, surjective → Mathlib; strictly henselian points → Tau Ceti.
- Downstream use: the box basis of 1.5, 4 clauses: polynomial ring and quotient → Mathlib; the ideal → `boxIdeal`; basis → `Module.Basis`; index `I → Fin p` → Lean signature. Stated and elaborated.

Source independence: 12 passages compared with 4 sources (the sampled sections against the 18 formal-library files read, Milne III §5, Asok §§3–4, the manuscript's §§1.2 and 13), none shared: the README is prose and the library is Lean code, and no sentence of Milne, Asok or the manuscript recurs; largest share OAI26lib, 43 of 53 locators; contents compared with OAI26lib's folders: independent (Layer 1 draws on LaurentSeries, WeakCompletion and two CrystallineCohomology files, Layer 2 on WeakCompletion, InfinitesimalLifting and CrystallineCohomology; the order 1.5 → 2.3(h) → 3.4 and 1.6 → 1.1(c) is forced by the needs). The Lean file's names and statement differ from the library's `Box.lean` (index `I → Fin p` against a structure `Box`, an existence statement against a definition).

Research link: the sequence of 3.4 is a step of the formal proof, in OpenAI's 2026 collection, that the Birch–Swinnerton-Dyer formula over global function fields follows from finiteness of one primary part of `Ш`; the nearest published statement is Milne 2006, III Theorem 5.1. Rests on the README's Summary and on OAI26lib and MilneADT as read.

Scope: in scope by a maintainers' decision — Decision 1, "Roadmaps whose headline targets and central notions are carried", meets the published-mathematics test for OAI26lib (unrefereed Lean development, which carries 3.4 and the box algebra). Field: arithmetic geometry. No source is the pull-request author's. Fit: uses Tau Ceti's weak completions, Witt vectors, abelian schemes. 3.7 is this roadmap's own general form (see the human reviewers).

Filed text: 4 sections compared (§§1–4 of board issue 45401, with its scope, ownership and notation paragraphs); departures: none. The filed §4(c) is carried as 1.5 with the same statement and another complete route; the filed citation of Jouanolou's device follows the statement to its home, SchemeAndStackFoundations Layer 4; the filed labels "Addition 8" and "(A3)" follow the statements to their homes by title; statuses T1 and T2 and "T2 given the class of AbelianDualityAndLifting §3.5(c)" are as filed. Beyond the filed text: 1.2(j), 1.6, 3.7, the Checks, the comparison of 3.7 with 3.4.

## Not verifiable

- The package READMEs of AbelianDualityAndLifting, AbelianDualityAndLiftingPartII and NeronModelsAndHeights: this checkout holds their accepted designs only, and no head is listed for their packages. The citations were resolved against the designs; ids and clause letters agree there.
- The units that those three roadmaps add to SchemeAndStackFoundations Layer 3, NeronModelsAndSemistableAbelianVarieties Layer 1, AdicSpacesPartIV Layer F1 and PadicDifferentialEquationsAndRigidCohomology Layer RD.3: not on main; read only as their designs describe them.
- Jou73, Lemme 1.5: paywalled, recorded as uncertified; the locator is the one Asok09 gives.
- OAI26lib files not opened, so their declaration names are unchecked: LaurentSeries/Basic, GW, Ops, WDefs, Witt, Lang, Periodic, Completion, Local; WeakCompletion/Tester, Descend, HomTan, Fro, HomFrob, HomVersch; InfinitesimalLifting/MapOver; CrystallineCohomology/VerschCart, Here, UVDim, TanI, Coord, TanBasis, TanBasisLift, ExactCriterion, KernelAlgebra, KernelRank, Primitive, LinearInd, FullSolution, ASField; Assembly, VerschSpec, LieAlgebras/BC and the support modules. Nothing of the library was built: that Lean accepts its proofs is the repository's account.
- Ownership against open pull requests was checked for the closest roadmaps named above and by searches of main, not by reading every open head.

## Source issues

- none

## For the human reviewers

- Scope: 3.7 (a Summary headline) is not in the formal development; its route is written in the README (lines 1180–1212). I searched for no refereed statement of it; the nearest read is MilneADT III Theorem 5.1, for finite groups of height one.
- Scope: the headline of 3.4 rests on OAI26lib alone, a machine-written, unrefereed Lean library (`packages/CrystalsAndSyntomicWindows/sources.toml`, entry OAI26lib); Decision 1 was applied.
- Licence: the filed text reports that the repository's Apache-2.0 licence file has its copyright placeholder unfilled; MilneADT is read from the author's page under CC BY-NC-ND 2.5.
- Order: three suppliers (AbelianDualityAndLifting, AbelianDualityAndLiftingPartII, NeronModelsAndHeights) exist only on the board; this package cannot be ported before they reach the roadmap repository.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "2056722a6cb292989dd240a3503b91b2433dc3dc", "job": "REV-PKG-CrystalsAndSyntomicWindows", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x73"} -->
