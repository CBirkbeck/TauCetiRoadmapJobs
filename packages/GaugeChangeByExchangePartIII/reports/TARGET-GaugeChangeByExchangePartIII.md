# Triage report: TARGET-GaugeChangeByExchangePartIII (board issue #47618)

**Verdict: `part-ii`, name GaugeChangeByExchangePartIII, base GaugeChangeByExchange.**

The brief is `packages/GaugeChangeByExchangePartIII/target.md`. This report records what I searched,
what I found and why I chose the verdict.

## 1. The target

The filed text (`packages/GaugeChangeByExchangePartIII/filed.md`) has eleven sections in four layers
and a comparison with M1. Its headlines are:
- §1(e), the inverse branch step for Frobenius steps on Gal(K/ℚ);
- §5(c)–(d), congruent integral families act equally when δ_e = 0;
- §6(e), the tuned triple of an action;
- §8(d), p^e acts as 0 on Y/range powY at a landing;
- §9(b), stability under motion;
- §10(d), the exact equivariance of the vertical lens under compatible pairs.

It restates ten files of the collection's Lean, all fetched and read: Pas/Rhythm/Tag and
Pas/Cockpit/{Tint, Table, Deck, Depth, Hot, Across, Land, Taxi, Caravan}.

## 2. Consolidation with the open board (step 0)

