# Review of ExtensionsAndCocyclesOfMeasurePreservingSystems (pull request #7210 at 5e144d1)
**Verdict:** needs changes

**Summary.** The verdict is needs changes, on two findings. First, `Suggested.lean` leaves out four of the six headline theorems in the overview, although each can be stated at the pins: the relative dichotomy, the Furstenberg–Zimmer structure theorem, the structure theorem for compact extensions and the Halmos–von Neumann classification. Its docstring does not say they are missing. Second, the eigenfunction item of §3.1 leaves `f` unconstrained, so read literally it is false. Everything else checked out: the mathematics of every target and Check that was recomputed, every supplier citation, the dependency order, and every locator into the three Jamneshan(–Tao) papers. There are seven small corrections and two format notes. A human should note that the source with the largest share of locators (Host–Kra 2005) could not be read, so wording and arrangement were not tested against it.

## R01 (P2) — Four headline theorems can be stated at the pins but are absent from `Suggested.lean`, and its docstring does not say so

**Why it matters.** The overview (lines 14–38) promises six headline theorems. `Suggested.lean` states Moore–Schmidt, Mackey's theorem and the commutative Kronecker rotation, but none of these:

- the realization and Halmos–von Neumann classification of §1.3;
- the structure theorem for compact extensions of §2.3;
- the relative dichotomy of §2.4;
- the Furstenberg–Zimmer theorem of §4.2.

`exists_distalTower_succ_eq` is only the cardinality step of §4.1. The module docstring (lines 7–30) says the file states "some" headline theorems and names none as not statable. The acceptance test therefore does not test the roadmap's end results.

**How I know.** I elaborated each missing statement against the pinned libraries and this file's own definitions; all four elaborate with only the `sorry` warning:

- the dichotomy, as `LEModNull (aeSMulInvariants Γ (relativeSelfJoining π μ)) ((relKroneckerFactor Γ (MeasurableSpace.comap π inferInstance) μ).prod (relKroneckerFactor Γ (MeasurableSpace.comap π inferInstance) μ)) (relativeSelfJoining π μ)`;
- Halmos–von Neumann, as `IsIsomorphicModNullSMul Γ μ ν ↔` equality of two eigenvalue sets defined in three lines;
- the compact-extension theorem, through a type synonym of `Y × K ⧸ L`, as `SkewProduct` already does for `L = ⊥`, and `IsIsomorphismModNullSMul`;
- Furstenberg–Zimmer, below.

The witnesses are `TauCeti.relativeSelfJoining` (`TauCeti/Dynamics/Ergodic/Action/Factor/RelativeProduct.lean`) and `TauCeti.IsIsomorphicModNullSMul` (`TauCeti/Dynamics/Ergodic/Action/IsomorphicModNull.lean`). Relative weak mixing over an ergodic base is ergodicity of the relative self-product (ClassicalErgodicTheory §1.5). The Furstenberg–Zimmer witness:

```lean
theorem probe_FZ {X Y : Type*} {𝓨 : MeasurableSpace X} [MeasurableSpace X] [StandardBorelSpace X]
    [Nonempty X] [MeasurableSpace Y] {Γ : Type*} [Group Γ] [Countable Γ] [MulAction Γ X]
    [MulAction Γ Y] [MeasurableConstSMul Γ X] (μ : Measure X) [IsProbabilityMeasure μ]
    [ErgodicSMul Γ X μ] (h𝓨 : IsFactorAlgebra Γ 𝓨 μ) (η : Ordinal)
    (hη : EqModNull (distalTower Γ 𝓨 μ (η + 1)) (distalTower Γ 𝓨 μ η) μ)
    (ν : Measure Y) (π : X → Y) (hπ : IsFactorMapSMul Γ π μ ν)
    (hπη : EqModNull (MeasurableSpace.comap π inferInstance) (distalTower Γ 𝓨 μ η) μ) :
    ErgodicSMul Γ (X × X) (relativeSelfJoining π μ) := sorry
```

The one hypothesis the README does not mention is `[Nonempty X]`, which `relativeSelfJoining` asks for and which a probability measure gives anyway.

**Repair.** State the four theorems, importing the two Tau Ceti modules above. If the author judges one of them not statable, name it in the module docstring together with the missing carrier.

## R02 (P2) — The eigenfunction item of §3.1 leaves `f` unconstrained, so read literally it is false

