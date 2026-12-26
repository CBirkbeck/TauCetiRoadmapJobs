# Review of GradedCentresAndHQFTComparison (pull request #6725 at ccec213)
**Verdict:** accepted

**Summary.** The incremental update is accepted: the shared rigid relative-centre construction now has one owner, and both consumers cite it. No findings, small corrections or format notes remain in the changed passages. The earlier limitations on source and diagram verification remain for human review.

## Previous findings

- R01 — repaired: §0.2, lines 111–113, consumes OcneanuRigidity §1.9. BraidedFusionAndModularData §5.2 at #6845 also consumes §1.9; the supplier states both inherited pairings without fusion or finiteness assumptions.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §0.2 inherited duals; supplier §1.9 right mate | Finite-support ℤ-graded ℚ-vector spaces; unit object with half-braiding σₙ=2ⁿ; Y=δ₁⊕δ₋₁ | σ=diag(2,½); right mate=diag(½,2); products=diag(1,1), as required by evaluation. | Using σ instead gives diag(4,¼), so the inverse is essential. | Ownership repair verified. |
| Supplier §1.9 left inverse mate | Same two-term Y and σ | Displayed inverse mate=diag(2,½); forward half-braiding=diag(½,2); both inverse composites=I₂. | Direction and left/right convention agree. | Typed composites elaborate. |
| §0.2 preservation of pairings; supplier §1.9 example | Trivial representations inside Repℂ(C₂); X=sign | Dual sign has character −1; tensor character=1; evaluation and coevaluation scalars=1; both triangles=1. | Ambient pairings lift unchanged. | Prior duplicate target replaced by citation. |
| §0.2 split idempotents | Vecℚ; e=diag(1,0); canonical interchange | e²=e=diag(1,0); pq=1 on ℚ; qp=e on ℚ². | Lift has the same splitting. | Wording retained. |
| §0.2 pivotal and trace comparison | Trivial representations inside Repℂ(C₂); X=1⊕sign; f=diag(2,3) | Lifted left/right traces=5; ambient left/right traces=5; dual matrix=diag(2,3). | Supplied pairings support the retained pivotal target. | Supplier contract verified. |
| §0.2 purity and full unit-subcategory comparison | Vecℚ; unit scalar 3; X=ℚ² | Both unit actions=3I₂; End of each unit=ℚ; forgetting sends 3 to 3. | Purity gives naturality and the stated unit-endomorphism identification. | Wording retained. |
| §0.2 kernels and cokernels | Vecℚ; f=diag(1,0); tensor by ℚ² | Kernel/cokernel dimensions before tensoring=1; after tensoring=2; tensors of kernel/cokernel also have dimension 2. | Exactness hypothesis is explicit. | Wording retained. |
| §0.2 neutral-component identification using inherited pairings | C=Vecℤ, neutral part Vec; degree-zero line | Both centres give the ordinary line dual; both evaluations=1; both traces of scalar 3=3. | No finite-group assumption enters. | Supplier use verified. |

The adversarial rows for untouched statements stand as in the previous review of ae98422.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.2 | OcneanuRigidity §§1.1–1.2, 1.9 | §§1.1–1.2 on main; §1.9 in this PR | yes | Native carrier/comparison; §1.9 explicitly uses general rigid inclusions independently of its layer's fusion hypotheses. |
| 0.2 | TensorMoritaAndCentres §3.1 | main | yes | Ordinary finite centre comparison; its finite hypotheses are not used for the general rigid lift. |
| 0.2 | PivotalSpherical §§2.1, 3.1–3.4 | main | yes | Scalar traces, composition pairing, dual bases and split-simple families; hypotheses preserved. |

