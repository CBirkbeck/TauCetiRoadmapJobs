# Review of AlgebraicWeakFactorizationSystems (pull request #6357 at e9c6aa9)

**Verdict:** accepted

**Summary.** Accepted: the changed lifting identities agree with the source, and no blocking finding remains. There is one small correction to the new source-hypothesis note and no format notes. The two coordination points from the previous review remain for human reviewers.

## C01 — The new source note should distinguish the projective construction from the injective construction

The qualification “there for `D` and `C` cocomplete” in `TauCetiRoadmap/AlgebraicWeakFactorizationSystems/README.md`, lines 702–704, reads as applying to both diagram constructions. BG, Proposition 14 and the paragraph following it (arXiv v3, p. 25), use cocompleteness for the projective construction, but the injective construction explicitly uses local presentability and Proposition 13(b). The roadmap's theorem itself has sufficient hypotheses. Replace the qualification with: “BG proves the projective statements over cocomplete bases using Kelly's coproducts of accessible monads; its injective diagram construction already assumes local presentability. Here the statements over locally presentable bases follow from WeakFactorizationSystems §5.3.1.”

## Previous findings

The immediate previous review had no blocking findings. Its corrections and notes are accounted for below, together with the five earlier repairs it recorded.

- R01 — repaired: Conventions, line 92, retain “on any type of objects `O`”; concreteness remains a separate condition.
- R02 — repaired: §7.2.2, line 695, retains “for `D` locally presentable”.
- R03 — repaired: §5.3.3, line 512, retains “a finitary extensive category with finite limits”.
- R04 — repaired: the roadmap cites WeakFactorizationSystems Layer 5; no file outside this folder changes.
- R05 — repaired: `Suggested.lean` remains a readable module docstring explaining the missing carriers.
- C01 — repaired: §3.1.3 now asserts the two cells directly, without an equivalence between already-established conditions.
- C02 — repaired: §2.2.3 identifies the algebra and coalgebra structure maps with their respective canonical fillers and gives the filler in (2.8).
- C03 — repaired: `Suggested.lean`, lines 17–29, attributes the double categories to WeakFactorizationSystems §5.1.3 and names all three previously omitted headlines and their missing carriers.
- C04 — partly repaired: §7.2.2 now explains the stronger local-presentability hypotheses; its combined qualification about the source's bases needs the projective/injective distinction in C01 above.
- N01 — repaired: §7.3.2 and the supplier list use `Functor.LeftExtension.IsPointwiseLeftKanExtension`; the split-coequalizer declaration is located in `SplitEqualizer.lean`.
- N02 — repaired: §7.2.1's needs line now names WeakFactorizationSystems §5.3.1.
- N03 — repaired: §7.2.1 and the Tau Ceti supplier list cite `StrictDoubleCategory.comap` and `comapProjection`.

## Verified sound

Here `L` and `R` in computed values denote coproduct injections. The examples use the split-epimorphism AWFS, with middle object `A + B`.

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §2.2.3, (2.6) | `g : 2 → 1`, section selects `1` | Filler on `[L0,L1,R0]` is `[0,1,1]`; algebra structure is `[0,1,1]`. | Equal | Repair holds |
| §2.2.3, (2.7) | First inclusion `f : 1 → 2` | Filler on `[0,1]` is `[L0,R1]`; coalgebra structure is `[L0,R1]`. | Equal | Repair holds |
| §2.2.3, (2.8) | `f = id₁` | Canonical filler and `μ' ≫ δ'` both send `[LL0,LR0,R0]` to `[L0,RR0,RR0]`. | Equal | Repair holds |
| §3.1.3, (2.11) | `f = id₁`; complement and section preservation | `μ' : [LL0,LR0,R0] ↦ [L0,R0,R0]` preserves complements; `δ'(R0)=RR0`, the composite section. | Both squares are structure morphisms | Repair holds |
| §7.2.1 | Identity base functor; split epis `2 → 1` | Two algebra edges before pullback, two after; cells on both sides preserve the chosen section. | Same double category | Library citation valid |
| §7.2.2 | Identity monad; two discrete diagram objects, each arrow `2 → 1` | Projective and injective algebra choices both number `2²=4`; restriction preserves all four. | Statement holds | C01 concerns only the source note |
| §7.3.2 | Identity `F`; one generator `∅ → 1`; lifting against `2 → 1` | Two lifting operations on each side; restriction sends `0 ↦ 0`, `1 ↦ 1`. | Isomorphism | Corrected library name resolves |

