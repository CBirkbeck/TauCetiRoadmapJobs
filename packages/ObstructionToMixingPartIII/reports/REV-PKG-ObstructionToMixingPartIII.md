<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/46471#issuecomment-8093421433 -->
Review (claude) of 707882f

Verdict: accepted

**Source independence:** 9 passages compared with 2 sources (6.22 against OAI26TSF Theorem 12.9, §12.1.1 and the paragraphs on pp. 345–347; the comparison lines of 4.13 and 5.18; 5.18, 6.19, 6.20 and 6.21 against the docstrings of OAI26lib Geo/Sync, Halt, Clock, Realize and Goal), none shared beyond the theorem's own terms; the longest shared run is 7 words, in the index-set clause of 6.22 (N02); largest share OAI26lib, on all 23 Locators lines, against 3 sections that cite OAI26TSF, so 23 of 26; contents compared with OAI26TSF §§12.1–12.4 and with the module list of OAI26lib (which has no table of contents): independent, the six layers being groups of 47 modules by subject and Layer 0 being the roadmap's own.

**Research link:** OpenAI (2026), formal library, Geo/Relative.lean proves the conditional obstruction that Production.lean applies with the sampling theorem; OAI26TSF Theorem 12.9 is its manuscript counterpart in the programme toward finiteness of Tate–Shafarevich groups. Rests on the two sources as read here and on the README's downstream chain.

**Scope:** in scope by a maintainers' decision — decision 1, "Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments", meets the tests of published mathematics, personal mathematics and importance for the veto, the block and the lengths of seats, carried by openai/math (Geo/Relative, Assemble, Attic; OpenAI 2026, unrefereed, read at commit 25d68c0). The field is mathematics. 0.23, 0.24 and 4.13(d) generalise the development's instances with routes written here.

**For the human reviewers:** this review raises 4 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** The package is accepted: no statement, Check or route sentence was found false, every filed section is carried with its status and its citations, and the Lean file elaborates with no message and correctly declares nothing, no headline being statable at the pins. The fifteen sampled targets, the two general sections 0.23 and 0.24 and the headline 6.21 were compared with the formal library's declarations and recomputed; all supplier sections cited exist where they are cited. There is one small correction and there are two format notes, none blocking.

Source independence: 9 passages compared with 2 sources (6.22 against OAI26TSF Theorem 12.9, §12.1.1 and the paragraphs on pp. 345–347; the comparison lines of 4.13 and 5.18; 5.18, 6.19, 6.20 and 6.21 against the docstrings of OAI26lib Geo/Sync, Halt, Clock, Realize and Goal), none shared beyond the theorem's own terms; the longest shared run is 7 words, in the index-set clause of 6.22 (N02); largest share OAI26lib, on all 23 Locators lines, against 3 sections that cite OAI26TSF, so 23 of 26; contents compared with OAI26TSF §§12.1–12.4 and with the module list of OAI26lib (which has no table of contents): independent, the six layers being groups of 47 modules by subject and Layer 0 being the roadmap's own.

Research link: OpenAI (2026), formal library, Geo/Relative.lean proves the conditional obstruction that Production.lean applies with the sampling theorem; OAI26TSF Theorem 12.9 is its manuscript counterpart in the programme toward finiteness of Tate–Shafarevich groups. Rests on the two sources as read here and on the README's downstream chain.

Scope: in scope by a maintainers' decision — decision 1, "Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments", meets the tests of published mathematics, personal mathematics and importance for the veto, the block and the lengths of seats, carried by openai/math (Geo/Relative, Assemble, Attic; OpenAI 2026, unrefereed, read at commit 25d68c0). The field is mathematics. 0.23, 0.24 and 4.13(d) generalise the development's instances with routes written here.

## C01 — The routes of 5.18(c) and 5.18(e) average and select over the pairs (a, b) ∈ [N_c]² without saying that this index type is testable and nonempty

Clause (d) of 5.18 is stated for a testable nonempty J, and (e) applies it "on J = [N_c]² and I = Steps" (line 669); the average of (c) over [N_c]² (line 667) needs the same. An implementer has to find the reason. It is one line: N_c is moderate at G (SamplingFromExpandingNets §1.1), so N_c² is, the type of pairs is small (HyperfiniteLengthCategoriesPartII §4.12(a)) and a small type is testable (§2.7(d) there, which the Needs line already lists); it is nonempty as N_c ≥ 1. The formal library has exactly this step: OAI26lib Geo/Sync.lean, in `mean_loss` and in `synthesize`, obtains testability of the meter's time type from smallness before averaging. Adding the sentence "[N_c]² is small, hence testable, and nonempty" to the route of (c) is enough.

## N01 — The sections of the six suppliers that have no content pull request are cited without a section sign on the Needs lines

The Conventions (line 32) declare the form `ObstructionToMixing 2.12`, one fully named id per item. I checked what it does today: with the six names placed in a trial copy of the merge order after this roadmap, the dependency check moves this roadmap after the last of them, so the roadmap-level edges are read; the section check reports no cycle, so ids such as `HyperfiniteLengthCategoriesPartII 4.13` are not taken for this roadmap's own 4.13. The earlier rounds left this as a note and it stays one. When each supplier has a pull request, the port writes its ids with the sign (`ObstructionToMixing §2.12`, `HyperfiniteLengthCategoriesPartII §§4.12 and 4.13`), since this roadmap has sections 1.1–1.5, 3.8–3.10, 4.11–4.13 and 5.14–5.18 whose numbers coincide with supplier ids it cites.

## N02 — One clause of the paraphrase in 6.22 runs close to the manuscript

