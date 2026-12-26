# PORT-ObstructionToMixing

- Branch: `roadmap/obstruction-to-mixing`, from main at 8b572d8.
- Head commit: f5caab529, "ObstructionToMixing: roadmap (README, Suggested.lean, metadata)". It adds `TauCetiRoadmap/ObstructionToMixing/{README.md,Suggested.lean,metadata.toml}` and changes nothing else.
- Build, `lake build TauCetiRoadmap.ObstructionToMixing.Suggested`: `Build completed successfully (4020 jobs).` There are 7 warnings, all `declaration uses 'sorry'` (lines 50, 185, 209, 237, 416, 423 and 482), and no other warning.
- Push gate, on the committed tree: `gate ObstructionToMixing: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 gaps=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 section-needs=0 section-check=0 OK`.

## Draft pull request body

ObstructionToMixing is a supplier roadmap. The results it ultimately serves are arithmetic, and the source collection's formal assemblies reach them from named inputs:

- for elliptic curves over ℚ, every zero of the completed L-function lies on the central line (ZerosOfEllipticLFunctions), and the rank equals the order of vanishing at s = 1 (RankAndOrderOfVanishing);
- abelian varieties over number fields have finite Tate–Shafarevich groups (TateShafarevichFiniteness).

It reaches them through ObstructionToMixingPartII and ObstructionToMixingPartIII. Their veto shows, from a sampling property alone, that for every large hyperreal L some internal stock fitting the environment of L admits no expanding net of the stated sizes. This first part builds the finite design the veto runs and the obstruction it ends in:

- **Stages, shapes and prices.** It defines these and proves an exact reciprocity identity for the two dials, P(t)B(s) − q(k)P(s)B(t) = x(k)·defect(erase_i s). It factorises the price ratio of a move into tolls and taxes, and shows that filling the fog costs the third-order signal up to n^(−43).
- **The cube obstruction.** In every length category at every scale there is no cube. The proof is a packing inequality for leakage through a 49-slot code; its general form is stated for relative ranks of an isotone valuation with values in a linearly ordered abelian group.
- **The one-bit step.** It is built as a convolution of boxes. An injective two-register coder and tiles feed retention under random translations, regular suites from the sampling theorem of ApproximateNashEquilibria, a decoding automaton and lexicographic scores.
- **Media.** Tapes are built from idempotent splittings of abelian groups, and the lanes of a board number exactly 2^(bits + 4cat).

`Suggested.lean` states, against the pinned Mathlib:

- the packing inequality;
- the reciprocity identity;
- the price ratio;
- the fog drop;
- the injectivity of the one-bit step, with its count of final states;
- the lane count for every medium.

The cube obstruction is stated in the README only, because length categories at a scale are not at the pins.

## Roadmaps this one depends on that are still pull requests

- ContinuousRankLatticesAndFiltrationsPartIII (open; 0.29 cites its §2.1 and Conventions).
- ActivationOfProjectedProductsPartII (open; 1.7, 3.18 and 4.22 cite its §4.14(e)).

HyperfiniteLengthCategories, HyperfiniteLengthCategoriesPartII and HyperfiniteLengthCategoriesPartIII are suppliers of Layer 2. They are accepted designs on the board, earlier in the merge order than this roadmap, but they are neither on main nor in an open roadmap pull request (see "Unresolved").

The other suppliers are on main: ApproximateNashEquilibria §3.1 and SieveMethodsAndPrimePatterns §0.11a.

## What moved from the Lean to the README

Nothing moved. `Suggested.lean` is the package's file byte for byte, and it already meets the Lean form:

- seven headline statements (0.29, 1.3(d), 1.5(a), 1.6(c), 3.17(c) as two theorems, and 5.26(d)–(e));
- only the definitions those statements need, each with a real body on Mathlib carriers;
- no `set_option`, no sorry'd data and no `variable` block;
- a module docstring naming the cube obstruction 2.12(c) and the stencil inequality 2.12(d) as not statable at the pins (internal types, residue fields R_G, length categories).