The rows for untouched statements stand as in the previous review of `46c53db`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §2.2.1, context of §2.2.3 | WeakFactorizationSystems §5.1.1 | yes, main line 334 | yes | AWFS data and distributive law |
| §3.1.2, context of §3.1.3; revised module docstring | WeakFactorizationSystems §5.1.3 | yes, main line 347 | yes | Double categories with vertical composition |
| §7.2.1 | WeakFactorizationSystems §5.3.1 | yes, main line 389 | yes | Liftings along adjoints between locally presentable categories |
| §7.2.2 | WeakFactorizationSystems §5.3.1 | yes, main line 389 | yes | Same hypotheses cover the chosen route |
| §7.2.2 | AccessibleLimits §5.1.3 | yes, main line 312 | yes | Algebra forgetful functors create limits |
| §7.2.2 | AccessibleLimits §6.1.1 | yes, main line 356 | yes | Accessible algebra categories and forgetful functors |
| §7.2.2 | AccessibleLimits §7.1.3 | yes, main line 429 | yes | Complete accessible categories are cocomplete |
| §7.2.2 | AccessibleLimits §7.1.4 | yes, main line 441 | yes | Small functor categories are locally presentable |
| §7.3 | AccessibleLimits §5.1.3 | yes, main line 312 | yes | Pointed-endofunctor algebra forgetful functors create limits |
| §7.3 | AccessibleLimits §6.1.1 | yes, main line 356 | yes | Accessible equifiers and algebra categories, with accessible projections |
| §7.3 | AccessibleLimits §7.1.2 | yes, main line 411 | yes | Accessible limit-preserving functor between locally presentable categories has a left adjoint |
| §7.3 | AccessibleLimits §7.1.3 | yes, main line 429 | yes | Completeness of an accessible category implies local presentability |

- Source checks: BG (2.5)–(2.8), (2.11), §3.3, (4.5)–(4.6), Propositions 13–14 and the following paragraph, and Lemma 24; these cover the changed portions of sampled §§3.1 and 7.2 and their dependencies.
- Library checks: four declarations opened at the pins: Mathlib `CategoryTheory/Functor/KanExtension/Pointwise.lean:329`, `CategoryTheory/Limits/Shapes/SplitEqualizer.lean:95`; Tau Ceti `CategoryTheory/DoubleCategory/Comap.lean:75` and `:127`.
- Pullback implementation: `comap` takes the horizontal functor and a supplied vertical category; here vertical edges are pairs `(f, R-algebra on F(f))`, and the vertical map forgets `f`. Its cell formula gives precisely algebra squares on the mapped boundary.
- Supplier checks: twelve citation rows resolved on main; the new library references introduce no new roadmap supplier. Pinned-library searches found no AWFS or AWFS-algebra double-category carrier contradicting the revised docstring.
- Dependency check output: `depcheck: 59 roadmaps, 205 edges, 0 problem(s)`.
- Automatic checks: the sole failure is the import-line requirement addressed below; the supplier-gap check finds no gaps, and there are no outside-folder changes. The section check is unavailable.
- Lean: targeted build succeeds (`Build completed successfully (4 jobs).`); direct `lake env lean` elaboration exits successfully with no output. There are zero declarations, so signature inspection and one-tactic probes have no subjects.
- Pull-request text: the title, eight-layer/59-target description, supplier account and declaration-free Lean description still agree with this head; no additional correction.

Overlap check: read WeakFactorizationSystems and AccessibleLimits on main, ModelCategoryTheory on main and at #5440, and MonoidalModelCategories and CylinderModelStructures at #5440. AWFS liftings along adjoints belong to WeakFactorizationSystems §5.3.1; accessible algebra categories belong to AccessibleLimits; boundary comap belongs to pinned Tau Ceti. No new competing owner arises from these changes; the previous overlap audit otherwise stands.

Source independence: changed passages only — four changed mathematical prose passages compared with BG and three changed library-reference passages with their pinned definitions; no borrowed expression beyond mathematical terminology. BG retains the largest share (61 of 76 locators in the previous audit). No layer was added, removed or reordered; the previous independent-arrangement assessment stands.

Research link: The headline targets are Prop 2, Thm 6, Props 17–23 and Thm 25 of Bourke–Garner (2016); accessible AWFS and their liftings are used by Garner–Kędziorek–Riehl and Hess–Kędziorek–Riehl–Shipley for induced model structures, as `WeakFactorizationSystems` Layer 5 cites them; README references and the BG text read.

Scope: mainstream mathematics — category theory; headline targets in Bourke–Garner, J. Pure Appl. Algebra 220 (2016) 108–147, and Riehl, New York J. Math. 17 (2011) 173–231 (both journal references read on the arXiv records); the pull request's author wrote the second, refereed, cited as a second locator only.

## Not verifiable

- The section check is unavailable in this checkout; no replacement checker was introduced. Source limitations outside the changed passages remain as recorded in the previous review.

Automatic checks set aside as false positives: the requirement that `Suggested.lean` have an import line; the file contains only a module command and docstring, declares nothing and uses no imported declarations.

## Source issues

- **Misprint** in BG at proof of Proposition 13(b), arXiv v3 p. 24: the source says the projective lifting exists and is accessible because its comonad is accessible; it should be the injective lifting; affects nothing.

## For the human reviewers

- The description says the pull request is a draft pending discussion with the author of the ModelCategoryTheory family about the boundary with WeakFactorizationSystems Layer 5; this head only cites that layer (`TauCetiRoadmap/AlgebraicWeakFactorizationSystems/README.md`, lines 845–848).
- WeakFactorizationSystems §5.1.3 defines the double categories “with their composition” without a needs line; the prior review identified BG Lemma 1, stated here as §2.3.2, as its input. The two authors should settle proof ownership.
