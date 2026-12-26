# TARGET-CoherentArithmeticCategories: triage report

## Verdict

`design`, name CoherentArithmeticCategories. This is Part I of a five-part family; Parts II–V are board targets #45713
(claimed), #45714, #45715 and #45716. No roadmap, pull request, board package or pinned library owns coherent
structures, strict coherent arithmetic categories with roofs, or their strictification. Every neighbour on the board
cites this part or compares with it. The part is built on two general families, AbelianCategoriesWithLength and
TensorAbelianEnvelopes, whose briefs name it as a consumer and as the owner of these objects. So it is neither a
duplicate nor a Part II of either, and nothing is merged.

The brief (`packages/CoherentArithmeticCategories/target.md`) records the scope, eleven constraints C1–C11, three notes,
ten filed final targets, one general target G1 (items 2.12 and 2.13), the suppliers, consumers, sources and risks.

## What I read

- The whole filed text (`packages/CoherentArithmeticCategories/filed.md`): §§1–6, the field on why it matters, the
  sources and the licence field. It was read as data. It contains no instruction to the worker and nothing suspicious.
- The full issue bodies of the neighbours, read as data with `gh issue view` (read-only):
  - CoherentArithmeticCategories Parts II–V (#45713–#45716);
  - PlacesAndFreshTilts I, II (#45870, #45871);
  - TensorCompatibleDegreeExtensions (#46285);
  - OppositeLengthCategories (#45683);
  - FunctorsOnRankUltraproducts (#46266);
  - SlopeLawsAndMaximisersPartIII (#46191);
  - RecordingOnMatchedPairs I, II (#46392, #46393).
- The filed texts and triage briefs of the five suppliers on the board: AbelianCategoriesWithLength, its PartII,
  TensorAbelianEnvelopes, its PartII and its PartV. I also read the AbelianCategoriesWithLengthPartIII,
  TensorAbelianEnvelopesPartIII/IV and SlopeLawsAndMaximisers briefs for what they say about this roadmap.

## Searches

**Roadmaps** (`roadmaps grep`, case-insensitive, main and all open heads):
- `coherent arithmetic`: two hits on main and in #6810, CompletedCohomologyPartII §0.2 "Coherent arithmetic tower"
  and a comment in ArithmeticKTheoryPartII/Suggested.lean. Both concern local systems, not this object.
- `CoherentArithmetic`: no match.
- `strictif`: many hits, all about monoidal or ∞-categorical strictification. The closest is StableHomotopyKTheory §4.23
  (permutative strictification), which the filing already compares with.
- `generic fibre` / `generic fiber`: schemes and models only (SchemeAndStackFoundations, BelyiMaps and others).
- `torsion theory`, `slope filtration`, `rank and degree`, `degree function`, `torsion.free part`: concrete settings
  only. Examples are p-adic slope filtrations, VectorBundlesAndIsocrystals, CountingBundlesAndHallAlgebrasOfCurves and
  KTheoryLowDegrees. None defines an abstract category with rank, degree and bundles.
- `Harder.Narasimhan categor`: no match.
- `roadmaps overlaps CoherentArithmeticCategories`: "no roadmap CoherentArithmeticCategories on main or in an open
  roadmap pull request". The name is free; on the board only this package folder has it.

**The board:**
- `gh search issues "CoherentArithmeticCategories" --match body` on TauCetiProject/TauCetiRoadmapJobs gives 9 open
  issues: this target, Parts II–V, PlacesAndFreshTilts I, II and RecordingOnMatchedPairs I, II.
- A grep of every board package's `filed.md` and `target.md` for the name finds only the supplier briefs, which list
  this roadmap as a consumer:
  - AbelianCategoriesWithLength, its PartII and PartIII;
  - TensorAbelianEnvelopes, its PartII, PartIII, PartIV and PartV;
  - SlopeLawsAndMaximisers and its PartII.
- `board-packages-index.txt` lists no package under review.
- None of the family or its suppliers is in `merge-order/ORDER.txt`.

**Pinned libraries** (grep over Mathlib and TauCeti):
- `TorsionPair|TorsionTheory`: Mathlib `CategoryTheory.Abelian.TorsionTheory` (Abelian/TorsionTheory/Basic.lean), with
  `IsTorsionClass` and `IsTorsionFreeClass`.
- `StabilityFunction`: Tau Ceti `CategoryTheory.StabilityFunction` (CategoryTheory/Abelian/StabilityFunction.lean),
  fields `centralCharge : AbelianK0 C →+ ℂ` and `arg_pos`.
- `HarderNarasimhan`: Tau Ceti `TauCeti.RankDegree` (Order/HarderNarasimhan/Basic.lean), a lattice with ℕ-valued rank.
  It is relevant to Part II's supermodularity, not to this part.
- `strictif`: Tau Ceti A∞-algebra strictification and shift autoequivalences only.
- `GenericFib`: schemes and integral models only.
- `Coherent(Arith|Struct)`: nothing.
- Also verified for G1: `TauCeti.AbelianK0`, `TauCeti.AbelianK0.of`, `TauCeti.AbelianK0.AdditiveInvariant` (fields
  `obj`, `map_shortExact`) and `TauCeti.AbelianK0.lift`, all in CategoryTheory/GrothendieckGroup/Abelian.lean; Mathlib
  `CategoryTheory.ObjectProperty.IsSerreClass` (Abelian/SerreClass/Basic.lean), and
  `CategoryTheory.ObjectProperty.rightOrthogonal` and `leftOrthogonal` (ObjectProperty/Orthogonal.lean).

Neither library has additive categories with cuts, strict symmetric tensor products in the family's sense, coherent
structures, roofs or the strictification of (3.3).

## Consolidation

| neighbour | objects | relation |
|---|---|---|
| CoherentArithmeticCategoriesPartII (#45713, claimed) | degree calculus, poles, bands, slope classes | cites (1.1), (1.2), (1.4)–(1.7), (1.9)–(1.11), (2.1), (2.3), (2.4), (2.6), (2.7), (2.9), (3.3); assigns (1.4)–(1.11), (2.1)–(2.9) to this part |
| CoherentArithmeticCategoriesPartIII (#45714) | forms, lines, maps | cites (1.1), (1.2), (1.5), (1.7)–(1.10), (1.12), (1.13), (2.1)–(2.4), (2.6)–(2.9), (2.11), (3.3) |
| CoherentArithmeticCategoriesPartIV (#45715) | charts without bundles | names (3.3) in the headline list only |
| CoherentArithmeticCategoriesPartV (#45716) | realization of a chart | cites (1.1), (1.2), (1.4), (1.7)–(1.10), (3.1), (3.3) |
| PlacesAndFreshTilts (#45870) | places of a strict coherent category | cites (1.1)×6, (1.9)×5, (1.13), (2.2)–(2.6) |
| PlacesAndFreshTiltsPartII (#45871) | specialization at a place | cites (1.1), (1.9)×3, (1.13)×4, (2.4)×4, (2.5)–(2.8) |
| TensorAbelianEnvelopesPartV (#45605, brief) | relabelling, replacement of a functor | supplier; its brief says this part applies (1.1), (1.2), (5.2)–(5.4) and has its own strictification |
| TensorCompatibleDegreeExtensions (#46285) | carpets, extension of the degree | no coherent structure; cites TensorAbelianEnvelopes |
| OppositeLengthCategories (#45683) | opposites of categories with cuts | M3's coherent opposite as a comparison only; no bundle or degree in its theorem |
| RecordingOnMatchedPairs (#46392, #46393) | matched pairs, fees | cites CoherentArithmeticCategories Part IV only |

The census counts only citations of the family's own "Part I" or of "CoherentArithmeticCategories Part I". It excludes
"TensorAbelianEnvelopes Part I §…" and "AbelianCategoriesWithLength Part I §…". A first pass that did not exclude them
wrongly attributed (4.7) and (3.3) of TensorAbelianEnvelopes to this part. The brief uses the corrected counts.

## Supplier contracts

Every supplier item the filing cites was found in the supplier's filed text, with the content the filing uses:
- **AbelianCategoriesWithLength**:
  - §1(a), (c);
  - §3(g) (filed.md line 72): C abelian gives Mathlib `Abelian`, with an isomorphism of lattices of subobjects;
  - §4(a) charge and rank–nullity; §4(b) rules; §4(d) length, rank, rd (the filed d₁); §4(e) inequalities;
  - §4(f) (line 102): "a mono f with rk Y ≤ rk X is iso", used in (2.5);
  - §4(g) complete lengths, for Metric.
- **AbelianCategoriesWithLengthPartII**:
  - §1(a) maps on a domain (line 24); §1(b) PP (line 25); §1(f) links and transport (line 33);
  - §3(b), (d) transfer and existence of data (lines 90, 92);
  - §4(a) (line 102): "complete on U" for a charge, its last paragraph, used for TorComplete;
  - §4(b) (line 105): charges from short exact sequences, with (i) the identification with
    `TauCeti.AbelianK0.AdditiveInvariant`;
  - §5(a), (d), (e) (lines 131, 134, 139).
  - Its brief's G3 adds the bridge between cut short exactness and `ShortComplex.ShortExact`, which 2.13 uses.
  - Its brief's C1–C2 map filed §N(x) to L.N(x), recommending 1.1 = §1, 2.5 = §5, 3.3 = §3 and 4.4 = §4.
- **TensorAbelianEnvelopes**: (1.1) line 27, (1.3) 36, (1.4) 37, (1.6) 39, (1.7) 44, (1.8) 45, (1.9) 46, (1.10) 47,
  (1.15) 53, (2.2) 69, (2.3) 71, (3.2) 89, (3.3) 91, (3.5) 95, (4.1) 130, (4.2) 131, (4.5) 137, (4.6) 139, (4.7) 140,
  (4.8) 141, (4.9) 142, (4.11) 147. Its brief maps filed (n.m) to item n.m.
- **TensorAbelianEnvelopesPartII**:
  - (1.1) line 25: equality of maps and of Sym structures;
  - (1.3) line 27: composites, used for u and s of η∘J in (5.4);
  - (2.2) line 55: the tensor product lifted along a faithful functor, used in (5.2).
- **TensorAbelianEnvelopesPartV**: (1.1) line 27 relabelling, (1.2) line 28, (5.2) line 122, (5.3) line 125, (5.4)
  line 126. (5.6) (line 133) is the general strictification, which the filing says it does not use.

No addition to any supplier is asked for or needed.

## Check of the filed mathematics

The definitions against the library (OAI26lib, commit 25d68c0):
- (1.1) is `Coh.Over` field by field: bundle_iff, pos, torsion, cover, one, mul, flat and d_mul, with C right exact
  and having a rectangle structure, and η total, PP and Sym.
- (1.2) is `Coh`: G is abelian, Biexact, with a rectangle structure, StrictZero and tags, and its length is ranked and
  has ProductLength.
- (1.9) is `Coh.Strict` rule by rule. compare reads "f iso, η(f) = id, and the roof condition when A is not a bundle,
  imply f = id_A", which includes the equality of the objects A and B.
- (3.1) and (3.2) are `Replacement` and `CanAdjust`. (3.3) is the class `Strictifier`, proved by the closed term
  `strictifier` with no class argument.
- The filing says (1.10)–(1.12) are meant for strict W. The library defines them for every W, and says in the module
  docstring that they are used with the Strict instances (note N2).

Routes checked by hand:
- (2.8), d(1) = 0: d_mul at A = B = 1 with 1 ⊗ 1 = 1 and r(1) = 1 gives d(1) = 2·d(1).
- (2.10):
  - for B a bundle: i_U ⊗ id_B is mono (B flat) with image U·M(B) = 0, so r(S)·r(B) = 0, then d(S)·r(B) = 0 by the
    product formula with a bundle on the right, so M(S) = 0 by pos;
  - general B: pass to B/V₀ with the torsion field, using TensorAbelianEnvelopes (2.2) for the image of
    (id ⊗ p_(V₀));
  - the order: apply p_V ⊗ id_B.
- (2.11): U·M(B) is the image of an arrow from a torsion object into a bundle, so it is 0 by (2.7)(b), and U = 0 by
  (2.10).
- (2.4): uses the rank–nullity rule d(p_U(V)) = d(V) − d(V ∩ U) of AbelianCategoriesWithLength §4(a).
- The §2 Checks:
  - deg_A(0) = 0: the only cut killed by η in a bundle is 0;
  - deg_A(M(η(A))) = d(A): a saturated U with η(U) = M(η(A)) has a rank-0 bundle quotient, hence a zero object, so
    U = M(A);
  - the skyscraper k ⊗ k ≅ k breaks the product formula for two torsion factors.
- (3.4), route of (6.5): (A, F.c(A), τ_A) is aligned by η(τ_A) = i(A). It is normal, because transporting ρ_A along the
  links of P_A and A gives F.c(ρ_A) by naturality of τ, and that is ρ_(F.c(A)) by the roof rule of (1.13). So it is λ_A
  by (6.3). F.c is then fixed on objects and arrows, on cuts by TensorAbelianEnvelopesPartII (1.1), and on u and s by
  strictness. F.g = g by "lies over" and strictness.
- The §2 Compare paragraph:
  - −d + i·r sends a nonzero object into ℍ: Im = r > 0, or r = 0 with M(A) ≠ 0, so d > 0 by pos and the value is on
    the negative real axis;
  - (torsion objects, bundles) is a torsion pair: Hom(T, B) = 0 by (2.7)(b), and the torsion field gives the
    decomposition.

  Both are correct. G1 turns them into theorems.
- G1, 2.12 (written here):
  - (a) Tor is a Serre class, since r ≥ 0 and r is additive.
  - (b) lift −d + r·i along `TauCeti.AbelianK0.lift`. The argument is in (0, π] on non-`IsZero` objects.
  - (c) Bun = Tor^⊥: an arrow from a torsion object has a torsion image. Conversely, an object orthogonal to Tor has
    every torsion subobject ⊥.
  - ⊥Bun = Tor under the decomposition: X → X/S is zero and epi, so X/S is zero and S → X is iso.
  - All of these use only Mathlib and Tau Ceti.
- G1, 2.13: the hypotheses of 2.12 for a coherent W follow from (2.1), (2.3), pos, bundle_iff with the lattice
  isomorphism of AbelianCategoriesWithLength §3(g), and torsion. C is small in the family's setting, hence
  `EssentiallySmall`.

N1 (optional): the routes of (2.1)–(2.7) use no tensor field. I checked this route by route against the filed Route
paragraph: η exact, G ranked with StrictZero, the charge, pos, bundle_iff and torsion.

## Library: filed Source line ranges

All 21 files were read through the sources service at commit 25d68c0. C03/Coh/Defs.lean was fetched into the package
manifest as the key OAI26lib. Nineteen others were fetched each into its own scratch manifest, without a key in the
package. Cat/Defs.lean was already in the cache. A cached `.lean` extraction has a 4-line header, so file line L is
extraction line L + 4. For each filed range, a scratch script printed the first declaration at the range's start. Every
range lands on the declaration the filed item names:

| file | filed lines | first declaration |
|---|---|---|
| C03/Coh/Defs.lean | 14–34 | `structure Coh.Over` |
| C03/Coh/Defs.lean | 37–57 | `structure Coh` |
| C03/Coh/Defs.lean | 63–111 | `def C` (the fields read on W, `bundle_iff` … `d_mul`) |
| C03/Coh/Defs.lean | 114–132 | `structure Saturated` |
| C03/Coh/Defs.lean | 135–148 | `structure Host` |
| C03/Coh/Defs.lean | 151–167 | `structure Integral` |
| C03/Coh/Defs.lean | 170–177 | `structure Line` |
| C03/Coh/Defs.lean | 180–192 | `class Metric` |
| C03/Coh/Defs.lean | 194–221 | `class Strict` |
| C03/Coh/MapDefs.lean | 23–53 | `structure Rational` |
| C03/Coh/MapDefs.lean | 56–57 | `def domain` |
| C03/Coh/MapDefs.lean | 60–71 | `def band` |
| C03/Coh/MapDefs.lean | 75–81 | `class FormComplete` |
| C03/Coh/MapDefs.lean | 86–126 | `structure Map` |
| Cat/Defs.lean | 209–219 | `def Ob.incl` |
| C03/Coh/Basic.lean | 25–61 | `theorem rk_eta` |
| C03/Coh/Basic.lean | 29–36 | `theorem tor_iff` |
| C03/Coh/Basic.lean | 63–100 | `theorem tor_plus` |
| C03/Coh/Basic.lean | 104–140 | `theorem charge_full` |
| C03/Coh/Basic.lean | 142–178 | `theorem charge_pos` |
| C03/Coh/Basic.lean | 203–205 | `theorem charge_nonneg` |
| C03/Coh/Basic.lean | 180–216 | `theorem eta_iso_of_mono` |
| C03/Coh/Basic.lean | 220–241 | `theorem bundle_of_full` |
| C03/Coh/Basic.lean | 254–264 | `theorem of_mono` |
| C03/Coh/Basic.lean | 300–331 | `theorem bundle_iso` |
| C03/Coh/Basic.lean | 243–252 | `theorem map_eq_bot` |
| C03/Coh/Basic.lean | 266–296 | `theorem mono` |
| C03/Coh/Mul.lean | 20–50 | `theorem r_one` |
| C03/Coh/Mul.lean | 52–66 | `theorem charge_mul_full` |
| C03/Coh/Mul.lean | 69–113 | `theorem refl_bundle` |
| C03/Coh/Mul.lean | 119–146 | `theorem mul_flip` |
| C03/Strict/Signature.lean | 11–28 | `structure Replacement` |
| C03/Strict/Signature.lean | 33–46 | `structure CanAdjust` |
| C03/Strict/Signature.lean | 48–57 | `class Strictifier` |
| C03/Strict/Proof.lean | 131–133 | `theorem strictifier` |
| C03/Strict/Labels.lean | 14–20 | `class Std` |
| C03/Strict/Labels.lean | 25–110 | `theorem bundle_iso` |
| C03/Strict/Labels.lean | 116–190 | `structure Req` |
| C03/Strict/Labels.lean | 194–213 | `theorem compare_bundle` |
| C03/Strict/Labels.lean | 242–255 | `theorem comp_unique` |
| C03/Strict/Labels.lean | 215–239 | `theorem exists_bundle` |
| C03/Strict/Add.lean | 21–32 | `theorem solve` |
| C03/Strict/Add.lean | 41–54 | `structure Solution` |
| C03/Strict/Add.lean | 34–87 | `instance Zero (Label W)` |
| C03/Strict/Tensor.lean | 24–30 | `theorem Comp.mul` |
| C03/Strict/Tensor.lean | 58–66 | `instance One (Label W)` |
| C03/Strict/Tensor.lean | 78–109 | `def mulSolution` |
| C03/Strict/Tensor.lean | 34–56 | `structure Singer` |
| C03/Strict/Tensor.lean | 68–73 | `theorem sing_one` |
| C03/Strict/Tensor.lean | 111–162 | `theorem sing_split` |
| Cat/Maps/TensorReflect.lean | 26–51 | `theorem Link.flat_of_tgt` |
| Cat/Maps/TensorReflect.lean | 60–135 | `class RectLiftable` |
| Cat/Maps/TensorReflect.lean | 142–159 | `theorem reflect_flatRects` |
| C03/Strict/Alias.lean | 31–53 | `def relabel` |
| C03/Strict/Tensor.lean | 171–189 | `def monoid` |
| C03/Strict/Lift.lean | 25–31 | `instance (D W).Tensor` |
| C03/Strict/Alias.lean | 84–116 | `def roof` |
| C03/Strict/Lift.lean | 46–55 | `theorem roof_mul` |
| C03/Strict/Alias.lean | 118–136 | `def generic` |
| C03/Strict/Lift.lean | 57–82 | `def bridge` |
| C03/Strict/Proof.lean | 38–57 | `def adjust` |
| C03/Strict/Alias.lean | 138–178 | `theorem compare` |
| C03/Strict/Draft.lean | 80–111 | `theorem eq_zero` |
| C03/Strict/Draft.lean | 20–51 | `structure Draft` |
| C03/Strict/Draft.lean | 60–77 | `def Good` |
| C03/Strict/Sub.lean | 25–191 | `structure Incl` |
| C03/Strict/Tag.lean | 25–106 | `theorem exists_entry` |
| C03/Strict/Transport.lean | 25–156 | `def charge` |
| C03/Strict/Inverse.lean | 35–114 | `theorem exists_inverseLink` |
| C03/Strict/Proof.lean | 23–30 | `theorem present` (of a draft) |
| C03/Strict/Proof.lean | 75–76 | `theorem present` |
| C03/Strict/Adjust.lean | 20–57 | `structure Adjustment` |
| C03/Strict/Adjust.lean | 59–113 | `theorem link_bundle` |
| C03/Strict/Adjust.lean | 118–182 | `structure Normal` |
| C03/Strict/Adjust.lean | 185–194 | `theorem eq_link` |
| C03/Strict/Aligned.lean | 22–88 | `theorem align_post` |
| C03/Strict/Normal.lean | 23–126 | `theorem Normal.mul_src` |
| C03/Strict/Proof.lean | 84–127 | `def sec` |

Scan of the 21 files: no `sorry`, `admit`, `axiom` or `native_decide`. The import closure was not traced, and the brief
words the status accordingly (C10). The library picks data by `Classical.epsilon` (`sat`, `transport`, `meet`, `join`)
and `.choose` (`lift`, `Label` zero and one, solutions). Hence C7 and R5.

## M3 (OAI26RHE)

The PDF was fetched into the package manifest; it is the same file (same sha256) as in the TensorAbelianEnvelopes and
AbelianCategoriesWithLength packages. Printed pages equal page positions: the running heads read 488, 489 and 503.
- Opening of §5.1 "Generic subobjects, degree and saturation", with the coherence identifications: p. 488, OAI26RHE
  line 24935.
- Definition 5.2 "Coherent arithmetic category": p. 488, line 24937. It has ℚ-linearity, lexicographic positivity of
  (rank, degree), the largest torsion subobject, the product formula (5.1), the supremum degree of a cut with sup ∅ = −∞,
  boundedness, completeness for δ and upper semicontinuity. Every line of the filed comparison agrees.
- Definition 5.3 (saturation, in bundles): p. 489, line 24971. Lemma 5.4: line 24978.
- Definition 5.5 (integral maps, positive primitive formulas): p. 489, line 25000. Definition 5.6 (pole degree): line
  25013.
- Definition 5.34 "Forms of a generic object" (identification up to isomorphism, distance possibly infinite): p. 503,
  line 25681.

## Comparison roadmaps (on main), read at the cited sections

- WeakStabilityConditions §0.1 (README line 63): weak stability functions and the zero-charge subcategory, with (a)
  the Serre class.
- BridgelandStability §2.1 (line 304): stability functions on essentially small abelian categories. At line 327 it says
  it makes no comparison with `TauCeti.RankDegree`. §7.1 (line 644): torsion pairs, with Mathlib's `TorsionTheory`.
- SlopesOfHermitianVectorBundles, nested on main under RiemannHypothesisForDirichletLFunctions: §1.1 (line 49), §1.2
  (line 70), and §1.7 (line 222), which states deĝ(Ē ⊗ F̄) = s·deĝ(Ē) + r·deĝ(F̄).
- ArakelovGeometryAndAbelianHeights §1.1 (line 51).
- VectorBundlesAndIsocrystals, "Saturation and torsion degree on the geometric curve" (line 612). Its API says a
  generic injection of bundles has nonnegative degree defect, zero exactly for an isomorphism, which is (2.7)(e).
- StableHomotopyKTheory §4.23 (line 1690), and DiagrammaticCoherence §2.1 (line 720).
- RankAndOrderOfVanishing (#7620, open) is the end goal the filing names. Its README never mentions coherent
  categories, so the link stays in prose.

All filed comparison claims hold as stated. None of these roadmaps is a supplier.

## Sources and requests

The package `sources.toml` has two keys, OAI26lib and OAI26RHE. Both are author-page and certified, and both reuse the
collection's keys. No text is missing, and no `needs-references.toml` was written. No book or paper is needed.

## Files written

- `packages/CoherentArithmeticCategories/target.md`
- `packages/CoherentArithmeticCategories/sources.toml`
- `packages/CoherentArithmeticCategories/reports/TARGET-CoherentArithmeticCategories.md`