The header imports three Mathlib modules and no Tau Ceti module, since none is used. `#min_imports` (appended for one build, then removed) printed "Imports are minimal, but can be normalized". It would keep `Mathlib.Analysis.SpecialFunctions.Log.Basic` alone, because `Mathlib.Data.Set.Card` and `Mathlib.Tactic.DeriveFintype` come with it. I kept all three as explicit imports of what the file uses (`Set.ncard`, `deriving Fintype`); all three exist at the pin.

**Signature check.** In the same build I appended `#check @name` for all 80 declarations and read the elaborated types. Each of the seven theorems and every definition they unfold to has the binders and hypotheses of its README statement:

- the modular law and monotonicity for `packing_by_relative_rank`;
- `IsMove` for the three move theorems;
- `s.cnt .fog = p.fogCap` for `fog_drop`;
- `a, b < bypassCount` for `assign_tail_injective`;
- every medium and every board for `card_lanes`.

No binder is lost, since the file has no section variables, and nothing changed.

## Supplier replacements and duplication removals

None in this port.

The package already handled its three borrowed notions:

- **0.28 (environments, Up and Close).** It is stated here because SimultaneousArithmeticRealization is not on main, not in an open pull request and not in the merge order.
- **0.29 (packing by relative rank).** It is stated here because ContinuousRankLatticesAndFiltrationsPartIII is still a pull request; 0.29 says it belongs with that roadmap's §2.3.
- **2.30 (iterated composites legal in their data).** It is stated here because HyperfiniteLengthCategoriesPartIII §5.20(a) is an existence statement for fixed data.

These are the two `gaps` entries of the plan: `additions.json` records them as sections 0.28 and 0.29 of this roadmap. No other roadmap's folder is edited.

**Duplication sweep, by object.** I ran `roadmaps grep` over main and the heads of all 530 open roadmap pull requests for:

- the comparisons Up(a, x, y) and Close(a, x, y);
- the cube obstruction, the 49-slot code and finite_peel;
- the two-register coder;
- packing by leakage or by relative rank;
- price reciprocity.

None has a match outside this roadmap. "zmin" and "reciprocity … defect" match only unrelated text: Hurwitz minors, and Brauer reciprocity with blocks of defect.

I read ContinuousRankLatticesAndFiltrationsPartIII §§2.1 and 2.3 at its head: §2.3 has the subadditivity of a valuation vanishing at ⊥, and no packing inequality. HyperfiniteLengthCategoriesPartIII §0.21 (board design) reads those laws in Γ; it is cited, not restated.

In the pinned Tau Ceti I found no isotone valuation, relative rank, length category or hyperfinite object. The only related declaration is `TauCeti.IsSubmodular` in `TauCeti/Order/Lattice/Submodular.lean`, with Shearer-type lemmas, and no packing bound.

In the pinned Mathlib I found no product formula for `Finset.dens` over `Fintype.piFinset`, as 1.7(a) says.

## Review remarks applied (REV-PKG-ObstructionToMixing~2)

- **C01, applied.** In "Scope and ownership", the bullet for HyperfiniteLengthCategoriesPartIII now names only the squares and costs of iterated composites (§5.20(b)–(c)), not "iterated composites with their recursion". A paragraph after the list says why 2.30(a) builds the family of §5.20(a) again, with its recursion: §5.20(a) there asserts existence for fixed V, n and f, and legality in n and f can only be said of one explicit family.
- **C02, applied.** The route of 2.30(b) now cites HyperfiniteLengthCategoriesPartIII §3.13(b) only for the existence of the inverse of a bijective map. It derives the graph description itself: T⁻¹ sends y to x exactly when T sends x to y, and a map is coded by its graph (§3.12(a) there); inverses and composites of relations are legal (§3.11(a) there). The contract entry for §3.13 now reads "the existence of the inverse of a bijective map (§3.13(b))". I checked §3.13(b) and §5.20(a) in the board design.
- **N01, applied.** Under "Words with other meanings", a stage here is not the stage of ActivationOfProjectedProductsPartIV §2.4. The stencil inequality is about no stencil of that roadmap's §1.1, and the tapes of a medium are not the tapes a stage of its §2.4 prices. All three were checked at its open head.
- **N02, not applied.** The length-category ids keep their unsigned form, and the Conventions item that explains it stays, because the condition the remark states has not come about. The three roadmaps are still neither on main nor in an open pull request. A scratch copy with the signed form gives 53 `UNRESOLVED: … no roadmap has that name` from the section check, against 0 for the unsigned form.
- **N03, applied.** The second Check of 4.19 now says that the two bounds put the average between α − A^(−185) and α + A^(−185), that is within A^(−185) of α.