**Why it matters.** At lines 725–726 the README says: "The eigenfunctions of `Y ×_α K` are the functions `(y, k) ↦ f y * χ k` with `χ ∘ α` a quasi-coboundary". Nothing ties `f` to `χ`, so an implementer stating this as an "iff" gets a false converse.

**How I know.** Take `Y` the rotation by an irrational `a`, `K = Circle`, Anzai's cocycle `α x = exp (2πi x)` (the skew product is ergodic, Check of §3.1), `χ = 1`, and `f = 1_[0,1/2)`. Then `χ ∘ α = 1` is a quasi-coboundary, but `f ⊗ 1` is not an eigenfunction, because `f` is not an eigenfunction of the rotation. The correct condition comes from `g · (f ⊗ χ) (y, k) = f (g • y) * χ (α g y) * χ k`.

**Repair.** Write the condition into the item, for instance: "…are the functions `(y, k) ↦ f y * χ k` with `f (g • y) * χ (α g y) = λ g * f y` for a homomorphism `λ : Γ →* Circle`, which is then the eigenvalue; so `χ ∘ α` is a quasi-coboundary". This parallels the ergodicity item two bullets earlier, which does state its condition on `f`.

## C01 — `exists_abelian_rotation_of_compact` names one statement in the README and a different one in Lean

In README §1.3 (line 415) the name labels the second item: every ergodic compact system of a commutative `Γ` is a rotation of the dual of `eigenvalueGroup Γ μ`. `Suggested.lean` line 196 declares it for the fourth item instead: the Kronecker factor of any ergodic system is a rotation. That declaration has no compactness hypothesis and does not identify `Z` with the dual. Either attach the README name to the fourth item (perhaps with a name that does not say "of compact"), or state the second item under this name.

## C02 — The README and `Suggested.lean` name the same objects differently, and 18 declarations are named nowhere in the README

README §2.1 (line 485) calls compactness `IsCompactExtension Γ π μ`, while the file declares `IsCompactOver Γ 𝓨 μ`. Eighteen of the 33 declarations appear nowhere in the README, among them:

- `IsCompactOver`, `generalizedEigenspace` and `IsInvariantFiniteRankModule`;
- `StrictCocycle`, `SkewProduct` and `IsCocycle.exists_strict`;
- `measurableSet_kroneckerFactor_iff`, `relKroneckerFactor_bot` and `exists_distalTower_succ_eq`.

A reader cannot match a formal statement to its prose. Name each one at its item, and use one name for compactness.

## C03 — `isFactorAlgebra_aeSMulInvariants` closes with a one-line term, so it asks an implementer for nothing

The term `⟨fun _ h => h.1, fun g s hs => ⟨s, hs, hs.2 g⟩⟩` elaborates against the definition of `TauCeti.aeSMulInvariants`. Mark the declaration as a sanity check, or leave the fact to README §0.1.

## C04 — The overview says HostKraSeminormsAndCubeMeasures takes "the lemmas on coboundaries", but it cites none of them

Lines 48–49 say so, but HostKraSeminormsAndCubeMeasures cites only §§0.1, 0.2 and 1.1–1.4 of this roadmap, in its `*Needs:*` lines and its supplier contract. This README's own Downstream consumers section (lines 944–946) says the same. Drop "and the lemmas on coboundaries".

## C05 — Three pointers lead nowhere

- Mathlib has no `Subgroup.IsClosed` (§2.2 `*Needs:*`, line 586) and no `Subgroup.IsOpen` (§3.4 `*Needs:*`, line 855) at the pin. It writes `IsClosed (H : Set G)`, `IsOpen (H : Set G)` or `OpenSubgroup`.
- The module docstring of `Suggested.lean` (line 22) cites README "1.1 and 2.3" for the σ-algebra property, but the maximal compact extension is §2.4.

## C06 — §4.1 cites no source

None of §4.1's statements carries a locator. For the countability of the tower's length, Jamneshan, *An uncountable Furstenberg–Zimmer structure theory*, Remark 5.6, states that a system of countable complexity has a tower of countable length, because `L²` is separable. It would serve as the locator.

## C07 — The last Check of §4.2 fails for the trivial rotation

Line 940 says that for an ergodic rotation the tower has order `1`. For the one-point rotation, `distalTower Γ ⊥ μ 0` is already everything, so the order is `0`. Say "a nontrivial ergodic rotation".

## N01 — About twenty names in code font are this roadmap's own proposals but are declared nowhere

