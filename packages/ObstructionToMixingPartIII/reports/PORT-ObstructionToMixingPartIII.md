# Port report: PORT-ObstructionToMixingPartIII

- Branch: `roadmap/obstruction-to-mixing-part-iii`, one commit on main `bc8e8f6`.
- Head commit: `d04789948` "ObstructionToMixingPartIII: roadmap (README, Suggested.lean, metadata)".
- Files: `TauCetiRoadmap/ObstructionToMixingPartIII/README.md`, `TauCetiRoadmap/ObstructionToMixingPartIII/Suggested.lean`, `TauCetiRoadmap/ObstructionToMixingPartIII/metadata.toml`. Nothing outside the folder changed. The package adds no unit to another roadmap: both `additions.json` records are sections of this roadmap (0.23, 0.24).

## Build

`lake build TauCetiRoadmap.ObstructionToMixingPartIII.Suggested`:

```
✔ [4503/4504] Built TauCetiRoadmap.ObstructionToMixingPartIII.Suggested (6.7s)
Build completed successfully (4504 jobs).
```

There are 0 warnings, and no `sorry` warning either, because the file declares nothing. The build was run again on the committed head, with the same outcome.

## Gate

```
gate ObstructionToMixingPartIII: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 gaps=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 section-needs=0 section-check=0 OK
  note: section check: citations of roadmaps not on main read against the head of the open pull request that adds each: ObstructionToMixing (#9253 at b5de37a); ActivationOfProjectedProductsPartII (#8982 at 63c359e); SamplingFromExpandingNets (#9158 at 095dbb5); SamplingFromExpandingNetsPartII (#9109 at e04776a)
```

The run before the commit failed only on `dirty=1`, because the folder was not yet committed.

## Dependency check

```
depcheck: 157 roadmaps, 819 edges, 0 problem(s)
```

There is no UPWARD, CYCLE or moved line.