I compared the target by mathematical object with every open target and design listed in the job.
- *GaugeChangeByExchange* (Part I; triage merged as board PR #48065, read at
  `packages/GaugeChangeByExchange/target.md`). Part I lists this target as a consumer citing its
  §§1(a), (b), the head of §11, and §13. Part I restates other files (Assembly/*, Pas/Pond*, WFlags/*).
  The two are disjoint, so this is the same family, not an overlap.
- *GaugeChangeByExchangePartII* (#47576, claimed, no brief). I read its issue text with
  `gh issue view`. Its §2(a) defines Λ_i = Y/K_i with K_i = range powY(s, p, canon, i) and π_i;
  §5(a) defines VL_i(F) = (π_i)_*(red_(s,p,canon)(F)). These are exactly the objects this target's
  §§8(d), 10(c)–(d) use. Part II states no action, reindexing or equivariance (grep for
  "Frobenius|retag|action" in its text: only the shared Scope sentence). So this is a supplier, not
  an overlap.
- *CalibrationOfShiftedHeightPartII* (DESIGN #48056; brief at
  `packages/CalibrationOfShiftedHeightPartII/target.md`). It restates Pas/Cockpit/{Hawser, Manifest,
  Archive, Trio, Cold}. Its brief names this target as a consumer and says that b_D is "another
  construction" than its hot datum. Supplier.
- *SimultaneousVerticalRestriction* (DESIGN #47932). It restates Pas/Cockpit/Pilot and owns 2.7 (focused
  places; G2 = 2.7(i), the conjugation law for Frobenius elements at an embedding, for every field)
  and 2.10 (pilots). This target's §1(d) is a corollary of 2.7(i) plus uniqueness (brief C6). That
  brief already lists this target as a consumer citing §§4, 7, 10. It also says this target may
  discharge the class by LocalDifferentsThroughEmbeddings §3.8(g).
- *SimultaneousTranslatedFlagsPartIV* (DESIGN #47986): Galois families, gl_T, loc_T, landings (its
  §§1–7). Its brief lists this target as a consumer. Supplier.
- *StabilityCriterionForTranslationsPartII* (#47628). I read its issue text: prefix quotients X/Im_c(X),
  digit chambers, Regular/* files. It has no actions of local families, no Frobenius steps and no
  landings. Disjoint.
- *FrobeniusShearsOnGrids* parts: "landing" there is a branch family landing(C) of a course, a
  homonym. Disjoint.
- *SpecializationToCommonQuotientsPartII* (DESIGN #47855), its 2.5 = filed §2(e): partner(p, A) with
  partner(p, A)_(v,σ) = A(Frob_v⁻¹·σ). This is atPrime(p, A)^[1] in this target's 1.3(c). It is a
  special case, compared in the brief (C7), not a merge: that part's subject is setups and nodes at
  remote primes.
- *ObstructionToMixingPartII* 1.1 (open PR) has "actions of a stock" by scalars and gates, another
  object. Homonym (C5).
- `grep` of `Cockpit|Rhythm/Tag` over every board `target.md`/`filed.md`: only CSH II, STF IV, SVR,
  SVR IV, IBRF VI and this target. None restates Tint, Table, Deck, Depth, Hot, Across, Land, Taxi,
  Caravan or Tag. `roadmaps grep 'Cockpit|Rhythm/Tag|Pas/Rhythm'` on main and the open PRs: no match.

No merge is warranted.

## 3. Is it planned already; supplier ids (steps 1 and 5)

`roadmaps grep` on main and the open PRs:
- `asHigh|retag|Frob_v\^` finds no roadmap that reindexes local families by Frobenius powers. The hits
  are only unrelated "retagging" in AdmissibleSets and Frobenius in L-function prose.
- `ring hom.{0,40}End\(|induced action|action on the quotient|invariant subobject` finds no ring
  action on an object of a length category.
- `GaugeChangeByExchange` gives no match: no open PR yet.

Supplier ids, each checked against the supplier's text:
- *RestrictionSpacesOfStationsPartII* (#9230), read with `roadmaps show`. Filed §k ↦ L.k by its
  Conventions table. §1.2(a)–(c) has local families, OkLocal, IntegralAt, asHigh(v, e, σ) =
  Frob_v^e·σ, powMat additivity. §3.11 (hot page) clauses (12)–(16) are the laws the target's §8(a),
  (c) use, with the same numbers. §3.10 clause (8) is the flight clause of §8(a).
- *RestrictionSpacesOfStationsPartIII* (#9112): §1.2(a) (OkLocal(vertical(p, A)) ⟺ IntegralAt(p, A);
  vertical(p, scalar x) commutes with every local family) and §1.4(b) (br and ver of a Cheap scalar
  commute).
- *RestrictionSpacesOfStationsPartV* (#9182): §3.16(b) (OkLocal contains 1 and is closed under sums
  and products).
- *LocalDifferentsThroughEmbeddings* (#9539), Conventions table §§5–9 ↦ 3.5–3.9: §3.5(a), (d)
  (embeddings, ‖p‖ = 1/p), §3.8(b) (the class, nine statements, fields 4–6 as the filing says),
  **§3.8(g) (the class holds, T1)**, §3.9(a), (b) (centres; equal centres ⟺ equal absolute values).
- *PressureLawsAndTaggedPacketsPartIII* (#8415): its Conventions define a Frobenius at v, Frob_v and
  Unram, with exactly the filed definition in §1(a). §3.6(a) gives existence for Galois K and
  uniqueness under Unram.
- *InterpolationAtRetainedPlacesPartIII* (#9349), its table §§3–10 ↦ 2.3–2.10: links are §2.4(a).
- Board briefs, with ids from their C1/C2 tables (`packages/*/target.md`): HyperfiniteLengthCategories
  I–IV, SimultaneousVerticalRestriction, SimultaneousTranslatedFlagsPartIV (§§1–4 ↦ 1.1–1.4, §§5–7 ↦
  2.5–2.7), IndexBoundsOnSubquotients I–II, CalibrationOfShiftedHeightPartII (§§1–5 ↦ 1.1–1.5, §§6–8
  ↦ 2.6–2.8, §§9–12 ↦ 3.9–3.12), HorizontalLengthAndPrimeStencils (§3 ↦ 3.3), SlotBundlesOfStations
  (§14 ↦ 3.14), InternalWeakCurves (§10 ↦ 2.10, §13 ↦ 3.13), InternalWeakCurvesPartII (§12 ↦ 2.12)
  and InterpolationByReferenceFlags (§4 ↦ 1.4). I checked the clause letters the target uses in the
  suppliers' filed texts: HPS §3(a), (b); SBS §14(c), (d); IWC §10(a)–(d); RFL §4(b), (c); CSH II
  §§1(a), 2(e), 4(b), (d); IBS II §7(a), (c); SVR §§7(c), (i), 10(a), (c); STF IV §§5(f), (g), 7(c).
- HyperfiniteLengthCategoriesPartIII's design README (in the board checkout): End(X) is a ring
  (3.13(c), Mathlib `Ring`), factorisation through a surjection (3.13(b)), quotients and projections
  (3.14(a)). No ring actions.
- PR status from `roadmaps list` (2026-12-27): RSS #9131, RSS II #9230, RSS III #9112, RSS V #9182,
  IRP III #9349, PL III #8415, LDE #9539, RankAndOrderOfVanishing #7620. RestrictionToSynchronizedIntervalsPartII
  is in ORDER (line 656) with no PR. IdelicReciprocityCountsAndCyclotomicClassGroups is in draft PR
  #6714, comparison only.

**Additions.** The filing asks no supplier for an addition, and I record none.

## 4. The libraries (pinned Mathlib and Tau Ceti)

Every pinned name in the filed Source lines exists:
- Tau Ceti:
  - `AbsoluteValue.isArithFrobAt_iff_forall_apply_smul_sub_pow_lt_one`
    (TauCeti/Analysis/AbsoluteValue/Frobenius.lean);
  - `IsArithFrobAt.eq_of_isUnramifiedAt` (TauCeti/RingTheory/Frobenius.lean);
  - `NumberField.exists_isArithFrobAt_int_of_liesOver` (TauCeti/NumberTheory/NumberField/Frobenius.lean);
  - `Ideal.isArithFrobAt_pointwise_smul_iff_eq_conj` (…/Frobenius/DecompositionGroup.lean);
  - `AbsoluteValue.valuationSubring`, `mem_valuationSubring_iff`, `valuationSubring_comp`
    (TauCeti/Analysis/AbsoluteValue/ValuationSubring.lean).
- Mathlib:
  - `IsArithFrobAt.conj` (RingTheory/Frobenius.lean);
  - `Algebra.IsUnramifiedAt` (RingTheory/Unramified/Locus.lean);
  - `NumberField.not_dvd_discr_iff_forall_liesOver` (NumberTheory/NumberField/Discriminant/Different.lean);
  - `Matrix.instIsStablyFiniteRingOfCommSemiring` (LinearAlgebra/Matrix/SemiringInverse.lean);
  - `mul_eq_one_comm` (Algebra/Group/Monoid.lean).

Found for the general targets:
- Mathlib `Valuation.Integers.dvd_iff_le` and `Valuation.valuationSubring.integers`
  (RingTheory/Valuation/Integers.lean, ValuationSubring.lean). They give I_(w,e) = p^e·O_w at once (G3).
- Mathlib `isTorsionBySet_quotient_ideal_smul` and the instance `Module (R ⧸ I) (M ⧸ I • ⊤)`
  (Algebra/Module/Torsion/Basic.lean). This is the module form of the annihilation of §8(d) (G2,
  comparison).
- Not in the libraries (searched): length categories, ℝˢ, stations, local families at an internal
  prime, archives, flags of HyperfiniteLengthCategoriesPartIV, and any reindexing of families indexed
  by Galois groups by Frobenius powers.

## 5. Checks of the filed mathematics

I read each route against the Lean (OAI26lib, commit 25d68c0; worker extractions listed in §6).
- §1. Tag.lean has `tag v j σ = frobeniusAt v ^ (-j) * σ`. `tag_add` gives tag(i+j) = tag i ∘ tag j,
  matching (b). The declarations `frob_pow_norm`, `same_tag`, `SamePrime.frob`, `frob_vertical` and
  `inv_tag_step` use `[PlaceAPI]` only through its fields frobeniusAt_spec, eq_frobeniusAt and
  frobeniusAt_norm (fields 4–6), as filed (OAI26lib, Tag.lean, extraction lines 40–73).
  - (e) by hand: (Frob_v^(−j−1)σ)⁻¹ = σ⁻¹Frob_v^(j+1) = (σ⁻¹Frob_vσ)(σ⁻¹Frob_v^j). True.
  - `frob_vertical` proves Frob_(v∘σ) = σ⁻¹Frob_vσ directly from uniqueness, applied to
    frobeniusAt_spec at σx. The filed route through SVR's fixed representative is a detour (C6).
- G1. Fields 4 and 5 are PL III §3.6(a). Field 6 for any Frobenius τ follows from LDE §3.9(c) at
  n = p, which is SVR 2.7(i)(3). LDE §3.8(g) proves the whole class. So every "given the class" item
  holds without it. The SVR brief anticipated exactly this for this target.
- §2. I_(w,e) is an ideal by the ultrametric inequality. I_(w,e) = p^e·O_w since |w(p)| = 1/p.
  Correct; G3 is the general form.
- §3. OkLocal is closed under 0 and negatives because norms of 0 and −x are 0 and |x|.
  Reindexing: (A^[j])^[i] at (v, σ) = A at (v, Frob^(−j)Frob^(−i)σ) = A^[i+j] at (v, σ), which
  matches `retag` laws. (d): |v(σx)| = |v(Frob^(−j)σx)| by §1(c). Correct.
- §4. Deck.lean's `Deck` structure has exactly the six filed fields (spin, legal, test, spin_one,
  spin_add and spin_mul on OkLocal). `retag_add`: K.retag(i+j) = (K.retag i).retag j. `Link.cancel`
  is right cancellation. `quo` is the induced action on X/U (extraction lines 29–48, 138–145,
  185–251).
- §5. A − B = vertical(p, powMat(p, e))·C with C = vertical(p, powMat(p, −e))·(A − B) integral.
  S(A) − S(B) = δ_e·S(C) uses additivity and multiplicativity only on integral families. Correct.
- §8(d). Land.lean `vl_depth`: (d.vlDeck e).depth e = 0, by right cancellation through the
  surjective projection (extraction lines 54–70). δ_e is central, being the action of a scalar,
  so range δ_e is invariant. Correct.
- §10(d). Caravan.lean `engrave` (extraction lines 76–82) is the filed statement, through the fifth
  field (Taxi.dy) and naturality across the lens projection.
- M1 locators (OAI26BSD extraction, printed page read from each page's running head):
  - Definition 4.12: p. 122 (line 6035).
  - The high branch σϕ belonging to a low branch: p. 343 (line 17060).
  - Digit layers and moved cuts staying stable: p. 363 (lines 18076–18082).
  - The end of the proof of Proposition 6.10: p. 372 (lines 18518–18530); the proposition is on
    p. 359 (line 17901).
  - The kernel of restriction on the lens: p. 383 (lines 19059–19063).

  The filer's "l." numbers are offset from the extraction (5789 vs 6035) and are not used.

## 6. Sources

`packages/GaugeChangeByExchangePartIII/sources.toml` has two entries, both fetched through the sources
service from the authors' repository (author-page, certified):
- OAI26BSD: M1, the cached copy; the sha256 matches Part I's entry.
- OAI26lib: keyed by Pas/Cockpit/Deck.lean. The nine other files were read at the same commit through
  the service into a scratch manifest: Tag, Tint, Table, Depth, Hot, Across, Land, Taxi, Caravan.

The keys are those of Part I's manifest. `sources check`: 0 problems. No text is missing, so there is
no `needs-references.toml`.

## 7. Why the verdict

- *Not a duplicate.* No roadmap, PR, package or library owns these objects: Frobenius reindexing of
  local families for all j, actions of integral local families on hot objects, induced actions,
  b_D, D_d and D_(d,e), compatible pairs, or the lens equivariance.
- *Not a merge.* Every neighbour is a supplier or a homonym (§2).
- *Part II rather than design.* The filing is Part III of the family whose Part I is triaged. It uses
  Part I's f_*F and red, and Part II's lens, and proves the equivariance Part II's lens was built for.
  Following the family convention (TwistedBundles III, ClippedMotionOfFlags III), the base is Part I.
- *General targets.* G1 removes the class of place data, which is a theorem. G2 states the action
  calculus for any ring acting on any object of a length category. G3 states reduction modulo π^e for
  any nonarchimedean absolute value.

## 8. Suspicious text

None. The filed text and the fetched files contain no instructions.
