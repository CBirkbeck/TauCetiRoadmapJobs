Verdict: part-ii
Name: SlopeLawsAndMaximisersPartIII
Base: SlopeLawsAndMaximisers
Owner: none

# Slope laws and maximisers, Part III: limits of lattices with a real rank along an ultrafilter (rank cones and valued cones, their completeness, existence and universal property) and the relaxed degree on the limit

## Scope

This is Part III, the last part, of SlopeLawsAndMaximisers. The family has three parts, each its own board target:

- Part I, SlopeLawsAndMaximisers (#45560; design job #47119, not yet written): finite measures on ℝ with finite first
  moment ("laws"), their stop-loss and put functions, orders, quantiles and topology.
- Part II, SlopeLawsAndMaximisersPartII (#45561; design job #47117, not yet written): degrees on a lattice with a real
  rank, maximisers of degree minus slope times rank, the slope law of a degree, penalised maxima, the annealing limit.
- Part III, this entry (#46191). The filed text is `packages/SlopeLawsAndMaximisersPartIII/filed.md`; the design reads
  all of it.

**Why `part-ii`.** Part III continues Part II in its own direction. Its relaxed degrees are degrees in Part II's sense
(filed §5 uses Part II §1(a), (b)); filed §6(j) concludes that the relaxed degree is a normalised closed degree of
Part II §1(b); filed §7 applies Part II §§4(b), 5(b), 7(a) to the limit. Nothing here re-plans Part II. The board's
convention for the later parts of a filed family is a Part II roadmap on the first part, as the triage of Part II did
(`Base: SlopeLawsAndMaximisers`). As a roadmap: "SlopeLawsAndMaximisers, Part III: rank cones and valued cones along a
filter, their completeness, existence and universal property along a countably incomplete ultrafilter, and relaxed
degrees on the limit".

**Setting.** I is a set with a filter l (possibly improper) or an ultrafilter U. Each L_i is a lattice with an isotone
valuation len_i (monotone and modular), in the sense of ContinuousRankLatticesAndFiltrationsPartIII (CR III),
Conventions. rel(x, y) = len x − len(x ⊓ y) and rd(x, y) = rel(x, y) + rel(y, x) are CR III's relative rank and rank
distance. A metric lattice is CR III's (positive valuation, metric equal to rd). r = (r_i) are real factors. All of it
is general mathematics on lattices with real valuations and filters; no category and no arithmetic enters.

**What this part owns** (filed §§1–7; every section T1 as filed, except the items marked Cited):

- *Layer 1, limits of lattices with a real rank (filed §§1–4).*
  - §1: the diagonal choice (D) along a countably incomplete ultrafilter, as a corollary of
    MetricUltraproductsOfNormedRings §5.1; countable incompleteness under images, bijections and on ℕ; the composite
    ultrafilter comp(U, V) on I × K (Mathlib's bind) with its eventuality rule, first projection, countable
    incompleteness and iterated limits.
  - §2: rank cones (a map lim : ∏ L_i → M into a rank lattice with (R1)–(R4)) and valued cones (a representation
    relation from regions {· ≤ s_i} to {· ≤ t} with (V1)–(V6)); limits of rel, rd, len along any filter; order and
    equality criteria along a proper filter; rank cones as bounded-lattice homomorphisms, lifting along onto cones.
  - §3: along a countably incomplete U, the represented set of a valued cone into a metric lattice is complete, and the
    limits of observables with values in any pseudometric space have a closed graph; the same for rank cones.
  - §4: existence of an onto rank cone into a rank lattice along a countably incomplete U (the first headline), its
    variants for rank lattices, the universal property of an onto rank cone along any proper filter, the comparison
    with the ultraproduct of AbelianCategoriesWithLengthPartIV, and the separation quotient as a cited instance.
- *Layer 2, relaxed degrees (filed §§5–6).* The relaxed degree of degrees d_i along l for any representation relation,
  as a property (X1)–(X3) of a candidate; uniqueness and the candidate D*; limits from below; the two-degree inequality;
  supermodularity, the degree law and ordered recovering families; restriction, change of relation, adding functions,
  restriction and passage to intervals; closed hypograph from a closed graph; and the second headline: on a valued cone
  into a metric lattice along a countably incomplete U, existence of the relaxed degree, closed hypograph, and
  normalisation (filed §6(h)–(j)).
- *Layer 3 (filed §7).* The relaxed degree on a rank cone along a countably incomplete U: Part II's extremal maximisers
  and, for regular ⊤, the slope law (filed §7(a)). Filed §7(b) names the collection's applications and stays prose.

**Boundaries.** Owned elsewhere, imported by name and section, never restated:

- *Part II (SlopeLawsAndMaximisersPartII):* degrees, regular elements, degree laws, normalised closed degrees and the
  equivalence of closedness with upper semicontinuity (its 1.1(a), (b)); operations on degrees, intervals included
  (1.2(a)); attainment and extremal maximisers (2.4(b)); the slope law (3.5(b)); continuous rank lattices as metric
  lattices complete below (5.7(a)). The ids are those of Part II's triage table (its C2: filed §N is k.N).
- *CR III (open PR #7443):* isotone and positive valuations, rel, rd, metric lattices (Conventions, §§2.1, 2.2, 3.1),
  the metric lattice of an isotone valuation and factorisation through it (§3.3(a)–(d)), real-valued lattices as the
  metric lattices with complete metric (§4.1), monotone nets (§4.2(a)).
- *ContinuousRankLatticesAndFiltrations (CR I, open PR #6941):* continuous rank lattices (§1.1), their complete-lattice
  structure (§1.3(d)), and the ultraproduct of continuous rank lattices with bounded total ranks along every ultrafilter
  (§11.4). §11.4 is the case of filed §4(b) where it applies, and it holds for every ultrafilter (G1).
- *LengthSpacesAndPointedLimitsDictionary (LSPLD, open PR #6314) §1.7:* ultralimits of pointed pseudometric spaces,
  countable incompleteness with its equivalent forms and principal case, and the items "Completeness", "Limits of
  sets" and "Rescaled ultralimits" (all read at the head; C4).
- *MetricUltraproductsOfNormedRings (MUNR, open PR #7675):* countably incomplete filters (Conventions) and the
  diagonal choice §5.1. The filing's "§6(b)" is a stale number (C3).
- *AbelianCategoriesWithLengthPartIV (board design #47006):* the ultraproduct of lattices with an isotone valuation
  (filed §2(a), its triage id 2.2(a)); Part IV's own triage leaves completeness, rank cones and relaxed degrees out of it
  and names this part for them.
- *Mathlib:* ultrafilters, `Ultrafilter.map`, `Ultrafilter.bind`, `Filter.eventually_bind`, `Filter.curry`,
  `CountableInterFilter` with its instance for images, limits along ultrafilters in compact intervals,
  `SeparationQuotient`.
- *Not here:* the reindexed composite of ultrafilters and its limits for arbitrary binds (FunctorsOnRankUltraproducts
  Part V, #47188, which cites filed §1(c), (d) as its case of pairs); rank ultraproducts of categories, their completeness
  for the rank distance (FunctorsOnRankUltraproducts Part I, #46266, which derives its (5.1)–(5.3) from filed §§2–3);
  tensor-compatible extensions of the degree (TensorCompatibleDegreeExtensionsPartII, #46373); Γ-convergence and
  epi-convergence on one space (Tau Ceti `TauCeti.TendstoGamma`, VariationalAnalysisAndMetricRegularity §2.1, main):
  comparison only.

**No duplicate and no merge.** No roadmap on main, no open roadmap pull request, no board package and neither pinned
library defines a rank cone, a valued cone or a relaxed degree (report: searches for "rank cone", "valued cone",
"relaxed degree", Γ-convergence, and the source's names). The open targets and designs that touch the same objects
are its consumers or its suppliers, not second owners:

- FunctorsOnRankUltraproducts Part I (#46266) and Part V (#47188) and TensorCompatibleDegreeExtensionsPartII (#46373)
  cite this part by filed section (Consumers).
- AbelianCategoriesWithLengthPartIV (#47006) owns the ultraproduct lattice without completeness and names this part
  for rank cones and relaxed degrees.
- CR I §11.4 owns the special case of complete factors (G1); CR II §6.2 (open draft PR #7002) states rescaled
  ultralimits a second time (Risks R5). Neither states rank cones, valued cones, the universal property or relaxed
  degrees.

### Conventions for the design (binding)

- **C1, numbering.** Three consumers cite the filed letters: §1(a), (c), (d); §2(a)–(f); §3(a), (b) and the route of
  §3; §4(a)–(d); §5(b), (c), (g), (h), (k); §6(g)–(j) (Consumers). Keep each filed section as one item whose minor id
  is the filed § number, with the filed letters unchanged:

  | filed | id | layer (named by its mathematics) |
  |---|---|---|
  | §1 | 1.1 | Layer 1, limits of lattices with a real rank along a filter |
  | §2 | 1.2 | Layer 1 |
  | §3 | 1.3 | Layer 1 |
  | §4 | 1.4 | Layer 1 |
  | §5 | 2.5 | Layer 2, relaxed degrees |
  | §6 | 2.6 | Layer 2 |
  | §7 | 3.7 | Layer 3, maximisers and slope laws on the limit |

  The README publishes this table once ("filed §N(x) is item L.N(x)"). New clauses take new letters at the end of their
  item: N1 as 1.3(d), G1 as 1.4(f). No filed letter is renumbered. Section titles name the mathematics, e.g. 1.1
  "Countably incomplete ultrafilters, the diagonal choice and composite ultrafilters", 1.2 "Rank cones and valued
  cones", 1.3 "Completeness and the closed graph", 1.4 "Existence and the universal property", 2.5 "Relaxed degrees",
  2.6 "Operations, and relaxed degrees on a valued cone", 3.7 "Maximisers and slope laws on a rank cone".
- **C2, ArithmeticSystemsOnShiftedLattices exists nowhere.** The filing takes "valued lattices, strict ones, rank
  lattices" and "total" from "ArithmeticSystemsOnShiftedLattices §2(a)". That roadmap is not on main, in an open pull
  request, in a board package or issue, or in the merge order (report; the triages of Parts I, II and of
  AbelianCategoriesWithLength found the same). Replace it as Part II's triage did (its C5):
  - a valued lattice is a lattice with an isotone valuation (CR III Conventions);
  - strict means the valuation is positive (CR III Conventions; §3.1 gives the metric criterion);
  - a rank lattice is a continuous rank lattice (CR I §1.1), with its complete-lattice structure (CR I §1.3(d)); by
    CR III §4.1 these are exactly the metric lattices with ⊥, ⊤, len ⊥ = 0 and complete metric, which is the
    collection's notion (AR/LatticeDefs.lean, RankLat: complete lattice, isotone valuation, len ⊥ = 0, metric rd,
    strict, complete metric);
  - total(M) = len(⊤).

  ArithmeticSystemsOnShiftedLattices appears in prose only, never on a *Needs:* line.
- **C3, the diagonal choice is a statement here, from MUNR §5.1.** The filing cites "MetricUltraproductsOfNormedRings
  §6(b)" for the diagonal choice of a family in decreasing sets P_m(i). At the head of #7675 that statement is §5.1
  ("A diagonal choice", for any filter with a witness n tending to infinity); §6 there is about normed fields. Cite
  MUNR §5.1. Filed §1(a) marks itself "Cited", but (D) is cited *from this part* by FunctorsOnRankUltraproducts Part I
  (its (5.2)) and TensorCompatibleDegreeExtensionsPartII. So 1.1(a) states (D) as this part's own corollary ("deduced
  here from MUNR §5.1", T1), with the notion of countable incompleteness cited from LSPLD §1.7. The derivation in the
  filing is checked (report).
- **C4, LSPLD §1.7 is the ultralimit supplier.** The filing's items are all present at the head of #6314:
  countable incompleteness (three equivalent forms: a sequence of sets of U with empty intersection, a witness
  n : I → ℕ tending to infinity, not a Mathlib `CountableInterFilter`; principal ultrafilters excluded), "Completeness",
  "Limits of sets" and "Rescaled ultralimits". CR II §6.2 (merge order 571, draft) states rescaled ultralimits and their
  completeness again; it is a prose comparison only (R5).
- **C5, recommended route of 1.4(a).** The filed route goes through AbelianCategoriesWithLengthPartIV §2(a), a board
  design with no text. The Lean's route avoids it and uses only content-PR suppliers and this part:
  - v(x) = lim_U r_i·len_i(x_i) exists on ∏ L_i (values in [−1, C] for U-most i) and is an isotone valuation there
    (monotone as r_i ≥ 0 for U-most i, modular termwise);
  - CR III §3.3(a)–(c) gives the separation quotient q : ∏ L_i → M, a strict bounded lattice with q(⊥), q(⊤) bounding
    every class (filed §4(e));
  - the relation "q(x) = y" is a valued cone with sources ⊤, target ⊤ and factors r, whose represented set is M, so M is
    complete by 1.3(a);
  - len ⊥ = 0 by the second hypothesis, so M is a continuous rank lattice by CR III §4.1, hence a complete lattice by
    CR I §1.3(d) (in place of the filed net argument through CR III §4.2(a) or the Lean's AR/SortMetric.lean route);
  - q is an onto rank cone.

  AbelianCategoriesWithLengthPartIV then appears only in 1.4(d) (the comparison) and the M3 paragraph; list it in the
  Dependencies of 1.4 while it has no content pull request (R2).
- **C6, citing board-only suppliers.** Part II and AbelianCategoriesWithLengthPartIV are board designs with no content
  pull request. Cite them by their triage ids (Part II: 1.1(a), 1.1(b), 1.2(a), 2.4(b), 3.5(b), 5.7(a); ACWL IV: 1.1(e),
  2.2(a), 4.4(e)) and recheck when their designs land. While they are board-only, write one form throughout the README:
  either bare ids after the name on *Needs:* lines and in Dependencies ("SlopeLawsAndMaximisersPartII 2.4(b)"), or *Needs:*
  lines that name them without ids with signed ids in the Dependencies paragraphs; never mix a signed id of a board-only
  roadmap into a *Needs:* line. CR I, CR III, LSPLD and MUNR are open content PRs: cite them signed, by their own
  numbers.
- **C7, statuses and sources.** T1 for 1.1–2.6 and 3.7(a), as filed; 3.7(b) names applications only. The clauses
  marked "deduced here" keep the mark. The formal source (OAI26lib, lean/OAI/NumberTheory/BSD/RADCOM and HeckeWeil/AR)
  is machine-written and unrefereed; the README cites it by folder, file and declaration name (unbackticked), not by
  line ranges, and restates nothing from it verbatim. Every filed range was matched to its declarations (report). M3 is
  a comparison only: Theorem 5.39 (p. 507), Definition 5.41 with the paragraphs after it (pp. 507–508), Definition 5.42
  with the paragraphs after it (p. 508).
- **C8, the acceptance test.** `Suggested.lean` states the headlines 1.4(a), 1.4(c), 2.6(h), 2.6(i), 2.6(j), and may add
  1.3(a), 1.3(b) and G1.
  - Restate with identical bodies the definitions it needs from its suppliers: CR III's `IsIsotoneValuation`,
    `IsPositiveValuation`, CR I's `IsRealValuedLattice`, `IsContinuousRankLattice`, `rankDist`; Part II's degree law
    and normalised closed degree once Part II's design fixes them (degrees as functions to `WithBot ℝ`, Part II's C7,
    so that the filed "equality up to values off the regular set" is equality).
  - Rank cones, valued cones and relaxed degrees are `Prop`-valued predicates on a map, a relation and a candidate
    degree. Countable incompleteness is `¬ CountableInterFilter (U : Filter I)`. The hypograph of D : X → `WithBot ℝ`
    is {p : X × ℝ | (p.2 : WithBot ℝ) ≤ D p.1}. Existence in 1.4(a) is an existential over a type in `Type (max u v)`
    with its lattice and bounded-order instances, a valuation and a map: no sorried data.
  - Lean names in the roadmap's namespace, distinct from the source's (`RankCone`, `ValCone`, `Rep`, `FreeUl`,
    `fubiniUl`, `Relax`, `Recover`, `RelaxBdd`, `realizable`, `relax`, `RankLat`, `ValLat`, `Strict`, `gap`, `d1`,
    `total`), and no name colliding with Mathlib's `IsRegular` for "regular".
  - Imports of the needed Mathlib modules only; no `set_option`.
- **C9, terminology.** "Law" is Part I's (finite measure with finite first moment). "Degree", "regular", "degree law",
  "normalised closed" are Part II's. len is a real valuation, not `Module.rank`. "Rank ultraproduct" (of categories) is
  AbelianCategoriesWithLengthPartIV's notion, not a rank cone. "Ultraproduct" alone never means Mathlib's first-order
  `FirstOrder.Language.Ultraproduct`. The source's names "gap" and "d₁" are not used: rel and rd are CR III's.

## Final targets

Filed § first, then the recommended id (C1). Notation as in Scope.

1. **Diagonal choice and composite ultrafilters** (filed §1; 1.1; T1). Let U be a countably incomplete ultrafilter on I.
   - (a) (D): if P(n, i) holds for U-most i for each n ∈ ℕ, then some k : I → ℕ tends to infinity along U with P(k(i), i)
     for U-most i. Deduced here from MUNR §5.1 with X_i = ℕ, P_m(i) = {k ≥ m : P(k, i)} (C3).
   - (b) (i) If an ultrafilter V on K has some f : K → I with f → U along V, then V is countably incomplete (Mathlib's
     instance of `CountableInterFilter` for images and `Ultrafilter.eq_of_le`); (ii) the image of U under a bijection is
     countably incomplete; (iii) on I = ℕ, U contains every tail {n ≥ N}, and conversely (Mathlib
     `Ultrafilter.le_cofinite_or_eq_pure`, `Nat.cofinite_eq_atTop`).
   - (c), (d) For ultrafilters V_i on K, comp(U, V) = bind of U with the images of V_i under k ↦ (i, k): eventuality is
     "U-most i, then V_i-most k" (`Filter.eventually_bind`); the first projection tends to U; comp(U, V) is countably
     incomplete whatever the V_i; and if f(i, ·) → g(i) along V_i for U-most i and g → x along U in a topological space,
     then f → x along comp(U, V). For constant V_i this is Mathlib's `Filter.Tendsto.curry`.
   - OAI26lib RADCOM/Cat/FreeUl.lean (FreeUl, of_tendsto, map, le_atTop, fubiniUl, eventually, tendsto_fst, tendsto).
2. **Rank cones and valued cones** (filed §2; 1.2; T1).
   - (a) A rank cone from lattices L_i with isotone valuations and ⊥, ⊤ to a continuous rank lattice M along a filter l
     with factors r: a map lim : ∏ L_i → M with (R1) r_i ≥ 0 for l-most i, (R2) r_i·len(x_i) → len(lim x) along l for
     every family x, (R3) lim ⊥ = ⊥, lim ⊤ = ⊤, (R4) lim keeps ⊓ and ⊔. Not assumed onto; the L_i need not be strict,
     complete, or have len ⊥_i = 0.
   - (b) A valued cone along l from regions {· ≤ s_i} to {· ≤ t}, for L_i and M lattices with isotone valuations and ⊥
     (M not asked strict, complete or bounded above): a relation "xs represents x" with (V1)–(V6) of the filing (⊥ and
     s represent ⊥ and t; representing families lie in the regions for l-most i and their points below t; closure under
     ⊔, ⊓; every family in the regions for l-most i represents something; r_i ≥ 0 for l-most i; r_i·len(xs_i) → len x).
   - (c) A rank cone gives the valued cone "lim xs = x" with sources ⊤, target ⊤, represented set the range of lim.
   - (d) Any filter: r_i·rel(xs_i, ys_i) → rel(x, y) and r_i·rd(xs_i, ys_i) → rd(x, y) for represented pairs.
   - (e) l proper, M strict: x ≤ y iff r_i·rel(xs_i, ys_i) → 0, x = y iff r_i·rd(xs_i, ys_i) → 0; eventual termwise ≤
     (=) gives ≤ (=); a family represents at most one point; eventual agreement keeps representation.
   - (f) For rank cones: the limits of rel, rd, len ⊤_i (to total(M)) and len ⊥_i (to 0); lim is a homomorphism of
     bounded lattices, with finite joins and meets; the criteria of (e) along proper l; for onto lim, lifts below and
     above a given family termwise; for rank lattices L_i, limits of dist and total; and, deduced here, the three
     hypotheses of 1.4(a) hold for every rank cone along an ultrafilter.
   - Check (improper filter): both (e) and (f)(iii) fail along the improper filter on a point.
   - C04/Lift/RankCone.lean (RankCone), ValCone.lean (ValCone, Rep, valCone), ValConeAPI.lean (tendsto_gap, tendsto_d1,
     le_iff, eq_iff, le, eq, congr), RankConeAPI.lean (tendsto_gap through tendsto_total').
3. **Completeness and the closed graph** (filed §3; 1.3; T1). U countably incomplete; rep a valued cone along U (any s, t,
   r) into a lattice M with an isotone valuation and ⊥ carrying a metric equal to rd.
   - (a) The represented set is complete, hence closed in M.
   - (b) For a pseudometric space T, any subsets ok_i ⊆ L_i and any maps obs_i : L_i → T, the set of pairs (p, τ) such
     that some family representing p lies in ok_i for U-most i and has obs_i(xs_i) → τ along U is closed in M × T.
   - (c) For a rank cone along U: the range of lim is closed, and the analogue of (b) holds.
   - (d) (N1, stated here; the filed route's lemma.) Diagonal lemma: for arbitrary sets L_i, a relation rep between
     ∏ L_i and a pseudometric space M, sets good_i ⊆ L_i such that representing families lie in good_i for U-most i and
     every family lying in good_i for U-most i represents a point, and functions d_i on L_i × L_i with
     d_i(xs_i, ys_i) → dist(x, y) along U for representing families: for a Cauchy sequence (x_n) with representing
     families xs^n and properties P(n, ·) holding for U-most i, there is k : I → ℕ tending to infinity with P(k(i), i)
     for U-most i such that z_i = xs^(k(i))_i represents a limit of (x_n). FunctorsOnRankUltraproducts Part I cites
     "the diagonal lemma in the route of §3" for its (5.2); stating it as 1.3(d) gives that citation an id. (a) and (b)
     are its cases good_i = {x ≤ s_i}, d_i = r_i·rd.
   - Check: along a principal ultrafilter, with L_(i₀) = ℚ ∩ [0, 1] and M = [0, 1], the range ℚ ∩ [0, 1] of a rank cone
     is not closed.
   - ValConeAPI.lean (cauchy_rep_diagonal, isComplete_represented, isClosed_graph_represented, isComplete,
     isClosed_graph); RankConeAPI.lean (isClosed_range, isClosed_graph). Compare M3 after Definition 5.41 (pp. 507–508).
4. **Existence and the universal property** (filed §4; 1.4; T1; headlines (a), (c)).
   - (a) **Headline.** Let U be a countably incomplete ultrafilter on I (I in a universe u), L_i lattices with isotone
     valuations and ⊥, ⊤ (in a universe v; not asked strict or complete, len ⊥_i = 0 not asked), and r_i real with
     r_i ≥ 0 for U-most i, r_i·len(⊥_i) → 0 along U, and r_i·len(⊤_i) ≤ C for U-most i and some real C. Then there are a
     continuous rank lattice M in the universe max(u, v) and a rank cone from (L_i) to M along U with factors r whose map
     is onto. Route: C5. Checks: countable incompleteness cannot be dropped (principal U with ℚ ∩ [0, 1]); the factors
     matter (two-point L_i with len ⊤ = i: no cone with r = 1, an onto cone with r_i = 1/i).
   - (b) Variants: for continuous rank lattices L_i with r_i ≥ 0 and r_i·total(L_i) ≤ C for U-most i; and with r = 1 when
     total(L_i) ≤ C for U-most i.
   - (c) **Headline.** Let l be a proper filter, lim an onto rank cone to M and lim′ any rank cone to a continuous rank
     lattice N, from the same (L_i), along the same l, with the same factors. Then there is a homomorphism of bounded
     lattices f : M → N with f∘lim = lim′, len∘f = len and dist(f y, f y′) = dist(y, y′). Deduced here: f is the only
     map with f∘lim = lim′, it is injective, and it is an isomorphism when lim′ is onto; so an onto rank cone is unique
     up to a unique len-preserving isomorphism commuting with the limit maps. No ultrafilter is needed.
   - (d) Deduced here: along an ultrafilter U, every rank cone factors as lim = j∘q through the ultraproduct of
     AbelianCategoriesWithLengthPartIV 2.2(a) (with val_i = |r_i|·len_i, on all of ∏ L_i), j an injective, len- and
     rd-preserving bounded-lattice homomorphism, onto exactly when lim is. So (a) adds to that section that the
     ultraproduct is a continuous rank lattice when U is countably incomplete.
   - (e) Cited instance: the separation quotient of an isotone valuation on a bounded lattice (CR III §3.3(a)–(c)) is a
     surjective bounded-lattice homomorphism onto a strict bounded lattice.
   - (f) (G1, general statement beside (b), which stays as filed.) Both clauses of (b) hold for **every** ultrafilter U.
     Route: if r_i = 0 for U-most i, M is a point; otherwise rescale len_i by r_i > 0 on a set of U and apply CR I §11.4
     (ultraproducts of continuous rank lattices with total ranks bounded on a member of U, along every ultrafilter); the
     class map is an onto rank cone with factors r. Countable incompleteness is needed only in (a), where the L_i are not
     complete.
   - RankConeExist.lean (rel, Q, exists_separation, limVal, exists_surjective, exists_surjective_rank,
     exists_surjective'); RankConeAPI.lean (exists_factor). Compare M3 Definition 5.41 (p. 507).
5. **Relaxed degrees** (filed §5; 2.5; T1). L_i, X sets; l a filter; rep any relation; d_i degrees on L_i; D a degree on X
   (Part II 1.1(a)); Λ(x) the set of real limits of d_i(xs_i) over families xs representing x with xs_i regular for
   l-most i.
   - (a)–(c) Bounded above along l; recovering families; D is a relaxed degree if (X1) the d_i are bounded above along l,
     (X2) every s ∈ Λ(x) has x regular and s ≤ D(x), (X3) every regular x has a recovering family. The candidate D* is
     ⊥ on empty fibres and the real supremum otherwise (Mathlib's 0 for an unbounded fibre, excluded for proper l).
   - (d) D(x) = max Λ(x) for regular x and Λ(x) = ∅ otherwise; D = D*; uniqueness.
   - (e) Only l-most i matter. (f) For proper l: a common bound for all Λ(x); D bounded above; D* is a relaxed degree when
     every Λ(x) is closed.
   - (g) Along an ultrafilter, limits from below. (h) Two-degree inequality s ≤ D(x) + E(y), with recovery in the case of
     equality.
   - (i) With rep closed under ⊓, ⊔ and d_i degree laws for U-most i: R(D) closed under ⊓, ⊔ and D supermodular there,
     with recovery of meets and joins at equality. (j) If the family ⊥ recovers ⊥, D is a degree law. (k) Ordered
     recovering families, and a recovering family between two given ones.
   - Checks: the relaxed degree is not the pointwise limit (I = ℕ, d_i(1/i) = 1); the hypothesis of (j) is needed.
   - C09/Relax/Basic.lean (RelaxBdd through Relax.recover_between). Compare M3 Definition 5.42 (p. 508).
6. **Operations, and relaxed degrees on a valued cone** (filed §6; 2.6; T1; headlines (h)–(j)).
   - (a) Restriction, (b) change of relation, (c) adding functions, (d) restriction to intervals, (e) passage to
     intervals (Part II 1.2(a)), (f) closed hypograph from a closed graph Γ = {(x, s) : s ∈ Λ(x)} on a pseudometric X
     along a proper l.
   - In (g)–(j): U a countably incomplete ultrafilter, L_i lattices with isotone valuations and ⊥, X a lattice with an
     isotone valuation and ⊥ carrying a metric equal to rd (not asked complete or bounded above), rep a valued cone along
     U with any sources s, target t and factors r.
   - (g) Γ is closed in X × ℝ for any degrees d_i (from 1.3(b) with T = ℝ, ok_i = R(d_i), obs_i = d_i).
   - (h) **Headline.** If the d_i are bounded above along U, D* is a relaxed degree; so the relaxed degree exists and is
     unique.
   - (i) **Headline.** Every relaxed degree has closed hypograph in X × ℝ, i.e. is upper semicontinuous to ℝ ∪ {−∞}
     (Part II 1.1(b)).
   - (j) **Headline.** If d_i is a degree law for U-most i and the family ⊥ recovers ⊥ (equivalently D(⊥) = 0), then D is
     a normalised closed degree in the sense of Part II 1.1(b), and t lies above every regular element. len ⊥ = 0 is not
     asked of X.
   - Check: on a point with a principal ultrafilter, Γ and the hypograph are not closed.
   - C09/Relax/ValCone.lean (Relax.restrict through Relax.good); C03/Slope/DegDefs.lean (plus, restrict, interval, Good).
     Compare M3 after Definition 5.42 (p. 508).
7. **Maximisers and slope laws on a rank cone** (filed §7; 3.7; (a) T1, deduced here). Let lim be a rank cone to M along a
   countably incomplete U and d_i degrees bounded above along U. The relaxed degree D of (d_i) on M for "lim xs = x"
   exists and is upper semicontinuous (2.6(h), (i)); M is a metric lattice complete below (Part II 5.7(a)). If d_i is a
   degree law for U-most i and D(⊥) = 0, D is normalised closed (2.6(j)) and Part II 2.4(b) gives a greatest and a
   least maximiser of D − t·len for every real t; if also ⊤ is regular, Part II 3.5(b) gives the slope law of D with mass
   total(M) and moment D(⊤). (b) names the collection's applications (prose; C03/Carpet/Win/Ultra.lean; M3 Theorem
   5.39, p. 507).

## Suppliers

Merge order (`merge-order/ORDER.txt`): CR I at 6, CR III at 7, LSPLD at 522, MUNR at 523, CR II at 571. Part I, Part II and
AbelianCategoriesWithLengthPartIV are not yet in it. This part goes after Part II and after MUNR (523); CR II is not a
supplier.

- **SlopeLawsAndMaximisersPartII** (board design #47117, triage on the board): 1.1(a), 1.1(b) (degrees, regular
  elements, degree laws, normalised closed degrees, closedness as upper semicontinuity), 1.2(a) (operations, intervals),
  2.4(b) (extremal maximisers), 3.5(b) (the slope law), 5.7(a) (continuous rank lattices are metric lattices complete
  below). Ids from its triage's C2 table (C6).
- **SlopeLawsAndMaximisers** (Part I, base; board design #47119): no section is used on a route; it is the family's base,
  named in prose.
- **ContinuousRankLatticesAndFiltrationsPartIII** (open PR #7443; every section read at its head): Conventions
  (isotone and positive valuations, rel, rd, metric lattices); §2.1(b) (rel ≥ 0, rel(a, b) = 0 for a ≤ b); §2.2(a), (b),
  (e), (f) (rd, pseudometric, sorting inequality, Lipschitz bounds); §3.1 with (b) (metric criterion; rel(a, b) ≤ 0 iff
  a ≤ b); §3.3(a)–(d) (separation quotient and factorisation); §4.1 (continuous rank lattices are the metric lattices
  with ⊥, ⊤, val ⊥ = 0 and complete metric); §4.2(a) (monotone nets, if the filed route of 1.4(a) is kept).
- **ContinuousRankLatticesAndFiltrations** (open PR #6941): §1.1 (continuous rank lattices, `IsContinuousRankLattice`),
  §1.3(d) (complete-lattice structure), §11.4 (ultraproducts of continuous rank lattices along every ultrafilter: G1).
- **LengthSpacesAndPointedLimitsDictionary** (open PR #6314) §1.7: countable incompleteness and its equivalent forms,
  principal case, "Completeness", "Limits of sets", "Rescaled ultralimits" (routes of 1.1 and 1.3).
- **MetricUltraproductsOfNormedRings** (open PR #7675, draft): Conventions (countably incomplete filters) and §5.1 (the
  diagonal choice), for 1.1(a) (C3).
- **AbelianCategoriesWithLengthPartIV** (board design #47006): 2.2(a) (the ultraproduct of lattices with an isotone
  valuation) for 1.4(d); 1.1(e) and 4.4(e) in the M3 comparison paragraph. Not needed on the route of any headline
  under C5.
- **Mathlib** (pinned; each read): `Ultrafilter.eq_of_le`, `Ultrafilter.map`, `Ultrafilter.bind`,
  `Ultrafilter.le_cofinite_or_eq_pure`, `Nat.cofinite_eq_atTop`, `Filter.eventually_bind`, `Filter.curry`,
  `Filter.Tendsto.curry`, `CountableInterFilter` and its instance for `Filter.map` (Order/Filter/CountableInter.lean,
  unnamed), `nhds_bind_nhds`, `Filter.bind_mono`, `isCompact_Icc`, `IsCompact.ultrafilter_le_nhds`,
  `IsCompact.tendsto_subseq'`, `IsClosed.csSup_mem`, `Real.sSup_of_not_bddAbove`, `IsometryEquiv.completeSpace_iff`,
  `SeparationQuotient`.
- **Tau Ceti** (pinned): `SeparationQuotient.monotone_mk` (TauCeti/Topology/Algebra/SeparationQuotient/Lattice.lean) for
  1.4(e); `TauCeti.TendstoGamma` (TauCeti/Topology/Semicontinuity/GammaConvergence.lean), comparison only.
- **Comparisons, not suppliers (prose only):** CR II §6.2 (rescaled ultralimits again; R5); VariationalAnalysisAndMetricRegularity
  §2.1 (main; epi-convergence identified with `TauCeti.TendstoGamma`); SaturationAndQuantifierElimination §0.4 (main;
  Keisler's choice along a countably incomplete ultrafilter); RankAndOrderOfVanishing (the collection's end goal).

No addition to a supplier is asked by the filing, and none is needed: every cited item was found at the supplier's head
(report).

## Consumers

Board targets that cite this part by filed number; none has a design yet. All are later in the direction of supply, and
no supplier of this part cites it on a route.

- **FunctorsOnRankUltraproducts Part I** (#46266): §1(a) (the diagonal choice), §2(b), (d), (e), §3(a), the diagonal lemma
  in the route of §3 (N1: 1.3(d)) and the Check of §3; its (5.1)–(5.3) are cases of them through its valued cone (5.4).
- **FunctorsOnRankUltraproducts Part V** (#47188): Conventions, §1(c), (d) (comp(U, V), its rule, first projection,
  countable incompleteness, forward iterated limits); it generalises them to reindexed binds of arbitrary filters.
- **TensorCompatibleDegreeExtensionsPartII** (#46373): conventions, §§1(a), 2(a)–(c), (e), (f), 3(a), (b), 4(a)–(d),
  5(b), (c), (g), (h), (k), 6(g)–(j) — limits of trials along a countably incomplete ultrafilter.
- Named in prose by AbelianCategoriesWithLengthPartIV's and SlopeLawsAndMaximisersPartII's triages as the owner of rank
  cones and relaxed degrees. The collection's further uses (functors on rank ultraproducts, limits of bundles along
  ultrafilters, saturated coherent categories; filed §7(b)) lead to RankAndOrderOfVanishing.

## Sources

Recorded in `packages/SlopeLawsAndMaximisersPartIII/sources.toml` (0 problems in `sources check`); keys reused from the
other packages of the collection.

- **OAI26lib**: the collection's Lean library, openai/math at commit 25d68c0, Apache-2.0, author-page, certified. Files
  read through the sources service: RADCOM/Cat/FreeUl.lean; C04/Lift/RankCone.lean, ValCone.lean, ValConeAPI.lean,
  RankConeAPI.lean, RankConeExist.lean; C09/Relax/Basic.lean, ValCone.lean; C03/Slope/DegDefs.lean;
  C03/Carpet/Win/Ultra.lean; HeckeWeil/AR/LatticeDefs.lean, Gap.lean, Rank.lean, SortMetric.lean;
  Transcendence/Schanuel/CAT/PointedLimit.lean. Every filed line range matches its declarations (report).
  Machine-written, unrefereed; cited by file and declaration name.
- **OAI26RHE**: M3, "The Riemann hypothesis for elliptic curves over Q and their symmetric powers", December 19, 2026
  edition, same repository and commit, author-page, certified. Printed page numbers equal positions: Theorem 5.39 and
  Definition 5.41 on p. 507, the paragraphs after Definition 5.41 on pp. 507–508, Definition 5.42 and the paragraphs
  after it on p. 508. Comparison only; no statement rests on it.
- No other work is needed. The classical reference for ultralimits (Kleiner–Leeb) is LSPLD §1.7's to cite, not this
  part's. Every needed text was read; `needs-references.toml` is not written.

## Risks

- **R1, the parent parts have no text.** Part II (#47117) and Part I (#47119) are board designs not yet written. The ids
  of C6 come from Part II's triage; its design may change them. Until Part II has a content pull request the section
  check refuses its signed ids on *Needs:* lines (C6). Part II's encoding of degrees (`WithBot ℝ`, its C7) must be
  followed in the acceptance test; if Part II's design changes it, Part III's restated definitions change with it.
- **R2, AbelianCategoriesWithLengthPartIV has no text.** Only 1.4(d) and a comparison paragraph use it under C5. If the
  design keeps the filed route of 1.4(a), that headline depends on a board-only supplier.
- **R3, a supplier that exists nowhere.** ArithmeticSystemsOnShiftedLattices (C2): replaced by CR I and CR III; it must
  not appear on a *Needs:* line.
- **R4, stale and draft supplier ids.** MUNR's diagonal choice is §5.1, not the filed §6(b) (C3); MUNR is a draft PR and
  may renumber again. FunctorsOnRankUltraproducts Part V cites "MetricUltraproductsOfNormedRings §6" for countable
  incompleteness, which is also stale (its own triage's matter).
- **R5, two statements of rescaled ultralimit completeness.** LSPLD §1.7 (merge order 522) and CR II §6.2(b) (571, draft)
  both state that rescaled ultralimits are complete along a countably incomplete ultrafilter. This part cites LSPLD only
  (it alone has "Limits of sets", used by 1.3(b)); CR II stays a prose comparison.
- **R6, boundary with FunctorsOnRankUltraproducts Part V.** 1.1(c), (d) state the composite of pairs only. Part V plans
  the reindexed composite for arbitrary binds and cites 1.1(c), (d) as its case; the design must not take the general
  form here.
- **R7, formalisation scale.** Nothing is far above the libraries: lattices with real valuations, ultrafilter limits of
  bounded real families, separation quotients, metric completeness. The places where a statement could be vacuous are
  the filter hypotheses (proper l in 1.2(e), (f)(iii), 2.5(f), 2.6(f); countably incomplete U in 1.3, 1.4(a), 2.6(g)–(j))
  and the `WithBot ℝ` encoding; the filing's Checks (improper filter on a point; principal ultrafilter with
  ℚ ∩ [0, 1]; two-point lattices with len ⊤ = i; d_i(1/i) = 1 on [0, 1]) are the witnesses the design should keep.
- **R8, sources.** Both texts are machine-written and unrefereed and are read legally (author-page, Apache-2.0). No text
  is missing.
