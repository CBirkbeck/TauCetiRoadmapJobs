# Triage report: TARGET-HorizontalLengthAndPrimeStencilsPartII (board issue #45775)

**Verdict: `part-ii`** on HorizontalLengthAndPrimeStencils. Name `HorizontalLengthAndPrimeStencilsPartII`.
The brief is `packages/HorizontalLengthAndPrimeStencilsPartII/target.md`.

## 1. What was read

- The whole filed text, `packages/HorizontalLengthAndPrimeStencilsPartII/filed.md`: §1(a)–(h),
  §2(a)–(m) and §3(a)–(h), with the Notation, the status words, Needs, Relations, "why", sources and
  licence.
- The filed text of Part I, board issue #45774, read with `gh issue view` (read-only). It is
  claimed, with no file on the board.
  - Part I's §§1–3 end with volume totals, the cell criterion and stability under vertical scalars.
  - Part I names Part II only in its Scope. None of its Needs lines cites Part II.
  - Part I defines d(p) = t_(L_p)·ν_(H_p)·log p and radial sub-slots. Part II's hitDim for a
    general pairing is new to Part II.
  - Part I also cites "RankAndOrderOfVanishing §5" for P.
- Board issue bodies (read-only) of 94 open targets in the brief's list, saved in scratch and grepped.
  - Grep terms: "HorizontalLengthAndPrimeStencils", the abbreviation "HPS II" (defined in the
    Conventions of the sibling issues as "HPS I, II"), "lens crossing", "vertical lens", "bar model",
    "radial model", "RC/Lens" and "Lens/".

## 2. Consolidation and duplication searches