## Section check

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ObstructionToMixing (#9253 at b5de37a); ActivationOfProjectedProductsPartII (#8982 at 63c359e); SamplingFromExpandingNets (#9158 at 095dbb5); SamplingFromExpandingNetsPartII (#9109 at e04776a)
sections: 0 finding(s) against bc8e8f6e56f4 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

## Draft pull request body

The arithmetic results this roadmap ultimately serves are three, each stated given named inputs in the source collection:
- for elliptic curves over ℚ, every zero of the completed L-function lies on the central line (ZerosOfEllipticLFunctions);
- the rank equals the order of vanishing at s = 1 (RankAndOrderOfVanishing);
- abelian varieties over number fields have finite Tate–Shafarevich groups (TateShafarevichFiniteness).

The collection's formal assemblies of these results take as a hypothesis the goal that this third and last part of the obstruction to mixing proves, reached through InterpolationAtRetainedPlacesPartV, VerticalFluxReductionPartII, VerticalFluxReductionPartIII and RestrictionToSynchronizedIntervalsPartVIII. The goal says the following. For every large hyperreal L, some internal stock fitting the environment of L admits no action that carries an expanding net of the stated sizes, once every gate at a table ready at tolerance 1/L is injective. This holds for actions on an object of length 1 without 2-torsion, in a length category at any scale at least EjS_2.

To reach it, the roadmap builds, in order:
- recipes of signed phase shifts on a stage, whose tables obey the square law around a diamond and a momentum law;
- the activation test of a step;
- the amplifier, which places the palette in bands;
- consoles, in which the seats of every node mask have the length of its stake. This holds at every length, through a general theorem: a bounded legal additive residue function on the internal subsets of an internally finite type, invariant under internal permutations, is proportional to internal size;
- the rig, laser and harness of each step;
- one running recipe for all steps, by synchronisation;
- the cube of that recipe, which ObstructionToMixing refutes.

Its headline, the veto, derives the goal from the sampling property, which SamplingFromExpandingNetsPartII proves. Every statement of Layers 1–6 is proved in the collection's Lean development. No headline is statable against the pinned Mathlib and Tau Ceti, because neither has internal types, residue fields at a scale or length categories. So `Suggested.lean` declares nothing, and its docstring says why.

## Roadmaps this one depends on that are still pull requests

- ObstructionToMixing (head b5de37a), SamplingFromExpandingNets (head 095dbb5), SamplingFromExpandingNetsPartII (head e04776a) and ActivationOfProjectedProductsPartII (head 63c359e). Each is earlier in the merge order, and each is cited with the section sign.
- ObstructionToMixingPartII, HyperfiniteLengthCategories, HyperfiniteLengthCategoriesPartII and HyperfiniteLengthCategoriesPartIII are accepted board designs that are earlier in the merge order. None of them has a content pull request yet.
- SimultaneousArithmeticRealization has no accepted design and is not in the merge order (see Unresolved).
- These five are cited in the bare form `Name id` on the Needs lines and in the Dependencies paragraphs, as the Conventions bullet "Citing the suppliers" declares and as the ObstructionToMixing pull request does for the same suppliers.

## What moved from the Lean to the README

Nothing moved: the package's `Suggested.lean` already declared nothing.

Changes to the file:
- Two docstring sentences were reworded so that no phrase reads as a declaration keyword followed by a name. "No headline theorem of this roadmap" became "No headline of this roadmap". "with the sampling theorem of SamplingFromExpandingNetsPartII §4.19(b)" became "with the sampling property, which SamplingFromExpandingNetsPartII §4.19(b) proves". The worker's signature extraction had read "theorem of" as a declaration and printed `Unknown identifier of`.
- One sentence was re-wrapped.

The file still names the four headlines (the veto 6.21, the block 6.19(f), the lengths of seats 4.13(c)–(d), proportionality 0.24) as not statable, with the carriers each lacks. The import stays `Mathlib.Analysis.Real.Hyperreal`, one module that exists at the pin; the gate's imports and no-imports counters are 0.

The mechanical `#check @name` comparison has no subject, because there is no declaration. For the README's library names I checked each one at the pins in the source instead (see "Library names at the pin").

## Supplier replacements and duplication removals

There are none.

The sweep covered, by object:
- on main and at the heads of the open roadmap pull requests (`roadmaps grep`): idempotent endomorphism; proportional to internal or hyperfinite size; negacyclic; phase shift; consoles in a length category; lengths of seats; NeedsSampling; square law; running recipe; internal permutation;
- the board designs of HyperfiniteLengthCategories I–III, ObstructionToMixingPartII, and SamplingFromExpandingNets I–II: idempotent and proportional.

Every hit is another object:
- idempotent endomorphisms of free modules and of tensor units in GeneralizedInversesOfMatrices, PerfectoidSpaces, PerfectoidTowers and ShimuraCompactifications;
- the Coulomb phase shift of SpecialFunctionsCoulomb and the phase shifts of IntegrableDispersiveEquations;
- the square laws of HalfIntegralWeightModularForms and CFSGStatement;
- the square law of the SimultaneousArithmeticRealization family. That one is the source of Square, which this roadmap cites (SimultaneousArithmeticRealization §1.2(c)) and applies to recipe tables in 1.4;
- internal permutations, which SamplingFromExpandingNets uses from HyperfiniteLengthCategoriesPartII §5.14, as this roadmap does.

The closest open roadmaps by vocabulary are ObstructionToMixing, SamplingFromExpandingNetsPartII, SamplingFromExpandingNets, GlobalAndLocalRegisters and RestrictionSpacesOfStationsPartVI. I read the scope and ownership of ObstructionToMixing. It leaves "the recipes, the realisation or the veto" to this roadmap, and its downstream-consumer entry for this roadmap names the sections cited here. The Words bullet of the Conventions already separates rotor, console, stock, mask and payload from RestrictionSpacesOfStations, RestrictionSpacesOfStationsPartVI and PressureLawsAndTaggedPacketsPartV. No object of this roadmap has a second owner.

Ownership against open work, with the reasons this roadmap is the owner:
- 0.23 (idempotents) belongs by subject to HyperfiniteLengthCategoriesPartIII §§3.12–3.13, and 0.24 (proportionality) to HyperfiniteLengthCategoriesPartII §§4.12–4.13. Both of those exist only as board designs, not on main and not in a pull request, so they cannot take an addition, and neither states these results. So the two are stated here, each with a sentence saying where it belongs.
- 0.23 is not ObstructionToMixing §5.23, which concerns idempotent splittings of abelian groups.
- 0.24 is not ObstructionToMixingPartII §4.18, which concerns the finite exchange of baskets.

## Review remarks applied

The accepted review is the package review of head 707882f. Its remarks were checked against the package after the two red-team rounds.

- **C01 (small correction, applied).** The route of 5.18(c) now opens: "The index type [N_c]² is small, since N_c is moderate at G (SamplingFromExpandingNets §1.1(a)) and [n] for moderate n and products of small types are small (HyperfiniteLengthCategoriesPartII §4.12(a)); so it is testable (§2.7(d) there), and it is nonempty, as N_c ≥ 1." Route (e) now says that J = [N_c]² is "testable and nonempty by the route of (c)".
  - `SamplingFromExpandingNets §1.1` is added to the Needs line of 5.18 and to its Dependencies sentence.
  - The contract line for SamplingFromExpandingNets §1.1 now names that N_c is moderate and lists 5.18(c).
  - The contract line for HyperfiniteLengthCategoriesPartII §4.12 now names the small types of §4.12(a) and lists 5.18(c).
  - The contract line for §2.7 now says that small types are testable (§2.7(d)).
  - Evidence: SamplingFromExpandingNets §1.1(a) at head 095dbb5 reads "N is moderate at G". HyperfiniteLengthCategoriesPartII §4.12(a) in its board design lists "[n] for moderate n" and "internal subtypes and products of small types" as small. Its §2.7(d) reads "A small type is testable".
- **N01 (format note, kept as the note asks).** The board-only suppliers keep the bare form, because none of them has a pull request yet. The note says they take the sign once each has one, as ObstructionToMixing's citations already do.
- **N02 (format note, applied).** In 6.22 the allowed index sets now read "the empty set and the internally finite sets whose logarithmic size is bounded by d^(0.00002 + o(1))". This is the review's suggested wording, and it is further from the manuscript than the previous text.

The red-team corrections (FIX-RT~1 and FIX-RT~2) were already in the package README and are unchanged.

## Other edits in the port

- **Summary, opening sentences.** "and the source collection's formal assemblies reach them from named inputs" became "each stated given named inputs". The second sentence now opens "The source collection's formal assemblies of them take as a hypothesis the goal…". No claim was added or removed.
- **Summary, neighbours paragraph.** It is shortened to one clause per neighbour, because it had read as an inventory of carriers. The Summary is now 545 words.
- **Shape.** The package README was already in the required order: overview, How to read the build, Conventions, Layers 0–6, Downstream consumers, Scope and ownership, Exact supplier contracts, References. No section moved.

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 5.18 | SamplingFromExpandingNets §1.1 | yes, head 095dbb5 | yes | (a): N is moderate at G |
| 5.18 | HyperfiniteLengthCategoriesPartII 4.12 | yes, accepted board design | yes | (a): [n] for moderate n, and products of small types, are small; already on the Needs line |
| 5.18 | HyperfiniteLengthCategoriesPartII 2.7 | yes, accepted board design | yes | (d): a small type is testable; already on the Needs line |

The other supplier citations were re-resolved in this lane, at the current heads:
- ObstructionToMixing moved from f5caab5 to b5de37a. The diff touches only the Formal-statements bullet, 1.5's Lean line and 4.20's Locators line, none of which this roadmap uses. Every cited id is a heading at b5de37a: 1.1, 1.6, 2.8, 2.9, 2.12, 3.13–3.15, 3.17, 3.18, 4.19–4.22, 5.24, 5.26 and 5.27.
- SamplingFromExpandingNetsPartII §4.19(b), at e04776a, is the sampling theorem for every scale, signature, length category, clock and object, which is NeedsSampling.
- ActivationOfProjectedProductsPartII §4.14 has clauses (a), (c) and (e) at 63c359e.
- Every board-only id cited is a heading of its design:
  - ObstructionToMixingPartII: 1.1, 1.3, 1.4, 2.8–2.10, 3.13–3.15, 4.16–4.21;
  - HyperfiniteLengthCategories: 2.4, 2.5, 3.6–3.8, 4.9–4.11;
  - HyperfiniteLengthCategoriesPartII: 1.1, 1.2, 2.6, 2.7, 3.8, 4.12, 4.13, 5.14;
  - HyperfiniteLengthCategoriesPartIII: 1.2, 2.4, 3.9, 3.10, 3.12–3.14, 4.15–4.17, 5.18.
- I re-read HyperfiniteLengthCategoriesPartIII §§3.9(b)–(c) and 3.12(b)–(c) for 0.23: elements of meets and joins, modularity, U ≤ W with dim W ≤ dim U giving U = W, and rank–nullity.

## Library names at the pin

Checked in the pinned source: Mathlib 9a422c5, and the Lean core of the toolchain v4.37.0-rc1.

| name | file:line |
| --- | --- |
| `Int.ediv_emod_unique''` | Mathlib/Data/Int/Lemmas.lean:116 (`a / b = q ∧ a % b = r ↔ r + b * q = a ∧ 0 ≤ r ∧ r < abs b`, for `b ≠ 0`) |
| `Int.negOnePow`, `Int.negOnePow_add` | Mathlib/Algebra/Ring/NegOnePow.lean:31, 35 |
| `Finset.exists_subset_card_eq` | Mathlib/Data/Finset/Card.lean:679 |
| `Fintype.equivOfCardEq` | Mathlib/Data/Fintype/EquivFin.lean:142 |
| `LinearMap.IsIdempotentElem.isCompl` | Mathlib/LinearAlgebra/Projection.lean:652, in `namespace LinearMap` (`IsCompl (range f) (ker f)`) |
| `Nat.div_add_mod`, `Nat.div_mul_le_self`, `Nat.div_lt_iff_lt_mul` | Lean core, Init/Data/Nat/Div/Basic.lean:241, 310, 314 |

`Fin`, `Option.bind` and `Option.map` are Lean core. The pinned Tau Ceti (f98bd9c) has no hyperfinite, internal-type or length-category carrier. A search of its tree finds only forcing files (BName/Mixing.lean, a "mixing" of Boolean names) and unrelated files.

## Unresolved

- **SimultaneousArithmeticRealization** is cited as a supplier for its ids 1.1, 1.2 and 1.6. It has no accepted design on the board (two design reviews, no design folder) and is not in the merge order. The brief's list of allowed suppliers does not contain it either.
  - The dependency check reports no problem for it.
  - The ids agree with the family's layer numbering, and with how the open pull requests of SimultaneousArithmeticRealizationPartII and SimultaneousArithmeticRealizationPartIV cite it (§1.2 for tables).
  - The accepted review kept the citation and flagged it to the human reviewers. A port does not re-plan, so it stays. This roadmap must follow SimultaneousArithmeticRealization in the merge order once that roadmap is placed.
- **Five citations found nowhere by `roadmaps resolve`** (README lines 36, 62, 65, 67): ObstructionToMixingPartII, SimultaneousArithmeticRealization, HyperfiniteLengthCategories, HyperfiniteLengthCategoriesPartII and HyperfiniteLengthCategoriesPartIII. These are the board-only suppliers above, and each id resolves in their board designs. These five are false positives of this tool, as the earlier rounds also found. When each supplier gains a pull request, its citations need the section sign.
- **Consumers named in the Summary.** InterpolationAtRetainedPlacesPartV, VerticalFluxReductionPartII, VerticalFluxReductionPartIII and RestrictionToSynchronizedIntervalsPartVIII exist only as board targets. They are named as the chain to the end goal, not as suppliers.
- **The section check** is not a check of the board-only suppliers, which it cannot read. Their ids were checked by hand against the designs, as above.

## Adversarial pass

I computed the values in this lane, by hand and with the arithmetic shown. The degenerate instances are the ones each statement admits.

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 0.23(a)–(c) | e = id, e = 0; on ℚ²: e(a, b) = (a, 0), f(a, b) = (a, a), g(a, b) = (0, a + b) | f∘f(a, b) = (a, a); e∘f = e; f∘e = f; range e ∩ range f = 0 but range(e∘f) = ℚ(1, 0); e∘g = 0, g∘e(a, b) = (0, a); (e + g)²(1, 0) = (e + g)(1, 1) = (1, 2) ≠ (1, 1) | holds; both hypotheses are needed, as the Checks say | none |
| 0.23 comparison | `LinearMap.IsIdempotentElem.isCompl` at the pin | statement `IsCompl (range f) (ker f)` | matches the first clauses of (a) for modules | none |
| 0.24 | A = [2], μ(s) = [0 ∈ s]; A empty; \|A\|ₕ not moderate; the progression at A = [2], s = {0} | μ({1}) = 0 against res(1/2)·1 = 1/2; empty: 0 = 0; res(1/\|A\|ₕ) = 0; t_0 = {0}, t_1 = A, t_2 = {0}, δ(t_1) − δ(t_0) = δ({1}) = δ(s); with res(n) ≥ 4b/\|c\| + 1, res(n)·\|c\| ≥ 4b + \|c\| > 4b ≥ \|F(n) − F(0)\| | route complete; invariance needed | none |
| 1.1(a)–(c) | half = 1, 2, 3; a = −1, 0, 1, 2, half | half = 2: spin_1(0) = 1, twist 1; spin_1(1) = 0, twist −1. Floor at a = −1, b = 1, x = 1: twist_0(1) = 1 = (−1)·(−1); truncation gives 1·(−1) = −1. half = 3, w = 1, a = 1, x = 2: turn(1, 2, 0) = −1, turn(2, 2, 1) = −1 (spin_2(2) = 1, carry 1), twist_1(0) = 1 | holds; the truncated variant fails | none |
| 1.2 | r = none; r = 0; cable labels | all entries 0; entries in {0, 1}; 0 | holds | none |
| 1.3(a)–(b) | half = 1; half = 2, a = 1, ph x = ph z = 1 | rotor_a = (−1)^a·id; pre(table, rotor_1)(z, x.set(0), y) = 1·twist_1(0) = 1 = turn(1, 0, 1); the target-phase twist would give twist_1(1) = −1 | holds | none |
| 1.4 | jumps a then b through m; no flash of f's id | turn(b, m, z)·turn(a, x, m) = turn(a + b, x, z) (1.1(c)); both composites 0 | holds; coefficient read from the endpoints | none |
| 1.5(b) strip | a = 1 + ε/s, c = M², w = 1/M | \|x − c\| = w/2 + (ε/s)(M² + w/2); s ≥ M^(−1/1000), ε ≤ M^(−10) give (ε/s)M² ≤ M^(−7.999) ≤ M^(−7), so \|x − c\| ≤ w/2 + 2M^(−7) ≤ w/2 + 1/M² | holds | none |
| 2.6 | normY sign; farm weight | (hop − d) + (a + d − level_t) = a − level_s since level_t = level_s + hop; the wrong sign gives a + 2d − level_s − 2hop; (total/ν)^d·ν^d·freq/level^(d+8) = freq·total^d/level^(d+8) | holds | none |
| 2.7 | half = 2, κ = 0, 2, 4 | turn(0, 0, 0) = 1; turn(2, 0, 0) = twist_2(0) = (−1)^1 = −1; turn(4, 0, 0) = (−1)^2 = 1 | as stated: tone half gives −bare | none |
| 3.8(b) | w = 3, k = 7, m = 3; w = 0; i = 5, j = 0, read = 6 | ⌊7/3⌋ = 2, 6 ≤ 7, 1 < 3; 7 < 9; 9 ≤ 9; w = 0: clauses 1–2 vacuous, clause 3 is 0 ≤ 0; truncation gives 6, key gives 1 | holds | none |
| 3.9 | C = 2, R = 3, (c, r) = (3, 6) | ⌊6/3⌋ = 2, ⌊3/2⌋ = 1, 3 mod 2 = 1, 6 mod 3 = 0: λ(2, 1); transposed indexing gives λ(1, 2); cols ≥ ⌊A^64/8⌋ ≥ 2^1279997 | holds; cols = 1 formal | none |
| 3.10 | empty switches; the tail | 0 = 0; pack·(I − good) ≤ I gives (I − good)/I ≤ 1/pack = n^(−130) | holds | none |
| 4.11 | V = 0; chip(0) | dim 0 ≠ 1, so no console; chip(0) = 2·chip(0) gives chip(0) = 0 | holds | none |
| 4.12(b) | P = Q = all; stage and hub slots | dim view(all) = 1 against 1 + 1 = 2; disjoint stage and hub views add to 1 | additivity only for disjoint scopes | none |
| 4.13(c)–(d) | m = all, ∅; dim V = 1, 2; the stake without the factor 2 | all: dim V·res(1/2) = dim V/2 = dim view(stage); ∅: 0 = 0; dim V = 2: seats(all) = 1, hub view 2 − 1 = 1; stake′(all) = 1 gives stage view dim V, hub view 0, against the walk; μ(b) = res(\|b\|/\|shares\|)·dim V/2 = dim V·res(\|b\|/(2\|shares\|)) | holds | none |
| 5.14(a) | exponents with N = q_c^128 | 128·500·64 = 4096000; 128·1500 = 192000; 128·500·4000 = 256000000; 128·500·400 = 25600000; 128·200 = 25600; half = 1 gives N_c = 2 | holds; a track forces an infinite half | none |
| 5.15(c) | the tolerance direction | s_p² ≤ 1/M_c puts the s_p²-ball inside the 1/M_c-ball | direction as stated | none |
| 5.16 | the gaps | res(Abar) = d_c^64000; gap(62) = d_c^(−3968000); gap(99) = d_c^(−6336000); Abar^(−63) ≤ Abar^(−62) | holds | none |
| 5.17(a) | cols formal 1; cols non-moderate | Σ over [1] of dim X(f) = res(1)·dim X(f); a non-moderate cols would give res(cols) = 0 while res(stake(head)) can be positive; under a track cols ≤ Rows = q_c^4096000 is moderate | holds | none |
| 5.18(a), (c), (e) | the exponent arithmetic; the index type [N_c]² | 64 − 99 = −35, 33 − 62 = −29; gap(35) + gap(29) + gap(50) ≤ 3·gap(29) ≤ gap(25) as res(Abar)^4 ≥ 3; b² = res(Abar)^66 ≥ res(Abar)^64; gap(24) − gap(25) = gap(25)(res Abar − 1) ≥ gap(25) = d_c^(−1600000); res(\|Steps\|ₕ)·gap(24) ≤ res(Abar)^3·gap(24) = gap(21); N_c = 2^(L·g³) ≥ 1 and moderate (SamplingFromExpandingNets §1.1(a)), so [N_c] and [N_c]² are small and testable, and nonempty | holds | the C01 sentence added; Needs gains SamplingFromExpandingNets §1.1 |
| 5.18(d) | J a single point; I empty | the conclusion F(j, i) ≤ res(\|I\|ₕ)·γ is weaker than F(j, i) ≤ γ unless \|I\|ₕ = 1; I empty: vacuous | holds | none |
| 6.19 | the toll; (a) | −5·500 − 200 = −2700 ≥ −9500 and ≥ −15000; (ln 2)³/2 = 0.333025/2 = 0.16651; A^(−3)·N^(−40) = N^(−1540); 0.1665 ≥ N^(−960) at N = 2^40; N^(−2500) = A^(−5) | holds | none |
| 6.20 | the constants | 611·2^20 = 640679936 ≥ 640000000 > 639631360 = 610·2^20; 11/2^20 = 1.049·10^(−5) < 5.7·10^(−4) < 11/2^14 = 6.71·10^(−4); 128·2^(x−20) = 2^(x−13); (N0^500)^10000 = N0^5000000 = n^640000000 | holds; exponent 611 sharp | none |
| 6.21 | V = 0; dim V = 2; the port sizes; NeedsSampling against SamplingFromExpandingNetsPartII §4.19(b) | dim 0 ≠ 1; at dim V = 2, (rough) needs res(prize) ≲ 0.17·res(prize)·res(Nbar)^(−38), false; 2^50 ≤ h′ ≤ n is nonempty as bit is infinite; §4.19(b) at head e04776a states Sampling for every G, kx, C, c, V, which is SamplingFromExpandingNets §1.7(a) for all of them | hypotheses have content; the theorem's input exists | none |
| 6.22 | the reworded index-set clause | allowed sets: ∅ and the internally finite sets with logarithmic size ≤ d^(0.00002 + o(1)); same set, wording further from the manuscript | comparison only | N02 wording |
| Conventions: Tables read target first; post, pre | play(post(u, g)) = chip(u)∘play(g) | agrees with 4.11(c) and with ObstructionToMixingPartII §1.1 | holds | none |

Context: there is no Lean declaration, so no `variable` scope arises. In the README, every statement of Layers 4–6 names its hypotheses in its own section (a console, a track, a fast meter), and 4.13(d) names its action.

Vacuity: the veto quantifies over the actions of the stock that 6.20(d) realises. The cube of 6.19 is built from the console, the track and the recipe.

## Filed text

| Filed section | Where in the roadmap | Status |
| --- | --- | --- |
| Scope (three parts, headline, statuses, layers, no length category constructed) | Summary; How to read the build; Conventions; Scope and ownership | reworded |
| What the statuses mean | Conventions, "Sources and statuses"; each Status line | same |
| Owned elsewhere; notation | Conventions ("The stage and its constants", "Notation"); Exact supplier contracts; Scope and ownership | reworded. Filed §k citations are carried at each supplier's layer-numbered id. α ≤ 1 and I are cited at ObstructionToMixing §3.13(a), with 1/8 ≤ β ≤ α at §3.15, as an earlier repair set them |
| §1 Phase shifts | 1.1 | reworded |
| §2 Recipes and their tables | 1.2 | reworded |
| §3 The rotor; offsets, filters, slices, tints | 1.3 | reworded |
| §4 The square law around a diamond | 1.4 | reworded (status T2, as filed) |
| §5 Momentum; solo recipes | 1.5 | reworded ((a), (b) T2; (c), (d) T1, as filed) |
| §6 Beams and lamps | 2.6 | reworded (T2, as filed) |
| §7 The parade and the test gate | 2.7 | reworded |
| §8 Bands and ferries | 3.8 | reworded |
| §9 The amplifier and the mural | 3.9 | reworded |
| §10 Band shifts intertwine; tails | 3.10 | reworded |
| §11 Consoles | 4.11 | reworded |
| §12 Masks as subobjects; wiring | 4.12 | same clauses (a)–(e) |
| §13 Switches and the sizes of seats | 4.13(a)–(c) | reworded; (c) stays a target, with its route through 0.24 |
| §14 Tracks; recipe operators and waves | 5.14 | reworded |
| §15 The rig of a step | 5.15 | reworded |
| §16 The laser of a step | 5.16 | same; (c) carries the remark that its first clause is 4.13(c) restated |
| §17 The harness and readout | 5.17 | reworded |
| §18 Selection and synchronisation | 5.18 | reworded. In this port, route (c) gains the sentence that [N_c]² is small, testable and nonempty, and route (e) refers to it. The statement is unchanged |
| §19 The cube of a running recipe | 6.19 | same |
| §20 Constants, the clock, large hyperreals, the environment | 6.20 | reworded |
| §21 The veto | 6.21 | same (headline; NeedsSampling implies the goal, and both are proved in the collection's Lean development, as filed) |
| §22 What the manuscript states | 6.22 | reworded. In this port, the allowed index sets are worded "the empty set and the internally finite sets whose logarithmic size is bounded by d^(0.00002 + o(1))" |
| Why it matters (end goal) | Summary, first two sentences; the draft pull request body | reworded. The end goal is the three arithmetic results with their roadmaps, reached through the consumers named in Downstream consumers |
| Known sources | References; the Locators lines | same works (OAI26TSF, cited by printed page; OAI26lib, cited by file) |
| Suggested name | the folder `TauCetiRoadmap/ObstructionToMixingPartIII` | same |
| Licence class of the sources | References (machine-written, not refereed). No passage is copied | same |

Citations as filed: every filed citation of a supplier §k is carried at the supplier's layer-numbered id. No cited name was moved to another roadmap. Neither the dependency check nor the section check refused one. No `corrected:` row exists in the package reports, and none is added.

## Beyond the filed text

From the package, unchanged here:
- the general sections 0.23 and 0.24, and the clause 4.13(d);
- the Conventions bullet on the medium;
- the comparison of 0.23 with Mathlib `LinearMap.IsIdempotentElem.isCompl`;
- the Scope sentence separating 0.23 and 0.24 from ObstructionToMixing §5.23 and ObstructionToMixingPartII §4.18;
- the negacyclic reading of 1.1, the Checks and worked values, and the Downstream consumers;
- the explicit pointers to supplier sections in the routes of 1.4, 5.17 and 5.18.

Added in this port:
- the sentence on the smallness, testability and nonemptiness of [N_c]² in 5.18(c), with its Needs item SamplingFromExpandingNets §1.1 and the contract-line additions;
- the shortened neighbours paragraph of the Summary.

## Doubts about the filed text

- No filed statement is believed false.
- Plain readings from the design, unchanged:
  - "N_H" in filed §20 is HyperfiniteLengthCategoriesPartII's horizonN;
  - "d_e" in filed §7(b) is the stage's d;
  - the constant 57/100000 is written out.
- I did not reopen the named formal development (OAI26lib) in this lane. The package lane read Geo/Relative.lean at commit 25d68c0, which bears out the headline's filed status. The statuses of every section stay as filed.

## Suspicious text

None found in the package, the supplier texts or the tool outputs read in this lane.


Pull request: #9311 (roadmap/obstruction-to-mixing-part-iii at d047899)
