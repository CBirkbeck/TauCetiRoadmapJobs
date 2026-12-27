# Review of SchemeAndStackFoundations (pull request #7182 at d091046)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 33 changed lines since `1852cce`. The change adds one supplier section, §1.33 (the Grothendieck abelian and symmetric monoidal structure of `Stacks.QCoh X` for an algebraic stack, with strong symmetric monoidal, cocontinuous pullback, and the comparison with Tau Ceti's structure on a scheme), and one sentence for TannakaDualityForStacks under the downstream consumers. I checked each clause of §1.33 against Stacks tags 06WV and 0781 and on instances, the cited Tau Ceti and Mathlib declarations at the pins, the consumer sentence against TannakaDualityForStacks at this head, and the dependency, section and elaboration checks. The previous review had no findings; two of its three small corrections are repaired and the third stands. Accepted, with two small corrections and no format note, none blocking; nothing is left for a human to decide.

## C01 — Another open pull request also adds a §1.33 to this roadmap, on a different subject

DonaldsonThomasTheoryDictionary's open pull request appends "### 1.33 Good moduli spaces" to Layer 1 and cites it as `SchemeAndStackFoundations §1.33` (its README, lines 1217 and 1500), and the two heads conflict in this README. The second to merge renumbers its addition and its citations. The description of this pull request already says so and lists the places concerned, so nothing needs changing now.

## C02 — The consumer sentence omits §5.7, which TannakaDualityForStacks now cites

The sentence under the downstream consumers (line 10198) lists the sections TannakaDualityForStacks uses as "§1.33 … and also §§0.2, 0.2a, 0.12, 0.15, 0.21, 1.1, 1.1a, 1.3–1.10, 1.18–1.23, 4.8 and 4.10". At this head TannakaDualityForStacks also cites `SchemeAndStackFoundations §5.7` (the resolution property of a scheme) in a Check of its §0.4 (its README, line 220) and lists it in its `### From SchemeAndStackFoundations` (line 773), so a reader of this list misses one edge. Appending "and, for a Check only, §5.7" makes the sentence complete.

## Verified sound

Earlier remarks (the previous review had no findings):

