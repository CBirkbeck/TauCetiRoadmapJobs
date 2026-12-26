# Review of ObstructionToMixingPartIII (pull request #9311 at d047899)
**Verdict:** accepted

**Summary.** Accepted: this review raises no finding of its own. The folder is unchanged since the previous review; I recomputed the fifteen sampled sections, the four headlines and every Check against the formal library, the manuscript and the suppliers' open heads, and found no false statement and no departure from the filed text. The two findings of the previous review stand as deferred, since only changes outside this folder settle them, and they still stop a merge: five suppliers are not in the repository, and one of them has no text at all. There is one format note and no small correction; the facts at the end are for the human reviewers.

## Earlier findings

- R01 — not repaired: deferred (D01)
- R02 — not repaired: deferred (D02)
- C01 — repaired. The description no longer says that everything else named in the README is a consumer; it now reads "Five further suppliers are neither on main nor in an open pull request" and lists them, with the sections that cite SimultaneousArithmeticRealization (1.2–1.5, 2.7, 4.11, 4.12 and 6.21, which are the eight *Needs:* lines that name it).

## Deferred findings

- D01 — stands
- D02 — stands

## N01 — Three Checks use later sections that their *Needs:* lines neither list nor mark as used by the Check only

The Check of 1.2 on the zero recipe (line 199) uses solo recipes (1.5) and the bare table (2.7), and the Checks of 6.21 on activity and on length 1 (lines 790–791) use 4.13 and 4.13(d). A phrase "used by this Check only", as the supplier contracts already say for ObstructionToMixingPartII §3.15, would keep a scheduler from reading them as needs.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 0.23(b), (c) Checks | ℚ²: e(a,b) = (a,0), f = (a,a); f = (0,a+b) | e∘f = e, range ℚ(1,0), meet 0; (e+f)²(1,0) = (1,2) ≠ (1,1) | hypotheses needed, as stated | none |
| 0.24 (sampled, headline) | A empty; A = [2], μ = [0 ∈ s]; advance with abs(s) > abs(A∖t) | 0 = 0; μ({1}) = 0 against 1/2; δ(u) = δ(s) − δ(v) = δ(s) + δ(t) | holds; invariance needed | none |
| 0.24 route | c ≠ 0, res(y) = 4b/abs(c) + 1, n = ⌈abs(y)⌉ | res(n)·abs(c) ≥ 4b + abs(c) > 4b ≥ abs(F(n) − F(0)); abs(δ) ≤ b + 1·b | contradiction as written | none |
| 1.1 (sampled) | half = 1; half = 2, a = −1, b = 1, x = 1; half = 3, x = 2 | twist_a(0) = (−1)^a; 1 = (−1)(−1), truncation gives −1; turn(2,2,1) = −1 = 1·(−1) | holds; Geo/Reel identical | none |
| 1.2 (sampled) | r = none; r = 0; cable label | table 0; entries 0, 1 on one phase; Geo/Recipe table, edge, gate, Path.pass same statements | matches | N01 |
| 1.3 (sampled) | half = 1; half = 2, a = 1, ph x = ph z = 1 | rotor_1 = −id = rotor_half; pre entry 1·twist_1(0) = 1 = turn(1,0,1); target-phase twist gives −1 | holds; Geo/Rotor, Loop same | none |
| 1.4 (sampled) | argument order; no flash with the id of f | library: Square(t.table g′, r.table f, r.table f′, t.table g); id(f′) = id(f), both composites 0 | matches | none |
| 1.5 (sampled) | a = 1 + ε/s, c = M², w = 1/M | (ε/s)·M² ≤ M^(−7.999); abs(x − c) ≤ w/2 + 2M^(−7); with s: ≥ s·M² | holds; Geo/Speed, Solo same | none |
| 2.6 lamp | tile, normZ, sign of normY | library tile = assign(j.1.1, j.2); normY + normZ = (a − level_s)/total by level_t = level_s + hop | matches | none |
| 2.7 Check | half = 2 | turn(2,0,0) = (−1)^1 = −1; turn(4,0,0) = (−1)^2 = 1 | holds | none |
| 3.8 (sampled) | w = 3, k = 7, m = 3; w = 0; i = 5, j = 0, read 6 | ⌊7/3⌋ = 2, 9 ≤ 9; band(i,0,k) never; key 1 against truncated 6 | holds; Geo/Band same | none |
| 3.9 (sampled) | C = 2, R = 3, (c, r) = (3, 6) | λ(⌊6/3⌋, ⌊3/2⌋) = λ(2,1), residues (1, 0); cols ≥ ⌊A^64/8⌋ > 1 | holds; Geo/Mural amp, amp_shift same | none |
| 4.12 (sampled) | P = Q = all; general P ∨ Q; ready corner | 1 ≠ 2; view P ⊔ view(Q∧¬P) ≤ view P ⊔ view Q ≤ view(P∨Q), equal ends; Wiring test_ready same | holds | none |
| 4.13 (sampled, headline) | m all, m empty; dim V = 1, 2 | μ(all) = dim V/2; dim seats(all) = dim V·res(1/2); 0 = 0; library size is the case dim V = 1 | holds | none |
| 5.14 exponents | q-powers | 128·500 = 64000; ·64 = 4096000; ·3 = 192000; ·400 = 25600000; ·4000 = 256000000; 128·200 = 25600 | holds | none |
| 5.16 (sampled) | laser clauses of SamplingFromExpandingNets §1.4(b) | 5 ≤ reso; dim X ≤ gap(62) ≤ res(reso); 1/8 ≤ rate ≤ 1; loss = gap(100) + 0 ≤ gap(99) | holds; Geo/Kine laser same | none |
| 5.18 (sampled) | solving bound of §1.5(c) there; I empty; J one point | gap(35) + gap(29) + gap(50) ≤ 3·gap(29) ≤ gap(25) iff 3 ≤ res(Abar)^4; res(Abar)^3·gap(24) = gap(21) | holds; Select, Sync same | none |
| 6.19(f) (headline) | toll; cube clauses of ObstructionToMixing §2.9 | N^(−2700) ≥ N^(−9500) + N^(−15000); 0.1665 ≥ N^(−960); pack given without the fog clause, stronger | holds | none |
| 6.20 (sampled) | exponents; horizon; live stage | 128·5·10^6 = 640000000 ≤ 611·2^20 = 640679936 > 610·2^20 = 639631360; 11/2^20 = 1.05·10^(−5) < 5.7·10^(−4) | holds; Base, Clock, Realize same | none |
| 6.20(e) | s_p² against 1/M_c | exp(−2N0^40) ≤ 1/(2e^N0) ≤ 1/(2·half) = 1/N_c ≤ 1/M_c, half ≤ L ≤ e^N0 | holds; Live.track same | none |
| 6.21 (sampled, headline) | Geo/Goal, Geo/Relative; Port of §1.6(c) | Veto: G ≥ EjS 2, dim V = 1, ker(id+id) = ⊥, Active ⇒ ¬Port(clock); 2^50 ≤ h′ ≤ q = n; relative: NeedsSampling ⇒ Goal | matches | N01 |
| 6.21 Check, length 2 | dim V = 2 | dim store ≈ 2·res(prize); gap res(prize) ≥ A^(−3) against 0.1665·res(prize)·N^(−38) | (rough) fails, as said | none |
| 6.22 (sampled) | OAI26TSF pp. 167, 315, 316, 328, 329, 338–341, 345–347 | Thm 12.9 p. 338, e_13, e_19, e_28, [99, 101], e_21, H0 = ⌈d^.000001⌉; T = ⌈e_8⌉ p. 341; d^110 p. 346 | locators and paraphrase agree | none |

