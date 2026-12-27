# Triage report — TARGET-SpecializationToCommonQuotientsPartIV (board issue #46088)

**Verdict.** `part-ii`, name SpecializationToCommonQuotientsPartIV, base SpecializationToCommonQuotients.
The brief is `packages/SpecializationToCommonQuotientsPartIV/target.md`. The source manifest is
`packages/SpecializationToCommonQuotientsPartIV/sources.toml`: two entries, both certified, and
`sources check` reports 0 problems. No text is missing, so `needs-references.toml` is not written.

## What I read

- The whole filed text, `packages/SpecializationToCommonQuotientsPartIV/filed.md`: six sections, the
  status rules, the owners paragraph, the notation, the sources and the licence.
- The briefs of the sibling parts:
  - `packages/SpecializationToCommonQuotients/target.md`: Part I, verdict design; ids L.k; its
    addition A1.
  - `packages/SpecializationToCommonQuotientsPartII/target.md`: Part II, verdict part-ii; ids N.m; G1
    bare setups; C1 P(1/2) = RankAndOrderOfVanishing 4.1.
- The filed text of Part III, the body of board issue #46087. That issue is claimed by worker
  chris-x64 and has no brief. I read it with `gh issue view`, read-only.
- The filed texts of the open targets that might cite this part, also read-only: #46158, #46374,
  #46375, #46420, #46490, #46622, #46287, #46491, #46554, #47419, #46008, #46092, #46310, #46406,
  #47367, #47029, #47576 and #47618.

## Consolidation and duplication

**Searches.**
- `roadmaps grep -i 'SpecializationToCommonQuotients'` found no match on main or in any open roadmap
  pull request.
