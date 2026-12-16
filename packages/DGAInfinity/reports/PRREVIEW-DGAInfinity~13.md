# Review of DGAInfinity (pull request #6552 at 45a2268)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 43 changed lines since `b2acf25`. The change is one supplier section, §2.5 (`A∞` functors with two entries), at the end of Layer 2. I checked its definition, targets and Checks by computation, its locators in both the arXiv and the journal version of Lyubashenko's paper, its Tau Ceti declarations, duplication and the direction of supply. It is accepted with no finding, because the mathematics of §2.5 is right, including which composite carries the Koszul sign. There are four small corrections, none blocking:
- the cited passages treat `A∞` algebras only;
- the 2015 paper has no References entry and is cited by arXiv numbering that the journal version does not use;
- the `k = l = 1` equation holds only up to an overall sign `(−1)^{|f||g|}`;
- in untouched text, §0.2 names a Tau Ceti declaration the pin lacks.

There are also three format notes, one of them on untouched text. Nothing is left for a human to decide.

## C01 — The passages cited for the categorical definition of §2.5 treat `A∞` algebras only; *Category of A∞-categories*, already in the References, has the categorical form

A reader who follows the citation at line 716 to find the many-object equations will not find them there. In Lyubashenko's *A∞-morphisms with several entries* (arXiv v1):
- §0.25 and (0.10) define morphisms with several arguments between `A∞` algebras, as augmented coalgebra maps `T(A₁[1]) ⊗ ⋯ ⊗ T(Aₙ[1]) → T(B[1])`;
- §2.6, with Proposition 2.7, gives their operadic form, again for algebras;
- §0.2 only remarks that dg-quivers have an external product `⊠` and that `A∞` categories are the expected generalisation.

Lyubashenko's *Category of A∞-categories* covers the categorical case (arXiv v7 numbering):
- §3.2 describes cocategory homomorphisms `TA ⊗ TC → TB` with object map `Ob A × Ob C → Ob B` and components `φ_{nm}`, `φ₀₀ = 0`;
- §5.3 calls such a map that commutes with the differentials an `A∞` functor in a generalised sense;
- Proposition 5.5 matches these with `A∞` functors from the second entry into the `A∞` category of `A∞` functors of §2.3.

Citing §3.2 and §5.3 for the categorical form at line 716, and keeping the 2015 paper for the one-object Check at line 735, would make each citation say what its source gives.

## C02 — The References lack *A∞-morphisms with several entries*, and §2.5 cites it by arXiv numbering that the journal version does not use

A reader holding the published paper (*Theory Appl. Categ.* 30 (2015), No. 45) finds no §0.25 in it. In that version the cited passages are numbered differently:
- the definition is §1.11 (p. 1507);
- the equation is (1.2) (p. 1508);
- the operadic form is §3.3 (p. 1528);
- the remark on the external product of dg-quivers, §0.2 of the arXiv version, does not appear at all.

arXiv:1205.6072 has a single version, v1. The repair is a References entry with the journal data and "numbered as in arXiv v1", as the README already does for Lyubashenko–Ovsienko and Toën. A supplier addition may add that entry to this list.

## C03 — Under the unsuspension of Convention 8, the `k = l = 1` equation carries an overall sign `(−1)^{|f||g|}`, so "is `m₁ F^{(1,1)}(f, g) ± …`" fails when `f` and `g` both have odd degree

An implementer who unsuspends `F^{(k,l)} = s⁻¹ ∘ φ_{kl} ∘ (s^{⊗k} ⊗ s^{⊗l})`, as Convention 8 does for one entry, cannot reach the stated form. The computation uses the length-two part of `φ(sf ⊗ sg)`, read off the coproduct of the tensor-product coalgebra, together with `b₂(sx ⊗ sy) = (−1)^{|x|} s m₂(x, y)`. Write `D = F^{(0,1)}(g) ∘ F^{(1,0)}(f) − (−1)^{|f||g|} F^{(1,0)}(f) ∘ F^{(0,1)}(g)`, the text's difference. Then:
- `D = (−1)^{|f||g|} (m₁F^{(1,1)}(f, g) + F^{(1,1)}(m₁f, g) + (−1)^{|f|} F^{(1,1)}(f, m₁g))`;
- the bracket is the differential of `F^{(1,1)}` in the Hom complex out of `A(X₀, X₁) ⊗ B(Y₀, Y₁)`;
- the composite part and its sign are as the text says, which the DG Check confirms.

The target would be provable as written if lines 723–727 said "is `(−1)^{|f||g|}` times the differential of `F^{(1,1)}`", or wrote "`±(…)`" with the normalisation named.

## C04 — Untouched text: §0.2 (line 294) names `TauCeti.ReducedTensorWords.coalgHomEquivTaylor`, which the pinned Tau Ceti does not declare

