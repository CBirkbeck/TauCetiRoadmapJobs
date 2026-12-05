# Review of JetSchemesAndArcSpaces (pull request #3792 at 9ef875f)

**Verdict:** needs changes

**Summary.** Needs changes. There are four errors in the mathematics. The truncated Hasse–Schmidt algebra imposes the Leibniz rule above order `m`, so it is not the jet algebra. The complete-intersection criterion of 6.2, which `Suggested.lean` states as a headline, is false for regular sequences in the polynomial ring. The fibre lemma of 7.3 and the contact-locus statement of 7.2 drop hypotheses that their sources need. On the Lean and supplier side, `Suggested.lean` rests on thirteen definitions and instances whose body is `sorry`, and the README cites about fifteen Tau Ceti declarations that the pinned Tau Ceti does not have, including the generality behind 1.1's definition. Four further findings: the discrepancies of 7.4 duplicate MultiplierIdealsOfPairsAndPointSeparation §9.10a on main, the overview's regular-sequence claim and the Check on `J_m(ℙ¹)` are false, and no target in the layers carries a locator. There are eleven small corrections and four format notes, and one item (a source I could not read) is left to the human reviewers.

## R01 (P1) — `Suggested.lean` rests on thirteen definitions and instances whose body is `sorry`, so most of its statements assert nothing checkable

An implementer cannot prove a statement about `sorry` data, and a statement that becomes true for a suitable choice of a `sorry` body tests nothing. The following have `sorry` as their body: `HasseSchmidtDerivation.equivAlgHom` (line 71), the instances `finite_X_pow` and `projective_X_pow` (81, 86), `jetAlgebra.homEquiv` (127), `jetAlgebra.hasseSchmidtAlgEquiv` (134), `hasseSchmidtArcAlgebra.homEquiv` (140), `jetAlgebra.ofBase` (153), `jetAlgebra.truncation` (157), `jetAlgebraMvPolynomialEquiv` (179), `jetScheme`, `jetScheme.toBase`, `jetScheme.proj` and `jetScheme.truncation` (245–257). `jetCoord` (147) and `jetList` (287) are defined through these. As a result the statements of 2.1, 2.2, 2.3, the truncation half of 3.3, 4.1, 4.3 and 6.2 are all about `sorry` data. The module docstring says so itself (lines 27–28).

None of the following repairs proves a target:

- **The two instances.** They have one-line bodies at the pinned Mathlib, `(Polynomial.monic_X_pow N).finite_adjoinRoot` and `Polynomial.Monic.free_adjoinRoot`. Both elaborate against the file.
- **The jet coordinates.** `jetCoord m f k` has a real body at the pin: Tau Ceti's `WeilRestriction.universalCoefficient`, applied to the "coefficient of `uᵏ`" functional on `R[u]/(u^(m+1))` and to `1 ⊗ f` (this type-checks against the file).
- **The jets of 6.2.** These can be defined directly in `MvPolynomial (σ × Fin (m + 1)) K` as the coefficients of `f_j(∑ₖ X (i, k) uᵏ)`. That needs no jet algebra.
- **The universal properties and presentations.** These become theorems (`Nonempty (… ≃ …)`, or `∃ e, …` fixing the generators, as `jetAlgebra_one_equiv_symmetricAlgebra` already does). Alternatively, give them real bodies from Tau Ceti's `WeilRestriction.tensorHomEquiv`, `WeilRestriction.map` and `AdjoinRoot.algebraTensorAlgEquiv`.
- **The jet scheme.** The jet scheme of a non-affine scheme has no carrier at the pins. Name the 4.1 and 4.3 headlines in the module docstring as not statable, and remove `jetScheme` and its companions.

## R02 (P1) — The truncated Hasse–Schmidt algebra imposes the Leibniz rule in every degree, so it is neither Vojta's algebra nor isomorphic to the jet algebra

1.1 (line 165) calls `hasseSchmidtAlgebra R A m` "Vojta's algebra of Hasse–Schmidt derivations of order `m`, whose `T`-points are `HasseSchmidtDerivation R A T m`". The Lean definition does not have that property.

- **What the Lean imposes.** `hasseSchmidtRelations` (lines 106–112) contains the Leibniz relation for every `k : ℕ`, and `hasseSchmidtAlgebra` (116–118) also sets `X (a, k) = 0` for `k > m`. Together they force `∑_{i+j=k} X(a,i) X(b,j) = 0` for `m < k ≤ 2m`.
- **The witness.** For `A = R[x]`, `m = 1`, `k = 2` and `a = b = x`, this says `X(x,1)² = 0`. I checked in Lean that `X(x,1) · X(x,1)` lies in the defining ideal. `X(x,1)` is not zero there: the point `a ↦ a(0) + a′(0)ε` with values in `R[ε]/(ε²)` sends it to `ε`.
- **Consequences.** In `jetAlgebra R R[x] 1 = R[x⁽⁰⁾, x⁽¹⁾]`, for `R` a field, there is no nonzero nilpotent. So `jetAlgebra.hasseSchmidtAlgEquiv` (line 134) has no inhabitant. The `T`-points are not the order-`m` derivations of 0.2, whose Leibniz rule stops at `k ≤ m` (line 65). The last Check of 1.1 also depends on this: with the present relations it computes `ℚ[t][s]/(s²)`, not `ℚ[t][s]`.
- **The source.** Vojta, Definition 1.3, relation (1.3.1c), imposes the Leibniz rule only for `k = 0, …, m`.