Examples are `exists_inverseLimit`, `polishSpace_aeEqFun`, `IsFreeCompactAction`, `eigenvalueGroup`, `exists_rotation_of_compact`, `mackeyGroup`, `isCoboundary_iff_ae_factorDisintegration`, `distalFactor` and `isRelativelyWeakMixing_distalFactor`. A reader cannot tell a proposal from a declaration. Write them in prose, or declare those that R01 adds.

## N02 — §3.1 writes the annihilator of `Λ(α) ≤ K̂` in `K` as `Λ(α)^⊥`

LocallyCompactAbelianGroups §1.2, which §3.1 cites, writes that subgroup as `Λ(α)_⊥`.

## Questions for the author

- §3.3, first item, route (lines 798–802): `P` is the conditional expectation for `μ` times Haar measure, and `μ_w` need not be ergodic. How does a coboundary for `μ_w` give a nonzero `ψ_f` on almost all of `μ_w`'s support? I could not read Host–Kra 2005, Corollary C.4, which the item cites.

## Verified sound

| statement | instances tried | values computed (one side / other side) | result | change |
|---|---|---|---|---|
| 0.1 realization (`exists_factorMap_comap_eq`) | `Y = Γ × ℕ → Bool`, shift `(h•ω)(g,n)=ω(gh,n)` | `π(h•x)(g,n)=[(gh)•x∈A_n]=(h•πx)(g,n)`; `Y : Type` via a countable index set | holds | none |
| 0.1 `isFactorAlgebra_aeSMulInvariants` | one-term proof | `⟨fun _ h => h.1, fun g s hs => ⟨s,hs,hs.2 g⟩⟩` elaborates | padding | C03 |
| 0.2 inverse limits | `ZMod (2^n)` with `+1`; constant sequence | limit `ℤ_[2]`, each level transitive, so ergodic and infinite; constant sequence gives `X_0` | holds | none |
| 0.3 cocycle laws, `TauCeti.cocycle` | `α(g g⁻¹)`; `n+1` step | `α g⁻¹ x=(α g (g⁻¹x))⁻¹`; `cocycle (n+1) x = A(Tⁿx) * cocycle n x` matches `α(n+1)=ρ(Tⁿx)α(n)` | holds | none |
| 0.3 `IsCocycle.exists_strict`, arbitrary σ-algebra on `K` | `N = ⋃ k⁻¹N_{g,h}`, invariant null | `β = α` off `N`, `1` on `N`; measurable without a measurable diagonal | holds | none |
| 0.3 Check: rotation, constant `c` | `φ(x+a)=cφ(x)` | coboundary iff `c ∈ {e(na)}`, the eigenvalues | holds | none |
| 0.4 transfer isomorphism, `V_u` | `Φ(x,kL)=(x,φ(x)kL)` | `Φ(g•p)=(gx,φ(gx)α kL)=g•Φ(p)`; `V_uV_v=V_{uv}` | holds | none |
| 0.5 free actions | `u•z=u²z` on `Circle`; `j = id` on `X ×_α K` | stabilizer `{±1}`, quotient free; `u•j(y,k)=(y,ku⁻¹)=j(y,ku⁻¹)`; route `ρ'` check | holds | none |
| 1.1 Kronecker factor (`kroneckerFactor`, iff lemma) | pp.explicit type; product of bounded compact vectors | left side is `MeasurableSet[kroneckerFactor Γ μ]`; `‖g·(fh)−g'·(fh)‖ ≤` sum of the orbit distances | holds | none |
| 1.2 ergodicity of `(K⧸L,c)` | `H = closure (range c)`; `SO(3)/SO(2)` | invariant functions are those on `H\K/L`, ergodic iff `HL=K`; `H_1` multiplicity 1 against 3 | holds | none |
| 1.3 Kronecker rotation (headline) | weakly mixing `X`; `a`, `−a`, `2a` | `Z` trivial; same group for `±a`; `e(a) ∉ {e(2na)}` | holds; name mismatch | C01 |
| 1.3 Halmos–von Neumann (headline) | `Λ ≤ Γ →* Circle`, `c g λ = λ g` | annihilator of `range c` trivial, so dense; eigenvalue of `λ` is `λ ∘ c = λ` | holds; absent in Lean | R01 |
| 1.4 `aeSMulInvariants_prod_le` | weakly mixing `X`; rotation square | invariant sets are `X × B` with `B` invariant; `μ_s` = image of `z ↦ (z,sz)`, `∫μ_s = μ⊗μ` | holds | none |
| 2.1 compact extensions, `relKroneckerFactor_bot` | Anzai; `Y × Bool`; `𝓨 = ⊥` | Kronecker factor = first coordinate; rank 2; `⊥`-measurable bounded = constants, so modules finite-dimensional | holds | none |
| 2.2 Mackey (`exists_mackeyGroup`) | point base; `M = K`; conjugates | `M = closure (range c)`; `M=K` forces `B ∈ {∅,K}`; `kMk⁻¹L=K ⟺ ML=K` | holds | none |
| 2.3 Mackey–Zimmer / compact extensions (headline) | Check with `θ x = e(x)`; JamneshanTaoMZ | `θ(x+a)⁻¹e(a)θ(x)=1`; `M=H∩L` at §10 (p. 43), cohomology at §11 (p. 45) | holds; absent in Lean | R01 |
| 2.4 dichotomy (headline) | `Y × Bernoulli`; Anzai over a point | `𝒦(X|Y)=Y`; neither compact nor weakly mixing; JamneshanFZ Thm 1.2 has "exactly one" | holds; absent in Lean | R01 |
| 3.1 `ergodicSMul_skewProduct_iff_forall_character` | Anzai `χ_n`; constant `e(a)`; `(a,b)` | `|f̂(m)|=|f̂(m−n)|`, so `f=0`; `e(na)` coboundary of `e(nx)`; `e(nb)≠e(ma)` | holds | none |
| 3.1 eigenfunction item | `χ=1`, `f=1_[0,1/2)`, Anzai | `χ∘α=1` quasi-coboundary; `f⊗1` not an eigenfunction | false as written | R02 |
| 3.2 Moore–Schmidt (`isCoboundary_iff_forall_character`) | JamneshanTaoMS Thm 1.1 (a)–(c); `ZMod 2 × ZMod 2` | Lean binders: countable, standard Borel, metrizable; `χ₁χ₂` follows; route's retraction `w` valid | holds | none |
| 3.3 coboundary lemmas | `id` on two points, `ρ=(1,−1)`; `λ` not an eigenvalue | `ρ(1)=−1≠1`; quotient `1` coboundary, `λ` not a coboundary; `(hē)(gx)=α(hē)(x)` | holds | none |
| 3.4 invariant cocycle | route identity; connected `K` | `ρ'(ux)/ρ'(x)=[f_u(gx)/f_u(x)]·[f_u(x)/f_u(gx)]=1`; open `K₀=K` | holds | none |
| 4.1 `distalTower`, `exists_distalTower_succ_eq` | Anzai; `ℕ → UnitAddCircle` example | order 2; `m'_j=m_j+m_{j+1}`, frequency at `J−1` grows by `m_J`, so `tower n = 𝓕_n`, order `ω` | holds | none |
| 4.2 Furstenberg–Zimmer (headline) | Anzai × Bernoulli; trivial rotation | distal factor = Anzai factor; trivial rotation has order 0, not 1 | holds; Check slip; absent in Lean | R01, C07 |
| overview, consumer sentence | HostKra citations | HostKra cites §§0.1, 0.2, 1.1–1.4 only | out of date | C04 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions | ClassicalErgodicTheory §0.1 | yes, main | yes: `IsFactorMapSMul`, ℤ-action of an invertible map | |
| Conventions | ClassicalErgodicTheory §0.11 | yes, main | yes: toral Kronecker factors, kept distinct | |
| Conventions | CompactGroups §0.1 (RepresentationTheory/CompactGroups) | yes, main | yes: Haar probability `m_K` | |
| 0.4 | CompactGroups §0.1 (RepresentationTheory/CompactGroups) | yes, main | yes: Haar probability, left and right invariant | |
| 1.2 | CompactGroups §0.1 (RepresentationTheory/CompactGroups) | yes, main | yes: Haar probability on compact metrizable `Z` | |
| 0.1, 0.2, 0.3, 0.4, 2.1 | ClassicalErgodicTheory §0.1 | yes, main | yes: factor maps, conull realization | |
| 0.2 | ClassicalErgodicTheory §2.4 | yes, main | yes: weak mixing of an action | |
| 0.4 | CompactGroups §5.2 (RepresentationTheory/CompactGroups) | yes, main | yes: representative functions dense in `L²(G)` | |
| 1.2 | CompactGroups §5.2 (RepresentationTheory/CompactGroups) | yes, main | yes: representative functions dense in `L²(G)` | |
| 2.2 | CompactGroups §5.2 (RepresentationTheory/CompactGroups) | yes, main | yes: representative functions dense in `L²(G)` | |
| 1.1, 3.3 | ClassicalErgodicTheory §0.2 | yes, main | yes: Koopman representation | |
| 1.1, 1.3 | ClassicalErgodicTheory §2.3 | yes, main | yes: `HasDiscreteSpectrum`, eigenvalue group, spectral HvN | |
| 1.1, 1.4 | ClassicalErgodicTheory §2.4 | yes, main | yes: finite-dimensional part, characters | |
| 1.2, 1.3, 3.1 | LocallyCompactAbelianGroups §1.2 | yes, main | yes: bi-annihilator gives density | |
| 1.3, 3.1, 3.2, 3.4 | LocallyCompactAbelianGroups §1.1 | yes, main | yes: dual group | |
| 1.3, 3.4 | LocallyCompactAbelianGroups §1.5 | yes, main | yes: compact iff discrete dual | |
| 1.3, 3.2 | VonNeumannAlgebras §11.12 | yes, main | yes: evaluation map is an isomorphism | |
| 1.4, 2.1, 2.2, 2.4 | ClassicalErgodicTheory §0.8 | yes, main | yes: disintegration, relative products | |
| 1.4, 2.2, 2.3, 3.3 | GeometryOfNumbersAndQuadraticArithmetic §4.2 | yes, main | yes: `ActionErgodicKernel` for countable groups | |
| 2.4, 4.2 | ClassicalErgodicTheory §1.5 | yes, main | yes: relative weak mixing | |

