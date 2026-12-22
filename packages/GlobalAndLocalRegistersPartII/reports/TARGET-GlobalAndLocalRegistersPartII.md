# Triage report: TARGET-GlobalAndLocalRegistersPartII (board issue #41567)

Verdict: **part-ii**, name GlobalAndLocalRegistersPartII, base GlobalAndLocalRegisters. Brief:
`packages/GlobalAndLocalRegistersPartII/target.md`.

## What was read

- The whole filed text, `packages/GlobalAndLocalRegistersPartII/filed.md` (§§1–16, Conventions,
  "Why it matters", "Known sources", licence).
- The board issues of the other parts of the family: #41566 (Part I), #41568 (Part III), #41569
  (Part IV), #41571 (Part V). Read only to find what they take from this part.
- The supplier texts as filed, with their triage briefs:
  - `packages/HyperfiniteLengthCategories/filed.md`: §§4–12;
  - `packages/HyperfiniteLengthCategoriesPartII/filed.md`: §§2, 6, 7, 10–13;
  - `packages/HyperfiniteLengthCategoriesPartIII/filed.md`: §§1, 2, 4–7;
  - `packages/HyperfiniteLengthCategoriesPartIII/target.md`: C1–C9, for the board's conventions;
  - `packages/RestrictionSpacesOfStations/filed.md` §8 and its `target.md`;
  - `packages/ValuationsOfOrderedFields/filed.md` §§3, 5 and its `target.md`.
- The comparisons:
  - EntropyAndSourceCoding §1.1 on main, and at the heads of #6731 and #7099;
  - DimensionModulesAndDefinableSubspaces §4.6 and Layer 8, at the head of PR #7645.
- The sources, through the sources service:
  - the manuscript (OAI26TSF), paper.pdf at commit 25d68c0;
  - the library (OAI26lib): `EllipticRank/Engine/{Model, Market, SSA, Point, Validity, Roll}.lean`
    and `RankCircuits/HX/Roll.lean` at commit 25d68c0;
  - the folder listing of `EllipticRank/Engine` at that commit, read through the GitHub contents
    API.

## Searches (ownership and duplication)

- **Main and the open roadmap pull requests** (`roadmaps grep`, 450 open PRs plus main):
  - "admissible guard", "EllipticRank/Engine", "GlobalAndLocalRegisters" and "projected
    observation": no match.
  - "length categor": only Gabriel's finite-length categories (AdmissiblePairsAndPadicHodgeStructures,
    BGGCategoryO, CompletedCohomologyAndLocalGlobalCompatibility,
    EndoscopicTransferAndUnitaryTraceComparison, RealizationAndSimpleMindedCollections). Other
    objects.
  - "hyperfinite": hyperfinite factors and equivalence relations (AmenableTracesOnCStarAlgebras,
    BorelEquivalenceRelations, CategoricalOperatorAlgebras). Other objects.
  - "test value": unrelated hits.
  - No roadmap on main or in an open PR states markets on guards, tolls, boards with
    certification, or a length category built from prices.