Repair: in the order-`m` algebra, restrict the Leibniz clause to `k ≤ m`. Keep the unrestricted relations for `hasseSchmidtArcAlgebra`, where they are right. Write "for `k ≤ m`" in 1.1.

## R03 (P1) — The complete-intersection criterion of 6.2 is false: the expected dimension does not make the jets a regular sequence in the polynomial ring

6.2 (lines 674–676) says that `jetList k f m` "is a weakly regular sequence … in the listed order and in every order, if and only if `dim J_m(X) = (m+1)(N − r)`". `jetList_isWeaklyRegular_iff` (line 294) states the listed-order version.

- **Counterexample.** Take any field, `N = r = 3` and `f = (xz, yz, z − 1)`. The ideal is `(x, y, z − 1)`, so `X` is a reduced point of dimension `0 = N − r` and `J_m(X)` is a point for every `m`: the right-hand side holds. The list begins `x⁽⁰⁾z⁽⁰⁾, y⁽⁰⁾z⁽⁰⁾, z⁽⁰⁾ − 1`. Here `y⁽⁰⁾z⁽⁰⁾` is a zero divisor modulo `x⁽⁰⁾z⁽⁰⁾`, since it multiplies `x⁽⁰⁾ ∉ (x⁽⁰⁾z⁽⁰⁾)` into that ideal. So the left-hand side fails, for every `m`.
- **"In every order."** Listing `(z − 1, xz, yz)` makes the listed order regular, but other orders still fail.
- **The justification.** 6.2 justifies the criterion by unmixedness. That argument holds in local rings. In the polynomial ring it gives regularity only after localizing at the primes that contain the jets.
- **Where else.** The same claim is in the overview (lines 24–26) and in 6.2's first Check (line 697). This `X` is smooth, so it is also a counterexample to that Check.

What is true: the following three conditions are equivalent, and each is equivalent to `dim J_m(X) = (m+1)(N − r)`:

- the first Koszul homology of the jets vanishes;
- the Koszul complex is acyclic in positive degrees;
- the jets form a regular sequence in the local ring at every point of `J_m(X)`.

Weak regularity in a given order is sufficient (Tau Ceti `koszulComplex.exactAt_of_isWeaklyRegular`), but not necessary. Restate the headline and the overview with one of these conditions, keep weak regularity as a one-way statement, and change the Check to match.

## R04 (P1) — About fifteen Tau Ceti files and declarations that the README cites as supplied are missing from the pinned Tau Ceti, including the generality that 1.1's definition rests on

**The generality of 1.1.** 1.1 defines the jet algebra of every `R`-algebra, on the ground that Tau Ceti's Weil restriction "takes an arbitrary algebra" (lines 155–158). The pinned Tau Ceti is the same commit as the content repository's main. There, `TauCeti.Algebra.WeilRestriction A B C` requires `[FinitePresentation B C]` (Tau Ceti `RingTheory/WeilRestriction/Basic.lean`). The Lean therefore adds `[Algebra.FinitePresentation R A]` (line 99). The README's generality (Convention 3, 1.1, and 1.5's arc algebra of an arbitrary `A`) is no longer the Lean's.

**What the pin lacks.** None of the following exists at the pin:

- `WeilRestriction.instFiniteType`;
- `RingTheory/WeilRestriction/TensorProduct.lean` (`tensorAlgEquiv`);
- `RingTheory/WeilRestriction/Etale.lean` (`instFormallyEtale`, `instEtale`, `instFormallyUnramified`);
- `AdjoinRoot.tensorXPowAlgEquiv`, `AdjoinRoot.free_X_pow`, `AdjoinRoot.finite_X_pow`;
- `RingTheory/PowerSeries/Jet.lean` (`PowerSeries.jet`, `eq_of_forall_jet_eq`, `exists_forall_jet_eq`);
- `Algebra/AlgebraicGroup/LoopGroup/Jet.lean` (`jetHopfAlgebra`, `jetPointsMulEquiv`, `jetTruncation`, `jetProjection`, `positiveLoopHopfAlgebra`, `positiveLoopPointsMulEquiv`, `positiveLoopEvalZero`, `constantPositiveLoop`);
- `RingTheory/FittingIdeal/KaehlerDifferential.lean`;
- `AlgebraicGeometry/FunctorOfPoints/Moduli/WeilRestriction.lean` (`weilRestrictionCorepresentableIso`, `weilRestrictionDualNumberAffineLineIso`).

**What refers to them.** The following all refer to objects the pin does not have:

- Convention 1's "definitional" identification with `jetHopfAlgebra`;
- 1.5's comparison with `positiveLoopHopfAlgebra`;
- 5.1's identification of the Hopf algebra of `J_m G`;
- the Check of 1.2;
- the overview's "Tau Ceti's jet groups … which it extends" (lines 33–34).

Smallest change:

- Cite only what the pin has: `WeilRestriction`, `homEquiv`, `tensorHomEquiv`, `baseChangeAlgEquiv`, `map`, `map_surjective`, `instFinitePresentation`, `instFormallySmooth`, `instSmooth`, `AdjoinRoot.algebraTensorAlgEquiv`, and Mathlib's `Polynomial.Monic.finite_adjoinRoot` and `Polynomial.Monic.free_adjoinRoot`.
- Make the rest targets here.
- For the jet algebra, either define it for arbitrary `A` by the corrected Hasse–Schmidt presentation (Vojta needs no finiteness) and prove that it agrees with the Weil restriction for finitely presented `A`, or state the finite-presentation hypothesis throughout Layer 1 and 1.5.

## R05 (P2) — The Denef–Loeser fibre lemma in 7.3 omits the bound on how far the image arcs meet the singular locus of `X`, and is false without it

7.3 states the lemma "for `e ≥ 0` and `m ≥ 2e`", concluding that the map from `π_m(Cont^e(Jac_g))` to its image "is a piecewise trivial fibration with fibre `𝔸^e`" (lines 767–771).

- **Counterexample.** Take `X` the nodal cubic `y² = x²(x+1)` and `g : 𝔸¹ → X` its normalization `t ↦ (t² − 1, t(t² − 1))`. `g` is unramified, so `Jac_g = 𝒪` and `Cont⁰(Jac_g)` consists of all arcs. With `e = 0` and any `m`, the constant `m`-jets at `t = 1` and `t = −1` both map to the constant jet at the node. The fibre has two points, not the single point `𝔸⁰`.
- **The sources.** Denef–Loeser, Lemma 3.4, restricts to arcs whose image lies in `L^{(e′)}(X)` and needs `n ≥ 2e` and `n ≥ e + c·e′`. Ein–Mustaţă 2009, Theorem 6.2, works on `Cont^e(Jac_g) ∩ g_∞^{-1}(Cont^{e′}(Jac_X))` with `m ≥ max{2e, e + e′}`.

Repair: add the `e′` condition and the bound, as in Theorem 6.2. 7.5's route already makes `Jac_X` invertible, so it is not affected once 7.3 carries `e′`.

## R06 (P2) — The contact loci of a simple normal crossings divisor in 7.2 need not be irreducible

7.2 says that `Cont^ν(E)` "is empty unless `⋂_{νᵢ>0} Eᵢ ≠ ∅`, and otherwise is an irreducible cylinder of codimension `∑ᵢ νᵢ`" (lines 753–754).

- **Counterexample.** On `Y = 𝔸²`, take `E₁ = {y = 0}` and `E₂ = {y = x² − 1}`. Both are smooth and they meet transversally at `(±1, 0)`. For `ν = (1, 1)`, `Cont^ν(E)` lies over these two points and is the disjoint union of two cylinders of codimension 2.
- **The source.** Ein–Lazarsfeld–Mustaţă 2004 get irreducibility only after arranging that every nonempty intersection of the `Eᵢ` is connected (Introduction, before Theorem A).

Repair: say that `Cont^ν(E)` is a cylinder of codimension `∑ νᵢ`, fibred with irreducible fibres over `E_J° = E_J ∖ ⋃_{i∉J} Eᵢ` with `J = {i : νᵢ > 0}`, and hence irreducible exactly when `E_J` is. Alternatively, assume the intersections connected.

## R07 (P2) — Discrepancies already have an owner on main, MultiplierIdealsOfPairsAndPointSeparation §9.10a, and 7.4 defines them again

**What 7.4 does.** It defines `a(E; X)` as the coefficient of `E` in `K_{Y/X}` for normal `X` with `ω_X` invertible, and proves it independent of `Y` (lines 784–790). The scope section claims "the Gorenstein-case discrepancy vocabulary" and says that pairs, klt and lc "lie outside this roadmap", without naming an owner (lines 886–902).

**The owner on main.** MultiplierIdealsOfPairsAndPointSeparation is on main (`TauCetiRoadmap/RiemannHypothesisForDirichletLFunctions/MultiplierIdealsOfPairsAndPointSeparation/README.md`, §9.10a). It defines `a(E; X, Δ)` for every normal variety over a field of characteristic zero with `K_X + Δ` ℚ-Cartier, and proves that it is independent of the model. `a(E; X)` is `a(E; X, 0)`. A roadmap on main is the earlier owner.

Repair:

- In 7.4, cite §9.10a for the discrepancy and its independence of the resolution.
- Define canonical singularities and the minimal log discrepancy on it; §9.10a has neither.
- In the scope section, name that roadmap as the owner of pairs, klt and lc pairs, and multiplier ideals.

## R08 (P2) — The overview's regular-sequence claim omits that the jet must lie on `J_m(V(f))`

The overview (lines 22–24) says that if `f₁, …, f_r` have independent differentials at `x`, then their jets "have independent differentials at every jet over `x` and form a regular sequence there". Counterexample: for `f = x − 1` on `𝔸¹` at `x = 0`, `df ≠ 0`, but at the zero jet `f⁽⁰⁾ = x⁽⁰⁾ − 1` is a unit. So the jets generate the unit ideal of the local ring, and they are not a regular sequence. 6.1 has the right hypothesis ("if `γ ∈ J_m(V(f))` and `R` is a field"). Repair: write "at every jet over `x` lying on `J_m(V(f))`, over a field".

