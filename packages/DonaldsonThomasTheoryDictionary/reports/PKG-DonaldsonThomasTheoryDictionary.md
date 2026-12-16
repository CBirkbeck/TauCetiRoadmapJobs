# PKG-DonaldsonThomasTheoryDictionary

This packages the accepted design. The accepting review is REV-DESIGN-DonaldsonThomasTheoryDictionary~14: accepted, 0 findings, one small correction (C01) and no format note. Files written under `packages/DonaldsonThomasTheoryDictionary/`:

- `README.md`;
- `Suggested.lean`;
- `metadata.toml` (`topic = "math.AG"`);
- `additions.json` and five units `additions/<slug>.md`, one per planned gap. There are no `.lean` additions (see "The gap record");
- `sources.toml`: one new source (VER76) and one changed `cited_for` (see "Sources").

`design/plan.json` is unchanged.

The README keeps the design's text and order:

- the Summary;
- Conventions;
- Layers 0–11, with all 39 targets under their ids (39 `### n.m` headings in both the design and the package);
- Downstream consumers, Scope and ownership, Exact supplier contracts and References.

No target, Check, Example or Dependencies block was dropped. A line diff against the design removes 50 lines, all of them in passages rewritten on purpose:

- the four Summary headline bullets and the "Where it sits" paragraph (overview rewrite);
- a line or two each in 0.2, 2.1, the Layer 3 introduction, 3.1, 4.5, 10.2 and 11.3 (the corrections below);
- the five gap entries of the supplier contracts, rewritten as plain descriptions.

## Headline theorems

I listed these from the design's Summary before writing the Lean file. They are the four statements that REV-DESIGN~14 counts as headlines (1.1, 2.1, 3.2, 5.2).

| headline | README | Lean name | status |
|---|---|---|---|
| The Behrend function sees nilpotents: ν = 2 at the fat point Spec K[x]/(x²), ν = 1 at the reduced point, ν(0) = −2 at the node V(xy) | 1.1 | — | not statable. It needs the local Euler obstruction of prime cycles (so Nash blow-ups and Segre classes of closed subschemes, 0.2), constructible functions on schemes and Deligne–Mumford stacks (0.1) and the intrinsic normal cone. Tau Ceti has cycles, Chow groups and the normal cone of a closed immersion (`AlgebraicGeometry.Scheme.Hom.normalCone`), but neither library has a Chern or Segre class operation on Chow groups |
| Joyce's sheaf splits in characteristic 0: S_X = K_X ⊕ S⁰_X. Affine form: on X = Spec A/I, the classes f + I² with df ∈ I·Ω_A restrict to exactly the locally constant functions on X_red | 2.1 | `sSections_map_eq_span_idempotents` (with `sSections`) | stated in the affine form, for K algebraically closed of characteristic 0 and every finitely generated K-algebra A (the README states it for A smooth, where `sSections` is S_X(X)). The sheaf form is not stated: S_X is glued from local embeddings, and the independence of the embedding is part of JOY15 Theorem 2.1 itself. The analytic case needs Kähler differentials of complex analytic spaces, which the pins lack |
| Twisted monodromy normalises quadratic forms: for z₁² + ⋯ + z_n², the vanishing-cycle perverse sheaf is ℚ at 0 with monodromy (−1)ⁿ and twisted monodromy the identity | 3.2 | — | not statable. It needs perverse sheaves and the vanishing-cycle functor with its monodromy. Tau Ceti has constructible étale sheaves (`AlgebraicGeometry.Scheme.constructibleSheaf`), but neither library has constructible complexes in the analytic topology, perverse sheaves or nearby and vanishing cycles |
| The two tilt slopes agree: ν_(αH,bH) = (ν_(b,w) − b)/α exactly when w = b²/2 + α²/6 | 5.2 | — | not statable. Its content concerns the tilted heart of D^b(X) for a smooth projective threefold and the Chern characters of its objects; the pins have no Chern character on K₀ of a scheme and no Néron–Severi group of a threefold. On free real variables it is an identity of rational functions, which is not the headline |

The module docstring also lists the main definitions of the later layers as not statable, with what they lack:

- the DT perverse sheaf of an oriented d-critical stack (3.4);
- the pushforward theorem for the categorical Hall product (7.2);
- the BPS sheaves (8.2);
- Joyce's vertex algebra (9.2);
- the motivic DT invariants (10.4).

They need algebraic stacks, d-critical structures, perverse sheaves on stacks, QCoh on quotient stacks, the homology of a stack of objects and K₀(Var). Tau Ceti's formal vertex algebras (`TauCeti.FormalVertexAxioms`) carry no Koszul signs, so they cover only the even case of 9.1.

REV-DESIGN~14 warned that computed-value headlines leave little for a Lean file. The one theorem stated is the affine splitting, which is not a computed value: its two directions are a real argument (README 2.1 gives the proof sketch). The other three headlines are computed values of objects the pins lack, so stating them on free variables would be padding.

## Review notes applied

### REV-DESIGN~14/C01 (small correction) — applied

- The opening list of 10.2 now reads "… Theorem 3.5.2, Definition 3.5.3, p. 12; Notation 3.5.4 and Theorem 3.5.5, p. 13; …".
- The last Check of 10.2 now reads "over ℂ the Hodge characteristics of S_(f,0) and of the Milnor fibre agree (DL01 Theorem 3.5.5, p. 13, cited), hence so do their Euler characteristics". So the Euler characteristic k of the Milnor fibre of x^k is drawn from the theorem that compares S_(f,x) with the Milnor fibre, not from Theorem 3.5.2 (Lefschetz numbers).
- I read DL01 Theorem 3.5.5 (p. 13) and confirmed that it is this comparison. I recomputed the value: S_(x^k,0) = [μ_k], and the Milnor fibre of x^k is k points, so χ = k.
- The review also asked for the change in the plan's entry. `plan.json` stays unchanged at the package stage, so only the README carries it. The DL01 manifest entry already has `cited_for` 10.2, so it needs no change.

### For the human reviewers (REV-DESIGN~14), acknowledged

The review's three questions for a human (scope breadth; computed-value headlines leaving little for Lean; the arXiv-only DHSM, DHSMB and JOY21 behind 8.1, 8.2 and 9.2) are not mine to decide. Nothing here changes them. The second is answered in practice above: one headline is stated, three are not statable.

## Corrections made at the package stage

1. **Overview.**
   - The Summary now has a separate standing-setting paragraph.
   - It has four headlines without section references, each with its real hypotheses. S_X is now stated as the characteristic-0 splitting with its hypotheses and the characteristic-p failure.
   - It names five neighbours with one clause each: SchemeAndStackFoundations, MixedHodgeModulesAndIrregularHodgeTheory, VirtualFundamentalClass, BridgelandStability, QuasicoherentSheavesOnPrestacks.
   - It ends with the layer guide.
   - The carrier inventory ("Where it sits") and the sentence listing the sections added to suppliers were removed.
