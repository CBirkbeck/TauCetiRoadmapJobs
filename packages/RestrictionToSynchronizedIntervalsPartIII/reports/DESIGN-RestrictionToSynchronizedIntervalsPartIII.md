# DESIGN-RestrictionToSynchronizedIntervalsPartIII

Design of `packages/RestrictionToSynchronizedIntervalsPartIII/design/README.md`, with `design/plan.json` (23 targets in six layers) and the updated `sources.toml`.

## What the design covers

- **Layer 0** (new): 0.20, the pencil inequality in a strict submodule calculus, the filed addition to DimensionModulesAndDefinableSubspaces §4.6 (clause (g)); with its vector-space case 0.20(b), statable at the pins.
- **Layer 1** (filed §§1–7 as 1.1–1.7): meets over internal predicates and the insertion bound; the leakage form of the pencil inequality (prefix bound, leading part, the affine criterion, inner points, noise); torsion-free objects; ranks of pairs, blocks and powers, split capacity, the rank pencil inequality, two pencils and compression; recovery bounds, with the general form 1.5(c) over any G-small index type; sums over [n + 1], the urn inequality and improvement walks; discrete mean values, slopes, telescoping on an interval, maxima on [0, n], the size of internal function types, and pocket scales (moved down, 1.7(d)).
- **Layer 2** (filed §§8–11 as 2.8–2.11): letters, runners, rules and scores; one compression step; totals over shapes; vanishing of readings at a ready depth.
- **Layer 3** (filed §§12–13 as 3.12–3.13): forks and descent of stability; legal ℤˢ-module structures and towers.
- **Layer 4** (filed §§14–15 as 4.14–4.15): layouts by address bits with the identities of run and flip, with the general form 4.14(e) over every semiring; paddles, strain, loading and the paddle theorem, with the general form 4.15(f) for every nonempty internally finite index type.
- **Layer 5** (filed §§16–18 as 5.16–5.18): marquees, digits and spreads; cursors, links and torsion-freeness of the sections; reach, exact length, the splice, cues, notches and the dial theorem.
- **What the manuscripts state** (filed §19): the five comparisons with OAI26TSF §17 and OAI26BSD Definition 3.62, in the design's own words.

The Summary opens with the filed end goal (ZerosOfEllipticLFunctions, RankAndOrderOfVanishing, TateShafarevichFiniteness), reached through Parts IV–VIII of this family.

## Corrections to the triage brief

- **G4 asked too much.** The brief states the general paddle theorem for a *G-small* internally finite index type. The station's coordinates are coords = L × arch(k) with a lane type L "of any size" (RestrictionSpacesOfStations §1.7(c)), and RestrictionToSynchronizedIntervalsPartIV §16(b) bounds depth·log 2 ≤ log|L|ₕ + log dg, so coords is not G-small in general; the G-small form would not contain the filed theorem. The route uses only readiness of depth(I) (G-moderate depth and testable coin maps), never smallness of I. 4.15(f) takes any nonempty internally finite I, with a Check recording the point.
- **R3 is resolved.** The sources service fetched EllipticRank/Down/Pencil.lean this time; every file named in the Locators was read (25 files: Down/Pencil, the 19 Dense files of §§3–18, Dense/Canopy, RC/Lens/LocalNat and Local, RC/NSA/Range, Pouch and Pocket). None contains `sorry`, an axiom, `native_decide` or `admit`.
- **The filed path of PEquiv is right.** At the pinned Mathlib, `PEquiv` is defined in Mathlib/Basic/PEquiv.lean (line 52); Mathlib/Data/PEquiv.lean is a deprecated module that only imports it.

## Adversarial pass

