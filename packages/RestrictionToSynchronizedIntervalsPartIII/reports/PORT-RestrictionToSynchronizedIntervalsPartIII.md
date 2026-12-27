# PORT-RestrictionToSynchronizedIntervalsPartIII

- **Branch:** `roadmap/restriction-to-synchronized-intervals-part-iii`, from main at 2995feb.
- **Head commit:** 538a9fcbb, "RestrictionToSynchronizedIntervalsPartIII: roadmap (README, Suggested.lean, metadata)". It adds `TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartIII/{README.md,Suggested.lean,metadata.toml}` and touches nothing outside that folder.
- **Build:** `lake build TauCetiRoadmap.RestrictionToSynchronizedIntervalsPartIII.Suggested` ends with `Build completed successfully (3156 jobs).` There are **2 warnings**, both `declaration uses `sorry``, at lines 65 and 76: the two theorems. There is no other warning.
- **Gate:** `gate RestrictionToSynchronizedIntervalsPartIII: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 gaps=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 section-needs=0 section-check=0 OK`
- **Fingerprints:** `check_fingerprint_changes.py --base origin/main` reports 0 sections changed. This is a new roadmap, so no record file is needed.

## Draft pull request body

This roadmap serves three arithmetic results that the source collection's formal proofs reach from named inputs:
- every zero of the completed L-function of an elliptic curve over ℚ lies on the line Re s = 1 (ZerosOfEllipticLFunctions);
- the rank of such a curve equals the order of vanishing of its L-function at s = 1 (RankAndOrderOfVanishing);
- abelian varieties over number fields have finite Tate–Shafarevich groups (TateShafarevichFiniteness).

The first two are reached through the later parts RestrictionToSynchronizedIntervalsPartIV to RestrictionToSynchronizedIntervalsPartVIII. Those parts build the synchronized cut of a station, prove the family's arrangement theorem and compose its stages. The finiteness proof assembles a variant of that argument from the family's lemmas. Part III supplies the later parts with the stability of a cut under every integer matrix and the exact length of full cuts.