- Source locators checked against the text: OAI26lib at the fifteen sampled sections and at 0.23, 2.6, 4.11 and 5.14 (Geo/Reel, Recipe, Glide, Rotor, Loop, Cross, Overpass, Speed, Solo, Cast, Beam, Band, Mural, Console, Window, Wiring, Cars, Attic, Dial, Kine, Select, Rainbow, Sync, Base, Clock, Env, Realize, Goal, Relative); OAI26TSF at the 12 locators of 4.13, 5.18 and 6.22, printed page numbers read from the running heads.
- Library declarations opened at the pins: `Int.ediv_emod_unique''` (Mathlib/Data/Int/Lemmas.lean), `Int.negOnePow_add` (Mathlib/Algebra/Ring/NegOnePow.lean), `Finset.exists_subset_card_eq` (Mathlib/Data/Finset/Card.lean), `Fintype.equivOfCardEq` (Mathlib/Data/Fintype/EquivFin.lean), `LinearMap.IsIdempotentElem.isCompl` (Mathlib/LinearAlgebra/Projection.lean), `Nat.div_add_mod`, `Nat.div_mul_le_self`, `Nat.div_lt_iff_lt_mul` (Lean core, Init/Data/Nat/Div/Basic.lean); the pinned Tau Ceti has no internal-type, residue-field or length-category carrier.
- Cross-roadmap citations resolved: 200 on the *Needs:* lines; 66 at the open heads of ObstructionToMixing (b5de37a), SamplingFromExpandingNets (095dbb5), SamplingFromExpandingNetsPartII (e04776a) and ActivationOfProjectedProductsPartII (493e61a), every heading found; 121 found only in board texts; 13 of SimultaneousArithmeticRealization, no text (D01); 134 without the sign (D02).
- Automatic checks: `depcheck: 158 roadmaps, 830 edges, 0 problem(s)`; `sections: 0 finding(s)` (the citations of the four open suppliers read at their heads); no check failed at this head.
- Elaboration: `lake env lean` on `TauCetiRoadmap/ObstructionToMixingPartIII/Suggested.lean`, exit 0 and no message; the file declares nothing, so there is no `#check @name` comparison and no one-tactic probe to run. `metadata.toml` has `topic = "math.NT"` and `core = true`.
- Filed text: 22 sections compared (the filed §§1–22 of board issue 41708 against 1.1–6.22, through the numbering table of the Conventions); departures: none. Beyond the filed text: 0.23, 0.24 (the general forms of the filed route of §13(c)), 4.13(d), the Checks, the comparison lines and the printed pages of the manuscript.
- The pull request's text: read against the head; no sentence is contradicted, and it states the four open suppliers and the five absent ones. The pull request changes no path outside the folder.
- Ownership: searched the roadmaps on main and at the open heads for the sampling hypothesis of 6.21(e), the veto, idempotent endomorphisms in a length category, proportionality to internal size, consoles and the rotor; no second owner (the console of PressureLawsAndTaggedPacketsPartV and the rotor of RestrictionSpacesOfStationsPartVI are other objects, as the Conventions say); the board designs of HyperfiniteLengthCategories I–III state neither 0.23 nor 0.24.

