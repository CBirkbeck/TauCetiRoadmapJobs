# Report: TARGET-PointInsertionForFlagsPartIV (board issue #46310)

**Verdict: `part-ii`**, name PointInsertionForFlagsPartIV, Base PointInsertionForFlags. The brief is
`packages/PointInsertionForFlagsPartIV/target.md`.

## Why this verdict

- The target is the fourth of six filed parts that share one Scope paragraph.
- It applies Part I's calculus: the relations at b, averages and telescoping, systems of labels,
  tickets, twists and penalties, and the independence inequality. It applies HyperfiniteLengthCategories
  I, II, III and V. None of these has the objects of this part.
- So it continues the roadmap in its own direction and starts where Parts I–III stop.
- The family's precedent takes Part I as the Base of every later part: Parts II and III, and
  SpecializationToCommonQuotientsPartIII and PartIV. Part I's brief asks the same of Parts II–VI.
- **No merge.** No open target or design plans the same objects (below).
- **No duplicate.** No roadmap, open PR, board package or pinned library states them (below).

## Searches

**Board.**
- Read the sibling briefs (`packages/PointInsertionForFlags/target.md`,
  `packages/PointInsertionForFlagsPartII/target.md`, `packages/PointInsertionForFlagsPartIII/target.md`)
  and Part III's report.
- Saved the current issue bodies of #46406 (Part V), #46660 (Part VI) and #46491
  (SimultaneousVerticalRestrictionPartIII) into the job's scratch, read-only with `gh issue view`.
  - Part V's *Needs* lines cite this part at §§1 (definitions, (21), (a), (b)), 2 (definitions, (a)),
    3 (definitions, (b), (d), (e)), 4 (definitions, (f)), 5 (definitions, (d), (e)) and 6. The
    brief's Consumers list these.
  - Part V restates Mill/Decode, Desk/Repair, Kite/Code, Kite/Stair, Joint/Proxy and Joint/Refined,
    the six files this filing calls the continuation. It locates Mill/Meets, Rotor/Runs, Rotor/Roll
    and Rotor/Score.
  - Part VI cites no "Part IV" at all. Its scope is minima of maxima on stocked families, ratios on
    torsion grids and divisors.
- Board issue search (`gh issue list --search "<phrase> in:body"`, open issues):
  - "Mill/Stairs": hits #46194 and #46310 only;
  - "Mill/Basic": hits #46310 only;
  - "nested maximisers": hits #46310 and #46406 only;
  - "corrected expected degree": hits #46310 only;
  - "modified degree": #46310, #46406, #46194 and #46491. In #46491 it is M1 §5's degree for a
    sample and a seed (Definitions 5.8, 5.9), another object;
  - "total bound": also hits #45325, #38400, #47314, #43339, #37431, #47379, #47070 and #47241, with
    unrelated uses ("total change of cost", "total recursive", …).
- grep over every board `filed.md`, `target.md`, package README and design README:
  - "Mill/" occurs only in the filed texts and briefs of Parts III and IV, and in Part II's brief
    (Part V's restated files);
  - "nested maximi[sz]er" occurs only in this filing and Part III's brief;
  - "corrected expected degree" and "total bound for" occur only in this filing.
- Read the comparison owners' briefs:
  - SpecializationToCommonQuotients (`target.md`): its A1, near-minimisers with slack, and its
    2.2(h)(vi), the schedule of nested best subobjects for wheels on a port;
  - InterpolationByReferenceFlagsPartII (`target.md` and `filed.md` §10): nested wins by joins of
    maximisers of v⁺, clipped at −1;
  - SlopeLawsAndMaximisersPartII (`target.md`): the C1 table, filed §1 → 1.1 and §3 → 2.3.

**Roadmaps on main and open roadmap PRs.** `roadmaps grep -i --fixed`, one phrase per call, in a
background loop.
- No match for: "Mill/", "nested maximiser", "nested maximizer", "corrected expected degree",
  "opponent cut", "reference cut", "record cut", "hyperfinite grid", "nested minimi", "Topkis",
  "reward-like", "PointInsertionForFlags".
- "total bound": total boundedness and total boundaries (CompactQuantumMetricSpaces, SNumbers,
  StableReductionPartII, …), and one numeric "total bound" in ProbabilisticAndMetricNumberTheory.
  All unrelated.
- "modified degree": DiamondEtaleCohomology (field degrees). Unrelated.
- "iterated construction", "random sample", "expected length": unrelated uses (EntropyAndSourceCoding's
  expected length of codes, PatternRacesAndPenneysGame).
- "full stock": RestrictionToSynchronizedIntervals (PR #9486) 3.7, the class of HyperfiniteLengthCategoriesPartV
  3.14(c). That is the same supplier, not an overlap.
- "monotone minimi": GraphConnectivityAndFlows' section 4.5 at the head of #9486 (RestrictionToSynchronizedIntervals'
  addition) and RestrictionToSynchronizedIntervals 0.23. MinimalConesAndBernsteinProblem's monotone
  minimizers are another notion.
- "tilted maximi": GraphConnectivityAndFlows' section 4.5 at the head of #9487 (VerticalFluxReductionPartII's
  addition).