## R09 (P2) — No target in Layers 0–7 carries a locator, so no result can be checked against a source where it is stated

A reader cannot see where a statement comes from or which hypotheses its source uses. The missing hypotheses of 7.2 and 7.3 above are exactly what locators would have shown. The only theorem numbers in the README are in the References (Mustaţă's Theorem 0.1, Denef–Loeser's Lemma 3.4, Kollár–Mori 5.10 and 5.24, and three Stacks tags); the layers name authors at most.

Repair: put the locator at each claim. From the texts:

- 1.1: Vojta, Definition 1.3 and Proposition 1.6.
- 1.3: Vojta, Theorem 3.6 and Lemma 4.2.
- 2.1: Vojta, (1.4).
- 2.3: Mustaţă 2001, Lemma 1.2.
- 3.1: Vojta, Proposition 5.1.
- 3.2: Vojta, Lemma 3.3 and Theorem 3.6.
- 3.3 and 4.3: Vojta, Proposition 5.10 and Corollary 5.11; Ein–Mustaţă 2009, Corollary 2.11.
- 4.1: Vojta, Theorems 4.3 and 4.5 and Proposition 4.6.
- 4.4: Ein–Mustaţă 2009, §3, (3.1).
- 6.3: Mustaţă 2001, Propositions 1.4–1.7.
- 7.1 and 7.2: Ein–Lazarsfeld–Mustaţă 2004, §1 and the Introduction.
- 7.3: Denef–Loeser, Lemma 3.4; Ein–Mustaţă 2009, Theorem 6.2.
- 7.4: Ein–Mustaţă 2009, §7 and Corollary 9.3.
- 7.5: Mustaţă 2001, Theorem 3.3 (equivalent to Theorem 0.1); Ein–Mustaţă 2004, Theorem 1.3 with Remark 3.3. For the formula for minimal log discrepancies, Ein–Mustaţă 2004, Corollary 3.2, combined with the smooth case quoted there as Theorem 3.1.

## R10 (P2) — The Check on `J_m(ℙ¹)` gives charts of the wrong dimension

The Check of 4.1 (line 505) says that `J_m(ℙ¹_k/k)` "is covered by two copies of `𝔸^{2(m+1)}`". But `J_m(𝔸¹) = 𝔸^{m+1}` (3.1), so the charts are two copies of `𝔸^{m+1}`. The same Check calls `J_1` the total space of `𝒪(2)`, a surface, while `𝔸^{2·2}` has dimension 4. Repair: `𝔸^{m+1}`.

## C01 — `jetAlgebra.smooth` closes by `infer_instance`, so as a target it asks for nothing

It follows from Tau Ceti's `WeilRestriction.instSmooth` together with the file's instances; I checked this by elaboration. 3.2 itself calls it Tau Ceti's instance. Either mark it as a sanity check or drop it from the Lean file.

## C02 — ReductiveGroupsPartII RG2.3.7 does not consume this roadmap

The overview (lines 35–37), Downstream consumers (873–874) and the supplier contracts (965–966) say that RG2.3.7 uses the jet schemes built here. On main, *finite-level-jet-realizations* builds its own equal-characteristic jet schemes, "derived here from *weil-restriction-representing-algebra*", and cites no jet roadmap. In any case, a roadmap on main cannot consume an open one.

Suggested wording: for a constant affine model `X ×_κ κ⟦π⟧`, RG2.3.7's `i`-th realization agrees with `J_{i−1}(X/κ)` of 4.1. This could be a comparison target here. Drop "supplies … that RG2.3.7 uses" and "consumer of Layer 4".

## C03 — CohomologyOfGroupSchemesAndCurrentAlgebras is listed among the supplier contracts although nothing is taken from it

The subsection sits under "Exact supplier contracts" although it says "Nothing is taken from it" (lines 994–999). As a result the dependency tooling lists that roadmap as a supplier that must merge first. "Downstream consumers" calls it a consumer, but at its head its Layer 5 consumes Tau Ceti's jet Hopf algebras and names this roadmap only in its scope section. Move the paragraph to Scope and ownership.

## C04 — FunctorOfPoints on main owns two inputs that 4.1 and 2.1 prove again

- **4.1.** FunctorOfPoints §7.4 proves that Weil restriction along a finite projective algebra preserves Zariski sheaves and open subfunctors. These are the two steps of 4.1 (lines 478–483).
- **2.1.** FunctorOfPoints §5.2, `tangentBundleIso`, identifies `A ↦ X(A[ε])` with `Spec_X Sym Ω` over an affine base. This is the scheme-level half of 2.1 and of headline (2).

Cite both sections.

## C05 — Ishii 2007 does not treat jet schemes over an arbitrary base

The References (line 1021) cite it for "jet schemes over an arbitrary base", but it works over an algebraically closed field, with schemes of finite type (§1 conventions, Theorem 2.2). The construction over an arbitrary base is in Vojta, Theorems 4.3 and 4.5.