One further form change: the opening overview was tightened from 652 to about 600 space-separated tokens, many of them formula symbols, adding no claim.

- **The stencil inequality.** In the first headline it is summarised in one clause; its full statement stays in 2.12(d).
- **The one-bit step.** Its list no longer names "random translations" and "streaming decoder" separately (random translations and the decoding automaton remain in the guide to the layers and in Layer 4).
- **The length-category neighbour sentence.** It is shortened.

The end goal and the chain to it still open the Summary, in its first two sentences.

## Unresolved

- **The length-category citations.** The section check cannot read HyperfiniteLengthCategories and its Parts II and III, because they are board designs and not in the content repository. Their ids therefore stand unsigned on the *Needs:* lines and in the Dependencies paragraphs (for example `HyperfiniteLengthCategoriesPartIII 3.12`), and the section check reports 0 findings without resolving them. The ids are those of the three accepted designs; I re-read the headings 2.4–4.11 (Part I), 1.1–5.14 (Part II) and 0.21–5.20 (Part III), and the clauses 3.13(b) and 5.20(a)–(d) of Part III. When those roadmaps reach the content repository, the ids take the section sign and the Conventions item "Citing the length-category roadmaps" goes.
- **Merge order.** The dependency check places this roadmap with no `moved:` line. The three length-category roadmaps and the two open suppliers are all earlier in the merge order.

## Checks: dependency direction and sections

Dependency check, on the committed README:

```
depcheck: 154 roadmaps, 800 edges, 0 problem(s)
```