- Source locators checked against the text: 13. JamneshanTaoMS Theorems 1.1 and 1.6, §4, §6 (lines 50–58, 273–289, 634–682, 845–848). JamneshanTaoMZ Theorems 1.6(ii) and 1.7(ii), §10, §11 (lines 304–346, 1669–1749, 1754–1797). JamneshanFZ Theorems 1.1 and 1.2, Remark 4.2, Theorem 5.3 with its proof, Remark 5.5 (lines 66–94, 1005–1008, 1334–1406).
- Library declarations opened at the pin, Tau Ceti: `IsFactorMapSMul` and `of_map_smul` (`Dynamics/Ergodic/Action/Factor.lean`); `aeSMulInvariants` (`…/AEInvariants.lean`); `factorDisintegration`, `relativeIndependentJoining` and `relativeSelfJoining` (`…/Factor/RelativeProduct.lean`); `cocycle` and `cocycle_add` (`Dynamics/Cocycle/Basic.lean`); `Measure.exists_isProjectiveLimit_nat`; `Ergodic.koopmanEigenvalues`; `IsIsomorphismModNullSMul`; `WeakMixingSMul`; the selection theorems.
- Library declarations opened at the pin, Mathlib: 14, including `AddCommGrpCat.injective_of_divisible`, `tendsto_eLpNorm_condExp`, `Ordinal.limitRecOn` and `IsProjectiveLimit`. Neither `Subgroup.IsClosed` nor `Subgroup.IsOpen` exists.
- Duplication: no measurable cocycle, skew product, Kronecker factor or compact extension in pinned Mathlib or Tau Ceti.
- Cross-roadmap citations resolved: 15 sections across five roadmaps on main, all present and stating what is used. Ownership against the open pull requests was checked with the roadmap search: nothing found. Overlap check: read ClassicalErgodicTheory (main and its open revision), PolynomialOrbitsAndCubeGroups and InvariantDescriptiveSetTheory. Factor maps, joinings, relative products, relative weak mixing and the spectral Halmos–von Neumann theorem are shared, owned by ClassicalErgodicTheory and cited here; nothing else is shared.
- Dependency check: `depcheck: 42 roadmaps, 139 edges, 0 problem(s)`.
- Elaboration: `lake env lean` on `Suggested.lean` gives 13 `sorry` warnings and nothing else. I compared the elaborated type of each of the 33 declarations with its README statement. The five apparently dropped binders are measurable-space instances that the purely algebraic declarations (`StrictCocycle` and its two lemmas, `SkewProduct`, `SkewProduct.toProd`) do not need. No change.
- Automatic checks: the one failed check, a proposed name in code font, is real and is N01.
- Downstream use: Furstenberg–Zimmer, 7 clauses. Countable `Γ` on a standard Borel space → Mathlib `StandardBorelSpace`, `MeasurableConstSMul`; ergodic `μ` → Mathlib `ErgodicSMul`; factor σ-algebra → §0.1 `IsFactorAlgebra`; tower and stable level → §4.1 `distalTower`, `exists_distalTower_succ_eq`; factor map realizing the level → §0.1 `exists_factorMap_comap_eq`; relative weak mixing → ClassicalErgodicTheory §1.5, `TauCeti.relativeSelfJoining`; distality and uniqueness → §§4.1–4.2. Absent in Lean (R01).
- Downstream use: Kronecker factor as a rotation (consumed by HostKraSeminormsAndCubeMeasures), 6 clauses. Commutative countable `Γ` → Mathlib; ergodic standard system → Mathlib; compact metrizable `Z` with Haar probability → Mathlib `IsHaarMeasure`, CompactGroups §0.1; dense `c` → `DenseRange`; equivariant measure-preserving `π` → `MeasurePreserving`; `π⁻¹(Z) = kroneckerFactor` modulo `μ` → §1.1, `EqModNull`. Stated in Lean.
- Downstream use: invariant sets of a product (consumed by HostKraSeminormsAndCubeMeasures), 4 clauses. Two systems → Mathlib; diagonal action → Mathlib `Prod.smul`; invariant σ-algebra → `TauCeti.aeSMulInvariants`; product of Kronecker factors modulo null sets → §1.1, `MeasurableSpace.prod`, `LEModNull`. Stated in Lean.