Downstream use: the goal 6.21(d) (first hypothesis of InterpolationAtRetainedPlacesPartV; chain of RestrictionToSynchronizedIntervalsPartVIII), 5 clauses: L ∈ ℝˢ → HyperfiniteLengthCategories §3.6 (board design); Large → 6.20 with HyperfiniteLengthCategoriesPartII §§1.1, 5.14(e); env(L) → 6.20, ObstructionToMixing §1.1; Can, with stock and Fits → 6.21(c) and SimultaneousArithmeticRealization §1.1(e), no provider text (D01); Veto → 6.21(b).

Downstream use: the veto 6.21(b) with activity 6.21(a) (VerticalFluxReductionPartII and PartIII), 7 clauses: G ≥ EjS_2 → HyperfiniteLengthCategoriesPartII §5.14(e); length category → HyperfiniteLengthCategoriesPartIII §§1.2, 2.4; dim V = 1 → §3.9 there; ker(id + id) → §3.12 there; action → ObstructionToMixingPartII §1.1; Active → SimultaneousArithmeticRealization §1.2(e), no provider text (D01), and ActivationOfProjectedProductsPartII §4.14(a), (c); clock_G, Port → 6.20(b), SamplingFromExpandingNets §§1.1, 1.6(c).

Downstream use: the lengths of seats 4.13(c)–(d), 5 clauses: action with injective ready gates → ObstructionToMixingPartII §1.1 and SimultaneousArithmeticRealization §1.2(e) (D01); ★Seat m → ObstructionToMixingPartII §3.14; stake → ObstructionToMixingPartII §4.16; res → HyperfiniteLengthCategoriesPartII §2.6; proportionality → 0.24. None of the three is statable at the pins: the carriers are in neither pinned library, as the module docstring says, and a roadmap's Lean file may not import another roadmap's.

Overlap check: read ObstructionToMixing, SamplingFromExpandingNetsPartII, SamplingFromExpandingNets, GlobalAndLocalRegisters and RestrictionSpacesOfStationsPartVI (the lists of roadmaps on main and by results are empty); the first three own what this roadmap cites from them (stages, steps and cubes; the sampling theorem; clocks, rigs, lasers and ports), the last two share no object; nothing shared.

Source independence: 14 passages compared with 2 sources (6.22 against OAI26TSF Theorem 12.9, §12.1.1 and pp. 340, 341, 345–347; the comparison lines of 4.13 and 5.18; 1.1, 1.2, 4.13, 5.16, 5.18 and 6.21 against the docstrings of OAI26lib Geo/Reel, Recipe, Attic, Kine, Sync and Goal); the longest shared run is 12 words, the list of data in 6.22's statement of Theorem 12.9 (a count, a bound and a noun, which leave one wording); largest share OAI26lib, 23 of 26 locator lines; contents compared with OAI26TSF §§12.3–12.4 and the OAI26lib module list (it has no table of contents; the order of the layers is the one the *Needs:* lines force): independent.

Research link: 6.21 is the conditional obstruction to mixing that OpenAI (2026), formal library Geo/Relative.lean, proves and Production.lean applies with the sampling theorem; its manuscript counterpart is OAI26TSF Theorem 12.9, a step of that collection's assemblies for finite Tate–Shafarevich groups, rank equal to analytic rank and zeros on Re s = 1. Rests on the README and both sources as read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets published mathematics, personal mathematics and importance for the veto, the block and the lengths of seats, carried by openai/math at 25d68c0 (Geo/Relative, Assemble, Attic) and OAI26TSF p. 345 for 0.24 (OpenAI 2026, unrefereed). Field: mathematics (math.NT). No cited author or repository owner is the pull request's author.

### Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 0.23 | HyperfiniteLengthCategoriesPartIII 2.4 | yes, only in the accepted board design, no pull request | heading matches the use; body not compared | no § sign: D02 |
| 0.23 | HyperfiniteLengthCategoriesPartIII 3.9 | yes, only in the accepted board design, no pull request | yes (read) | no § sign: D02 |
| 0.23 | HyperfiniteLengthCategoriesPartIII 3.12 | yes, only in the accepted board design, no pull request | yes (read) | no § sign: D02 |
| 0.23 | HyperfiniteLengthCategoriesPartIII 3.13 | yes, only in the accepted board design, no pull request | yes (read) | no § sign: D02 |
| 0.24 | HyperfiniteLengthCategories 2.5 | yes, only in the accepted board design, no pull request | heading matches the use; body not compared | no § sign: D02 |
| 0.24 | HyperfiniteLengthCategories 3.6 | yes, only in the accepted board design, no pull request | heading matches the use; body not compared | no § sign: D02 |
| 0.24 | HyperfiniteLengthCategories 3.7 | yes, only in the accepted board design, no pull request | heading matches the use; body not compared | no § sign: D02 |
| 0.24 | HyperfiniteLengthCategories 4.9 | yes, only in the accepted board design, no pull request | heading matches the use; body not compared | no § sign: D02 |
| 0.24 | HyperfiniteLengthCategories 4.10 | yes, only in the accepted board design, no pull request | heading matches the use; body not compared | no § sign: D02 |
| 0.24 | HyperfiniteLengthCategories 4.11 | yes, only in the accepted board design, no pull request | heading matches the use; body not compared | no § sign: D02 |
| 0.24 | HyperfiniteLengthCategoriesPartII 1.2 | yes, only in the accepted board design, no pull request | heading matches the use; body not compared | no § sign: D02 |
| 0.24 | HyperfiniteLengthCategoriesPartII 2.6 | yes, only in the accepted board design, no pull request | yes (read) | no § sign: D02 |
| 0.24 | HyperfiniteLengthCategoriesPartII 2.7 | yes, only in the accepted board design, no pull request | yes (read) | no § sign: D02 |
| 0.24 | HyperfiniteLengthCategoriesPartII 4.12 | yes, only in the accepted board design, no pull request | yes (read) | no § sign: D02 |
| 0.24 | HyperfiniteLengthCategoriesPartII 4.13 | yes, only in the accepted board design, no pull request | yes (read) | no § sign: D02 |
| 0.24 | HyperfiniteLengthCategoriesPartII 5.14 | yes, only in the accepted board design, no pull request | yes (read) | no § sign: D02 |
| 1.2 | ObstructionToMixing §5.24 | yes, open head b5de37a | yes (read) |  |
| 1.2 | ObstructionToMixing §5.26 | yes, open head b5de37a | yes (read) |  |
| 1.2 | ObstructionToMixing §5.27 | yes, open head b5de37a | yes (read) |  |
| 1.2 | ObstructionToMixingPartII 2.8 | yes, only in the board package, no pull request | heading matches the use; body not compared | no § sign: D02 |
| 1.2 | ObstructionToMixingPartII 2.9 | yes, only in the board package, no pull request | heading matches the use; body not compared | no § sign: D02 |
| 1.2 | ObstructionToMixingPartII 2.10 | yes, only in the board package, no pull request | heading matches the use; body not compared | no § sign: D02 |
| 1.2 | SimultaneousArithmeticRealization 1.2 | no: no text on main, in a pull request or in an accepted design | cannot tell | D01; no § sign: D02 |
| 1.3 | ObstructionToMixingPartII 2.8 | yes, only in the board package, no pull request | heading matches the use; body not compared | no § sign: D02 |
| 1.3 | ObstructionToMixingPartII 2.9 | yes, only in the board package, no pull request | heading matches the use; body not compared | no § sign: D02 |
| 1.3 | ObstructionToMixingPartII 2.10 | yes, only in the board package, no pull request | heading matches the use; body not compared | no § sign: D02 |
| 1.3 | ObstructionToMixingPartII 3.13 | yes, only in the board package, no pull request | heading matches the use; body not compared | no § sign: D02 |
| 1.3 | ObstructionToMixingPartII 3.14 | yes, only in the board package, no pull request | heading matches the use; body not compared | no § sign: D02 |
| 1.3 | ObstructionToMixingPartII 4.20 | yes, only in the board package, no pull request | heading matches the use; body not compared | no § sign: D02 |
| 1.3 | SimultaneousArithmeticRealization 1.2 | no: no text on main, in a pull request or in an accepted design | cannot tell | D01; no § sign: D02 |
| 1.4 | ObstructionToMixing §3.14 | yes, open head b5de37a | yes (read) |  |
| 1.4 | ObstructionToMixing §5.26 | yes, open head b5de37a | yes (read) |  |
| 1.4 | ObstructionToMixing §5.27 | yes, open head b5de37a | yes (read) |  |
| 1.4 | ObstructionToMixingPartII 2.8 | yes, only in the board package, no pull request | heading matches the use; body not compared | no § sign: D02 |
| 1.4 | ObstructionToMixingPartII 2.9 | yes, only in the board package, no pull request | heading matches the use; body not compared | no § sign: D02 |
| 1.4 | ObstructionToMixingPartII 2.10 | yes, only in the board package, no pull request | heading matches the use; body not compared | no § sign: D02 |
| 1.4 | SimultaneousArithmeticRealization 1.1 | no: no text on main, in a pull request or in an accepted design | cannot tell | D01; no § sign: D02 |
| 1.4 | SimultaneousArithmeticRealization 1.2 | no: no text on main, in a pull request or in an accepted design | cannot tell | D01; no § sign: D02 |
| 1.4 | SimultaneousArithmeticRealization 1.6 | no: no text on main, in a pull request or in an accepted design | cannot tell | D01; no § sign: D02 |
| 1.5 | ObstructionToMixing §3.13 | yes, open head b5de37a | yes (read) |  |
| 1.5 | ObstructionToMixing §4.21 | yes, open head b5de37a | yes (read) |  |
| 1.5 | ObstructionToMixing §5.27 | yes, open head b5de37a | yes (read) |  |
| 1.5 | ObstructionToMixingPartII 2.8 | yes, only in the board package, no pull request | heading matches the use; body not compared | no § sign: D02 |
| 1.5 | ObstructionToMixingPartII 2.10 | yes, only in the board package, no pull request | heading matches the use; body not compared | no § sign: D02 |
| 1.5 | ObstructionToMixingPartII 3.14 | yes, only in the board package, no pull request | heading matches the use; body not compared | no § sign: D02 |
| 1.5 | ObstructionToMixingPartII 4.17 | yes, only in the board package, no pull request | heading matches the use; body not compared | no § sign: D02 |
| 1.5 | ObstructionToMixingPartII 4.20 | yes, only in the board package, no pull request | heading matches the use; body not compared | no § sign: D02 |
| 1.5 | SimultaneousArithmeticRealization 1.1 | no: no text on main, in a pull request or in an accepted design | cannot tell | D01; no § sign: D02 |
| 1.5 | SimultaneousArithmeticRealization 1.2 | no: no text on main, in a pull request or in an accepted design | cannot tell | D01; no § sign: D02 |
| 1.5 | SimultaneousArithmeticRealization 1.6 | no: no text on main, in a pull request or in an accepted design | cannot tell | D01; no § sign: D02 |
| 2.6 | ObstructionToMixing §3.13 | yes, open head b5de37a | yes (read) |  |
| 2.6 | ObstructionToMixing §3.15 | yes, open head b5de37a | yes (read) |  |
| 2.6 | ObstructionToMixing §3.17 | yes, open head b5de37a | heading matches the use; body not compared |  |
| 2.6 | ObstructionToMixing §3.18 | yes, open head b5de37a | heading matches the use; body not compared |  |
| 2.6 | ObstructionToMixing §4.19 | yes, open head b5de37a | heading matches the use; body not compared |  |
| 2.6 | ObstructionToMixing §4.22 | yes, open head b5de37a | heading matches the use; body not compared |  |
| 2.6 | ObstructionToMixing §5.26 | yes, open head b5de37a | yes (read) |  |
| 2.6 | ObstructionToMixing §5.27 | yes, open head b5de37a | yes (read) |  |
| 2.6 | ObstructionToMixingPartII 1.3 | yes, only in the board package, no pull request | heading matches the use; body not compared | no § sign: D02 |
| 2.6 | ObstructionToMixingPartII 1.4 | yes, only in the board package, no pull request | heading matches the use; body not compared | no § sign: D02 |
| 2.6 | ObstructionToMixingPartII 2.8 | yes, only in the board package, no pull request | heading matches the use; body not compared | no § sign: D02 |
| 2.6 | ObstructionToMixingPartII 2.9 | yes, only in the board package, no pull request | heading matches the use; body not compared | no § sign: D02 |
| 2.6 | ObstructionToMixingPartII 2.10 | yes, only in the board package, no pull request | heading matches the use; body not compared | no § sign: D02 |
| 2.6 | ObstructionToMixingPartII 4.20 | yes, only in the board package, no pull request | heading matches the use; body not compared | no § sign: D02 |
| 2.6 | ActivationOfProjectedProductsPartII §4.14 | yes, open head 493e61a | yes (read) |  |
| 2.7 | ObstructionToMixing §3.15 | yes, open head b5de37a | yes (read) |  |
| 2.7 | ObstructionToMixing §3.18 | yes, open head b5de37a | heading matches the use; body not compared |  |
| 2.7 | ObstructionToMixing §4.20 | yes, open head b5de37a | heading matches the use; body not compared |  |
| 2.7 | ObstructionToMixing §4.21 | yes, open head b5de37a | yes (read) |  |
| 2.7 | ObstructionToMixingPartII 1.3 | yes, only in the board package, no pull request | heading matches the use; body not compared | no § sign: D02 |
| 2.7 | ObstructionToMixingPartII 3.14 | yes, only in the board package, no pull request | heading matches the use; body not compared | no § sign: D02 |
| 2.7 | ObstructionToMixingPartII 4.17 | yes, only in the board package, no pull request | heading matches the use; body not compared | no § sign: D02 |
| 2.7 | ObstructionToMixingPartII 4.20 | yes, only in the board package, no pull request | heading matches the use; body not compared | no § sign: D02 |
| 2.7 | ObstructionToMixingPartII 4.21 | yes, only in the board package, no pull request | heading matches the use; body not compared | no § sign: D02 |
| 2.7 | SimultaneousArithmeticRealization 1.2 | no: no text on main, in a pull request or in an accepted design | cannot tell | D01; no § sign: D02 |
| 3.8 | ObstructionToMixing §5.26 | yes, open head b5de37a | yes (read) |  |
| 3.8 | ObstructionToMixingPartII 2.8 | yes, only in the board package, no pull request | heading matches the use; body not compared | no § sign: D02 |
| 3.8 | ObstructionToMixingPartII 2.9 | yes, only in the board package, no pull request | heading matches the use; body not compared | no § sign: D02 |
| 3.8 | ObstructionToMixingPartII 4.17 | yes, only in the board package, no pull request | heading matches the use; body not compared | no § sign: D02 |
| 3.9 | ObstructionToMixing §3.13 | yes, open head b5de37a | yes (read) |  |
| 3.9 | ObstructionToMixing §3.15 | yes, open head b5de37a | yes (read) |  |
| 3.9 | ObstructionToMixing §5.26 | yes, open head b5de37a | yes (read) |  |
| 3.9 | ObstructionToMixingPartII 4.16 | yes, only in the board package, no pull request | heading matches the use; body not compared | no § sign: D02 |
| 3.9 | ObstructionToMixingPartII 4.17 | yes, only in the board package, no pull request | heading matches the use; body not compared | no § sign: D02 |
| 3.9 | ObstructionToMixingPartII 4.20 | yes, only in the board package, no pull request | heading matches the use; body not compared | no § sign: D02 |
| 3.10 | ObstructionToMixing §2.8 | yes, open head b5de37a | heading matches the use; body not compared |  |
| 3.10 | ObstructionToMixing §3.13 | yes, open head b5de37a | yes (read) |  |
| 3.10 | ObstructionToMixing §3.15 | yes, open head b5de37a | yes (read) |  |
| 3.10 | ObstructionToMixing §5.24 | yes, open head b5de37a | yes (read) |  |
| 3.10 | ObstructionToMixing §5.26 | yes, open head b5de37a | yes (read) |  |
| 3.10 | ObstructionToMixingPartII 3.14 | yes, only in the board package, no pull request | heading matches the use; body not compared | no § sign: D02 |
| 3.10 | ObstructionToMixingPartII 4.16 | yes, only in the board package, no pull request | heading matches the use; body not compared | no § sign: D02 |
| 3.10 | ObstructionToMixingPartII 4.17 | yes, only in the board package, no pull request | heading matches the use; body not compared | no § sign: D02 |
| 3.10 | ObstructionToMixingPartII 4.20 | yes, only in the board package, no pull request | heading matches the use; body not compared | no § sign: D02 |
| 4.11 | ObstructionToMixingPartII 1.1 | yes, only in the board package, no pull request | heading matches the use; body not compared | no § sign: D02 |
| 4.11 | ObstructionToMixingPartII 2.10 | yes, only in the board package, no pull request | heading matches the use; body not compared | no § sign: D02 |
| 4.11 | SimultaneousArithmeticRealization 1.2 | no: no text on main, in a pull request or in an accepted design | cannot tell | D01; no § sign: D02 |
| 4.11 | HyperfiniteLengthCategories 2.5 | yes, only in the accepted board design, no pull request | heading matches the use; body not compared | no § sign: D02 |
| 4.11 | HyperfiniteLengthCategoriesPartIII 3.12 | yes, only in the accepted board design, no pull request | yes (read) | no § sign: D02 |
| 4.11 | HyperfiniteLengthCategoriesPartIII 3.13 | yes, only in the accepted board design, no pull request | yes (read) | no § sign: D02 |
| 4.12 | ObstructionToMixingPartII 4.17 | yes, only in the board package, no pull request | heading matches the use; body not compared | no § sign: D02 |
| 4.12 | SimultaneousArithmeticRealization 1.2 | no: no text on main, in a pull request or in an accepted design | cannot tell | D01; no § sign: D02 |
| 4.12 | HyperfiniteLengthCategoriesPartIII 3.9 | yes, only in the accepted board design, no pull request | yes (read) | no § sign: D02 |
| 4.12 | HyperfiniteLengthCategoriesPartIII 3.12 | yes, only in the accepted board design, no pull request | yes (read) | no § sign: D02 |
| 4.13 | ObstructionToMixingPartII 3.13 | yes, only in the board package, no pull request | heading matches the use; body not compared | no § sign: D02 |
| 4.13 | ObstructionToMixingPartII 3.14 | yes, only in the board package, no pull request | heading matches the use; body not compared | no § sign: D02 |
| 4.13 | ObstructionToMixingPartII 3.15 | yes, only in the board package, no pull request | heading matches the use; body not compared | no § sign: D02 |
| 4.13 | ObstructionToMixingPartII 4.16 | yes, only in the board package, no pull request | heading matches the use; body not compared | no § sign: D02 |
| 4.13 | ObstructionToMixingPartII 4.17 | yes, only in the board package, no pull request | heading matches the use; body not compared | no § sign: D02 |
| 4.13 | ObstructionToMixingPartII 4.18 | yes, only in the board package, no pull request | heading matches the use; body not compared | no § sign: D02 |
| 4.13 | HyperfiniteLengthCategories 2.5 | yes, only in the accepted board design, no pull request | heading matches the use; body not compared | no § sign: D02 |
| 4.13 | HyperfiniteLengthCategoriesPartII 2.6 | yes, only in the accepted board design, no pull request | yes (read) | no § sign: D02 |
| 4.13 | HyperfiniteLengthCategoriesPartIII 3.9 | yes, only in the accepted board design, no pull request | yes (read) | no § sign: D02 |
| 4.13 | HyperfiniteLengthCategoriesPartIII 3.12 | yes, only in the accepted board design, no pull request | yes (read) | no § sign: D02 |
| 4.13 | HyperfiniteLengthCategoriesPartIII 3.13 | yes, only in the accepted board design, no pull request | yes (read) | no § sign: D02 |
| 5.14 | ObstructionToMixing §1.1 | yes, open head b5de37a | yes (read) |  |
| 5.14 | ObstructionToMixing §3.13 | yes, open head b5de37a | yes (read) |  |
| 5.14 | ObstructionToMixing §3.14 | yes, open head b5de37a | yes (read) |  |
| 5.14 | ObstructionToMixing §3.15 | yes, open head b5de37a | yes (read) |  |
| 5.14 | ObstructionToMixing §4.21 | yes, open head b5de37a | yes (read) |  |
| 5.14 | ObstructionToMixing §5.24 | yes, open head b5de37a | yes (read) |  |
| 5.14 | HyperfiniteLengthCategories 2.5 | yes, only in the accepted board design, no pull request | heading matches the use; body not compared | no § sign: D02 |
| 5.14 | HyperfiniteLengthCategoriesPartII 1.2 | yes, only in the accepted board design, no pull request | heading matches the use; body not compared | no § sign: D02 |
| 5.14 | HyperfiniteLengthCategoriesPartII 2.7 | yes, only in the accepted board design, no pull request | yes (read) | no § sign: D02 |
| 5.14 | SamplingFromExpandingNets §1.1 | yes, open head 095dbb5 | yes (read) |  |
| 5.15 | HyperfiniteLengthCategoriesPartIII 3.12 | yes, only in the accepted board design, no pull request | yes (read) | no § sign: D02 |
| 5.15 | HyperfiniteLengthCategoriesPartIII 3.14 | yes, only in the accepted board design, no pull request | heading matches the use; body not compared | no § sign: D02 |
| 5.15 | SamplingFromExpandingNets §1.3 | yes, open head 095dbb5 | yes (read) |  |
| 5.15 | SamplingFromExpandingNets §1.4 | yes, open head 095dbb5 | yes (read) |  |
| 5.16 | ObstructionToMixing §3.13 | yes, open head b5de37a | yes (read) |  |
| 5.16 | ObstructionToMixing §3.15 | yes, open head b5de37a | yes (read) |  |
| 5.16 | ObstructionToMixing §4.21 | yes, open head b5de37a | yes (read) |  |
| 5.16 | ObstructionToMixingPartII 3.13 | yes, only in the board package, no pull request | heading matches the use; body not compared | no § sign: D02 |
| 5.16 | ObstructionToMixingPartII 4.20 | yes, only in the board package, no pull request | heading matches the use; body not compared | no § sign: D02 |
| 5.16 | ObstructionToMixingPartII 4.21 | yes, only in the board package, no pull request | heading matches the use; body not compared | no § sign: D02 |
| 5.16 | HyperfiniteLengthCategories 2.5 | yes, only in the accepted board design, no pull request | heading matches the use; body not compared | no § sign: D02 |
| 5.16 | HyperfiniteLengthCategoriesPartII 2.6 | yes, only in the accepted board design, no pull request | yes (read) | no § sign: D02 |
| 5.16 | SamplingFromExpandingNets §1.3 | yes, open head 095dbb5 | yes (read) |  |
| 5.16 | SamplingFromExpandingNets §1.4 | yes, open head 095dbb5 | yes (read) |  |
| 5.17 | HyperfiniteLengthCategoriesPartII 2.6 | yes, only in the accepted board design, no pull request | yes (read) | no § sign: D02 |
| 5.17 | HyperfiniteLengthCategoriesPartII 4.12 | yes, only in the accepted board design, no pull request | yes (read) | no § sign: D02 |
| 5.17 | HyperfiniteLengthCategoriesPartIII 3.9 | yes, only in the accepted board design, no pull request | yes (read) | no § sign: D02 |
| 5.17 | HyperfiniteLengthCategoriesPartIII 3.14 | yes, only in the accepted board design, no pull request | heading matches the use; body not compared | no § sign: D02 |
| 5.17 | HyperfiniteLengthCategoriesPartIII 4.15 | yes, only in the accepted board design, no pull request | heading matches the use; body not compared | no § sign: D02 |
| 5.17 | HyperfiniteLengthCategoriesPartIII 4.16 | yes, only in the accepted board design, no pull request | heading matches the use; body not compared | no § sign: D02 |
| 5.17 | HyperfiniteLengthCategoriesPartIII 4.17 | yes, only in the accepted board design, no pull request | heading matches the use; body not compared | no § sign: D02 |
| 5.17 | SamplingFromExpandingNets §1.5 | yes, open head 095dbb5 | yes (read) |  |
| 5.18 | HyperfiniteLengthCategories 3.8 | yes, only in the accepted board design, no pull request | heading matches the use; body not compared | no § sign: D02 |
| 5.18 | HyperfiniteLengthCategories 4.10 | yes, only in the accepted board design, no pull request | heading matches the use; body not compared | no § sign: D02 |
| 5.18 | HyperfiniteLengthCategoriesPartII 1.1 | yes, only in the accepted board design, no pull request | heading matches the use; body not compared | no § sign: D02 |
| 5.18 | HyperfiniteLengthCategoriesPartII 2.6 | yes, only in the accepted board design, no pull request | yes (read) | no § sign: D02 |
| 5.18 | HyperfiniteLengthCategoriesPartII 2.7 | yes, only in the accepted board design, no pull request | yes (read) | no § sign: D02 |
| 5.18 | HyperfiniteLengthCategoriesPartII 3.8 | yes, only in the accepted board design, no pull request | heading matches the use; body not compared | no § sign: D02 |
| 5.18 | HyperfiniteLengthCategoriesPartII 4.12 | yes, only in the accepted board design, no pull request | yes (read) | no § sign: D02 |
| 5.18 | HyperfiniteLengthCategoriesPartIII 3.12 | yes, only in the accepted board design, no pull request | yes (read) | no § sign: D02 |
| 5.18 | HyperfiniteLengthCategoriesPartIII 5.18 | yes, only in the accepted board design, no pull request | heading matches the use; body not compared | no § sign: D02 |
| 5.18 | SamplingFromExpandingNets §1.1 | yes, open head 095dbb5 | yes (read) |  |
| 5.18 | SamplingFromExpandingNets §1.5 | yes, open head 095dbb5 | yes (read) |  |
| 5.18 | SamplingFromExpandingNets §1.6 | yes, open head 095dbb5 | yes (read) |  |
| 5.18 | SamplingFromExpandingNets §1.7 | yes, open head 095dbb5 | yes (read) |  |
| 5.18 | SamplingFromExpandingNets §4.21 | yes, open head 095dbb5 | yes (read) |  |
| 6.19 | ObstructionToMixing §1.6 | yes, open head b5de37a | yes (read) |  |
| 6.19 | ObstructionToMixing §2.8 | yes, open head b5de37a | heading matches the use; body not compared |  |
| 6.19 | ObstructionToMixing §2.9 | yes, open head b5de37a | yes (read) |  |
| 6.19 | ObstructionToMixing §2.12 | yes, open head b5de37a | yes (read) |  |
| 6.19 | ObstructionToMixing §5.24 | yes, open head b5de37a | yes (read) |  |
| 6.19 | ObstructionToMixing §5.27 | yes, open head b5de37a | yes (read) |  |
| 6.19 | ObstructionToMixingPartII 4.16 | yes, only in the board package, no pull request | heading matches the use; body not compared | no § sign: D02 |
| 6.19 | ObstructionToMixingPartII 4.19 | yes, only in the board package, no pull request | heading matches the use; body not compared | no § sign: D02 |
| 6.19 | ObstructionToMixingPartII 4.20 | yes, only in the board package, no pull request | heading matches the use; body not compared | no § sign: D02 |
| 6.19 | HyperfiniteLengthCategories 2.5 | yes, only in the accepted board design, no pull request | heading matches the use; body not compared | no § sign: D02 |
| 6.19 | HyperfiniteLengthCategoriesPartII 1.2 | yes, only in the accepted board design, no pull request | heading matches the use; body not compared | no § sign: D02 |
| 6.19 | HyperfiniteLengthCategoriesPartII 2.6 | yes, only in the accepted board design, no pull request | yes (read) | no § sign: D02 |
| 6.19 | HyperfiniteLengthCategoriesPartIII 3.12 | yes, only in the accepted board design, no pull request | yes (read) | no § sign: D02 |
| 6.19 | SamplingFromExpandingNets §1.6 | yes, open head 095dbb5 | yes (read) |  |
| 6.19 | SamplingFromExpandingNets §1.7 | yes, open head 095dbb5 | yes (read) |  |
| 6.20 | ObstructionToMixing §1.1 | yes, open head b5de37a | yes (read) |  |
| 6.20 | HyperfiniteLengthCategories 2.5 | yes, only in the accepted board design, no pull request | heading matches the use; body not compared | no § sign: D02 |
| 6.20 | HyperfiniteLengthCategories 3.6 | yes, only in the accepted board design, no pull request | heading matches the use; body not compared | no § sign: D02 |
| 6.20 | HyperfiniteLengthCategories 3.7 | yes, only in the accepted board design, no pull request | heading matches the use; body not compared | no § sign: D02 |
| 6.20 | HyperfiniteLengthCategoriesPartII 1.1 | yes, only in the accepted board design, no pull request | heading matches the use; body not compared | no § sign: D02 |
| 6.20 | HyperfiniteLengthCategoriesPartII 1.2 | yes, only in the accepted board design, no pull request | heading matches the use; body not compared | no § sign: D02 |
| 6.20 | HyperfiniteLengthCategoriesPartII 5.14 | yes, only in the accepted board design, no pull request | yes (read) | no § sign: D02 |
| 6.20 | SamplingFromExpandingNets §1.1 | yes, open head 095dbb5 | yes (read) |  |
| 6.21 | ObstructionToMixingPartII 1.1 | yes, only in the board package, no pull request | heading matches the use; body not compared | no § sign: D02 |
| 6.21 | ObstructionToMixingPartII 2.10 | yes, only in the board package, no pull request | heading matches the use; body not compared | no § sign: D02 |
| 6.21 | SimultaneousArithmeticRealization 1.1 | no: no text on main, in a pull request or in an accepted design | cannot tell | D01; no § sign: D02 |
| 6.21 | SimultaneousArithmeticRealization 1.2 | no: no text on main, in a pull request or in an accepted design | cannot tell | D01; no § sign: D02 |
| 6.21 | ActivationOfProjectedProductsPartII §4.14 | yes, open head 493e61a | yes (read) |  |
| 6.21 | HyperfiniteLengthCategories 2.4 | yes, only in the accepted board design, no pull request | heading matches the use; body not compared | no § sign: D02 |
| 6.21 | HyperfiniteLengthCategories 2.5 | yes, only in the accepted board design, no pull request | heading matches the use; body not compared | no § sign: D02 |
| 6.21 | HyperfiniteLengthCategoriesPartII 1.2 | yes, only in the accepted board design, no pull request | heading matches the use; body not compared | no § sign: D02 |
| 6.21 | HyperfiniteLengthCategoriesPartII 5.14 | yes, only in the accepted board design, no pull request | yes (read) | no § sign: D02 |
| 6.21 | HyperfiniteLengthCategoriesPartIII 1.2 | yes, only in the accepted board design, no pull request | heading matches the use; body not compared | no § sign: D02 |
| 6.21 | HyperfiniteLengthCategoriesPartIII 2.4 | yes, only in the accepted board design, no pull request | heading matches the use; body not compared | no § sign: D02 |
| 6.21 | HyperfiniteLengthCategoriesPartIII 3.9 | yes, only in the accepted board design, no pull request | yes (read) | no § sign: D02 |
| 6.21 | SamplingFromExpandingNets §1.1 | yes, open head 095dbb5 | yes (read) |  |
| 6.21 | SamplingFromExpandingNets §1.6 | yes, open head 095dbb5 | yes (read) |  |
| 6.21 | SamplingFromExpandingNets §1.7 | yes, open head 095dbb5 | yes (read) |  |
| 6.21 | SamplingFromExpandingNetsPartII §4.19 | yes, open head e04776a | yes (read) |  |

## Not verifiable

- SimultaneousArithmeticRealization §§1.1, 1.2 and 1.6: no text could be read (not on main, no pull request, no design on the board).
- The 98 rows marked "body not compared" in the table above: the heading was found and its subject matches the use; the body was not compared clause by clause.
- ObstructionToMixingPartII and HyperfiniteLengthCategories I–III were read in the board's texts, which are not yet pull requests and may change before they are.

## Source issues

- none

## For the human reviewers

- The two deferred findings still stop a merge: ObstructionToMixingPartII and HyperfiniteLengthCategories I–III exist only on the board, and SimultaneousArithmeticRealization has no design; the acceptance is of this folder's text alone.
- The consumers the Summary names as the chain (InterpolationAtRetainedPlacesPartV, VerticalFluxReductionPartII and PartIII, RestrictionToSynchronizedIntervalsPartVIII) exist only on the board.
- Licence: both sources are in the repository openai/math (Apache-2.0 according to the filed text), machine-written and not refereed; this review did not open the LICENSE file. 6.22 restates Theorem 12.9 hypothesis by hypothesis in its own words.