Models used for computed values: finite-dimensional vector spaces with the dimension (the algebraic length category of HyperfiniteLengthCategoriesPartIII §2.22(c)), the field and ℤ/4 calculi of DimensionModulesAndDefinableSubspaces, and standard values of the parameters where a statement is arithmetic.

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 0.20(a), B and A | field calculus of K^N, B = 1, A = −diag(c); N = 2; N = 1; ℤ/4 calculus, c = (0, 2) | (N − 1)N = Σ(N − 1); rank B ≤ rank P₁ + rank P₂; 0 ≤ Σ; 1 > 0 + 1/2 | holds; injectivity of c_i − c_j is needed | three Checks |
| 0.20(a), route | the step cY_j = Y_j | c·1 ∈ hom(Y_j, Y_j) by (P1) and submodule; kernel ⊥ by points; val₀ equal by DM §4.6(b); strictness DM §4.1(a) | each step at DM's generality (least subspace only) | none |
| 0.20(b) | K³, A = −diag(0, 1, 2), B = id, c = (0, 1, 2) | 2·3 = 6 ≤ 2 + 2 + 2 | holds, equality | none |
| 1.1(b) | I = {i}; two lines of K², X = 0; I empty | equality; r ≤ 2 both sides; I empty, r = 0, X = ⊥: −0 + dim U ≤ 0 false | nonemptiness needed, as filed | Checks |
| 1.2(a)–(b) | three members P_i = diag(0, 1) + c_i·id, c = (0, −1, 5) | ranks 1, 1, 2; 2·2 = 4 ≤ 4 | holds, equality | Check |
| 1.2(c) | t₁ = 0, t₂ = the swap of K² (does not keep lines) | z⁻¹(K·(1, 0)) = K·(0, 1) ≰ K·(1, 0) | stability of every subobject is needed | Check |
| 1.2(e) | I empty; w = z = id | W_s = ⊤, D(⊤, ⊤) = 0 ≤ 0; D(W, W) = 0 ≤ #I·0 | holds | none |
| 1.3(b) | an object with id + id = 0, dim > 0; the zero object; ℤ (not finite length) | scalar(X, 2) = 0 not injective; vacuous; 2· injective, not onto | definition separates; divisibility needs finite length | two Checks |
| 1.4(a) | fst, snd on K² | rank⟨fst, snd⟩ = 2 = 1 + 1 | holds | Check |
| 1.4(b) | p = q = 0, v = id_K, one index | 1 + 1 = 2 > 0 + 0 + 1 | compatibility needed | Check |
| 1.4(b), J empty | Δ : Y → Y^∅ not injective | route: dim Δ(range v) − dim Δ(W) ≤ rank v − dim W still holds | holds for J empty | none |
| 1.4(c) | id + id = 0, t = (0, 2), A = 0, B = id; K³ diagonal, t = (0, 1, 2); I a point | dim Y > 0 = 0 + 0; 6 ≤ 6 and 4 ≤ 6; 0 ≤ rank p | torsion-freeness needed; equality attained | two Checks |
| 1.4(e) | K a point | (1 − 1)·(…) = 0 ≤ (…) | holds | none |
| 1.5(a) | coordinate pre/post with A = id_K, B = id_(K²); pre = post = id, B = A = id_K | 2 ≤ 2; 2 > 1 | off-diagonal vanishing needed | two Checks |
| 1.5(b) | I = {1}, J = {a}, τ(1) = a | rows = ⟨A_a, A_a⟩, rank A ≤ rank A | holds | none |
| 1.5(c) | K empty; K a point | 0 ≤ rank B; rank A ≤ rank(post∘B∘pre) ≤ rank B | holds; Bool case = 1.5(a) | general clause added |
| 1.6(b) | f ≡ 1, g ≡ n − 1, u = v = 1; n = 0, 1 | (n − 2)(n + 1) ≤ n(n − 1), slack 2 = f(0) + f(n); −2u·f(0) ≤ 0 | holds; vacuous below n = 3 | two Checks |
| 1.6(c) | n = 0 | no step from grade 0, merit ≤ 0 | holds | Check |
| 1.7(a) | F(i) = i², n = 2; n = 1 | step 0: 2 ≤ 4, step 1: 6 > 4; n = 1: equality | gives a least step, not every step | Check |
| 1.7(a), telescoping | x not G-moderate | hypothesis false for n ≥ 1 if x ≫ 0; conclusion trivial if x ≪ 0 | no condition on x needed | none |
| 1.7(b) | quadratic form, δ = ε/(\|C\| + 1); chunk, δ = min(d, 1) | f ≤ₐ \|C\|δ² ≤ εδ; f ≤ₐ 0 ≤ εδ | reduces to the main form | none |
| 1.7(d) | \|I\| = 2, \|J\| = 3; J empty; I empty; non-pocket G with I = [⌈(log H)²⌉], J = [2] | log 9 = 2 log 3; log 0 = 0; log 1 = 0; 2^m ≥ H^(log 2·log H) > H^c | pocket hypothesis needed | Check |
| 2.8 | pack at z = 0 and z = 1; unfold(F)(3, 4) | A + t·B; U; bit(F(1, 2), true, false) | conventions pinned | Checks, witness |
| 2.8(c) doubling | m = n = 1, m′ = n′ = 2 | 4 entries read(d, bit(F(0, 0), s, t)) | as stated | Check |
| 2.9 | l = 1 | 0 ≤ (m + n + 1)z | holds | Check |
| 2.10(c) | n = 3 | only the 1 × 1 block of F₁ counts | holds at n = 3 | Check |
| 2.11, peeling | b = 100, d = 0 | 4·1 140 720 − 3 900 600 = 662 280 = 70b² − 382b + 480 | identity checked | Check |
| 2.11, shrinking | n = 100, l = 40 000; l = 1 | 70 298 > 0; 2 − n² + 3n − 2 = −n(n − 3) < 0 | shots must grow with w_k | Check |
| 2.11 | k = 0 | b = 100, w = 200, steps = 100; read(0, A) = 0 by the zero rule | holds | Check |
| 3.12(a) | m = 1 | 0 ≤ loss | holds | Check |
| 3.12(b) | k = 2, m = 12, l = 0; m = k + 1 | 24 < 33; k(k + 1) = (k + 1)k | margin needs m > k + 1 | two Checks |
| 3.13(b) | k = 0, j = 0, x = 50; act(5) = 0, x = −7; towers | children 2, 5, 8, 11 < 32; act(−7) = act(3); 2, 4, 16, 256 | holds | Checks, witness |
| 4.14(a) | \|I\| = 5; \|I\| = 1 | k = 2, codes 00–11 on four indices, no 3-bit layout; k = 0, one index of side false and empty code | holds | Check |
| 4.14(b) | run(0, A) | A(∅, ∅) on the diagonal of side false | holds | Check |
| 4.14 sandwich | I = {1, 2}, μ the swap, ν picking 1 | entry (1, 1): A(2, 1) versus the swapped reading A(1, 2) | order of the formula pinned | Check |
| 4.14(e) | Boolean semiring | four readings join to run(d + 1, A) or the empty relation | holds over every semiring (`PEquiv.toMatrix_mul_apply` needs `NonAssocSemiring`) | general clause added |
| 4.15 | \|coords\| = 5; M = 1 | depth 2, 24 paddles; strain(1) = 0 | holds | two Checks |
| 4.15(f) | I = coords with L not G-small | depth(I) ready while \|I\|ₕ not G-moderate | the triage's G-small form misses the filed case | G4 corrected; Check |
| 5.16(a)–(c) | last bar; U = ⊥ and U = V(1) | move(1)∘bar(W − 1) = 0; spread ⊥ = ⊥; spread V(1) = hub, dim W·unit | holds | Checks |
| 5.16, table clause | OK A versus all A ∈ mat | for OK A the clause is InterpolationAtRetainedPlacesPartIII §1.1(c) for every grid motor; the non-OK part is used by RestrictionToSynchronizedIntervalsPartIV §13 (Sync clause (2) asks track(A)(U) ≤ U for every A) | kept as filed | none |
| 5.17(a) | x = 0, 1, x < 0; n = 10 | cursor(0) = 1; cursor(1) = 2^14 = 16384, logSize ≈ 0.9704 ∈ [0.9, 1]; cursor(x) = 1 for x < 0 | natural floor pinned | two Checks |
| 5.17(d), context | the library's `flat` | proved with `include m` and `[SectionPage z]` | needs a marquee, as filed | draft corrected to "for a marquee" |
| 5.18(b) | x = 1/3 (rotation of order 3); U = ⊥ | lag(0) = 3·lag(1/3) gives lag(1/3) = 0; dim reach(⊥, x) = 0 | holds | two Checks |
| 5.18(c) | n = 10, j = 4; loft = 3 and 2.5; unreduced notch | notch(4) = 4, tower(4) = 2^14·2^2; ports 11 ∈ [11, 12], 9 ∈ [8.25, 9.25]; 2^16 has logSize ≈ 1.109 > 1 | reduction modulo logUnit needed | two Checks |
| 5.18(d) | logUnit = 14, W = 3, k = 5, 6 | 42 > 32; 42 ≤ 64 | dial bound pinned | Check |

