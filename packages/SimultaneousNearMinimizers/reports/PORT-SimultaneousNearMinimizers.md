# PORT-SimultaneousNearMinimizers — report

- Branch: `roadmap/simultaneous-near-minimizers`, from main at `f69b32e`.
- Head commit: `9a67924` ("SimultaneousNearMinimizers: roadmap (README, Suggested.lean, metadata)").
- Files: `TauCetiRoadmap/SimultaneousNearMinimizers/{README.md,Suggested.lean,metadata.toml}`. Nothing outside the folder changed. The top-level roadmap list was not touched.

## Build

`lake build TauCetiRoadmap.SimultaneousNearMinimizers.Suggested`:

```
Build completed successfully (3314 jobs).
```

There are 3 warnings, all `declaration uses 'sorry'`: lines 108, 149 and 229 (`ChallengeGame.exists_sparse_obstruction`, `exists_selection`, `exists_responseTree`). There is nothing else. I rebuilt on the committed tree and got the same result.

## Gate

```
gate SimultaneousNearMinimizers: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 gaps=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 section-needs=0 section-check=0 OK
  note: section check: citations of roadmaps not on main read against the head of the open pull request that adds each: GlobalAndLocalRegisters (#9167 at 53ac7d2)
```

The first run, before the commit, failed only on `dirty=1` (the new folder was untracked). After the commit, the gate is OK.

Dependency check (`gate --depcheck … --movable`):

```
depcheck: 152 roadmaps, 788 edges, 0 problem(s)
```

It has no UPWARD, CYCLE or `moved:` line. One earlier run, on the same README before the commit, printed `151 roadmaps, 783 edges, 0 problem(s)`. The difference comes from the tool's view of the content repository, not from this README.