- Its C01 (two adders of §1.33): stands, as C01 above.
- Its C02 (the comparison with schemes named no equivalence): repaired. §1.33 now reads "the equivalence `Stacks.QCoh h_T ≌ QCoh(T)` composed of §1.22's *QCoh.ofSpaceEquiv* and §1.11's *QCoh.ofSchemeEquiv*, naturally isomorphic to evaluation of compatible families at `𝟙_T`, is a symmetric monoidal equivalence".
- Its C03 (the Check took `BG` for every affine group scheme): repaired. The Check now reads "For an affine group scheme `G` of finite type over a field `k`".

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| §1.33: `Stacks.QCoh X` Grothendieck abelian (Stacks 0781 (1)) | `Spec k`; `B𝔾_m` over `k`; empty stack | `Vect_k`, generator `k`; ℤ-graded spaces, generator `⊕ₙ k(n)`; zero category, generator `0` | holds | none |
| §1.33: colimits computed among all `O_X`-modules (06WV (4)) | cokernels versus kernels | 06WV (3): inclusion right exact, not exact; §1.33 claims colimits only | holds | none |
| §1.33: `F ⊗ G` quasi-coherent, `(F ⊗ G)_x = F_x ⊗ G_x` (06WV (5)) | `X = Spec A`, `x : Spec B → X`, `F = M~`, `G = N~` | left `B ⊗_A (M ⊗_A N)`; right `(B ⊗_A M) ⊗_B (B ⊗_A N)`; isomorphic | holds | none |
| §1.33: colimits one test object at a time | `Spec ℤ`, `x : Spec 𝔽_2 → Spec ℤ`, cokernel and kernel of `2 : ℤ → ℤ` | cokernel: `(ℤ/2)_x = 𝔽_2 = coker(0 : 𝔽_2 → 𝔽_2)`, agree; kernel: `0` against `𝔽_2`, differ, and kernels are not claimed | holds | none |
| §1.33: `⊗` preserves colimits in each variable | `Spec ℤ`: `ℤ/2 ⊗ (ℤ →2 ℤ)`; direct sums | map becomes `0` on `ℤ/2`, not injective, exactness not claimed; `M ⊗ ⊕Nᵢ = ⊕(M ⊗ Nᵢ)` | holds | none |
| §1.33: *QCoh.pullback* `f` strong symmetric monoidal, cocontinuous | `f : Spec k → B𝔾_m`; `f = 𝟙` | `f^*(k(1) ⊗ k(1)) = f^*k(2) = k`; `f^*k(1) ⊗ f^*k(1) = k`; `f^*O = O`; identity gives identity | holds | none |
| §1.33: on a scheme `T`, the composite equivalence is symmetric monoidal | `X = h_T`, evaluation at `𝟙_T` | `(F ⊗ G)_{𝟙} = F_{𝟙} ⊗ G_{𝟙}`, the tensor of Tau Ceti's full monoidal subcategory of `T.Modules`; unit `O ↦ O_T` | holds | none |
| §1.33 Check on `QCoh(BG)` | `G = 𝔾_m`; `G = ℤ/2`, char ≠ 2; `G = μ_2`, char 2 | coaction on `k(a) ⊗ k(b)` is `t^a·t^b`, so `k(a+b)`, unit `k(0)`; sign ⊗ sign = trivial; ℤ/2-graded, degrees add | true | none |
| Consumer sentence, README line 10198 | every `SchemeAndStackFoundations §` citation of TannakaDualityForStacks at this head | cited: 0.2, 0.2a, 0.12, 0.15, 0.21, 1.1, 1.1a, 1.3–1.10, 1.18–1.23, 1.33, 4.8, 4.10, 5.7; listed: the same without 5.7 | incomplete | C02 |
| Placement and id of §1.33 | Layer 1 at the merge base and at this head | `main` has §1.32, then §1.34 (cited by KottwitzGerbsAndGlobalIsocrystals), no unit 1.33; the head has 1.32, 1.33, 1.34 in order; no old line changed | id free and distinct | C01 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §1.33 | SchemeAndStackFoundations §1.11 (own) | yes | yes: *Spaces.QCoh*, *QCoh.ofSchemeEquiv* | |
| §1.33 | SchemeAndStackFoundations §1.22 (own) | yes | yes: `Stacks.QCoh`, compatible families, *QCoh.pullback*, *QCoh.ofSpaceEquiv*, abelian for algebraic stacks, comodules on `BG` | |
| §1.33 | Tau Ceti `TauCeti.AlgebraicGeometry.QuasicoherentSheaf`, its `MonoidalCategory` and `SymmetricCategory` instances | yes, `TauCeti/AlgebraicGeometry/Modules/Quasicoherent/Basic.lean` | yes: full symmetric monoidal subcategory of `X.Modules` | |
| §1.33 | Tau Ceti `QuasicoherentSheaf.pullback`, `Functor.Braided` instance | yes, same file (`pullback`); `TauCeti/AlgebraicGeometry/Modules/Pullback/Monoidal/Basic.lean` (`pullbackBraided`) | yes: braided for every scheme morphism | |
| §1.33 | Mathlib `IsGrothendieckAbelian`, `MonoidalCategory`, `SymmetricCategory`, `Functor.Braided`, `PreservesColimitsOfSize` | yes, at the pin | yes | |

