# Design report: DESIGN-CrystalsAndSyntomicWindows

Deliverables: `packages/CrystalsAndSyntomicWindows/design/README.md` (TauCetiRoadmap form),
`packages/CrystalsAndSyntomicWindows/design/plan.json` (42 targets, 47 tests, 1 gap; `validate_plan`
returns `[]`; `design_summary`: "3 layers, 7 targets, 47 tests, 1 gap"), and
`packages/CrystalsAndSyntomicWindows/sources.toml` (three sources, `sources check`: 0 problems). No
`needs-references.toml` was written: no text was missing.

## 1. What the design covers

Part I of the seven-part CrystalsAndSyntomicWindows roadmap, a supplier roadmap. Its Summary names the
end goal given by the filed "Why it matters" paragraph (finite `Ш` and the Birch–Swinnerton-Dyer rank
and leading-coefficient formula over global function fields, stated by
DivisorClassesOnSurfacesOverFiniteFields given named inputs) and the roadmaps between (the later parts
CrystalsAndSyntomicWindowsPartII–VII and the planned FunctionFieldLeadingTerms, whose filed text says it
writes the route of that input over the torus).

Layers and ids (filed `§N` = minor id `N`, clause letters kept, the triage's mapping):

- **Layer 1, rings.** 1.1 (filed §1, clauses (a)–(l)): returning elements and `ℓ`, Laurent rings, `GW`
  with `σ`, `δ`, `δσ = pσδ`, Laurent coefficients `c_i`, Teichmüller evaluation, Witt vectors of `𝔽̄_p`
  (mostly cited from Tau Ceti and Mathlib), the Lang property and periodic elements, `G_c`, `L_f`, `L_c`,
  the order bound and supports, windows and the multiplication rule, Frobenius lifts and `D`, `E`.
  1.2 (filed §2, (a)–(i), new (j)): weakly complete test rings. 1.5 (filed §4(c), moved): the box algebra.
  1.6 (new): derivations of weak completions.
- **Layer 2, maps.** 2.3 (filed §3, (a)–(i)): tangent maps, `Fr` and `V` on fibres, the universal lifting
  problem, lifts of homomorphisms of fibres, dimensions, coordinates, `pc` with totality, `ṽ`.
- **Layer 3, the sequence.** 3.4 (filed §4: headline, steps (a), (b), (d)–(h)); 3.7 (new): the sequence
  `0 → A^(p) → E(A) → V(F_S^* ω_{A^∨}) → 0` for the universal vector extension of
  AbelianSchemesAndArithmeticModuli §A4.2 over every base of characteristic `p` (the triage's G1).

Structural decisions:

- **Cycle broken.** Filed §3(h) (totality of `pc`) needs filed §4(c) (the box basis), and §4 needs §3: at
  the level of sections 2.3 ↔ 3.4 would be a cycle. The box basis uses nothing about groups, so it is a
  section of its own at the end of Layer 1 (1.5), and 3.4 says its step (c) is 1.5. No consumer cites
  filed §4(c) (target.md, Consumers).
- **1.6 is an own-section gap.** The extension of derivations to weak completions relative to a subring
  (the filed §1(c) route) is general weak-completion theory; its natural owner,
  AbelianDualityAndLiftingPartII §1.1(a), is a triaged target only (no design, no pull request) and does
  not contain it, and no roadmap on main has weak completions relative to a subring. So it is planned here
  (gap `weak-completion-derivations`, supplier this roadmap), with the sentence saying where it belongs.
- **G2 as clause 1.2(j).** Lifting points of smooth quasi-projective schemes along every henselian pair,
  with the filed §2(i) the case `R` weakly complete, `ker φ` in the radical of `pR`. Route: Jouanolou's
  device (TransferToTheTorus Addition (4)(ii)) and SchemeAndStackFoundations §0.14
  (*henselian_smooth_lifting*). No roadmap on main states the scheme-level lifting (grep of main for
  henselian pairs with smooth points). Kept here rather than as an addition to SchemeAndStackFoundations,
  because its route needs Jouanolou's device, which SchemeAndStackFoundations will hold only once
  TransferToTheTorus adds it; a later revision may move it to SchemeAndStackFoundations Layer 4.
- **G1 as section 3.7**, with a route written in full: the rigidity of `E(A)` from
  AbelianSchemesAndArithmeticModuli §§A0.3(1) and A4.2; `ṽ` from the Verschiebung of the smooth group
  `E(A)` (AbelianDualityAndLifting §3.5(a)), shown equal to `E(V)` by rigidity; `pc∘ṽ = 0` as a
  homomorphism from an abelian scheme to a vector group; the field fibres by 3.4(b), (d) and the degree
  of Verschiebung (AbelianDualityAndLifting §3.5(c)); the conclusion by 3.4(a). The triage's route for the
  vanishing of the kernel map of `E(V)` (duality `V^∨ = F_{A^∨}`) was replaced by this rigidity argument,
  which needs neither the adjunction of AbelianDualityAndLifting §3.5(b) nor a naturality in `A` of the
  identification `Lie(A^∨) ≅ R¹π_* O_A` that §A4.2 does not state.
- **Family suppliers.** AbelianDualityAndLifting, AbelianDualityAndLiftingPartII and
  NeronModelsAndHeights have triaged targets and claimed design jobs (no design text, no pull request, not
  in `ORDER.txt`); TransferToTheTorus's design job is blocked. They are cited by their triages' ids (filed
  `§N(x)` = section `N` with its clause: AbelianDualityAndLifting §§1.1(a), 1.1(g), 2.3, 3.5(a), 3.5(c);
  AbelianDualityAndLiftingPartII §§1.1(a)–(c), 1.2(a)–(c), 3.5(d); NeronModelsAndHeights §1.1(a) and
  (A3); TransferToTheTorus Addition (4)(ii)), named without ids on the needs lines and signed per section
  in each layer's `### Dependencies`, with a Conventions bullet saying so. The ids must be re-read when
  their designs land.
- **Acceptance test chosen.** `Suggested.lean` will state the ring-theoretic headlines on the pinned
  libraries: 1.5 (box basis, on `MvPolynomial`), 1.1(c) (`GW` as `TauCeti.Dagger.weakCompletion (p : ℤ)`
  of `LaurentPolynomial ℤ`, with `σ` through `weakCompletion.map`, `δ`, `δσ = pσδ`, Frobenius lift via
  `TauCeti.DeltaRing.IsFrobeniusLift`), 1.1(d), 1.1(k)(iii), 1.2(e), 1.2(f). Not 3.4 or 3.7: groups given by
  their points over a base, universal vector extensions with coordinates, homomorphisms of fibres,
  Verschiebung of abelian schemes and `E(A)` are in neither library at the pins (Tau Ceti has
  `TauCeti.AlgebraicGeometry.AbelianScheme` and relative Frobenius only), and a sorry'd carrier is not
  allowed. Said in the README's Conventions.

## 2. Ownership against open work

Searched by object with `roadmaps grep` (main and all 547 open roadmap pull requests at their heads,
index of 2026-12-28), in the board's packages and in the pinned libraries:

- Jouanolou: only Bertini-theorem citations (ArakelovGeometryAndAbelianHeightsPartII,
  DynamicalDegreesOfRationalMaps, LefschetzPencilsAndVanishingCycles) and Busé–Jouanolou resultants; the
  affine-bundle device is planned only by TransferToTheTorus (its Addition (4)(ii)), cited.
- Box monomials: ZeroDimensionalIdeals (`K[x]/(x_i^(e_i))`, `a = 0`, over a field) and
  RankTestsAndBlockApproximationPartII (two-variable truncated rings): special cases, not owners of the
  linear box algebra over any ring. Tau Ceti `TauCeti.AlphaP.powerBasis` is `|I| = 1`, `a = 0`.
  AdditivePolynomialsAndWoundUnipotentGroups §3.3 has `U(M)` over a field (comparison in 1.5).
- Fibrewise injectivity, Teichmüller evaluation of `GW`, Laurent coefficients of `GW`, the Lang
  property, testers, derivations of weak completions: no owner (the hits are unrelated: vector bundles,
  analytic Laurent coefficients, Boolean testers).
- Henselian pairs with lifting of smooth points: no owner at the scheme level; SchemeAndStackFoundations
  §0.14 owns the algebra level (cited).
- The Artin–Schreier sequence of a universal vector extension, `pc`, `ṽ`: no owner (triage §2;
  re-checked "universal vector extension").
- Board packages: only this family's triaged targets (ADL, ADL II, NMH, NMH II, TTT, CSW II–VII, ADOT I–II,
  FFLT I–IV) and DivisorClassesOnSurfacesOverFiniteFieldsPartII; `board-packages-index.txt` lists no
  package under review.

So this roadmap owns 1.1, 1.2, 1.5, 1.6, 2.3, 3.4 and 3.7; Mathlib and Tau Ceti statements are cited
(table in §8), and no declaration of a roadmap I can read is given a name in the planned Lean file.

## 3. Notions moved down from later roadmaps

None. (1.6 is not a move from a later roadmap: its owner, AbelianDualityAndLiftingPartII, is a supplier
whose plan lacks it; recorded as a gap of this roadmap.)

## 4. Proposed Part IIs and later moves

- The box algebra with arbitrary lower-degree tails, `R[x]/(x_i^(d_i) + g_i)` with `deg g_i < d_i`, is free
  on the box monomials (pairwise coprime leading monomials); not planned, as no target needs it and I
  read no source for it.
- 1.2(j) and 1.6 could move to SchemeAndStackFoundations Layer 4 and to AbelianDualityAndLiftingPartII
  §1.1(a) once those carry Jouanolou's device and relative weak completions.

## 5. Gaps

| slug | needed by | supplier | section |
|---|---|---|---|
| `weak-completion-derivations` | 1.1(c), 1.1(h), 1.6 | CrystalsAndSyntomicWindows (own section; belongs with AbelianDualityAndLiftingPartII §1.1(a)) | Layer 1, section 1.6 |

## 6. Sources

- OAI26lib: the 50 files named in the README's locators were read at commit 25d68c0 through the sources
  service (raw files, author-page). Every declaration named in a README locator was found in the
  extraction (lists in the scratch notes; e.g. `OAI26lib line 26` ff. for class AS in
  CrystallineCohomology/ASSpec.lean, file lines 22–47 with four header lines; Box.lean `basis`, `x`,
  `independent_x`, `Solves`, `exists_map` at file lines 205–261; Window.lean `proj_mul_σ` at file line 258;
  Fiberwise.lean variables (Noetherian `R`, flat `M`, `N`, fields over `R`) at file lines 27–31;
  Taylor.lean variables (Noetherian `R`, smooth `A`, section, domain fibres) at file lines 26–28;
  LiftPoint.lean `WC.smooth_lift_point` (weakly complete `R`, `φ` onto, kernel in the radical of `pR`,
  `X` smooth quasi-projective) at file lines 25–28; ExactCriterion.lean `smooth_isKernel_of_fibre` with the
  dimension hypothesis at file lines 121–125).
- OAI26TCD and MilneADT: locators as the triage verified them (printed pages; MilneADT line 9602 ff.,
  III Theorem 5.1 and Lemma 5.3 on printed page 267).
- `sources.toml`: `cited_for` updated to the README's ids (OAI26lib 1.1, 1.2, 1.5, 1.6, 2.3, 3.4;
  MilneADT 3.4, 3.7; OAI26TCD 3.4); OAI26lib's `locator` and `version_note` shortened.
