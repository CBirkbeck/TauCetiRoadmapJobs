# Review of SchemeAndStackFoundations (pull request #7182 at 042160b)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 29 changed lines since `328cbd6`. The change adds one supplier section, §1.33 (Grothendieck abelian and symmetric monoidal structure on `Stacks.QCoh` of an algebraic stack, with strong symmetric monoidal pullback), at the end of Layer 1, plus one sentence under the downstream consumers for TannakaDualityForStacks. Both are correct. §1.33 is true, sourced at the right Stacks tags and stated nowhere else. The consumer sentence names exactly the sections TannakaDualityForStacks cites. Accepted, with three small corrections and one format note, none blocking. Nothing is left for a human to decide.

## C01 — Another open pull request also adds a §1.33 to this roadmap, with a different subject

DonaldsonThomasTheoryDictionary's open pull request appends "### 1.33 Good moduli spaces" at the same place, the end of Layer 1. Whichever of the two merges second must renumber its addition and the citations that point to it. Here those citations are TannakaDualityForStacks §0.1, its Needs line and its supplier contracts, plus the consumer sentence at README line 10125.

## C02 — The comparison with schemes does not say along which equivalence it holds

The last sentence of §1.33 (line 4598), "On a scheme the structure is Tau Ceti's on `TauCeti.AlgebraicGeometry.QuasicoherentSheaf`", is a comparison an implementer has to prove, but it names no functor. The intended equivalence is §1.22's *QCoh.ofSpaceEquiv* followed by §1.11's *QCoh.ofSchemeEquiv*, i.e. evaluation at `𝟙_T` for `X = h_T`. Under it, `(F ⊗ G)_{𝟙} = F_{𝟙} ⊗ G_{𝟙}` is the tensor product of Tau Ceti's full monoidal subcategory of `T.Modules`, so the claim is true. One clause would fix it: "under §1.22's *QCoh.ofSpaceEquiv* and §1.11's *QCoh.ofSchemeEquiv*, which are symmetric monoidal equivalences, the structure is Tau Ceti's …".

## C03 — The Check uses `BG` for every affine group scheme, but §1.33 is stated only for algebraic stacks

The Check (line 4608) takes "an affine group scheme `G` over a field `k`". `BG` is an algebraic stack only when `G` is of finite type over `k` (flat and locally of finite presentation). An infinite profinite group scheme gives an fpqc stack about which §1.33 says nothing. The computed values are right: for `𝔾_m`, `k(a) ⊗ k(b) = k(a+b)` and the unit is `k(0)`. Writing "an affine group scheme `G` of finite type over a field `k`" would match the Check to the statement, as §1.22a already does.

## N01 — The consumer list could also name StackPointsAndResidualGerbes

StackPointsAndResidualGerbes (on main) declares gap:qcoh-stacks-abelian-tensor, which asks this roadmap for quasi-coherence of tensor products on stacks and for pullback preserving colimits and tensor products. §1.33 now answers it. A second consumer sentence naming that roadmap would let its next revision cite §1.33.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| §1.33: `Stacks.QCoh X` Grothendieck abelian (Stacks 0781) | `Spec k`; `B𝔾_m` over `k`; empty stack | `Vect_k` with generator `k`; graded spaces with generator `⊕ₙ k(n)`; zero category with generator `0`. Filtered colimits exact in each | holds | none |
| §1.33: colimits agree with those of `O_X`-modules (06WV (4)) | kernels, Descent Lemma 10.2's example | inclusion is right exact, not left exact; §1.33 claims colimits only | holds | none |
| §1.33: `(F ⊗ G)_x = F_x ⊗ G_x` | `X = Spec A`, `x : Spec B → X`, `F = M~`, `G = N~` | left `B ⊗_A (M ⊗_A N)`; right `(B ⊗_A M) ⊗_B (B ⊗_A N)`, isomorphic | holds | none |
| §1.33: `⊗` cocontinuous in each variable, not claimed exact | `Spec ℤ`, `ℤ/2 ⊗ (ℤ →·2 ℤ)`; direct sums | the map becomes `0 : ℤ/2 → ℤ/2` (not exact, not claimed); `M ⊗ ⊕Nᵢ = ⊕(M ⊗ Nᵢ)` | holds | none |
| §1.33: *QCoh.pullback* `f` strong symmetric monoidal, cocontinuous | `f : Spec k → B𝔾_m` | `f^*(k(1) ⊗ k(1)) = f^*k(2) = k`; `f^*k(1) ⊗ f^*k(1) = k ⊗ k = k`; `f^*O = O` | holds | none |
| §1.33 Check on `QCoh(BG)` | `G = 𝔾_m`; `G = ℤ/2`, char ≠ 2 | coaction on `k(a) ⊗ k(b)` is `t^a t^b = t^{a+b}`, so `k(a+b)`; unit `k(0)`; sign ⊗ sign = trivial | true; finite type needed for `BG` algebraic | C03 |
| §1.33: on a scheme, Tau Ceti's structure | `X = h_T`, evaluation at `𝟙_T` | `(F ⊗ G)_{𝟙} = F_{𝟙} ⊗ G_{𝟙}` = tensor of Tau Ceti `fullMonoidalSubcategory`; unit `O_T ↦ O_T` | holds; equivalence unnamed | C02 |
| Consumer sentence, README line 10125 | TannakaDualityForStacks §0.1 and its supplier contracts | §1.33 is cited in §0.1 (statement and Needs); the listed ids are exactly those in its `### From SchemeAndStackFoundations` | true | none |
| Placement and id of §1.33 | old text of Layer 1 | last unit §1.32; no earlier mention of 1.33; next free id 1.33; DonaldsonThomasTheoryDictionary also adds §1.33 | correct | C01 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §1.33 | SchemeAndStackFoundations §1.22 (own) | yes, line 3974 | yes: `Stacks.QCoh`, compatible families, *QCoh.pullback* | |
| §1.33 | Tau Ceti `TauCeti.AlgebraicGeometry.QuasicoherentSheaf` with `MonoidalCategory`, `SymmetricCategory` | yes, `TauCeti/AlgebraicGeometry/Modules/Quasicoherent/Basic.lean` | yes: full monoidal and symmetric subcategory of `X.Modules` | |
| §1.33 | Tau Ceti `QuasicoherentSheaf.pullback` with `Functor.Braided` | yes, `Quasicoherent/Basic.lean` (`pullback`), `Pullback/Monoidal/Basic.lean` (`pullbackBraided`) | yes: braided for every scheme morphism | |
| §1.33 | Mathlib `IsGrothendieckAbelian`, `MonoidalCategory`, `SymmetricCategory`, `Functor.Braided`, `PreservesColimitsOfSize` | yes, at the pin | yes | |