2. **2.1, affine form.**
   - The bullet names `sSections` and `sSections_map_eq_span_idempotents`.
   - It says that the image statement holds for every finitely generated A.
   - It gives the proof sketch in both directions:
     - one way, components and the dense smooth locus of each;
     - the other way, lifting an idempotent to e with e² − e ∈ I², then (2e − 1)² = 1 + 4(e² − e) turns (2e − 1)de ∈ I·Ω_A into de ∈ I·Ω_A.
   - A new Check: algebraic closure is needed (K = ℝ, A = ℂ, I = 0).
3. **EtaleHomotopyTypes §5.4 narrowed to what its route proves.**
   - The design stated Betti descent for every smooth surjection of complex schemes locally of finite type. The unit now asks V to be separated and of finite type, so that V^an is Hausdorff and paracompact and the barycentric construction from local sections and a partition of unity applies. U is arbitrary.
   - The design's route through Orbifolds §§4.9–4.10 does not apply as cited, because those are proved for nerves of étale groupoids. The unit rests instead on the realization-level inputs:
     - the barycentric section of Orbifolds §4.3, item 3, on the fat realization;
     - the generic lemma of Orbifolds §4.9 on proper simplicial spaces with free degeneracies;
     - the counits of CharacteristicClasses C1.2b;
     - the fat–thin and diagonal comparisons.
   - DT 4.5 uses §5.4 only for affine targets. Its atlas bullet now says: "That section is stated for smooth surjections of schemes onto separated schemes of finite type, and passes to 𝔛 as follows."
4. **MixedHodgeModulesAndIrregularHodgeTheory §1.6 restricted to Hausdorff, finite-dimensional complex analytic spaces.**
   - This is the setting in which the sheaf theory and the perverse t-structure are cited (BBDJS15 §2.6, p. 17).
   - The Layer 3 introduction is restricted to match: analytic d-critical loci on spaces whose underlying space is Hausdorff and of finite dimension.
5. **MixedHodgeModulesAndIrregularHodgeTheory §1.7 follows Verdier's datum.**
   - The design required "flat of relative dimension d". The unit takes a flat f with fibres of dimension at most d, with d part of the datum (VER76 Théorème 3.1.3).
   - A Check shows why: with d larger than every fibre dimension, the trace and the pullback are 0.
   - Flatness of f^an is derived from ComplexComparisonPartII §C-1.2 (completed analytic stalks), not assumed.
6. **Literal citations.** 0.2 now cites "(SchemeAndStackFoundations §5.14)" at the Segre class, and 11.3 cites "(MixedHodgeModulesAndIrregularHodgeTheory §1.7)" at the flat pullback. The design used these sections without naming them in the prose.
7. **New locators.**
   - BBDJS15 §2.6, p. 17 is added in the opening list of 3.1 and in the MHM §1.6 contract.
   - ALP13 §2, p. 2353; Theorem 4.16 (i), (ii), (iv), (x), pp. 2367–2368; Theorem 6.6, p. 2375; and Remark 4.2, p. 2362 are added in the SASF §1.33 contract.
   - VER76 Théorème 3.1.3 and (3.1.4), pp. 129–130, and §3.2, pp. 130–132, are added in the MHM §1.7 contract.
8. **Exact supplier contracts.** The five gap entries, which the design had written as "a section this roadmap adds at the end of Layer k", are now plain descriptions of what each section states, with their locators and the DT sections that use them.

## What the README could not support

- The three not-statable headlines and the five not-statable main definitions above.
- Openness of tilt stability and the existence of good moduli spaces of tilt-semistable objects (5.4). These are cited as theorems of the sources, and the pins state neither.
- The atlas description of 4.5 for general Artin stacks. It goes through EtaleHomotopyTypes §5.4, which now covers separated targets of finite type only; 4.5 needs affine targets only.
- The cohomological Hall algebra of a 2-Calabi–Yau category. Its product uses virtual pullback along quasi-smooth morphisms of Artin stacks, which no roadmap states. 8.2 defines the BPS sheaves of 2-Calabi–Yau categories through Lie algebra objects, without it.
- General higher direct images of quasi-coherent modules on algebraic stacks. Neither SchemeAndStackFoundations nor any other roadmap constructs them. 7.2 constructs the derived pushforward only along the proper morphisms p of quotient stacks of quiver representations, through their atlases (the coinduction resolution).

No notion was moved down from a later roadmap.

## The gap record

The plan has five gaps. Each is a unit at the end of its supplier's layer with the next free id, in the supplier's style.

| slug | supplier | layer | id | title |
|---|---|---|---|---|
| segre-class-of-cone | SchemeAndStackFoundations | Layer 5: intersection theory and Riemann–Roch | 5.14 | Segre classes of cones and of closed subschemes |
| good-moduli-space | SchemeAndStackFoundations | Layer 1: descent, algebraic spaces and stacks | 1.33 | Good moduli spaces |
| analytic-constructible-complexes | MixedHodgeModulesAndIrregularHodgeTheory | Layer 1: Betti constructibility and regular Riemann–Hilbert | 1.6 | Analytically constructible complexes on complex analytic spaces |
| flat-pullback-borel-moore | MixedHodgeModulesAndIrregularHodgeTheory | Layer 1: Betti constructibility and regular Riemann–Hilbert | 1.7 | Flat pullback on Borel–Moore homology |
| betti-descent-smooth-surjections | EtaleHomotopyTypes | Layer 5: Betti realization and analytic descent | 5.4 | Betti descent for smooth surjections onto separated schemes |

The slugs are the plan's gap slugs.

**The ids are free.**
- On main:
  - SchemeAndStackFoundations Layer 1 ends at §1.32 and Layer 5 at §5.13;
  - MixedHodgeModulesAndIrregularHodgeTheory Layer 1 ends at §1.5;
  - EtaleHomotopyTypes Layer 5 ends at §5.3b.
