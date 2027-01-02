Verdict: design
Name: EntropyTopologiesAndProbes
Base: none
Owner: none

# Entropy topologies and probes, Part I: probes with null morphisms and a loss, the entropy topology, reduced abelian sheaves, directed Hausdorff excess and entropy

## Scope

This is a new roadmap, Part I of a two-part family. Part II (EntropyTopologiesAndProbesPartII) has no
board target yet. When it is filed it becomes a `part-ii` roadmap on this base. The filed text
(`packages/EntropyTopologiesAndProbes/filed.md`) is the specification. The report
(`reports/TARGET-EntropyTopologiesAndProbes.md`) records the searches and the checks of the filed
mathematics.

**Why `design`.** No roadmap on main, no open roadmap pull request, no package on the board and
nothing in the pinned Mathlib or Tau Ceti states any of the following (report, "Searches"):

- a category with an ideal of null morphisms, N-kernels and a subadditive loss;
- the Grothendieck topology whose covering sieves contain the null arrows and have cost zero after
  every pullback;
- sheaves that vanish on N-trivial objects;
- a directed Hausdorff excess of subsheaves.

The filing names no roadmap supplier, and none is needed. Every general input is a Mathlib or Tau
Ceti declaration, and all of them exist at the pins (Suppliers).

**Not a merge.** The open targets and designs nearest by object are consumers or share only a
pattern:

- OperatorCostsGaugesAndLogVolume (#50367, available target). Its Part II puts gauges on reduced
  abelian sheaves, and its Part IV puts Haar log volume on a saturated probe. It uses these objects
  and does not define them, so it is a consumer.
- PairedComplexesAndTheCapacityDeterminantPartVII (#50369, available target). It cites this roadmap
  as "ET" for test sites whose reduced sheaves it uses. It says that its label cuts are not probes in
  the sense of ET. It is a consumer.
- MinimalCostLifts (board design #47009) and MinimalCostLiftsPartII (board design #47010). Their
  "envelopes of losses" live on views of length categories and arena objects. Those objects are
  different, and there is no Grothendieck topology there.
- InjectiveMetricSpacesAndTightSpans (open PR #3911). It says that Lawvere metric spaces and their
  directed tight span are not treated there.
- BicategoriesOfRelations (open PR #3574), Layer 4. It owns Beck–Chevalley for images in a regular
  category and the instance Regular (Type u). It says nothing on sheaves.
- LogicFibrations (open PR #3576). It owns subobject fibrations of regular categories.

Neither of the last two plans the subsheaf calculus of filed §§11–13. This target shares a supplier
or an area with each of these, and that is no overlap.

**What this part owns.** Five layers, as filed. Each is named by its mathematics, and the order is
forced by the dependencies. Recommended ids: the minor id is the filed § number, so that consumers
and Part II can cite "§N" unchanged. The layers are 1.1–1.3, 2.4–2.7, 3.8–3.10, 4.11–4.15 and 5.16.

- **Layer 1, probes (filed §§1–3).**
  - Probe kits (K1)–(K6): null arrows forming a closed two-sided ideal, monic N-kernels,
    N-trivial objects and the coreflection ι_X : qX → X.
  - The general statement §1(e) on N-kernels as pullbacks of ι_Y.
  - Probes, whose loss in [0, ∞] satisfies (L1)–(L3).
  - Weighted categories (the general statement of §2).
  - The definition of saturation (§3). The statements on saturated probes are Part II's.
- **Layer 2, cost, local conditions, the entropy topology and its sheaves (filed §§4–7).**
  - The cost of a presieve.
  - Distance to a set and directed Hausdorff excess in a Lawvere metric space (general statement
    §4(b)).
  - Local conditions, with the filter they form and its I-completeness (§5).
  - The entropy topology J_P, headline (1) (§6).
  - The sheaf condition by (sep) and (glue), headline (2), and reduced sheaves (§7).
- **Layer 3, the full subcategory of reduced sheaves (filed §§8–10).**
  - Sheafification and quotient sheaves (§8).
  - Limits, colimits, sectionwise products and the preadditive structure (§9).
  - The abelian category of reduced sheaves, headline (3), with the criteria for mono, epi and iso
    (§10).
- **Layer 4, pointed subsheaves, excess and entropy (filed §§11–15).**
  - §§11–13 are general statements on any site:
    - the frame of subsheaves, with closure a nucleus;
    - inverse and direct images, with Frobenius reciprocity;
    - pointed subsheaves;
    - sums, differences and products of pointed subsheaves;
    - the covering hypothesis for infinite products.
  - §14: the excess H(A, B), entropy ent(X) = H(⊤, 0), and headlines (4)–(6).
  - §15: the product lower bound, additivity, the shear inequality and the complement formula,
    headlines (7)–(10).
- **Layer 5, losses from a real dimension (filed §16).** The probe P_δ of a real dimension δ, and the
  cost formula, headlines (11) and (12).

Filed §17 states nothing. It belongs in the README's section comparing with the manuscripts
("What the manuscripts state"), in the filing's "the manuscript states" form.

**Boundaries.**

- Mathlib and Tau Ceti own every general input named under Suppliers. They are cited by declaration
  and never restated.
- Part II owns:
  - the weighted ultrapowers of probes and the transfer of excesses;
  - the proof that non-principal ultrapowers are saturated;
  - the sequential cost bound;
  - exact countable products;
  - countable coproducts for summable entropy.

  Part I states only the definition of saturation. No statement here cites Part II.
- The covering numbers of metric spaces (`Metric.externalCoveringNumber`) and the entropy numbers
  of operators (`ContinuousLinearMap.entropyNumber`; roadmap SNumbers, SN-D01, on main) are other
  notions. The README says so once, as the filing does.

**Constraints for the design.**

- **C1, ids and headline map.** The headlines keep their filed numbers (1)–(12), with these ids:

  | headline | id |
  |---|---|
  | (1) | 2.6 |
  | (2) | 2.7 |
  | (3) | 3.10 |
  | (4)–(6) | 4.14 |
  | (7)–(10) | 4.15 |
  | (11), (12) | 5.16 |

  The README publishes the map from filed § to id, for Part II and for the consumers.
- **C2, general statements at their generality.** G1–G3 under Final targets are final targets
  beside the filed headlines. The routes the filing writes prove them without change.
- **C3, route for headline (3).** Mathlib already has the instance that a full subcategory of an
  abelian category is abelian when the property contains zero and is closed under kernels, cokernels
  and finite products (Mathlib/CategoryTheory/Abelian/Subcategory.lean, the last instance, in the
  namespace `CategoryTheory.ObjectProperty`). So headline (3) reduces to four closure properties of
  "reduced" in the category of abelian sheaves, which §9(a) already proves. The filed coimage–image
  route (`CategoryTheory.Abelian.ofCoimageImageComparisonIsIso`) also works. The design picks one
  and states (3) in Prop form (C5).
- **C4, small foundations missing at the pins.** The design writes these in its own sections, as
  the filing's general statements:
  - **A frame structure on `CategoryTheory.Subfunctor`.** Mathlib gives only a complete lattice,
    with the infinite distributive law `CategoryTheory.Subfunctor.iSup_min`, so `Order.Frame`
    follows by `Order.Frame.ofMinimalAxioms`. This is needed for §11(a) with `Nucleus`.
  - **A `CategoryTheory.Regular` instance for sheaves of sets on a site.** Filed §11(c) asserts
    it; no instance exists at the pin. It is the heaviest general item. §§11(b), 12–15 are proved
    directly from sieves, so §11(c) may be kept as a comparison if its cost is out of proportion.
  - **Lawvere (asymmetric) metric spaces in [0, ∞].** Mathlib has `Metric.infEDist` and
    `Metric.hausdorffEDist` only for symmetric extended metrics. The distance to a set, the excess
    and the adjoint-pair statement of §14(6) are written here (§4(b)).
- **C5, the acceptance test states no sorry'd data.**
  - **The topology J_P.** Define J_P without proof obligations, as the infimum, in Mathlib's
    complete lattice on `CategoryTheory.GrothendieckTopology`, of the topologies that contain every
    covering sieve. Headline (1) then states that the J_P-covering sieves are exactly the sieves of
    §6(a). No `GrothendieckTopology` literal with sorry'd fields is allowed.
  - **Headline (11).** State it as the four properties of λ: it is nonnegative, vanishes on
    isomorphisms, is subadditive, and satisfies the pairing law. Define cost for any function on
    arrows, so that (12) needs no probe structure built with proofs.
  - **Headline (3).** Prop form, as in C3.
- **C6, (K1).** Among the collection's Part I files, the axiom Hom(X, Y) ≠ ∅ enters only through
  the arrow to the terminal object: ProbeCore's exit, and none of the fourteen Probe files names
  it. S1 Definition 47.1 does not have it. Keep it in the definition of a probe kit, since Part II
  builds ultrapowers from the same kits. Do not assume it in G1–G3.
- **C7, names.** Mathlib has a root-level `Part` (partial values). The Lean name for the frame
  Part(X) of pointed subsheaves must avoid it, for example PointedSubsheaf. "Entropy" and "cost"
  are defined from the loss (Notation in the filing). The Source lines become file and declaration
  names in the README, never file-line ranges.

## Final targets

P is a probe (filed §2): a small category C with a probe kit (K1)–(K6) and a loss with (L1)–(L3).
J_P is its entropy topology. X and Y are reduced sheaves of abelian groups for J_P. A, B and C are
pointed subsheaves (parts) of X, and A′ and B′ are parts of Y.

1. **Probe kits, probes, saturation** (filed §§1–3; OAI26SAClib ProbeCore.lean, the structures
   Kit and Probe and the class Saturated; Probe/Kit/RealDim.lean). These are the definitions,
   §1(a)–(d), the general statement §1(e), and the weighted-category statement of §2 (composing with
   an isomorphism of weight 0 both ways leaves weights unchanged). T1.
2. **Headline (1), the entropy topology** (filed §6; Probe/Topology.lean, Probe/Logic.lean). A sieve S
   on U covers when two things hold: S contains every null arrow into U, and cost(f*S) = 0 for every
   f : V → U. The covering sieves form a Grothendieck topology J_P. Also (§6(b)):
   - a presieve is local iff it contains a covering sieve;
   - only the maximal sieve covers an N-trivial object;
   - the covering filters are I-complete iff I-indexed intersections of covering sieves cover.

   T1.
3. **Headline (2), sheaves for J_P** (filed §7; Probe/Sheaf.lean, Probe/Topology.lean). A presheaf of
   sets is a J_P-sheaf iff it satisfies (sep) and (glue). An abelian presheaf is a J_P-sheaf iff its
   underlying presheaf of sets satisfies them. The reduced abelian presheaves with (sep) and (glue)
   form a category. It embeds fully faithfully into Sh(J_P; Ab), with essential image the reduced
   sheaves. T1.
4. **Headline (3), reduced sheaves form an abelian category** (filed §§8–10; Probe/Sheafify.lean,
   Probe/PreAb/Kernel.lean, Probe/Limits.lean, Probe/Product.lean, Probe/Preadditive.lean,
   Probe/Abelian.lean).
   - The full subcategory of reduced objects of Sh(J_P; Ab) is abelian.
   - Sheafification keeps reducedness.
   - Quotient sheaves a(X/k) have the universal properties of §8(c).
   - The subcategory has all small limits and colimits, with products formed sectionwise, and the
     inclusion preserves them.
   - A morphism is mono iff injective on sections, epi iff locally surjective, and iso iff bijective
     on sections (§10(b)).

   T1.
5. **Subsheaves and pointed subsheaves on any site** (filed §§11–13, general statements).
   - Closure under covering sieves is a nucleus, and the subsheaves of a sheaf of sets form a frame.
   - φ⁻¹ preserves all meets and joins, with left adjoint φ_* and φ_*(A ⊓ φ⁻¹B) = φ_*A ⊓ B.
   - Pointed subsheaves form a frame; negation is an involutive frame automorphism.
   - Sums and differences are images of products, with the projection formula φ⁻¹(φ_*A + B) =
     A + φ⁻¹B.
   - Products of parts are meets of inverse images, with equalities for I-indexed products under
     the covering hypothesis (always for finite I).

   T1.
6. **Headlines (4)–(6), the excess** (filed §14; Probe/Part.lean, Probe/Capacity.lean). Here c_B(x)
   is the cost of the sieve {f : x|f ∈ B}, H(A, B) = sup over sections x of A of c_B(x), and
   ent(X) = H(⊤, 0).
   - (4) H(A, B) = 0 iff A ≤ B.
   - (5) H(A, C) ≤ H(A, B) + H(B, C), and H(A, B ⊓ C) = H(A, C) when A ≤ B.
   - (6) H(φ_*A, B′) = H(A, φ⁻¹B′). Hence φ_* and φ⁻¹ do not increase H, and H(−A, −B) = H(A, B).
     This rests on the general statement that adjoint maps between Lawvere metric spaces are
     nonexpansive.
   - H takes joins in its first argument to suprema.

   T1.
7. **Headlines (7)–(10), products, shear and complements** (filed §15; Probe/Capacity.lean).
   - (7) H(A, (pr₁)_*C) + H(B, j⁻¹C) ≤ H(A × B, C) for a part C of X × Y, where j = ⟨0, id⟩.
   - (8) H(A × B, A′ × B′) = H(A, A′) + H(B, B′). Hence ent(X × Y) = ent(X) + ent(Y).
   - (9) H(A, C − B) + H(B, C) ≤ H(A + B, C).
   - (10) H(A, B) + H(B, 0) ≤ H(A − B, 0), and H(⊤, B) + H(B, 0) = ent(X).
   - H(A + B, C + D) ≤ H(A, C) + H(B, D), with its finite-sum form.

   T1.
8. **Headlines (11), (12), losses from a real dimension** (filed §16; ProbeCore.lean, the structure
   Kit.RealDim; Probe/Kit/RealDim.lean). Let δ be a real dimension on a probe kit ((D1)–(D5)).
   - (11) λ(f) = δY − δX + δZ(f) is nonnegative, vanishes on isomorphisms, is subadditive and
     satisfies the pairing law, so it makes the kit a probe P_δ. Also λ(f) = δY for null f.
   - (12) In P_δ the cost of "f∘a is null" over the arrows a into X is δX − δZ(f). In particular the
     cost of "a is null" is δX.

   T1. A check for the design: the skeleton of finite-dimensional vector spaces over a field, with
   the zero maps as null arrows and δ = dim, gives λ(f) = dim coker f. This is S1's example after
   Definition 47.1, p. 355.

General statements (principle 3), each a final target beside the filed one, which stays as filed:

- **G1, the entropy topology of a weighted category with a closed ideal.** Let C be a small category
  with a weight w on arrows in [0, ∞], with w(id) = 0 and w(g∘f) ≤ w(f) + w(g). Let N be a two-sided
  ideal in which every arrow factors through an object whose identity lies in N. Then the sieves that
  contain the arrows of N into U and have cost zero after every pullback form a Grothendieck
  topology. The sheaf criterion of headline (2) holds for it. The proof is the filed route for (1):
  - transitivity for null arrows uses the factorisation through an object with null identity;
  - transitivity for cost uses only subadditivity;
  - no products, kernels, (K1) or (L3) are used.

  Without closedness of N the transitivity axiom can fail, so the hypothesis is the natural one.
  Headline (1) is the case of a probe, where closedness is (K6) (filed §1(b)).
- **G2, sheaves vanishing where only the maximal sieve covers.** On any small site (C, J), let Q be a
  set of objects each covered only by its maximal sieve. Then:
  - the sheaves of abelian groups that vanish on Q form a full subcategory of Sh(J; Ab) closed under
    zero, kernels, cokernels, all small limits and colimits;
  - it is abelian;
  - its epimorphisms are the locally surjective maps.

  Headline (3) is the case Q = the N-trivial objects (filed §6(b)). The filed §§8–10 route proves
  G2 word for word. The inputs are Tau Ceti's `CategoryTheory.Presheaf.surjective_app_of_isLocallySurjective`
  and `CategoryTheory.Presheaf.injective_app_of_isLocallyInjective`, which are stated for such
  objects.
- **G3 (optional), the excess in the setting of G1.** In the setting of G1, take the sheaves that
  vanish on objects with null identity. There §14(a)–(c) and headlines (4)–(6) hold with the same
  proofs, which use only the topology, reducedness and the Lawvere triangle inequality. Headlines
  (7)–(10) need (L3) and the N-kernels and stay in the probe setting.

## Suppliers

No roadmap is a supplier. The filing names none, and the searches found no roadmap that owns
anything the routes need. The suppliers are the pinned libraries, by declaration. Every name below
was found at the pin (report, "Library check"):

- **Categories.** `CategoryTheory.Limits.IsTerminal`, `CategoryTheory.Limits.BinaryFan.isLimitMk`,
  `CategoryTheory.IsPullback`, `CategoryTheory.MorphismProperty.Respects`,
  `CategoryTheory.Limits.KernelFork`, `CategoryTheory.Limits.prod.comp_lift` and
  `CategoryTheory.Limits.limMap_mono`.
- **Order, filters and [0, ∞].** `iInf_le`, `sInf_lt_iff`, `Filter.inter_mem`,
  `Filter.mem_ofCardinalInter`, `CardinalInterFilter.cardinal_sInter_mem`, `ENNReal.iInf_add`,
  `ENNReal.iSup_add`, `ENNReal.ofReal` and `Metric.infEDist_le_infEDist_add_hausdorffEDist`
  (comparison only).
- **Sites.** `CategoryTheory.GrothendieckTopology` with its complete lattice,
  `CategoryTheory.GrothendieckTopology.intersection_covering_iff`,
  `CategoryTheory.GrothendieckTopology.pullback_close`, `CategoryTheory.Presieve.IsSheaf`,
  `CategoryTheory.Presieve.isSeparatedFor_and_exists_isAmalgamation_iff_isSheafFor`,
  `CategoryTheory.isSheaf_iff_isSheaf_of_type` and `CategoryTheory.Presheaf.isSheaf_iff_isSheaf_forget`.
- **Sheafification.** `CategoryTheory.presheafToSheaf`, `CategoryTheory.sheafificationAdjunction`,
  `CategoryTheory.toSheafify`, `CategoryTheory.GrothendieckTopology.W_iff_isLocallyBijective`,
  `CategoryTheory.Presheaf.isLocallySurjective_iff_range_sheafify_eq_top`,
  `CategoryTheory.EffectiveEpiStruct.isColimitCoforkOfIsPullback`, `CategoryTheory.Sheaf.createsLimits`,
  `CategoryTheory.isColimitSheafifyCocone` and `CategoryTheory.Sheaf.isLocallySurjective_iff_epi'`.
  Tau Ceti adds `CategoryTheory.isIso_homMk_sheafifyLift`,
  `CategoryTheory.Presheaf.surjective_app_of_isLocallySurjective` and
  `CategoryTheory.Presheaf.injective_app_of_isLocallyInjective`
  (TauCeti/CategoryTheory/Sites/LocallyBijective.lean).
- **Abelian structure.** `CategoryTheory.sheafIsAbelian`, the abelian-subcategory instance of
  Mathlib/CategoryTheory/Abelian/Subcategory.lean, `CategoryTheory.Abelian.ofCoimageImageComparisonIsIso`,
  `CategoryTheory.Abelian.hasFiniteBiproducts`, `CategoryTheory.ObjectProperty.FullSubcategory` and
  `CategoryTheory.ObjectProperty.fullyFaithfulι`.
- **Subfunctors and subobjects.** `CategoryTheory.Subfunctor`, `CategoryTheory.Subfunctor.image`,
  `CategoryTheory.Subfunctor.preimage`, `CategoryTheory.Subfunctor.sheafify`,
  `CategoryTheory.Subfunctor.iSup_min`, `CategoryTheory.Subfunctor.orderIsoSubobject` and
  `CategoryTheory.Sheaf.image`. Tau Ceti adds `CategoryTheory.Subfunctor.mem_sheafify_iff`
  (TauCeti/CategoryTheory/Sites/Subsheaf.lean).
- **Frames and regular categories.** `Nucleus`, `Order.Frame.ofMinimalAxioms`,
  `CategoryTheory.Regular`, `CategoryTheory.Regular.exists_inf_pullback_eq_exists_inf` and
  `CategoryTheory.Subobject.existsPullbackAdj`.
- **Pointwise sums.** `Set.preimage_mul_preimage_subset` and its additive form, `Set.add_image_prod`,
  `Set.image_add` and `Subgroup.comap_map_eq`.

The filing writes no addition to another roadmap, and none is needed. Two instances are not at the
pin, and the design writes them as its own general statements (C4): the frame on subfunctors, and
regularity of sheaves of sets.

Merge order: with no roadmap supplier, the roadmap can be placed anywhere before its consumers.

## Consumers

- **EntropyTopologiesAndProbesPartII** (to be filed; the filing's Part II). It takes the entropy
  topology, the abelian category of reduced sheaves, the excess and entropy, and the definition of
  saturation.
- **OperatorCostsGaugesAndLogVolume** (#50367, available target). By its scope, Part II (gauges on
  reduced abelian sheaves) and Part IV (Haar log volume on a saturated probe) use these objects.
- **PairedComplexesAndTheCapacityDeterminantPartVII** (#50369, available target). It names this
  roadmap (as ET) for test sites whose essential image is the reduced sheaves.
- **Family parts named only in the filing.** The filing counts 127 family parts that cite this one.
  It names eight: LatticeRealizationsRelationsAndJetsPartIII,
  SpectralExtensionForCommutingOperatorsPartII, OperatorCostsDisplacementAndDescentPartII and PartV,
  SheavesOfLabelsAndPatternLawsPartII, DyadicGermsAndRelativeTorsionPartII,
  IntegralSectionLatticesAndScalarFrames and BanachRankAndIntegralFormsPartII. None of the eight has a
  board target, a package, an open pull request or a roadmap yet (checked).
- **The end goal.** The filing's end goal, LeadingTermsOfLFunctionsOfAbelianVarieties, likewise exists
  nowhere yet. It is named only.

## Sources

All three are recorded in `packages/EntropyTopologiesAndProbes/sources.toml` (licence class
author-page, certified). Each is read from the authors' repository openai/math at commit a2bbc6f
(Apache-2.0).

- **OAI26SAC1.** OpenAI, *Synthetic arithmetic cohomology I. Construction and Riemann–Roch*, OpenAI
  Math Release preprint (December 25, 2026 edition). Section 47:
  - Definition 47.1 (probes, zero fibres, loss), pp. 354–355;
  - Definitions 47.2 (covers) and 47.3 (relative cost and entropy), p. 355;
  - Proposition 47.4 (entropy topology), pp. 355–356.

  Printed pages equal the page positions. It is used for the comparisons of filed §17 only.
- **OAI26SAC2.** OpenAI, *Synthetic arithmetic cohomology II. Comparison to Galois cohomology*, same
  release:
  - Definitions 9.5 and 9.7, p. 50;
  - Proposition 9.8, pp. 51–52;
  - Definition 9.9 (saturated site), p. 52.

  It is used for the comparisons of filed §§3 and 17 only. Its proof of Proposition 9.8 cites Kock
  and Moerdijk, *Presentations of étendues* (Cahiers 32, 1991), for the ultrapower site. That is
  Part II's matter and is not needed here.
- **OAI26SAClib.** The collection's formal library, folder
  lean/OAI/NumberTheory/BirchSwinnertonDyer/BSD:
  - ProbeCore.lean (kits, probes, real dimensions, saturation);
  - the fourteen Probe files the filing's Source lines name (Logic, Topology, Sheaf, Sheafify,
    PreAb/Kernel, Limits, Product, Preadditive, Abelian, Part, RAb/Part/PartOps, PartProd, Capacity,
    Kit/RealDim).

  It is read as text and not built. No `sorry`, `axiom` or `admit` occurs in these fifteen files.
  The filed line ranges match the declarations (spot checks in the report). This folder does not
  exist at commit 25d68c0, where other packages of the collection pin their OAI26lib key, so this is
  a separate snapshot with its own key.
- **Optional background.** F. W. Lawvere, *Metric spaces, generalized logic, and closed categories*
  (1973; reprinted in Theory and Applications of Categories, Reprints 1, 2002), for §4(b) and
  §14(6). It is not recorded: the sources service does not know the reprint's host, and the general
  facts are proved in place. Cite it only if the design wants a classical reference. If so, ask for
  it through needs-references.
- Mathlib and Tau Ceti are cited by declaration (Suppliers). No other text is needed, and no text is
  missing.

## Risks

- **Size.** Seventeen filed sections, with general statements in nine of them. The Lean foundations
  under C4 are small but several. Sectionwise products of sheaves over index types in another
  universe (§9(b)) need care with universe levels.
- **Regularity of sheaves of sets (§11(c))** is the one general item without any support at the pin.
  If it proves costly, C4 allows it to be kept as a comparison, because nothing later depends on it.
- **Sorry'd data.** Headline (1) and P_δ are data in their natural form. C5 gives forms with no
  proof obligations (the infimum of topologies; (11) as properties of λ).
- **Machine-written, unrefereed sources.** The filing gives a complete route for every statement
  (T1), and the library proves them without `sorry`. I rechecked the key steps:
  - the axioms of headline (1);
  - the vanishing criterion (4);
  - the pairing law for λ in (11).

  The manuscripts claim more than this part states (S1 Proposition 47.4): additivity of entropy on
  short exact sequences, and preservation of entropy and relative cost by sheafification for
  presheaves. Those claims stay in "What the manuscripts state" and become no statement here.
- **Homonyms.** `Part` is a Mathlib type (C7). "Entropy" here is not measure-theoretic entropy, nor
  the entropy numbers of SNumbers. "Cost" and "loss" are this roadmap's notions, not those of
  MinimalCostLifts.
- **Sources.** All three are readable (author page, Apache-2.0). The manuscripts' line numbers
  ("l.") in the filing are positions in a PDF text and are not locators. The README cites
  definition, proposition and printed page numbers only.