## C06 — Layer 7 and headline (5) are stated over any field of characteristic zero, while the sources assume it algebraically closed

Line 737 works over any field of characteristic zero. The sources assume an algebraically closed field: Mustaţă 2001 (Introduction), Ein–Mustaţă 2009 (§2), Ein–Mustaţă 2004 (§2, over ℂ), and Ein–Lazarsfeld–Mustaţă 2004 (§1, over ℂ). I expect the statements to survive base change to `k̄`, but the README has no step for it, and an integral `X` need not be geometrically integral. Either add the base-change step as a target or restrict to algebraically closed `k`.

## C07 — The node Check of 7.5 uses a curve that is not a variety

The Check (line 854) uses `xy = 0`, which is reducible. Under Convention 8 it is not a variety, so it lies outside the theorem. The nodal cubic `y² = x²(x+1)` makes the same point: it is not normal, and the fibre of `J_1` over the node is `𝔸²`, of dimension `2 = (1+1)·1`, so `J_1` is reducible.

## C08 — The Mathlib contract rests on an open Mathlib pull request

The contract (lines 928–929, also line 710) names `IsCompleteIntersectionLocalRing` and `IsCompleteIntersectionLocalRing.isGorensteinLocalRing`, which are absent from the pinned Mathlib. 6.3 already has a definition that needs neither: Zariski-locally a complete intersection in affine space. Take the invertibility of `ω_X` from SchemeAndStackFoundations §2.19, `upperShriek_lci`.

## C09 — 5.2 does not name the providers of `𝕍(ω_G)` and `ω_G` over a general base

The pinned Tau Ceti has both: the relative spectrum of the symmetric algebra of a quasi-coherent sheaf (`AlgebraicGeometry/RelativeSpec/SymmetricAlgebra`, `relativeSpecSymmetricAlgebraHomEquiv`) and sheaves of differentials (`AlgebraicGeometry/Modules/Differentials`). 5.2 cites only the affine `AdditiveGroup.pointsMulEquiv`. Name them in 5.2's *Needs:* line.

## C10 — The module docstring gives a reason the pin does not support for not stating Layer 5

It says the Layer 5 statements are "carried by Tau Ceti's jet Hopf algebra in Tau Ceti `main`" (lines 36–37). The pin has no jet Hopf algebra. The reason to give is that the jet scheme of a non-affine group scheme has no carrier at the pins.

## C11 — The description is out of step with the head in three places

- It lists "jet groups (`LoopGroup/Jet`)" among the suppliers; they are not in the pinned Tau Ceti.
- It lists RG2.3.7 among the main suppliers, although the README treats it as a consumer, and it consumes nothing from this roadmap (C02).
- It says that CohomologyOfGroupSchemesAndCurrentAlgebras "consumes the jet group schemes"; that roadmap consumes Tau Ceti's jet Hopf algebras (C03).

Suggested replacement: "Main suppliers are Tau Ceti's `WeilRestriction` and Koszul complexes, Mathlib smoothness, ReductiveGroupsPartII RG2.0a, SchemeAndStackFoundations, ResolutionOfSingularitiesCharacteristicZero, AlgebraicModuliForArithmeticGeometry §9.10 and DeformationAndDerivedPatchingAlgebra §3.2; CohomologyOfGroupSchemesAndCurrentAlgebras and ElementaryGenerationOverLocalRings name Layer 5 only for their boundaries."

## N01 — `Suggested.lean` imports eleven `Mathlib.*` submodules (lines 1–11); the house form is the single line `import Mathlib`, then the `TauCeti.*` modules.

## N02 — Pull-request numbers appear in the README (lines 39, 710, 869, 875, 898, 928, 994); cite roadmaps by name and section.

## N03 — Many backticked names of this roadmap are declared nowhere (`homEquiv_comp`, `jetAlgebra.isLocalization_away`, `jetAlgebra.truncation_locallyTrivial`, `jetList_isWeaklyRegular_iff_koszul`, `jetScheme_irreducible_iff_canonical`, `arcAlgebra`, `arcSpace`, `denefLoeser_fibre`, `mld_eq_inf_jet_codim`, …); write them in prose as proposed names, or declare them.

## N04 — Process wording: "the pinned Tau Ceti does not yet" (Lean line 80) and "Tau Ceti `main`" (Lean lines 24–25, 79, 85, 97; README lines 933, 947).

## Questions for the author