- None of the open pull requests touching these suppliers (#2450, #4629, #4787, #5417, #6636, #6668) defines any of the five ids. I read the supplier sections at each head.
- No `additions.json` on any board branch names any of the three suppliers.

**What each unit states.**

- **SASF §1.33, good moduli spaces.**
  - The definition: quasi-compact, quasi-separated, cohomologically affine (§1.22a), with O_Y → φ_*O_𝔛 an isomorphism.
  - The properties: surjective and universally closed; K-points of Y are the K-points of 𝔛 up to closure equivalence; for 𝔛 locally Noetherian, Y is locally Noetherian, pushforward preserves coherence, and φ is universal for maps to algebraic spaces. All rest on ALP13 at the README's locators.
  - The affine quotient over an affine base, derived from §1.22a.
- **SASF §5.14, Segre classes.**
  - X of finite type over κ; s(C) is the pushforward of Σᵢ c₁(O(1))ⁱ ∩ [ℙ(C ⊕ 1)], and s(Z, Y) = s(C_Z Y).
  - The vector-bundle formula s(E) = c(E)⁻¹ ∩ [X] is derived from §5.4 and §5.2.
  - The regular-immersion formula is derived from the normal-cone/normal-bundle identification.
- **MHM §1.6, analytically constructible complexes.**
  - The six operations for proper maps, Verdier duality, the perverse t-structure, the stack property and nearby and vanishing cycles of holomorphic functions, agreeing with §§1.2–1.4 on analytifications.
  - Cited from BBDJS15 §2.6, p. 17, which this README gives.
- **MHM §1.7, flat pullback on Borel–Moore homology.**
  - H^BM via ω_X. The trace, orientation and pullback for flat f with fibres of dimension at most d.
  - Base change along proper maps, functoriality, restriction for open immersions, smooth pullback for smooth f.
  - Cited from VER76 at the locators this README gives.
- **EHT §5.4, Betti descent.**
  - For a smooth surjection U → V with V separated and of finite type, the realization of the Čech nerve of U^an → V^an is equivalent to V^an.
  - The route is in item 3 of the corrections above.

Every external source the units cite is cited with a locator this README gives (BBDJS15, ALP13, VER76, at the contracts). Everything else is derived from cited sections. The units carry no record lines and no gap wording.

**No `.lean` additions.**
- SchemeAndStackFoundations' `Suggested.lean` has Layer 1 and Layer 5 declarations. But §1.33 needs algebraic stacks, which its own docstring says are not at the pins, and §5.14 needs a Chern class operation on Tau Ceti Chow groups, which does not exist.
- The `Suggested.lean` of MixedHodgeModulesAndIrregularHodgeTheory covers only its Layer 10, and that of EtaleHomotopyTypes only its Layer 3.

The worker's check (`additions.package_problems` against the content checkout's `TauCetiRoadmap/`) reports `0` problems after the last edit. This README cites each addition literally: SchemeAndStackFoundations §1.33 (4.2, 5.4, 7.1, 8.2), SchemeAndStackFoundations §5.14 (0.2), MixedHodgeModulesAndIrregularHodgeTheory §1.6 (3.1, 3.3), MixedHodgeModulesAndIrregularHodgeTheory §1.7 (4.5, 11.3) and EtaleHomotopyTypes §5.4 (4.5).

## Duplication sweep

I searched Mathlib and Tau Ceti at the pins by name and by object, and the roadmaps on main, at the open heads and in the board packages.

- **Name collisions that turn out to be different objects:**
  - Behrend (stable maps);
  - `dCritical`;
  - StablePair (Auslander–Reiten);
  - HallAlgebra (the classical GL_n Hall algebra).
- **Related but not duplicated:**
  - Tau Ceti formal vertex algebras are even and carry no Koszul sign; 9.1 compares through AffineLieAlgebras §A6.1.
  - Tau Ceti Kac–Moody presented Lie algebras: 8.1's generalised Kac–Moody objects live in perverse sheaves.
  - Tau Ceti normal cones of closed immersions: used, not restated.
  - Tau Ceti locally finite singular "Borel–Moore" homology: topological, not the sheaf-theoretic H^BM of 4.5 and MHM §1.7.
- **Absent from both libraries:** Euler obstruction, critical loci, perverse sheaves, Milnor fibres, Segre classes, good moduli spaces.
- **Roadmaps:**
  - "good moduli space" occurs only in passing in AlgebraicModuliForArithmeticGeometry and in SASF's references;
  - no roadmap defines Segre classes of cones, analytic constructible complexes or BM flat pullback;
  - VirtualFundamentalClassPartII §4.2 is a Chow-level Gysin map, not BM pullback;
  - EtaleHomotopyTypes §5.3a is Betti descent for smooth quasi-projective varieties only, which is why §5.4 is added rather than reused.

No duplicate was found, so nothing was removed. The two names of `Suggested.lean` live in `TauCetiRoadmap.DonaldsonThomasTheoryDictionary`, and neither is declared by a library or another roadmap.

## Ownership against open pull requests

The overlap list computed from main and the open heads (index of 2026-12-16) shows:

- no open pull request that changes this roadmap;
- no cited id that an open pull request drops;
- no cited id defined only by an open revision.