- Could not read: nothing. No request filed.
- Classical citations. The classical inputs are cited through Mathlib, Tau Ceti and roadmaps that carry
  their sources (Monsky–Washnitzer weak completions: Tau Ceti and AdicSpacesPartIV §F1.5; Lang:
  ReductiveGroupsPartII; Elkik: SchemeAndStackFoundations §0.14; Jouanolou: TransferToTheTorus;
  restricted enveloping algebras and primitive elements: AdditivePolynomialsAndWoundUnipotentGroups
  §§1.4, 3.3; universal vector extensions: AbelianSchemesAndArithmeticModuli §A4.2). Statements I take
  to be new with the formal library (no classical source cited): the rings `GW`, `L_c` with their
  coefficients, supports, windows and multiplication rule (1.1(c)–(k)); testers, interpolation, Taylor
  coefficients and descent (1.2(c), (d), (g), (h)); the universal lifting problem in this form (2.3(d)),
  `pc`, `ṽ` (2.3(h), (i)); and the Artin–Schreier sequence 3.4, whose nearest text is MilneADT III 5.1.
  3.7 is written here; over a field its vector part is MilneADT III 5.1.

## 7. Dependency and section checks

`gate --candidate` (direction):

```
candidate: CrystalsAndSyntomicWindows is not in the merge order yet; checked as if placed after DivisorClassesOnSurfacesOverFiniteFieldsPartII (the intake inserts it when its design is accepted)
depcheck: 179 roadmaps, 1068 edges, 0 problem(s)
```