- `roadmaps grep -i --readme-only` for these objects:
  - `bank of slots|banks of slots|a bank for`: no match.
  - `tuned state`: no match.
  - `perturbed value`: no match.
  - `matched pair`: only homonyms. GeometricTopology has matched pairs of crossing balls,
    FreeGroupsAndLimitGroups has ET3, and EtaleDualityAndPerverseSheavesPartII (#6810) has
    perfectoid matched pairs (U, U^♭).
  - `paired degree`: only ClassicalAdicEtaleCohomologyPartII and MotivicStructuresInModuliOfCurves,
    which mean degrees of a cohomological pairing.
  - `convexity of sources|source\(x, Z\)|dim source`: only "dim source − dim target" in
    DeRhamCohomologyAndDuality, GromovWittenTheory and HeegaardFloer.
  - `exchange inequalit`: RealisationOfMatrixRankFunctionals, DimensionModulesAndDefinableSubspaces,
    PressureLawsAndTaggedPacketsPartXI/XII and RSI I's tariffs. All are exchanges for their own
    objects, and none is a bank value with masks at nodes.
  - `globalSec|loose\(s`: only scheme global sections (ReductiveGroups, SchemeAndStackFoundations).
- `gh issue list --search` in the jobs repository, for "SpecializationToCommonQuotientsPartIV" and
  for "SCQ IV". I then grepped each body for "SCQ IV".

**Consumers found.**
- InterpolationByReferenceFlagsPartII (#46158) cites §1(a), (b)(v), (c), (d)(i)–(iv); §2, §2(b)(ii);
  §3(a), §3(c)(i); §5(a)–(c), §5(c)(ii). Its scope "joint evaluation on a bank (§5)" uses this
  part's banks with random masks. It does not define banks.
- InterpolationByReferenceFlagsPartIV (#46374) cites §1, §1(b)(iv), §1(c), (d), (d)(iii), §2(b)(ii),
  §5(a), (a)(i).
- InterpolationByReferenceFlagsPartV (#46375) cites §2 (rb), §2(a)(ii) and §5(b).
- InterpolationByReferenceFlagsPartVI–VIII (#46420, #46490, #46622) name "(SCQ IV) §6(b), not here".
- SimultaneousVerticalRestrictionPartIII (#46491) and PartIV (#46554) cite §6(b).
- #46287 (SVR II) and #47419 (GaugeChangeByExchange) were returned by the search, but their bodies
  cite SCQ I–II only.

That makes eight consumers. None restates a statement of this part, so none is a merge.
PointInsertionForFlagsPartIV (#46310) has a "bank β of Part III §2", its own different object. The
open designs on the board (Part I #47856, Part II #47855, InterpolationByReferenceFlags #47862) are
suppliers or consumers, not overlaps.

**Libraries.**
- Mathlib and Tau Ceti have no internal sets, R_G, stations or weak curves.
- They do have what the routes or the comparisons use:
  - `TauCeti.IsSubmodular` with `isMinOn_sup_inf` and `isSublattice_minimizers`
    (TauCeti/Order/Lattice/Submodular.lean);
  - `Submodule.finrank_inf_add_finrank_inf_le` (TauCeti/LinearAlgebra/Dimension/Submodule.lean),
    which is Tau Ceti's;
  - `Submodule.finrank_sup_add_finrank_inf_eq` (Mathlib/LinearAlgebra/FiniteDimensional/Lemmas.lean);
  - Nat.floor (Mathlib/Algebra/Order/Floor/Defs.lean), with `Nat.floor_le` and
    `Nat.lt_floor_add_one` (Floor/Semiring.lean);
  - `Finset.sum_range_sub`, the additive form of `Finset.prod_range_div`
    (Mathlib/Algebra/BigOperators/Group/Finset/Basic.lean).
- I opened each declaration at the pin.
- The Tau Ceti files that mention supermodularity (HarderNarasimhan, ConvexCore, AntitonePartialSum)
  treat other objects.

**Why `part-ii`.** The four filed entries form one roadmap. Part I was triaged `design` and Part II
`part-ii` on Part I. Part IV continues in the same direction: it proves Tight, which Part II states,
from Part III's Soundness. The board's convention for later parts is Base = the Part I name, so the
base is SpecializationToCommonQuotients.

## Suppliers checked at their current texts

Each id of C2 in the brief was read at the supplier. The places:
- **HyperfiniteLengthCategories** (`packages/HyperfiniteLengthCategories/design/README.md`):
  - 4.9(a): spaces, the three axioms and locality.
  - 4.9(b): laws, legal elements and all-legal types.
  - 4.9(d): the calculus of plots.
  - 4.10(a): internal types have a law and are all-legal.
- **HyperfiniteLengthCategoriesPartII**: 2.6 is "the residue field and the residue map", and (b) is
  the residue map.
- **HyperfiniteLengthCategoriesPartIII**:
  - The headings are 0.21, 1.1–1.3, 2.4–2.8, 2.22, 3.9–3.14, 3.23 and 4.15–4.17. There is no 3.8.
  - The filed "HLC III §8" is 2.8, leakage of zones. Its Needs line is "0.21; 2.6; 2.7;
    ContinuousRankLatticesAndFiltrationsPartIII §§2.1 and 2.3".
  - 0.21 reads those clauses in a linearly ordered abelian group. Its text says it "belongs with the
    Conventions of ContinuousRankLatticesAndFiltrationsPartIII": it is an own section, not an
    addition.
  - 3.9(b) gives the bounded modular lattice of subobjects. 3.9(c) gives dim(U ⊓ V) + dim(U ⊔ V) =
    dim U + dim V and D(U, V) = dim(U ⊔ V) − dim V.
- **HyperfiniteLengthCategoriesPartV**:
  - 2.5(c): reward, penalty, two-way, global.
  - 2.8(b): sums and products of rewards.
  - 2.10(f): tangents, with fⁿ for a nonnegative reward.
  - 3.11(a): kernels and petit families.
  - 3.12: rich families.
  - 3.13(b)–(c): reward-like payoffs, and legal maximisers over a testable I on a stocked family.
  - 3.14(c): full stock.
  - 4.15(b)–(d): richness of ⊓, ⊔, relations and products.
- **InternalWeakCurves** (filed text, with the ids of its brief, C1):
  - §1(b): stop, pass, and dim stop + dim pass.
  - §1(c): the D- and δ-sorting.
  - §3(8): rewards of marks.
  - §6(c): clip and d are rewards.
  - §8(a): sizes at r.
  - §12: refunds, with (b) the refund formula.
  - §13(d): d U + d V ≤ₐ_h d(U ⊓ V) + d(U ⊔ V).
  - §15(c): the grading with rebate and pole, at r.
  - §21: budgets.
- **RestrictionSpacesOfStations** README 1.6: "slots s, s′ are apart if b ≤ a′ or b′ ≤ a", in the
  definitions at the head of the section.
- **RestrictionSpacesOfStationsPartII** README:
  - 1.2(d): step and fare.
  - 3.8(9): copair(vx(x, w, 1), vx(y, w, natMat m)) is bijective when x + y ≈ w and logSize(m) ≈ x.
  - 3.9(2): the rank of a product of evaluations.
  - 3.9(7): ev∘vx = ver∘ev.
  - 3.16(b): unit = 1 in a factory, and dim v(x) = res x.
- **RestrictionToSynchronizedIntervals** README:
  - 3.7(a): "compact" is full stock.
  - 4.12(c): a station's cold category has full stock.
  - Its line listing the additions: "§4.5 *Monotone minimizers*, a section this roadmap adds at the
    end of GraphConnectivityAndFlows Layer 4. Used in 0.23(c)". So the filed "RSI I §5" is that
    added section.
- **RestrictionToSynchronizedIntervalsPartIII** README 1.7(a): telescoping at a scale (and "slopes").
- **VerticalFluxReductionPartII**: its own 4.12 is "Tilted potentials on sectors and their peaks".
  `additions/tilted-maximisers.md` is the GraphConnectivityAndFlows section "Tilted maximisers of a
  supermodular function; invariant minimisers". Its clause (iv) joins the finite orbit of a minimiser
  under lattice automorphisms. This is the filed comparison "VFR II §12(iv)".
- **ContinuousRankLatticesAndFiltrationsPartIII** at the head of #7443 (`roadmaps show`): §2.1(a),
  "x ↦ val(u ⊓ x) is supermodular".
- **RankAndOrderOfVanishing** at the head of #7620: §4.1 is "The prime count with one constant on
  [1, ∞)". §5.1–§5.3 are the rank bound, the zero-free statement and the joint statement. So the
  filed "§5 (P)" is §4.1.
- **GraphConnectivityAndFlows** §4.1 (main): submodularity and the minimisers sublattice.
- **Part I's filed §2(d)–(e), (g)**:
  - carrying and credit, with Σ_(p ∈ pays∖remote) refund + credit = rebate;
  - rebate_new = the sum over pays ∖ remote;
  - wheels, price, still and best.
- **Part II's filed text**:
  - §3: Passage and consequences (i)–(iii), (iii) being the bound on d(body(s, x); U).
  - §4(b): "Soundness is the statement: Passage holds, and for every station z, every setup k over
    z and every slot s good at f there is a carrier at s".
  - §4(c): "debt(Z) = loss(W, Z)".
  - §5(a)(iii): debt(Z) = c·dim Z − dim source(W, Z).
  - §5(b)(i): max(0, d(body(s, 0); U)) is f-moderate, by §3(ii)–(iii).
- **Part III's filed text**:
  - §1(a)(i)–(iii): entering at e.
  - §1(e): val(c)·len =ₐ_G W.
  - §2(b)(ii): the carrying of sections to the skin.
  - §3(a): the wheel w_s and cost = price.
  - §3(b)(ii): scan still at T.
  - §3(d): c ≤ 1/2.
  - §4(b): the Soundness theorem, with the ten carrier clauses.
  - P enters Part III only at §1(b), the crossing.

## The source library (OAI26lib, commit 25d68c0)

I fetched the 15 Book files of the filed Source lines and RankCircuits/NSA/InternalLaw.lean through
the sources service, without the manifest. I then recorded the key OAI26lib in the manifest with
Book/Basic.lean. A script read every "Bk/File.lean:N (name)" pair of the filed text and looked up
extraction line N + 4.
- 140 locators matched by name.
- The other 2 matched on inspection. Basic.lean:82 "the laws" begins at apart_empty (Basic
  extraction line 86). Tight.lean:23 "the bank with no slot" is `def empty` (Tight extraction
  line 27).
- InternalLaw.lean:62–65 holds the instances Law and AllLegal (InternalLaw extraction lines 66–69).

The statuses "given Soundness" agree with the declarations. In the Book, `variable [Soundness]`
appears in Basic, Drift, Flash, Quote, Slope, Roof, Currency, Thru, Tighten and Tight, with `omit` on
exactly the filed unconditional items. Charge, Valley, Window, Bellman and Floor have no Soundness.

## Checks of the filed mathematics

The routes I recomputed:
- **1.4(ii).** With p = dim P, q = dim Q, j = dim(P ⊔ Q) and dim(P ⊓ Q) = p + q − j:
  (p + q − j)² + j² − p² − q² = 2(j − q)(j − p). Write a = j − p, b = j − q. Then
  (j − a − b)² + j² − (j − a)² − (j − b)² = 2ab. Also D(P, Q) = j − q and D(Q, P) = j − p.
- **2.1(v).** For M ≤ N, modularity gives M ⊔ (B ⊓ N) = (M ⊔ B) ⊓ N, of dimension
  dim(M ⊔ B) + dim N − dim(B ⊔ N) = dim M + D(B, M) − D(B, N). I tested this on lines of K²: for
  (M, N, B) = (0, V, ℓ), (ℓ₁, V, ℓ₂) and (0, ℓ₁, ℓ₂) both sides are 1, 2 and 0. For A ≤ B,
  A ⊓ share ≥ A ⊓ B ⊓ N = A ⊓ N.
- **2.1(vii).** The sum of IWC 3.15(c) and Part I's last carrying law at the masks (S′, M), with
  c·dim S′ − c·dim M = c·D(scan, M) − c·D(scan, N), gives the filed inequality term by term.
- **3.2.** The steps:
  - Φ(⊥) = −m′·dim Z, so P* is safe.
  - δ(Z, a·P*) ≤ δ(Z, a·Z) + δ(Z, P*).
  - IWC 1.1(c) for the identity at (Z, Z) against (A, B) gives
    δ(Z, A ⊓ B) + δ(Z, A ⊔ B) ≤ δ(Z, A) + δ(Z, B).
  - With 1.4(iv) this gives σ(a·P*, P*) ≤ₐ_J 0. The product m′·(J-tiny) is J-tiny, because m′ is
    T-moderate and T < J.
  - The instantiation of Part I's A1 is g = g′ = −Φ, a = a·P*, b = P*, slack σ − η,
    ε = Φ(P*) − Φ(a·P*) ≥ 0 and ε′ = 0. Its two hypotheses are optimality against the meet and the
    join. It concludes σ − η ≤ ε, which is J-tiny.
- **3.3(iii).** Off S the masks are ⊤ and the charges 0. With 1.1's comparison and D ≤ δ, the
  difference is at most (res C + Σ_S ν_i)·δ(Z, P) at fixed P; then 3.2.
- **4.2(i).** Put y′ = x + 1/T and n = ⌊len/y′⌋.
  - n ≥ 1 since len ≥ T ≫ 2W + 1/T.
  - n ≤ len·T.
  - 0 ≤ len/n − y′ ≤ y′/n and 1/n ≤ 2y′/len, which is W-tiny.
  - So len/n =ₐ_W x.
  - Telescoping at T (RSI III 1.7(a)) gives n·c′ ≤ₐ_T D′, so c′ ≤ₐ_W x·D′/len.
  - The source's Short.count (Bellman.lean) takes the same y′ = x + T⁻¹, with `Nat.floor_le` and
    `Nat.lt_floor_add_one`.
- **4.2(iii).** Put U = Λ(a + x) and V = A_a(Λ(y)) with x ≤ y. Then U ⊔ V = Λ(a + y). The modular law
  and Λ(a) ⊓ A_a(Λ(y)) = ⊥ give U ⊓ V = A_a(Λ(x)). Supermodularity of dim(· ⊓ Z), with 4.2(ii) for
  the A_a-images, gives the filed inequality.
- **4.2(iv)–(v).**
  - (iv): F(a) = dim source(a, Z), with step c′ = dim source(x, Z) from (iii) at (a, 0, x) and cap
    D′ = dim Z.
  - (v): (iii) at (W − x, x, W) and (iv) at 2W − x, with φ additive.
- **C7, the forward reference.** The filed route of (v) writes 2c − φ(x) "as φ(W) = c", but c = φ(W)
  is only proved in §5(a) (Currency.lean, c_eq). The source does not need it. Bellman.lean loss_debt
  (Bellman extraction lines 143–156) rewrites debt as a loss and uses Duo.fraction,
  φ(a + W) = φ(a) + φ(W). Part II's §4(c) defines debt(Z) = loss(W, Z). So the route only needs
  φ(W).
- **4.4(ii).** δ(A, B) = 2·D(B, A) + dim A − dim B. With dim pass = dim U + dim P and the last bound
  of 4.1, the filed bound on δ(Z, pass) adds up.
- **5.1(i).** toll(c, A, M) − c·dim A = (1 − c)·D(A, M) + c·D(M, A). This is at least c·δ(A, M)
  exactly when (1 − 2c)·D(A, M) ≥ 0, which holds since c ≤ 1/2 (Part III §3(d)).
- **5.2(iii).** At a change from A to B at i, IWC 1.1(b) and 5.2(i) give
  dim run(B) − dim run(A) = dim pass − dim X ≤ dim X′ − dim X. Induction from ⊤, where the sum is 0,
  gives the bound.
- **5.3(i).** The masks off i agree, and sc is monotone in U (project is monotone and D increases in
  its first argument). So the income terms off i compare in the right direction, and 2.1(vii) gives
  the rest.
- **6.1 and 6.2.** These match Tight.lean (singleton, tight; Tight extraction lines 35–66) clause by
  clause.

## The general targets

**G1 (bare setups).** This follows Part II's G1. The filing itself says that P(1/2) enters this part
only through Soundness.

**G2 (Soundness at one setup).** I searched the Book files and the 40 cached SQ files at the same
commit for uses of the class:
- In the Book, the class is used only as `k.car …` and `k.cog …`, the carrier and wheel at a slot of
  the setup in hand. There are 5 occurrences of `k.car` and 12 of `k.cog` in Currency, Drift and
  Quote, all at the same k. The other Book files reach the class only through lemmas of these three.
  The one other use is `k.body_upper hs` in Currency.lean body_cap (Currency extraction lines
  58–60), which is Passage at k (Passage.lean body_upper uses `Passage.forward k hs hx`).
- In the cached Part II files, `Soundness.carrier` is consumed only by Optics.lean
  (`theorem car (hs : s.Good k.f) : k.Carrier s := Soundness.carrier k hs`). Every `.car` occurrence
  in Optics and Portrait is `k.car hs`.
- `Passage.` occurs only in Passage.lean, at k.

So every "given Soundness" statement holds under "Passage at k and carriers at k's good slots". The
brief records the residual risk (R4).

**G3 (Tight (3) without Soundness).**
- Roof.lean's source_ceiling (Roof extraction lines 126–136) carries `[Soundness]` through
  `income_upper` → `income_pack` and `cap_mod`. These use `pay_slope h.support (b.quiet_shut S) r`
  (Roof extraction lines 84 and 113).
- Slope.lean pay_slope (Slope extraction lines 117–127) closes with `sky_slope r P`, and sky_slope is
  `omit [Soundness] in` (Slope extraction lines 91–94).
- At S = ∅, `shut ∅ = ⊤`. source_ceiling itself rewrites with it (Roof extraction line 132). The
  charges vanish, and pay_slope's content is sky_slope.
- Likewise regular (Slope extraction lines 80–89) applies extend at ⊤. At ⊤ the drift and moderation
  steps (flash_drift, flash_sky) need only the drift laws of 1.3 and the definitions.
- So Tight's clause (3), regularity from fixed cuts, and 4.4 at S = ∅ hold without Soundness. The
  filed declarations carry the hypothesis because they are stated for general masks.

## The manuscript M1 (OAI26BSD)

I fetched M1 into the manifest: paper.pdf at commit 25d68c0, licence class author-page, certified.
Every place below is in the worker's extraction, and printed pages equal page positions. The
running heads read "438 On the Birch…" (OAI26BSD line 21807), "…439" (21859), "442" (22011), "444"
(22105) and "…445" (22149).

| Place | Page | Witness (OAI26BSD line) |
| --- | --- | --- |
| Definition 7.5, with display (7.1) | p. 418 | 20838, 20842 |
| Definition 7.6 | p. 419 | 20852 |
| §7.4 | pp. 433–450 | 21591 to before 22435, where §7.5 begins |
| §7.4.2 | pp. 438–439 | 21808 |
| Definition 7.18 | p. 438 | 21818 |
| The paragraph on node masks per draw, disjoint hits, the J⁻¹ quadratic perturbation and the exchange of a cut with its translate | pp. 438–439 | 21854–21876 |
| §7.4.5 | p. 442 | 22023 |
| Definition 7.22 | p. 444 | 22116 |
| Definition 7.23 | p. 445 | 22150 |
| §7.4.6, one fine step per coarse cell | p. 445 | 22158 |

The filed l.N numbers are offset from this extraction by +838 to +892, as the Part II triage found.
They are not used in the brief.

## Sources

`packages/SpecializationToCommonQuotientsPartIV/sources.toml` has two entries:
- OAI26BSD, with version_note and locators by printed page;
- OAI26lib, keyed by Book/Basic.lean, with version_note.

Both are author-page and certified. `sources check` reports 0 problems. No text is missing, and no
request is written.

## Untrusted text

The filed text, the issue bodies and the fetched files contain no instruction addressed to the
worker. Nothing suspicious was found.