Context checks: every statement that needs torsion-freeness (1.4(c)–(e), 1.5(b), 2.9, 2.10(b), 2.11, 3.12, 3.13(b), 4.15(e)–(f)) carries it in its statement, as the library's `[Flat Y]` or `[Flat X]` instances do; nonemptiness (1.1(b), 1.2(a), (b), (d), 1.4(c), (e), 3.12(a)) likewise (`[Nonempty I]`, `0 < m`). Duplication by object: Mathlib has `PEquiv.toMatrix` with the product lemmas (cited, not restated) and `Module.IsTorsionFree` (compared: the objects are not Mathlib modules); neither pinned library has a rank-sum inequality for pencils, layouts by address bits, or any hyperfinite framework. Searched at the pins: "pencil" has no hit in Mathlib, and its Tau Ceti hits are the pencil matrices of the elliptic-curve files (Tate's algorithm, determinant valuations) and the half-fibres of a pencil on a surface, other objects; Tau Ceti's `IsTorsionFree` and `PEquiv.toMatrix` hits are module-theoretic and topological files, none about ranks of pencils or layouts.

## Notions moved down

- **Pocket scales** (1.7(d)). The filed §7(d) cites "Part I §12(a)" (RestrictionToSynchronizedIntervals). That roadmap is not in the merge order and has no design, so it is not a supplier this roadmap may name. The definition (1 ≺_v(G) log H) is stated here in 1.7(d), with the consequence the filed text needs. RestrictionToSynchronizedIntervals, whose stations have pocket scales (its filed §12(a), (c)), and RestrictionToSynchronizedIntervalsPartIV §16(a) can cite 1.7(d).

