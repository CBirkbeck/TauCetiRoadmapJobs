<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/47543#issuecomment-8114057472 -->
Red team round 1 pass a (claude) of 813790f

Verdict: accepted

**Source independence:** 19 passages compared with 3 sources (12 docstrings and definitions of OAI26lib against the README's definitions and section openings, 6 manuscript statements of OAI26TSF and 1 of OAI26BSD against the seven items of "What the manuscripts state"), none shared (longest common run four words, a standard phrase); largest share OAI26lib, 16 of 23 locators; contents compared with OAI26lib (its files Dense/Echo, Ribbon, Harp, Bench, Rig, Sleeve, Trim, Rebase/MM, Rebase/Peer, ScaleOracle): independent, the five layers each group one to three files and split files into sections (Layer 3 joins two files of one folder with one of another), and the order of the layers is the one the needs force (2.6 needs 1.3; 3.10 needs 1.2 and 3.9; 4.12 needs 2.6 and 3.10; 5.15 needs 2.4 and 4.11).

**Research link:** The headline targets (hearing, branch stability, the guard theorem with radix synchronization, the probe law) are steps of the machine-written formal proofs of the OpenAI Math Release collection (OpenAI, 2026) toward rank equals order of vanishing and finiteness of Tate–Shafarevich groups; rests on the README Summary, OAI26lib and OAI26TSF §§17–18. No refereed literature states them.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by … the OpenAI mathematics collection") meets the tests of published mathematics, personal mathematics and importance for OAI26lib (repository openai/math, commit 25d68c0, unrefereed; the four headlines read there) and its preprints OAI26TSF and OAI26BSD (2026, unrefereed). Field: mathematics. No cited author matches the pull request's author.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** Accepted; one small correction and two format notes, none blocking. Every line of `packages/RestrictionToSynchronizedIntervalsPartIV/README.md` and `Suggested.lean` was read; the 16 sections were recomputed against the ten library files their Locators name, against the thirteen supplier roadmaps at the texts available (six open heads, seven accepted designs on the board), and against the filed text. No statement, route step, Check or citation was found false.

Source independence: 19 passages compared with 3 sources (12 docstrings and definitions of OAI26lib against the README's definitions and section openings, 6 manuscript statements of OAI26TSF and 1 of OAI26BSD against the seven items of "What the manuscripts state"), none shared (longest common run four words, a standard phrase); largest share OAI26lib, 16 of 23 locators; contents compared with OAI26lib (its files Dense/Echo, Ribbon, Harp, Bench, Rig, Sleeve, Trim, Rebase/MM, Rebase/Peer, ScaleOracle): independent, the five layers each group one to three files and split files into sections (Layer 3 joins two files of one folder with one of another), and the order of the layers is the one the needs force (2.6 needs 1.3; 3.10 needs 1.2 and 3.9; 4.12 needs 2.6 and 3.10; 5.15 needs 2.4 and 4.11).

Research link: The headline targets (hearing, branch stability, the guard theorem with radix synchronization, the probe law) are steps of the machine-written formal proofs of the OpenAI Math Release collection (OpenAI, 2026) toward rank equals order of vanishing and finiteness of Tate–Shafarevich groups; rests on the README Summary, OAI26lib and OAI26TSF §§17–18. No refereed literature states them.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by … the OpenAI mathematics collection") meets the tests of published mathematics, personal mathematics and importance for OAI26lib (repository openai/math, commit 25d68c0, unrefereed; the four headlines read there) and its preprints OAI26TSF and OAI26BSD (2026, unrefereed). Field: mathematics. No cited author matches the pull request's author.

## C01 — The needs of 4.13 do not name the supplier section that defines the integer grid and strut, which its statement uses

Clauses (b) and (c) of 4.13 are stated with strut(M) for every integer grid matrix M and with the marquee's grid action (lines 451–453), and the list of supplier contracts gives these to RestrictionSpacesOfStationsPartIII §2.7 (line 656) while the needs of 4.13 (line 460) and its entry in the Dependencies of Layer 4 name only §2.10 of that roadmap. It is the one section of the contracts list that no needs line carries, so a reader who follows the needs of 4.13 does not reach the definition of strut except through RestrictionToSynchronizedIntervalsPartIII 5.16. No order of supply changes, since the roadmap is cited already. The smallest change: write "RestrictionSpacesOfStationsPartIII §§2.7 and 2.10" in the needs of 4.13 and in the Dependencies paragraph of Layer 4.

## N01 — The fixed slot of 3.9(b) is not named, although the fourth Check of 3.9 depends on which slot it is

3.9(b) says shape takes "a fixed slot" outside the case 0 < a < b ≤ 2a, t > 0 (line 341); the Check "Residue zero is excluded" (line 360) then uses that it is the slot with band (1, 2) and thickness 1. That is what the library takes (the default stamp, in a file of OAI26lib other than those the Locator of 3.9 names; read at the same commit), so the Check is right. Saying in (b) "the slot with band (1, 2) and thickness 1" would let the Check be read from the definition.

## N02 — The last consumer entry names no roadmap

"Through 2.4(a′) and (c′), every later use of binary labellings of a finite type with values in a ring" (line 593) points at no roadmap or section; the three entries above it do. It could be dropped or name a user.

## Verified sound

Counts: 0 Lean declarations (the file declares nothing; its docstring read whole), 16 sections with 51 lettered clauses read, 23 source locators verified (16 into OAI26lib by file and declaration name, 6 into OAI26TSF, 1 into OAI26BSD), 53 Checks recomputed, 156 supplier citations of needs lines checked (table below), 15 pinned library names opened.

Headline theorems (step 8): hearing at every width (1.3), branch stability (2.6), the guard theorem with radix synchronization (4.12, 4.13(c)), the probe law (4.14(d)). None is statable at the pins: each is stated on plates, slots, marquees and reaches in the internal universe, which neither pinned library has (the pinned Tau Ceti has `TauCeti.CategoryTheory.Abelian.HaradaSai` and nothing with scales); the module docstring names all four with what each lacks, and states nothing in their place. 2.4(a′) and 2.4(c′) are statable but are pointwise identities of functions (one library lemma each: `Nat.mod_mod`, `Nat.mod_mod_of_dvd`, `Function.leftInverse_invFun`), rightly kept out of the file. No padding, no sorry'd data, no `set_option`, no `lemma`.

The adversarial pass, with the values computed (✓ = the two sides agree; "change" is none throughout):

| statement | instances tried | values on each side | result |
| --- | --- | --- | --- |
| 1.1(a) port margin | loft = 3; 1/2; 0 | 11 vs 4; 2.25 vs 1.5; 2 vs 1; (loft − 1/2)² + 3/4 > 0 | ✓ |
| 1.1(a) live ⊂ plus | band (1, 2), t = 1; band (1/bar, 2/bar), t = 1 | live and plus; plus, 1/a = bar > slotCap so not live | ✓ strict inclusion |
| 1.1(c), 1.2(a)–(c) | U = ⊥; U = V(1) | reaches ⊥; reaches ⊤; both sides ≤ trivially | ✓; hypotheses match Echo.lean (listen, listen_br, Hear.low, Hear.shift) |
| 1.2(d) leakage identity | P, φ(S) two lines of a plane | D(φS ⊔ P, P) = 2 − 1 = 1 = D(φS, P) = 1 − 0; mirror gives 0 vs 1 | ✓, from D(U ⊔ V, W) = D(U, V ⊔ W) + D(V, W) at V = W |
| 1.2(d) link | (x, y, w) = (1, x, x + 1) | vx(1, x+1, 1)a + vx(x, x+1, natMat cursor 1)b; Pass needs 1 + x ≲ x + 1 | ✓ against the supplier's link and cursor rule |
| 1.3(a) | x = 0; 2.5; leakages (0,1,0,1) | x̂ = 1; 3 with 2.5 < 3 ≤ 3.5; 3·(0 − 1) = −3 ≤ −1 at i = 0, 2, 3·(1 − 0) = 3 at i = 1 | ✓ |
| 1.3(b) | ht A = 0; ht A ≥ 1/2 | width μ_s; Pass(μ_s, μ_s, A) fails | ✓ target width μ_s + ht A |
| 2.4(a′) split | f = 6, 5 with j = 1, beat at 2; a(i) = i over ℤ | a(0) + (a(2) − a(0)) = a(2) = a(6); a(1) = a(5); 2 ≠ 6 without the beat | ✓, beat needed |
| 2.4(a′) centrality | E₁₂, E₂₁ in 2 × 2 matrices | E₁₂E₂₁ = E₁₁ ≠ E₂₂ = E₂₁E₁₂; values 0, 1 central | ✓ |
| 2.4 bit convention | f = 5 | bits 1, 0, 1, 0 at j = 0..3 (5 mod 2 = 1 ≥ 1; 5 mod 4 = 1 < 2; 5 mod 8 = 5 ≥ 4; 5 mod 16 = 5 < 8) | ✓, agrees with `Nat.testBit` |
| 2.4(c′) | Γ empty; f not injective; k = 0 | no a takes only values of A; A_σ ≠ A_τ unreadable; Γ has at most one point, a constant | ✓ both hypotheses needed |
| 2.5(c) allowances | k = 3; k = j = 0; i = 0 | x + 3/4, 1/2, 1/4, 0; real difference gives x − 1 and step ≤ 1, truncated gives step ≤ 0, false | ✓, the library's toll uses the real difference |
| 2.5(b) fork | all bits 1; all bits 0; k = 1 | map = child at i = 1; child at 0; 8 children | ✓ against the supplier's fork (a, b, z) |
| 2.6(a) descent | k = 2 | allowances h, h + 1/3, h + 2/3, leaves moderate at d | ✓ |
| 2.6(b) | ℚ(i), A = vert(scalar(1/2)) | c = 2, c·A = vert 1, height 0 ≤ (log 2)/n + 1/n | ✓ against the supplier's Check |
| 2.6 fit | Gal = {σ, τ}, f ≡ 0 | all bit matrices 0, hypothesis empty | ✓ fit needed |
| 3.7(b) | A = 0; y = μ_s | v(x) × kernel zone; kernel ⊥, height 0 | ✓ MM.lean MM_zero, ht_MM_zero |
| 3.7(d)–(e) | x = x′; t = s | equalities hold trivially; the supplier's order of zones is at ≲_G as used | ✓ |
| 3.8(a), (a′) | x = ε, y = 2ε; standard h | log 2 not tiny, 1/(2ε) not moderate; continuity of log and inversion | ✓ hypothesis needed; (a′) proved: |x − y| ≤ s^(−c−1) ≤ x/2, 1/y ≤ s^(c+1) |
| 3.8(b) meet | (1, 2), (1 + ε, 2); (1, 1 + ε), (1 + 2ε, 1 + 3ε) | meet (1 + ε, 2); max a > min b, no meet | ✓ lower bound on μ_s needed |
| 3.9(a) | N = 10, x = 0.37; x = 10 | 0.3 ≤ 0.37 ≤ 0.4, 0.37 ≤ 0.4 ≤ 0.47; i = 100 = N² | ✓ |
| 3.9(c) | band (1.05, 2.1); (1, 1.95); (1, 1 + 1/(2N)) | (1.1, 2.1) with 2.1 ≤ 2.2; (1.0, 1.9) ≤ s; res μ = 0, no mesh slot below | ✓ |
| 3.10 | res μ_s = 0; res μ_t < res μ_s | X(s) = 0; resX not injective | ✓ |
| 4.11 count | depth 2, k = 3, N = 1, ports 11 | 4·24·3·8·121 = 278 784 | ✓ |
| 4.11(c) tags | τ = 0, 1, 2, 3 at live, plus not live, neither | ad; notch; voice of ev, notch; voice of br∘ev, voice of ev, notch | ✓ Rig.lean pick, branchChoice |
| 4.12 | U = ⊥, V(1); rig fields | both attuned; pos, dial, fit, big | ✓ Rig.lean play |
| 4.13 | U = ⊥; U = V(1) | dim Z = 0 = res W·0; W·unit = res W·unit | ✓ the six clauses of Sync matched to Attuned.radix |
| 4.14 | loft = 3, μ_s = log 2; f = 0; U = V(1); U = ⊥ | cuff = 11 − 0.693 = 10.307; kernel (V^Quota × ker ev) × ⊥; both sides 0; kernel = preimage of ⊥ | ✓ Sleeve.lean |
| 5.15(b) | \|L\| = 3, dg = 2; dg = 4, k = 2, 1; n = 10, E = 3 | 2·0.693 = 1.386 ≤ 1.792; 4 ≤ 4, 4 > 2; ⌊14.43⌋ = 14, 42 ≤ 64, log 60/log 2 = 5.91 | ✓ |
| 5.15(a), (c) | k = 0 | log 0 = 0 moderate; menu count 4·8(depth + 1)·k·(N² + 1)³·ports² | ✓ Trim.lean |
| 5.16 | y = 10, x = 5e¹⁰; j = 0; Cloud_1 | 11.61 ∈ [5, 20]; log Slack_0 ≍ l > l/log log l; log Cloud_1 = Slack_1 ≥ 2^(Qbits/idx) > C·Qbits | ✓ ScaleOracle.lean, and Qbits_i = 2^(idx^(i+1)), L = exp(c·log Q_K) in the supplier |

Lean versus README (step 2): the hypotheses of every clause were compared with the library's signatures: Pages alone for 1.1(c), 1.2(a)–(b), 2.5, 3.7(b)–(e), 3.8(c), 4.11 (guard maps), 4.13(a), 4.14; no page for 4.13(b); PlusPage added for 1.2(c)–(d), 1.3, 2.6, 3.10, 4.12, 4.13(c). All agree.

Policy (step 7): the pull request changes only the package's folder (README.md, Suggested.lean, additions.json with no addition, metadata.toml, one report). No pull-request number, machine path or process narrative in the README or the docstring; every section has a Locator and a needs line.

Ownership (step 4): the objects (jingles, voices, heard slots, ribbons, reels, bit matrices, peers, slot meshes, guard menu, rigs, attuned cuts, tubes) were searched for on main and at the open heads: no other owner. The accepted design of RestrictionToSynchronizedIntervalsPartVII states the masks and peers in a section of its own that says it belongs in Layer 3 of this roadmap; its statements agree with 3.7 and 3.8 here.

Dependency check, output: `depcheck: 169 roadmaps, 964 edges, 0 problem(s)`. Section check, output: `sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ExtractionOfGaussianFlags (pull request 9330 at 33b19a5); InterpolationAtRetainedPlacesPartII (pull request 9347 at a2333eb); RestrictionSpacesOfStations (pull request 9131 at cbeab32); RestrictionSpacesOfStationsPartII (pull request 9230 at c369113); RestrictionSpacesOfStationsPartIII (pull request 9112 at cd41dea); InterpolationAtRetainedPlacesPartIII (pull request 9349 at b7018da)` and `sections: 0 finding(s)`.

Pinned names opened: `Function.invFun`, `Function.leftInverse_invFun`, `Nat.floor_le`, `Nat.lt_floor_add_one`, `Nat.le_ceil`, `Nat.ceil_lt_add_one`, `Real.log_le_sub_one_of_pos`, `Real.log_le_self`, `Real.log_nonneg`, `NumberField.Embeddings.card`, `IsGalois.card_aut_eq_finrank`, `Nat.pow_log_le_self`, `Fintype.equivFin` in the files the README names, and Lean core's `Nat.mod_mod`, `Nat.mod_mod_of_dvd`, `Nat.testBit_eq_decide_div_mod_eq`.

Source locators: every file and declaration name of the sixteen Locators exists in OAI26lib at the commit named (Echo, Ribbon, Harp, Bench, Rig, Sleeve, Trim, MM, Peer, ScaleOracle). OAI26TSF: Theorem 17.15 on printed p. 467 (line 23332), Definition 17.16 and Theorem 17.17 on p. 472 (lines 23569, 23584), Definition 18.1 on p. 476 (line 23792), Definition 18.9 on p. 489 (line 24496), the proof of Theorem 18.10 on p. 490 with the infinite B0 (line 24531). OAI26BSD: Definition 3.62 on p. 85 (line 4166). Each supports the item that cites it.

Supplier citations of the needs lines. "Found" is against the open head for RestrictionSpacesOfStations and its Parts II and III, InterpolationAtRetainedPlacesPartII and PartIII and ExtractionOfGaussianFlags, and against the accepted design on the board for the seven others (see Not verifiable).

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | RestrictionToSynchronizedIntervalsPartIII 5.16 | yes | yes | marquees, enter injective, spread; (c) height and dimension of spread U |
| 1.1 | RestrictionToSynchronizedIntervalsPartIII 5.18 | yes | yes | (a) reach, parcel; (b) full cuts, exact length, splice; (c) ports, rows, cues, ad, notches; (d) the dial theorem |
| 1.1 | RestrictionSpacesOfStations §1.6 | yes | yes | slots, ℓ, μ, ν, self, the order, Mod_g; (b) 0 < ℓ < 1 |
| 1.1 | RestrictionSpacesOfStations §1.7 | yes | yes | (c) G ≤ sharp, r < h < G, bar moderate at r, 1 ≺_v(sharp) T, T⁴ ≺_v(sharp) n, roomy |
| 1.1 | RestrictionSpacesOfStationsPartII §1.1 | yes | yes | widths, live slots, floorWide, slotCap, loft, d; (b) the chain of gaps; (c) live slots: μ_s a width below floorWide, s′ ≤ s live |
| 1.1 | RestrictionSpacesOfStationsPartII §1.2 | yes | yes | (a) mat, branch families, vert, natMat, logSize = log m/n; (b) ht, htB, priceB, OK, CheapB, Pass(x, y, A): x + ht A ≲ y; (c) their laws |
| 1.1 | RestrictionSpacesOfStationsPartII §2.7 | yes | yes | printings and plates: vx, ev, br, resX |
| 1.1 | RestrictionSpacesOfStationsPartII §3.16 | yes | yes | (a) Pages = the nine pages, PlusPage not among them |
| 1.1 | RestrictionSpacesOfStationsPartII §5.19 | yes | yes | (a) plus slots (s.t ≤ loft, 1/s.a ≤ bar², s.b ≤ slotCap) and PlusPage (1)–(3) |
| 1.1 | InterpolationAtRetainedPlacesPartII §1.9 | yes | yes | logUnit(n) = ⌊n/log 2⌋, base(n) = 2^logUnit(n) |
| 1.1 | ExtractionOfGaussianFlags §1.1 | yes | yes | (a) powers X^I, U^I, f^I |
| 1.1 | HyperfiniteLengthCategories 4.9 | yes | yes | spaces, plots, legal elements |
| 1.1 | HyperfiniteLengthCategories 4.11 | yes | yes | closure rules of legality (evaluation and composition legal) |
| 1.1 | HyperfiniteLengthCategoriesPartII 1.1 | yes | yes | (a) the four relations at s_g = max(2,|g|); (b) their laws (products, sums) |
| 1.1 | HyperfiniteLengthCategoriesPartIII 4.16 | yes | yes | (c) copi(f)∘single_i = f_i; (d) copi f(ΠU) = ⋁ f_i(U_i) |
| 1.2 | RestrictionToSynchronizedIntervalsPartIII 5.16 | yes | yes | marquees, enter injective, spread; (c) height and dimension of spread U |
| 1.2 | RestrictionToSynchronizedIntervalsPartIII 5.17 | yes | yes | (a) cursors and their Pass rules, logSize ≈ 0 on G-moderate naturals; (b) links; (c) enter∘vx; (d) torsion-free sections |
| 1.2 | RestrictionToSynchronizedIntervalsPartIII 5.18 | yes | yes | (a) reach, parcel; (b) full cuts, exact length, splice; (c) ports, rows, cues, ad, notches; (d) the dial theorem |
| 1.2 | RestrictionSpacesOfStationsPartII §3.9 | yes | yes | ColdPage (1), (3)–(5), (7)–(9), every clause for live slots |
| 1.2 | RestrictionSpacesOfStationsPartII §3.16 | yes | yes | (a) Pages = the nine pages, PlusPage not among them |
| 1.2 | RestrictionSpacesOfStationsPartII §5.19 | yes | yes | (a) plus slots (s.t ≤ loft, 1/s.a ≤ bar², s.b ≤ slotCap) and PlusPage (1)–(3) |
| 1.2 | RestrictionSpacesOfStationsPartIII §1.4 | yes | yes | (a) br(s, 0) = 0, ver(s, 1) = id; (b) br(s, b·A) = ver(s, scalar b)∘br(s, A), bijective for b ≠ 0 |
| 1.2 | HyperfiniteLengthCategoriesPartIII 2.8 | yes | yes | (a) monotonicity of D in each argument; (b) D(U ⊔ V, W) = D(U, V ⊔ W) + D(V, W), which at V = W gives the identity of 1.2(d) |
| 1.2 | HyperfiniteLengthCategoriesPartIII 3.9 | yes | yes | (a)–(d) objects, views, subobjects, hulls; (c) D = 0 iff ≤, and U ≤ V with dim V ≤ dim U gives U = V |
| 1.2 | HyperfiniteLengthCategoriesPartIII 3.14 | yes | yes | (b) D(f(U), f(V)) ≤ D(U, V), with equality for injective f |
| 1.3 | RestrictionToSynchronizedIntervalsPartIII 1.7 | yes | yes | (a) the discrete mean value for legal F and G-moderate n > 0; (d) sizes of function types and testable maps at a pocket scale |
| 1.3 | RestrictionToSynchronizedIntervalsPartIII 5.18 | yes | yes | (a) reach, parcel; (b) full cuts, exact length, splice; (c) ports, rows, cues, ad, notches; (d) the dial theorem |
| 1.3 | RestrictionSpacesOfStations §1.7 | yes | yes | (c) G ≤ sharp, r < h < G, bar moderate at r, 1 ≺_v(sharp) T, T⁴ ≺_v(sharp) n, roomy |
| 1.3 | RestrictionSpacesOfStationsPartII §1.1 | yes | yes | widths, live slots, floorWide, slotCap, loft, d; (b) the chain of gaps; (c) live slots: μ_s a width below floorWide, s′ ≤ s live |
| 1.3 | RestrictionSpacesOfStationsPartII §1.2 | yes | yes | (a) mat, branch families, vert, natMat, logSize = log m/n; (b) ht, htB, priceB, OK, CheapB, Pass(x, y, A): x + ht A ≲ y; (c) their laws |
| 1.3 | RestrictionSpacesOfStationsPartII §3.9 | yes | yes | ColdPage (1), (3)–(5), (7)–(9), every clause for live slots |
| 1.3 | RestrictionSpacesOfStationsPartII §3.16 | yes | yes | (a) Pages = the nine pages, PlusPage not among them |
| 1.3 | RestrictionSpacesOfStationsPartII §5.19 | yes | yes | (a) plus slots (s.t ≤ loft, 1/s.a ≤ bar², s.b ≤ slotCap) and PlusPage (1)–(3) |
| 1.3 | HyperfiniteLengthCategories 2.5 | yes | yes | transfer of propositions and the quotation; used to move finite identities and Mathlib inequalities into the internal universe |
| 1.3 | HyperfiniteLengthCategoriesPartII 1.2 | yes | yes | (b) scales and v; (c) order; (d) moderate and tiny elements with closure under sums, products, max |
| 1.3 | HyperfiniteLengthCategoriesPartIII 3.9 | yes | yes | (a)–(d) objects, views, subobjects, hulls; (c) D = 0 iff ≤, and U ≤ V with dim V ≤ dim U gives U = V |
| 2.4 | RestrictionSpacesOfStations §1.5 | yes | yes | station fields are Galois; Gal hyperfinite and nonempty; dg |
| 2.4 | RestrictionSpacesOfStations §1.7 | yes | yes | (c) G ≤ sharp, r < h < G, bar moderate at r, 1 ≺_v(sharp) T, T⁴ ≺_v(sharp) n, roomy |
| 2.4 | RestrictionSpacesOfStationsPartII §1.2 | yes | yes | (a) mat, branch families, vert, natMat, logSize = log m/n; (b) ht, htB, priceB, OK, CheapB, Pass(x, y, A): x + ht A ≲ y; (c) their laws |
| 2.4 | HyperfiniteLengthCategories 2.5 | yes | yes | transfer of propositions and the quotation; used to move finite identities and Mathlib inequalities into the internal universe |
| 2.5 | RestrictionToSynchronizedIntervalsPartIII 1.3 | yes | yes | (a) maps commute with the action of Z_G |
| 2.5 | RestrictionToSynchronizedIntervalsPartIII 3.12 | yes | yes | forks; (b) samples(k) = 4k + 4, fork-ready, descent |
| 2.5 | RestrictionToSynchronizedIntervalsPartIII 3.13 | yes | yes | (a) a legal ℤˢ-module structure is scalar(X, ·) on Z_G |
| 2.5 | RestrictionToSynchronizedIntervalsPartIII 4.15 | yes | yes | (a) depth = ⌊log₂|coords|⌋ and the 8(depth + 1) paddles; (b) act(x·1) is a legal ℤˢ-module structure |
| 2.5 | RestrictionToSynchronizedIntervalsPartIII 5.16 | yes | yes | marquees, enter injective, spread; (c) height and dimension of spread U |
| 2.5 | RestrictionToSynchronizedIntervalsPartIII 5.17 | yes | yes | (a) cursors and their Pass rules, logSize ≈ 0 on G-moderate naturals; (b) links; (c) enter∘vx; (d) torsion-free sections |
| 2.5 | RestrictionSpacesOfStations §1.7 | yes | yes | (c) G ≤ sharp, r < h < G, bar moderate at r, 1 ≺_v(sharp) T, T⁴ ≺_v(sharp) n, roomy |
| 2.5 | RestrictionSpacesOfStationsPartII §1.2 | yes | yes | (a) mat, branch families, vert, natMat, logSize = log m/n; (b) ht, htB, priceB, OK, CheapB, Pass(x, y, A): x + ht A ≲ y; (c) their laws |
| 2.5 | RestrictionSpacesOfStationsPartII §2.7 | yes | yes | printings and plates: vx, ev, br, resX |
| 2.5 | RestrictionSpacesOfStationsPartII §3.9 | yes | yes | ColdPage (1), (3)–(5), (7)–(9), every clause for live slots |
| 2.5 | RestrictionSpacesOfStationsPartII §3.16 | yes | yes | (a) Pages = the nine pages, PlusPage not among them |
| 2.5 | RestrictionSpacesOfStationsPartIII §1.4 | yes | yes | (a) br(s, 0) = 0, ver(s, 1) = id; (b) br(s, b·A) = ver(s, scalar b)∘br(s, A), bijective for b ≠ 0 |
| 2.5 | VerticalFluxReduction 1.1 | yes | yes | (a) Z_G; (b) scalar(X, a), natural in X |
| 2.5 | HyperfiniteLengthCategoriesPartII 1.2 | yes | yes | (b) scales and v; (c) order; (d) moderate and tiny elements with closure under sums, products, max |
| 2.6 | RestrictionToSynchronizedIntervalsPartIII 3.12 | yes | yes | forks; (b) samples(k) = 4k + 4, fork-ready, descent |
| 2.6 | RestrictionToSynchronizedIntervalsPartIII 5.17 | yes | yes | (a) cursors and their Pass rules, logSize ≈ 0 on G-moderate naturals; (b) links; (c) enter∘vx; (d) torsion-free sections |
| 2.6 | RestrictionSpacesOfStationsPartII §1.2 | yes | yes | (a) mat, branch families, vert, natMat, logSize = log m/n; (b) ht, htB, priceB, OK, CheapB, Pass(x, y, A): x + ht A ≲ y; (c) their laws |
| 2.6 | RestrictionSpacesOfStationsPartII §3.16 | yes | yes | (a) Pages = the nine pages, PlusPage not among them |
| 2.6 | RestrictionSpacesOfStationsPartII §5.19 | yes | yes | (a) plus slots (s.t ≤ loft, 1/s.a ≤ bar², s.b ≤ slotCap) and PlusPage (1)–(3) |
| 2.6 | RestrictionSpacesOfStationsPartIII §1.1 | yes | yes | (a) scalar(c), ht(scalar c) = home(c)/n; (b) clearing denominators; Check: price(scalar(1/2)) = (log 2)/n over ℚ(i) |
| 2.6 | RestrictionSpacesOfStationsPartIII §1.4 | yes | yes | (a) br(s, 0) = 0, ver(s, 1) = id; (b) br(s, b·A) = ver(s, scalar b)∘br(s, A), bijective for b ≠ 0 |
| 2.6 | HyperfiniteLengthCategoriesPartIII 3.9 | yes | yes | (a)–(d) objects, views, subobjects, hulls; (c) D = 0 iff ≤, and U ≤ V with dim V ≤ dim U gives U = V |
| 2.6 | HyperfiniteLengthCategoriesPartIII 3.13 | yes | yes | (a) injective/surjective maps and dimensions; a surjection with dim X ≤ dim Y is bijective |
| 2.6 | HyperfiniteLengthCategoriesPartIII 3.14 | yes | yes | (b) D(f(U), f(V)) ≤ D(U, V), with equality for injective f |
| 3.7 | RestrictionSpacesOfStations §5.19 | yes | yes | (a) ht(U × V) = ht U + ht V; (c) height zero kept by meets and joins |
| 3.7 | RestrictionSpacesOfStationsPartII §1.1 | yes | yes | widths, live slots, floorWide, slotCap, loft, d; (b) the chain of gaps; (c) live slots: μ_s a width below floorWide, s′ ≤ s live |
| 3.7 | RestrictionSpacesOfStationsPartII §1.4 | yes | yes | (a) track(1) = id; (b) den, V(x), X(s) = V(μ_s) |
| 3.7 | RestrictionSpacesOfStationsPartII §2.7 | yes | yes | printings and plates: vx, ev, br, resX |
| 3.7 | RestrictionSpacesOfStationsPartII §3.8 | yes | yes | SectionPage (2), (4), (5), (9) as used |
| 3.7 | RestrictionSpacesOfStationsPartII §3.9 | yes | yes | ColdPage (1), (3)–(5), (7)–(9), every clause for live slots |
| 3.7 | RestrictionSpacesOfStationsPartII §3.13 | yes | yes | MM(s, x, y, A) as the zone of the preimage of graph br(s, A) |
| 3.7 | RestrictionSpacesOfStationsPartII §3.16 | yes | yes | (a) Pages = the nine pages, PlusPage not among them |
| 3.7 | RestrictionSpacesOfStationsPartIII §1.3 | yes | yes | (a) vx(x, y, A)(view a) = view(track(A)a); (c) x ≲_G y gives v(x) ≤ v(y) |
| 3.7 | RestrictionSpacesOfStationsPartIII §1.4 | yes | yes | (a) br(s, 0) = 0, ver(s, 1) = id; (b) br(s, b·A) = ver(s, scalar b)∘br(s, A), bijective for b ≠ 0 |
| 3.7 | RestrictionSpacesOfStationsPartIII §1.5 | yes | yes | (b) resX(s, t) surjective; (d) dim X(s) = unit·res μ_s |
| 3.7 | HyperfiniteLengthCategoriesPartII 2.6 | yes | yes | (b) res: moderate x, y have res x = res y iff x =ₐ y; other x go to 0 |
| 3.7 | HyperfiniteLengthCategoriesPartIII 2.5 | yes | yes | pins of A × B through fst and snd |
| 3.7 | HyperfiniteLengthCategoriesPartIII 3.9 | yes | yes | (a)–(d) objects, views, subobjects, hulls; (c) D = 0 iff ≤, and U ≤ V with dim V ≤ dim U gives U = V |
| 3.7 | HyperfiniteLengthCategoriesPartIII 3.13 | yes | yes | (a) injective/surjective maps and dimensions; a surjection with dim X ≤ dim Y is bijective |
| 3.8 | RestrictionSpacesOfStations §1.6 | yes | yes | slots, ℓ, μ, ν, self, the order, Mod_g; (b) 0 < ℓ < 1 |
| 3.8 | RestrictionSpacesOfStationsPartII §1.1 | yes | yes | widths, live slots, floorWide, slotCap, loft, d; (b) the chain of gaps; (c) live slots: μ_s a width below floorWide, s′ ≤ s live |
| 3.8 | RestrictionSpacesOfStationsPartII §3.16 | yes | yes | (a) Pages = the nine pages, PlusPage not among them |
| 3.8 | HyperfiniteLengthCategories 2.5 | yes | yes | transfer of propositions and the quotation; used to move finite identities and Mathlib inequalities into the internal universe |
| 3.8 | HyperfiniteLengthCategoriesPartII 1.1 | yes | yes | (a) the four relations at s_g = max(2,|g|); (b) their laws (products, sums) |
| 3.8 | HyperfiniteLengthCategoriesPartII 1.2 | yes | yes | (b) scales and v; (c) order; (d) moderate and tiny elements with closure under sums, products, max |
| 3.9 | RestrictionSpacesOfStations §1.6 | yes | yes | slots, ℓ, μ, ν, self, the order, Mod_g; (b) 0 < ℓ < 1 |
| 3.9 | RestrictionSpacesOfStationsPartII §1.1 | yes | yes | widths, live slots, floorWide, slotCap, loft, d; (b) the chain of gaps; (c) live slots: μ_s a width below floorWide, s′ ≤ s live |
| 3.9 | RestrictionSpacesOfStationsPartII §5.19 | yes | yes | (a) plus slots (s.t ≤ loft, 1/s.a ≤ bar², s.b ≤ slotCap) and PlusPage (1)–(3) |
| 3.9 | HyperfiniteLengthCategories 2.5 | yes | yes | transfer of propositions and the quotation; used to move finite identities and Mathlib inequalities into the internal universe |
| 3.9 | HyperfiniteLengthCategoriesPartII 1.2 | yes | yes | (b) scales and v; (c) order; (d) moderate and tiny elements with closure under sums, products, max |
| 3.9 | HyperfiniteLengthCategoriesPartII 2.6 | yes | yes | (b) res: moderate x, y have res x = res y iff x =ₐ y; other x go to 0 |
| 3.10 | RestrictionToSynchronizedIntervalsPartIII 5.18 | yes | yes | (a) reach, parcel; (b) full cuts, exact length, splice; (c) ports, rows, cues, ad, notches; (d) the dial theorem |
| 3.10 | RestrictionSpacesOfStations §1.7 | yes | yes | (c) G ≤ sharp, r < h < G, bar moderate at r, 1 ≺_v(sharp) T, T⁴ ≺_v(sharp) n, roomy |
| 3.10 | RestrictionSpacesOfStationsPartII §1.1 | yes | yes | widths, live slots, floorWide, slotCap, loft, d; (b) the chain of gaps; (c) live slots: μ_s a width below floorWide, s′ ≤ s live |
| 3.10 | RestrictionSpacesOfStationsPartII §3.8 | yes | yes | SectionPage (2), (4), (5), (9) as used |
| 3.10 | RestrictionSpacesOfStationsPartII §3.9 | yes | yes | ColdPage (1), (3)–(5), (7)–(9), every clause for live slots |
| 3.10 | RestrictionSpacesOfStationsPartII §3.16 | yes | yes | (a) Pages = the nine pages, PlusPage not among them |
| 3.10 | RestrictionSpacesOfStationsPartII §5.19 | yes | yes | (a) plus slots (s.t ≤ loft, 1/s.a ≤ bar², s.b ≤ slotCap) and PlusPage (1)–(3) |
| 3.10 | HyperfiniteLengthCategoriesPartII 1.2 | yes | yes | (b) scales and v; (c) order; (d) moderate and tiny elements with closure under sums, products, max |
| 3.10 | HyperfiniteLengthCategoriesPartIII 3.9 | yes | yes | (a)–(d) objects, views, subobjects, hulls; (c) D = 0 iff ≤, and U ≤ V with dim V ≤ dim U gives U = V |
| 3.10 | HyperfiniteLengthCategoriesPartIII 3.13 | yes | yes | (a) injective/surjective maps and dimensions; a surjection with dim X ≤ dim Y is bijective |
| 3.10 | HyperfiniteLengthCategoriesPartIII 3.14 | yes | yes | (b) D(f(U), f(V)) ≤ D(U, V), with equality for injective f |
| 4.11 | RestrictionToSynchronizedIntervalsPartIII 4.15 | yes | yes | (a) depth = ⌊log₂|coords|⌋ and the 8(depth + 1) paddles; (b) act(x·1) is a legal ℤˢ-module structure |
| 4.11 | RestrictionToSynchronizedIntervalsPartIII 5.18 | yes | yes | (a) reach, parcel; (b) full cuts, exact length, splice; (c) ports, rows, cues, ad, notches; (d) the dial theorem |
| 4.11 | RestrictionSpacesOfStationsPartII §2.7 | yes | yes | printings and plates: vx, ev, br, resX |
| 4.11 | RestrictionSpacesOfStationsPartII §3.16 | yes | yes | (a) Pages = the nine pages, PlusPage not among them |
| 4.11 | ExtractionOfGaussianFlags §1.1 | yes | yes | (a) powers X^I, U^I, f^I |
| 4.11 | HyperfiniteLengthCategories 3.6 | yes | yes | internal maps and products, internal finiteness, [n], standard types of finite types |
| 4.11 | HyperfiniteLengthCategories 4.9 | yes | yes | spaces, plots, legal elements |
| 4.11 | HyperfiniteLengthCategories 4.11 | yes | yes | closure rules of legality (evaluation and composition legal) |
| 4.12 | RestrictionToSynchronizedIntervalsPartIII 5.18 | yes | yes | (a) reach, parcel; (b) full cuts, exact length, splice; (c) ports, rows, cues, ad, notches; (d) the dial theorem |
| 4.12 | RestrictionSpacesOfStationsPartII §3.8 | yes | yes | SectionPage (2), (4), (5), (9) as used |
| 4.12 | RestrictionSpacesOfStationsPartII §3.16 | yes | yes | (a) Pages = the nine pages, PlusPage not among them |
| 4.12 | RestrictionSpacesOfStationsPartII §5.19 | yes | yes | (a) plus slots (s.t ≤ loft, 1/s.a ≤ bar², s.b ≤ slotCap) and PlusPage (1)–(3) |
| 4.13 | RestrictionToSynchronizedIntervalsPartIII 5.16 | yes | yes | marquees, enter injective, spread; (c) height and dimension of spread U |
| 4.13 | RestrictionToSynchronizedIntervalsPartIII 5.18 | yes | yes | (a) reach, parcel; (b) full cuts, exact length, splice; (c) ports, rows, cues, ad, notches; (d) the dial theorem |
| 4.13 | RestrictionSpacesOfStations §3.13 | yes | yes | (b) byMap on whole objects carries a subobject to the subobject of the image zone |
| 4.13 | RestrictionSpacesOfStationsPartII §1.1 | yes | yes | widths, live slots, floorWide, slotCap, loft, d; (b) the chain of gaps; (c) live slots: μ_s a width below floorWide, s′ ≤ s live |
| 4.13 | RestrictionSpacesOfStationsPartII §3.16 | yes | yes | (a) Pages = the nine pages, PlusPage not among them |
| 4.13 | RestrictionSpacesOfStationsPartII §5.19 | yes | yes | (a) plus slots (s.t ≤ loft, 1/s.a ≤ bar², s.b ≤ slotCap) and PlusPage (1)–(3) |
| 4.13 | RestrictionSpacesOfStationsPartIII §2.10 | yes | yes | restrict, mass, the six clauses of Sync, RadixSync |
| 4.13 | InterpolationAtRetainedPlacesPartIII §1.1 | yes | yes | integer tables table(A) |
| 4.14 | RestrictionToSynchronizedIntervalsPartIII 5.16 | yes | yes | marquees, enter injective, spread; (c) height and dimension of spread U |
| 4.14 | RestrictionToSynchronizedIntervalsPartIII 5.17 | yes | yes | (a) cursors and their Pass rules, logSize ≈ 0 on G-moderate naturals; (b) links; (c) enter∘vx; (d) torsion-free sections |
| 4.14 | RestrictionToSynchronizedIntervalsPartIII 5.18 | yes | yes | (a) reach, parcel; (b) full cuts, exact length, splice; (c) ports, rows, cues, ad, notches; (d) the dial theorem |
| 4.14 | RestrictionSpacesOfStations §5.19 | yes | yes | (a) ht(U × V) = ht U + ht V; (c) height zero kept by meets and joins |
| 4.14 | RestrictionSpacesOfStationsPartII §1.1 | yes | yes | widths, live slots, floorWide, slotCap, loft, d; (b) the chain of gaps; (c) live slots: μ_s a width below floorWide, s′ ≤ s live |
| 4.14 | RestrictionSpacesOfStationsPartII §2.7 | yes | yes | printings and plates: vx, ev, br, resX |
| 4.14 | RestrictionSpacesOfStationsPartII §3.8 | yes | yes | SectionPage (2), (4), (5), (9) as used |
| 4.14 | RestrictionSpacesOfStationsPartII §3.9 | yes | yes | ColdPage (1), (3)–(5), (7)–(9), every clause for live slots |
| 4.14 | RestrictionSpacesOfStationsPartII §3.16 | yes | yes | (a) Pages = the nine pages, PlusPage not among them |
| 4.14 | RestrictionSpacesOfStationsPartIII §1.4 | yes | yes | (a) br(s, 0) = 0, ver(s, 1) = id; (b) br(s, b·A) = ver(s, scalar b)∘br(s, A), bijective for b ≠ 0 |
| 4.14 | RestrictionSpacesOfStationsPartIII §2.8 | yes | yes | emitCols, maskCols, bill |
| 4.14 | RestrictionSpacesOfStationsPartIII §2.9 | yes | yes | (a) Quota, quotes; (b) clients, carts; (c) costCart; (e) c.s live, c.x and c.y wide when roomy |
| 4.14 | RestrictionSpacesOfStationsPartIII §2.10 | yes | yes | restrict, mass, the six clauses of Sync, RadixSync |
| 4.14 | ExtractionOfGaussianFlags §1.1 | yes | yes | (a) powers X^I, U^I, f^I |
| 4.14 | HyperfiniteLengthCategoriesPartIII 3.12 | yes | yes | (b) preimages, (g∘f)⁻¹ = f⁻¹∘g⁻¹, kernels |
| 4.14 | HyperfiniteLengthCategoriesPartIII 3.13 | yes | yes | (a) injective/surjective maps and dimensions; a surjection with dim X ≤ dim Y is bijective |
| 5.15 | RestrictionToSynchronizedIntervals 4.12 | yes | yes | (a) pocket scales: 1 ≺_v(G) log H |
| 5.15 | RestrictionToSynchronizedIntervalsPartIII 1.7 | yes | yes | (a) the discrete mean value for legal F and G-moderate n > 0; (d) sizes of function types and testable maps at a pocket scale |
| 5.15 | RestrictionToSynchronizedIntervalsPartIII 2.11 | yes | yes | b_k, w_k, shots, coins, steps; ready at G |
| 5.15 | RestrictionToSynchronizedIntervalsPartIII 3.12 | yes | yes | forks; (b) samples(k) = 4k + 4, fork-ready, descent |
| 5.15 | RestrictionToSynchronizedIntervalsPartIII 4.15 | yes | yes | (a) depth = ⌊log₂|coords|⌋ and the 8(depth + 1) paddles; (b) act(x·1) is a legal ℤˢ-module structure |
| 5.15 | RestrictionToSynchronizedIntervalsPartIII 5.18 | yes | yes | (a) reach, parcel; (b) full cuts, exact length, splice; (c) ports, rows, cues, ad, notches; (d) the dial theorem |
| 5.15 | RestrictionSpacesOfStations §1.5 | yes | yes | station fields are Galois; Gal hyperfinite and nonempty; dg |
| 5.15 | RestrictionSpacesOfStations §1.7 | yes | yes | (c) G ≤ sharp, r < h < G, bar moderate at r, 1 ≺_v(sharp) T, T⁴ ≺_v(sharp) n, roomy |
| 5.15 | RestrictionSpacesOfStationsPartII §1.3 | yes | yes | (a) coords = L × arch(k) |
| 5.15 | InterpolationAtRetainedPlacesPartII §1.9 | yes | yes | logUnit(n) = ⌊n/log 2⌋, base(n) = 2^logUnit(n) |
| 5.15 | HyperfiniteLengthCategories 2.5 | yes | yes | transfer of propositions and the quotation; used to move finite identities and Mathlib inequalities into the internal universe |
| 5.15 | HyperfiniteLengthCategoriesPartII 1.2 | yes | yes | (b) scales and v; (c) order; (d) moderate and tiny elements with closure under sums, products, max |
| 5.15 | HyperfiniteLengthCategoriesPartII 2.7 | yes | yes | (d) small at G: internally finite with moderate cardinality |
| 5.15 | HyperfiniteLengthCategoriesPartII 5.14 | yes | yes | (a) exponential gaps, 1/2 ≤ log 2 ≤ 1; (b) Qbits_i = 2^(idx^(i+1)); (c) exp L ≤ H ≤ exp L + 1, L = exp(c·log Q_K); (d) Slack, SlackS, Cloud |
| 5.16 | HyperfiniteLengthCategoriesPartII 1.1 | yes | yes | (a) the four relations at s_g = max(2,|g|); (b) their laws (products, sums) |
| 5.16 | HyperfiniteLengthCategoriesPartII 1.2 | yes | yes | (b) scales and v; (c) order; (d) moderate and tiny elements with closure under sums, products, max |
| 5.16 | HyperfiniteLengthCategoriesPartII 5.14 | yes | yes | (a) exponential gaps, 1/2 ≤ log 2 ≤ 1; (b) Qbits_i = 2^(idx^(i+1)); (c) exp L ≤ H ≤ exp L + 1, L = exp(c·log Q_K); (d) Slack, SlackS, Cloud |
| 5.16 | HyperfiniteLengthCategoriesPartV 1.1 | yes | yes | (c) precision = max(2, exp(l/log log l)), ceiling = exp(precision), low scales, thin elements |

Filed text: 17 sections compared (§§1–17 of board issue 42330, with its scope, statuses, owned-elsewhere and conventions paragraphs); departures: none. Renamings are declared in the README (noise as spill, step as tick, Row as Nodes, the mesh size n as N, the W of the notch span as E, K = 510000000 as an index, L as Λ, res(s, t) as resX); the filed line numbers of the manuscripts' source are replaced by printed pages; 2.4(a′), 2.4(c′) and 3.8(a′) are additions beside the filed clauses, which stay.

## Not verifiable

- That each statement is proved in the collection's Lean development: the library was read as text and nothing was built, here or by the package. The signatures agree with the README; the proofs were not checked by a build.
- Seven suppliers (HyperfiniteLengthCategories and its Parts II, III and V, VerticalFluxReduction, RestrictionToSynchronizedIntervals, RestrictionToSynchronizedIntervalsPartIII) have no package README and no open pull request yet; their citations were checked against the accepted designs on the board, whose section ids the packages may still change.
- Items (4) and (5) of "What the manuscripts state" say that certain manuscript statements have no declaration in the ten files named; I confirmed it for those files only, not for the rest of the library.

## Source issues

- none

## Beyond the filed text

Checked as additions: 2.4(a′) and 2.4(c′) (binary labels and unpacking over every ring), 3.8(a′) (closeness at every element), all Checks, the Conventions with their witnesses, the concordance of numberings, the supplier contracts and the consumer list. All true by the computations above.

## Questions for the author

- none

## For the human reviewers

- Licence: all three sources are files of the repository openai/math at commit 25d68c0, Apache-2.0 by its LICENSE file, machine-written and unrefereed (`sources.toml`); the README restates their definitions and statements under names of its own.
- Status: every section says "proved in the collection's Lean development"; that rests on reading the files, and no build of the library was run by the package or by this review.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "813790fe954ba5a3ad0075d3592636bbaac8098f", "job": "RT-RestrictionToSynchronizedIntervalsPartIV~1a", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x75"} -->