- 3.2 says that for formally smooth `A` (no finite presentation) the truncations `jetAlgebra R A m → jetAlgebra R A (m+1)` are formally smooth, "proved from `homEquiv` and the square-zero lifting of 0.1". Lifting a point of `J_m` together with a square-zero thickening of the test ring needs more than surjectivity on points. Is the intended route the torsor of 2.3 under a projective `Ω_{A/R}`? I did not settle this.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result | Change |
|---|---|---|---|---|
| 0.1 truncated rings | `m = 0`; `u³ → u²`; `u³ → u` | kernel `T·u²`, `(u²)² = 0`; kernel `(u)`, `u·u = u² ≠ 0` for `T ≠ 0` | holds | none |
| 1.1 HS presentation (Lean) | `A = R[x]`, `m = 1`, `k = 2`, `a = b = x` | ideal contains `X(x,1)²` (Lean-checked); `J_1(𝔸¹) = R[x⁽⁰⁾,x⁽¹⁾]` has `(x⁽¹⁾)² ≠ 0` | fails | R02 |
| 1.1 Check `R = A = ℚ[t]` | Lean relations, `m = 1` | Leibniz `k = 2` gives `s² = 0`: `ℚ[t][s]/(s²)` vs claimed `ℚ[t][s]` | fails with present relations | R02 |
| 1.4 truncation, constant jets | `A = ℚ[x]/(x²)`, `J_1 → J_2` | `x0x1 = 0`, `2x0x2 + x1² = 0` ⇒ `x1³ = −2x0x1x2 = 0`; `x1³ ≠ 0` in `J_1` | holds | none |
| 2.2 triangular form | `x²`; `y² − x³`; `x^p` over `𝔽_p` | `2x0x2 + x1²`; `2y0y2 + y1² − 3x0²x2 − 3x0x1²`; `(x^p)⁽ᵖ⁾ = x1^p` | holds | none |
| 2.3 fibres of truncation | cusp, zero 1-jet; `xy = 0` with `x = y = u` | lifts `k²` (`f⁽²⁾ ≡ 0`); `(u+au²)(u+bu²) = u²` mod `u³` ⇒ empty | holds; Mustaţă Lemma 1.2 | none |
| 3.1 affine space | `𝔸¹`, any `m` | `J_m(𝔸¹) = 𝔸^{m+1}`; Vojta Prop 5.1 polynomial in `d_j x_i` | holds | none |
| 3.2 étale | `L/K` separable; `𝔽_p[x]/(x^p)`, `m = 1` | `J_m = L`; `p x0^{p−1} x1 = 0` ⇒ `𝔽_p[x0,x1]/(x0^p)` | holds; Vojta Lemma 3.3 needs only unramified | none |
| 3.3 local triviality | conic, `y ≠ 0`, `m = 0 → 1` | `2x0x1 + 2y0y1 = 0` ⇒ `y1 = −x0x1/y0`, one free coordinate, `d = 1` | holds; Vojta 5.10, EM09 Cor 2.11 | none |
| 4.1 Check `ℙ¹` | `m = 1` | charts `J_1(𝔸¹) = 𝔸²` vs claimed `𝔸⁴`; `𝒪(2)` total space is 2-dim | fails | R10 |
| 4.1 `isAffineHom_proj` | any `X → S` | Vojta Prop 4.6: `J_m(X/Y)` affine over `X` | holds | none |
| 4.4 arc space | `k[x]/(x²)` | `γ(x)² = 0` in `K⟦u⟧` ⇒ `γ(x) = 0`, one point; `J_1`: `x0 = 0`, `x1` free | holds; EM09 (3.1) | none |
| 5.1 jet groups | `GL_n`, `m = 1` | `GL_n(T[u]/u²) = 𝔤𝔩_n(T) ⋊ GL_n(T)` via `1 + uX` | holds | none |
| 5.2 kernels | `𝔾_m` over `𝔽₂`, `m = 2`; `𝔾_m`, `m = 0` | `{1,1+u,1+u²,1+u+u²}`, `(1+u)² = 1+u² ≠ 1` ⇒ `ℤ/4`; `V_1(T) = 1+uT ≅ T` | holds | C09 |
| 6.2 criterion (headline) | `f = (xz, yz, z−1)`, `N = r = 3` | RHS `dim J_m X = 0 = (m+1)·0` true; LHS fails: `y0z0·x0 ∈ (x0z0)`, `x0 ∉ (x0z0)` | fails | R03 |
| 6.2 Checks | node `m = 1`; cusp `m = 5` | three 2-dim components, regular; `12 − 5 = 7 > 6` | hold | none |
| 6.3 Mustaţă criteria | `A_1` surface `m = 1`; cubic cone `m = 2` | fibre `𝔸³`, `3 < 4`; fibre `𝔸⁶`, `6 = 3·2` ⇒ reducible | holds; Mustaţă Props 1.4, 1.7 | none |
| 7.1 cylinders | general | `codim = (m+1)n − dim B`, constant in `m` by `𝔸^n`-bundles; ELM §1 | holds | none |
| 7.2 SNC contact loci | `E₁ = {y=0}`, `E₂ = {y=x²−1}`, `ν = (1,1)` | `E₁ ∩ E₂ = {(±1,0)}`: two disjoint codim-2 pieces vs "irreducible" | fails | R06 |
| 7.3 fibre lemma | normalization of nodal cubic, `e = 0` | `Jac_g = 𝒪`; constant jets at `t = ±1` share image: fibre 2 points vs `𝔸⁰` | fails | R05 |
| 7.4 discrepancies | cone over degree-`d` plane curve | `K_Y = (π*K + 2E₀ + π*X − dE₀)|_Y` ⇒ `a = 2 − d`: `0` (`d=2`), `−1` (`d=3`) | holds | R07 (owner) |
| 7.4 Jacobian identity | normal lci, resolution `g` | image of `g*Ωⁿ_X` in `ω_Y` is `Jac_g ω_Y = Jac_X 𝒪_Y · 𝒪(−K_{Y/X}) ω_Y` | holds; EM09 Cor 9.3 | none |
| 7.5 mld formula | `X ⊂ A` lci codim `c` | EMY gives `inf_m((m+1)N − dim − c(m+1)) = inf_m((m+1)n − dim π_m^{-1}W)`; EM04 Cor 3.2 | holds | R09 (locator) |
| 7.5 Checks | `A_1`; cubic cone; node | irreducible; `J_2` reducible, `a = −1`; node not integral | hold; node outside hypotheses | C07 |
| Headline (1) | `𝔸^N`; smooth curve | `J_m(𝔸^N) = 𝔸^{N(m+1)}`; relative dim `d(m+1)` | holds; Vojta 5.10–5.11 | none |
| Headline (2) | `R[x]/(f)` | `J_1 = V(f, ∑∂f/∂xᵢ xᵢ⁽¹⁾) = Spec Sym Ω`; Vojta (1.4) | holds | none |
| Headline (3) | any `G`, square-zero `(u^{m+1})` in `T[u]/(u^{m+2})` | kernel `Hom(e*Ω_G ⊗ T, T) = 𝕍(ω_G)(T)` | holds | C09 |
| Headline (4), first sentence | `f = x − 1`, `x = 0`, zero jet | `df ≠ 0`; `f⁽⁰⁾ = x0 − 1` unit ⇒ quotient 0, not regular | fails | R08 |
| Headline (5) | `x² + y² = 0` over ℝ | integral, not normal; `J_1` has 2 components (one over origin) | consistent; sources over `k̄` | C06 |
| 2.4 `Δ_j` | `∑ a_k (u+ε)^k` | coefficient of `uˡεʲ` is `C(l+j, j) a_{l+j}`; over `𝔽_p` `Δ₁ᵖ = 0` | holds | none |
| Lean instances `finite_X_pow`, `projective_X_pow` | one-line probe | `Polynomial.Monic.finite_adjoinRoot`, `free_adjoinRoot` close them | sorried data | R01 |
| `jetAlgebra.smooth` | `infer_instance` probe | closes | padding | C01 |