- "exchange inequality": RealisationOfMatrixRankFunctionals, DimensionModulesAndDefinableSubspaces and
  PressureLawsAndTaggedPacketsPartXI, XII, and RSI 0.23. I read the PressureLawsAndTaggedPacketsPartXII
  hit (its §(c), an exchange of pairs and a dyadic grid): another object.

**The two GraphConnectivityAndFlows sections** (read with `roadmaps show GraphConnectivityAndFlows
--pr N`):
- At #9486, "4.5 Monotone minimizers": exact minimisers of f(·, θ) for a lattice, a preordered Θ and
  an ordered cancellative commutative monoid, two parameters, with a uniqueness clause. There is no
  chain form.
- At #9487, "4.5 Tilted maximisers of a supermodular function; invariant minimisers": (i) the two-tilt
  inequality; (ii) ε-maximisers at two tilts; (ii′) errors in a convex subgroup; (iii) order across
  tilts for strictly monotone μ; (iv) invariant minimisers. There is no chain form.
- The board `additions.json` of RestrictionToSynchronizedIntervals and VerticalFluxReductionPartII
  name these two titles. Both PRs number their section 4.5.

**Pinned libraries.**
- Mathlib: `grep -ril` for supermodular, Topkis, "comparative statics" and "increasing differences":
  no file.
- Tau Ceti: the same grep, plus `isSublattice_minimizers` and `isMinOn_sup_inf`.
  - Order/Lattice/Submodular.lean has `TauCeti.IsSubmodular` (line 56),
    `TauCeti.IsSubmodular.isMinOn_sup_inf` and `TauCeti.IsSubmodular.isSublattice_minimizers`. I read
    both statements.
  - Combinatorics/Network/MinimumCut/Basic.lean has the sublattice of minimum cuts.
  - The supermodularity lemmas found are other statements: dimension functions, local subspace
    weights, `TauCeti.RankDegree`, convex games.
  - No chain or family of maximisers anywhere.
- Tau Ceti MeasureTheory/Constructions/Pi.lean: `TauCeti.map_update_prod_pi` and
  `TauCeti.measurePreserving_update_prod_pi`, in namespace TauCeti. Read; they resample one
  coordinate of a finite product measure, as the filed comparison says.

## Checks of the filed routes

Each route was re-derived against the cited clauses: Part I's filed §§1–6 and 8, at its brief's ids,
and HyperfiniteLengthCategories I, II, III and V, at their designs (`packages/<Name>/design/README.md`).

**Supplier clauses read at their ids.**
- HyperfiniteLengthCategories 3.6(a)–(c) (internal maps, predicates, finiteness) and 3.8(b), (c)
  (testable types and their closure).
- HyperfiniteLengthCategoriesPartII 1.2(d) (moderate and tiny elements) and 4.12(a)–(d). (d) gives
  res|I|ₕ > 0, avg and its laws, and Σ = res|I|ₕ·avg.
- HyperfiniteLengthCategoriesPartIII 4.15(e) (the meet as diag⁻¹(ΠU), the lower-bound property,
  ⋀⊤ = ⊤, f⁻¹(⋀U) = ⋀f⁻¹U) and 3.14(b) (D on subobjects).
