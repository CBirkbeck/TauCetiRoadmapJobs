# Review of ObstructionToMixingPartIII (pull request #9311 at d047899)
**Verdict:** needs changes

**Summary.** Changes are needed, though not to the mathematics: every statement, Check and worked value I recomputed holds, and the fifteen sampled sections agree with the formal library and the manuscript at their locators. What fails is the supply: the roadmap rests throughout on SimultaneousArithmeticRealization (tables, readiness, Fits), which has no text on main, in a pull request, in the merge order or in an accepted design (R01). Its citations of that roadmap and of four other board-only suppliers are written without the section sign, so the section check reads none of those supplier edges and passes a roadmap whose suppliers are not in the repository (R02). There is one small correction (a dependency sentence of the description that the head contradicts) and no format note; the facts listed at the end are for the human reviewers.

## R01 (P1) — The tables, readiness and Fits that every layer and the veto are written in belong to SimultaneousArithmeticRealization, which has no text anywhere a supplier may be

Both sides of the headline rest on this roadmap. The hypothesis is activity, injectivity at every table ready at tolerance 1/L (6.21(a)), and the conclusion is a stock that Fits env(L) (6.21(c)). So do the recipe tables of 1.2, Square in 1.4 and Missing in 1.5. An implementer has no text that says what these words mean, and no text fixes that they will sit at the ids 1.1, 1.2 and 1.6 that the README assumes. For example, 6.21(a) (line 765) says that "Ready and its activation objects are those of SimultaneousArithmeticRealization §1.2(d)–(e)".

How I know: main has no folder `TauCetiRoadmap/SimultaneousArithmeticRealization`. The open roadmap pull requests add only that family's Parts II–V. The merge order has no line for it, so it is not among the roadmaps this one may consume. On the board, its latest design review asks for changes, and no design text is held. The 13 citations on the *Needs:* lines of 1.2, 1.3, 1.4, 1.5, 2.7, 4.11, 4.12 and 6.21 therefore point at sections that exist in no text.

The smallest change is outside this folder. Stating tables and readiness here would give them a second owner, since Parts II–V of that family already cite them there. This roadmap has to wait until SimultaneousArithmeticRealization has an accepted design, a place in the merge order before this roadmap, and a pull request of its own. Then cite its sections, with the section sign, at the ids that text gives them, and name that pull request in the merge-order paragraph of the description.

## R02 (P2) — The supplier citations of five roadmaps lack the section sign, so the project's tools cannot read 134 supplier edges and the section check passes although none of these suppliers is in the repository

The project schedules work and holds pull requests back from the *Needs:* lines. The Conventions bullet "Citing the suppliers" (line 32) prescribes the form `ObstructionToMixingPartII 2.8` for ObstructionToMixingPartII, SimultaneousArithmeticRealization and HyperfiniteLengthCategories with its Parts II and III. Written that way, a bare id is either taken for this roadmap's own or dropped. Thirteen of the cited ids coincide with sections of this roadmap (1.1–1.4, 2.6, 2.7, 3.8, 3.9, 4.11–4.13, 5.14 and 5.18). Read as this roadmap's own, the need `HyperfiniteLengthCategoriesPartII 4.13` of 0.24 (line 122) would make 0.24 and 4.13 need each other, and 5.18 would cite itself (line 671). The section check drops them: it reports no finding on this README, although none of the five roadmaps is on main or in an open pull request.

How I know: the *Needs:* lines carry 134 unsigned citations: 121 of ObstructionToMixingPartII and HyperfiniteLengthCategories I–III, and 13 of SimultaneousArithmeticRealization. On a copy of the README where the only change is the added sign (`ObstructionToMixingPartII §2.8` and so on), the section check reports 138 unresolved citations ("no roadmap has that name"). They are 60 of ObstructionToMixingPartII, 28 each of HyperfiniteLengthCategoriesPartII and PartIII, and 22 of HyperfiniteLengthCategories, counting the Dependencies paragraphs. The four roadmaps exist only as accepted designs on the board, and every cited id is a heading there. The merge-order paragraph of the description names none of the five, so nothing holds this pull request back until they reach main. If it merged now, main would cite five roadmaps it does not have.

The smallest change: write these citations with the sign, as the same Conventions bullet already asks outside the dependency lines. For example, `ObstructionToMixingPartII §§2.8 and 2.9` and `HyperfiniteLengthCategoriesPartIII §§3.9, 3.12 and 3.13`, one roadmap name before each run. Then drop the first sentence of that bullet. The unresolved lines then hold this pull request until each supplier has a pull request, which the merge-order paragraph names. That is the order the merge order already gives: HyperfiniteLengthCategories I–III and ObstructionToMixingPartII stand before this roadmap.

## C01 — The description says that every roadmap named in the README and not on main is a consumer, but five of them are suppliers