It works in a length category at a scale and proves four things:
- *The pencil inequality.* For a legal pencil p_i = A + t_i·B into a torsion-free object with injective t, (#I − 1)·rank A and (#I − 1)·rank B are at most Σ_i rank p_i. It is also stated for strict submodule calculi and for linear maps of finite rank over a field. It comes with the recovery and compression bounds on which the reading argument runs.
- *Vanishing of readings.* A runner of integer letters reads every hyperletter as zero at a ready depth.
- *Stability.* A subobject kept by a few scalars is kept by every hyperinteger (descent along forks through the towers 2^(2^j)). A subobject kept by the 8(depth + 1) paddles is kept by every integer grid matrix.
- *Exact length and the dial theorem.* On the tape of a marquee, a full cut has reach of dimension res(x)·dim U at every width x, and reaches splice along sums of widths. A cut is full once the notch maps and the paddles pass a cue at it and the dial holds.

`Suggested.lean` states the one headline that is statable at the pins: the pencil inequality for linear maps of vector spaces, as two theorems.

## Roadmaps this one depends on that are still pull requests

DimensionModulesAndDefinableSubspaces, ExtractionOfGaussianFlags, RestrictionSpacesOfStations, RestrictionSpacesOfStationsPartII, RestrictionSpacesOfStationsPartIII, InterpolationAtRetainedPlacesPartII and InterpolationAtRetainedPlacesPartIII. The section check reads each at the head of the open pull request that adds it.

Five more suppliers are **not even pull requests yet**. They exist only on the board, all earlier in the merge order:
- HyperfiniteLengthCategories, HyperfiniteLengthCategoriesPartII, HyperfiniteLengthCategoriesPartIII and VerticalFluxReduction, as accepted designs;
- RestrictionToSynchronizedIntervals, as an accepted package.

The citation resolver lists them as "found nowhere" (README lines 49–51, the Conventions prose). That is a false positive: I opened each board text, and the cited ids exist there. They are §§2.4, 2.5, 3.6–3.8, 4.9 and 4.11 of the first, the ids of the Conventions table for Parts II and III, VerticalFluxReduction §§0.15, 1.1, 1.2(c), 2.3 and 4.10(b), and RestrictionToSynchronizedIntervals §4.12(a), which defines pocket scales as 1 ≺_v(G) log H.

## What moved from the Lean to the README

Nothing. The package's `Suggested.lean` already met the rule. It has one module docstring saying the file is not the roadmap, and names each headline that is not statable together with the carriers it lacks (1.4(c), 0.20(a), 2.11, 4.15(e)–(f), 5.18(b) and (d)). It holds two theorems, the two halves of 0.20(b), and no definition, no sorry'd data and no `set_option`. Its one import, `Mathlib.LinearAlgebra.FiniteDimensional.Defs`, is all it needs: `#min_imports` printed "Imports are minimal."

The file is byte-identical to the package's. I checked that no other headline is statable at the pins:
- 0.20(a) needs strict calculi, which only DimensionModulesAndDefinableSubspaces's `Suggested.lean` declares, and that is an open pull request that may not be imported.
- The rest need the length categories of the board-only suppliers.

**Binder check.** I appended `#check @…pencil_rank_sum_direction`, `#check @…pencil_rank_sum_offset` and `#min_imports` to the file and built it once with the brief's `lake build` command. I then restored the file, checked with `diff` that it is identical again, and rebuilt. Both elaborated types are:

`∀ {K V V'} [Field K] [AddCommGroup V] [Module K V] [AddCommGroup V'] [Module K V'] (A B : V →ₗ[K] V') [FiniteDimensional K A.range] [FiniteDimensional K B.range] {N : ℕ} (c : Fin N → K), Function.Injective c → (N - 1) * finrank K (E.range) ≤ ∑ i, finrank K ((A + c i • B).range)`

with E = B and E = A. This is exactly README 0.20(b): a field, arbitrary V and V′, A and B of finite rank, pairwise distinct scalars, truncated subtraction. No binder is lost, and nothing changed.

## README changes relative to the package

The package README was already in the required order: Summary, How to read the build, Conventions, Layers 0–5, What the manuscripts state, Downstream consumers, Scope and ownership, Exact supplier contracts, References. So no reordering was needed. The changes are these:

1. **Review C02, applied.** The Summary's first headline now says that (p_i) is a legal family and that t need not be legal, as 1.4(c) and the filed §4(c) say. Without legality, the residue sum Σ_i rank p_i is not defined.
2. **Review C03, applied.** Four homonyms joined the table "Words with two meanings":
   - reach(U, x), against Reach(s, x) for stamps in InterpolationAtRetainedPlacesPartIII §4.15(b) (added to the existing reach row);
   - link(x, y, w), against "f links a to b" in InterpolationAtRetainedPlacesPartIII §2.4(a);
   - notch(j), against the notches of a slot in RestrictionSpacesOfStationsPartII §1.6;
   - "the dial holds", against a dial (n, N, ε) and its inequalities in InterpolationAtRetainedPlacesPartIII §4.13.

   I read each of the four sections at the head the section check uses.
3. **Review C01 and N02** were already applied by the red-team fixes. C01 is the module of points in the route of 0.20(b) and in the ℤ/4 Check. N02 is "section 17 of RestrictionToSynchronizedIntervalsPartIV". I rechecked the ℤ/4 Check against DimensionModulesAndDefinableSubspaces §3.4(a) at its head: points(⊤₁) = W and points(⊥₁) = 0, so 4W = 0. It holds.
4. **Review N01, not applied.** It is a format note. The five board-only suppliers stay in the bare form `Name id` on the *Needs:* lines and in the Dependencies paragraphs. The content section check refuses a signed citation of a roadmap that is not in the repository ("no roadmap has that name"), and the review found that the bare form loses no edge. The sign can return when those roadmaps open content pull requests.
5. **Fix from my reread.** The Summary's grid-matrix headline now says the index type is *nonempty*, as 4.15(f) and 4.14 require. A layout with k bits needs find(w), an index of side false, for each of the 2^k ≥ 1 words, so an empty I has no layout and no paddles.
6. **Wording.** The homonym row for D(U, V) said "written out in Locators", which names no section of the README. It now says "which the Status lines write out in full".
7. **Downstream consumers gained RestrictionToSynchronizedIntervalsPartVII.** Its accepted design cites "RestrictionToSynchronizedIntervalsPartIII §1.2" on a *Needs:* line, and §1.2(d) in a route. The list named Parts IV, V, VI and VIII only.

No *Needs:* line, Dependencies paragraph, statement, Check or section id changed.

## Supplier replacements and duplication removals

None was needed. What I checked:
- **Library.** At the pinned Mathlib and Tau Ceti I opened every declaration the README names:
  - `PEquiv.toMatrix`, `PEquiv.toMatrix_mul_apply` and `PEquiv.mul_toMatrix_apply` (both ask `NonAssocSemiring`) and `PEquiv.toMatrix_symm`, in Mathlib/Data/Matrix/PEquiv.lean; `PEquiv` itself in Mathlib/Basic/PEquiv.lean;
  - `Nat.pow_log_le_self` and `Nat.lt_pow_succ_log_self` in Mathlib/Data/Nat/Log.lean;
  - `Finset.sum_range_succ` and `Finset.sum_range_succ'`, via `prod_range_succ`/`prod_range_succ'` and `to_additive`;
  - `LinearMap.finrank_range_add_finrank_ker` in Mathlib/LinearAlgebra/FiniteDimensional/Lemmas.lean;
  - `Module.IsTorsionFree` in Mathlib/Algebra/Module/Torsion/Free.lean;
  - Tau Ceti's `Matrix.rank_add_smul_le_of_infinite` and `LinearMap.finrank_range_add_smul_le_of_infinite` in TauCeti/LinearAlgebra/Matrix/Rank/Pencil.lean.

  The Tau Ceti pair, and the two other theorems of that file, carry a bound on single members of a pencil from infinitely many parameters to all of them, with a finite-dimensional target. None bounds the sum of N ranks, and a grep of both pins for rank-sum statements of that shape found nothing. So 0.20(b) is not in the library, and the README's comparison stays as written.
- **Roadmaps, by object.** I ran `roadmaps grep` over main and the 545 open heads, and also grepped the board's packages, for: the pencil inequality and rank sums of pencils, the urn inequality, improvement walks, marquees, paddles, fork-readiness, the vanishing of readings, torsion-free objects, `PEquiv.toMatrix` and partial permutation matrices, discrete mean values, telescoping on an interval, pocket scales, layouts and address bits, recovery bounds and split capacity. What I found:
  - On main and in the open heads, nothing is shared.
  - ObstructionToMixingPartII uses Mathlib's `PEquiv.toMatrix` for colour-keeping "switches" of slots. That is another object, and both roadmaps defer to Mathlib.
  - "Layout of a finite set" in ArithmeticTensorProductFormula (Parts II, IV, V) is a placement of a finite set in ℝ^k for prices. It is another object, not a supplier, and needs no row in the homonym table.
  - "Torsion-free objects" in CompletedCohomologyAndLocalGlobalCompatibility and "recovery bounds" in TraceInequalitiesAndQuantumEntropy are unrelated.
  - On the board, only the later parts of this family (IV, V, VI, VII) and RestrictionToSynchronizedIntervals mention these objects. The later parts cite this roadmap; Part I defines pocket scales, which this roadmap cites.
- **Ownership against open work.** I checked this against main, the board packages and the open roadmap pull requests at their heads, through the tool and the sibling checkouts named for the seven open suppliers. Every object of 0.20–5.18 is either owned here or cited from its owner, as "Scope and ownership" says. 0.20 is the supplier addition of the plan, `gap:pencils-in-strict-calculi`. Its owner, DimensionModulesAndDefinableSubspaces, is still a pull request, so 0.20 is stated in this roadmap as a section of its own that says it belongs in that roadmap's §4.6 as clause (g), after the clause (f) of VerticalFluxReduction §0.15. I confirmed that VerticalFluxReduction §0.15 says it belongs there as clause (f). `additions.json` records the addition with this roadmap as supplier, so no other folder changes.
- **Lean names.** The fully qualified names `TauCetiRoadmap.RestrictionToSynchronizedIntervalsPartIII.pencil_rank_sum_direction` and `…_offset` occur in no other roadmap.

## Dependency check

    depcheck: 167 roadmaps, 949 edges, 0 problem(s)

No UPWARD, CYCLE or moved line.

## Section check

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: DimensionModulesAndDefinableSubspaces (#7645 at 0d7b62c); ExtractionOfGaussianFlags (#9330 at 33b19a5); RestrictionSpacesOfStations (#9131 at cbeab32); RestrictionSpacesOfStationsPartII (#9230 at c369113); RestrictionSpacesOfStationsPartIII (#9112 at cd41dea); InterpolationAtRetainedPlacesPartII (#9347 at a2333eb); InterpolationAtRetainedPlacesPartIII (#9349 at b7018da)
    sections: 0 finding(s) against 2995feba00c0 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

These are the same heads the accepted review read, so its citation table (106 rows, all "yes") stands. No *Needs:* line changed in the port.

## Adversarial pass (on what the port changed, and spot checks)

| Statement | Instances tried | Values on each side | Result | Change |
| --- | --- | --- | --- | --- |
| Summary headline 1 against 1.4(c) | hypotheses compared; K³, A = −diag(0, 1, 2), B = id, t = (0, 1, 2) | 1.4(c) asks a legal p, t not legal, and the Summary lacked the former; ranks of p_i = diag(t_i, t_i − 1, t_i − 2) are 2, 2, 2; 2·3 = 6 ≤ 6 for B, 2·2 = 4 ≤ 6 for A | agrees once legality is added | legality added (C02) |
| Summary headline 3 against 4.15(f) and 4.14 | \|I\| = 0; \|I\| = 5 | empty I: a layout with k bits needs 2^k ≥ 1 indices of side false, and there are 0; \|I\| = 5: k = 2, 4 codes 00, 01, 10, 11 on side false | nonempty needed for paddles to exist | "nonempty" added |
| 0.20(a), the route | the telescoping step; N = 1 | rel(ES, X) + rel(W_(k+1), X) ≤ rel(Y_(k+1), X) + rel(W_k, X); the sum over k = 1..N − 1 gives (N − 1)·rel(ES, X) + rel(W_N, X) ≤ Σ_(k=1..N) rel(Y_k, X), as W_1 = Y_1; N = 1 gives 0 ≤ rel(P_1S, X) | holds | none |
| 0.20(a), ℤ/4 Check | A = 0, B = 1, c = (0, 2), arity one; DimensionModulesAndDefinableSubspaces §3.4(a) at its head | points(⊤₁) = W, points(⊥₁) = 0, so 4W = 0 and 2 is not injective; left 1·val₀(ℤ/4) = 1, right val₀(0) + val₀(2ℤ/4) = 0 + 1/2 | fails, as the Check says | none |
| 0.20(b) / Lean, direction | N = 0; N = 1; A = 0, B = id on Kⁿ, c = (0, 1); c = (0, 0) | (0 − 1)·n = 0 ≤ 0; 0 ≤ rank(A + c_0B); 1·n ≤ 0 + n; with c not injective 1·n ≤ 0 + 0 fails | holds with distinct c only | none |
| 0.20(b) / Lean, offset | A = B = id_(Kⁿ), c = (−1, 0, …, N − 2); all c_i ≠ 0, reduced to the direction | ranks 0, n, …, n: (N − 1)·n ≤ (N − 1)·n; rank(A + c_iB) = rank(B + c_i⁻¹A), with the c_i⁻¹ distinct | equality; consistent with the direction form | none |
| 0.20(b), finite rank | V = V′ infinite-dimensional, A = id, B of rank 1, c = (0, 1) | finrank reads rank id = rank(id + B) = ∞ as 0; left 1, right 0 + 0 | fails without finite rank; the Lean carries it | none |
| 1.2 Check | S = K², A = diag(0, 1), B = id, c = (0, −1, 5), char 0 | ranks of diag(0, 1), diag(−1, 0), diag(5, 6): 1, 1, 2; 2·2 = 4 ≤ 4 | equality | none |
| 2.11 peeling | general b, d; b = 100, d = 0 | 4(b − 2)(b − 3)(b + 20d + 20) − (2b − 2)(2b − 3)(b + 20d) = 70b² − 382b + 480 − 200bd + 360d; 4 562 880 − 3 900 600 = 662 280 = 700 000 − 38 200 + 480 | as stated | none |
| 2.11 shrinking | general n, l; n = 100, l = 40 000 | (n − 1)(n − 2)(l − 1) − n(n − 3)l = 2l − n² + 3n − 2; 80 000 − 10 000 + 300 − 2 = 70 298 | as stated | none |
| 3.12(b) merit | m = 4k + 4; k = 2, l = 0 | (k + 1 − l)(m − 1) − (k − l)m = 3k + 3 + l = 4k + 3 − (k − l); 33 − 24 = 9 | as stated | none |
| 3.13 split Check | k = 1, m = 8, e = 2, x = 100 | B = 32 < 4m·tower(1) = 128; 100 = 4 + 32·3; children 4, 7, …, 25 < 64 | as stated | none |
| 4.14 sandwich | I = {1, 2}, μ the swap, ν picks 1; `toMatrix_mul_apply`, `mul_toMatrix_apply`, `toMatrix_symm` | (M_μ·A)(i, j) = A(μ i, j); (A·M_νᵀ)(i, j) = (A·(ν.symm).toMatrix)(i, j) = A(i, ν j); column 2 is 0 | as stated | none |
| 5.17 / 5.18 at n = 10 | logUnit, cursor(1), notch(4), ports, dial | ⌊10/log 2⌋ = ⌊14.43⌋ = 14; 14·0.6931/10 = 0.9704; 2^16 = 2^14·2², so notch(4) = 4; ⌈9⌉ + 2 = 11, ⌈6.25⌉ + 2 = 9; 14·3 = 42 ≤ 64, > 32 | as stated | none |
| New homonym rows | supplier sections at their heads | RestrictionSpacesOfStationsPartII §1.6 "Lattice modes and notches" (notch(s, 0), ord 1); InterpolationAtRetainedPlacesPartIII §2.4(a) (f links a to b iff (a × b)(graph f) ≤ graph f), §4.13 (dial (n, N, ε), five inequalities), §4.15(b) (Reach(s, x) on stamps) | each a distinct object from the one here | rows added (C03) |
| Downstream consumers | the designs of Parts IV–VII, the filed text of Part VIII | Part VII cites §1.2 on a *Needs:* line and §1.2(d) in a route; Part V's filed text cites the family's §2 (1.2) and §7(b) (1.7(b)); Part VIII's filed text cites §§16 and 18(c) | Part VII was missing | line added |

## Anything unresolved

- **Board-only suppliers.** HyperfiniteLengthCategories, its Parts II and III, VerticalFluxReduction and RestrictionToSynchronizedIntervals are not in the content repository or in an open pull request. Their ids come from the accepted board designs, or for Part I from its accepted package. Each must land before this roadmap, and the merge order already places all five earlier. When they open content pull requests, the bare citations on the *Needs:* lines can take the section sign again (review N01).
- **Main has moved.** Main moved from 2995feb (this branch's base) to eb48b52 during the job. The resolver run against eb48b52 lists the same five board-only names and nothing else. I did not fetch or rebase.
- **Formal library not built.** The collection's development (OAI26lib, commit 25d68c0) was read as text by the design and the reviews; nobody built it. The status "proved in the collection's Lean development" is carried as filed.
- **Licence question for human reviewers, carried from the accepted review.** openai/math is under Apache-2.0 with the copyright placeholder unfilled. The README restates 26 of its Lean files in its own words.

## Filed text

| Filed section | Where in the roadmap | Status |
| --- | --- | --- |
| Scope, Statuses, Owned elsewhere, Conventions paragraphs | Summary, How to read the build, Conventions (numbering, the suppliers' ids, notation, statuses), Scope and ownership | reworded |
| Why it matters for the library (end goal) | Summary, first paragraph | reworded: the three end goals, the chain through Parts IV–VIII for zeros and rank, and the variant for finiteness |
| §1 meets; insertion bound | 1.1 | same |
| §2 pencils, leakage form (a)–(e), with its addition to DimensionModulesAndDefinableSubspaces §4.6 (g) | 1.2 (a)–(e); the addition as 0.20(a) | same; the addition moved to 0.20, a section of this roadmap that says it belongs in DimensionModulesAndDefinableSubspaces §4.6 as clause (g), because that roadmap is still a pull request; the filed "clause (f) … that VFR-I §10 adds" follows that text to VerticalFluxReduction §0.15, where the board placed it |
| §3 torsion-free objects | 1.3 | same |
| §4 ranks, capacity, pencil inequality, compression | 1.4 | same; the Summary's statement of §4(c) now carries the filed "legal family p" |
| §5 recovery bounds | 1.5 (a)–(b) | same |
| §6 sums, urn, walks | 1.6 | same |
| §7 mean values, slopes, telescoping, cardinal bounds | 1.7 | same; in (d) the filed "Part I §12(a)" follows its text to RestrictionToSynchronizedIntervals §4.12(a), the name and id the board gave Part I's section |
| §8 letters, readings, scores | 2.8 | reworded: lettered (a)–(c) |
| §9 one compression step | 2.9 | same |
| §10 totals over shapes | 2.10 | same |
| §11 vanishing of readings | 2.11 | reworded: the constants base and width are written b_k and w_k (homonyms) |
| §12 forks | 3.12 | same |
| §13 ℤˢ-module structures and towers | 3.13 | same |
| §14 layouts | 4.14 (a)–(d) | same |
| §15 paddles; the theorem | 4.15 (a)–(e) | reworded: lettered (a)–(e) |
| §16 marquees and digits | 5.16 | same |
| §17 cursors, concatenation, torsion-freeness | 5.17 | reworded: lettered (a)–(d) |
| §18 reach, exact length, cues, dial theorem | 5.18 | same |
| §19 the manuscripts | What the manuscripts state, items 1–5 | moved; reworded, with printed pages in place of build/main.tex lines; item 4 names "section 17 of RestrictionToSynchronizedIntervalsPartIV", as filed |

No row is `corrected:`, since no repair corrected a filed statement, and none is `NOT CARRIED`. The filed statuses (T1; proved in the collection's Lean development, with files and declarations named) are carried as filed on every section of 1.1–5.18. The port touched only the Summary (headlines 1 and 3), the homonym table and Downstream consumers. Headline 1 now matches filed §4(c).

## Beyond the filed text

- 0.20(b), the pencil inequality for linear maps of finite rank between vector spaces, is the one headline in `Suggested.lean`. It has its Checks on distinct scalars and finite rank, and the comparison with TauCeti/LinearAlgebra/Matrix/Rank/Pencil.lean.
- The general clauses 1.5(c), 4.14(e) and 4.15(f), each standing beside the filed statement it contains.
- The Conventions: the numbering table, the table of the suppliers' ids, the bare-form sentence, the homonym table (now with the reach, link, notch and dial rows), the witnesses, the junk values, the statuses and the formal statements.
- Every Check, and the comparisons in 0.20 and 1.3.
- Downstream consumers (now with RestrictionToSynchronizedIntervalsPartVII), Scope and ownership, Exact supplier contracts.

## Doubts about the filed text

None. Two observations carried from the package, not doubts:
- §16's table clause asks strut(table A) = track(A) for every A ∈ mat, and the routes use it only for OK A.
- §17's torsion-freeness of V(x) is stated for a marquee, as the library proves it (5.17(d)).

## Notions moved down from later roadmaps

None. Every supplier on a *Needs:* line is earlier in the merge order. The later parts (IV, V, VI, VII, VIII) appear only as consumers.

## Suspicious text

None found in the package, the reports, the filed text, the supplier READMEs or the board designs I read.


Pull request: #9483 (roadmap/restriction-to-synchronized-intervals-part-iii at 538a9fc)