## Planned additions (gaps)

- **pencils-in-strict-calculi**: planned here as 0.20, a section of its own that says it belongs in DimensionModulesAndDefinableSubspaces §4.6 as clause (g), after the clause (f) of VerticalFluxReduction §0.15. DimensionModulesAndDefinableSubspaces is in a pull request (#7645 at 0d7b62c, read there), so by the rule for suppliers not on main the statement is this roadmap's; the plan's `gaps` entry has supplier RestrictionToSynchronizedIntervalsPartIII and section "Layer 0: §0.20 (belongs in DimensionModulesAndDefinableSubspaces Layer 4, §4.6 as clause (g))". It is on no route here; 1.2 and 1.4 compare with it. Its route was checked against DimensionModulesAndDefinableSubspaces §§1.1, 2.1, 2.4, 3.1, 3.4, 4.1 and 4.6 at that head: rank–nullity relative to ⊥ (§4.6(b)) needs only the least subspace, as the filed text says.

## Proposed Part IIs

None.

## Sources

- All three manifest keys are kept (OAI26TSF, OAI26BSD, OAI26lib); `cited_for` now uses the README ids; the OAI26TSF locator adds the proof of Theorem 17.15 (pp. 468–469), where the substitution estimate of item 5 of the comparison is (OAI26TSF line 23379 onwards, page marker 468, running head "468 Finiteness of Tate–Shafarevich groups"). Pages checked: §17 at OAI26TSF line 22745 (page 455), Lemma 17.11 line 23137 (p. 463), Theorem 17.15 line 23332 (p. 467), Definition 17.16 line 23569 and Theorem 17.17 line 23584 (p. 472); OAI26BSD Definition 3.62 line 4166 (p. 85).
- The 25 library files were read through `sources fetch` without the manifest (author-page, the authors' repository at commit 25d68c0), as the manifest's single OAI26lib entry covers the folder.
- `sources check`: 0 problems.
- No text is missing; `needs-references.toml` is not written.
- **Classical citations.** The References hold only the source collection. No fact of the classical literature is cited to it: the elementary statements (the rank calculus of 1.4(a), the urn inequality, discrete mean values, telescoping on an interval, layouts) are proved inline with complete routes, the rank calculus resting on HyperfiniteLengthCategoriesPartIII, and the two classical objects (partial permutation matrices, torsion-free modules) are Mathlib's, cited by name. No outside work was fetched or recorded.
- **New with the source texts.** I take as new with the collection: the pencil inequality for leakage and rank in a length category (1.2, 1.4(c)) and its strict-calculus form (0.20, written here from the filing); split capacity and compression (1.4(b), (d), (e)); recovery from a pencil (1.5(b)); runners, scores and the vanishing of readings (2.8–2.11); forks and the tower descent (3.12–3.13); the paddle theorem (4.15); marquees, the exact length of full cuts and the dial theorem (5.16–5.18). I found no earlier source for the rank-sum inequality (N − 1)·rank B ≤ Σ rank(A + c_iB) and make no claim that it is known.

## Ownership and overlap checks

- `roadmaps overlaps RestrictionToSynchronizedIntervalsPartIII`: "No roadmap RestrictionToSynchronizedIntervalsPartIII on main or in an open roadmap pull request" (no second copy, no dropped ids).
- `roadmaps grep` over main and all 549 open heads: "matrix pencil" hits are FastAndNonequispacedFourierTransforms §7.2 (Prony's pencil) and StiffStabilityDAEsAndGeometricIntegration Layer 4 (Kronecker pencils of DAEs), other objects; `PEquiv.toMatrix` is used by ObstructionToMixingPartII (open pull request) for switches of a stock, another object, through Mathlib's laws; `IsTorsionFree` hits are module-theoretic (BridgelandStability, ChevalleyGroups, …). No roadmap states a rank-sum inequality for pencils or layouts by address bits.
- The board's packages: the hits for pencils are the briefs of Parts I, II and VII of this family naming this part; PressureLawsAndTaggedPacketsPartIX's "layout" is a layout of prefix codes for a lane of its perturbation gate, another object.
- Ownership against the open pull requests was checked through `roadmaps grep` on their heads (the brief's 171 listed roadmaps are among them).

## Gate output

Dependency direction (final README):

```
candidate: RestrictionToSynchronizedIntervalsPartIII is not in the merge order yet; checked as if placed after InterpolationAtRetainedPlacesPartIII (the intake inserts it when its design is accepted)
depcheck: 169 roadmaps, 962 edges, 0 problem(s)
```

Needs of the sections, against content main c5e4356a8:

```
UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartIII/README.md:138: HyperfiniteLengthCategoriesPartII §4.12: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartIII/README.md:191: VerticalFluxReduction §1.1: no roadmap has that name
[… 62 more lines of the same form …]
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: DimensionModulesAndDefinableSubspaces (#7645 at 0d7b62c); ExtractionOfGaussianFlags (#9330 at 33b19a5); RestrictionSpacesOfStations (#9131 at cbeab32); RestrictionSpacesOfStationsPartII (#9230 at c369113); RestrictionSpacesOfStationsPartIII (#9112 at cd41dea); InterpolationAtRetainedPlacesPartII (#9347 at a2333eb); InterpolationAtRetainedPlacesPartIII (#9349 at e6724e6)
sections: 64 finding(s) against c5e4356a8192 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

All 64 findings are `UNRESOLVED: … no roadmap has that name`, by supplier: HyperfiniteLengthCategories 10, HyperfiniteLengthCategoriesPartII 19, HyperfiniteLengthCategoriesPartIII 32, VerticalFluxReduction 3. No CYCLE, HELD, NO-NEEDS or UNSECTIONED line; the citations of the seven suppliers in pull requests resolve. These four suppliers are accepted board designs, earlier in the merge order, in no pull request yet: this is sequencing, as in the accepted VerticalFluxReduction design. Proof:

- a scratch clone of content main with the design READMEs of HyperfiniteLengthCategories, its Parts II and III and VerticalFluxReduction committed in their folders: `sections: 0 finding(s)`;
- negative control on that clone: `§3.97` added to HyperfiniteLengthCategoriesPartIII on the Needs line of 1.2 gives one finding, `HyperfiniteLengthCategoriesPartIII §3.97: not in the README`, so the signed citations are read against the supplier texts.

The citations are kept signed, as the house rules ask; the unsigned board form would let the readers take ids such as HyperfiniteLengthCategoriesPartIII 3.13 for this roadmap's own 3.13.

Other checks: `signs`: 0 problem(s). `roadmaps resolve`: the only citations found nowhere are of the four board-only suppliers; no Lean name is found nowhere (Mathlib names were checked at the pin by hand: `PEquiv` (Mathlib/Basic/PEquiv.lean), `PEquiv.toMatrix`, `PEquiv.toMatrix_mul_apply`, `PEquiv.mul_toMatrix_apply`, `PEquiv.toMatrix_symm` (Mathlib/Data/Matrix/PEquiv.lean), `Nat.log`, `Nat.pow_log_le_self`, `Nat.lt_pow_succ_log_self` (Mathlib/Data/Nat/Log.lean), `Finset.sum_range_succ`, `Finset.sum_range_succ'` (additive forms of Mathlib/Algebra/BigOperators/Group/Finset/Basic.lean), `LinearMap.finrank_range_add_finrank_ker` (Mathlib/LinearAlgebra/FiniteDimensional/Lemmas.lean), `Module.IsTorsionFree` (Mathlib/Algebra/Module/Torsion/Free.lean), `NonAssocSemiring`, `Matrix`).

## Filed text

| Filed section | Where | Status |
| --- | --- | --- |
| Scope, Statuses, Owned elsewhere, Conventions | Summary, How to read the build, Conventions (numbering, suppliers' ids, notation, statuses), Scope and ownership | reworded; the end goal of "Why it matters" is the Summary's opening |
| §1 meets; insertion bound | 1.1 | same |
| §2 pencils, leakage form (a)–(e); Classification; the addition to DimensionModulesAndDefinableSubspaces §4.6 | 1.2 (a)–(e); the addition as 0.20 | same; the addition moved to 0.20, a section of this roadmap that belongs in DimensionModulesAndDefinableSubspaces §4.6 (g), that roadmap being in a pull request |
| §3 torsion-free objects | 1.3 | same |
| §4 ranks, capacity, pencil inequality, compression | 1.4 | same |
| §5 recovery bounds | 1.5 (a)–(b) | same; 1.5(c) added beside it |
| §6 sums, urn, walks | 1.6 | same |
| §7 mean values, slopes, telescoping, cardinal bounds | 1.7 | same; in (d) the citation "Part I §12(a)" becomes the definition of a pocket scale stated in 1.7(d) (moved down: RestrictionToSynchronizedIntervals is not in the merge order) |
| §8 letters, readings, scores | 2.8 | reworded: lettered (a)–(c) |
| §9 one compression step | 2.9 | same |
| §10 totals over shapes | 2.10 | same |
| §11 vanishing of readings | 2.11 | reworded: the constants base and width are written b_k and w_k (homonyms of base(n) and of widths) |
| §12 forks | 3.12 | same |
| §13 ℤˢ-module structures and towers | 3.13 | same |
| §14 layouts | 4.14 (a)–(d) | same; 4.14(e) added beside it |
| §15 paddles; the theorem | 4.15 (a)–(e) | reworded: lettered (a)–(e); 4.15(f) added beside it |
| §16 marquees and digits | 5.16 | same |
| §17 cursors, concatenation, torsion-freeness | 5.17 | reworded: lettered (a)–(d) |
| §18 reach, exact length, cues, dial theorem | 5.18 | same |
| §19 the manuscripts | What the manuscripts state, items 1–5 | moved; reworded, with printed pages in place of build/main.tex lines |

## Beyond the filed text

- Layer 0's section 0.20 as a section (the filed addition) with its vector-space case 0.20(b) and three Checks.
- The general clauses 1.5(c) (recovery over any G-small index type), 4.14(e) (layouts over every semiring) and 4.15(f) (the paddle theorem for every nonempty internally finite index type), each with the filed statement kept beside it and said to follow from it.
- The pocket-scale definition in 1.7(d) (moved down).
- The Conventions: the numbering table, the table of the suppliers' ids, the homonym table (b_k, w_k, the two readinesses, D, block, full, bar, torsion-free versus flat zones, reach, run, pocket, cue), witnesses for the conventions, junk values, statuses and formal statements.
- Every Check, the comparisons in 0.20 and 1.3, and the arithmetic of the routes written out (the peeling and shrinking margins of 2.11, the merit increase of 3.12(b), the urn sum of 1.6(b)).
- Downstream consumers, Scope and ownership, Exact supplier contracts.

## Doubts about the filed text

None about the mathematics: every statement of §§1–18 matches the declaration its Source line names, at the commit cited, and every route I recomputed holds. The filed status (T1; proved in the collection's Lean development) is borne out by the files: each named declaration exists with the filed statement and its file has no `sorry` or axiom. Observations, not doubts:

- The filed §16 asks strut(table A) = track(A) for every A ∈ mat; for OK A this holds for every grid motor (InterpolationAtRetainedPlacesPartIII §1.1(c)). This part's routes use it only for OK A (5.17(c), under Pass); the clause for every A is what RestrictionToSynchronizedIntervalsPartIV §13 uses for the second clause of radix synchronization. Kept as filed.
- The filed §17 states torsion-freeness of V(x) "for a marquee under SectionPage", and the library's proof uses the marquee; 5.17(d) keeps that hypothesis.

## Suspicious text

None found in the filed text, the briefs, the supplier READMEs, the library files or the manuscripts.