The description reads: "Roadmaps on main are cited by name; everything else named in the README is a consumer, not a prerequisite." The head cites ObstructionToMixingPartII, SimultaneousArithmeticRealization and HyperfiniteLengthCategories with its Parts II and III on its *Needs:* lines. None of them is on main or in the merge-order paragraph. Text that would be right: "The README also rests on ObstructionToMixingPartII, HyperfiniteLengthCategories and its Parts II and III, and SimultaneousArithmeticRealization, which are not yet in the repository; this pull request merges after them."

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 0.23(b), Check | ℚ², e(a,b) = (a,0), f(a,b) = (a,a) | e∘f = e, range ℚ(1,0); range e ⊓ range f = 0; f∘e = f ≠ e∘f | commutation needed, as stated | none |
| 0.23(c), Check | e(a,b) = (a,0), f(a,b) = (0,a+b) | e∘f = 0, f∘e(a,b) = (0,a); (e+f)²(1,0) = (1,2) ≠ (1,1) | both orthogonalities needed | none |
| 0.24 (headline) | A empty; A = [2], μ = [0 ∈ s]; advance case 2a > n | both sides 0; μ({1}) = 0 against res(1/2)·1 = 1/2; δ(s) = δ(u) − δ(t) with δ(A∖t) = −δ(t) | invariance needed; route closes | none |
| 0.24 route, bound | c ≠ 0, b ≥ 0 | res(n) > 4b/abs(c), so res(n)·abs(c) > 4b ≥ abs(F(n) − F(0)) | contradiction as written | none |
| 1.1(a)–(b) | half = 2, a = −1, b = 1, x = 1; half = 3, w = a = 1, x = 2 | twist_0(1) = 1 = (−1)(−1); truncation gives −1; turn(2,2,1) = −1 = twist_1(0)·turn(1,2,0) | holds; floor needed | none |
| 1.1 against Geo/Reel | spin, carry, twist, turn, glue | spin_half, spin_period, twist_add, turn_spin, spin_turn, turn_glue, turn_both: same statements | matches | none |
| 1.2, zero-recipe Check | path (x, y, z′), read(z′) ≠ row(y) | zero recipe: turn(0,k,k) = 1; bare table: solo is none, entry 0 | they differ, as said | none |
| 1.3(b), Check | half = 2, a = 1, ph x = ph z = 1, jump 0 | pre entry 1·twist_1(0) = 1 = turn(1,0,1); twist at target phase gives −1 | holds | none |
| 1.4 (Geo/Cross `square`) | argument order | Square(table(t,g′), table(r,f), table(r,f′), table(t,g)) in README and library | matches | none |
| 1.5(b), strip Check | a = 1 + ε/s, c = M², w = 1/M | abs(x−c) = w/2 + (ε/s)(M² + w/2) ≤ w/2 + 2M^(−7) ≤ w/2 + M^(−2); a − 1 = s gives ≥ sM² | holds | none |
| 2.6, Checks | farm weight; sign of normY | ν^d·freq·(total/ν)^d/level^(d+8); normY + normZ = (a − level_s)/total by level_t = level_s + hop | holds; wrong sign depends on d | none |
| 3.8(b), Checks | w = 3, k = 7, m = 3; i = 5, j = 0, read 6 | ⌊7/3⌋ = 2, band(6,3,7), 9 ≤ 9; key 1 against truncated 6 | holds | none |
| 3.9(a), Check | C = 2, R = 3, j = 1, c = 1, i = 2, r = 0 | amp(y,3,6) = solo(λ(2,1))(y,1,0); Geo/Mural amp_shift same | holds | none |
| 3.10(a) | x in or out of src π, z′ in or out of dst π′ | four cases: both sides g(π′⁻¹z′, x) or 0, equal in each | holds | none |
| 4.12(e) (Geo/Wiring test_ready) | hypothesis form | ∃ g, Q: Ready(1/L, g) and restrict(Q,f,P) = pre(g, diag P) ⇒ view P ⊓ ker play f = ⊥ | matches | none |
| 4.13(c)–(d) (headline) | dim V = 0, 1, 2; m all, empty | μ(all) = dim V/2; seats(all) = dim V·res(1/2); seats(∅) = 0; stake sh/#shares would give stage view dim V | holds | none |
| 5.14, 5.16 Checks | exponents | 128·500·64 = 4096000; 128·1500 = 192000; 64000·4000 = 256000000; 62·64000 = 3968000; 99·64000 = 6336000 | holds | none |
| 5.18(a), (e) | gap arithmetic | 64 − 99 = −35, 33 − 62 = −29; 3·gap(29) ≤ gap(25) iff 3 ≤ res(Abar)^4; res(#Steps)·gap(24) ≤ gap(21) | holds | none |
| 5.18(c)–(d) (Geo/Sync shared, mean_loss) | J one point; I empty | conclusion F ≤ res(#I)·γ, vacuous at I = ∅; gap(24) − gap(25) ≥ gap(25) | holds; library identical | none |
| 6.19(a), (c) | N ≥ 2^40 | 0.1665·N^(−1540) ≥ N^(−2500) = A^(−5); 2500 + 200 = 2700; N^(−9500) + N^(−15000) ≤ N^(−2700) | holds | none |
| 6.19(d) | the fog clause of a pack | cube asks a pack only when n_fog = spec; README and library buildCube give it without | stronger, true | none |
| 6.19(f) block (headline) | Geo/Assemble block | [Fast meter], Sampling ⇒ ¬Port; buildCube fills all twelve cube clauses of ObstructionToMixing §2.9 | matches | none |
| 6.20(a), (d) | exponents | 128·2^(x−20) = 2^(x−13); 128·5·10^6 = 640000000 ≤ 611·2^20 = 640679936; 610·2^20 = 639631360 | holds; 611 sharp | none |
| 6.20(b), Check | 2^20 against 2^14 | 11/2^20 = 1.05·10^(−5) < 5.7·10^(−4), factor 54; 11/2^14 = 6.7·10^(−4) > 5.7·10^(−4) | holds | none |
| 6.20(e) track | s_p², M_c | exp(−2N0^40) ≤ 1/(2e^N0) ≤ 1/(2 half) = 1/N_c ≤ 1/M_c since bit·idx² ≤ bit·idx³ | holds | none |
| 6.21 veto (headline) | Geo/Goal, Geo/Relative | Veto: G ≥ EjS 2, dim V = 1, ker(id+id) = ⊥, Active ⇒ ¬Port(clock); relative: NeedsSampling ⇒ Goal | matches README | none |
| 6.21(a), (c) clauses | SimultaneousArithmeticRealization §§1.1(e), 1.2(e) | stock, Fits, Ready: no text on main, in pull requests, in the merge order or in an accepted design | unowned | R01 |
| 6.22 locators | OAI26TSF pp. 167, 315, 316, 328, 329, 338–348 | Thm 12.9 p. 338; Lemma 12.12 p. 340; §12.4.2 pp. 341–348; T = ⌈e_8⌉ p. 341; M = d^110 p. 346 | printed pages agree | none |
| Needs lines | 0.24 citing HyperfiniteLengthCategoriesPartII 4.13; 5.18 citing HyperfiniteLengthCategoriesPartIII 5.18 | read as own: 0.24 ⇄ 4.13 cycle, 5.18 self; signed: 138 unresolved | edges unread | R02 |

- Source locators checked against the text: OAI26lib at the fifteen sampled sections and at 0.23, 0.24 and 6.21 (Geo/Reel, Recipe, Glide, Rotor, Loop, Cross, Speed, Solo, Beam, Farm, Band, Mural, Window, Wiring, Cars, Attic, Select, Sync, Rainbow, Halt, Assemble, Goal, Relative); OAI26TSF at the 11 locators of 4.13, 5.18 and 6.22.
- Library declarations opened at the pins: `Int.ediv_emod_unique''` (Mathlib/Data/Int/Lemmas.lean), `Int.negOnePow_add` (Mathlib/Algebra/Ring/NegOnePow.lean), `LinearMap.IsIdempotentElem.isCompl` (Mathlib/LinearAlgebra/Projection.lean), `Finset.exists_subset_card_eq` (Mathlib/Data/Finset/Card.lean), `Fintype.equivOfCardEq` (Mathlib/Data/Fintype/EquivFin.lean), `Nat.div_add_mod`, `Nat.div_lt_iff_lt_mul`, `Nat.div_mul_le_self` (Lean core Init/Data/Nat/Div/Basic.lean); the pinned Tau Ceti has no internal-type, residue-field or length-category carrier.
- Cross-roadmap citations resolved: 200 on the *Needs:* lines; 66 at the open heads of ObstructionToMixing, SamplingFromExpandingNets, SamplingFromExpandingNetsPartII and ActivationOfProjectedProductsPartII, all found; 121 found only in accepted board designs; 13 of SimultaneousArithmeticRealization, no text.
- Automatic checks: dependency check 157 roadmaps, 819 edges, 0 problems; section check 0 findings as written, 138 unresolved with the sign added; no check failed at this head.
- Elaboration: `lake env lean` on Suggested.lean, no message; the file declares nothing, so there is no `#check @name` comparison and no one-tactic probe to run.
- Filed text: 22 sections compared (filed §§1–22 of board issue 41708, against 1.1–6.22 through the Conventions table); departures: none.
- Outside the folder: the pull request changes no other path.

Downstream use: the goal 6.21(d) (hypothesis of InterpolationAtRetainedPlacesPartV and RestrictionToSynchronizedIntervalsPartVIII), 5 clauses: L ∈ ℝˢ → HyperfiniteLengthCategories §3.6 (board design); Large → 6.20 with HyperfiniteLengthCategoriesPartII §§1.1, 5.14(e); env(L) → 6.20, ObstructionToMixing §1.1, HyperfiniteLengthCategories §2.5; Can → 6.21(c) with stock and Fits → SimultaneousArithmeticRealization §1.1(e), no provider text (R01); Veto → 6.21(b).

Downstream use: the veto 6.21(b) with activity 6.21(a) (used by VerticalFluxReductionPartII and PartIII), 7 clauses: G ≥ EjS_2 → HyperfiniteLengthCategoriesPartII §5.14(e); length category → HyperfiniteLengthCategoriesPartIII §§1.2, 2.4; dim V = 1 → HyperfiniteLengthCategoriesPartIII §3.9; ker(id + id) → HyperfiniteLengthCategoriesPartIII §3.12; action → ObstructionToMixingPartII §1.1; Active → SimultaneousArithmeticRealization §1.2(e), no provider text (R01), and ActivationOfProjectedProductsPartII §4.14(a), (c); clock_G, Port → 6.20(b), SamplingFromExpandingNets §§1.1, 1.6(c).

Downstream use: the lengths of seats 4.13(c)–(d), 5 clauses: action with injective ready gates → ObstructionToMixingPartII §1.1 and SimultaneousArithmeticRealization §1.2(e) (R01); ★Seat m → ObstructionToMixingPartII §3.14; stake → ObstructionToMixingPartII §4.16; res → HyperfiniteLengthCategoriesPartII §2.6; proportionality → 0.24. None is statable at the pins (the carriers of HyperfiniteLengthCategories I–III are in neither library), as the module docstring says.

Overlap check: read ObstructionToMixing, SamplingFromExpandingNetsPartII, SamplingFromExpandingNets, GlobalAndLocalRegisters and RestrictionSpacesOfStationsPartVI (the lists of roadmaps on main and by results are empty); the first three own what this roadmap cites from them (stages and cubes; the sampling theorem; clocks, rigs and ports), the last two share no object; nothing shared.

Source independence: 13 passages compared with 2 sources (6.22 against OAI26TSF Theorem 12.9, §12.1.1 and pp. 341, 345–346; the comparisons of 4.13 and 5.18; 1.1, 1.2, 3.8, 3.9, 4.12, 5.18, 6.19 and 6.21 against the docstrings and statements of OAI26lib Geo/Reel, Recipe, Band, Mural, Window, Rainbow, Assemble and Goal); the longest shared run is 8 words, a technical clause of 6.22's paraphrase of Theorem 12.9; largest share OAI26lib, 23 of 26 locator lines; contents compared with OAI26TSF §§12.3–12.4 and the OAI26lib module list (no table of contents): independent.

Research link: 6.21 is the conditional obstruction to mixing that OpenAI (2026), formal library Geo/Relative.lean, proves and Production.lean applies with the sampling theorem; its manuscript counterpart is OAI26TSF Theorem 12.9, a step of that collection's assemblies for finite Tate–Shafarevich groups, rank equal to analytic rank and zeros on Re s = 1. Rests on the README and both sources as read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets published mathematics, personal mathematics and importance for the veto, the block and the lengths of seats, carried by openai/math at 25d68c0 (Geo/Relative, Assemble, Attic) and OAI26TSF p. 345 for 0.24 (OpenAI 2026, unrefereed). Field: mathematics (math.NT). No cited author or repository owner is the pull request's author.

### Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 0.23 | HyperfiniteLengthCategoriesPartIII 2.4 | only in accepted board design | heading matches the use; not read in full | no § sign: R02 |
| 0.23 | HyperfiniteLengthCategoriesPartIII 3.9 | only in accepted board design | yes (read) | no § sign: R02 |
| 0.23 | HyperfiniteLengthCategoriesPartIII 3.12 | only in accepted board design | yes (read) | no § sign: R02 |
| 0.23 | HyperfiniteLengthCategoriesPartIII 3.13 | only in accepted board design | heading matches the use; not read in full | no § sign: R02 |
| 0.24 | HyperfiniteLengthCategories 2.5 | only in accepted board design | heading matches the use; not read in full | no § sign: R02 |
| 0.24 | HyperfiniteLengthCategories 3.6 | only in accepted board design | heading matches the use; not read in full | no § sign: R02 |
| 0.24 | HyperfiniteLengthCategories 3.7 | only in accepted board design | heading matches the use; not read in full | no § sign: R02 |
| 0.24 | HyperfiniteLengthCategories 4.9 | only in accepted board design | heading matches the use; not read in full | no § sign: R02 |
| 0.24 | HyperfiniteLengthCategories 4.10 | only in accepted board design | heading matches the use; not read in full | no § sign: R02 |
| 0.24 | HyperfiniteLengthCategories 4.11 | only in accepted board design | heading matches the use; not read in full | no § sign: R02 |
| 0.24 | HyperfiniteLengthCategoriesPartII 1.2 | only in accepted board design | heading matches the use; not read in full | no § sign: R02 |
| 0.24 | HyperfiniteLengthCategoriesPartII 2.6 | only in accepted board design | yes (read) | no § sign: R02 |
| 0.24 | HyperfiniteLengthCategoriesPartII 2.7 | only in accepted board design | heading matches the use; not read in full | no § sign: R02 |
| 0.24 | HyperfiniteLengthCategoriesPartII 4.12 | only in accepted board design | yes (read) | no § sign: R02 |
| 0.24 | HyperfiniteLengthCategoriesPartII 4.13 | only in accepted board design | yes (read) | no § sign: R02 |
| 0.24 | HyperfiniteLengthCategoriesPartII 5.14 | only in accepted board design | yes (read) | no § sign: R02 |
| 1.2 | ObstructionToMixing §5.24 | yes, open head b5de37a | yes (read) |  |
| 1.2 | ObstructionToMixing §5.26 | yes, open head b5de37a | yes (read) |  |
| 1.2 | ObstructionToMixing §5.27 | yes, open head b5de37a | yes (read) |  |
| 1.2 | ObstructionToMixingPartII 2.8 | only in accepted board design | heading matches the use; not read in full | no § sign: R02 |
| 1.2 | ObstructionToMixingPartII 2.9 | only in accepted board design | heading matches the use; not read in full | no § sign: R02 |
| 1.2 | ObstructionToMixingPartII 2.10 | only in accepted board design | heading matches the use; not read in full | no § sign: R02 |
| 1.2 | SimultaneousArithmeticRealization 1.2 | no: no text on main, in a pull request or in an accepted design | cannot tell | R01; no § sign: R02 |
| 1.3 | ObstructionToMixingPartII 2.8 | only in accepted board design | heading matches the use; not read in full | no § sign: R02 |
| 1.3 | ObstructionToMixingPartII 2.9 | only in accepted board design | heading matches the use; not read in full | no § sign: R02 |
| 1.3 | ObstructionToMixingPartII 2.10 | only in accepted board design | heading matches the use; not read in full | no § sign: R02 |
| 1.3 | ObstructionToMixingPartII 3.13 | only in accepted board design | heading matches the use; not read in full | no § sign: R02 |
| 1.3 | ObstructionToMixingPartII 3.14 | only in accepted board design | heading matches the use; not read in full | no § sign: R02 |
| 1.3 | ObstructionToMixingPartII 4.20 | only in accepted board design | yes (read) | no § sign: R02 |
| 1.3 | SimultaneousArithmeticRealization 1.2 | no: no text on main, in a pull request or in an accepted design | cannot tell | R01; no § sign: R02 |
| 1.4 | ObstructionToMixing §3.14 | yes, open head b5de37a | yes (read) |  |
| 1.4 | ObstructionToMixing §5.26 | yes, open head b5de37a | yes (read) |  |
| 1.4 | ObstructionToMixing §5.27 | yes, open head b5de37a | yes (read) |  |
| 1.4 | ObstructionToMixingPartII 2.8 | only in accepted board design | heading matches the use; not read in full | no § sign: R02 |
| 1.4 | ObstructionToMixingPartII 2.9 | only in accepted board design | heading matches the use; not read in full | no § sign: R02 |
| 1.4 | ObstructionToMixingPartII 2.10 | only in accepted board design | heading matches the use; not read in full | no § sign: R02 |
| 1.4 | SimultaneousArithmeticRealization 1.1 | no: no text on main, in a pull request or in an accepted design | cannot tell | R01; no § sign: R02 |
| 1.4 | SimultaneousArithmeticRealization 1.2 | no: no text on main, in a pull request or in an accepted design | cannot tell | R01; no § sign: R02 |
| 1.4 | SimultaneousArithmeticRealization 1.6 | no: no text on main, in a pull request or in an accepted design | cannot tell | R01; no § sign: R02 |
| 1.5 | ObstructionToMixing §3.13 | yes, open head b5de37a | yes (read) |  |
| 1.5 | ObstructionToMixing §4.21 | yes, open head b5de37a | yes (read) |  |
| 1.5 | ObstructionToMixing §5.27 | yes, open head b5de37a | yes (read) |  |
| 1.5 | ObstructionToMixingPartII 2.8 | only in accepted board design | heading matches the use; not read in full | no § sign: R02 |
| 1.5 | ObstructionToMixingPartII 2.10 | only in accepted board design | heading matches the use; not read in full | no § sign: R02 |
| 1.5 | ObstructionToMixingPartII 3.14 | only in accepted board design | heading matches the use; not read in full | no § sign: R02 |
| 1.5 | ObstructionToMixingPartII 4.17 | only in accepted board design | yes (read) | no § sign: R02 |
| 1.5 | ObstructionToMixingPartII 4.20 | only in accepted board design | yes (read) | no § sign: R02 |
| 1.5 | SimultaneousArithmeticRealization 1.1 | no: no text on main, in a pull request or in an accepted design | cannot tell | R01; no § sign: R02 |
| 1.5 | SimultaneousArithmeticRealization 1.2 | no: no text on main, in a pull request or in an accepted design | cannot tell | R01; no § sign: R02 |
| 1.5 | SimultaneousArithmeticRealization 1.6 | no: no text on main, in a pull request or in an accepted design | cannot tell | R01; no § sign: R02 |
| 2.6 | ObstructionToMixing §3.13 | yes, open head b5de37a | yes (read) |  |
| 2.6 | ObstructionToMixing §3.15 | yes, open head b5de37a | yes (read) |  |
| 2.6 | ObstructionToMixing §3.17 | yes, open head b5de37a | heading matches the use; not read in full |  |
| 2.6 | ObstructionToMixing §3.18 | yes, open head b5de37a | heading matches the use; not read in full |  |
| 2.6 | ObstructionToMixing §4.19 | yes, open head b5de37a | heading matches the use; not read in full |  |
| 2.6 | ObstructionToMixing §4.22 | yes, open head b5de37a | heading matches the use; not read in full |  |
| 2.6 | ObstructionToMixing §5.26 | yes, open head b5de37a | yes (read) |  |
| 2.6 | ObstructionToMixing §5.27 | yes, open head b5de37a | yes (read) |  |
| 2.6 | ObstructionToMixingPartII 1.3 | only in accepted board design | heading matches the use; not read in full | no § sign: R02 |
| 2.6 | ObstructionToMixingPartII 1.4 | only in accepted board design | heading matches the use; not read in full | no § sign: R02 |
| 2.6 | ObstructionToMixingPartII 2.8 | only in accepted board design | heading matches the use; not read in full | no § sign: R02 |
| 2.6 | ObstructionToMixingPartII 2.9 | only in accepted board design | heading matches the use; not read in full | no § sign: R02 |
| 2.6 | ObstructionToMixingPartII 2.10 | only in accepted board design | heading matches the use; not read in full | no § sign: R02 |
| 2.6 | ObstructionToMixingPartII 4.20 | only in accepted board design | yes (read) | no § sign: R02 |
| 2.6 | ActivationOfProjectedProductsPartII §4.14 | yes, open head 63c359e | yes (read) |  |
| 2.7 | ObstructionToMixing §3.15 | yes, open head b5de37a | yes (read) |  |
| 2.7 | ObstructionToMixing §3.18 | yes, open head b5de37a | heading matches the use; not read in full |  |
| 2.7 | ObstructionToMixing §4.20 | yes, open head b5de37a | heading matches the use; not read in full |  |
| 2.7 | ObstructionToMixing §4.21 | yes, open head b5de37a | yes (read) |  |
| 2.7 | ObstructionToMixingPartII 1.3 | only in accepted board design | heading matches the use; not read in full | no § sign: R02 |
| 2.7 | ObstructionToMixingPartII 3.14 | only in accepted board design | heading matches the use; not read in full | no § sign: R02 |
| 2.7 | ObstructionToMixingPartII 4.17 | only in accepted board design | yes (read) | no § sign: R02 |
| 2.7 | ObstructionToMixingPartII 4.20 | only in accepted board design | yes (read) | no § sign: R02 |
| 2.7 | ObstructionToMixingPartII 4.21 | only in accepted board design | yes (read) | no § sign: R02 |
| 2.7 | SimultaneousArithmeticRealization 1.2 | no: no text on main, in a pull request or in an accepted design | cannot tell | R01; no § sign: R02 |
| 3.8 | ObstructionToMixing §5.26 | yes, open head b5de37a | yes (read) |  |
| 3.8 | ObstructionToMixingPartII 2.8 | only in accepted board design | heading matches the use; not read in full | no § sign: R02 |
| 3.8 | ObstructionToMixingPartII 2.9 | only in accepted board design | heading matches the use; not read in full | no § sign: R02 |
| 3.8 | ObstructionToMixingPartII 4.17 | only in accepted board design | yes (read) | no § sign: R02 |
| 3.9 | ObstructionToMixing §3.13 | yes, open head b5de37a | yes (read) |  |
| 3.9 | ObstructionToMixing §3.15 | yes, open head b5de37a | yes (read) |  |
| 3.9 | ObstructionToMixing §5.26 | yes, open head b5de37a | yes (read) |  |
| 3.9 | ObstructionToMixingPartII 4.16 | only in accepted board design | yes (read) | no § sign: R02 |
| 3.9 | ObstructionToMixingPartII 4.17 | only in accepted board design | yes (read) | no § sign: R02 |
| 3.9 | ObstructionToMixingPartII 4.20 | only in accepted board design | yes (read) | no § sign: R02 |
| 3.10 | ObstructionToMixing §2.8 | yes, open head b5de37a | yes (read) |  |
| 3.10 | ObstructionToMixing §3.13 | yes, open head b5de37a | yes (read) |  |
| 3.10 | ObstructionToMixing §3.15 | yes, open head b5de37a | yes (read) |  |
| 3.10 | ObstructionToMixing §5.24 | yes, open head b5de37a | yes (read) |  |
| 3.10 | ObstructionToMixing §5.26 | yes, open head b5de37a | yes (read) |  |
| 3.10 | ObstructionToMixingPartII 3.14 | only in accepted board design | heading matches the use; not read in full | no § sign: R02 |
| 3.10 | ObstructionToMixingPartII 4.16 | only in accepted board design | yes (read) | no § sign: R02 |
| 3.10 | ObstructionToMixingPartII 4.17 | only in accepted board design | yes (read) | no § sign: R02 |
| 3.10 | ObstructionToMixingPartII 4.20 | only in accepted board design | yes (read) | no § sign: R02 |
| 4.11 | ObstructionToMixingPartII 1.1 | only in accepted board design | yes (read) | no § sign: R02 |
| 4.11 | ObstructionToMixingPartII 2.10 | only in accepted board design | heading matches the use; not read in full | no § sign: R02 |
| 4.11 | SimultaneousArithmeticRealization 1.2 | no: no text on main, in a pull request or in an accepted design | cannot tell | R01; no § sign: R02 |
| 4.11 | HyperfiniteLengthCategories 2.5 | only in accepted board design | heading matches the use; not read in full | no § sign: R02 |
| 4.11 | HyperfiniteLengthCategoriesPartIII 3.12 | only in accepted board design | yes (read) | no § sign: R02 |
| 4.11 | HyperfiniteLengthCategoriesPartIII 3.13 | only in accepted board design | heading matches the use; not read in full | no § sign: R02 |
| 4.12 | ObstructionToMixingPartII 4.17 | only in accepted board design | yes (read) | no § sign: R02 |
| 4.12 | SimultaneousArithmeticRealization 1.2 | no: no text on main, in a pull request or in an accepted design | cannot tell | R01; no § sign: R02 |
| 4.12 | HyperfiniteLengthCategoriesPartIII 3.9 | only in accepted board design | yes (read) | no § sign: R02 |
| 4.12 | HyperfiniteLengthCategoriesPartIII 3.12 | only in accepted board design | yes (read) | no § sign: R02 |
| 4.13 | ObstructionToMixingPartII 3.13 | only in accepted board design | heading matches the use; not read in full | no § sign: R02 |
| 4.13 | ObstructionToMixingPartII 3.14 | only in accepted board design | heading matches the use; not read in full | no § sign: R02 |
| 4.13 | ObstructionToMixingPartII 3.15 | only in accepted board design | yes (read) | no § sign: R02 |
| 4.13 | ObstructionToMixingPartII 4.16 | only in accepted board design | yes (read) | no § sign: R02 |
| 4.13 | ObstructionToMixingPartII 4.17 | only in accepted board design | yes (read) | no § sign: R02 |
| 4.13 | ObstructionToMixingPartII 4.18 | only in accepted board design | yes (read) | no § sign: R02 |
| 4.13 | HyperfiniteLengthCategories 2.5 | only in accepted board design | heading matches the use; not read in full | no § sign: R02 |
| 4.13 | HyperfiniteLengthCategoriesPartII 2.6 | only in accepted board design | yes (read) | no § sign: R02 |
| 4.13 | HyperfiniteLengthCategoriesPartIII 3.9 | only in accepted board design | yes (read) | no § sign: R02 |
| 4.13 | HyperfiniteLengthCategoriesPartIII 3.12 | only in accepted board design | yes (read) | no § sign: R02 |
| 4.13 | HyperfiniteLengthCategoriesPartIII 3.13 | only in accepted board design | heading matches the use; not read in full | no § sign: R02 |
| 5.14 | ObstructionToMixing §1.1 | yes, open head b5de37a | yes (read) |  |
| 5.14 | ObstructionToMixing §3.13 | yes, open head b5de37a | yes (read) |  |
| 5.14 | ObstructionToMixing §3.14 | yes, open head b5de37a | yes (read) |  |
| 5.14 | ObstructionToMixing §3.15 | yes, open head b5de37a | yes (read) |  |
| 5.14 | ObstructionToMixing §4.21 | yes, open head b5de37a | yes (read) |  |
| 5.14 | ObstructionToMixing §5.24 | yes, open head b5de37a | yes (read) |  |
| 5.14 | HyperfiniteLengthCategories 2.5 | only in accepted board design | heading matches the use; not read in full | no § sign: R02 |
| 5.14 | HyperfiniteLengthCategoriesPartII 1.2 | only in accepted board design | heading matches the use; not read in full | no § sign: R02 |
| 5.14 | HyperfiniteLengthCategoriesPartII 2.7 | only in accepted board design | heading matches the use; not read in full | no § sign: R02 |
| 5.14 | SamplingFromExpandingNets §1.1 | yes, open head 095dbb5 | yes (read) |  |
| 5.15 | HyperfiniteLengthCategoriesPartIII 3.12 | only in accepted board design | yes (read) | no § sign: R02 |
| 5.15 | HyperfiniteLengthCategoriesPartIII 3.14 | only in accepted board design | heading matches the use; not read in full | no § sign: R02 |
| 5.15 | SamplingFromExpandingNets §1.3 | yes, open head 095dbb5 | heading matches the use; not read in full |  |
| 5.15 | SamplingFromExpandingNets §1.4 | yes, open head 095dbb5 | heading matches the use; not read in full |  |
| 5.16 | ObstructionToMixing §3.13 | yes, open head b5de37a | yes (read) |  |
| 5.16 | ObstructionToMixing §3.15 | yes, open head b5de37a | yes (read) |  |
| 5.16 | ObstructionToMixing §4.21 | yes, open head b5de37a | yes (read) |  |
| 5.16 | ObstructionToMixingPartII 3.13 | only in accepted board design | heading matches the use; not read in full | no § sign: R02 |
| 5.16 | ObstructionToMixingPartII 4.20 | only in accepted board design | yes (read) | no § sign: R02 |
| 5.16 | ObstructionToMixingPartII 4.21 | only in accepted board design | yes (read) | no § sign: R02 |
| 5.16 | HyperfiniteLengthCategories 2.5 | only in accepted board design | heading matches the use; not read in full | no § sign: R02 |
| 5.16 | HyperfiniteLengthCategoriesPartII 2.6 | only in accepted board design | yes (read) | no § sign: R02 |
| 5.16 | SamplingFromExpandingNets §1.3 | yes, open head 095dbb5 | heading matches the use; not read in full |  |
| 5.16 | SamplingFromExpandingNets §1.4 | yes, open head 095dbb5 | heading matches the use; not read in full |  |
| 5.17 | HyperfiniteLengthCategoriesPartII 2.6 | only in accepted board design | yes (read) | no § sign: R02 |
| 5.17 | HyperfiniteLengthCategoriesPartII 4.12 | only in accepted board design | yes (read) | no § sign: R02 |
| 5.17 | HyperfiniteLengthCategoriesPartIII 3.9 | only in accepted board design | yes (read) | no § sign: R02 |
| 5.17 | HyperfiniteLengthCategoriesPartIII 3.14 | only in accepted board design | heading matches the use; not read in full | no § sign: R02 |
| 5.17 | HyperfiniteLengthCategoriesPartIII 4.15 | only in accepted board design | heading matches the use; not read in full | no § sign: R02 |
| 5.17 | HyperfiniteLengthCategoriesPartIII 4.16 | only in accepted board design | heading matches the use; not read in full | no § sign: R02 |
| 5.17 | HyperfiniteLengthCategoriesPartIII 4.17 | only in accepted board design | heading matches the use; not read in full | no § sign: R02 |
| 5.17 | SamplingFromExpandingNets §1.5 | yes, open head 095dbb5 | heading matches the use; not read in full |  |
| 5.18 | HyperfiniteLengthCategories 3.8 | only in accepted board design | heading matches the use; not read in full | no § sign: R02 |
| 5.18 | HyperfiniteLengthCategories 4.10 | only in accepted board design | heading matches the use; not read in full | no § sign: R02 |
| 5.18 | HyperfiniteLengthCategoriesPartII 1.1 | only in accepted board design | heading matches the use; not read in full | no § sign: R02 |
| 5.18 | HyperfiniteLengthCategoriesPartII 2.6 | only in accepted board design | yes (read) | no § sign: R02 |
| 5.18 | HyperfiniteLengthCategoriesPartII 2.7 | only in accepted board design | heading matches the use; not read in full | no § sign: R02 |
| 5.18 | HyperfiniteLengthCategoriesPartII 3.8 | only in accepted board design | heading matches the use; not read in full | no § sign: R02 |
| 5.18 | HyperfiniteLengthCategoriesPartII 4.12 | only in accepted board design | yes (read) | no § sign: R02 |
| 5.18 | HyperfiniteLengthCategoriesPartIII 3.12 | only in accepted board design | yes (read) | no § sign: R02 |
| 5.18 | HyperfiniteLengthCategoriesPartIII 5.18 | only in accepted board design | heading matches the use; not read in full | no § sign: R02 |
| 5.18 | SamplingFromExpandingNets §1.1 | yes, open head 095dbb5 | yes (read) |  |
| 5.18 | SamplingFromExpandingNets §1.5 | yes, open head 095dbb5 | heading matches the use; not read in full |  |
| 5.18 | SamplingFromExpandingNets §1.6 | yes, open head 095dbb5 | yes (read) |  |
| 5.18 | SamplingFromExpandingNets §1.7 | yes, open head 095dbb5 | yes (read) |  |
| 5.18 | SamplingFromExpandingNets §4.21 | yes, open head 095dbb5 | yes (read) |  |
| 6.19 | ObstructionToMixing §1.6 | yes, open head b5de37a | yes (read) |  |
| 6.19 | ObstructionToMixing §2.8 | yes, open head b5de37a | yes (read) |  |
| 6.19 | ObstructionToMixing §2.9 | yes, open head b5de37a | yes (read) |  |
| 6.19 | ObstructionToMixing §2.12 | yes, open head b5de37a | yes (read) |  |
| 6.19 | ObstructionToMixing §5.24 | yes, open head b5de37a | yes (read) |  |
| 6.19 | ObstructionToMixing §5.27 | yes, open head b5de37a | yes (read) |  |
| 6.19 | ObstructionToMixingPartII 4.16 | only in accepted board design | yes (read) | no § sign: R02 |
| 6.19 | ObstructionToMixingPartII 4.19 | only in accepted board design | yes (read) | no § sign: R02 |
| 6.19 | ObstructionToMixingPartII 4.20 | only in accepted board design | yes (read) | no § sign: R02 |
| 6.19 | HyperfiniteLengthCategories 2.5 | only in accepted board design | heading matches the use; not read in full | no § sign: R02 |
| 6.19 | HyperfiniteLengthCategoriesPartII 1.2 | only in accepted board design | heading matches the use; not read in full | no § sign: R02 |
| 6.19 | HyperfiniteLengthCategoriesPartII 2.6 | only in accepted board design | yes (read) | no § sign: R02 |
| 6.19 | HyperfiniteLengthCategoriesPartIII 3.12 | only in accepted board design | yes (read) | no § sign: R02 |
| 6.19 | SamplingFromExpandingNets §1.6 | yes, open head 095dbb5 | yes (read) |  |
| 6.19 | SamplingFromExpandingNets §1.7 | yes, open head 095dbb5 | yes (read) |  |
| 6.20 | ObstructionToMixing §1.1 | yes, open head b5de37a | yes (read) |  |
| 6.20 | HyperfiniteLengthCategories 2.5 | only in accepted board design | heading matches the use; not read in full | no § sign: R02 |
| 6.20 | HyperfiniteLengthCategories 3.6 | only in accepted board design | heading matches the use; not read in full | no § sign: R02 |
| 6.20 | HyperfiniteLengthCategories 3.7 | only in accepted board design | heading matches the use; not read in full | no § sign: R02 |
| 6.20 | HyperfiniteLengthCategoriesPartII 1.1 | only in accepted board design | heading matches the use; not read in full | no § sign: R02 |
| 6.20 | HyperfiniteLengthCategoriesPartII 1.2 | only in accepted board design | heading matches the use; not read in full | no § sign: R02 |
| 6.20 | HyperfiniteLengthCategoriesPartII 5.14 | only in accepted board design | yes (read) | no § sign: R02 |
| 6.20 | SamplingFromExpandingNets §1.1 | yes, open head 095dbb5 | yes (read) |  |
| 6.21 | ObstructionToMixingPartII 1.1 | only in accepted board design | yes (read) | no § sign: R02 |
| 6.21 | ObstructionToMixingPartII 2.10 | only in accepted board design | heading matches the use; not read in full | no § sign: R02 |
| 6.21 | SimultaneousArithmeticRealization 1.1 | no: no text on main, in a pull request or in an accepted design | cannot tell | R01; no § sign: R02 |
| 6.21 | SimultaneousArithmeticRealization 1.2 | no: no text on main, in a pull request or in an accepted design | cannot tell | R01; no § sign: R02 |
| 6.21 | ActivationOfProjectedProductsPartII §4.14 | yes, open head 63c359e | yes (read) |  |
| 6.21 | HyperfiniteLengthCategories 2.4 | only in accepted board design | heading matches the use; not read in full | no § sign: R02 |
| 6.21 | HyperfiniteLengthCategories 2.5 | only in accepted board design | heading matches the use; not read in full | no § sign: R02 |
| 6.21 | HyperfiniteLengthCategoriesPartII 1.2 | only in accepted board design | heading matches the use; not read in full | no § sign: R02 |
| 6.21 | HyperfiniteLengthCategoriesPartII 5.14 | only in accepted board design | yes (read) | no § sign: R02 |
| 6.21 | HyperfiniteLengthCategoriesPartIII 1.2 | only in accepted board design | heading matches the use; not read in full | no § sign: R02 |
| 6.21 | HyperfiniteLengthCategoriesPartIII 2.4 | only in accepted board design | heading matches the use; not read in full | no § sign: R02 |
| 6.21 | HyperfiniteLengthCategoriesPartIII 3.9 | only in accepted board design | yes (read) | no § sign: R02 |
| 6.21 | SamplingFromExpandingNets §1.1 | yes, open head 095dbb5 | yes (read) |  |
| 6.21 | SamplingFromExpandingNets §1.6 | yes, open head 095dbb5 | yes (read) |  |
| 6.21 | SamplingFromExpandingNets §1.7 | yes, open head 095dbb5 | yes (read) |  |
| 6.21 | SamplingFromExpandingNetsPartII §4.19 | yes, open head e04776a | yes (read) |  |

## Not verifiable

- SimultaneousArithmeticRealization §§1.1, 1.2 and 1.6: no text could be read (not on main, no pull request, no accepted design on the board); the section check with the sign added did not list these citations either, so it is no evidence for them.
- Sections marked "not read in full" in the table above: their headings were found and match the use; their bodies were not compared clause by clause.

## Source issues

- none

## For the human reviewers

- ObstructionToMixingPartII, SimultaneousArithmeticRealization and HyperfiniteLengthCategories I–III exist only on the board (four accepted designs, one design under review); this content pull request was opened before any of them has one.
- The consumers the Summary names as the chain (InterpolationAtRetainedPlacesPartV, VerticalFluxReductionPartII and PartIII, RestrictionToSynchronizedIntervalsPartVIII) exist only on the board: one design and three filed targets.
- Licence: both sources are in the repository openai/math (Apache-2.0 according to the filed text's licence field), machine-written and not refereed; this review did not open the LICENSE file.