- HyperfiniteLengthCategoriesPartV 3.13(a)–(c) (token racks, reward-like payoffs, legal maximisers
  over a testable I) and 3.14(c) (full stock: the subobjects of a legal family over a testable I are
  minted, hence stocked).
- Part I filed §4 has the laws (a)–(j), §5 (a)–(d), §6 (a)–(l) and §8 (a)–(c), as the filing's
  letters say.

**1.1.**
- (a):
  - x ≺_b p with p > 0 gives |x| ≤ p, so (19), (20) and (4) bound A_i and B_i.
  - Bounded for a_i iff bounded for a, by (14) and Part I §6(f).
  - The label a is bounded by (6), (8) and (9).
  - ℓO_i =ₐ_b ℓB_i from (23), then (22).
- (c):
  - the telescoping of (b) at N = ⊤;
  - some i with avg x ≤ x_i (Part I §2(b));
  - x_i ≤ₐ_r d(S_i ⊔ U_i) − d(U_i) by supermodularity;
  - then convexity of P_r. Each step holds.
- (d):
  - stop_f(N, ⊥) = N ⊓ f⁻¹(⊥);
  - clause (10) of Part I §3 at (N_j, ⊥), with (8) and (11);
  - Z(⊥) = ⊥ by (12);
  - s is bounded by (7), w ≼_r 1 and (10).

**2.2.**
- (b): Part I §6(h) at O_i ≤ ⊤, then (22). §6(j), first form, gives φ(⊤) − φ(U) ≤ₐ_r (r_i/T)(1 − ℓU).
- (c): I re-derived the ticket inequality.
  - J₀ = P₁ ⊔ P₂ ≤ P′ by §4(f).
  - m(P′, J₀ ⊔ E) ≥ₐ_r m(P′, J₀ ⊔ D), by §4(g) with E ≤ D.
  - That equals m(P′, D) − m(J₀, D), by §4(j), second law.
  - m(J₀, D) =ₐ_r m(P₁, P₂ ⊔ D) + m(P₂, D), by §4(j), first law, and m(P₁, P₂ ⊔ D) ≤ₐ_r m(P₁, P ⊔ D)
    =ₐ_r m(P₁, D) − m(P, D).
  - Then independence of (e_ij)_i over a: condition (28) at the constant map j, at the bounded cut
    U ⊔ W.
  - Then Part I §5(d). Summing over I needs I small at r (1.1(a)).
  - The route applies the *definition* of independence (Part I §8), not only §8(c). That is the
    brief's correction to 2.2's Needs (C4).
- (d):
  - the change of opponent by §6(j), second form, in both directions, times T, lies in m_b by (15),
    (23) and T·m_r ⊆ m_b;
  - the lower bound by §6(i) and the upper bound by §8(c) over J, with (26), (27);
  - Σ_j = 2pT·avg_j, then division by 2p, with 0 < 1/(2p) ≤ 1/2 and x/(2p) ∈ m_b;
  - then M ≼_b 1.
- (e), (f): lattice identities; the length identity len stop + len pass = len U + len V.

**2.3.**
- (L): −t·ℓU ≤ₐ_b d_a(U) ≤ₐ_r 0 with t·ℓU ∈ P_b.
- (b): the case split on the sign of d″(W) + t·ℓW.
- (c): maximality at W ⊔ U, supermodularity 2.2(c), x = ℓ(W ⊔ U) − ℓU = ℓW − ℓ(W ⊓ U) ≥ 0.
- (e), step 1: HyperfiniteLengthCategoriesPartV 3.13(c) over the testable points, with 3.14(c) for the
  constant family X. At interior points, W = ⊥ with (ii), (iii) gives d_a(y_i) ≼_b 1, hence ≼_r 1 by
  P_b ⊆ P_r.
- (e), step 2: the telescoping of 1.1(b) with p_ij; each term ≤ₐ_r 0 by (c); a sum over the points,
  small at r.
- The library's staircase has the same p (p i j = x j if idx i ≤ idx j, else ⊤).

**3.4.**
- (a)(ii): resampling at i (Part I §2(a)) and the bijectivity of τ_j (25).
- (a)(iii): Y° does not depend on α_i (2.2(e)).
- (b):
  - Part I §8(b) for (e_(i, τ_j(α_i)))_i, independent by (28) at k = τ_j∘α;
  - its hypothesis is (29) at (i, j, α_i), since g_(i,α_i)(N[full, α]) ≤ A_i;
  - adding the maximality of U against Y gives the per-α inequality;
  - (a)(iii) after averaging.