- Source locators checked against the text: about 35 (Vojta Def 1.3, Prop 1.6, Lemma 3.3, Thm 3.6, Lemmas 4.1–4.2, Thms 4.3, 4.5, Prop 4.6, Ex 4.13, Props 5.1, 5.9, 5.10, Cor 5.11; Mustaţă 2001 Thm 0.1, Lemma 1.2, Props 1.4–1.7, Thm 3.3; Ein–Mustaţă 2004 Thms 1.1, 1.3, 3.1, Cor 3.2, Rem 3.3; Ein–Mustaţă 2009 Cor 2.11, (3.1), Prop 4.1, Thm 6.2, Thm 7.4, Cor 9.3; ELM §1 and Introduction; Denef–Loeser Lemma 3.4; Ishii §1, Thm 2.2).
- Library declarations opened at the pins: Tau Ceti `WeilRestriction` (Basic: the `FinitePresentation B C` binder, `homEquiv`, `tensorHomEquiv`, `baseChangeAlgEquiv`, `map`, `map_surjective`, `instFinitePresentation`, `universalCoefficient`), `instFormallySmooth`, `instSmooth`, `AdjoinRoot.algebraTensorAlgEquiv`, `WeilRestriction.pointsMulEquiv`, `instHopfAlgebra`, `congruenceQuotientEquiv`, `AdditiveGroup.pointsMulEquiv`, `koszulComplex`, `homologyZeroEquivSpan`, `exactAt_of_isWeaklyRegular`, `MvPolynomial.hasseDeriv`, `eval_add_eq_finsum_hasseDeriv`, `TauCeti.fittingIdeal`, `relativeSpecSymmetricAlgebraHomEquiv`, Cohen–Macaulay lemmas. Mathlib: `Polynomial.Monic.finite_adjoinRoot`, `free_adjoinRoot`, `Scheme.LocalRepresentability.isRepresentable`, `AffineTransitionLimit`, `smoothLocus`. Absent at the pin: the 15 files and names listed in R04.
- Cross-roadmap citations resolved: 22, all found (SchemeAndStackFoundations §§0.7, 0.9, 0.16–0.18, 2.6, 2.19, 2.20, 4.11, 4.17, with `affine_transition_limits`, `upperShriek_lci` and the Cohen–Macaulay names; ReductiveGroupsPartII RG2.0a.1 with both tags, RG2.3.7; ResolutionOfSingularitiesCharacteristicZero §5.1, §5.2; AlgebraicModuliForArithmeticGeometry §9.10; DeformationAndDerivedPatchingAlgebra §3.2; CrystallineCohomologyPartII §5.9; ReductiveGroups Layer 5; the open CohomologyOfGroupSchemesAndCurrentAlgebras and ElementaryGenerationOverLocalRings at their heads).
- Dependency check output: `depcheck: 51 roadmaps, 230 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean`: 23 warnings, all "declaration uses `sorry`", no errors. Signature check: `#check @name` for 24 declarations in a copy of the file; every elaborated type matches its source signature, and no section binder is lost.
- Automatic checks: six failed checks reviewed. Sorry in definition bodies → R01; imports → N01; pull-request numbers → N02; undeclared backticked names → N03; TeX syntax → false positive; one declaration-list artefact → false positive.
- Downstream use: smoothness of jets of a smooth morphism (4.3), 5 clauses: `f : X ⟶ S` → Mathlib `Scheme`; `SmoothOfRelativeDimension d f` → Mathlib; `jetScheme f m`, `toBase` → 4.1 (Lean: sorried, no carrier at the pins, R01); conclusion → Mathlib `SmoothOfRelativeDimension`.
- Downstream use: Mustaţă's theorem (7.5), 8 clauses: char-0 field → Mathlib `CharZero`; variety → Mathlib integral, separated, finite type; lci → 6.3 (C08); `J_m(X)` → 4.1; irreducible → Mathlib `IrreducibleSpace`; canonical → 7.4 on MultiplierIdeals §9.10a (R07); resolution → ResolutionOfSingularities §5.2; rational → 7.4 with SchemeAndStackFoundations §2.6. Downstream use: 6.2 criterion, 5 clauses: field, polynomials, `ringKrullDim` → Mathlib; jets → 1.3 (Lean via sorried data); regularity → Mathlib `IsWeaklyRegular`, the reading that makes the statement false (R03).