- Source locators checked against the text: 2 of 2 in the changed passages, read on the Stacks Project's own pages. Lemma 96.15.1 (06WV), for an algebraic stack: (4) all colimits, agreeing with those of all `O_X`-modules; (5) the tensor product of two quasi-coherent modules is quasi-coherent. Proposition 96.15.2 (0781) (1): Grothendieck abelian.
- Library declarations opened at the pins: 4 Tau Ceti (`QuasicoherentSheaf`, its two instances, `QuasicoherentSheaf.pullback`, `QuasicoherentSheaf.pullbackBraided`) and 4 Mathlib (`IsGrothendieckAbelian` in `CategoryTheory/Abelian/GrothendieckCategory/Basic.lean`, `Functor.Braided` and `SymmetricCategory` in `CategoryTheory/Monoidal/Braided/Basic.lean`, `PreservesColimitsOfSize` in `CategoryTheory/Limits/Preserves/Basic.lean`). The pinned Tau Ceti has no quasi-coherent modules on stacks.
- Cross-roadmap citations resolved: the ids and ranges of the consumer sentence all head sections of this README; TannakaDualityForStacks §0.1 and its `### From SchemeAndStackFoundations` at this head cite §1.33 for what it states.
- Duplication: searched the open heads and `main` for the tensor product of quasi-coherent modules on algebraic stacks. QuasicoherentSheavesOnPrestacks (open) treats the ∞-categorical `QCoh` of prestacks, another object; StackPointsAndResidualGerbes (`main`) names this structure as a need and does not state it; nothing else states it. Merge base against head: 0 layers or items removed or retitled, 33 insertions, 0 deletions, no section tag touched.
- Overlap check: read PurityForFlatCohomology, VirtualFundamentalClassPartII, EtaleCohomologyFoundations, and also QuasicoherentSheavesOnPrestacks and StackPointsAndResidualGerbes; the list by results was empty. Shared: the tensor product on `Stacks.QCoh`, owner SchemeAndStackFoundations (StackPointsAndResidualGerbes and TannakaDualityForStacks consume it); nothing else shared.
- Dependency check: `depcheck: 180 roadmaps, 1100 edges, 0 problem(s)`; no UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against 1852cceb1965 (CYCLE, UNRESOLVED and HELD block)`.
- Automatic checks: all passed. `TauCetiRoadmap/SchemeAndStackFoundations/Suggested.lean` elaborates with 66 `sorry` warnings and nothing else; the change adds no declaration, so no signature or one-tactic probe applies. No hidden text, link or HTML comment in the added lines. The pull request changes nothing outside the two folders it names; `metadata.toml` has `core = true`.
- Seeded sample: none of the 15 sampled targets lies in or is affected by the change. Downstream use: TannakaDualityForStacks §0.1's standing structure, 5 clauses: Grothendieck abelian → §1.33 (0781); symmetric monoidal with unit `O_X` → §1.33; `⊗` cocontinuous in each variable → §1.33; `(F ⊗ G)_x = F_x ⊗ G_x` → §1.33; `f^*` cocontinuous strong symmetric monoidal → §1.33. Pull request text: its second and third paragraphs describe the addition and the shared id as the head has them.
- Filed text: none found.

Source independence: 4 passages compared (the three sentences of §1.33 and its Check) with 1 source (Stacks 06WV and 0781), changed passages only; none shared beyond standard names; largest share Stacks, 2 of 2 locators; arrangement not compared (no layer added, removed or reordered).

Research link: §1.33 is the tensor structure on quasi-coherent sheaves of an algebraic stack from which Hall–Rydh (2019) start coherent Tannaka duality; TannakaDualityForStacks §0.1 builds Brandenburg–Chirvasitu (2014), Lurie and Hall–Rydh on it. Rests on the consumer's README at this head and on the Stacks Project tags read.

Scope: mainstream mathematics — §1.33 (algebraic geometry) is stated in Hall–Rydh, Algebra & Number Theory 13 (2019), Example 3.3, with the venue checked against the arXiv journal reference. It is also in the Stacks Project, tags 06WV and 0781, which this roadmap cites throughout. The pull request's author (`kim-em`) is not an author of these sources.

## Filed text

Filed text: none found.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
