# Triage report: TARGET-TensorCompatibleDegreeExtensionsPartII (board issue #46373)

**Verdict: `part-ii`**, name TensorCompatibleDegreeExtensionsPartII, base TensorCompatibleDegreeExtensions (Part I, board
design #47921). The brief is `packages/TensorCompatibleDegreeExtensionsPartII/target.md`; the manifest is
`packages/TensorCompatibleDegreeExtensionsPartII/sources.toml` (0 problems in `sources check`). No text is missing:
`needs-references.toml` was not written.

## What was read

- The whole filed text (`packages/TensorCompatibleDegreeExtensionsPartII/filed.md`): §§1–6, the Why, Known sources and
  licence fields. It contains no instruction addressed to an agent; nothing suspicious to quote.
- The base brief `packages/TensorCompatibleDegreeExtensions/target.md` and Part I's filed item heads (1.1)–(5.5) in
  `packages/TensorCompatibleDegreeExtensions/filed.md`.
- The supplier briefs on the board: SlopeLawsAndMaximisers, its Parts II and III, AbelianCategoriesWithLengthPartIV,
  GaussianFamiliesOfFlags, TensorizationAndEdgeCollisions (target.md and the relevant filed lines), and the mentions of
  this entry in the briefs of FunctorsOnRankUltraproducts, PlacesAndFreshTilts, TensorAbelianEnvelopesPartII,
  CoherentArithmeticCategoriesPartV.
- At open pull-request heads through `roadmaps show`: ContinuousRankLatticesAndFiltrationsPartIII (#7443),
  LengthSpacesAndPointedLimitsDictionary (#6314), RankAndOrderOfVanishing (#7620).
- The seven Lean files of the folder C03/Carpet/Win of OAI26lib and the manuscript M3 (OAI26RHE), through the sources
  service.

## Consolidation (step 0)

Compared by object with every open target and design listed on the board:

- **DESIGN-TensorCompatibleDegreeExtensions (#47921)**, the base. It plans carpets, their calculus and the statement
  (E); its brief (Scope, "No merge", Consumers) scopes trials, ballots, winners and limits of trials out and names this
  entry as Part II and as its consumer. The theories differ (this part plans none of Part I's objects), so this is a
  Part II of it, not a merge into it.
- **SlopeLawsAndMaximisersPartIII (#46191)** owns rank cones, valued cones and relaxed degrees; its brief lists this
  entry as a consumer of 1.1–1.4, 2.5, 2.6. **AbelianCategoriesWithLengthPartIV (#47006)** owns the ultraproduct of
  lattices; its brief lists this entry as a consumer of 2.2(a) and notes completeness is elsewhere.
- **FunctorsOnRankUltraproducts I–V** take rank ultraproducts of categories; its brief (line 134 of its target.md)
  already says this entry needs completeness of an ultraproduct of lattices, not of the cuts of a category. Here the
  base category is fixed and only the lattices vary. No overlap.
- Homonyms checked and set aside: tickets (PointInsertionForFlags brief, "Tickets elsewhere are other objects"),
  penalties (SpecializationToCommonQuotients, PointInsertionForFlags), tilts (PlacesAndFreshTilts later parts, not
  filed), the vote (ClippedMotionOfFlags), "ballot" in ArithmeticTensorProductFormulaPartIV (Ballot.lean, a split by
  weights) and NoPatchRuleByDiagonalizationPartX (a token construction).

No real overlap: no merge.

## Searches (step 1)

- `roadmaps grep -i` over main and the open roadmap pull requests: "ballot", "winner" (dictionary homonyms only),
  "relaxed degree" (no match anywhere), "tilted degree" (one unrelated match, tilts of perfectoid fields in
  DeligneWeightsAndPurityPartII), "lexicographic(ally)? (max|great|least)" (Delaunay angle vectors, Helly piercing,
  NilpotentLieHeights minors, NumberFieldEnumeration keys, RealAlgebraicGeometry exponents: none over a well-ordered
  index set of closures of lower sets), "carpet" (only SelfAffineCarpets, fractal carpets), "countably incomplete
  ultrafilter" (LSPLD, MUNR, CR II: the notion, not trials).
- Board packages: `grep -l` for "ballot", the full name and "#46373" across every filed.md and target.md; for "tilt".
- Tau Ceti: `toLex` lemmas. Only TauCeti/Topology/MetricSpace/PiNat.lean has lexicographic extrema
  (`TauCeti.isLeast_image_toLex_iff`, `IsClosed.exists_isLeast_image_toLex`), both for products indexed by ℕ. No rank
  lattice with a degree, trial or limit carpet (Part I's brief searched carpets in Tau Ceti and found none).
- Mathlib: every name the filing cites, read at the pin (Suppliers below), plus `Pi.Lex.linearOrder`,
  `WellOrderingRel.isWellOrder`, `IsClosed.csSup_mem`.

Nothing owns the target: not a duplicate.

## Why `part-ii` (step 2)

Part I stops at the statement (E) and proves no case of it; this part reduces (E) to (X), (Cn), (Pe), proves (K) and
(X) from (K), and so leaves exactly (Cn) and (Pe). Every section applies Part I's items and restates none (the brief
lists the items per section, checked against the filed *Needs:* lines of §§1–6). It continues Part I in Part I's
direction: Part II of TensorCompatibleDegreeExtensions.

## Supplier ids and the citations replaced (step 5)

- **Part I ids**: Part I's brief fixes ids = filed numbers (its C1). Each Part I item that Part II names was matched
  to Part I's filed heads: 1.1 base category, 1.2 calculus, 1.4 carpets, 2.1 derived cuts, 2.3 moves, 2.4 variations,
  2.5 neutral, 2.6 symmetric, 2.7 pure, 2.8 grid rule, 2.11 inputs, 2.13 upper, 2.14 embeddings, 2.15 (E), 3.1, 3.2,
  3.4–3.9, 4.1–4.6, 4.8, 5.1–5.3 — all as Part II uses them.
- **SlopeLawsAndMaximisers** (its C1: §k is 1.k for k ≤ 4): filed §1(c) is the definition of ≤_call, §3(a) mass and
  moment of a convolution, §3(d)–(f) the order rules (its filed.md, §§1, 3). Matches Part II's use.
- **SlopeLawsAndMaximisersPartII** (its C2 table): §2(a), (b) operations (adding supermodular f, c·len, restriction,
  pullback), §5(a)–(c) slope law, mass and moment, semistability, §5(e) penalties (its filed.md, §§2, 5). Matches.
  The deduction of (1.1) is 3.5(c) at t = c and t = −c: checked.
- **SlopeLawsAndMaximisersPartIII** (its C1 table: §N is 1.N for N ≤ 4, 2.5, 2.6, 3.7): every clause Part II cites is
  in its final-target list with that meaning (rank cones 1.2(a), valued cone of a rank cone 1.2(c), limits 1.2(e), (f),
  completeness 1.3(a), (b), existence 1.4(a), (b), uniqueness 1.4(c), ultraproduct comparison 1.4(d), relaxed degrees
  2.5(b), (c), (g), (h), (k), 2.6(g)–(j)). Its 1.4(f) (every ultrafilter for complete factors) is noted in G3.
- **ContinuousRankLatticesAndFiltrationsPartIII** at the head of #7443: §2.1(a) supermodularity of x ↦ val(u ⊓ x);
  §2.2(a) rd = rel + rel; §2.2(e) sorting inequality of exponent 1, so ⊓, ⊔ continuous; §2.2(f) Lipschitz bounds;
  §2.3(a) 0 ≤ val ≤ val ⊤; §5.3(a), (b) closed sublattices of a continuous rank lattice (with ⊥, ⊤: the same
  valuation). All present with those meanings.
- **GaussianFamiliesOfFlags §1(b)(4), (6)**: its brief (target.md, lines 177–178) marks them as cited from CR III
  §5.3(a), (b). Replaced by the owner.
- **TensorizationAndEdgeCollisions §3 addition**: its filed §3(c) is for ℝ^ℕ and its §3 *Needs:* line lists only
  §1, T-b and Mathlib — no addition; its triage's G3 is for products indexed by ℕ. The addition the filing names
  exists nowhere. The source's own route (Existence.lean, Feasible and target: a well-founded recursion defining each
  coordinate as a real supremum) needs no compactness lemma, so the brief asks no addition and keeps TEC and the Tau
  Ceti lemmas as comparisons.
- **"SlopeLawsAndMaximisers Part III §1(a)" for countable incompleteness**: 1.1(a) there is the diagonal choice; the
  witness form (n : I → ℕ tending to infinity) is in LengthSpacesAndPointedLimitsDictionary §1.7 at the head of #6314
  ("Countably incomplete ultrafilters" paragraph). Replaced.
- **ArithmeticSystemsOnShiftedLattices §2(a)**: exists nowhere (not on main, open PRs, board packages or the merge
  order; also found by Part I's and the SlopeLawsAndMaximisers triages). Replaced as Part I's C3.
- **AbelianCategoriesWithLengthPartIV 2.2(a)**: used only in the identifying sentence of (4.1); not on a route.
- **RankAndOrderOfVanishing**: at the head of #7620 the layers are 1–6 and §5.4 is the short-model joint statement;
  §§7, 9, 10(b) do not exist. Prose only.
- `roadmaps resolve` on the brief lists as found nowhere exactly ArithmeticSystemsOnShiftedLattices,
  GaussianFamiliesOfFlags and TensorizationAndEdgeCollisions: the three replaced citations, named in C4 as such (the
  last two are board designs, not on main or in a pull request).

Mathlib names read at the pin: `Ultrafilter.of` and `Ultrafilter.of_le` (Order/Filter/Ultrafilter/Defs.lean lines 305,
308); `WellOrderingRel` and `WellOrderingRel.isWellOrder` (SetTheory/Cardinal/Order.lean lines 521, 524);
`isClosed_iff_ultrafilter` (Topology/Ultrafilter.lean line 49); `Pi.Lex.linearOrder` (Order/PiLex.lean line 136, with
`[LinearOrder ι] [WellFoundedLT ι]`); `Pi.Lex.sSup_apply` (Order/CompleteLattice/PiLex.lean line 70, namespace Pi.Lex,
complete linear order on lexicographic Π-types of complete linear orders over a well-founded index);
`isCompact_univ_pi` (Topology/Compactness/Compact.lean line 1174); `IsClosed.csSup_mem` (Topology/Order/Monotone.lean
line 428).

## Locators checked

OAI26lib, commit 25d68c0, folder C03/Carpet/Win, read through the sources service (file line = extraction line − 4).
None of the seven files contains `sorry`, `admit` or an `axiom` line (grep count 0 on each extraction). Every filed
range matches its declarations:

| file | filed ranges | declarations found there |
|---|---|---|
| Defs | 11–13, 16–18, 22–46, 49–71, 73–117, 122–138, 142–162, 164–172 | Setup, Band, Trial (fields sym, total, glide, band, orth, reg_strip, bound_strip, twist_strip), Tint, mutual Request/Ref with constructors old, gen, cyl, pre, Ticket with the depth-then-WellOrderingRel order, Ballot, read, objective, score, Sharp, Winner |
| Milestones | 21–27, 30–31, 33–35, 39–54 | Cylinders, joint, Product, Win.Closedness, Win.Existence, Win.Conditioning, Win.Peeling |
| Trial | 22–49, 52–76, 82–173, 180–286 | Neutral.band … Band.glide, Setup.refl, Setup.uniform, rk … neutral, better, input, reg_read, patch, objective_bot, objective_le, optimal, Winner.dense_reg, bonus_bound, score_bound, trivial, Win.theory (assumes Existence, Conditioning, Peeling only) |
| Ultra | 25–47, 53–145, 151–297 | Sequence (I : Type 1, U, FreeUl U, ballots, tol → 0), Cone, Sequence.cone (RankCone.exists_surjective'), D, relax, bounds, full_total, apply, map, comap, right, Q, total, band, recover_pair, cut, e, orth |
| UltraTrial | 31–58, 66–119, 123–254 | split, move_cross … move_difference, sym, glide, mixed, twist, trial, attain, closedness (no class hypothesis) |
| Existence | 23–90, 99–338 | Feasible, options, target (well-founded fix of sSup), approx, feasible, sharp [Closedness], bonus, sort, penalty_inf, penalty_sup, locus, force, closure lemmas, dat, seed, shrink, emb, ballot, score_eq, winner, existence [Closedness] |
| Tint | 23–175 | map_u … ref_dist, full, dyed, row, col, joint_deg, row_right, col_left, tint_iso, row_whisker, row_assoc, row_braid, col_braid, row_block, row_strip, row_left, col_right |

Witnesses: the Trial structure with its eight conditions at OAI26lib line 26–50 of the Defs extraction; the four
classes at lines 43–58 of the Milestones extraction; Win.theory at line 284 of the Trial extraction; existence at
line 338 and the recursion at lines 27–41 of the Existence extraction; Sequence at line 29 of the Ultra extraction.

OAI26RHE (M3), printed pages equal positions (running heads "510 …" at OAI26RHE line 26024, "514 …" at line 26224,
"… 515" at line 26274). Theorem 5.39 at line 25887 (p. 507), its proof begins at line 25897 (p. 507); Definition 5.41
line 25917 (p. 507); Definition 5.42 line 25941 (p. 508); (5.13) line 26019 (p. 509); Definition 5.43 line 26025
(p. 510); (5.14) line 26083 and Definition 5.44 line 26096 (p. 511); Definition 5.46 and (5.17) lines 26123–26125
(p. 512); "Reconstructing the tensor category" line 26254 (p. 514); end of proof line 26450 (p. 518). All agree with
the filing's printed numbers.

## Routes re-derived

- (1.1): SLM II 3.5(c) at t = c gives D(x) ≤ c·len x; at t = −c it gives D(x) ≤ total A + c·(rk A − len x). At c = 0,
  x = ⊤ and x = ⊥ give total A = 0: neutral.
- (1.3): loss of the system {(w, u), (w, v)} is 2w·len x − t(x), so D + t = (D + 2w·len) − loss.
- Check of (2.3): masses rk A·rk B on both sides (Part I 4.2); moments equal under the cylinder rule
  ((s ⊗ B)(⊤) = s(⊤)·rk B, total(A ⊗ B) = total A·rk B + rk A·total B).
- (2.5): both inclusions as filed; the point min(v, score_B) is within η of v on s.
- (3.6)(d): with 0 ≤ len x ≤ R, the three extra terms are at most 2wR, |t|R, βR².
- (3.6)(b): only admissibility of the order is used (basis of G2).
- (3.8): as filed; (3.5) needs tol 0, purity, grid rule, dense regular cuts — all supplied.
- (4.9): the index set Fin(T) × ℕ, the tails filter is proper, U ≥ it is countably incomplete by the witness form,
  g_j(i) ≤ score at all i ≥ ({j}, 0).
- (5.1): the recursion route of C4, including nonemptiness at successors and limits; the three counterexamples
  ((N) dropped; T a point with Σ = ℝ; the points (−1/n, −n), where (P) fails at the second coordinate).
- (5.2)(a), (b): as filed, by transfinite induction for (b).
- (5.3): with r = (u, v, 2t, t·s, 1), O_r = d + t·b_s + len², optimality of the vote gives t·rd(x, y) < t·ε.
- (5.4): both inequalities reduce to len(x ⊓ u) + len(x ⊓ v) ≤ len(x ⊓ (u ⊓ v)) + len(x ⊓ (u ⊔ v)) (CR III 2.1(a))
  plus monotonicity; only an isotone valuation is used (G5).
- (5.5), (5.6): the formula f_*x = inr^*(Ker snd ⊔ (Γ_f ⊓ fst^*x)) uses only preimages, ⊓, ⊔ and Γ_f = e(Γ_f); the
  closed sublattice containing ⊥, ⊤ is a continuous rank lattice by CR III 5.3(b).

## Generality (step 3)

G1 per-setup forms of (K), (X), (3.8); G2 every admissible well-order on tickets (removes the arbitrary well-ordering
from the definitions); G3 limits of trials of any tolerance (no vote enters (4.1)–(4.7)); G4 universes, with the
constraint that trials' lattices live in a universe containing the tickets; G5 (5.4) and (6.1) for isotone valuations.
The filed statements stay final targets as filed.

## Consumer census

`grep` for "TensorCompatibleDegreeExtensionsPartII" and "#46373" over every board filed.md: only this entry's own
filing. Briefs that mention it do so as a consumer of their part (SlopeLawsAndMaximisers I–III,
AbelianCategoriesWithLengthPartIV, TensorAbelianEnvelopesPartII) or as a non-overlap (FunctorsOnRankUltraproducts,
PlacesAndFreshTilts, CoherentArithmeticCategoriesPartV). Consumers are the unfiled later parts of this family.

## Sources

OAI26RHE and OAI26lib are recorded (keys reused from Part I's and SlopeLawsAndMaximisersPartIII's manifests, same
sha256 for the PDF). The six further Win files and C03/Slope/DegDefs, C09/Relax/Basic were read into a scratch
manifest at the same commit so that the package keeps one OAI26lib key. No other work is cited; nothing is missing.