Source independence: 18 passages compared with 3 sources (the 13 locators above, plus five further passages: the §2.1 definitions, the §2.3 statement and route, the §3.2 route and the §4.2 statement). None is shared beyond forced phrasing; the longest common run is six words, "a homomorphism … that is the identity on". The largest share is HostKra2005, about 15 of 64 locators; its contents could not be read, so this was not tested. Layer 3 cites its Appendix C lemmas roughly in their order (C.1–C.2, C.1, C.3–C.6, C.9), and §3.3 needs §3.2.

Research link: Layer 4 is the Furstenberg–Zimmer structure theory behind Furstenberg's ergodic proof of Szemerédi's theorem (Furstenberg 1977). Layers 0–3 (cocycle cohomology, Moore–Schmidt, the Kronecker factor) are inputs to Host and Kra's structure theorem (Host–Kra 2005, Appendix C). This rests on the README's motivation and on JamneshanTaoMS §1.2 (line 103), which says that theorem relies on Moore–Schmidt.

Scope: mainstream mathematics — headline targets in Zimmer, Illinois J. Math. 20 (1976), two papers; Mackey, Illinois J. Math. 8 (1964); Host–Kra, Ann. of Math. 161 (2005); Moore–Schmidt, Proc. LMS 40 (1980). Venues verified from DOI landing pages (Project Euclid, Annals) and the JamneshanTaoMS bibliography; no source author matches kim-em.