"the internally finite sets of log size at most d^(0.00002 + o(1)), together with the empty set" (line 795) shares its two halves with OAI26TSF line 16335 (7 and 5 consecutive words around the formula). The content is a definition and can hardly vary, so this is wording only; "internally finite sets whose logarithmic size is bounded by d^(0.00002 + o(1)), and the empty set" would remove the overlap.

## Verified sound

**Fidelity to the previous stage.** The package README differs from the accepted design in nine places only (the Conventions bullet on the medium, the route of 0.23(c), the comparison line of 0.23, the smallness citation in 0.24, two Checks, the opening sentence of the route of 4.13(d), the calibration clauses of 6.22, one Scope sentence and four contract lines). Each was read and recomputed below.

**Adversarial table** (sampled targets, headlines, and the passages the package changed).

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 0.23(a)–(c) | e = id, 0; on ℚ²: e(a, b) = (a, 0), f(a, b) = (a, a), g(a, b) = (0, a + b) | id: range ⊤, ker ⊥; 0: range ⊥, ker ⊤. e∘f = e, f∘e = f, range e ⊓ range f = 0 but range(e∘f) = ℚ(1, 0). e∘g = 0, g∘e(a, b) = (0, a), (e + g)²(1, 0) = (1, 2) ≠ (1, 1) = (e + g)(1, 0). Route (c): x = e(x) + f(x) with f∘e = 0 gives e(x) = (e + f)(e(x)) | true; both hypotheses needed | none |
| 0.24 (headline) | A = [2], μ(s) = [0 ∈ s]; A = ∅; \|A\|ₕ not moderate; advance, both cases; the progression | μ({1}) = 0 against res(1/2)·1. Empty: 0 = 0. res(1/\|A\|ₕ) = 0. Case \|s\| ≤ \|A∖t\|: δ(u) = δ(t) + δ(s); else δ(s) = δ(u) + δ(v), δ(v) = δ(A) − δ(t) = −δ(t). F(i) = (i + 1)c; res(n) ≥ 4b/\|c\| + 1 gives res(n)\|c\| ≥ 4b + \|c\| > 4b ≥ \|F(n) − F(0)\| | true; the advance is internal (it reads cardinalities only), so the sequence exists | none |
| 1.1 | half = 1, 2, 3 | half = 1: twist_a(0) = (−1)^a. half = 2: carry_(−1)(0) = −1, twist_0(1) = 1 = (−1)(−1); truncation gives 1·(−1). half = 3: turn(1, 2, 0) = −1, turn(2, 2, 1) = twist_2(2) = (−1)^⌊4/3⌋ = −1 = twist_1(0)·turn(1, 2, 0) | true; Reel.lean has carry as integer floor division | none |
| 1.3(a), (b) | half = 1; half = 2, a = 1 | rotor_a = (−1)^a·identity; pre(G, rotor_a)(z, x) = G(z, roll_a x)·twist_a(ph x), post gives twist_a(ph i) at i = roll_(−a)(z); the entry at (z, x.set(0)) is twist_1(0) = 1 = turn(1, 0, 1), the target-phase variant −1 | true; Loop.lean `pre`, `post` | none |
| 1.5(b), strip | a = 1 + ε/s, c = M², w = 1/M | \|x − c\| ≤ w/2 + (a − 1)w/2 + (a − 1)c ≤ w/2 + 3/(2M³); (ε/s)M² ≤ M^(−10 + 1/1000 + 2) ≤ M^(−7); with a − 1 = s, x − c ≥ s·M² | true; Speed.lean `Resident.strip` has the bound width/2 + 1/M² | none |
| 2.6 | normY sign; farm weight; tile(j) | (hop − d + a + d − level_t)/total = (a − level_s)/total; wrong sign gives (a + 2d − level_s − 2hop)/total. ν^d·freq·(total/ν)^d/level^(d+8) = freq·total^d/level^(d+8). assign takes (pass, RID index), as README writes | true; Farm.lean `farm_card`, `farm_weight` for k < n | none |
| 2.7(a) | bare against the star on test seats | bare(z, x, y) = turn(0, ph x, ph z) = 1 exactly when step y = f, col(y) = digit x, row(y) = digit z, equal wipes and phases: the clauses of Passes; half = 2: turn(2, 0, 0) = −1, turn(4, 0, 0) = 1 | true; Strobe.lean `test_gate` | none |
| 3.8 (changed Check) | w = 0; w = 3, k = 7; i = 5, j = 0, read 6 | band(i·0, 0, k) and k < m·0 never hold, third clause 0 ≤ 0; ⌊7/3⌋ = 2, 6 ≤ 7, 1 < 3; key = 1 against 6 | true | none |
| 3.9 | C = 2, R = 3, (c, r) = (3, 6); cols = 1 | ⌊6/3⌋ = 2, ⌊3/2⌋ = 1, remainders 1 and 0: solo(f, λ(2, 1))(y, 1, 0); transposed λ(1, 2). good = C | true; Mural.lean `amp_shift` has rows first | none |
| 3.10(a) | x ∈ src, z ∈ dst′; x ∈ src, z ∉ dst′; x ∉ src, z ∈ dst′ | both sides g(π′⁻¹z, x); left side g(z, πx) ≠ 0 would put z in dst′; right side g(π′⁻¹z, x) ≠ 0 would put x in src; pack·(I − good) ≤ I with pack = n^130 | true; Parallel.lean `Switch.natural` | none |
| 4.13(c)–(d) (headline) | m = all, m = ∅; dim V = 2; walk both ways | res(1/2)·dim V = dim V/2; 0; μ(b) = res(\|b\|/\|shares\|)·dim V/2 = dim V·res(#b/(2·#shares)); edges of the walk send Seat(m) to hub slots over m and back, so the two views have equal dimension | true; Attic.lean proves dim V = 1 (`hub_all` = 1/2, `bounded` ≤ 1) | none |
| 5.15(c), (d) | tolerance direction | s_p² ≤ 1/M_c puts the s_p²-ball inside the 1/M_c-ball; rig clauses (lock), (plus), (phase), (momentum) of SamplingFromExpandingNets §1.4(a) matched one by one | true; Loupe.lean `momentum` has 1/M | none |
| 5.18(a), (c), (e) | exponents | 64 − 99 = −35, 33 − 62 = −29, b² = res(Abar)^66 ≥ res(Abar)^64; 3·gap(29) ≤ gap(25) as res(Abar)^4 ≥ 3; average ≤ gap(25) + ε with ε ≺_d 1, and gap(24) − gap(25) ≥ gap(25); res(Abar)^3·gap(24) = gap(21) | true; Select.lean `one`, Sync.lean `synthesize` | C01 |
| 6.19 (block) | toll; (a); pack | −2500 − 200 = −2700 ≥ −9500, −15000; (log 2)³/2 = 0.1665, 0.1665·N^(−1540) ≥ N^(−2500); read_i∘toss(i, 0) = proj(tail), store ⊓ ker proj(tail) = view(scene ∧ ¬tail) ≤ head | true; Assemble.lean `buildCube` gives the pack without the fog hypothesis, as README (d) | none |
| 6.20 | constants | 128·2^(x−20) = 2^(x−13); 611·2^20 = 640679936 ≥ 640000000 > 639631360; 11/2^20 = 1.05·10^(−5) < 5.7·10^(−4); exp(−2N0^40) ≤ 1/(2·exp N0) | true; Clock.lean `spare`, Realize.lean stage fields | none |
| 6.21 (headline) | V = 0; dim V = 2; Port unfolded | dim 0 ≠ 1; \|2·prize − prize\| = prize > 0.1665·prize·N^(−38); the unfolding of Port equals SamplingFromExpandingNets §1.6(c) at q = n | true; Goal.lean `Veto`, `Can`, `Goal`; Relative.lean `relative` | none |
| 6.22 | paraphrase against Theorem 12.9 | e_13, e_19, e_28, [99, 101], e_21, H0 = ⌈d^0.000001⌉, H0/(log d)^10, C = 100 all as printed; T = ⌈e_8⌉ on p. 341; d^110 on p. 346 | comparison supported | N02 |
| Conventions, the medium | routes of Layers 1–3 | they cite ObstructionToMixing §§5.26(b)–(d), 5.27(a)–(c) only; (e) and (d) there extend them to every medium | consistent | none |

**Sources (the seeded sample).** For every sampled section the declarations named on its Locators line exist in the cached file (a script over all 23 Locators lines found every identifier; the only misses are prose words and the three structure fields of Console). Statements were compared at these declarations: 0.24 with Attic.lean (`bounded_arith`, `deficit`, `adds`, `twin`, `advance`, `deficit_zero`); 1.1 Reel.lean (all 24 names); 1.3 Rotor.lean, Loop.lean; 1.5 Speed.lean (`Path.speed`), Solo.lean (`solo_edge`, `solo_missing`); 2.6 Beam.lean, Farm.lean, Parade.lean (`valid`); 2.7 Strobe.lean; 3.9 Mural.lean; 3.10 Parallel.lean, Trail.lean; 4.13 Cars.lean, Attic.lean (`size`); 5.15 Aperture.lean, Loupe.lean; 5.18 Select.lean, Rainbow.lean, Sync.lean; 6.19 Avatar.lean, Haze.lean, Halt.lean, Pocket.lean, Assemble.lean; 6.20 Base.lean, Clock.lean, Env.lean, Realize.lean, Relative.lean; 6.21 Goal.lean, Relative.lean. In OAI26TSF: §8.1 on p. 167 (line 8253), Theorem 11.23 p. 315, Theorem 11.24 p. 316, §12.1.1 p. 328, Theorem 12.3 p. 329, Theorem 12.9 pp. 338–339, Lemma 12.12 p. 340, §12.4.2 from p. 341, the three named paragraphs on pp. 345, 346 and 347; the page numbers are the running heads. No locator was flagged as unverified by the author.

**Library names at the pin** (elaborated together in one test file): `Int.ediv_emod_unique''` (Mathlib/Data/Int/Lemmas.lean), `Int.negOnePow` and `Int.negOnePow_add` (Mathlib/Algebra/Ring/NegOnePow.lean), `Finset.exists_subset_card_eq`, `Fintype.equivOfCardEq` (Mathlib/Data/Fintype/EquivFin.lean), `LinearMap.IsIdempotentElem.isCompl` (IsIdempotentElem f → IsCompl f.range f.ker), `Nat.div_add_mod`, `Nat.div_lt_iff_lt_mul`, `Nat.div_mul_le_self`, `Option.bind`, `Option.map`. The pinned Tau Ceti has no hyperfinite, internal-type or length-category carrier (a search of its tree by object finds only forcing and unrelated files).

**Lean file.** Elaboration from the content checkout printed nothing: no error and no `sorry` warning. The file declares nothing, so the one-tactic probe and the signature comparison have no subject. Headlines listed from the README: the veto 6.21, the block 6.19(f), the lengths of seats 4.13(c)–(d), proportionality 0.24; each is named in the module docstring as not statable with the carriers it lacks, and that is right at the pins. No `set_option`, no sorried data, one Mathlib import.

**Duplication audit.** Searched by object on main and at the open heads: idempotent endomorphisms of an object at a scale, proportionality of additive invariant functions to internal size, negacyclic phase shifts: no other owner (the hits for "idempotent endomorphism" are finite free modules and other settings). 0.23 is distinct from ObstructionToMixing §5.23 and 0.24 from ObstructionToMixingPartII §4.18, which states only the finite Advance and exchange that 4.13(d) transfers. No id this README cites is dropped by an open pull request and no open pull request changes this roadmap.

Overlap check: read SamplingFromExpandingNets, SamplingFromExpandingNetsPartII, GlobalAndLocalRegisters, RestrictionSpacesOfStationsPartVI, SimultaneousArithmeticRealizationPartIII; nothing shared (clocks, rigs, lasers, menus, ports, sampling and synchrony are SamplingFromExpandingNets', the sampling theorem its Part II's, both cited; SamplingFromExpandingNets lists this roadmap as consumer of its §§1.1, 1.3–1.7 and 4.21, as cited here).

**Supplier order.** Dependency check:

```text
depcheck: 148 roadmaps, 779 edges, 0 problem(s)
```

Section check:

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ActivationOfProjectedProductsPartII (pull request 8982 at 63c359e); SamplingFromExpandingNets (pull request 9158 at 095dbb5); SamplingFromExpandingNetsPartII (pull request 9109 at e04776a)
sections: 0 finding(s) (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

No UPWARD or CYCLE line. All 23 Needs lines were read; the two planned statements are written as sections 0.23 and 0.24 of this roadmap, each saying where it belongs (their owners by subject are board designs, to which no addition can be made), and `additions.json` records both; the text has no gap. Supplier citations, one row per section and cited section. In the column "found": D = accepted design on the board, S = design submitted on the board (three open submissions with identical headings 1.1, 1.2, 1.6; read at the most recent), P = open pull request of the content repository.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 0.23 | HyperfiniteLengthCategoriesPartIII 3.9 | yes (D) | yes | (b), (c) |
| 0.23 | HyperfiniteLengthCategoriesPartIII 3.12 | yes (D) | yes | (a)–(c) |
| 0.23 | HyperfiniteLengthCategoriesPartIII 3.13 | yes (D) | yes | (a), (c) |
| 0.24 | HyperfiniteLengthCategories 3.6 | yes (D) | yes | internal maps, finiteness, idx |
| 0.24 | HyperfiniteLengthCategories 3.7 | yes (D) | heading only | read by the design rounds |
| 0.24 | HyperfiniteLengthCategories 4.9 | yes (D) | yes | legal elements |
| 0.24 | HyperfiniteLengthCategories 4.10 | yes (D) | yes | legality on internal types |
| 0.24 | HyperfiniteLengthCategories 4.11 | yes (D) | heading only | read by the design rounds |
| 0.24 | HyperfiniteLengthCategoriesPartII 1.2 | yes (D) | yes | (d) moderate, tiny, closure |
| 0.24 | HyperfiniteLengthCategoriesPartII 2.6 | yes (D) | yes | (b) res |
| 0.24 | HyperfiniteLengthCategoriesPartII 2.7 | yes (D) | yes | (b)–(d); small ⇒ testable |
| 0.24 | HyperfiniteLengthCategoriesPartII 4.12 | yes (D) | yes | (a), (b) |
| 0.24 | HyperfiniteLengthCategoriesPartII 4.13 | yes (D) | yes | (e) |
| 0.24 | HyperfiniteLengthCategoriesPartII 5.14 | yes (D) | yes | (b), (c), (e), (f) |
| 1.2 | ObstructionToMixing 5.24 | yes (D) | yes | steps, ids, slides, #steps ≤ A³ |
| 1.2 | ObstructionToMixing 5.26 | yes (D) | yes | media, cylinders, (a), (c), (e) |
| 1.2 | ObstructionToMixing 5.27 | yes (D) | yes | mix, Link, diamonds, pass, (d) |
| 1.2 | ObstructionToMixingPartII 2.8 | yes (D) | yes | nodes with phase, width = total/ν |
| 1.2 | ObstructionToMixingPartII 2.9 | yes (D) | yes | (b) Apart boxes, box cover |
| 1.2 | ObstructionToMixingPartII 2.10 | yes (D) | yes | (a) hop, η; (c) Fits |
| 1.2 | SimultaneousArithmeticRealization 1.2 | yes (S) | yes | (a)–(e) |
| 1.3 | ObstructionToMixingPartII 2.8 | yes (D) | yes | nodes with phase, width = total/ν |
| 1.3 | ObstructionToMixingPartII 2.9 | yes (D) | yes | (b) Apart boxes, box cover |
| 1.3 | ObstructionToMixingPartII 2.10 | yes (D) | yes | (a) hop, η; (c) Fits |
| 1.3 | ObstructionToMixingPartII 3.13 | yes (D) | yes | masks, share counts |
| 1.3 | ObstructionToMixingPartII 3.14 | yes (D) | yes | Seat, padded parades ready, star on seats |
| 1.3 | ObstructionToMixingPartII 4.20 | yes (D) | yes | clips, (a)–(c) |
| 1.3 | SimultaneousArithmeticRealization 1.2 | yes (S) | yes | (a)–(e) |
| 1.4 | ObstructionToMixing 5.26 | yes (D) | yes | media, cylinders, (a), (c), (e) |
| 1.4 | ObstructionToMixing 5.27 | yes (D) | yes | mix, Link, diamonds, pass, (d) |
| 1.4 | ObstructionToMixingPartII 2.8 | yes (D) | yes | nodes with phase, width = total/ν |
| 1.4 | ObstructionToMixingPartII 2.9 | yes (D) | yes | (b) Apart boxes, box cover |
| 1.4 | ObstructionToMixingPartII 2.10 | yes (D) | yes | (a) hop, η; (c) Fits |
| 1.4 | SimultaneousArithmeticRealization 1.1 | yes (S) | yes | (a) validity, (c) good cells, payload, (e) Fits |
| 1.4 | SimultaneousArithmeticRealization 1.2 | yes (S) | yes | (a)–(e) |
| 1.4 | SimultaneousArithmeticRealization 1.6 | yes (S) | yes | (a), (f) pins |
| 1.5 | ObstructionToMixing 4.21 | yes (D) | yes | precision, stamps, boosted ≤ 5, scan |
| 1.5 | ObstructionToMixing 5.27 | yes (D) | yes | mix, Link, diamonds, pass, (d) |
| 1.5 | ObstructionToMixingPartII 2.8 | yes (D) | yes | nodes with phase, width = total/ν |
| 1.5 | ObstructionToMixingPartII 2.10 | yes (D) | yes | (a) hop, η; (c) Fits |
| 1.5 | ObstructionToMixingPartII 4.17 | yes (D) | yes | op, rev, diag, restrict |
| 1.5 | ObstructionToMixingPartII 4.20 | yes (D) | yes | clips, (a)–(c) |
| 1.5 | SimultaneousArithmeticRealization 1.1 | yes (S) | yes | (a) validity, (c) good cells, payload, (e) Fits |
| 1.5 | SimultaneousArithmeticRealization 1.2 | yes (S) | yes | (a)–(e) |
| 1.5 | SimultaneousArithmeticRealization 1.6 | yes (S) | yes | (a), (f) pins |
| 2.6 | ObstructionToMixing 3.15 | yes (D) | yes | rows, pack, β, cols, R, C, good and their inequalities |
| 2.6 | ObstructionToMixing 3.17 | yes (D) | yes | assign, tails count |
| 2.6 | ObstructionToMixing 3.18 | yes (D) | yes | designs, cx, cz, keepZ |
| 2.6 | ObstructionToMixing 4.19 | yes (D) | yes | retention |
| 2.6 | ObstructionToMixing 4.22 | yes (D) | yes | scores, selection |
| 2.6 | ObstructionToMixing 5.26 | yes (D) | yes | media, cylinders, (a), (c), (e) |
| 2.6 | ObstructionToMixing 5.27 | yes (D) | yes | mix, Link, diamonds, pass, (d) |
| 2.6 | ObstructionToMixingPartII 1.3 | yes (D) | yes | pieces, panels, (cols), (rows) |
| 2.6 | ObstructionToMixingPartII 1.4 | yes (D) | yes | weights |
| 2.6 | ObstructionToMixingPartII 2.8 | yes (D) | yes | nodes with phase, width = total/ν |
| 2.6 | ObstructionToMixingPartII 2.9 | yes (D) | yes | (b) Apart boxes, box cover |
| 2.6 | ObstructionToMixingPartII 2.10 | yes (D) | yes | (a) hop, η; (c) Fits |
| 2.6 | ObstructionToMixingPartII 4.20 | yes (D) | yes | clips, (a)–(c) |
| 2.6 | ActivationOfProjectedProductsPartII 4.14 | yes (P) | yes | (a), (c); (e) by its use in ObstructionToMixingPartII §2.9 |
| 2.7 | ObstructionToMixing 3.18 | yes (D) | yes | designs, cx, cz, keepZ |
| 2.7 | ObstructionToMixing 4.20 | yes (D) | yes | regular suites, Covered |
| 2.7 | ObstructionToMixing 4.21 | yes (D) | yes | precision, stamps, boosted ≤ 5, scan |
| 2.7 | ObstructionToMixingPartII 1.3 | yes (D) | yes | pieces, panels, (cols), (rows) |
| 2.7 | ObstructionToMixingPartII 3.14 | yes (D) | yes | Seat, padded parades ready, star on seats |
| 2.7 | ObstructionToMixingPartII 4.17 | yes (D) | yes | op, rev, diag, restrict |
| 2.7 | ObstructionToMixingPartII 4.20 | yes (D) | yes | clips, (a)–(c) |
| 2.7 | ObstructionToMixingPartII 4.21 | yes (D) | yes | (c) balance, (d) suite |
| 2.7 | SimultaneousArithmeticRealization 1.2 | yes (S) | yes | (a)–(e) |
| 3.8 | ObstructionToMixingPartII 2.8 | yes (D) | yes | nodes with phase, width = total/ν |
| 3.8 | ObstructionToMixingPartII 2.9 | yes (D) | yes | (b) Apart boxes, box cover |
| 3.8 | ObstructionToMixingPartII 4.17 | yes (D) | yes | op, rev, diag, restrict |
| 3.9 | ObstructionToMixing 3.15 | yes (D) | yes | rows, pack, β, cols, R, C, good and their inequalities |
| 3.9 | ObstructionToMixing 5.26 | yes (D) | yes | media, cylinders, (a), (c), (e) |
| 3.9 | ObstructionToMixingPartII 4.16 | yes (D) | yes | stake, coin bounds, stake(all) = 1/2 |
| 3.9 | ObstructionToMixingPartII 4.17 | yes (D) | yes | op, rev, diag, restrict |
| 3.9 | ObstructionToMixingPartII 4.20 | yes (D) | yes | clips, (a)–(c) |
| 3.10 | ObstructionToMixing 2.8 | yes (D) | yes | pushes commute and keep other hues pending |
| 3.10 | ObstructionToMixing 3.15 | yes (D) | yes | rows, pack, β, cols, R, C, good and their inequalities |
| 3.10 | ObstructionToMixing 5.24 | yes (D) | yes | steps, ids, slides, #steps ≤ A³ |
| 3.10 | ObstructionToMixing 5.26 | yes (D) | yes | media, cylinders, (a), (c), (e) |
| 3.10 | ObstructionToMixingPartII 4.17 | yes (D) | yes | op, rev, diag, restrict |
| 3.10 | ObstructionToMixingPartII 4.20 | yes (D) | yes | clips, (a)–(c) |
| 4.11 | ObstructionToMixingPartII 2.10 | yes (D) | yes | (a) hop, η; (c) Fits |
| 4.11 | SimultaneousArithmeticRealization 1.2 | yes (S) | yes | (a)–(e) |
| 4.11 | HyperfiniteLengthCategories 2.5 | yes (D) | yes | transfer, quotation |
| 4.11 | HyperfiniteLengthCategoriesPartIII 3.12 | yes (D) | yes | (a)–(c) |
| 4.11 | HyperfiniteLengthCategoriesPartIII 3.13 | yes (D) | yes | (a), (c) |
| 4.12 | ObstructionToMixingPartII 4.17 | yes (D) | yes | op, rev, diag, restrict |
| 4.12 | SimultaneousArithmeticRealization 1.2 | yes (S) | yes | (a)–(e) |
| 4.12 | HyperfiniteLengthCategoriesPartIII 3.9 | yes (D) | yes | (b), (c) |
| 4.12 | HyperfiniteLengthCategoriesPartIII 3.12 | yes (D) | yes | (a)–(c) |
| 4.13 | ObstructionToMixingPartII 3.13 | yes (D) | yes | masks, share counts |
| 4.13 | ObstructionToMixingPartII 3.14 | yes (D) | yes | Seat, padded parades ready, star on seats |
| 4.13 | ObstructionToMixingPartII 3.15 | yes (D) | yes | walk ready, hub–stage edges |
| 4.13 | ObstructionToMixingPartII 4.16 | yes (D) | yes | stake, coin bounds, stake(all) = 1/2 |
| 4.13 | ObstructionToMixingPartII 4.17 | yes (D) | yes | op, rev, diag, restrict |
| 4.13 | ObstructionToMixingPartII 4.18 | yes (D) | yes | roof, load, density, Adds, Advance, exchange |
| 4.13 | HyperfiniteLengthCategories 2.5 | yes (D) | yes | transfer, quotation |
| 4.13 | HyperfiniteLengthCategoriesPartII 2.6 | yes (D) | yes | (b) res |
| 4.13 | HyperfiniteLengthCategoriesPartIII 3.9 | yes (D) | yes | (b), (c) |
| 4.13 | HyperfiniteLengthCategoriesPartIII 3.12 | yes (D) | yes | (a)–(c) |
| 4.13 | HyperfiniteLengthCategoriesPartIII 3.13 | yes (D) | yes | (a), (c) |
| 5.14 | ObstructionToMixing 1.1 | yes (D) | yes | stages, constants, envelope |
| 5.14 | ObstructionToMixing 3.14 | yes (D) | yes | tests = A^400 |
| 5.14 | ObstructionToMixing 3.15 | yes (D) | yes | rows, pack, β, cols, R, C, good and their inequalities |
| 5.14 | ObstructionToMixing 4.21 | yes (D) | yes | precision, stamps, boosted ≤ 5, scan |
| 5.14 | ObstructionToMixing 5.24 | yes (D) | yes | steps, ids, slides, #steps ≤ A³ |
| 5.14 | HyperfiniteLengthCategories 2.5 | yes (D) | yes | transfer, quotation |
| 5.14 | HyperfiniteLengthCategoriesPartII 1.2 | yes (D) | yes | (d) moderate, tiny, closure |
| 5.14 | HyperfiniteLengthCategoriesPartII 2.7 | yes (D) | yes | (b)–(d); small ⇒ testable |
| 5.14 | SamplingFromExpandingNets 1.1 | yes (P) | yes | clock, fast, (a) |
| 5.15 | HyperfiniteLengthCategoriesPartIII 3.12 | yes (D) | yes | (a)–(c) |
| 5.15 | HyperfiniteLengthCategoriesPartIII 3.14 | yes (D) | yes | (a) |
| 5.15 | SamplingFromExpandingNets 1.3 | yes (P) | yes | beat, screen, reader |
| 5.15 | SamplingFromExpandingNets 1.4 | yes (P) | yes | rig, laser |
| 5.16 | ObstructionToMixing 3.15 | yes (D) | yes | rows, pack, β, cols, R, C, good and their inequalities |
| 5.16 | ObstructionToMixing 4.21 | yes (D) | yes | precision, stamps, boosted ≤ 5, scan |
| 5.16 | ObstructionToMixingPartII 3.13 | yes (D) | yes | masks, share counts |
| 5.16 | ObstructionToMixingPartII 4.20 | yes (D) | yes | clips, (a)–(c) |
| 5.16 | ObstructionToMixingPartII 4.21 | yes (D) | yes | (c) balance, (d) suite |
| 5.16 | HyperfiniteLengthCategories 2.5 | yes (D) | yes | transfer, quotation |
| 5.16 | HyperfiniteLengthCategoriesPartII 2.6 | yes (D) | yes | (b) res |
| 5.16 | SamplingFromExpandingNets 1.3 | yes (P) | yes | beat, screen, reader |
| 5.16 | SamplingFromExpandingNets 1.4 | yes (P) | yes | rig, laser |
| 5.17 | HyperfiniteLengthCategoriesPartIII 3.9 | yes (D) | yes | (b), (c) |
| 5.17 | HyperfiniteLengthCategoriesPartIII 3.14 | yes (D) | yes | (a) |
| 5.17 | HyperfiniteLengthCategoriesPartIII 4.15 | yes (D) | heading only | read by the design rounds |
| 5.17 | HyperfiniteLengthCategoriesPartIII 4.16 | yes (D) | yes | sums of maps |
| 5.17 | HyperfiniteLengthCategoriesPartIII 4.17 | yes (D) | heading only | read by the design rounds |
| 5.17 | SamplingFromExpandingNets 1.5 | yes (P) | yes | choir, run_k, solving |
| 5.18 | HyperfiniteLengthCategories 3.8 | yes (D) | yes | (b) testable |
| 5.18 | HyperfiniteLengthCategories 4.10 | yes (D) | yes | legality on internal types |
| 5.18 | HyperfiniteLengthCategoriesPartII 1.1 | yes (D) | heading only | read by the design rounds |
| 5.18 | HyperfiniteLengthCategoriesPartII 2.7 | yes (D) | yes | (b)–(d); small ⇒ testable |
| 5.18 | HyperfiniteLengthCategoriesPartII 3.8 | yes (D) | yes | (e), (f) |
| 5.18 | HyperfiniteLengthCategoriesPartII 4.12 | yes (D) | yes | (a), (b) |
| 5.18 | HyperfiniteLengthCategoriesPartIII 3.12 | yes (D) | yes | (a)–(c) |
| 5.18 | HyperfiniteLengthCategoriesPartIII 5.18 | yes (D) | yes | partial sums |
| 5.18 | SamplingFromExpandingNets 1.5 | yes (P) | yes | choir, run_k, solving |
| 5.18 | SamplingFromExpandingNets 1.6 | yes (P) | yes | Port |
| 5.18 | SamplingFromExpandingNets 1.7 | yes (P) | yes | Sampling, echo, Synchrony |
| 5.18 | SamplingFromExpandingNets 4.21 | yes (P) | yes | synchrony theorem |
| 6.19 | ObstructionToMixing 1.6 | yes (D) | yes | signal, count |
| 6.19 | ObstructionToMixing 2.8 | yes (D) | yes | pushes commute and keep other hues pending |
| 6.19 | ObstructionToMixing 2.9 | yes (D) | yes | skeleton, pack, cube clauses |
| 6.19 | ObstructionToMixing 2.12 | yes (D) | yes | (c) no cube |
| 6.19 | ObstructionToMixing 5.24 | yes (D) | yes | steps, ids, slides, #steps ≤ A³ |
| 6.19 | ObstructionToMixing 5.27 | yes (D) | yes | mix, Link, diamonds, pass, (d) |
| 6.19 | ObstructionToMixingPartII 4.16 | yes (D) | yes | stake, coin bounds, stake(all) = 1/2 |
| 6.19 | ObstructionToMixingPartII 4.19 | yes (D) | yes | three estimates |
| 6.19 | ObstructionToMixingPartII 4.20 | yes (D) | yes | clips, (a)–(c) |
| 6.19 | HyperfiniteLengthCategories 2.5 | yes (D) | yes | transfer, quotation |
| 6.19 | HyperfiniteLengthCategoriesPartII 1.2 | yes (D) | yes | (d) moderate, tiny, closure |
| 6.19 | HyperfiniteLengthCategoriesPartII 2.6 | yes (D) | yes | (b) res |
| 6.19 | HyperfiniteLengthCategoriesPartIII 3.12 | yes (D) | yes | (a)–(c) |
| 6.19 | SamplingFromExpandingNets 1.6 | yes (P) | yes | Port |
| 6.19 | SamplingFromExpandingNets 1.7 | yes (P) | yes | Sampling, echo, Synchrony |
| 6.20 | ObstructionToMixing 1.1 | yes (D) | yes | stages, constants, envelope |
| 6.20 | HyperfiniteLengthCategories 2.5 | yes (D) | yes | transfer, quotation |
| 6.20 | HyperfiniteLengthCategories 3.6 | yes (D) | yes | internal maps, finiteness, idx |
| 6.20 | HyperfiniteLengthCategories 3.7 | yes (D) | heading only | read by the design rounds |
| 6.20 | HyperfiniteLengthCategoriesPartII 1.1 | yes (D) | heading only | read by the design rounds |
| 6.20 | HyperfiniteLengthCategoriesPartII 1.2 | yes (D) | yes | (d) moderate, tiny, closure |
| 6.20 | HyperfiniteLengthCategoriesPartII 5.14 | yes (D) | yes | (b), (c), (e), (f) |
| 6.20 | SamplingFromExpandingNets 1.1 | yes (P) | yes | clock, fast, (a) |
| 6.21 | ObstructionToMixingPartII 1.1 | yes (D) | yes | action laws |
| 6.21 | ObstructionToMixingPartII 2.10 | yes (D) | yes | (a) hop, η; (c) Fits |
| 6.21 | SimultaneousArithmeticRealization 1.1 | yes (S) | yes | (a) validity, (c) good cells, payload, (e) Fits |
| 6.21 | SimultaneousArithmeticRealization 1.2 | yes (S) | yes | (a)–(e) |
| 6.21 | ActivationOfProjectedProductsPartII 4.14 | yes (P) | yes | (a), (c); (e) by its use in ObstructionToMixingPartII §2.9 |
| 6.21 | HyperfiniteLengthCategories 2.4 | yes (D) | yes | internal types |
| 6.21 | HyperfiniteLengthCategories 2.5 | yes (D) | yes | transfer, quotation |
| 6.21 | HyperfiniteLengthCategoriesPartII 1.2 | yes (D) | yes | (d) moderate, tiny, closure |
| 6.21 | HyperfiniteLengthCategoriesPartII 5.14 | yes (D) | yes | (b), (c), (e), (f) |
| 6.21 | HyperfiniteLengthCategoriesPartIII 1.2 | yes (D) | yes | (c) signature |
| 6.21 | HyperfiniteLengthCategoriesPartIII 2.4 | yes (D) | yes | definition |
| 6.21 | HyperfiniteLengthCategoriesPartIII 3.9 | yes (D) | yes | (b), (c) |
| 6.21 | SamplingFromExpandingNets 1.1 | yes (P) | yes | clock, fast, (a) |
| 6.21 | SamplingFromExpandingNets 1.6 | yes (P) | yes | Port |
| 6.21 | SamplingFromExpandingNets 1.7 | yes (P) | yes | Sampling, echo, Synchrony |
| 6.21 | SamplingFromExpandingNetsPartII 4.19 | yes (P) | yes | (b) |

Downstream use: the goal 6.21(d) with the veto 6.21(b) (from the filed scope and the consumers InterpolationAtRetainedPlacesPartV and VerticalFluxReductionPartII, whose filed texts cite §21(b) and §21(e)), 9 clauses: Large(L) → 6.20; env(L) → 6.20; an internal stock fitting env(L) → 6.20(d), ObstructionToMixingPartII §2.10(c); scale G ≥ EjS_2, signature, length category → HyperfiniteLengthCategoriesPartII §5.14(e), HyperfiniteLengthCategoriesPartIII §§1.2, 2.4; dim V = 1 and ker(id + id) = ⊥ → HyperfiniteLengthCategoriesPartIII §§3.9, 3.12; action of the stock → ObstructionToMixingPartII §1.1; Active(L, ρ) → 6.21(a), SimultaneousArithmeticRealization §1.2(e); Port(clock_G, V) → 6.20(b), SamplingFromExpandingNets §1.6(c); NeedsSampling → SamplingFromExpandingNetsPartII §4.19(b). Not in Lean: no carrier exists at the pins, as the docstring says, so no trial statement can be written.

Downstream use: the lengths of seats 4.13(d), 5 clauses: action with injective ready gates → 4.11(a), 6.21(a); internal node mask and Seat → ObstructionToMixingPartII §§3.13, 3.14; view → 4.12; stake → ObstructionToMixingPartII §4.16; res → HyperfiniteLengthCategoriesPartII §2.6.

**Completeness and form.** Every section has a Needs line, a status and a Locators line; every layer ends with Examples and Dependencies; the layers are named by their mathematics and the order is the one the dependency lines force where they force it (the README says which pairs are free). No machine path, pull-request number, date or LaTeX delimiter in the README or the Lean file. Backticked names are library names only. `metadata.toml` has `core = true` with topic math.NT, as its siblings; `sources.toml` records both cited works with the locators the README uses.

Filed text: 25 sections compared (the scope, the statuses, §§1–22 and the end goal of board issue 41708); departures: none. The statements, clause letters, constants and statuses (T2 for §4, §5(a)–(b) and §6, T1 elsewhere, all proved in the collection's Lean development) are as filed; filed citations are carried at the suppliers' layer-numbered ids; the manuscript is cited by printed page where the filed text gave lines of its LaTeX source, as the rules on locators require. Beyond the filed text, and true by the checks above: 0.23, 0.24, 4.13(d), the Conventions bullet on the medium, the Checks, the negacyclic reading of 1.1, the Mathlib comparison of 0.23.

## Not verifiable

- The numerical side conditions that the T2 routes of 1.4, 1.5(b) and 2.6(c) leave to the library (10/M² ≤ cut·bite, the width condition of the speed estimate, the tile load and the room) were read as statements in Glide, Speed and Parade and not recomputed.
- Of the library files named on Locators lines, Recipe, Glide, Overpass, Cross, Cast, Shine, Scenes, Band, Console, Window, Wiring, Lens, Harness, Codec, Kine's proofs and Production were checked for the named declarations only; their statements belong to sections outside the sample, except Parade (2.6), read at `valid` and `parade`.
- Supplier clauses marked "heading only" in the table were not reopened in this round.
- SimultaneousArithmeticRealization has no accepted design; its §§1.1, 1.2 and 1.6 were read in a submitted design that may still change.

Automatic checks set aside as false positives: the six citations listed as found nowhere (ObstructionToMixing §1.1, ObstructionToMixingPartII §2.8, SimultaneousArithmeticRealization §1.2, HyperfiniteLengthCategories §2.4, HyperfiniteLengthCategoriesPartII §2.6, HyperfiniteLengthCategoriesPartIII §2.4) name roadmaps that are designs on the board, not on main or in a content pull request; each resolves there, as the table shows.

## Source issues

- none

## For the human reviewers

- Supplier order: SimultaneousArithmeticRealization (cited for §§1.1, 1.2, 1.6) has no accepted design and is not in the merge order; three design submissions are open on the board (pull requests 45010, 45034, 45053) after two reviews asking for changes. This roadmap must follow it.
- The consumers named in the Summary (InterpolationAtRetainedPlacesPartV, VerticalFluxReductionPartII and PartIII, RestrictionToSynchronizedIntervalsPartVIII) exist on the board as filed targets only, with no design yet.
- Licence: `packages/ObstructionToMixingPartIII/sources.toml` records both sources as author-page copies under Apache-2.0, unrefereed; the repository's LICENSE file was not opened in this review.
- The general statements 0.23, 0.24 and 4.13(d) are written here; the formal library proves only their instances (Geo/Window.lean, Geo/Attic.lean), so they rest on this roadmap's own routes, which were recomputed above.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "707882f3feb45f9c5a377735612d4840b82804e5", "job": "REV-PKG-ObstructionToMixingPartIII", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x26"} -->
