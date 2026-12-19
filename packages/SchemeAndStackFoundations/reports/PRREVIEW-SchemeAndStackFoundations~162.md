# Review of SchemeAndStackFoundations (pull request #7182 at 042160b)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 29 changed lines since `328cbd6`. The change adds one supplier section, §1.33 (the Grothendieck abelian and symmetric monoidal structure of `Stacks.QCoh X` for an algebraic stack, with strong symmetric monoidal, cocontinuous pullback), at the end of Layer 1, and one sentence for TannakaDualityForStacks under the downstream consumers. I checked the statement against Stacks tags 06WV and 0781, the cited Tau Ceti and Mathlib declarations at the pins, the consumer sentence against TannakaDualityForStacks at this head, and the dependency, section and elaboration checks. Accepted, with three small corrections and no format note, none blocking; nothing is left for a human to decide. The previous review of this head had no findings; its small corrections stand as below, since the head is unchanged.

## C01 — Another open pull request also adds a §1.33 to this roadmap, on a different subject

DonaldsonThomasTheoryDictionary's open pull request appends "### 1.33 Good moduli spaces" at the same place, the end of Layer 1. The second to merge renumbers its addition and its citations. The description of this pull request already says so and lists the citations concerned (TannakaDualityForStacks §0.1 and its Needs line, its scope paragraph, its supplier contract, its `Suggested.lean` docstring, and the consumer sentence at README line 10125), so nothing needs changing now.

## C02 — The comparison with schemes does not say along which equivalence it holds

The last sentence of §1.33 (line 4599), "On a scheme the structure is Tau Ceti's on `TauCeti.AlgebraicGeometry.QuasicoherentSheaf`", is a comparison an implementer must prove, but it names no functor. The intended one is §1.22's *QCoh.ofSpaceEquiv* followed by §1.11's comparison with schemes, that is, evaluation at `𝟙_T` for `X = h_T`; under it `(F ⊗ G)_{𝟙} = F_{𝟙} ⊗ G_{𝟙}` is the tensor product of Tau Ceti's full monoidal subcategory of `T.Modules`, so the claim is true. One clause would settle it: "under §1.22's *QCoh.ofSpaceEquiv*, which is then a symmetric monoidal equivalence, the structure is Tau Ceti's …".

## C03 — The Check takes `BG` for every affine group scheme, while §1.33 is stated for algebraic stacks

The Check (line 4608) takes "an affine group scheme `G` over a field `k`". `BG` is an algebraic stack only when `G` is of finite type over `k`; for an infinite profinite group scheme the classifying stack is not algebraic, and §1.33 says nothing about it. The computed values are right (for `𝔾_m`: `k(a) ⊗ k(b) = k(a+b)`, unit `k(0)`). Writing "an affine group scheme `G` of finite type over a field `k`" matches the Check to the statement, as §1.22a does.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| §1.33: `Stacks.QCoh X` Grothendieck abelian (Stacks 0781 (1)) | `Spec k`; `B𝔾_m` over `k`; empty stack | `Vect_k`, generator `k`; ℤ-graded spaces, generator `⊕ₙ k(n)`; zero category, generator `0` | holds | none |
| §1.33: colimits computed among all `O_X`-modules (06WV (4)) | cokernels versus kernels | 06WV (3): inclusion right exact, not exact; §1.33 claims colimits only, not kernels | holds | none |
| §1.33: tensor product quasi-coherent, `(F ⊗ G)_x = F_x ⊗ G_x` (06WV (5)) | `X = Spec A`, `x : Spec B → X`, `F = M~`, `G = N~` | left `B ⊗_A (M ⊗_A N)`; right `(B ⊗_A M) ⊗_B (B ⊗_A N)`; isomorphic | holds | none |
| §1.33: `⊗` preserves colimits in each variable (exactness not claimed) | `Spec ℤ`: `ℤ/2 ⊗ (ℤ →2 ℤ)`; direct sums | map becomes `0 : ℤ/2 → ℤ/2`, so not left exact, as not claimed; `M ⊗ ⊕Nᵢ = ⊕(M ⊗ Nᵢ)` | holds | none |
| §1.33: *QCoh.pullback* `f` strong symmetric monoidal, cocontinuous | `f : Spec k → B𝔾_m`; `f = 𝟙` | `f^*(k(1) ⊗ k(1)) = f^*k(2) = k`; `f^*k(1) ⊗ f^*k(1) = k`; `f^*O = O`; identity gives identity | holds | none |
| §1.33 Check on `QCoh(BG)` | `G = 𝔾_m`; `G = ℤ/2`, char ≠ 2; `G` profinite infinite | coaction on `k(a) ⊗ k(b)` is `t^a·t^b`, so `k(a+b)`; sign ⊗ sign = trivial; third case: `BG` not algebraic | true; finite type missing | C03 |
| §1.33: on a scheme, Tau Ceti's structure | `X = h_T`, evaluation at `𝟙_T` | `(F ⊗ G)_{𝟙} = F_{𝟙} ⊗ G_{𝟙}`, the tensor of the full monoidal subcategory; unit `O_T ↦ O_T` | holds; equivalence unnamed | C02 |
| Consumer sentence, README lines 10125–10127 | every `SchemeAndStackFoundations §` citation of TannakaDualityForStacks at this head | cited: 0.2, 0.2a, 0.12, 0.15, 0.21, 1.1, 1.1a, 1.3–1.10 (incl. 1.9), 1.18–1.23, 1.33, 4.8, 4.10; listed: the same | true | none |
| Placement and id of §1.33 | Layer 1 at the merge base | last unit §1.32, then Examples; no earlier token `1.33` as an id; next free id 1.33 | correct | C01 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §1.33 | SchemeAndStackFoundations §1.22 (own) | yes | yes: `Stacks.QCoh`, compatible families, *QCoh.pullback*, abelian for algebraic stacks | |
| §1.33 | Tau Ceti `TauCeti.AlgebraicGeometry.QuasicoherentSheaf`, `MonoidalCategory`, `SymmetricCategory` instances | yes, `TauCeti/AlgebraicGeometry/Modules/Quasicoherent/Basic.lean` | yes: full monoidal, symmetric subcategory of `X.Modules` | |
| §1.33 | Tau Ceti `QuasicoherentSheaf.pullback`, `Functor.Braided` instance | yes, same file (`pullback`); `Modules/Pullback/Monoidal/Basic.lean` (`pullbackBraided`) | yes: braided for every scheme morphism | |
| §1.33 | Mathlib `IsGrothendieckAbelian`, `MonoidalCategory`, `SymmetricCategory`, `Functor.Braided`, `PreservesColimitsOfSize` | yes, at the pin | yes | |