## Not verifiable

- HostKra2005 (Appendices A.1 and C, §3.2, formulas (6) and (7)): the DOI resolves to annals.math.princeton.edu, a host in no licence class.
- Host–Kra 2018, *Nilpotent Structures* (Ch. 3–5): the AMS landing page returned HTTP 403.
- Zimmer 1976, *Extensions* (§3, Lemmas 3.3 and 3.6, Theorems 3.5, 3.9 and 4.3, Corollary 3.8, and his conventions described in §2.2): the Project Euclid PDF returned a bot-check page.
- Zimmer 1976, *Generalized discrete spectrum* (Definitions 7.9 and 8.4, Theorems 7.3, 8.7 and 9.11, Corollary 7.10, Proposition 8.6): Project Euclid landing page, no PDF.
- Mackey 1964, Theorem 1: Project Euclid landing page, no PDF.
- Moore–Schmidt 1980, Theorem 4.3: Wiley returned HTTP 403. The statement was checked through JamneshanTaoMS Theorem 1.1, which attributes it.
- Glasner 2003 (Ch. 9–10): AMS returned HTTP 403.
- Furstenberg 1977: paywalled publisher. Furstenberg 1981 book: no open copy.
- Halmos–von Neumann 1942: the landing page is JSTOR, a host in no licence class.

## Source issues

- **Misprint** in JamneshanTaoMZ at §11, p. 45: the source says the transfer function `Φ` lies in `Cond_Y(H)` and its concrete model maps into `H`; it should be `Cond_Y(K)` and `K`, as in §10, p. 43, since `ρ` is `K`-valued; affects nothing.

## For the human reviewers

- Not tested: HostKra2005, the source with the largest share of locators (about 15 of 64), could not be read (no host in a licence class), so its wording and its table of contents were not compared with the README.