- Sources: the changed portion of seeded §0.2 checked against [GC] §§4.1–4.3, equations (17)–(18), Theorem 4.1 (printed pp. 11–12); dual naming against §2.3 (pp. 4–5). No new target, source or layer in this folder.
- Libraries: opened `RelativeHalfBraiding`, `RelativeCenter`, `Hom`, category and forgetful functor in `TauCeti/CategoryTheory/Monoidal/Center/Relative/Basic.lean:74`, 193, 206, 223, 256; `centerEquiv` in `Relative/Functoriality.lean:248`; additive/linear instances in `Relative/Preadditive.lean:179`; exact pairings and duals in `Mathlib/CategoryTheory/Monoidal/Rigid/Basic.lean:77`, 235, 242.
- Ownership: three supplier rows resolved; #6845 §5.2, `TauCetiRoadmap/BraidedFusionAndModularData/README.md:275`, now cites §1.9. Object searches on main, open heads and the pins found no competing general rigid-lift owner.
- Automatic checks: all worker checks passed, including the targeted build, dependency, section and supplier-gap checks; independent dependency and section reruns passed, with output below. No failed check was set aside.
- Lean: direct elaboration passed with only `sorry`; targeted build passed with `sorry` and a module-system advisory. Explicit `#check @relativeCentreHom_comp` retained both category instances. Its unchanged sanity check closes with `intro Y; simp [hg, reassoc_of% hf]`; both supplier mate composites elaborate with native associators/unitors.
- Change audit: exactly 41 changed lines since ae98422 in this folder; the PR adds this folder and OcneanuRigidity §1.9 only. Metadata retains `core = true`; no pre-existing fingerprint changes here. Title and description accurately name the addition, supplier ownership, companion citation and merge order.
- Filed text: none found.

Dependency and section output:

```text
depcheck: 154 roadmaps, 794 edges, 0 problem(s)
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ReshetikhinTuraevSurgeryInvariants (#6675 at 25ff4f0); ModularFunctorsAndAnomalyReconstruction (#6794 at bbe1e28); TuraevViroStateSum (#6681 at a90209d); CrossedModuleHomotopyStateSums (#6715 at 4982587); TuraevViroCentreComparison (#6718 at 930351e)
sections: 0 finding(s) against bf9de10230f2 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Overlap check: rechecked the changed ownership in OcneanuRigidity and BraidedFusionAndModularData: §1.9 owns the inherited rigid lift; §0.2 here owns the pivotal, trace and graded comparisons; #6845 §5.2 retains finite comparisons/coends/dimensions. The earlier scope checks of TuraevViroCentreComparison, CrossedModuleHomotopyStateSums, ReshetikhinTuraevSurgeryInvariants, TuraevViroStateSum, ModularFunctorsAndAnomalyReconstruction, DiagrammaticCoherence, FusionExtensionsAndBrauerPicard and ConcreteFusionCategories stand; their objects are unchanged by this repair.

Source independence: changed passages only: six passages compared with one source, [GC] §4.2, including the overview attribution, inherited-duality paragraph, pivotal/trace wording, abelian/unit wording, supplier contract and Lean docstring; no copied expression or reused material found. Largest share remains [III], 16 of 44 citation groups before References. No layer was added, removed or reordered; the previous independent-arrangement assessment stands.

Research link: Turaev–Virelizier (2013, 2020) construct graded centres and use them to identify state-sum and surgery graph HQFTs; [GC] Theorem 5.1 and [III] Theorems 1.1–1.2. Sözer–Virelizier (2023), §8.8 and Theorem 9.5, place the pointed-group theory in crossed-module HQFTs. These connections are explicit in the sources.

Scope: mainstream mathematics — algebra/topology; verified article and author publication records: [GC], JPAA 217 (2013); [I–III], IJM 23/25/31 (2012/2014/2020); [Mü], JPAA 180 (2003); [SV], Advances in Mathematics 428 (2023); [TV], Birkhäuser (2017); [HQFT], EMS (2010).

## Not verifiable

- Carried from ae98422: [UC] Proposition 3.5 and Theorems 7.1/7.9 were unavailable through the authorized sources service, which rejected the publisher host; these unchanged passages were not reopened.
- Carried from ae98422: [HQFT] Chapter VII and [TV] Theorem 5.4, §15.7, Theorems 16.1–16.2, §17.4 and Lemma 17.2 remain indirect book locators; retrieval was unavailable in that review.
- Carried from ae98422: full graphical details in [GC], [II] and [III] remain visually unverified. This review checked the changed supplier's algebraic mate types and numerical controls, not the unchanged graphical constructions.

## Source issues

- none

## For the human reviewers

- [UC] and the [TV]/[HQFT] book passages could not be read through the authorized service. Their independent locator/proof verification remains outstanding; the report distinguishes the article statements actually read from those indirect book references.
- The diagram images in [GC], [II] and [III] were not visually verified. In particular, the full tensorator and colored-move checks exceed the algebraic types and small controls verified here.