The closest roadmaps in vocabulary are WeakStabilityConditions (#6760), BridgelandStability, VirtualFundamentalClass and VirtualFundamentalClassPartII (#5417), and AlgebraicGromovWittenTheory (#1998). REV-DESIGN~14 read their scope: tilts and slicings are BridgelandStability's, cited by 5.2, 5.4 and 10.4; the intrinsic normal cone is VirtualFundamentalClass's, cited by 1.1.

Suppliers whose cited sections live only in open pull requests:

- **QuasicoherentSheavesOnPrestacks, #2450** (new roadmap, `merge-order/ORDER.txt` line 219): §§1.1, 1.2, 1.4, 2.1 and 7.4, read at its head.
- **MinimalModelProgramDictionary, #6482** (line 382): §7.3, read at its head.

Both precede DonaldsonThomasTheoryDictionary (line 383). Every other cited roadmap is on main.

## Supplier citations

One row per roadmap citation in a `*Needs:*` clause of this README: 137 rows, of which 10 point to the additions. These are followed by 10 rows for the cross-roadmap citations inside the additions.

- **Found.** Every cited section was found: on main, at the open heads above, or in this package's additions. QuiverRepresentations lives at `TauCetiRoadmap/RepresentationTheory/QuiverRepresentations`.
- **Read at this stage.** I re-read 20 of the README's 137 rows against the use: the sections the package-stage edits or the Lean file touch (SchemeAndStackFoundations §§1.22, 1.22a, 5.2, 5.4, 5.5; MixedHodgeModulesAndIrregularHodgeTheory §§1.2–1.4; ComplexComparisonPartII §C-1.1; EtaleHomotopyTypes §5.2). I read all 10 rows of the additions. A further 10 README rows point to units written here.
- **Heading only.** For the other 107 README rows I confirmed the heading. Their content rests on REV-DESIGN~14 and the thirteenth round, which read them against the same main.
- **One partial row.** Orbifolds §4.3, item 3 is stated for numerable surjective submersions. The EtaleHomotopyTypes unit uses only its construction (local sections, a subordinate partition of unity, the barycentric contraction) and spells that construction out.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 0.1 | SchemeAndStackFoundations §§1.18–1.21 | yes, main | yes, per REV-DESIGN~14 | heading confirmed at this stage; content not re-read |
| 0.1 | EtaleCohomologyFoundations F.2.5 | yes, main | yes, per REV-DESIGN~14 | heading confirmed at this stage; content not re-read |
| 0.1 | EtaleCohomologyFoundations F.3 | yes, main | yes, per REV-DESIGN~14 | heading confirmed at this stage; content not re-read |
| 0.2 | NashBlowups §§2.1–2.2 | yes, main | yes, per REV-DESIGN~14 | heading confirmed at this stage; content not re-read |
| 0.2 | SchemeAndStackFoundations §5.2 | yes, main | yes | re-read at this stage: degree on CH_0 of a proper scheme |
| 0.2 | SchemeAndStackFoundations §5.4 | yes, main | yes | re-read at this stage: Chern classes c(E) acting on CH_* |
| 0.2 | SchemeAndStackFoundations §5.14 | supplier addition in this package (`additions/segre-class-of-cone.md`) | yes | written at this stage |
| 0.3 | ComplexComparisonPartII §C-1.1 | yes, main | yes | re-read at this stage: analytic local models, ComplexAnalyticSpace, analytification |
| 0.3 | ComplexManifolds §7.5 | yes, main | yes, per REV-DESIGN~14 | heading confirmed at this stage; content not re-read |
| 1.1 | SchemeAndStackFoundations §§1.18–1.21 | yes, main | yes, per REV-DESIGN~14 | heading confirmed at this stage; content not re-read |
| 1.1 | SchemeAndStackFoundations §5.5 | yes, main | yes | re-read at this stage: normalCone of a closed immersion |
| 1.1 | VirtualFundamentalClass §1.5 | yes, main | yes, per REV-DESIGN~14 | heading confirmed at this stage; content not re-read |
| 1.1 | VirtualFundamentalClass §5.3 | yes, main | yes, per REV-DESIGN~14 | heading confirmed at this stage; content not re-read |
| 2.1 | ComplexComparisonPartII §C-1.1 | yes, main | yes | re-read at this stage: analytic local models, ComplexAnalyticSpace, analytification |
| 2.1 | ComplexManifolds §7.5 | yes, main | yes, per REV-DESIGN~14 | heading confirmed at this stage; content not re-read |
| 2.3 | SchemeAndStackFoundations §§1.18–1.21 | yes, main | yes, per REV-DESIGN~14 | heading confirmed at this stage; content not re-read |
| 2.4 | SchemeAndStackFoundations §1.22 | yes, main | yes | re-read at this stage: Stacks.QCoh, pushforward, presentation equivalence |
| 2.4 | SchemeAndStackFoundations §2.11 | yes, main | yes, per REV-DESIGN~14 | heading confirmed at this stage; content not re-read |
| 2.4 | AlgebraicVectorBundles §§3.1–3.2 | yes, main | yes, per REV-DESIGN~14 | heading confirmed at this stage; content not re-read |
| 2.4 | ComplexManifolds §7.5 | yes, main | yes, per REV-DESIGN~14 | heading confirmed at this stage; content not re-read |
| 2.5 | ComplexManifolds §§7.1–7.5 | yes, main | yes, per REV-DESIGN~14 | heading confirmed at this stage; content not re-read |
| 2.5 | ComplexKahlerGeometry §1.3 | yes, main | yes, per REV-DESIGN~14 | heading confirmed at this stage; content not re-read |
| 2.5 | ComplexKahlerGeometry §2.5 | yes, main | yes, per REV-DESIGN~14 | heading confirmed at this stage; content not re-read |
| 2.5 | ComplexComparisonPartII §C-1.1 | yes, main | yes | re-read at this stage: analytic local models, ComplexAnalyticSpace, analytification |
| 3.1 | MixedHodgeModulesAndIrregularHodgeTheory §§1.2–1.3 | yes, main | yes | re-read at this stage: constructible complexes, D_X, perverse t-structure |
| 3.1 | MixedHodgeModulesAndIrregularHodgeTheory §1.6 | supplier addition in this package (`additions/analytic-constructible-complexes.md`) | yes | written at this stage |
| 3.1 | SchemeAndStackFoundations §2.11 | yes, main | yes, per REV-DESIGN~14 | heading confirmed at this stage; content not re-read |
| 3.2 | MixedHodgeModulesAndIrregularHodgeTheory §§1.2–1.4 | yes, main | yes | re-read at this stage: adds pφ_f = Rφ_f[−1] with monodromy |
| 3.3 | MixedHodgeModulesAndIrregularHodgeTheory §§1.2–1.3 | yes, main | yes | re-read at this stage: constructible complexes, D_X, perverse t-structure |
| 3.3 | MixedHodgeModulesAndIrregularHodgeTheory §1.6 | supplier addition in this package (`additions/analytic-constructible-complexes.md`) | yes | written at this stage |
| 3.4 | MixedHodgeModulesAndIrregularHodgeTheory §1.2 | yes, main | yes | re-read at this stage: six operations, Verdier duality, RΓ_c, external products |
| 3.4 | SchemeAndStackFoundations §§1.18–1.21 | yes, main | yes, per REV-DESIGN~14 | heading confirmed at this stage; content not re-read |
| 4.1 | QuasicoherentSheavesOnPrestacks §1.1 | yes, open PR #2450 | yes, per REV-DESIGN~14 | heading confirmed at this stage; content not re-read |
| 4.1 | QuasicoherentSheavesOnPrestacks §1.2 | yes, open PR #2450 | yes, per REV-DESIGN~14 | heading confirmed at this stage; content not re-read |
| 4.1 | QuasicoherentSheavesOnPrestacks §1.4 | yes, open PR #2450 | yes, per REV-DESIGN~14 | heading confirmed at this stage; content not re-read |
| 4.1 | QuasicoherentSheavesOnPrestacks §2.1 | yes, open PR #2450 | yes, per REV-DESIGN~14 | heading confirmed at this stage; content not re-read |
| 4.1 | EnhancedDerivedSheaves E5:animation.1–E5:animation.4 | yes, main | yes, per REV-DESIGN~14 | heading confirmed at this stage; content not re-read |
| 4.1 | DGAInfinity §1.2 | yes, main | yes, per REV-DESIGN~14 | heading confirmed at this stage; content not re-read |
| 4.1 | DGAInfinity §1.3 | yes, main | yes, per REV-DESIGN~14 | heading confirmed at this stage; content not re-read |
| 4.1 | DGAInfinity §5.5 | yes, main | yes, per REV-DESIGN~14 | heading confirmed at this stage; content not re-read |
| 4.1 | DerivedModuleAlgebra Layer 4 | yes, main | yes, per REV-DESIGN~14 | heading confirmed at this stage; content not re-read |
| 4.2 | QuiverRepresentations §0.1 | yes, main (under RepresentationTheory/) | yes, per REV-DESIGN~14 | heading confirmed at this stage; content not re-read |
| 4.2 | QuiverRepresentations §1.1 | yes, main (under RepresentationTheory/) | yes, per REV-DESIGN~14 | heading confirmed at this stage; content not re-read |
| 4.2 | SchemeAndStackFoundations §1.17 | yes, main | yes, per REV-DESIGN~14 | heading confirmed at this stage; content not re-read |
| 4.2 | SchemeAndStackFoundations §1.21 | yes, main | yes, per REV-DESIGN~14 | heading confirmed at this stage; content not re-read |
| 4.2 | SchemeAndStackFoundations §1.33 | supplier addition in this package (`additions/good-moduli-space.md`) | yes | written at this stage |
| 4.2 | ZigzagPreprojective §6.1 | yes, main | yes, per REV-DESIGN~14 | heading confirmed at this stage; content not re-read |
| 4.3 | SchemeAndStackFoundations §1.17 | yes, main | yes, per REV-DESIGN~14 | heading confirmed at this stage; content not re-read |
| 4.3 | SchemeAndStackFoundations §4.14 | yes, main | yes, per REV-DESIGN~14 | heading confirmed at this stage; content not re-read |
| 4.4 | SchemeAndStackFoundations §1.19 | yes, main | yes, per REV-DESIGN~14 | heading confirmed at this stage; content not re-read |
| 4.4 | SchemeAndStackFoundations §2.18 | yes, main | yes, per REV-DESIGN~14 | heading confirmed at this stage; content not re-read |
| 4.4 | SchemeKTheoryOperations §1.3 | yes, main | yes, per REV-DESIGN~14 | heading confirmed at this stage; content not re-read |
| 4.4 | AlgebraicModuliForArithmeticGeometry §5.1 | yes, main | yes, per REV-DESIGN~14 | heading confirmed at this stage; content not re-read |
| 4.4 | AlgebraicModuliForArithmeticGeometry §7.3 | yes, main | yes, per REV-DESIGN~14 | heading confirmed at this stage; content not re-read |
| 4.4 | ComplexComparisonPartII §C3.2c | yes, main | yes, per REV-DESIGN~14 | heading confirmed at this stage; content not re-read |
| 4.5 | QuasicoherentSheavesOnPrestacks §2.1 | yes, open PR #2450 | yes, per REV-DESIGN~14 | heading confirmed at this stage; content not re-read |
| 4.5 | EtaleHomotopyTypes §5.2 | yes, main | yes | re-read at this stage: Sing_an of simplicial schemes locally of finite type |
| 4.5 | EtaleHomotopyTypes §5.4 | supplier addition in this package (`additions/betti-descent-smooth-surjections.md`) | yes | written at this stage |
| 4.5 | AlgebraicTopology Layers 2 and 6 | yes, main | yes, per REV-DESIGN~14 | heading confirmed at this stage; content not re-read |
| 4.5 | AlgebraicTopology §8.8 | yes, main | yes, per REV-DESIGN~14 | heading confirmed at this stage; content not re-read |
| 4.5 | CharacteristicClasses C3.2 | yes, main | yes, per REV-DESIGN~14 | heading confirmed at this stage; content not re-read |
| 4.5 | CharacteristicClasses C5.2 | yes, main | yes, per REV-DESIGN~14 | heading confirmed at this stage; content not re-read |
| 4.5 | TopologicalKTheory T2 | yes, main | yes, per REV-DESIGN~14 | heading confirmed at this stage; content not re-read |
| 4.5 | MixedHodgeModulesAndIrregularHodgeTheory §1.2 | yes, main | yes | re-read at this stage: six operations, Verdier duality, RΓ_c, external products |
| 4.5 | MixedHodgeModulesAndIrregularHodgeTheory §1.3 | yes, main | yes | re-read at this stage: perverse cohomology, j_!* intersection complexes |
| 4.5 | MixedHodgeModulesAndIrregularHodgeTheory §1.7 | supplier addition in this package (`additions/flat-pullback-borel-moore.md`) | yes | written at this stage |
| 5.1 | SchemeAndStackFoundations §2.6 | yes, main | yes, per REV-DESIGN~14 | heading confirmed at this stage; content not re-read |
| 5.1 | SchemeAndStackFoundations §4.14 | yes, main | yes, per REV-DESIGN~14 | heading confirmed at this stage; content not re-read |
| 5.1 | MinimalModelProgramDictionary §7.3 | yes, open PR #6482 | yes, per REV-DESIGN~14 | heading confirmed at this stage; content not re-read |
| 5.2 | BridgelandStability §7.1 | yes, main | yes, per REV-DESIGN~14 | heading confirmed at this stage; content not re-read |
| 5.2 | BridgelandStability §7.2 | yes, main | yes, per REV-DESIGN~14 | heading confirmed at this stage; content not re-read |
| 5.2 | EtaleDualityAndPerverseSheaves §2.3 | yes, main | yes, per REV-DESIGN~14 | heading confirmed at this stage; content not re-read |
| 5.2 | SchemeAndStackFoundations §5.8 | yes, main | yes, per REV-DESIGN~14 | heading confirmed at this stage; content not re-read |
| 5.2 | AlgebraicModuliForArithmeticGeometryPartII §§1.1–1.2 | yes, main | yes, per REV-DESIGN~14 | heading confirmed at this stage; content not re-read |
| 5.2 | AlgebraicModuliForArithmeticGeometryPartII §1.7 | yes, main | yes, per REV-DESIGN~14 | heading confirmed at this stage; content not re-read |
| 5.3 | SchemeAndStackFoundations §5.8 | yes, main | yes, per REV-DESIGN~14 | heading confirmed at this stage; content not re-read |
| 5.3 | SchemeAndStackFoundations §5.10 | yes, main | yes, per REV-DESIGN~14 | heading confirmed at this stage; content not re-read |
| 5.3 | K3Surfaces §0.1 | yes, main | yes, per REV-DESIGN~14 | heading confirmed at this stage; content not re-read |
| 5.3 | AlgebraicModuliForArithmeticGeometryPartII §1.2 | yes, main | yes, per REV-DESIGN~14 | heading confirmed at this stage; content not re-read |
| 5.4 | BridgelandStability §2.2 | yes, main | yes, per REV-DESIGN~14 | heading confirmed at this stage; content not re-read |
| 5.4 | BridgelandStability §3.1 | yes, main | yes, per REV-DESIGN~14 | heading confirmed at this stage; content not re-read |
| 5.4 | BridgelandStability §0.1 | yes, main | yes, per REV-DESIGN~14 | heading confirmed at this stage; content not re-read |
| 5.4 | BridgelandStability §1.2 | yes, main | yes, per REV-DESIGN~14 | heading confirmed at this stage; content not re-read |
| 5.4 | SchemeAndStackFoundations §1.33 | supplier addition in this package (`additions/good-moduli-space.md`) | yes | written at this stage |
| 6.1 | MotivesAndAlgebraicCycles §4.20 | yes, main | yes, per REV-DESIGN~14 | heading confirmed at this stage; content not re-read |
| 6.1 | SchemeAndStackFoundations §§1.18–1.21 | yes, main | yes, per REV-DESIGN~14 | heading confirmed at this stage; content not re-read |
| 6.1 | ReductiveGroups §7.1 | yes, main | yes, per REV-DESIGN~14 | heading confirmed at this stage; content not re-read |
| 6.1 | GroupSchemesOverABase §3.5 | yes, main | yes, per REV-DESIGN~14 | heading confirmed at this stage; content not re-read |
| 6.2 | ComplexComparisonPartII §C3.2c | yes, main | yes, per REV-DESIGN~14 | heading confirmed at this stage; content not re-read |
| 6.2 | SchemeAndStackFoundations §4.14 | yes, main | yes, per REV-DESIGN~14 | heading confirmed at this stage; content not re-read |
| 6.4 | GrothendieckEulerForms §5.4 | yes, main | yes, per REV-DESIGN~14 | heading confirmed at this stage; content not re-read |
| 6.4 | GrothendieckEulerForms §7.2 | yes, main | yes, per REV-DESIGN~14 | heading confirmed at this stage; content not re-read |
| 6.4 | ComplexComparisonPartII §C3.2c | yes, main | yes, per REV-DESIGN~14 | heading confirmed at this stage; content not re-read |
| 7.1 | QuiverRepresentations §4.1 | yes, main (under RepresentationTheory/) | yes, per REV-DESIGN~14 | heading confirmed at this stage; content not re-read |
| 7.1 | GrothendieckEulerForms §5.8 | yes, main | yes, per REV-DESIGN~14 | heading confirmed at this stage; content not re-read |
| 7.1 | AlgebraicTopology Layer 6 | yes, main | yes, per REV-DESIGN~14 | heading confirmed at this stage; content not re-read |
| 7.1 | SchemeAndStackFoundations §1.33 | supplier addition in this package (`additions/good-moduli-space.md`) | yes | written at this stage |
| 7.2 | SchemeAndStackFoundations §1.21 | yes, main | yes, per REV-DESIGN~14 | heading confirmed at this stage; content not re-read |
| 7.2 | SchemeAndStackFoundations §1.22 | yes, main | yes | re-read at this stage: Stacks.QCoh, pushforward, presentation equivalence |
| 7.2 | SchemeAndStackFoundations §1.22a | yes, main | yes | re-read at this stage: QCoh.flatBaseChange for flat g |
| 7.2 | SchemeAndStackFoundations §2.6 | yes, main | yes, per REV-DESIGN~14 | heading confirmed at this stage; content not re-read |
| 7.2 | SchemeAndStackFoundations §2.18 | yes, main | yes, per REV-DESIGN~14 | heading confirmed at this stage; content not re-read |
| 7.2 | QuasicoherentSheavesOnPrestacks §7.4 | yes, open PR #2450 | yes, per REV-DESIGN~14 | heading confirmed at this stage; content not re-read |
| 7.2 | EnhancedDerivedSheaves E5:presentability.3 | yes, main | yes, per REV-DESIGN~14 | heading confirmed at this stage; content not re-read |
| 7.2 | StablePeriodicCurved §2.4 | yes, main | yes, per REV-DESIGN~14 | heading confirmed at this stage; content not re-read |
| 7.2 | StablePeriodicCurved Layer 7 | yes, main | yes, per REV-DESIGN~14 | heading confirmed at this stage; content not re-read |
| 8.1 | MixedHodgeModulesAndIrregularHodgeTheory §1.2 | yes, main | yes | re-read at this stage: six operations, Verdier duality, RΓ_c, external products |
| 8.1 | MixedHodgeModulesAndIrregularHodgeTheory §1.3 | yes, main | yes | re-read at this stage: perverse cohomology, j_!* intersection complexes |
| 8.2 | MixedHodgeModulesAndIrregularHodgeTheory §1.3 | yes, main | yes | re-read at this stage: perverse cohomology, j_!* intersection complexes |
| 8.2 | SchemeAndStackFoundations §1.33 | supplier addition in this package (`additions/good-moduli-space.md`) | yes | written at this stage |
| 9.1 | AffineLieAlgebras §A6.1 | yes, main | yes, per REV-DESIGN~14 | heading confirmed at this stage; content not re-read |
| 9.2 | CharacteristicClasses C3.2 | yes, main | yes, per REV-DESIGN~14 | heading confirmed at this stage; content not re-read |
| 10.1 | DGAInfinity §2.3 | yes, main | yes, per REV-DESIGN~14 | heading confirmed at this stage; content not re-read |
| 10.1 | DGAInfinity §3.4 | yes, main | yes, per REV-DESIGN~14 | heading confirmed at this stage; content not re-read |
| 10.1 | DGAInfinity §9.2 | yes, main | yes, per REV-DESIGN~14 | heading confirmed at this stage; content not re-read |
| 10.2 | JetSchemesAndArcSpaces §4.1 | yes, main | yes, per REV-DESIGN~14 | heading confirmed at this stage; content not re-read |
| 10.2 | MotivesAndAlgebraicCycles §4.20 | yes, main | yes, per REV-DESIGN~14 | heading confirmed at this stage; content not re-read |
| 10.3 | AlgebraicVectorBundles §§3.1–3.2 | yes, main | yes, per REV-DESIGN~14 | heading confirmed at this stage; content not re-read |
| 10.4 | MotivesAndAlgebraicCycles §1.7 | yes, main | yes, per REV-DESIGN~14 | heading confirmed at this stage; content not re-read |
| 10.4 | MotivesAndAlgebraicCycles §2.3 | yes, main | yes, per REV-DESIGN~14 | heading confirmed at this stage; content not re-read |
| 10.4 | ScatteringDiagrams §0.3 | yes, main | yes, per REV-DESIGN~14 | heading confirmed at this stage; content not re-read |
| 10.4 | ScatteringDiagrams §4.3 | yes, main | yes, per REV-DESIGN~14 | heading confirmed at this stage; content not re-read |
| 10.4 | BridgelandStability §0.1 | yes, main | yes, per REV-DESIGN~14 | heading confirmed at this stage; content not re-read |
| 10.4 | BridgelandStability §3.1 | yes, main | yes, per REV-DESIGN~14 | heading confirmed at this stage; content not re-read |
| 11.1 | SchemeAndStackFoundations §2.18 | yes, main | yes, per REV-DESIGN~14 | heading confirmed at this stage; content not re-read |
| 11.1 | SchemeAndStackFoundations §4.14 | yes, main | yes, per REV-DESIGN~14 | heading confirmed at this stage; content not re-read |
| 11.1 | EnhancedDerivedSheaves E1.3 | yes, main | yes, per REV-DESIGN~14 | heading confirmed at this stage; content not re-read |
| 11.1 | EnhancedDerivedSheaves E1.8 | yes, main | yes, per REV-DESIGN~14 | heading confirmed at this stage; content not re-read |
| 11.2 | SchemeAndStackFoundations §1.21 | yes, main | yes, per REV-DESIGN~14 | heading confirmed at this stage; content not re-read |
| 11.2 | SchemeAndStackFoundations §3.4 | yes, main | yes, per REV-DESIGN~14 | heading confirmed at this stage; content not re-read |
| 11.2 | SchemeAndStackFoundations §4.14 | yes, main | yes, per REV-DESIGN~14 | heading confirmed at this stage; content not re-read |
| 11.2 | SchemeAndStackFoundations §5.10 | yes, main | yes, per REV-DESIGN~14 | heading confirmed at this stage; content not re-read |
| 11.3 | TopologicalKTheory T3 | yes, main | yes, per REV-DESIGN~14 | heading confirmed at this stage; content not re-read |
| 11.3 | CharacteristicClasses C6.2 | yes, main | yes, per REV-DESIGN~14 | heading confirmed at this stage; content not re-read |
| 11.3 | MixedHodgeModulesAndIrregularHodgeTheory §1.2 | yes, main | yes | re-read at this stage: six operations, Verdier duality, RΓ_c, external products |
| 11.3 | MixedHodgeModulesAndIrregularHodgeTheory §1.7 | supplier addition in this package (`additions/flat-pullback-borel-moore.md`) | yes | written at this stage |
| 11.3 | AlgebraicTopology Layer 6 | yes, main | yes, per REV-DESIGN~14 | heading confirmed at this stage; content not re-read |
| §1.6 (MHM addition) | EnhancedDerivedSheaves §§0.1–0.4 | yes, main | yes | derived sheaf categories, replacements, tensor and internal Hom, as MHM §1.2 uses them |
| §1.6 (MHM addition) | EnhancedDerivedSheaves §E1.4 | yes, main | yes | tensor, internal Hom, pullback and pushforward on the enhanced category |
| §1.6 (MHM addition) | ComplexComparisonPartII §C-1.1 | yes, main | yes | "Separated `X` has Hausdorff `X^an`"; analytification of locally finite-type schemes |
| §1.7 (MHM addition) | ComplexComparisonPartII §C-1.1 | yes, main | yes | smooth morphisms analytify locally to a projection from (analytic open) × (open polydisc), also over singular bases |
| §1.7 (MHM addition) | ComplexComparisonPartII §C-1.2 | yes, main | yes | `completedAnalyticStalkComparison`: isomorphism on completions and flatness of O_(X,x) → O_(X^an,x) |
| §5.4 (EHT addition) | ComplexComparisonPartII §C-1.1 | yes, main | yes | fibre-product, smooth-chart and Hausdorff comparisons |
| §5.4 (EHT addition) | Orbifolds §4.3, item 3 | yes, main | partly | stated for a numerable surjective submersion; the unit uses only its construction from local sections, a subordinate partition of unity and the barycentric contraction, and spells that construction out |
| §5.4 (EHT addition) | Orbifolds §4.9 (generic block) | yes, main | yes | the lemma on proper simplicial spaces, the fat–thin comparison, and the realization of a diagonal as the iterated realization |
| §5.4 (EHT addition) | CharacteristicClasses C1.2b | yes, main | yes | the counit of the realization of Sing X to X is a weak equivalence, for every space |
| §5.4 (EHT addition) | GeneralizedCohomology §G2.1 | yes, main | yes | Kan–Quillen model structure on SSet (weak equivalences of simplicial sets) |

The additions also cite sections of their own supplier (for instance SchemeAndStackFoundations §§1.18–1.23 and §§5.1–5.5, MixedHodgeModulesAndIrregularHodgeTheory §§1.1–1.4, EtaleHomotopyTypes §5.2). I read each of these on main. They also name two supplier Lean names: `normalCone_eq_normalBundle` (SchemeAndStackFoundations §5.5) and `complexSchemeAnalytification` (ComplexComparisonPartII §C-1.1).

## Adversarial pass

Every row has at least one computed value.

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| `sSections`, `sSections_map_eq_span_idempotents` | A = K[x], I = (x²) | A/I² = K[x]/(x⁴); d(a + bx + cx² + ex³) ≡ (b + 2cx)dx modulo x²·dx, so `sSections` = K ⊕ K·x³; its image in A/√I = K is K, spanned by the idempotent 1 | holds | none |
| same | A = K[x], I = (x² − x), two reduced points | e = 3x² − 2x³: 1 − e = (1 − x)²(1 + 2x), so e − e² = x²(3 − 2x)(1 − x)²(1 + 2x) ∈ I² = (x²(x − 1)²); de = (6x − 6x²)dx = −6(x² − x)dx ∈ I·Ω; the image of e in A/√I ≅ K × K is (0, 1), and with 1 − e the image is K², the span of the idempotents | holds | none |
| `CharZero K` | K of characteristic p > 2, A = K[x], I = 0 | d(x^p) = p·x^(p−1)dx = 0, so x^p ∈ `sSections`, but x^p is not in the span K of the idempotents of K[x] | hypothesis needed | a Check of 2.1 (design) |
| `IsAlgClosed K` | K = ℝ, A = ℂ = ℝ[x]/(x² + 1), I = 0 | d(x² + 1) = 2x·dx with 2x a unit, so Ω_(ℂ/ℝ) = 0 and `sSections` = ℂ; the idempotents of ℂ are 0 and 1, spanning ℝ ≠ ℂ | hypothesis needed | new Check in 2.1; docstring |
| overview headline on S_X against 2.1 | hypotheses side by side | both: K algebraically closed of characteristic 0, X locally of finite type, or a complex analytic space; failure in characteristic p via x^p on 𝔸¹ | consistent | overview rewritten |
| SASF §1.33 good moduli | [𝔸¹/𝔾_m] (weight one); [ℙ¹/𝔾_m]; B(ℤ/p) and Bμ_p over 𝔽_p | k[x]^(𝔾_m) = k, two points identified; Γ(O) = k on [ℙ¹/𝔾_m], with 0 and ∞ closed and both in the closure of the open orbit, so the closure relation is not transitive; for ℤ/p the invariants of the regular representation are spanned by the norm Σg, whose augmentation is p = 0, so invariants are not exact (not cohomologically affine), while μ_p is diagonalizable | as stated | Checks in the unit |
| SASF §5.14 Segre classes | Spec κ[t]/(t²) ⊂ 𝔸¹; origin of the node V(xy); a smooth point | s = [Z] = 2[pt] (length 2; c₁(N) ∩ [Z] ∈ CH₋₁ = 0); gr = κ[x, y]/(xy), ℙ(C ⊕ 1) two lines with deg O(1) = 1, only i = 1 contributes, s = 2[pt], and a regular immersion of a point would give [P], so the node origin is not regular; smooth point s = [P] | as stated; matches the Euler obstruction values of 0.2 (node 2) | Checks in the unit |
| MHM §1.6 analytic constructibility | point; skyscrapers at 1 − 1/n on Δ; Rj_* from Δ ∖ {0} and from Δ minus {0} ∪ {1/n}; f = z² | D^b_c(pt) = finite-dimensional complexes; the points 1 − 1/n accumulate only at 1 ∉ Δ, so the stratification is locally finite, but the sum is not analytic-algebraic; stalk of Rj_*Λ at 0 is Λ ⊕ Λ[−1]; with infinitely many punctures H¹ at 0 is infinite-dimensional; Milnor fibre two points, pφ = Λ²/Λ ≅ Λ with the swap acting by −1 | as stated | Checks in the unit (earlier wrong examples replaced) |
| MHM §1.7 flat pullback | A¹ → pt; z ↦ z² on A¹; A¹ × Y → Y; G_m → A¹ with d = 1 | p^*1 = [A¹], dual of H²_c(A¹) = ℚ; f_*f^*[A¹] = 2[A¹] from the trace, the fibre over 0 having one point; Rp_*p^* = id, so p^* is an isomorphism; fibres of j have dimension 0 < d = 1, R²j_! = 0, so the d = 1 recipe gives 0 | holds; d must be in the datum | Checks in the unit; statement uses fibres of dimension at most d |
| EHT §5.4 Betti descent | U = V × 𝔸¹ over the node; 𝔸¹ over Spec ℂ[ε]/(ε²); doubled-origin U over a point; doubled-origin V | Čech degree n is V × ℂ^(n+1), the augmentation lands on two lines meeting in a point, contractible; ℂ^(n+1) over a point; a ℂ-point of U gives an extra degeneracy, so the realization is contractible; V^an not Hausdorff, not covered | holds; separatedness needed of V only | Checks in the unit; V separated, of finite type |
| 10.2 Check, C01 | f = x^k at 0 | S_(x^k,0) = [μ_k]; Milnor fibre k points, χ = k | value right; theorem number corrected | C01 |

## Elaboration

I ran `lake env lean` on `packages/DonaldsonThomasTheoryDictionary/Suggested.lean` from the content checkout, after the last change to the file. Output, verbatim and complete:

    Suggested.lean:66:8: warning: declaration uses `sorry`

That is exactly **1** `sorry` warning and no other message (exit code 0).

The file:

- first line `module`, then two Mathlib imports (`Mathlib.FieldTheory.IsAlgClosed.Basic`, `Mathlib.RingTheory.Kaehler.Basic`);
- a module docstring "Donaldson–Thomas theory, a dictionary: target signatures", which says the README is the roadmap and lists the stated headline and the not-statable ones with what each lacks;
- `namespace TauCetiRoadmap.DonaldsonThomasTheoryDictionary`;
- one definition with a real body (`sSections`, the classes f + I² with df ∈ I·Ω[A⁄K]) and one theorem (`sSections_map_eq_span_idempotents`), each with a docstring;
- no `set_option`, no `lemma`, no sorry'd data, no padding.

`#check @` was run for every declaration, after the last change. A scratch copy of the file, run under `pp.funBinderTypes`, ended inside the namespace with `#check @sSections` and `#check @sSections_map_eq_span_idempotents`. Besides the same single `sorry` warning, it printed:
- `sSections : (K : Type u_1) → {A : Type u_2} → [Field K] → [CommRing A] → [Algebra K A] → (I : Ideal A) → Submodule K (A ⧸ I ^ 2)`;
- `sSections_map_eq_span_idempotents : ∀ (K : Type u_1) {A : Type u_2} [Field K] [IsAlgClosed K] [CharZero K] [CommRing A] [Algebra K A] [Algebra.FiniteType K A] (I : Ideal A), Submodule.map (Ideal.Quotient.factorₐ K ⋯).toLinearMap (sSections K I) = Submodule.span K {e : A ⧸ I.radical | IsIdempotentElem e}` (instance-binder names dropped here).

These are the binders the README states, and nothing was auto-bound.
- The reduction map is `Ideal.Quotient.factorₐ K` along I² ≤ I ≤ √I, as the README says.

The library names in the docstring (`AlgebraicGeometry.Scheme.Hom.normalCone`, `AlgebraicGeometry.Scheme.constructibleSheaf`, `TauCeti.FormalVertexAxioms`) were confirmed by reading their declarations in the Tau Ceti source at the pin, not by `#check`: their modules have no oleans in the content checkout, and I did not build them.

## Checks run

Dependency check (the brief's command, after the last README edit):

    depcheck: 36 roadmaps, 143 edges, 0 problem(s)

There is no UPWARD and no CYCLE line. REV-DESIGN~14 reported "37 roadmaps, 154 edges" from its own index, before the merge order placed this roadmap. DonaldsonThomasTheoryDictionary is at `merge-order/ORDER.txt` line 383.

Full gate on a scratch copy (`README.md`, `Suggested.lean`, `metadata.toml`), after the last edit:

    gate DonaldsonThomasTheoryDictionary: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 metadata=0 stray-files=0 git=1 source-material=0 FAIL

`git=1` is the only failure, because the scratch copy is not a git repository.

Other checks:

- **Additions check.** `additions.package_problems`, run with the worker's Python after the last edit: `0` problems.
- **Section count.** 39 `### n.m` headings in the README, as in the design and the plan.
- **Library names.** A script read every backticked identifier in the README and the additions and looked for its declaration in Mathlib, Tau Ceti or `Suggested.lean`. Every one was found, except:
  - three that are notation, not names (D_X, O_X, Tr_f);
  - the two supplier names above.
- **Own names.** The only backticked names of this roadmap's own are `sSections` and `sSections_map_eq_span_idempotents`, both declared in `Suggested.lean`.

## Sources

- **New source VER76.** Jean-Louis Verdier, *Classe d'homologie associée à un cycle*, Astérisque 36–37 (1976), 101–151.
  - Fetched from Numdam (open repository), certified; printed page = PDF page + 99.
  - Locator "Théorème 3.1.3"; `cited_for` "Exact supplier contracts".
  - I read Théorème 3.1.3 and (3.1.4) (pp. 129–130) and §3.2 with (3.2.1)–(3.2.2) and GYS 0–5 (pp. 130–132) against MHM §1.7.
  - It is added to the README's References.
- **BBDJS15.** `cited_for` adds "Exact supplier contracts", for §2.6, p. 17, which I read: the analytic setting of the sheaf theory.
- **ALP13.** Read at §2 (p. 2353), Theorem 4.16 (pp. 2367–2368), Theorem 6.6 (p. 2375) and Remark 4.2 (p. 2362). No manifest change: its `cited_for` already includes "Exact supplier contracts".
- **DL01.** Theorem 3.5.5 (p. 13) read for C01. No manifest change.
- No `needs-references.toml` was written. The manifest has 40 entries.

## Untrusted text

None of the texts I read addressed an instruction to the worker:

- the roadmap READMEs and `Suggested.lean` files of the suppliers on main and at the open heads;
- the design reviews;
- the source extractions (VER76, ALP13, BBDJS15, DL01 among them);
- the library sources.