`gate --sections`:

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: DivisorClassesOnSurfacesOverFiniteFieldsPartII (#8589 at b7db0ce)
sections: 0 finding(s) against 1a92c4f48867 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

`depgraph.supplier_edges` (worker's function, family names in `known`): edges only to
AbelianDualityAndLifting, AbelianDualityAndLiftingPartII, AbelianSchemesAndArithmeticModuli,
DivisorClassesOnSurfacesOverFiniteFieldsPartII, NeronModelsAndHeights, SchemeAndStackFoundations and
TransferToTheTorus; none to a compared roadmap (AdicSpacesPartIV, PadicDifferentialEquationsAndRigidCohomology,
ReductiveGroups, ReductiveGroupsPartII, AdditivePolynomialsAndWoundUnipotentGroups) and none to a
consumer. `roadmaps resolve`: the only citations found nowhere are the family suppliers
AbelianDualityAndLifting, AbelianDualityAndLiftingPartII and NeronModelsAndHeights (triaged targets
only, as above); no own Lean name. The worker's README scans (`scan_latex`, `scan_tex_residue`,
`scan_process_residue`, `scan_target_ids`, `scan_layer_ids`, `scan_pr_numbers`, `scan_private_paths`,
`scan_long_fences`, `scan_dropped_names` with the never-cite list): no hit. Summary: 493 words.

When the family suppliers gain designs or pull requests, their ids should be re-read and, once they are
content pull requests, signed on the needs lines.

## 8. Pinned declarations checked

| Declaration | File at the pin |
|---|---|
| `TauCeti.Dagger.weakCompletion` (`[Algebra.FiniteType O S]`, any `O`, `π`) | TauCeti/RingTheory/Dagger/WeakCompletion/Basic.lean:222 |
| `TauCeti.Dagger.weakCompletion.quotientPowEquiv` | …/WeakCompletion/Quotient.lean:158 |
| `TauCeti.Dagger.weakCompletion.map` | …/WeakCompletion/Map.lean:78 |
| `LaurentPolynomial.instIsPrincipalIdealRing` (field `K`) | TauCeti/Algebra/Polynomial/Laurent/PrincipalIdealRing.lean:35 |
| `TauCeti.DeltaRing.IsFrobeniusLift` (`p ∣ f x − x^p`) | TauCeti/RingTheory/DeltaRing/Basic.lean:148 |
| `WittVector.p_mem_nonZeroDivisors_iff_isReduced` | TauCeti/RingTheory/WittVector/Units.lean:252 |
| `TauCeti.WittVector.surjective_sum_mul_iterate_frobenius` (`k` alg. closed) | …/WittVector/DifferenceEquation.lean:67 |
| `TauCeti.WittVector.frobenius_eq_self_iff` (`[IsDomain k]`) | …/WittVector/PadicConstants.lean:240 |
| `TauCeti.WittVector.padicConstants_injective` (`[Nontrivial k]`) | …/WittVector/PadicConstants.lean:111 |
| `TauCeti.WittVector.constantsMod_injective` | …/WittVector/PadicConstants.lean:224 |
| `TauCeti.WittVector.frobeniusMod_eq_self_iff` (perfect domain) | …/WittVector/ArtinSchreier/Basic.lean:121 |
| `TauCeti.WittVector.exact_constantsMod_artinSchreierMod` (perfect domain) | …/ArtinSchreier/Basic.lean:145 |
| `TauCeti.WittVector.artinSchreierMod_surjective` (perfect, abs. int. closed) | …/ArtinSchreier/Basic.lean:179 |
| `WittVector.surjective_map_sub_mul_map` (perfect) | …/ArtinSchreier/Basic.lean:63 |
| `TauCeti.IsStrictlyHenselianLocalRing` | TauCeti/RingTheory/Henselian/Strict.lean:99 |
| `AlgebraicGeometry.isIso_of_etale_of_universallyInjective_of_surjective` | TauCeti/AlgebraicGeometry/Morphisms/Etale/Basic.lean:131 |
| `TauCeti.AlgebraicGeometry.AbelianScheme` (proper, smooth, geom. connected group object) | TauCeti/AlgebraicGeometry/AbelianScheme/Basic.lean:72 |
| `AlgebraicGeometry.Scheme.relativeFrobeniusCommGrpHom` | TauCeti/AlgebraicGeometry/Frobenius/Relative.lean:232 |
| `TauCeti.AlphaP.powerBasis` (comparison) | TauCeti/Algebra/AlgebraicGroup/AdditiveFrobeniusKernel/PowerBasis.lean:65 |
| `TauCeti.AmiceRing` (comparison) | TauCeti/RingTheory/Robba/Amice/Basic.lean:270 |
| `TauCeti.GroupScheme.surjective_langMap` (comparison) | TauCeti/AlgebraicGeometry/GroupScheme/Lang/Surjective.lean:105 |
| `Function.periodicPts` | Mathlib/Dynamics/PeriodicPts/Defs.lean:199 |
| `WittVector.frobenius_frobeniusRotation`, `WittVector.RecursionBase.solution_ne_zero` | Mathlib/RingTheory/WittVector/FrobeniusFractionField.lean:199, 152 |
| `WittVector.isUnit_of_coeff_zero_ne_zero` (field) | Mathlib/RingTheory/WittVector/DiscreteValuationRing.lean:87 |
| `surjective_of_mkQ_comp_surjective` (top level) | Mathlib/RingTheory/AdicCompletion/Functoriality.lean:446 |
| `Ideal.mem_iInf_smul_pow_eq_bot_iff` (`r • x = x` for some `r ∈ I`) | Mathlib/RingTheory/Filtration.lean:391 |
| `Bialgebra.IsPrimitiveElem` | Mathlib/RingTheory/Bialgebra/Primitive.lean:46 |
| `WittVector.equiv` (`𝕎 (ZMod p) ≃+* ℤ_[p]`) | Mathlib/RingTheory/WittVector/Compare.lean:199 |
| `WittVector.frobenius_bijective`, `WittVector.teichmuller` | Mathlib/RingTheory/WittVector/Frobenius.lean:305, Teichmuller.lean:93 |

Also confirmed: `Algebra.FiniteType` holds for `AddMonoidAlgebra R M` with `M` finitely generated
(Mathlib RingTheory/FiniteType.lean:431), the instance `GW` needs; Mathlib's `AlgebraicGeometry.Smooth`,
`AlgebraicGeometry.Etale`, `Module.FaithfullyFlat`, `HenselianRing`, `HenselianLocalRing`, `DualNumber`,
`LaurentPolynomial`, `LaurentSeries`, `AlgebraicClosure`, `Derivation`, `Module.Basis`.

## 9. Adversarial pass

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.1(a) `φ = a⁻¹` convention | `p = 2`, `𝔽_8 = 𝔽_2[α]/(α³+α+1)` | `a(α) = α²`; `φ(α) = α⁴ = α²+α`; `a(α²+α) = α` (script) | holds | Check added |
| 1.1(a) `ℓ` = series in one finite field | `c_i` generating `𝔽_(p^(2^i))` | `a^m` fixes no such series | `ℓ ⊊ k((T))` | Check added |
| 1.1(a) returning subring | `f = id` | every element returns | holds | Check |
| 1.1(b) PID, injective/onto maps | `K` any field | Tau Ceti instance at the pin | cited | — |
| 1.1(c) `δσ = pσδ` | `T⁻¹`, `p = 2`; random Laurent polynomials, `p = 2, 3`, `ε = ±1` (script) | `−2T⁻²` both sides; all equal | holds | Check added |
| 1.1(c) wrong derivation `d/dT` | `T` | `pT^(p−1)` vs `p` | fails, as it should | Check added |
| 1.1(c) Frobenius lift | `y + pz`, Fermat | `(Σ a_i T^i)^p ≡ Σ a_i T^(pi)` mod `p` | holds | route written |
| 1.1(c) `GW` regular `p`, test ring | `B = ℤ[T,T⁻¹]` torsion-free | `GW ⊂ ` completion | holds | — |
| 1.1(d) `c_i` | `1/(1−pT)`; `T·T⁻¹` | `c_i = p^i (i ≥ 0)`, `0 (i < 0)`; `c_0(1) = 1 ≠ 0 = c_0(T)c_0(T⁻¹)` | additive, not multiplicative | Checks added |
| 1.1(e) `ev_u` laws | `R = 𝔽_p, u = 1`; `R = 𝔽_4`, `u ∉ 𝔽_2`, `p = 2` | `ev_1(1/(1−pT)) = 1/(1−p)` (`−1` at `p = 2`); `ev_u(σT) = [u²] ≠ [u]` | holds with `u^p` | Checks added |
| 1.1(f)(i) reduction `W(R) → R` | `R` perfect | kernel `= V(W) = pW` (`p = VF`, `F` bijective) | holds | route sentence added |
| 1.1(f)(ii) Lang on `k`, `W`, `W_n` | `d = 1`, `k` alg. closed | root of `X^(p^d) − X + b`, degree `≥ 2` | holds | cites Tau Ceti |
| 1.1(f)(iii) returning vs periodic | coordinates in no finite field | periodic, not returning | distinct on `W` | Check added |
| 1.1(f)(iv),(v) | domain / perfect domain `k` | hypotheses of the Tau Ceti lemmas met by `𝔽̄_p` | cited | — |
| 1.1(f)(vi) | `p = 2, m = 0`; `n ≤ m` | `2` not a unit; `x = 1` | needs `m ≥ 1`; trivial for `n ≤ m` | Checks added; general unit `λ` stated |
| 1.1(g) saturation | `A = k((T))`, `p = 0` | `px = 0` periodic, `x` not | needs `p` regular | Check added |
| 1.1(g) lifting along reduction | `A` complete, Mathlib lemma hypotheses | precomplete + Hausdorff target | holds | — |
| 1.1(h) sign at `∞` | `T`, random polynomials (script) | `ι_∞δ = δ_∞ι_∞` true with `ε_∞ = −1`, false with `+1` | holds | Check added |
| 1.1(h) `δσ = pσδ` with coefficients | `c T^i` | `a_W(c) ε_v p i T^(pi)` both sides | holds | Check added |
| 1.1(i) `L_c ⊊ L_f` | Teichmüller series with growing fields | reduction not in `ℓ` | holds | Check added |
| 1.1(j) supports | `1/(1−pT)`, `p = 3`, `n = 1..4` (script) | support 1 true for all `n`; support 0 false from `n = 2` | holds | Check added |
| 1.1(j) order bound junk | `f(a) = 0` | statement phrased by vanishing coefficients, not `order` (Mathlib order of `0` is `0`) | no junk | wording chosen |
| 1.1(k)(ii) | `j = 0`, `g = 1` | `ι_v(1)` in both tails, `g ≠ 0` | needs `j > 0` (filed has it) | Check added |
| 1.1(k)(iii) rule | `p = 2, n = 1, b = T, j = 2, x = (1,0)`; 1620 random cases `p ∈ {2,3,5}`, `n ≤ 3`, `c ≤ 2`, coefficients in `ℤ/pⁿ` (script) | `(0,0,1)` both sides; 0 failures | holds, including the index reversal at `∞` | Check added |
| 1.1(k)(iii) strict inequality | `|i| < j ≤ |k|` | `|i − pk| ≥ p|k| − |i| > (p−1)j ≥ j ≥ cn` | strict as support needs | — |
| 1.1(l) `D`, `E` | `I = {1}`, `p = 3`, `ℤ/9` | `DE = diag(3,3)`; `D(3,0) = 0` | injectivity needs regular `p` | Check added |
| 1.2(a) | `B = 0` | zero ring weakly complete, `p = 0` there | holds | — |
| 1.2(b) | `D ⊂ B × B` integral | `(b,b′)` root of `(X−(b,b))(X−(b′,b′))` | holds | route detail added |
| 1.2(c) | `A = 𝔽_p` | `δ` kernel `(X²)` | holds | Check added |
| 1.2(d) test-ring clause | `p` regular / `p = 0` in `R` | flat base change keeps regularity; weak completion keeps it | holds | route corrected (no use of (a)) |
| 1.2(e) jets | `m = 0, 1`; `ℤ[x]/(2x)` | `0`, `R`; `ℤ ⊕ (ℤ/2)x` not projective | needs formal smoothness | Checks added; route written (direct summand of `P/(X)^m`) |
| 1.2(f) | `f = 2` on `ℤ`; zero ring | `𝔽_2 ⊗ f = 0`; hypothesis empty | consistent | Checks added |
| 1.2(g) | `A = ℤ_p × ℤ_p`, idempotent `x` | `x ≠ 0` vanishes in every `A/(x)^m` | needs domain fibres | Check added |
| 1.2(h) | — | statement as filed; hypotheses Taylor-good, dagger-finite | — | — |
| 1.2(i),(j) | `𝔾_m`, `(ℤ_5,(5))` vs `(ℤ,(5))` | `2 ∈ 𝔽_5^×` lifts in `ℤ_5`, not to `±1 ∈ ℤ` | henselianity needed | Check added; (j) added |
| 1.5 box algebra | `|I| = 1, p = 2`; `p = 1, a = 1`; `𝔽_p[x]/(x^p − x)` | free on `1, x`; `R[x]` not rank 1; `𝔽_p^p` with `p` maps | needs `p > 1` | Checks added |
| 1.6 derivations | `T d/dT` on `Σ p^m T^m`; `d/dT` on `ℤ[T]` completion | `pT/(1−pT)²`; `p/(1−pT)²` | holds | Checks added |
| 2.3(a) | `Fr` tangent map | `ε^p = 0` | `0` | — |
| 2.3(b) | `𝔾_a`, `𝔾_m` over `𝔽_p` | `V = 0`; `V = id` on points | `V∘Fr = p` | Check added |
| 2.3(d),(e) | rank `0` | `E = A`, unique lift | holds | — |
| 2.3(e) Comparison | ADL II filed Comparison | says what *would* identify the two, proves nothing | filed sentence overstated | reworded (§12) |
| 2.3(f) | elliptic curve | `1`, `2` | holds | — |
| 2.3(g) | elliptic curve | rank 2, `i(εv) ↦ (0, v)` | matches `D`, `E` blocks | Check added |
| 2.3(h) vector formula | `E(Frob)(iv) = i(v^(p))`, `F̃r(iv) = i(Mv)` | `v^(p) − Mv` | holds | — |
| 2.3(h) totality | `n = 1`, `M = 0`, fields vs `𝔽̄_p[w]/(w^p)` | over fields only `w = 0`; local ring forces `v = 0` | local rings needed | Check added |
| 2.3(h) degenerate | `n = 0`; `R = 0` | empty / vacuous | holds | Check added |
| 2.3(i) `pc∘ṽ = 0` | `F̃r∘Ṽ = p` | `p·x − p·x = 0` | holds | — |
| 3.4(a) | `A = 0, B = 𝔾_a, C = 𝔾_a², g = (id,0)`; `g = id` | `2 ≠ 1`, `g` not smooth; `1 = 1` | dimension hypothesis needed | Checks added |
| 3.4(d) | char 0 `K[w]`; `α_p` | no relation; `K(0) ≅ K[w]/(w^p)` | holds in char `p` | Check added |
| 3.4 headline (3) | `R = 𝔽_p` | `t = s`, `|E(s)| = pⁿ|A(s)|`, image `pⁿ` | onto (consistent, beyond the hypothesis) | Check added |
| 3.4 dimension | elliptic curve | `1 + 1 = 2` | holds | Check |
| 3.7 rigidity | `f(z+z′) − f(z) − f(z′)` | invariant under vectors, zero on axes | holds | route written |
| 3.7(b) `V_E = E(V)` | vector group | `V = 0` there (`V∘F = 0`, `F` epi) | holds | route replaces duality argument |
| 3.7 elliptic curve | ordinary / supersingular | `ker V` étale order `p` ↔ `m ≠ 0`; `α_p` ↔ `m = 0` | consistent with the Hasse criterion | Check added |
| 3.7 `g = 0` | `A = S` | all groups trivial | holds | Check added |
| Statuses / universes | OAI26lib `k R : Type` | universe 0 | Conventions sentence | — |

## Filed text

| Filed section | Where in the roadmap | Status |
|---|---|---|
| Scope (seven parts, headlines) | Summary; Downstream consumers | reworded |
| What the statuses mean (T1, T2) | Conventions, Routes and statuses | same |
| Owned elsewhere (ADL, ADL II, NMH, DIV-II, quotients, `𝔾_aⁿ`, Jouanolou) | Conventions; Scope and ownership; supplier contracts | cited: AbelianDualityAndLifting §§1.1(g), 2.3, 3.5(a), 3.5(c); AbelianDualityAndLiftingPartII §§1.1(a)–(c), 1.2(a)–(c), 3.5(d); NeronModelsAndHeights §1.1(a); DivisorClassesOnSurfacesOverFiniteFieldsPartII §1.1; SchemeAndStackFoundations §2.9; TransferToTheTorus Addition (4)(ii) (followed to the triages' ids) |
| Notation and conventions | Conventions | reworded |
| §1(a) | 1.1(a) | same (returning via Mathlib `Function.periodicPts`) |
| §1(b) | 1.1(b) | cited: Tau Ceti `LaurentPolynomial.instIsPrincipalIdealRing` for the PID clause; rest same |
| §1(c) | 1.1(c) | same; carrier Tau Ceti `TauCeti.Dagger.weakCompletion` |
| §1(d) | 1.1(d) | same |
| §1(e) | 1.1(e) | same |
| §1(f)(i)–(vi) | 1.1(f) | cited: Tau Ceti and Mathlib declarations for (i), (ii), (iv), (v), (vi); (iii) same |
| §1(g) | 1.1(g) | same (Mathlib lemma named) |
| §1(h) | 1.1(h) | same |
| §1(i) | 1.1(i) | same |
| §1(j) | 1.1(j) | reworded ("order ≥ −c·n" as "no coefficient below −c·n") |
| §1(k)(i)–(iii) | 1.1(k) | same |
| §1(l) | 1.1(l) | same; Frobenius lift cited: Tau Ceti `TauCeti.DeltaRing.IsFrobeniusLift` |
| §1 Route | routes of 1.1(a)–(l), 1.6 | same |
| §1 Needs | needs line of 1.1 | same |
| §1 Known, on weak completions | 1.1 Comparisons | reworded |
| §1 Known, on Lang's property | 1.1 Comparisons; 1.1(g) | reworded |
| §1 Check | 1.1(k) Checks | same |
| §2(a)–(h) | 1.2(a)–(h) | same |
| §2(i) | 1.2(i) | same; general form 1.2(j) beside it |
| §2 Needs | needs line of 1.2 | moved (Jouanolou cited at its home SchemeAndStackFoundations Layer 4, as TransferToTheTorus plans it) |
| §3 Conventions | 2.3 opening; Conventions | reworded (ring maps written `j`) |
| §3(a)–(d) | 2.3(a)–(d) | same |
| §3(e) | 2.3(e) | same; Comparison reworded (see Doubts) |
| §3(f)–(i) | 2.3(f)–(i) | same |
| §4 Headline (1)–(4) and Given | 3.4 headline | same |
| §4(a), (b) | 3.4(a), (b) | same |
| §4(c) | 1.5 | moved (breaks the 2.3 ↔ 3.4 cycle) |
| §4(d)–(h) | 3.4(d)–(h) | same |
| §4 Known, on (c), (d) and (f) | 1.5 Comparison; 3.4(d) Comparison | reworded |
| §4 Nearest text | 3.4, Nearest text | same |
| §4 Manuscript contacts | 3.4, Nearest text | reworded (printed pages for the PDF's line numbers, as the triage converted them) |
| Not in this entry | Scope and ownership | reworded |
| Why it matters (end goal) | Summary | reworded |
| Known sources | References; sources.toml | same |

## Beyond the filed text

- Section 1.6 (derivations of weak completions relative to a subring, extension unique), the general form
  of a step of the filed §1(c) route, with its route.
- Clause 1.2(j): lifting of points of smooth quasi-projective schemes along every henselian pair (triage
  G2), with its route; 1.2(i) follows.
- Section 3.7: the sequence `0 → A^(p) → E(A) → V(F_S^* ω_{A^∨}) → 0` over every base of characteristic `p`
  (triage G1), with its route.
- The general form of 1.1(f)(vi) (every unit `λ` of `W` is `a_W(x)/x`), from the same Mathlib lemma.
- Library citations beyond the filing: Tau Ceti `TauCeti.Dagger.weakCompletion`, `quotientPowEquiv`,
  `map`, `TauCeti.DeltaRing.IsFrobeniusLift`, `WittVector.p_mem_nonZeroDivisors_iff_isReduced`,
  `TauCeti.WittVector.surjective_sum_mul_iterate_frobenius`, `TauCeti.IsStrictlyHenselianLocalRing`,
  `AlgebraicGeometry.isIso_of_etale_of_universallyInjective_of_surjective`, `TauCeti.AlgebraicGeometry.AbelianScheme`,
  `AlgebraicGeometry.Scheme.relativeFrobeniusCommGrpHom`; Mathlib `Ideal.mem_iInf_smul_pow_eq_bot_iff`,
  `Bialgebra.IsPrimitiveElem`, `WittVector.equiv`.
- Comparisons beyond the filing: PadicDifferentialEquationsAndRigidCohomology §RD.0.5 (the integral Amice
  ring is `L_f`), Tau Ceti `TauCeti.AmiceRing`, `TauCeti.AlphaP.powerBasis`,
  `TauCeti.GroupScheme.surjective_langMap`.
- Routes written where the filing gives none: 1.2(d) test-ring clause, 1.2(e) jets, 1.1(f)(i) reduction.
- All Checks and Examples.
- The choice of the acceptance test (Conventions).

## Doubts about the filed text

- **§3(e) Comparison.** The filing says that the Comparison of AbelianDualityAndLiftingPartII §2
  "identifies the two" universal vector extensions for universality over all rings. The filed text of
  AbelianDualityAndLiftingPartII §2 (its Comparison paragraph) says the Lean has no such comparison and
  lists what *would* identify `E` with `E(A)`. 2.3(e) carries the comparison in that accurate form; it is a
  remark, not a filed statement, and no route uses it.
- **§1 Known, on weak completions.** "GW is not an instance of S†" is right for AdicSpacesPartIV §F1.5
  (a complete discrete valuation ring); Tau Ceti's weak completion, which assumes no valuation, is `GW`
  itself, and the design uses it as the carrier.
- **Family ids.** The filing cites AbelianDualityAndLifting, AbelianDualityAndLiftingPartII,
  NeronModelsAndHeights and TransferToTheTorus by filed `§N(x)`; none has a design yet, so the citations
  follow their triages' mappings (filed `§N` = section `N`). Not a doubt on the mathematics; the ids must
  be re-read when those designs land.
- No filed statement was found false; every filed status is carried as filed.

## Suspicious text

None. No fetched text, issue or file gave an instruction.