- (c): Z(U) = Z(W) ⊓ ⋀_j f_j⁻¹(U), and the telescoping of 1.1(b) on V.
- (e):
  - N[past(i), α[i ↦ k]] = N_α, so Δ_i(ℓ, N) = avg_α avg_k λ(N_α, g_ik⁻¹(A_i));
  - (30) at N_α ≤ Z(U);
  - Q(U)/p = L(N)/w − ℓU ≤ avg_α ℓ(N_α)/w − ℓU.
- (f), (g): λ(U, B_i) = (1 − ℓB_i) − c(U, B_i); averaged over i and multiplied by M; then 3.4(d) at U
  and at ⊤.

**3.5.**
- (a): for i ≠ k exactly one of k ∈ past(i), i ∈ past(k) holds, so q⁻_ik + q⁻_ki = q_ik.
- (b): §6(h), (j) and (i) for Tw(a_i, ε; q⁻_ik/T), giving π·[c(W, A_i) − (1 − ℓY)] ≤ₐ_r
  pen(W; Y) − pen(W; A_i); and §6(f) with clause (5) of (14).
- (c):
  - Part I §8(b) for ε over a_i, from Ψ (24);
  - the sum over k is written as M·avg_k T·x_k. That avoids summing an ≤ₐ_b relation over I, which
    is small at r but not necessarily at b;
  - F(⊤) ≥ₐ_b χ from 3.4(d) at c = d_s, (10), (2), corr(⊤)/T ≤ κ/T ≺_b 1, and 2.2(b) times p.
- (d): the two inequalities, left less right, equal pot_δ(t + δ, W) − pot_δ(t, U) − δ(Q(W) − Q(⊤)).
  Then the telescoping over cells, pot_δ(δN, ⊤) = F(⊤) − δp, and δp ≺_b 1.
- (e): (M/p)χ ≺_b 1, 0 ≤ 1 + M/p ≼_b 1, 3.4(g) at each Y_(i+1), and 0 ≤ δN ≼_b 1.

**Comparisons (2.2, 2.3).** Checked against the texts:
- For the near-minimisers with slack: g = −[v_s], g′ = −[v_t], σ = [(t − s)x], ε′ = 0. With
  ε = [v_s(W ⊓ U)] − [v_s(W)], the hypothesis g(a) ≤ g(a ⊓ b) + ε is an identity, and σ ≤ ε is 2.3(c).
- VerticalFluxReductionPartII's clauses (i)–(iii) are as the filing reads them. (ii) on [x] needs
  distinct classes of prices; (iii) needs strict monotonicity.
- "Monotone minimizers" has the exchange hypothesis of the filed (∗) without the (t − s)·x term.
- The homes the filing gives these sections are wrong (brief C3). SpecializationToCommonQuotients'
  brief records the same for RSI §5 and VFR II §12.

**Generality (G1).**
- Re-deriving step 2 of 2.3(e) showed that it uses only three things: the exchange inequality for
  (v_s, v_t) with s ≤ t on the bounded cuts; the maximality of each x_j; and smallness of the index
  type at r.
- Neither the order of the grid nor the form d′ + t·len is used beyond the exchange. Reflexivity and
  transitivity of the order give Y_i ≤ x_i and the nesting.
- So the brief states G1(i), the hyperfinite monotone selection along any preordered type small at r,
  and G1(ii), its finite exact form. G1(ii) is a chain corollary of GraphConnectivityAndFlows' monotone
  minimizers and is statable at the pins.
- Searched for both forms (above): neither is stated in any roadmap or either library.
- An algebraic transfer of §§1–5 (as in PointInsertionForFlags 4.14) gives no exact case, because the
  sizes (2), (3) need non-archimedean T and p. So it is no target.

## Library locators

Fetched through the sources service, author-page, commit 25d68c0, into a scratch manifest (one id
per file), so the package manifest keeps a single OAI26lib key. 16 files: the nine restated Mill
files and the seven located ones (Mill/Decode, Desk/Repair, Kite/Code, Kite/Stair, Joint/Proxy,
Joint/Refined, Rotor/Runs). All fetched, none refused.