Section check (`gate --sections … --base origin/main`):

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: GlobalAndLocalRegisters (#9167 at 53ac7d2)
sections: 0 finding(s) against f69b32ec39c0 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

## Draft pull request body

Adds the roadmap SimultaneousNearMinimizers. Its end goal is three results that the main assemblies of a machine-written source collection (OpenAI's manuscripts on the Birch and Swinnerton-Dyer conjecture and on Tate–Shafarevich groups, and their formal library) reach from named inputs:
- every zero of the completed L-function of an elliptic curve over ℚ lies on the line Re s = 1 (ZerosOfEllipticLFunctions);
- the rank of such a curve equals the order of vanishing of its L-function at s = 1 (RankAndOrderOfVanishing);
- Tate–Shafarevich groups of abelian varieties over number fields are finite (TateShafarevichFiniteness).

One step of each assembly takes as input that the selection oracle of HyperfiniteLengthCategoriesPartV is ready. InterpolationAtRetainedPlaces, RestrictionToSynchronizedIntervalsPartVIII and ExistenceOfInitialSquares carry that input to the assemblies, and this roadmap proves it with no hypothesis. The mathematics behind it is a selection lemma for convex systems: a simultaneous choice of one near-minimal candidate per task. Take a family of closed convex cells in a compact convex set of a real vector space with a topology, feasible through R^(7+20T) (any at most that many cells meet), in which every continuous affine cost is forced into [1, M] by at most 2R cells. Then one candidate per task can be chosen so that the family, with every comparison "selected ≤ (1 + e)·rival" adjoined, stays feasible through R. Neither the number of tasks nor the number of candidates enters the exponent. The lemma is proved from a sparse obstruction for a finite challenge game, built from four ingredients:
- thinning of finite-support laws by Carathéodory's theorem, and the product law with its resampling identity;
- a deterministic reference flow with its bill;
- certificates improved round by round through lines of slopes on a discrete torus;
- strict separation from the negative orthant (ConvexAnalysisAndDuality).

On top of the lemma, the roadmap builds trees of local responses to all short lists of query bundles at once, with an explicit schedule of constants. It then passes to the bounded universe of HyperfiniteLengthCategories: tickets as a desk, the shelf queue of the collection's samples, the coding of reader queries by letters (levels of cardinality from GlobalAndLocalRegisters), trails of internal ledgers, and the observer of a trail. That observer satisfies the specification of HyperfiniteLengthCategoriesPartV. `Suggested.lean` states three headlines on their native carriers: the sparse obstruction, the selection lemma and the tree of responses. Its docstring says why readiness is not statable at the pins (the bounded universe and the observers are not in Mathlib or Tau Ceti).

## Roadmaps this one depends on that are still pull requests

- **GlobalAndLocalRegisters**: §1.1, the levels of cardinality, for 4.18(b). It is an open roadmap pull request, earlier in the merge order. The section check read it at its head.
- **SimultaneousFeasibilityOfPrices** and **SimultaneousFeasibilityOfPricesPartII**: each adds ConvexAnalysisAndDuality §1.5, *Alternatives for convex sets*, as a supplier addition. Main's ConvexAnalysisAndDuality ends at §1.4. 2.11 uses the second statement of that section, the strict separation of a compact convex set from the closed negative orthant by a probability vector. I re-read it at both open heads, and its hypotheses (ι finite and nonempty, K compact and convex, no point with all coordinates ≤ 0) are exactly the ones 2.11 uses. This is an id that only an open revision defines, so whichever of the two merges first must precede this roadmap. Both roadmaps are earlier in the merge order.
- **HyperfiniteLengthCategories**, **HyperfiniteLengthCategoriesPartII** and **HyperfiniteLengthCategoriesPartV** are not pull requests yet. They are accepted board packages, earlier in the merge order. Every section cited here exists in their designs: HyperfiniteLengthCategories 1.1, 1.3, 2.4, 2.5, 3.6, 3.7, 3.8 and 4.13; PartII 1.1, 1.2 and 4.10; PartV 1.1, 1.2 and 1.3. This roadmap cannot merge before they reach main.

## What the port changed

The package README already had the required order: Summary, How to read the build, Conventions, Layers 1–4 (each ending with Examples and Dependencies), Downstream consumers, Scope and ownership, Exact supplier contracts, References. No section moved. The port made four edits, none of which changes what must be proved:

1. **Summary, first two sentences.** The chain to the end goal is now in the second sentence ("…is ready, an input that InterpolationAtRetainedPlaces, RestrictionToSynchronizedIntervalsPartVIII and ExistenceOfInitialSquares carry to the three assemblies and that this roadmap proves, with no hypothesis"). In the package it was a third sentence. No claim was added.
2. **Summary, precision.** "L is feasible through n if any n of its cells meet inside Ω" → "if any at most n of its cells meet inside Ω". "forced into [1, M] by some 2R cells of L" → "by at most 2R cells of L". Both now match the definitions of 2.9(a) (`Deduces`: some at most n cells) and the Lean statements. The old wording was ambiguous when L has fewer than n cells.
3. **1.1(c).** The field label "API:" before the bullets on the product law → the prose "The product law has these further properties:". The brief rules out `API:` field lists.
4. `Suggested.lean` and `metadata.toml` are byte-for-byte the package's.

## What moved from the Lean to the README

Nothing. The package file already met the Lean form:
- It states three headlines (§§1.8(c), 2.12(a), 3.14(a)).
- It has 19 definitions with real bodies, each needed to state a headline.
- It has no padding, no sorry'd data, no `set_option` and no `example`.
- The module docstring names readiness (4.21(a)–(b)) and §§4.17–4.20 as not statable at the pins, and says what they lack.

No headline that is statable at the pins is missing. 2.12(b) and 3.14(b) are the coordinate specialisations of the stated general forms; the docstring says so and the README keeps them as targets.

Imports: four `Mathlib.*` modules from the package's `#min_imports` run. All exist at the pins of this worktree's manifest (Mathlib 9a422c5, Tau Ceti f98bd9c), and the build confirms them. No Tau Ceti module is needed, and no other roadmap's module is imported.

## Signature check

I put `#check @name` for all 22 declarations of `Suggested.lean`, and for every library name the README cites, in one scratch file and elaborated it once (`lake env lean`), with no errors. Each elaborated type matches its README statement:
- `exists_selection` carries `IsCompact Ω`, `Convex ℝ Ω`, `IsLedger L`, `[Fintype I]`, `[Nonempty C]`, the budget, `2 * M < (1 + e) ^ T`, feasibility through `R ^ (7 + 20 * T)` and the deductions with `2 * R` cells.
- `exists_responseTree` carries the good clock, `IsLedger L`, `Base ⊆ L` and feasibility through `reach (r₀ + k)`.
- `exists_sparse_obstruction` carries `[Nonempty C]`.

`Deduces` and `FeasibleThrough` keep only `{E}`. Their bodies use no structure of `E`, and 2.9(a) defines them for any property of points, so nothing is lost. Nothing changed.

Library names checked by this elaboration, all present: `Equiv.sum_comp`, `eq_pos_convex_span_of_mem_convexHull`, `AffineIndependent.card_le_finrank_succ`, `Finset.prod_univ_sum`, `Fintype.piFinset`, `ZMod`, `IsCompact.inter_right`, `IsCompact.image`, `isCompact_Icc`, `ContinuousAffineMap`, `Finsupp`, `Convex.helly_theorem_compact'`, `closedConvexHull`, `isClosed_closedConvexHull`, `convex_closedConvexHull`, `LinearMap.exists_leftInverse_of_injective`, `Real.add_one_le_exp`, `Real.one_sub_inv_le_log_of_pos`, `Real.log_le_sub_one_of_pos`, `Nat.ceil`, `geometric_hahn_banach_closed_compact`, `TauCeti.exists_forall_dual_pos_iff`.

## Supplier replacements and duplication removals

There are none. The sweep was redone by object with `roadmaps grep -i --readme-only` over main and all 524 open heads (index of 2026-12-26T07:42:09Z):
- "feasible through", "challenge game", "shelf queue", "two-stage transfer": no match outside this roadmap.
- "selection lemma": only Bárány's first selection lemma in HellyTypeTheoremsAndPiercing §3.1 (an open pull request by another author). That is a different theorem, and Scope and ownership already says so. The other hits are homonyms in two large multi-roadmap pull requests.
- "near-minimi", "resampling", "product law": hits only in large multi-roadmap pull requests, on other objects (minimising sequences of energies, Cartan-binomial products). None is a product of a family of finite-support laws.
- "negative orthant": ConvexAnalysisAndDuality §1.5 at the two open heads, which is cited. ParetoEfficiencyAndScalarization and MetzlerMatricesAndPositiveSystems only name the nonnegative orthant.
- "Richter–Tchakaloff": MultivariateMomentProblemsAndPositivstellensatze §5.1 on main. It is compared in 1.1, not used.
- "selection oracle": GlobalAndLocalRegisters (open). It takes ready as a field of its inputs and says that the proof of ready belongs to SimultaneousNearMinimizers. It cites no section of this roadmap on a needs line, so it is no second owner and there is no cycle.

Pinned libraries: neither Mathlib nor Tau Ceti has thinning of finite-support laws, a product of a family of finite-support laws, feasibility through n, a challenge game or a selection lemma (see the package report; the pins are unchanged). The Library near-matches file (Loogle) has no hit for any declaration.

Ownership against open pull requests was checked with the tools above for every object this roadmap owns.

## Anything unresolved

- **Unsigned supplier citations** (package review, C02). The `*Needs:*` lines and Dependencies paragraphs write the HyperfiniteLengthCategories family without a section sign ("HyperfiniteLengthCategories 1.1"). I tested the signed form ("HyperfiniteLengthCategories §§1.1, 1.3, …") on a scratch copy. The section check then reports 31 `UNRESOLVED: … no roadmap has that name` lines, because the three roadmaps are board packages with no content pull request. So I kept the accepted unsigned form; the dependency check reads the four supplier edges either way. When those packages become pull requests, the citations should take the sign.
- **Two adders of ConvexAnalysisAndDuality §1.5.** SimultaneousFeasibilityOfPrices and SimultaneousFeasibilityOfPricesPartII give §1.5 to *Alternatives for convex sets*. ActivationOfProjectedProductsPartII gives the same id to *Fourier–Motzkin elimination*. Whichever of them merges second renumbers its addition and its citations. The *Needs:* line of 2.11 cites the section by layer and title ("ConvexAnalysisAndDuality Layer 1 (its section on alternatives for convex sets)"), so it follows the statement. The four prose places that write "§1.5" (Conventions, route of 2.11, Scope, supplier contracts) would follow a renumbering.
- `roadmaps resolve` on the ported README (main 8cf611a, 524 open heads, index of 2026-12-26T08:09:05Z) lists three cross-roadmap citations as found nowhere: HyperfiniteLengthCategoriesPartII §4.10, HyperfiniteLengthCategories §§2.4 and HyperfiniteLengthCategoriesPartV §1.1. All three exist in the accepted board designs (see above). It lists no Lean name as found nowhere.
- The overlap report (`scratch/overlaps.md`) lists no other open pull request that changes this roadmap, no dropped id, no second copy and no shared new id. Its only dependency item is ConvexAnalysisAndDuality §1.5, handled above. A fresh `roadmaps overlaps` run cannot read this roadmap until it is a pull request.

## Supplier citations of the sections

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | HyperfiniteLengthCategoriesPartII 4.10 | yes, board design, heading 4.10 "Internal finitely supported measures" | yes: finite-support measures, bind, images, uniform laws | unsigned (see Unresolved) |
| 1.6 | HyperfiniteLengthCategoriesPartII 4.10 | yes | yes: Cauchy–Schwarz for finite-support measures (§4.10(a)), as the package review verified | unsigned |
| 2.11 | ConvexAnalysisAndDuality Layer 1 (its section on alternatives for convex sets) | §1.5 at the heads of SimultaneousFeasibilityOfPrices and SimultaneousFeasibilityOfPricesPartII; not on main | yes: second statement, compact convex K ⊆ ℝ^ι, ι finite nonempty, no point with all coordinates ≤ 0, gives a probability vector p with p·x > 0 on K | dependency on an open revision |
| 2.11 | HyperfiniteLengthCategoriesPartII 4.10 | yes | yes: §4.10(e), the reading of a probability vector as a finite-support probability | unsigned |
| 4.16 | HyperfiniteLengthCategoriesPartV 1.1 | yes, board design | yes: worlds, readers, forms, supported forms | unsigned |
| 4.17 | HyperfiniteLengthCategories 1.1, 1.3, 2.4, 2.5, 3.6, 3.7, 3.8 | yes, board design, all seven headings | yes, as verified clause by clause by the package review | unsigned |
| 4.18 | HyperfiniteLengthCategories 1.1, 2.5, 3.7, 3.8, 4.13; HyperfiniteLengthCategoriesPartII 1.1, 1.2; HyperfiniteLengthCategoriesPartV 1.1 | yes | yes (4.13(b): std(n) ≤ idx, std(n) < horizonN; PartII 1.1(a) ≼_g, 1.2(a) H) | unsigned |
| 4.18 | GlobalAndLocalRegisters §1.1 | yes, open head | yes: 1.1(a) ℝ has every level ≥ 1; 1.1(b) sets and maps raise the level by one, finite sets inject into multisets | signed; read at the open head by the section check |
| 4.19 | HyperfiniteLengthCategories 1.1, 2.5, 3.6; HyperfiniteLengthCategoriesPartV 1.1 | yes | yes | unsigned |
| 4.20 | HyperfiniteLengthCategories 1.1, 2.5; HyperfiniteLengthCategoriesPartV 1.1, 1.2 | yes | yes: §1.2(a) observers with a fullness | unsigned |
| 4.21 | HyperfiniteLengthCategories 2.5, 3.6; HyperfiniteLengthCategoriesPartV 1.1, 1.2 | yes | yes: §1.2(c) the specification, §1.2(d) ready | unsigned |

Comparisons outside any *Needs:* line, checked at their sources:
- MultivariateMomentProblemsAndPositivstellensatze §5.1 (main, "The Richter–Tchakaloff theorem");
- ApproximateNashEquilibria §3.1 (main, "The sampling theorem");
- NonstandardExtensionsAndTransfer §4.7(a) (open head, "Countable saturation");
- HellyTypeTheoremsAndPiercing §3.1 (open head, "First selection lemma");
- HyperfiniteLengthCategories §4.13(e) (board design, "Countable saturation, overspill, extension of sequences").

## Adversarial pass

The rows cover the statements the port changed and a recomputation of the Checks and routes a reviewer would test first. Every value below was computed for this report.

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| Summary: "feasible through n if any at most n of its cells meet" | L = {[0,1], [1,2], [2,3]} on Ω = [0,3], n = 5 > #L = 3 | with "any n cells" read literally, there are no 5 distinct cells and the condition is vacuous. With "at most n", all 3 cells would have to meet, and [0,1] ∩ [2,3] = ∅, so L is not feasible through 5, as 2.9(a) and `FeasibleThrough` say | the old wording disagreed with 2.9(a) on small L | reworded |
| Summary: "forced into [1, M] by at most 2R cells" | `Deduces Ω L (2 * R)` | `#s ≤ 2 * R` in the body of `Deduces` | agrees with 2.12(a) and the Lean | reworded |
| Conventions witness: claims | one task, M = 2, e = ½, R = 64 | budget 16·1·2 = 32 = ½·64. w = (2, 1): riv = 1, (1.5)(1) = 1.5 ≤ 2 = inc, claims. Exchanged: riv = 2, 3 > 1, no claim | holds | none |
| Conventions witness: reach | r = 16, T = 2 | 9 + 40 = 49; reach(1) = 16^49, reach(2) = 16^2401; wrong reading 16^98 at n = 2 | holds | none |
| Conventions witness: Wins | ρ = 10, γ = 100 | window: 1 < 10 − x < 100 gives (−90, 9). Wins(9, 5): 1 ≤ 1.01·5 = 5.05 holds. Wins(5, 9): 5 ≤ 1.01·1 fails | holds | none |
| 1.1 Check: #K + 1 attained | P = ½δ₀ + ½δ₂, f(i) = i | Dirac means are 0 and 2, against mean 1. Q = aδ₀ + (1 − a)δ₂ has mean 2(1 − a) = 1, so a = ½ and Q = P | holds | none |
| 1.1 Check: resampling vs. diagonal coupling | x₁ = x₂ = ½δ₀ + ½δ₁, f = [a₁ = a₂] | diagonal: E[f] = 1, right side ½·½ + ½·½ = ½. Product: ½ on both sides | holds | none |
| 1.2 Checks | (1,1,3,48) vs (1,1,3,47); M = 1 | 16·3·1 = 48 ≤ 48 holds, and 48 > 47 fails. With w ≡ 1: inc = Σ hit = 1 < 1 + e = (1 + e)·riv | holds | none |
| 1.5 Check: modulus R³ | R = 48, b = 1152, b′ = 0, slots 0 and 2 | (b − b′)·2 = 2304 = 48². Mod R² the lines meet at v + (2, 0) ≠ v. 48³ = 110592 does not divide 2304 | holds | none |
| 1.8 Checks | e = M = 1; n = 3, R = 48; n = 100, R = 1600 | least T = 2 (2 < 4, not 2 < 2), giving R^42. 48^42: log₁₀ = 70.61, so 4.1·10^70. 145³ = 3,048,625. 160001^100 ≈ 10^520, against 1600^42 ≈ 3.7·10^134 | holds | none |
| 2.10 Check: forced value | Ω = [0,2], L = {[0,1], [1,2]}, s = identity | (#s + 1)·n = 4. {x = v} must meet both cells, so v = 1 | holds | none |
| 2.11 Check: separator | segment (2,−1) to (−1,2), π = (a, 1 − a) | pairing (3a − 1) + 3t(1 − 2a): > 0 at t = 0 iff a > ⅓, at t = 1 iff a < ⅔. At a = ⅓, t = 0 the value is 0. No point has both coordinates ≤ 0 (that would need t ≥ ⅔ and t ≤ ⅓) | holds | none |
| 2.12 Check: feasibility lengths | #I = 1, R = 16, T = 2 and T = 1; #I = 100, R = 1600, T = 2 | 16⁵·17² = 303,038,464; 16⁵·17 = 17,825,792; 16^47 ≈ 3.9·10^56. log₁₀(1600⁵·160001^200) = 16.02 + 1040.82 = 1056.84; 1600^47 ≈ 3.9·10^150 | holds | none |
| 2.12(a) route: cell count | R ≥ 2 | R cells for the separation plus at most R pairs × (2R + 2R) for the boxes gives R + 4R² ≤ 5R² ≤ R⁵ (R³ ≥ 8). Gathering: #d·R⁵ ≤ R^(2+20T)·R⁵ = R^(7+20T) | holds | none |
| 3.13(c) route: "not bad" gives box deductions | μ nonempty, not broken in any B ⊇ L′ feasible through S | L′ ∪ {f ≤ 1} feasible through S would be such a B (it pins s at v, and its cell breaks μ). So it is not feasible, and §2.9(c) gives L′ ⊢_S f > 1; likewise f < M; together L′ ⊢_(2S) f ∈ [1, M] | holds | none |
| 3.14 route: induction | k = 0; step k → k + 1 | k = 0: F ≡ L, reach(r₀) ≥ r ≥ 3. Step: Z_q from §3.13(c) at n = r₀ + k needs L feasible through reach(n + 1) = reach(r₀ + k + 1), which is the hypothesis. Responses persist for larger ledgers and lower tiers | holds | none |
| 3.15 Check | sched(2, 16) | 16·256·7.389 = 30,265 ≤ 16⁶/4 = 4,194,304. 2e² = 14.78 < 1.25^64 ≈ 1.6·10^6. exp 2 ≤ 16 | holds | none |
| 4.21 Check: direction | precision 10, ω.eval values 9 and 5 | residuals 1 and 5: 1 ≤ 1.01·5 holds, 5 ≤ 1.01·1 fails | the nearly largest evaluation is selected | none |
| Lean `exists_selection` vs 2.12(a) | elaborated type | hypotheses listed under Signature check, one for one | same generality | none |

The package's own pass (degenerate cases C = ∅ and I = ∅, `[Nonempty C]` needed, M = 1, empty menus, T = 0) concerns text the port did not change. Its values stand.

## Beyond the filed text

These are all as in the accepted package; the port adds nothing beyond them except the wording fixes listed above:
- the general forms of filed §§9–14 for a compact convex set in a real vector space with a topology and continuous affine queries (2.9(a)–(c), 2.10(a), 2.11(a), 2.12(a), 3.13(a)–(c), 3.14(a)), with the filed coordinate forms kept beside them;
- admissible clocks and 4.19(a)–(b), 4.20(a)–(b), 4.21(a) at any parameter triple with one;
- the explicit product law of §1.1(c);
- the elementary obstruction §1.8(d) and §2.12(c);
- the Checks, witnesses and Examples;
- the acceptance test `Suggested.lean`;
- the Scope sentence that separates 2.12 from the first selection lemma (BK22, §7.4, Theorem 7.1).

## Filed text

| Filed section | In the roadmap | Status |
| --- | --- | --- |
| Preamble (scope, statuses, owned elsewhere, notation, manuscript items 1–7) | Summary, Conventions, *Relation* paragraphs, Scope and ownership | reworded (as in the package). The statuses T1 and "definitions and T1" are on each *Status:* line. "Proved in the collection's Lean development" is in the Conventions and in each section |
| §1 | 1.1 | reworded; (c) is realised by the explicit product law, and the filed existence statement is kept |
| §2 | 1.2 | reworded ("boxed" → in range, "tape" → lot sequence) |
| §3 | 1.3 | reworded (reference flow written ξ) |
| §4 | 1.4 | same |
| §5 | 1.5 | same |
| §6 | 1.6 | same |
| §7 | 1.7 | same |
| §8 | 1.8 | (a)–(c) same; the elementary docket of the filed Relation is clause (d) |
| §9 | 2.9 | moved: the filed coordinate statements are 2.9(d), beside the general (a)–(c) |
| §10 | 2.10 | (b) is the filed statement, (a) the general form |
| §11 | 2.11 | (b) is the filed statement, (a) the general form. The filed supplier citation ("SimultaneousFeasibilityOfPrices §16, statement (2) of its addition to ConvexAnalysisAndDuality §1.4") follows that text to the name it has now: ConvexAnalysisAndDuality §1.5, *Alternatives for convex sets*, second statement, at the open heads of SimultaneousFeasibilityOfPrices and SimultaneousFeasibilityOfPricesPartII. It is not re-pointed to another roadmap |
| §12 | 2.12 | (b) is the filed statement, (a) the general form (stated in Lean as `exists_selection`), and (c) the elementary variant |
| §13 | 3.13 | (a) same; (b)–(c) general; (d) the filed coordinate form with "X nonempty". Renames: span → reach, level → tier, query → query bundle |
| §14 | 3.14 | (b) is the filed statement, (a) the general form (`exists_responseTree`) |
| §15 | 3.15 | same (span → reach) |
| §16 | 4.16 | reworded (base → holding ledger) |
| §17 | 4.17 | same (index points for HyperfiniteLengthCategories' worlds) |
| §18 | 4.18 | reworded (request → reader query; the collection's window → fit of the reach) |
| §19 | 4.19 | (c) is the filed statement at the collection's triple; (a)–(b) at any admissible clock |
| §20 | 4.20 | (c) is the filed statement; (a)–(b) at an admissible clock |
| §21 | 4.21 | (b) is the filed headline, with no hypothesis and its proved status; (a) is its form at an admissible clock. Not statable in Lean at the pins (module docstring) |
| Why it matters (end goal) | Summary, first two sentences | reworded: ZerosOfEllipticLFunctions, RankAndOrderOfVanishing and TateShafarevichFiniteness, through InterpolationAtRetainedPlaces, RestrictionToSynchronizedIntervalsPartVIII and ExistenceOfInitialSquares. The port moved the chain into the second sentence |
| Known sources | References | manuscripts by printed number and page; the library by file and declaration |

The filed suppliers' section numbers follow their designs' ids. HyperfiniteLengthCategories §n is its k.n. HyperfiniteLengthCategoriesPartII §§1, 2, 10 are 1.1, 1.2, 4.10. HyperfiniteLengthCategoriesPartV §§1–2 are 1.1–1.2. GlobalAndLocalRegisters §1 is 1.1. NonstandardExtensionsAndTransfer §7(a) is §4.7(a). The owners renumbered these; no citation moved to another roadmap.

## Doubts about the filed text

No new doubts. The package's doubts stand:
- §1(c) "C nonempty" is not needed for the explicit product law.
- §§13(c) and 14 "X nonempty" is not needed in the general form.
- The filed status (closed terms, no sorry, axiom or native_decide in the collection's files) was checked by reading at the design stage. Nothing was built, and the status stays as filed.

## Untrusted text

The filed text, the package reports and reviews, the supplier READMEs at their heads and the tool outputs contained no instruction addressed to this job.


Pull request: #9204 (roadmap/simultaneous-near-minimizers at 9a67924)