§2.5 relies on §0.2 for the correspondence between coalgebra maps and their Taylor coefficients, and the name leads nowhere. The pin has `LinearMap.IsConilpotent.coalgHomEquiv` (`TauCeti/LinearAlgebra/TensorCoalgebra/Cofree.lean`), which matches coalgebra maps from a conilpotent coalgebra into the reduced tensor coalgebra with linear maps to the letters. The open pull request #5319, which also changes this folder, already makes that replacement, so nothing else is needed.

## N01 — The Downstream consumers list (line 1870) does not name WrappedFukayaCategoriesDictionary, the roadmap §2.5 is written for

One entry naming §2.5 and the other sections that roadmap uses would let a reader of this roadmap find its user.

## N02 — "go to an element of `C(F(X_0, Y_0), F(X_k, Y_l))` of degree `1 − k − l`" (line 709) reads as the degree of the value

"components, multilinear maps of degree `1 − k − l` into `C(…)`" says what is meant, and is how the third Check reads it.

## N03 — Untouched text: in the References (line 2265), the link for *Category of A∞-categories* returns 404

arXiv math/0210047 is a working open copy.

## Previous review

The last review of this folder was of another pull request (#5319), which also changes it. It had no finding and no small correction. Its one format note concerns the Checks of a §8.5 that this head does not contain (Layer 8 here ends at §8.4), so nothing carries over.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result |
|---|---|---|---|
| §2.5: components and degrees | `k + l = 1`; `k = l = 1` | `s^{⊗(k+l)}` has degree `−(k+l)`, `s⁻¹` has `+1`: `1 − k − l`, which is `0`, resp. `−1`; `F^{(1,1)}(f, g)` has degree `\|f\|+\|g\|−1` | agrees |
| §2.5: empty strings | `k = l = 0` | excluded in the text; `φ(1_X ⊗ 1_Y) = 1_{F(X,Y)}`, `φ₀₀ = 0`, as in Lyu15 §0.25 (restriction to `T⁰ ⊗ T⁰` vanishes) | agrees |
| §2.5: `F(−, Y)` is an `A∞` functor | `B(Y, Y) = 0`; general `B` | `Δ(1_Y) = 1_Y ⊗ 1_Y`, `b(1_Y) = 0`, so `TsA ⊗ k·1_Y ≅ TsA` as DG coalgebras; when `B(Y,Y) = 0`, `F = F(−, Y)` | agrees |
| §2.5: `k = l = 1` equation | `\|f\| = \|g\| = 1`; `\|f\|` even | `D = (−1)^{\|f\|\|g\|}(m₁F¹¹ + F¹¹(m₁f, g) + (−1)^{\|f\|}F¹¹(f, m₁g))`; the text has `+m₁F¹¹`; factor `−1` for odd–odd | C03 |
| §2.5: cohomology consequence | `f`, `g` cycles | `D = ±m₁F¹¹(f, g)` is exact; `[F(g)][F(f)] = (−1)^{\|f\|\|g\|}[F(f)][F(g)]` | agrees |
| §2.5: pre- and postcomposition | identity functors; `G ⊠ H` | `G ⊗ H` (degree 0) is a coalgebra map commuting with `b ⊗ 1 + 1 ⊗ b` with no Koszul sign; identities return `F` | agrees |
| Check 2 (DG functor out of `A ⊗ B`) | `\|f\| = \|g\| = 1`; even degrees; `k + l = 3` | Keller order, from the pin's sign: `(id⊗g)(f⊗id) = (−1)^{\|f\|\|g\|} f⊗g`, `(f⊗id)(id⊗g) = f⊗g`; `D = 0`; unsigned: `−2 f⊗g`; `k + l ≥ 3`: all terms `0` | agrees |
| Check 1 (one object) | `Ob A = Ob B = Ob C = {∗}` | `⊠ = ⊗` for one-object quivers (Lyu15 §0.2); several-argument morphisms are augmented DG coalgebra maps (§0.25, (0.10)) | agrees, after translating the right-operator convention |
| Check 3 | `k + l = 1` | `1 − k − l = 0`; these are the linear parts of `F(−, Y)` and `F(X, −)` | agrees |
| Locators of line 716 | Lyu15 arXiv v1; journal version; Lyubashenko 2003 | §0.25/(0.10)/§2.6: algebras only; §0.2: a remark about `⊠`; categorical case: Lyubashenko 2003 §3.2 and §5.3 | C01 |
| Locator version | arXiv versions; TAC 30, No. 45 | v1 is the only version; TAC §1.11 p. 1507, (1.2) p. 1508, §3.3 p. 1528; the §0.2 passage is absent | C02 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §2.5 | no other roadmap (Conventions 5, 8; §§0.2, 2.3; Tau Ceti `TauCeti.tensorEnrichedCategory`) | own sections at this head; the declaration at the pin | yes | §0.2's Lean name: C04 |
| WrappedFukayaCategoriesDictionary §7.1 and its DGAInfinity contract (consumer, same pull request) | DGAInfinity §2.5 | yes, README line 704 | yes: object map, components and degrees, coalgebra-map form, one-entry restriction, cohomology composites | the rest is the consumer's own review |

- Changed passages: §2.5 only, 43 inserted lines and none deleted; 12 layers before and after; `Suggested.lean` unchanged; no list line added; no change outside the three folders the pull request owns.
- Source locators checked: 5 in Lyu15 (arXiv v1 §0.2, §0.25, (0.10), §2.6 with Proposition 2.7), lines 96–101, 526–555, 3642–3678, and their journal counterparts; Lyubashenko 2003 (arXiv math/0210047v7) §3.2, §5.3 and Proposition 5.5.
- Library declarations opened at the pin: `TauCeti.tensorEnrichedCategory` (`TauCeti/CategoryTheory/Enriched/TensorProduct.lean`), `TauCeti.dgComp_dgTensorHom` (`TauCeti/CategoryTheory/DG/TensorProduct.lean`), `LinearMap.IsConilpotent.coalgHomEquiv` (`TauCeti/LinearAlgebra/TensorCoalgebra/Cofree.lean`); `coalgHomEquivTaylor` occurs nowhere in the pin.
- Cross-roadmap citations resolved: 3 (the consumer's §7.1, its DGAInfinity contract and its scope paragraph naming §2.5). The other open pull requests that change this folder (#3364, #5319, #5417) add no §2.5 and are reported to merge cleanly with this one.
- Duplication, searched by object: no roadmap on main or open, and nothing in Tau Ceti or Mathlib at the pins, states `A∞` functors with several entries.
- Dependency check: `depcheck: 35 roadmaps, 139 edges, 0 problem(s)`; no UPWARD, CYCLE or moved line.
- Automatic checks: all pass; the one note (a bare `import Mathlib`) is never a remark. `lake env lean` on `Suggested.lean` gives only the three `sorry` warnings (lines 101, 114, 125).
- Downstream use: the consumer's Künneth functor as a functor with two entries, 5 clauses: object map `Ob A × Ob B → Ob C` → §2.5; components `F^{(k,l)}` of degree `1 − k − l` → §2.5; coalgebra map intertwining `b ⊗ 1 + 1 ⊗ b` with `b` → §2.5 (Convention 8, §0.2); one-entry restrictions → §2.5 with §2.3; composites agreeing up to the Koszul sign on cohomology → §2.5 (sign: C03).

Overlap check: read LocalizationOfDGCategories (open), HochschildHomologyAndHKR, ZigzagPreprojective and RationalHomotopyModels (main). Nothing is shared: LocalizationOfDGCategories' several-variable quasi-functors go through the derived tensor product of DG categories, not through `A∞` functors with two entries.

Source independence: changed passages only: 6 passages of §2.5 (its two paragraphs, its three Checks, its citation sentence) were compared with 2 sources (Lyu15 arXiv v1 §§0.2, 0.25, (0.10), 2.6; Lyubashenko 2003 §§3.2, 5.3). Nothing is shared beyond standard terms ("coalgebra morphisms", "external product"). The largest share is Lyu15, 5 of the 5 locators in the changed passages. No layer is added, removed or reordered, so the arrangement was not compared.

Research link: the headlines are Kadeishvili's minimal-model theorem (1982), the `A∞` Whitehead theorem, Keller's derived Morita theorem (1994) and relative Koszul duality (Beilinson–Ginzburg–Soergel 1996). §2.5 supplies the functors with two entries in which Ganatra–Pardon–Shende state the Künneth functor of wrapped Fukaya categories. This rests on the README overview and the consumer's §7.1.

## Not verifiable

- The seeded-sample targets other than §2.5 lie in untouched text that the change does not affect; they were not read against their sources this round.
- The numbering of *Category of A∞-categories* in its journal version (HHA 5, 2003): the arXiv v7 text was read, and the References link returns 404.
- Ganatra–Pardon–Shende, cited by the consumer for the Künneth functor, was not read; it is outside this folder.

Automatic checks set aside as false positives: the citation resolver reports `TauCetiRoadmap.DGAInfinity.InternalGrading.IsHomogeneous` (README §0.1) as declared nowhere, while `Suggested.lean` declares it at line 81 inside the namespace `TauCetiRoadmap.DGAInfinity`.

## Source issues

- none

## For the human reviewers

- none