- Source locators checked against the text: 2 of 2 in the changed passages. Stacks, Sheaves on Algebraic Stacks, Lemma 96.15.1 (06WV): (4) all colimits, agreeing with those of `Mod(O_X)`; (5) the tensor product of two quasi-coherent modules, formed in `Mod(O_X)`, is quasi-coherent. Proposition 96.15.2 (0781) (1): Grothendieck abelian. Both for an algebraic stack, as §1.33 states.
- Library declarations opened at the pins: 4 Tau Ceti (`QuasicoherentSheaf`, its `MonoidalCategory` and `SymmetricCategory` instances, `QuasicoherentSheaf.pullback` in `Modules/Quasicoherent/Basic.lean`; `QuasicoherentSheaf.pullbackBraided` in `Modules/Pullback/Monoidal/Basic.lean`) and 5 Mathlib classes (`CategoryTheory/Monoidal/Category.lean`, `Monoidal/Braided/Basic.lean`, `Limits/Preserves/Basic.lean`, `Abelian/GrothendieckCategory/Basic.lean`). The pinned Tau Ceti has no quasi-coherent modules on stacks.
- Cross-roadmap citations resolved: the 13 ids and ranges of the consumer sentence exist in this README; TannakaDualityForStacks §0.1, its Needs lines and its `### From SchemeAndStackFoundations` at this head.
- Duplication: searched the open heads and main for the tensor product of quasi-coherent modules on stacks. QuasicoherentSheavesOnPrestacks (open) treats the ∞-categorical `QCoh` of prestacks, another object; StackPointsAndResidualGerbes (main) asks this roadmap for the structure and does not own it; nothing else states it. Merge base against head: 0 layers or items removed or retitled, 29 insertions, 0 deletions.
- Overlap check: read QuasicoherentSheavesOnPrestacks, EtaleCohomologyFoundations, ModularCurves, AlgebraicModuliForArithmeticGeometryPartII, AlgebraicModuliForArithmeticGeometry (open), PurityForFlatCohomology, StackPointsAndResidualGerbes, FunctorOfPoints (main); the list by results was empty. Shared: the tensor product on `Stacks.QCoh`, owner SchemeAndStackFoundations (StackPointsAndResidualGerbes consumes it); nothing else shared.
- Dependency check: `depcheck: 52 roadmaps, 188 edges, 0 problem(s)`; no UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against 328cbd6e9868 (CYCLE, UNRESOLVED and HELD block)`.
- Automatic checks: all passed. `TauCetiRoadmap/SchemeAndStackFoundations/Suggested.lean` elaborates with exit 0 and 66 `sorry` warnings, nothing else; the change adds no declaration. No hidden text, link or HTML comment in the added lines. The pull request changes nothing outside the two folders it names.
- Seeded sample: none of the 15 sampled targets lies in or is affected by the change; their locators were not re-verified, per the rule for a review of a change. Downstream use: TannakaDualityForStacks §0.1's standing structure, 5 clauses: Grothendieck abelian → §1.33 (0781); symmetric monoidal with unit `O_X` → §1.33; `⊗` cocontinuous in each variable → §1.33; `(F ⊗ G)_x = F_x ⊗ G_x` → §1.33; `f^*` cocontinuous strong symmetric monoidal → §1.33. Pull request text: its second paragraph describes the addition as the head has it.

Source independence: 4 passages compared (the three sentences of §1.33 and its Check) with 1 source (Stacks 06WV and 0781), changed passages only; none shared beyond standard names; largest share Stacks, 2 of 2 locators; arrangement not compared (no layer added, removed or reordered).

Research link: §1.33 is the tensor structure on quasi-coherent sheaves of an algebraic stack from which Hall–Rydh (2019) start coherent Tannaka duality; TannakaDualityForStacks §0.1 builds Brandenburg–Chirvasitu (2014), Lurie and Hall–Rydh on it. Rests on the consumer's README at this head and on the Stacks Project tags read.

Scope: mainstream mathematics — §1.33 (algebraic geometry) is stated in Hall–Rydh, Algebra & Number Theory 13 (2019), Example 3.3, with the venue checked against the arXiv journal reference. It is also in the Stacks Project, tags 06WV and 0781, which this roadmap cites throughout. The pull request's author (`kim-em`) is not an author of these sources.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