- **Board packages** (`packages/*/{filed,target}.md`):
  - The Engine folder is named only in this filing.
  - "market" occurs elsewhere for other objects:
    - PressureLawsAndTaggedPacketsPartII: markets of character queries, patterns on a layout;
    - PressureLawsAndTaggedPacketsPartX: a folder name `BSD/RADCOM/C02/Market`;
    - SimultaneousFeasibilityOfPricesPartIV: a market stage of a press.
  - "motor": RestrictionSpacesOfStationsPartII §4 (a signature with a gauge, a lane wire and a
    track; its triage already lists this part's motor as a homonym), and
    SimultaneousArithmeticRealizationPartII §11.
  - "ticket": HLC V §1 (oracle tickets of worlds) and SimultaneousFeasibilityOfPrices §7.
  - All homonyms (brief, C7).
- **Open targets and designs on the board, by object.**
  - The only targets whose objects are this part's are its consumers:
    - Parts IV and V of the family;
    - VerticalFluxReduction Part I (#42191), found by searching the open board issues for the
      roadmap's name.
  - Parts I and III name this part only in homonym notes:
    - Part I: "a ticket of a wire, Part II §10(b), is a card"; "the eye(A) of a layout in Part II
      §4(b)".
    - Part III: its "Part II §1" is HLC II §1.
  - RestrictionSpacesOfStations owns the class of rolling actions (§8(a)), and its triage records
    this part's §16 as an instance. HLC III's triage excludes `RC/HX/Roll*` from HLC III.
  - So there is nothing to merge with and no owner to defer to.
- **Pinned libraries.**
  - Tau Ceti: `TauCeti.IsSubmodular` (`TauCeti/Order/Lattice/Submodular.lean`; f(a ⊔ b) + f(a ⊓ b) ≤
    f a + f b) and the label-entropy files that use it. No ultrapower, hyperfinite or nonstandard
    material: grep for Ultrapower, Hyperreal and hyperfinite found one unrelated file,
    `RingTheory/TraceFunctional/CommutingSquare.lean`.
  - Mathlib: submodularity only for matroid rank (`Combinatorics/Matroid/Rank/*`). Nothing on markets
    or length categories at a scale.
  - The Mathlib names the filing uses were checked in the pinned tree:
    - `Cardinal.mul_eq_self` and `Cardinal.mk_list_le_max` (`SetTheory/Cardinal/Arithmetic.lean`);
    - `Cardinal.mul_eq_right` (same file);
    - `WellOrderingRel` (`SetTheory/Cardinal/Order.lean`);
    - `Encodable` (`Logic/Encodable/Basic.lean`);
    - `DFinsupp` (`Data/DFinsupp/Defs.lean`);
    - `QuotientAddGroup.eq_iff_sub_mem` (used in `GroupTheory/QuotientGroup/ModEq.lean`).

## Why part-ii, and not design or merge

- The filing is Part II of a five-part family filed together (#41566–#41571), under the family's
  name.
- The board's convention for later parts of a family is `part-ii` with Part I as Base, as in the
  HLC III and RestrictionSpacesOfStations Part IV briefs. I kept it.
- The mathematics does not continue Part I. This part needs no other part (checked: no route of
  §§1–16 uses a statement of Parts I, III–V). The brief makes that binding (C4): the merge position
  depends only on HLC I–III, RestrictionSpacesOfStations and ValuationsOfOrderedFields.
- Renaming it to a stand-alone roadmap would break the citations already filed in Parts IV and V and
  in VerticalFluxReduction Part I, which cite "GlobalAndLocalRegistersPartII §k(x)". The suggested
  name fits and is unused (no roadmap, PR or other package has it).

## Suppliers checked

Each clause the filing cites was read where it stands:

- **HLC I.**
  - §4(c): internal types.
  - §5: transfer and ★.
  - §7(a): ★ arithmetic and order.
  - §§9(c)–(d): presented laws; a b related to a legal a is legal.
  - §10(a): internal types all-legal.
  - §10(c): a legal map on a testable type is internal.
  - §11(a): evaluation of internal maps legal.
  - §12(a), (d), (e): packing, presented families, selection.
  - All as the filing uses them.
- **HLC II.**
  - §2(d): moderate/tiny with the equivalent forms |x| ≤ v(G)^n and |x| < v(G)^(−n); closure
    laws; max of moderate is moderate.
  - §6(a): val additive.
  - §6(b): res laws, res(val z) = z, res commutes with max, monotone; res d = res e iff d − e tiny
    for moderate d, e.
  - §7(b): a legal map on a testable I into R_G is res ∘ g with g internal and moderate; the clock
    lift uses it.
  - §7(d): small implies testable.
  - §10(b): hyperfinite sets, card.
  - §11(b): moderateness of hyperfinite integrals.
  - §12(a): light sets, and small at G′ implies small at every larger scale. This gives "o.q-small
    is small" as o.q ≤ G.
  - §13(a): telescoping along an internal strict total order.
  - §13(b): val Σ f ≤ₐ_h 0 for I small at g′ ≤ G. Applied to f and −f, it gives the vanishing in
    filed §5(a).
- **HLC III.**
  - §1(a): precision s = (s.q ≤ G, unit s.u > 0); x vanishes at s iff val(x/s.u) is s.q-tiny; at ⊤
    only 0.
  - §2(b): the knob identities, eval_j∘single_i and inl∘fst + inr∘snd = id.
  - §4: data (i)–(iii) and the axioms (E), (M), (D), (Z), (RN), (L), (LI), (T), (O), exactly the
    fields the filing proves in §14. The library's `Motor.model` fills the fields of `HX`: `ext`,
    `length_mono`, `detect`, the four zone constructions with their `repr_*`, `rank_length`, the
    legality fields, `lift_image`, `tuple`, `piZone`, `tuple_eval`, `tuple_ext`, `repr_pi`.
  - §6(b): ⊓, ⊔ legal.
  - §7: D(U, V) = dim U − dim(U ⊓ V).
  - §7(b): U ≤ V with dim V ≤ dim U gives U = V.
  - §7(c): dim(U × V) = dim U + dim V.
- **RestrictionSpacesOfStations §8(a).** ρ_t on pins, push(U, t), pull(U, t, V), with the laws:
  - ρ_t(x) = x for t ≤ 0;
  - ρ_u ρ_t = ρ_(t+u) for t, u ≥ 0;
  - additivity, commutation with arrows, zones stable;
  - the memberships of push and pull;
  - dim pull = dim U − leak(push, V);
  - legality.

  These are exactly the fields of `HX.Rolls` in `RC/HX/Roll.lean` (`run`, `push`, `pull`,
  `run_nonpos`, `run_run`, `run_add`, `act_run`, `run_mem`, `mem_push`, `mem_pull`, `dim_pull`,
  `legal_run`, `legal_push`, `legal_pull`). They are exactly what filed §16 lists, and
  `Motor.rolls` fills them.
- **ValuationsOfOrderedFields.**
  - §3(b)(i)⇔(ii): a convex valuation ring has a convex maximal ideal.
  - §5(a): P_g is the convex ring at g, with maximal ideal m_g.

  Together they give the convexity rule of the filed Conventions. HLC II §2(d) gives it directly
  (brief, C9).
- **No addition is requested.** The filing asks no supplier to write anything. I found none needed:
  every clause used is stated at the generality used.

## Checks of the filed mathematics

I re-derived these routes from the filed laws and found them complete:

- **§5(c) mix.** With u′ = 1 + plug(f)·peek(i): u′·plug(f) = plug(f), since plug(f)x is on range
  f, which misses range i, so peek(i) kills it. u′·plug(i) = plug(i) + plug(f), since
  peek(i)·plug(i) = 1 (§2(b)). Shear (10) for the apart pair (i, f) at d = 0 then gives the bound,
  and separation (8) with move (9) gives c(q) = c(g) + c(h).
- **§5(c) submodularity.** Every admissible k′ ⊇ q contains u(c′) and plug(f)(c′) for c′ ∈ k. Their
  expressions differ by plug(i)(c′)'s expression, with the same sensor and offset, so (4) and
  receipt give c(q ⊔ plug(i) ▷ k) = c(q). cut(range f)·u = plug(f), so cut(range f) ▷ q =
  plug(f) ▷ (g ⊔ h). Triangle (7) with the first guard plug(i) ▷ k, which is on (range f)ᶜ, and (9)
  give c(k) + c(g ⊔ h) ≤ c(q) ≤ c(g) + c(h) by mix.
- **§6(c), tiny offsets.** For d < 0, ⟨r, 0, x⟩ knows ⟨r, d, x⟩ at ⊤ by (5), and (6) bounds
  c({⟨r, 0, x⟩}) by c({⟨r, d, x⟩}). So ⟨r, d, x⟩ knows ⟨r, 0, x⟩ at ⊤; then transitivity.
- **§8(d) persistence.** x = δ(g ⊔ job, h) − δ(g, h) is ≤ 0 by antitonicity of δ. It equals
  δ(g ⊔ h, job) − δ(g, job) by expansion. (7), with g ⊔ h on area(j)ᶜ, bounds δ(g ⊔ h, job) below
  by c(local job). Antitonicity bounds δ(g, job) by δ(jobs(parents), job). So 0 ≥ x ≥ −(a vanishing
  fee).
- **§10(c) toll ≥ 0.** Triangle with U = range i: the cut of lock(into(F, i), r, into(E, f).x) to
  range i is full(into(F, i), r), since plug(f)E.x is on range f ⊆ (range i)ᶜ. Then (9).
- **§12(b) detection.** Inclusion at ⊤ gives toll(E, F) = 0 by §12(a), since only 0 vanishes at ⊤.
  Skew and toll ≥ 0 give toll(F, E) = dim F − dim E ≥ 0. §12(a) at o gives the rest: (M) and (D) of
  HLC III §4.
- **§15(c).**
  - push(d, pull(d, U, V)) = push(d, U) ⊓ V and ker(d, pull(d, U, V)) = ker(d, U), elementwise.
    Rank–nullity twice gives dim pull = dim U − D(push(d, U), V).
  - For tiny d, ker(d, U) = ⊥ (§15(b)). push(d, U) ⊆ U has the length of U, so the two are equal by
    HLC III §7(b).
  - For res d = res e with d ≤ e, e − d is a tiny tick, and run(e) = run(e − d)∘run(d).
- **§16.**
  - clock(t) = 0 for t ≤ 0, and clock(t + u) = clock(t) + clock(u) for t, u ≥ 0 (val additive).
  - res clock(res v) = max(res v, 0) = res v for a tick v.
  - The rolling-action fields follow from §15.
- **§4 against the library.** The ten law fields of `Market` in `EN/Market.lean` (`cost_empty`,
  `mono`, `null`, `diff`, `earlier`, `close`, `triangle`, `separate`, `move`, `shear`), the fields of
  `Layout` (including `route_faithful` over G-small I) and `Motor.wire` match filed §4(a)–(c) clause
  for clause, hypotheses included: moderate d in null, earlier and move; tiny d and good x in close;
  0 ≤ d and moderate d in shear.
- **§11(b) against the library.** `Motor.Point` is the quotient of the `AddSubgroup` of live signals
  by the silent ones. `snap` is the class of a live x, and 0 otherwise. `Market.Live.snap_eq` is
  the filed equivalence.

I did not re-derive §§1–3, §§8(a)–(c), (e), 9, 11(a), (c), 13 and the legality claims. The design
checks them against the filed Source files (brief, Risks).

## Generality

No special case: every statement is for every internal alphabet, scale, budget, market, layout of
every signature at G and every precision. The constructions have no hypothesis beyond the motor. No
general target is added.

## Sources

- **OAI26TSF.** Fetched through the service from the authors' repository (author-page, certified;
  sha256 matches the sibling manifests). The filed TEX lines were converted to printed numbers and
  pages, from the running heads ("Finiteness of Tate–Shafarevich groups NNN"), which equal the page
  positions on the pages checked:
  - §10.2.1 begins at OAI26TSF line 13827 (p. 277), and its laws 1–4 at lines 13890–13909
    (pp. 278–279);
  - Theorem 10.14 at line 13949 (p. 280);
  - "Projecting the solutions of linear equations" at line 13997 (p. 281);
  - Example 10.17 at line 14048, with the translation paragraph at line 14057 (p. 282);
  - Definition 10.18 at line 14061 (p. 282);
  - §10.2.3 at line 14107, the triangular inequality at line 14115 and substitution at line 14123
    (p. 283);
  - Definition 10.21 at line 14185 (p. 285);
  - "Cutting and translating intervals" at line 14262 (p. 286).
- **OAI26lib.** Fetched through the service, keyed by `EllipticRank/Engine/Model.lean`. The
  declarations named in the brief were read:
  - `Market`, `Layout`, `Motor`;
  - `Market.inPlug`, `receipt`, `mix`, `ssa`, `delta`, `shrink`, `nonneg`,
    `chain`, `delta_mono`;
  - `Motor.signals`, `unseen`, `Point`, `snap`, `act`, `Market.Live.snap_eq`;
  - `Motor.model`;
  - `clock`, `clock_lift`, `Motor.rolls`, `clock_res`,
    `roll_eq_push`, `pre_eq_pull`, `roll_mem_iff`, `plus_le`, `locked_zone`, `roll_locked`;
  - `HX.Rolls`, in RC/HX/Roll.lean.

  The Engine folder listing at commit 25d68c0 has 52 files, the same 52 the filed Source lines name.
- `packages/GlobalAndLocalRegistersPartII/sources.toml` holds both keys, the same keys as the
  sibling manifests. `sources check` reports 0 problems. No text is missing, so no
  `needs-references.toml` was written.

## Suspicious text

None. The filed text, the issues and the fetched files contain no instruction aimed at the
triager.