- Source locators checked: 2 of 2 in the changed text. Stacks, Sheaves on Algebraic Stacks, Lemma 15.1 (4)–(5) (06WV) gives colimits computed among `O_X`-modules and quasi-coherent tensor products. Proposition 15.2 (1) (0781) gives Grothendieck abelian. Hall–Rydh Example 3.3 (arXiv v3) states the same structure and that `f^*` is a cocontinuous tensor functor.
- Library declarations opened at the pins: 5 Tau Ceti (`QuasicoherentSheaf` and its two instances in `Modules/Quasicoherent/Basic.lean` lines 74–86; `QuasicoherentSheaf.pullback` at line 147; `pullbackBraided` in `Modules/Pullback/Monoidal/Basic.lean` line 111) and 5 Mathlib (`Monoidal/Braided/Basic.lean` lines 363 and 526; `Limits/Preserves/Basic.lean` line 94; `Abelian/GrothendieckCategory/Basic.lean` line 71; `Monoidal/Category.lean` line 162). Pinned Tau Ceti has no quasi-coherent modules on stacks.
- Cross-roadmap citations resolved: the 13 ids of the consumer sentence, all present in this README; TannakaDualityForStacks §0.1 and its supplier list at this head.
- Duplication: QuasicoherentSheavesOnPrestacks's open pull request treats the ∞-categorical `QCoh` of prestacks, a different object; StackPointsAndResidualGerbes (main) asks for this structure as a gap and does not own it; the other roadmaps searched, on main and open, state nothing of it.
- Overlap check: read QuasicoherentSheavesOnPrestacks, EtaleCohomologyFoundations, ModularCurves, AlgebraicModuliForArithmeticGeometryPartII, WeightedBlowUps (open), PurityForFlatCohomology, StackPointsAndResidualGerbes, FunctorOfPoints (main). Shared: StackPointsAndResidualGerbes consumes `Stacks.QCoh`'s tensor product, which this roadmap owns. Nothing else is shared. The results list was empty.
- Dependency check output: `depcheck: 45 roadmaps, 160 edges, 0 problem(s)`. No UPWARD or CYCLE line.
- Automatic checks: all passed. Elaboration of `TauCetiRoadmap/SchemeAndStackFoundations/Suggested.lean` exits 0, with 66 `sorry` warnings and nothing else. The change adds no declaration, and the elaborated signatures are unchanged from main.
- Seeded sample: none of the 15 sampled targets lies in or is affected by the change, so per the incremental rule their locators were not re-verified. §§1.1 and 4.8, named in the consumer sentence, exist with the subjects TannakaDualityForStacks cites them for.
- Downstream use: TannakaDualityForStacks §0.1's standing structure, 5 clauses: Grothendieck abelian → §1.33 (0781); symmetric monoidal, unit `O_X` → §1.33; `⊗` cocontinuous in each variable → §1.33; `(F ⊗ G)_x = F_x ⊗ G_x` → §1.33; `f^*` cocontinuous tensor functor for every `f` → §1.33.

Source independence: 4 passages compared (the three sentences of §1.33 and its Check) with 2 sources (Stacks 06WV/0781, Hall–Rydh Example 3.3), changed passages only; none shared beyond standard names ("Grothendieck abelian category"); largest share Stacks, 2 of 2 locators; arrangement not compared (no layer added, removed or reordered).

Research link: §1.33 is the structure Hall–Rydh (2019) take as their Example 3.3, the starting point of coherent Tannaka duality. TannakaDualityForStacks §0.1 builds Brandenburg–Chirvasitu (2014), Lurie and Hall–Rydh on it. This rests on the consumer's README and on the Hall–Rydh text, which I read.

Scope: mainstream mathematics — §1.33 (algebraic geometry) is stated in Hall–Rydh, Algebra & Number Theory 13 (2019), Example 3.3, with the venue checked against the arXiv journal reference. It is also in the Stacks Project, tags 06WV and 0781, which this roadmap cites throughout. The pull request's author (`kim-em`) is not an author of these sources.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