Overlap check: I read CohomologyOfGroupSchemesAndCurrentAlgebras (open), MultiplierIdealsOfPairsAndPointSeparation (on main), SchemeAndStackFoundations (main), ElementaryGenerationOverLocalRings (open), FunctorOfPoints (main) and NashBlowups (main). Shared objects and their owners:

- affine jet groups in characteristic zero: CohomologyOfGroupSchemes 5.1 states the special case and defers the general case here, consistently;
- discrepancies: MultiplierIdealsOfPairsAndPointSeparation §9.10a (R07);
- Weil-restriction sheaf and open-subfunctor properties, and the tangent bundle as `Spec Sym Ω`: FunctorOfPoints §7.4 and §5.2 (C04);
- equal-characteristic jet realizations of local-field models: RG2.3.7, with the general construction here (C02);
- ElementaryGeneration, NashBlowups and SchemeAndStackFoundations share nothing beyond cited supplies.

Ownership against the open pull requests whose files were available was checked; the open revision of MultiplierIdeals was not read.

Source independence: 12 passages compared with 6 sources (1.1, 1.3, 2.3, 3.3, 4.4, 6.3, 7.2, 7.3, 7.4, the 7.5 route and two Lean docstrings, against Vojta, Mustaţă 2001, Ein–Mustaţă 2004 and 2009, ELM and Denef–Loeser). No shared wording beyond forced formulas; the longest overlap is "irreducible … of codimension `∑ νᵢ`" in 7.2. Largest share of locators: Kollár–Mori, 4 of 11 (all in the References, for 7.4), text not readable. Contents compared with Vojta, the source most often named: the layer order (Layers 0–4 against its §§1–6, with Layers 5–7 absent from it) does not map one to one, so the arrangement is independent.

Research link: Layer 7 is Mustaţă's theorem (Mustaţă 2001, Invent. Math., proving the Eisenbud–Frenkel conjecture). It is reached through the Ein–Mustaţă 2004 jet description of minimal log discrepancies and the Denef–Loeser 1999 fibre lemma of motivic integration, on top of the jet schemes of Vojta 2007. This rests on the README's References and on Mustaţă 2001, Introduction.

## Not verifiable

- Kollár–Mori 1998 (§2.3, Theorem 5.10, Corollary 5.24): a book with no legal open copy; it is used for 7.4 only, and I checked 7.4 by computation and against Ein–Mustaţă 2009 §7.
- Elkik 1978 and Grauert–Riemenschneider 1970 (Invent. Math.): paywalled, not fetched; cited for 7.4.
- Ein–Mustaţă–Yasuda 2003: not fetched; its theorem was read as quoted in Ein–Mustaţă 2004 §3 and Ein–Mustaţă 2009, Theorem 7.4.
- BLR §7.6, EGA IV §16.5, Stacks 05Y8, 09CC, 00SW: outside the sampled targets; not opened.
- 5.1 and 5.2 cite no source: checked by computation only.

Automatic checks set aside as false positives:

- The TeX-syntax scanner flags subscripts in 5.2 (lines 611–612) that lie inside a code span wrapped across a line break.
- The list of added Lean declarations counts the word "of", after "theorem" in the module docstring (line 36), as a declaration.

## Source issues

- **Misprint** in Vojta2007 at Lemma 4.1 (arXiv v3, p. 9): the source says "Let S is a multiplicative subset of A"; it should be "let S be a multiplicative subset of A"; affects nothing.
- **Misprint** in EinMustata2004 at §1, after Theorem 1.1 (arXiv v2, p. 1): the source calls the theorem just stated "the above conjecture" and the easy direction an "equality"; it should be "the above theorem" and "the inequality ≤"; affects nothing.

## For the human reviewers

- Not tested: the source with the largest share of locators, Kollár–Mori 1998 (4 of 11, all in the References, for 7.4), could not be read legally, so the wording and arrangement checks were not run against it.