**Open targets and designs (step 0).**
- Ten issues cite Part II: #45915, #46008, #46087, #46177, #46375, #46420, #46490, #47513, #47576,
  and Part I. Each cites filed `§N(x)` items and none restates them.
  - GaugeChangeByExchangePartII (#47576) is titled "the vertical lens of a slot at a prime, lengths
    of images of stable subobjects". Its §3 applies HPS II §2(h)(5) to paint(s, p, canon) (its
    standing hypotheses cite HPS II §2(g), (l)) and adds the quotient Y/K_i. That is a consumer,
    not a second owner.
  - SpecializationToCommonQuotientsPartIII (#46087) is titled "the nodes of a good slot as a lens
    crossing, the readings of subspaces at the nodes against horizontal length". It cites HPS II
    §§1(a), 2(h)(3), 2(k)–(m), 3(b), 3(f)(1)–(2), 3(g)(1)–(3), 3(h), and adds its own §1(b), where
    the hits of a good slot form a stencil. Also a consumer.
  - StabilityCriterionForTranslationsPartII (#47628): digit chambers, X/Im_c, maps from hot slot
    objects and lenses. A different quotient, with no reading totals and no fee.
  - SimultaneousVerticalRestriction (#46177) uses the lens maps of HPS II §3(b). A consumer.
- The board packages were searched (`packages/*/` READMEs, designs and target files) for the same
  terms.
  - The only hits are RestrictionToSynchronizedIntervalsPartIII 1.7, which owns the slope sandwich
    (library Lens/LocalNat.lean) that the filing cites, and unrelated AlgebraicTopology bar models.
  - RestrictionToSynchronizedIntervalsPartVI 2.15 (lens strata, the angle, the lens binding glaze)
    was read in full. It concerns ker lo against cuts K_s(U), not readings or fees.
- Result: no merge.

**Roadmaps on main and open pull requests** (`roadmaps grep`, case-insensitive).
- "lens crossing", "vertical lens", "vertical-lens", "Lens/VL", "RankCircuits/Lens",
  "HighRead|LowRead", "VLModel|VLShape|VLFee": no match on main or in any open roadmap pull request.
- "bar model": only bar constructions in AlgebraicTopology, CharacteristicClasses, StableHomotopyKTheory
  and SolidAnalyticRings.
- "radial model": quantum and physics radial models.
- "horizontal length": Newton polygons and convex sequences (ComputationalNumberTheory,
  QDifferenceIsomonodromy, Varifolds, …).
- None of these is this object, so the verdict is not `duplicate`.
- The name `HorizontalLengthAndPrimeStencils` (fixed grep) has no match anywhere. No board package
  or branch other than this job's uses it.

**Pinned libraries.**
- Tau Ceti has no hyperfinite length category, rolling action, free bar or station. Its
  "horizontal length" hits are Newton polygons and convex slope data.
- Mathlib has `Hyperreal` only.
- `LinearMap.equivProdOfSurjectiveOfIsCompl` exists at Mathlib/LinearAlgebra/Projection.lean (def
  at line 489 of the pinned file). It is the classical form the filing names for §2(k) (brief C7).

## 3. Suppliers: state and ids

- Merge order: `merge-order/ORDER.txt` in this checkout and on board `origin/main`.
  - HyperfiniteLengthCategoriesPartII 528 and PartIII 531 are accepted board designs with no pull
    request.
  - RestrictionSpacesOfStations 625, PartII 636; RestrictionToSynchronizedIntervals 644, PartIII
    658, PartVI 661; RankAndOrderOfVanishing 61.
  - InternalWeakCurves, its PartII and SlotBundlesOfStations are absent. They are blocked board
    designs with only a triage.
- The ids were checked at the open heads with `roadmaps show <Name> | grep '^### L.k '`:
  - RestrictionSpacesOfStations #9131: 1.6, 1.7, 2.8, 2.9, 3.11, 3.12 present. 1.7(c) Settings: the
    primes are light at u, with log p moderate at u, and light at r and G. This confirms the claim
    of filed §1(a) that a crossing is light at u and at G (brief C5).
  - RestrictionSpacesOfStationsPartII #9230: 1.1, 1.2, 1.6, 2.7, 3.9, 3.11, 3.15, 3.16 present.
    - 1.1(c): live slots, sub-slots of live slots are live, slots with Mod_u are live.
    - 1.2: Cheap = price moderate at d; powMat price ≤ |fare|; step(p, x).
    - 3.15: LensPage (1)–(12), with (3) dim Lens = unit·res(s.t·ν_t·log p) and (6)–(9) the
      kernel bounds the filing uses.
    - 3.16(a)–(b): factories with unit = 1.
  - RestrictionToSynchronizedIntervals #9486: 4.11, 4.12 present.
  - RestrictionToSynchronizedIntervalsPartIII #9483: 1.7 present.
  - RestrictionToSynchronizedIntervalsPartVI #9546: 1.10, 2.12 present.
    - 1.10(c): powY commutes with radY, powY(0) = id, powY(e + e′) = powY(e)∘powY(e′).
    - 2.12(b): tiling and saturation.
  - HyperfiniteLengthCategoriesPartII design: Layer 0 0.3–0.13, then 1.1, 1.2, 1.4, 2.5–2.7, 3.8,
    3.9, 4.10–4.13, 5.14.
    - Slim is 4.10(c), laws 4.10(d), approximation 4.11(d), light 4.12(a), residue sums 4.12(b),
      ε_G 3.8(a), the mesh 3.9(b) and transfer 0.5.
    - So filed HLC II §N = L.N.
  - HyperfiniteLengthCategoriesPartIII design:
    - 2.8 leakage of zones, with (b) the join and meet identities;
    - 3.9(c) dimension, the modular law and D of subobjects;
    - 3.12 maps, images and kernels; 3.14 leakage of subobjects.
    - So filed HLC III §N = L.N.
  - InternalWeakCurves brief C1: the minor id is the filed number (1.1–1.5, 2.6–2.11, 3.12–3.18,
    4.19–4.21). InternalWeakCurvesPartII brief C1: the same, with a fallback to contiguous 2.1–2.6
    for Layer 2.
  - SlotBundlesOfStations brief C1: the minor id is the filed number.
    - §13(e) is ev specialising to ey.
    - §14(b) is the specialisation of br and ver; (c)–(d) are home and paint.
    - §15(e)–(f) are the tax and the critical slot. §18 is transfer, §22(c) slot shift, §23(b)–(d)
      the radial slices and LensOn.
- **Direction.** The library file Square/STA/Halves.lean imports Square/STA/Transfer.lean
  (SlotBundlesOfStations §18), so the halves of filed §2(k) sit downstream of SlotBundlesOfStations,
  as the supply direction requires. SlotBundlesOfStations restates 19 files of Square/STA, but not
  Halves, Fork or Radial, which the filing restates. There is no double ownership.
- **RankAndOrderOfVanishing.**
  - It has one open head, #7620 (`roadmaps grep --fixed --readme-only '# Roadmap: rank and order of
    vanishing'`).
  - P(σ) is its 4.1. The README says "Lean: UniformPrimeCount is P(σ)", from the library's
    Analytic/PNT.lean. 4.1(c) states P(1/2) through GeneralizedRiemannHypothesisFromWindowBounds 5.2,
    which is on main and gives RiemannHypothesis as a theorem of the formal proof it cites.
  - The filed "§5" (in Part I and Part II) is stale (brief C4).
- **Stencil and P.**
  - In the library, Lens/Stencil.lean (Stencil) has the fields pnt : PNT.Effective, small, hit and
    few (OAI26lib extraction lines 133–137).
  - Lens/LensCross.lean (LensCross) extends it with low, high, has and reads (extraction lines
    69–74).
  - So P enters only through the crossing, as the filing says.
- **Additions.** The filing asks for none. The laws it says it borrows were each found at the cited
  places (brief, Suppliers).
- **`roadmaps resolve` on target.md.** It lists one lead, "InternalWeakCurvesPartII §12: no roadmap
  … on main or in an open pull request". This is expected: that supplier is a triage-only board
  design (brief R3).

## 4. Consumers and numbering

These are the citations of Part II found in the issue bodies, listed per issue in the brief:
- §1(a), (a)(1), (a)(2), (a)(4);
- §1(b)(2), §1(e), (e)(3), (e)(4), §1(f);
- §2(a), (a)(3), (a)(4), §2(b), (b)(3), §2(g), (g)(2), (g)(5);
- §2(h), (h)(3), (h)(5), §2(k), §2(l), §2(m);
- §3(a), §3(b), §3(e), §3(f)(1), (f)(2), §3(g)(1)–(3), §3(h).

Every one exists in the filed text. So the filed lettering must survive. The brief's C1 maps
§N(x) ↦ N.m, as NoPatchRuleByDiagonalizationPartIV did.

## 5. Sources and locator checks

- **M1 (OAI26BSD).** The cached text of paper.pdf at openai/math 25d68c0 (sha256 3f159abc…) was
  used. Printed page = page position; the running heads were read at each location.
  - Definition 4.8, p. 121 (OAI26BSD line 5977).
  - Definitions 4.12 and 4.13, p. 122 (lines 6035, 6041). The bridge depth is h* = (t − w)·log p/(Pb).
  - Theorem 4.14, p. 123 (line 6062): local comparison (L) at line 6066; for stable Q,
    ℓ(VL_d Q) = d·log q·ℓ_h(Q) at lines 6072–6075; the high lens of thickness w + t/P at lines
    6086–6090.
  - §5.1.1, p. 300 (line 14870). Lemma 5.3 at line 14888, with the proof starting at line 14898 and
    going on to p. 301.
  - §7.1.1, p. 417 (line 20796). Definition 7.3, p. 418 (line 20804). Proposition 7.7, p. 421
    (line 20953), item (2) at lines 20964–20968: "the node map measures horizontal length".
  - The filed bracketed numbers (5733, …) come from the filer's own extraction and are not used.
- **Library (OAI26lib), commit 25d68c0**, read without the manifest, then keyed by
  Lens/VLFee.lean. An extraction line is the file line + 4. Each check below found the declaration
  at the filed file line, and the files contain no sorry:
  - Lens/VLFee.lean: :26 fee_prefix, :38 fee, :50 fee_sharp, :59 fee_stable (statement
    leak(R U, range f i) =ₐ[g] res fare·hl, under gd, Mod s, Mod θ, Mod fare, Mod dim U and
    StableFor).
  - Lens/Reading.lean: :79 and :130 total.
  - Lens/LensCross.lean: :15 HitReads, :65 LensCross, :95 dim_mod.
  - Lens/Total.lean: :54 sum_error, :101 AsMass, :241 sum_total.
  - Square/STA/Halves.lean: :17 Halves, :53 log_part (private), :97 Halves.self_bound.
  - Rectangle/RadSize.lean: :11 rad_sized.
  - Lens/BarModel.lean: :17 BarModel. It is stated for arbitrary C, H : HX G with [H.Rolls], which
    is why the brief does not add a generality statement for §2(a)–(f).
  - Lens/SlotReading.lean returned HTTP 503 twice. It was not read and is not relied on beyond the
    filing's statement.
- **Manifest.** `sources.toml` records OAI26BSD and OAI26lib, with the family's keys and version
  notes. `sources check` reports 0 problems. No text is missing, so there is no
  `needs-references.toml`.

## 6. Why the verdict, and the general statement

- **Part II, not design.**
  - The filing is Part II of a two-part roadmap whose Part I is filed.
  - It continues Part I in the same direction, from stencils, masses and horizontal length to lens
    crossings, fees and readings at a station.
  - It cites Part I in every section and owns nothing that another roadmap or target plans.
- **G1.** The arithmetic of a pairing in filed §1(f) and at the head of §3 uses only
  a_t = p^k·a_s, b_t = p^k·b_s, ν = t(b − a)/(ab), log x ≤ x − 1 and b ≤ 2a. I checked each identity
  and inequality by hand:
  - K_lo·ν_s = t_s·ν_t·λ = hitDim;
  - a_s·depth = K_lo(1 + t_s/t_t) and b_s·depth′ = K_lo(1 − t_s/t_t);
  - depth·μ_s/hitDim = (1 + t_s/t_t)·ℓ·b_t/(b_t − a_t) ≤ (1 + t_s/t_t)·b_t/a_t;
  - (cost + θ)/a_H ≤ 2(t_t + t_s)λ/a_H ≤ 4·depth, using a_t ≤ b_t ≤ b_H ≤ 2a_H.

  So the statement holds for any real P ≥ 1 and any λ > 0. It is a final target beside the filed
  pairing form, and the one thing statable at the pins (brief R1).
- **No other generality.** The abstract models (§2(a)–(f)) are already stated for arbitrary length
  categories with a rolling action. The fee asks stability only in (5), as M1's (L) does. The
  reading totals (§3(f)) are already abstract over readings, with §3(g) the station instance.

## 7. Suspicious text

None. The filed text and the issue bodies hold no instruction addressed to the agent.