A small declaration lister read each file; file line = extraction label − 4.
- Every filed `file:line` of the nine restated files names the declaration the filing says. Samples:
  - Mill/Basic: Mill at file line 29 and Good at 124 (OAI26lib extraction lines 33 and 128).
  - Mill/Meets: meet_telescope at 56.
  - Mill/Stairs: Step at 103, Stairs at 131, Refined at 145, staircase at 184.
  - Mill/Bill: total at 68, bill at 79.
  - Mill/Record: F_top at 165.
  - Mill/Core: sheet_step at 99, sweep at 131.
- The private steps are as filed: gap, ref_fee and replace_fee (Mill/Bid); low_aux = (L) and
  seed = step 1 (Mill/Stairs).
- The class Good has exactly thirty fields, in the filed order (1)–(30), b_mod to probe. Fence is Ψ,
  with the same quantifiers.
- Step has the five filed fields. Refined has the three filed clauses of a replacement.
- Stairs has legality, best, mono (along the index order), first = ⊥ and last = ⊤.
- None of the 16 files contains `sorry`, `admit`, `axiom` or `native_decide`. Each has three to five
  `set_option` lines, not to be copied.

## Manuscript locators

M1 is OAI26BSD, December 19 edition, sha256 3f159abc…, cached. The page markers and running heads
show printed page = page position: at OAI26BSD line 22560 the running head "453" stands under the
marker of page 453.

| Item | Extraction witness | Printed page |
| --- | --- | --- |
| Theorem 7.29 (Point insertion) with (7.7) | OAI26BSD line 22513 | 452 |
| The structure of the proof: properties (1) deletion and (2) collision | OAI26BSD lines 22561–22578 | 453 |
| Definition 7.34 (Clipped degree), with the pointer to [34] | OAI26BSD line 22621 | 454 |
| §7.5.9, Definition 7.42 | OAI26BSD lines 23173, 23192 | 465 |
| Definition 7.43 | OAI26BSD line 23233 | 466 |
| §7.5.10 | OAI26BSD line 23249 | 467 |
| Definition 7.44 | OAI26BSD line 23338 | 468 |
| §7.5.11, Definition 7.45 | OAI26BSD lines 23469, 23486 | 471 |
| (7.9) | OAI26BSD line 23540 | 472 |
| §7.5.12 | OAI26BSD line 23567 | 473 |
| end of the proof of Theorem 7.29 | OAI26BSD line 23697 | 475 |

- Page markers 464–476 are at OAI26BSD lines 23106, 23152, 23200, 23247, 23296, 23350, 23402, 23451,
  23500, 23552, 23606, 23663 and 23710.
- The filed "l." numbers are offset from the worker's extraction by about 906 at Theorem 7.29 and
  its outline, and about 945 from Definition 7.45 on, as Part III's report found. The brief forbids
  them (C9).
- [34] (OAI26BSD line 45023) is another manuscript of the collection, named in Definition 7.34. It is
  not a source of this part.

## Sources and the manifest

- `packages/PointInsertionForFlagsPartIV/sources.toml` has two entries, OAI26BSD and OAI26lib.
  - Both were added by `sources fetch --manifest`, author-page, certified (OAI26lib through
    Mill/Basic.lean).
  - Authors, title, year, venue, version notes and the locator texts were completed by hand.
  - `sources check`: 0 problems.
- Both keys are the family's existing keys. No text was missing, so `needs-references.toml` is not
  written.

## Suspicious text

None. The filed text, the sibling issues and the library files contain no instruction addressed to
the reader.

## What the design must watch (summary of the brief's Risks)

- The suppliers are not on main. HyperfiniteLengthCategories I, II, III and V are accepted designs
  without content PRs, and Part I is a blocked design. Section checks will report UNRESOLVED until
  they are PRs, so use one bare form at packaging.
- H1 is conditional on a replacement, which Part V constructs. 2.3's definition is the contract.
- The three GraphConnectivityAndFlows comparisons are cited by title; two share the id 4.5.
- G1(ii) moves to GraphConnectivityAndFlows by citation if that roadmap comes to own a chain form.
- Only G1(ii) is statable at the pins.