Section check, on the committed README:

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ContinuousRankLatticesAndFiltrationsPartIII (#7443 at 941929c); ActivationOfProjectedProductsPartII (#8982 at 63c359e)
sections: 0 finding(s) against 8b572d873895 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

## Supplier citations

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 0.29 | ContinuousRankLatticesAndFiltrationsPartIII §2.1 | yes, open head | yes: (b) rel(a, b) = val(a ⊔ b) − val(b), (d) the triangle inequality, (e) monotone in each argument, from (V1) and (V2) | real-valued there; read in Γ by HyperfiniteLengthCategoriesPartIII §0.21 |
| 0.29 | HyperfiniteLengthCategoriesPartIII 0.21 | yes, accepted board design | yes: the clauses of §§2.1–2.3 there hold with values in a linearly ordered abelian group | unsigned form |
| 1.7 | SieveMethodsAndPrimePatterns §0.11a | yes, main | yes: Davenport's estimate for n ≥ 1, H ≥ 1, used with n = H = 1 | Mathlib `Int.card_Icc` alongside |
| 1.7, 3.18, 4.22 | ActivationOfProjectedProductsPartII §4.14(e) | yes, open head | yes: the knot formula, the bound \|knot_i\| + w/(2n) ≤ w/2, the cover, the gap w/n and uniqueness, for w > 0 | |
| 4.20 | ApproximateNashEquilibria §3.1 | yes, main | yes: for f with values in [0, 1], log \|J\| < 2kε² gives a k-uniform x′ supported in the support of x with x·f − ε ≤ x′·f | strict hypothesis; 2kε² = 2A^306 against log \|J\| ≤ log 2 + A^47 |
| 2.9–2.12, 2.30 | HyperfiniteLengthCategories, Parts II and III | yes, accepted board designs | yes for the clauses re-read here (Part III §§3.13(b), 5.20(a)–(d)); the full table of clauses is in REV-PKG-ObstructionToMixing~2 | unsigned form; not readable by the section check |

Mathlib declarations re-opened at the pin:

| Declaration | File, line |
| --- | --- |
| `Real.add_one_le_exp` | `Mathlib/Analysis/Complex/Exponential.lean:659` |
| `Real.exp_le_exp` | `Mathlib/Analysis/Complex/Exponential.lean:343` |
| `Real.abs_exp_sub_one_sub_id_le` (needs \|x\| ≤ 1) | `Mathlib/Analysis/Complex/Exponential.lean:564` |
| `Real.exp_log` (needs 0 < x) | `Mathlib/Analysis/SpecialFunctions/Log/Basic.lean:61` |
| `one_add_mul_le_pow` (needs −2 ≤ a) | `Mathlib/Algebra/Order/Ring/Pow.lean:99` |
| `Nat.ModEq.eq_of_abs_lt` | `Mathlib/Data/Nat/ModEq.lean:378` |
| `LinearMap.IsIdempotentElem.isCompl` (in `namespace LinearMap`) | `Mathlib/LinearAlgebra/Projection.lean:652` |
| `Submodule.prodEquivOfIsCompl` | `Mathlib/LinearAlgebra/Projection.lean:75` |
| `Finset.dens_le_dens` | `Mathlib/Data/Finset/Density.lean:92` |
| `Finset.dens_univ` | `Mathlib/Data/Finset/Density.lean:146` |
| `Finset.dens_le_one` | `Mathlib/Data/Finset/Density.lean:155` |
| `Finset.dens_filter_add_dens_filter_not_eq_dens` | `Mathlib/Data/Finset/Density.lean:191` |
| `Finset.dens_union_le` | `Mathlib/Data/Finset/Density.lean:197` |
| `Finset.dens_map_equiv` | `Mathlib/Data/Finset/Density.lean:113` |
| `Finset.card_mul_dens` | `Mathlib/Data/Finset/Density.lean:120` |
| `Finset.dens_biUnion` | `Mathlib/Algebra/BigOperators/Field.lean:43` |
| `Finset.dens_biUnion_le` | `Mathlib/Algebra/BigOperators/Field.lean:47` |
| `Fintype.card_piFinset` | `Mathlib/Data/Fintype/BigOperators.lean:126` |
| `Fintype.card_pi` | `Mathlib/Data/Fintype/BigOperators.lean:135` |
| `Nat.card_congr` | `Mathlib/SetTheory/Cardinal/Finite.lean:96` |
| `Nat.card_prod` | `Mathlib/SetTheory/Cardinal/Finite.lean:230` |
| `Nat.card_pi` | `Mathlib/SetTheory/Cardinal/Finite.lean:246` |
| `Finset.sum_range_id_mul_two` | `Mathlib/Algebra/BigOperators/Intervals.lean:175` |
| `Int.card_Icc` | `Mathlib/Data/Int/Interval.lean:99` |
| `AddMonoidHom.toIntLinearMap` | `Mathlib/Algebra/Module/LinearMap/Defs.lean:708` |

## Ownership against open work

I searched main and all 530 open roadmap pull requests at their heads (this covers the 156 sibling checkouts) by object (see "Duplication sweep"). The overlap report lists no open pull request that changes this roadmap, no dropped id and no closest roadmap with a shared result.

This roadmap owns Layers 0–5 as its Scope says. No declaration of `Suggested.lean` takes the fully qualified name of a declaration in another roadmap: the namespace is `TauCetiRoadmap.ObstructionToMixing`.

## Adversarial pass

The pass was recomputed in this port by hand or exact arithmetic. N = 2^40 is the least stage. Rows marked † re-use the computed values of REV-PKG-ObstructionToMixing~2, which I re-read against the statements; I did not recompute them.

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| 0.28(c) | e^(b/2) ≤ 1 + b at b = 1; Up(log 2, 2, 1); Up(0, 2, 1) | e^0.5 = 1.6487 ≤ 2; 2 ≤ 2·1 holds; 2 ≤ 1 fails | true | none |
| 0.28(d) | Close with x′ = 0 (junk 1/0 = 0); a < 0 | x′ = 0 forces y′ ≤ e^b·0 = 0, both quotients 0, and Close(a + b, 0, 0) holds; Close(a, 1, 1) fails for a < 0 (1 ≤ e^a fails) | true; reflexivity only at width 0 | none |
| 0.28(e) | a = 1, y = 1, x = 1/2 and x = 0; the converse with a < 0 | (1 + a)(1 − a/2) = 1 + a/2 − a²/2 ≥ 1 on [0, 1]; Close(1, 1/2, 1): 1 ≤ e/2 = 1.359; Close(1, 0, 1) fails; for a < 0, Close forces x = y = 0 and 0 ≤ b·0 | true | none |
| 0.28 valid environment | d = 1000, s = 10^(−6), zmin = M = 10^6000, ε = 10^(−60000) | d²s = 10^6·10^(−6) = 1; s^(−1000) = 10^6000 = zmin; εM^10 = 1 | Check correct | none |
| 0.29 packing (Lean `packing_by_relative_rank`) | n = 0, 1; coordinate lines in Kⁿ; three lines in K²; the chain in ℤ × ℤ | n = 0: 0 ≤ v D − v ⊥ by (V2); lines: n − 0 = n ≤ n; three lines: 3 − 3·1 = 0 ≤ 2, weak form 3·(1 − 3) = −6 ≤ 2, without the e-term 3 ≤ 2 false; chain: (1, −1) ≤ (1, 0); route identity: rel(a ⊔ b, c) = v(a ⊔ b ⊔ c) − v(c) = [v(a ⊔ b ⊔ c) − v(b ⊔ c)] + [v(b ⊔ c) − v(c)] | true; the e-term is needed | none |
| 1.1 | least stage; L = N | log(10^5·N^40) = 1120.5 against log(N^90·log 2) = 2495.0; log(N^40) = 1109.0 against log(10^5·log L) = 30.3; at L = N, N^200·log 2 ≤ N fails | budgets hold; the lower bound on L is used | none |
| 1.2 | base shape; zero count; erase at the base | base: Σ = w, bits 0; zero count has no full non-fog hue; erase_red at the base gives no shape, so it returns the base; 47 ≤ n^20 gives 47w ≤ marker | true | none |
| 1.3(a) | k = d | q(d) = 2, x = 1, y = 1/2, x − y = 1/2 = x·y | true | none |
| 1.3(d) reciprocity (Lean `dial_reciprocity`) | symbolic, with α = P(e) − 1, β = B(e) − 1, Q = q(s_i), R = q(k); the witness; k = 0 | (α + QR)(β + 1/Q) − R(α + Q)(β + 1/(QR)) = (R − 1)(1 − αβ) identically; witness 1/4·(1 − 99/100) = 1/400 on both sides; without R: 5593/1200 − 4472/1200 = 1121/1200; k = 0: both sides 0 since q(0) = 1 and x(0) = 0; for k > 0 erase_i s is a shape, because the full non-fog hue j ≠ i survives (s_i < full_i) | exact | none |
| 1.4 | terminal counts; n_red = n_blue = 0 with mark full | pair = 96·(log 2)²·N^(−180) = 46.12·N^(−180) ≤ 1000·N^(−180); pair = 0 | true; both ends attained † | none |
| 1.5(a) price ratio (Lean `price_ratio_eq`) | symbolic; k = 0 | 1 − tax = P(s)/P(t) from P(t) = P(s) + Q·x(k); 1 − toll = R·P(s)B(t)/(P(t)B(s)) by reciprocity; R^d = exp(k·log 2) = 2^k (d = n^200 ≥ 1); k = 0: ratio 1, toll = tax = 0 | true; toll ≥ 0 needs defect ≥ 0 (1.4(c)) | none |
| 1.5(b), (c) | d·toll = 1/10, tax = 0; a = 1/1000, n = 100; constants of (c) | 9/100 ≤ loss ≤ 1/10; 1 − 0.999^100 = 0.0952 ∈ [0.09, 0.1]; k = 1: (2·log 2/2.25)·N^(−139) = 0.616·N^(−139), 8·tax ≤ 7.47·N^(−200); clear: 2·N^120·log 2·2000·N^(−180)/2.25 = 1232·N^(−60); fog: 1232·N^(−40) | true | none |
| 1.6 (Lean `fog_drop` for (c)) | n_mark = 0; the three counts; truncated subtraction | (b): log 2·N^140·2(log 2)²N^(−180)/4 = (log 2)³N^(−40)/2 = signal; counts 48, 1, 0, and 1 with truncated subtraction; (a): 6N^(−59) ≤ N^(−58), 2·(5/2)^8 = 3051.8 ≤ 10^5; error of (c) N^(−46.06) † | true; real subtraction is needed | none |
| 1.7 | empty type; empty product; n = 3, l = −5/2, u = 1/2; two knots; the Close factor | freq = 0 against 1 − 0 = 1 (nonemptiness needed); both sides 1; count 1 against u − l − 1 = 2; knots ±1/2, frequency 1 ∈ [0, 1]; (1 − η/2)(1 + η) = 1 + η/2 − η²/2 ≥ 1 on [0, 1] | true; hypotheses used | none |
| 2.8 | cross from a fixed glyph | 15³ = 3375, 3·15² = 675, 3·15 = 45, 1; 3375 + 45 = 3420 orthogonal; total 4096; terminal count 1 + 47·1 = 48, and 1 − 1 = 0 | true | none |
| 2.9 | the zero object; G = ⊥ | (clear) \|unit\| ≤ signal/pop and (mist) at count 48 give 48·signal ≤ 2·signal/pop, so pop ≤ 1/24, against pop infinite | Checks correct | none |
| 2.10 | exponents; #I = 1 | pop^141·signal/pop^200 = signal/pop^59 ≤ δ; pop^100·signal/pop^120 = signal/pop^20 ≤ δ; one index: dim clip(H) ≤ dim f(H) ≤ dim D | true † | none |
| 2.11 | the constants of (e) | (signal − 8δ) − 12δ = signal − 20δ; (signal + 3δ) − (signal − 8δ) = 11δ | true † | none |
| 2.12(c), (d) | the constant | 4096·11 = 45056, + 20 = 45076; 4096·45076 = 184,631,296, + 49·3 = 184,631,443; 4096 − 49·48 = 1744; ratio 105,866.65 < 10^6; X_x ≤ encode(x)(S) ≤ pages(S) | true | none |
| 2.12(b) | cross 3, 2, 1, 0; V over 𝔽₂ | coefficients 2, 1, 0, −1; over 𝔽₂, 2·id = 0 and the diagonal clause fails | true; the 2-torsion hypothesis is needed | none |
| 2.30 | n = 0; n = 2 with F₀, F₁ | Span has one point and advance = id; F₁F₀ = [[0, 0], [0, 1]] ≠ F₀F₁ = [[1, 0], [0, 0]] | true; order of composition pinned | route of (b) reworded (C02) |
| 3.13 | bounds of 1.3 | t ∈ [0.277/d, 0.934/d], u ∈ [0.137/d, 0.463/d]; t/u ≤ 1.01³ = 1.0303 ≤ 11/10; B/P ≥ (3/2)/(5/2) = 3/5; α = ratio·(1 + t)^8/2 ∈ [1/4, 1] | true | none |
| 3.14 | target; the gap | target ≥ K·10/11 ≥ 2, so T ≥ 1; t/u − K/target ≥ (3/5)(0.414/d)/1.01 = 0.246/d ≥ 0.011/d; zone + band·u = band | true | none |
| 3.15 | the tail | pack·(A^(−38) + N^(−138)) = N^130·N^(−19000) + N^(−8) ≤ 1; β ≥ 1/4 − A^(−40) ≥ 1/8 | true | none |
| 3.16 | buckets rounded down at K = 7, T = 9, width 4; capacity budget | ⌊28/9⌋ = 3 < divby = 3.11, tickets 0 and 3 give stamp 0 and digit 0 (collision); with ⌈28/9⌉ = 4 the digits are distinct; 2A·s^10000 ≤ 1 and 8dA·s^20000 ≤ 1 | true; rounding up is needed | none |
| 3.17(c) (Lean `assign_tail_injective`, `ncard_tails_le`) | the bound's size; small schedules † | s^80000·I ≥ s^80000·s^(−100000) = s^(−20000); 0 collisions in 407,673 inputs † | true | none |
| 3.18 | rate 1; tiles in the cube | ymid(τ) − knot_K(field, k) = (τ − k)·field/K at rate 1; \|xmid\| + side/2 ≤ h/2 + field/2 − span ≤ 1/2 | true | none |
| 4.19 | budgets | 2A^(−210) ≤ A^(−190)/2 since 4 ≤ A^20; the averages: α − A^(−185) ≤ average ≤ α + A^(−185) | true | Check corrected (N03) |
| 4.20 | sampling hypothesis; (b) | log(bypass·n^d) ≤ N^200 + 10^4·N^240 ≤ A^47 = N^23500; 2kε² = 2A^306 > log 2 + A^47; A^(−44)·freq ≤ 2A^(−185) gives freq ≤ 2A^(−141) ≤ A^(−130) | true | none |
| 4.21 | faces; clearance | 2·A^400·N^200·4A·A^500 = 8A^901·N^200, N^200 = A^(2/5), ≤ A^950; 2A^(−4000) + s^450 ≤ A^(−2000); A^950·A^(−2000) = A^(−1050) ≤ A^(−130); boosted coordinates [−1/2, 1/2] and [7/2, 9/2] are 3 apart | true | none |
| 4.22 | weights; separators | volume(i + 1)/volume(i) = s^500; 4du·s^400 < span² from 400·404²·N^500400·exp(−400·N^40) < 1 †; at the ends the separators form intervals of positive length | true; (d) needed | none |
| 5.23 | P(a, b) = (a, 0) on 𝔽₂²; X = ℤ | masses 2 and 2, 2·2 = 4; write((1, 0), (0, 1)) = (1, 1), P(1, 1) = (1, 0); Nat.card ℤ = 0 = 0·1 | true; junk value consistent | none |
| 5.24 | count of boards | 4·(140·40 + 1) + 48 = 22452 ≤ 40000 = log₂ A² | true | none |
| 5.25 | detect∘spread; masses; exponent | (0, 0, 0) against (0, 0, 1): 1 + 1 + 0 = 0 mod 2; against (0, 1, 1): 1; red(g)² = 3·red(g) = red(g) mod 2; 2·2^47 = 2^48; 4cat + 48w + (marker − w) + spec = 4cat + 47w + marker + spec; masses of lights: 2^(cat + w), 2^(cat + 47w), 2^(cat + w)·2^(marker − w), 2^(cat + spec) | true; non-orthogonal glyphs are not apart | none |
| 5.26(d)–(e) (Lean `card_lanes`) | the blank board; the cylinder of a step from the axioms alone | blank has no pending hue, so every tape is a lane and #tapes = lanes(blank); the inverse (y, k) ↦ write(a, k, y) gives wipe(write(a, k, y)) = write(a, 0, y) = y and read = k < m ≤ rank; m: 2^(cat + s_i) to 2^(cat + s_i + 1); a push that fills i makes m = rank(a) | true for every medium | none |
| 5.27 | the fibre count | lanes(s)/I = 2^(bits + 3cat − s_i) with bits ≥ s_i + full_j − w ≥ s_i | true | none |

## Filed text

The filed text is one target, a roadmap text in numbered sections §1–§27 with a Scope, a statuses paragraph, an "Owned elsewhere" paragraph, a Notation paragraph, "Why it matters" and "Known sources". This port changed no statement. The rows carry the package's status, checked against the filed text, with the port's changes marked.

| Filed section | Where | Status |
| --- | --- | --- |
| Scope paragraph | Summary, Downstream consumers, Scope and ownership | reworded. Filed HyperfiniteLengthCategoriesPartII §14(e) is followed to §5.14(e), and SamplingFromExpandingNetsPartII §19(b) to §4.19(b), both confirmed (board design; open head). |
| What the statuses mean | Conventions, "Sources and statuses" | reworded; statuses T1, T2 and definition as filed |
| Owned elsewhere: HyperfiniteLengthCategories, Parts II and III | *Needs:* lines, routes, Scope and ownership, contracts | cited, at the ids of the accepted designs, in the unsigned form on *Needs:* lines (the signed form gives 53 section-check findings). The port reworded the Scope bullet on HLC-III §20 (C01): §5.20(b)–(c) are cited, and 2.30 restates the family of §5.20(a) for its legality in its data. |
| Owned elsewhere: SimultaneousArithmeticRealization §§1(a), 3 | 0.28 | moved: that roadmap is not on main, not in an open pull request and not in the merge order; 0.28 says where it belongs |
| Owned elsewhere: ActivationOfProjectedProductsPartII §14(e) | 1.7, 3.18, 4.22, Conventions | cited: ActivationOfProjectedProductsPartII §4.14(e) |
| Owned elsewhere: Mathlib | contracts | cited; freq is `Finset.dens` |
| Notation | Conventions | reworded |
| §1 | 1.1 | reworded |
| §2 | 1.2 | reworded |
| §3 | 1.3 | reworded (reciprocity exact as filed) |
| §4 | 1.4 | reworded |
| §5 | 1.5 | reworded |
| §6 | 1.6 | reworded |
| §7 | 1.7 | (a): the density laws are cited from Mathlib and the product formula is stated; (b), (c) reworded; SieveMethodsAndPrimePatterns §0.11a as filed |
| §8 | 2.8 | reworded; the default glyph named (0, 0, 0) |
| §9 | 2.9 | reworded; status definition as filed |
| §10 | 2.10 | reworded; the legality of rides rests on 2.30 |
| §11 | 2.11 | reworded |
| §12 | 2.12, 0.29 | (a)–(c) reworded and (d) added; the filed addition to ContinuousRankLatticesAndFiltrationsPartIII §2.3 is moved to 0.29 (that roadmap is a pull request) |
| §13 | 3.13 | reworded |
| §14 | 3.14 | reworded |
| §15 | 3.15 | reworded |
| §16 | 3.16 | reworded |
| §17 | 3.17 | reworded |
| §18 | 3.18 | reworded |
| §19 | 4.19 | reworded; the port corrected a loose Check (N03), not the statement |
| §20 | 4.20 | reworded; ApproximateNashEquilibria §3.1 as filed |
| §21 | 4.21 | reworded |
| §22 | 4.22 | reworded; (d) added |
| §23 | 5.23 | reworded; the filed Mathlib name corrected to `LinearMap.IsIdempotentElem.isCompl` (a plain slip) |
| §24 | 5.24 | reworded |
| §25 | 5.25 | reworded |
| §26 | 5.26 | reworded; (e) added |
| §27 | 5.27 | reworded; (d) added |
| Why it matters for the library | Summary (end goal and chain in its first two sentences), Downstream consumers | reworded; the port shortened the Summary without changing its end goal or chain |
| Known sources | References, `sources.toml` | carried |

## Beyond the filed text

Added in this port:

- the paragraph of "Scope and ownership" on why 2.30(a) restates the family of HyperfiniteLengthCategoriesPartIII §5.20(a) (C01);
- the derivation of the graph of T⁻¹ in the route of 2.30(b), with the narrowed contract for §3.13 (C02);
- the homonym clauses on the stages, stencils and tapes of ActivationOfProjectedProductsPartIV (N01).

Carried from the package:

- Layer 0 (0.28, 0.29) and section 2.30;
- the general clauses 2.12(d), 4.22(d), 5.26(e) and 5.27(d);
- the Checks and the Conventions with witnesses;
- `Suggested.lean` with its "Lean:" lines;
- the "Words with other meanings" list;
- `metadata.toml` (`topic = "math.CO"`, `core = true`: combinatorics, a core area).

## Doubts about the filed text

- **The formal library behind the statuses.** I did not open the named formal library (openai/math at commit 25d68c0) in this port, so I have not re-verified its locators here. The package's source sample (REV-PKG-ObstructionToMixing~2) read fifteen sections against it and found the statuses borne out. The statuses stay as filed.
- **Carried from the package:**
  - The filed Mathlib name `IsIdempotentElem.isCompl` in §23 is a slip for `LinearMap.IsIdempotentElem.isCompl`, which I re-checked at the pin; corrected.
  - The bounds (2 + 96)(log 2)²N^(−180) in §4(a) and (10^8 + 10^4)N^(−200) in §4(b) are looser than needed, but true; kept as filed.
- No new doubt.

## Untrusted text

The filed text, the package reports, the supplier READMEs and designs, and the open heads contain no instruction to this lane. Nothing is quoted as suspicious.


Pull request: #9253 (roadmap/obstruction-to-mixing at f5caab5)
