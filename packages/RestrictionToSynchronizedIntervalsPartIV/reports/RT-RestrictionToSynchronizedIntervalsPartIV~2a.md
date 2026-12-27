<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/47543#issuecomment-8115769075 -->
Red team round 2 pass a (claude) of f3c982d

Verdict: needs_changes

**Source independence:** 19 passages compared with 3 sources (12 docstrings and definitions of OAI26lib against the README's definitions and section openings; Theorem 17.15, Definition 17.16, Theorem 17.17, Definitions 18.1 and 18.9 and the proof of Theorem 18.10 of OAI26TSF, and Definition 3.62 of OAI26BSD, against the seven items of "What the manuscripts state"), none shared (longest common run four words); largest share OAI26lib, 16 of 23 locators; contents compared with OAI26lib (a folder of Lean files with no table of contents: ten files against five layers and sixteen sections, the order Echo, Harp, Rig, Trim and Peer, Bench, Rig being the one the needs 1.3 → 2.6 → 4.12 → 5.15 and 3.8 → 3.9 → 3.10 → 4.11 force): independent.

**Research link:** The four headlines (hearing at every width, branch stability, the guard theorem with radix synchronization, the probe law) are steps of the machine-written formal proofs of OpenAI (2026) on zeros and ranks of elliptic curves over ℚ and on finiteness of Tate–Shafarevich groups; rests on the README Summary, OAI26lib and OAI26TSF Sections 17–18, read. No refereed source states them.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets published mathematics, personal mathematics and importance and fit: all sixteen sections are declarations of openai/math (ten files read at commit 25d68c0), unrefereed, as are OAI26TSF and OAI26BSD (2026). Field: mathematics, passed. The sources' author is OpenAI; the pull request's author matches none.

**For the human reviewers:** this review raises 1 question that a human decides (the scope of the roadmap, or a licence). It is in the section of that name at the end and does not change the verdict.

1. **F01** (P2) The needs lines cite RestrictionToSynchronizedIntervals and RestrictionToSynchronizedIntervalsPartIII without the section sign, and in that form the section check reads none of the 66 citations

   A needs line is what the repository's tools check a roadmap's suppliers by. At this head the eleven needs lines and the five Dependencies paragraphs that cite these two roadmaps write "RestrictionToSynchronizedIntervalsPartIII 5.18" and "RestrictionToSynchronizedIntervals 4.12", with no sign, as the Conventions announce (the paragraph after the table of the family's suppliers, line 49: "written with the roadmap's full name before every id and without the section sign"). The form was chosen when neither roadmap could be read anywhere but on the board. Both are open pull requests of the roadmap repository now (9486 and 9483, read at their heads), and the form hides them: the section check lists six roadmaps as read at their open heads and neither of these two among them. I confirmed that the citations are not read by changing, in a scratch copy, "RestrictionToSynchronizedIntervalsPartIII 1.7" on the needs line of 1.3 to the nonexistent "9.99" and "RestrictionToSynchronizedIntervals 4.12" on that of 5.15 to "9.98": the check still reported no finding. So if either supplier renumbers a section before this roadmap merges, nothing reports it, and 33 citations on needs lines and 33 in Dependencies paragraphs (lines 102, 132, 154, 229, 251, 378, 418, 437, 460, 492, 532; 170, 267, 394, 508, 573) rest on a reading by hand alone. Each of them does hold today: I opened §§1.3, 1.7, 2.11, 3.12, 3.13, 4.15 and 5.16–5.18 of Part III and §4.12 of the first part at those heads (the table of citations below).

   The smallest repair is to give these two roadmaps the sign on those sixteen lines, in the form the other open suppliers already have ("RestrictionToSynchronizedIntervalsPartIII §§5.16 and 5.18"; "RestrictionToSynchronizedIntervals §4.12"), and to take their two names out of the sentence of the Conventions, with its example ("RestrictionToSynchronizedIntervalsPartIII 5.18 there") moved to a roadmap that keeps the form. I tested it on a scratch copy with the sign put before each of the 66 ids: the section check then names both roadmaps among those read at their open heads and reports no finding, and the dependency check is unchanged (no UPWARD, no CYCLE). The five suppliers that are still only accepted designs on the board (HyperfiniteLengthCategories and its Parts II, III and V, VerticalFluxReduction) cannot take the sign yet, since the check has no text to read them against; they are listed under Not verifiable.

Source independence: 19 passages compared with 3 sources (12 docstrings and definitions of OAI26lib against the README's definitions and section openings; Theorem 17.15, Definition 17.16, Theorem 17.17, Definitions 18.1 and 18.9 and the proof of Theorem 18.10 of OAI26TSF, and Definition 3.62 of OAI26BSD, against the seven items of "What the manuscripts state"), none shared (longest common run four words); largest share OAI26lib, 16 of 23 locators; contents compared with OAI26lib (a folder of Lean files with no table of contents: ten files against five layers and sixteen sections, the order Echo, Harp, Rig, Trim and Peer, Bench, Rig being the one the needs 1.3 → 2.6 → 4.12 → 5.15 and 3.8 → 3.9 → 3.10 → 4.11 force): independent.

Research link: The four headlines (hearing at every width, branch stability, the guard theorem with radix synchronization, the probe law) are steps of the machine-written formal proofs of OpenAI (2026) on zeros and ranks of elliptic curves over ℚ and on finiteness of Tate–Shafarevich groups; rests on the README Summary, OAI26lib and OAI26TSF Sections 17–18, read. No refereed source states them.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets published mathematics, personal mathematics and importance and fit: all sixteen sections are declarations of openai/math (ten files read at commit 25d68c0), unrefereed, as are OAI26TSF and OAI26BSD (2026). Field: mathematics, passed. The sources' author is OpenAI; the pull request's author matches none.

**Summary.** One finding (P2), two small corrections, no format note. Every finding of round 1 is repaired at this head and no repair changed what a statement asserts. The sixteen sections were read again against the ten library files, hypothesis by hypothesis, and against the suppliers as they are now: two of them, RestrictionToSynchronizedIntervals and RestrictionToSynchronizedIntervalsPartIII, have become open pull requests since round 1, and every section this roadmap cites exists there under the cited id and states what is used. The finding comes from that change: the needs lines still write those two roadmaps without the section sign, a form the section check does not read, so 66 citations are checked by nothing.

## Round 1 findings at this head

- **Pass b, F01 (P2), "finite" for the guard menu, the mesh and the port index: repaired.** The Summary now reads "an internally finite menu of endomorphisms of the unit section"; How to read the build "the slots of a linear mesh, an internally finite family"; the opening of Layer 1 "an internally finite family of maps V(1) → V(ports), indexed by Ports"; the heading of Layer 4 "An internally finite guard menu forces synchronization"; the docstring of `Suggested.lean` "every guard map of the internally finite menu". The first Check of 4.11 now says "These are standard values, a check of the arithmetic". A search of both files for "finite" leaves only "internally finite", "infinite", the title of OAI26TSF and the finite-length categories of the pinned Tau Ceti. I recomputed the new clause: loft > v(basic)ⁿ ≥ 2ⁿ for every standard n (RestrictionSpacesOfStationsPartII §1.1(b)), so ports = ⌈loft²⌉ + 2 is infinite; 1 ≺_v(G) N makes N infinite; logUnit(n)·W ≥ ⌊n/log 2⌋ ≥ n forces 2^k ≥ n and k infinite. One clause of that Check goes further than this shows (C02).
- **Pass a, C01, and pass b, C04, needs lines that omit a supplier section: repaired.** The needs of 4.13 read "RestrictionSpacesOfStationsPartIII §§2.7 and 2.10", and 4.13(b) cites "§2.7(a)–(b)" and (c) "§2.7(c)"; the needs of 2.6 carry "RestrictionToSynchronizedIntervalsPartIII 5.18". The repair's wider scan covered live slots, widths, plus slots, marquees, full cuts and the pages; the operations of the printing and the prices were outside it (C01).
- **Pass b, C01, the masks and peers restated in the design of RestrictionToSynchronizedIntervalsPartVII: nothing to change here, as the remark said.** That design still holds its section 0.26; this roadmap, earlier in the merge order, stays the owner of 3.7 and 3.8.
- **Pass b, C02, issueCols: repaired.** The list of the library's names reads "the emitCols of a quote issueCols", which is what the library's abbreviation is (OAI26lib, Dense/Sleeve.lean, issueCols c f := emitCols c.s c.x c.y f).
- **Pass b, C03, the reason given for the bijective link: repaired.** The first Check of 4.14 reads "μ_s + cuff = 11 holds exactly by the definition cuff(c) = ports − μ_s, while the section page asks only μ_s + cuff ≈ ports", which is RestrictionToSynchronizedIntervalsPartIII §5.17(b) at its open head ("bijective under SectionPage for widths with x + y =ₐ_v(sharp) w").
- **Pass a, N01, the fixed slot: repaired.** 3.9(b) reads "and otherwise the fixed slot with band (1, 2) and thickness 1", which is the library's default stamp (RankCircuits/Square/Stamp.lean, the Inhabited instance: band (1, 2), thickness 1); the fourth Check of 3.9 uses it (b = 2 > 1 + 1/(2N)).
- **Pass a, N02, the consumer entry naming no roadmap: repaired.** Downstream consumers now has four entries, each naming a roadmap.

No repair introduced an error in a stated result. I compared the two heads line by line: among the statements only 3.9(b) (the fixed slot named) and 4.13(b)–(c) (citations of RestrictionSpacesOfStationsPartIII §2.7 added) changed, neither in what it asserts; the other changes are in the Summary, the Conventions, layer openings, needs lines, Dependencies, Checks, Locators and References, and the changed Checks were recomputed (rows of the table below).

## C01 — Five needs lines omit the supplier section that defines an operation or a size their statement names

The statement of 1.2 uses ev, br and ver and branch families, that of 1.3 ev and ver, that of 2.6 br, that of 3.8(c) the masks MM and CheapB, and that of 3.10 resX, br and CheapB; the needs lines of 1.2, 1.3, 2.6 and 3.10 do not list RestrictionSpacesOfStationsPartII §2.7 (the printing), those of 1.2, 3.8 and 3.10 do not list its §1.2 (branch families and their prices), and that of 3.8 does not list its §3.13 (MM). Each is reached through an earlier section on the same line (1.1 for 1.2 and 3.10, 1.2 for 1.3, 2.5 for 2.6, 3.7 for 3.8), and RestrictionSpacesOfStationsPartII is a supplier of every one of these sections already, so no edge between roadmaps is missing. It is the same slip as the one round 1 corrected in 4.13 and 2.6, for the notions that the repair's scan did not cover.

Adding "2.7" to the list of RestrictionSpacesOfStationsPartII on the needs lines of 1.2, 1.3, 2.6 and 3.10, "1.2" on those of 1.2, 3.8 and 3.10, and "3.13" on that of 3.8, with the Dependencies paragraphs of Layers 1, 2 and 3 following, would make each line name what its statement uses.

## C02 — The first Check of 4.11 ends "and has infinitely many maps", which is shown for the indices of the menu only

The clause added in the last repair is right that Guards(k, N) has an infinite internal cardinality for a rig. That the guard maps are infinitely many does not follow: guard is not injective on its indices (at tag 1 the map is the row of the notch map of j, whatever the paddle, the node and the port of the selector, by 4.11(c)), and where unit = 0, which SectionPage (1) allows, V(1) has dimension 0, so it is its least subobject, which has the single element 0 (HyperfiniteLengthCategoriesPartIII §3.9(b)–(c), in its accepted design), and every guard map is the zero map. "and has infinitely many indices" says what the computation gives.

## The adversarial pass

`Suggested.lean` declares nothing, so the table of declarations is empty: its module docstring names the four headlines as not statable, each with the carriers it lacks, and I compared those four descriptions with 1.3, 2.6, 4.12 with 4.13(c), and 4.14(d). The table below has one row for each bold target of the README. "Library" names the declaration of OAI26lib whose hypotheses I set beside the statement.

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| 1.1(a) live ⊂ plus; μ_s + 1 ≤ ports | band (1, 2), t = 1; band (1/bar, 2/bar), t = 1; loft = 3 and 1/2 | live: 2, 1, 1 ≤ slotCap; plus: 1 ≤ loft, 1 ≤ bar², 2 ≤ slotCap. Second slot: 1/a = bar ≤ bar², b = 2/bar ≤ slotCap, but bar > slotCap, so not live. loft² + 2 − (loft + 1): 11 − 4 = 7; 2.25 − 1.5 = 0.75 = (loft − 1/2)² + 3/4 at its minimum | inclusion strict; margin positive for every real loft; library Live.offstage, Extra.ports | none |
| 1.1(b)–(c) jingles, voices, listening | i = 0; i = ports − 1 | jingle(0) = vx(1, ports, 1); Pass(1, ports, natMat(base^i)) asks 1 + logSize(base^i) ≤ 1 + i ≤ ports, true up to i = ports − 1 | components of parcel(ports) as RestrictionToSynchronizedIntervalsPartIII §5.18 has them; library listen asks Extra s and Pages, as (c) | none |
| 1.2(a)–(c) | U = ⊥; U = V(1); x = 0 and x = ports in (c) | reaches ⊥, respectively ⊤: both sides of each inclusion ⊥ or ⊤; Pass(0, ports, 1) and Pass(ports, ports, 1) hold | library listen_br (Full, Live, any A), Hear.shift (no plus page), Hear.low (Extra, x ≤ ports): the same hypotheses | none |
| 1.2(d) step law | line model: P a line, φ(S) another line in a plane | D(φS ⊔ P, P) = 2 − 1 = 1 = D(φS, P), by D(U ⊔ V, W) = D(U, V ⊔ W) + D(V, W) at V = W = P; mirror D′: 1 − 1 = 0 against 1 | the chain ≤ D(φS, φP) ≤ D(S, P) uses φ(P) ≤ P from (b) and HyperfiniteLengthCategoriesPartIII §3.14(b); library Hear.step | none |
| 1.3(a) | x = 0; x = 2.5; leakages (0, 1, 0, 1) | x̂ = 1 and 3, with 0 < 1 ≤ 1 and 2.5 < 3 ≤ 3.5; mean value at n = 3: 3·(0 − 1) = −3 ≤ −1 at i = 0 | with F = −spill the clause of Part III §1.7(a) reads x̂·(spill(i) − spill(i + 1)) ≤ −spill(x̂), as written; the step law makes the left side ≥ 0 | none |
| 1.3(b) | A = 1; ht A = 1/2 | Pass(μ_s, μ_s + 0, 1) holds; μ_s + 1/2 ≲ μ_s fails, μ_s + 1/2 ≲ μ_s + 1/2 holds | evaluation at the width μ_s + ht A; library Hear.ver (OK A, ht A moderate at d) | none |
| 2.4(a), (a′) | label 5 at j = 0..3; a beating at 2, j = 1, labels 6 and 5; a(i) = i over ℤ | bits 1, 0, 1, 0; at 6: half₀ = a(0), half₁ = a(2) − a(0), sum a(2) = a(6); at 5: a(1) = a(5), bit 0; without the beat: 2 against 6 | split holds exactly under the beat at j + 1; library gate, split, flat | none |
| 2.4(b)–(d), (c′) | f constant on two branches; Γ empty; i = 0 in wind | constant f: read_f(a) takes one value, so a family with A_σ ≠ A_τ is not read; Γ empty: no a takes only values of A; ht(B + natMat(0)·C) ≤ max(x, 0 + x + 1/n) + 1/n = x + 2/n | injectivity and nonemptiness both needed; bound x + logSize(i) + 2/n as stated; library unpack, CalmReel.diff, CalmReel.wind | none |
| 2.5(a) | i = 0; i = 1 | br(s, vert 0) = 0 = scalar(X(s), 0); br(s, vert 1) = id = scalar(X(s), 1) | library scansion (Live, G-moderate n) | none |
| 2.5(b) fork | all bits 1; all bits 0; k = 1 | bit = 1: map = half₀ + half₁ = child at i = 1; bit = 0: child at i = 0; samples(1) = 8 | triple in the order (a, b, z) of Part III §3.12 with z the bit matrix; library phrase | none |
| 2.5(c) allowances | k = 3, j = 0..3; k = j = 0 | x + 3/4, x + 1/2, x + 1/4, x; al(x, 0, 1) = x − 1, step asks logSize(i) + 2/n ≤ 1; truncated difference would ask ≤ 0, false as 2/n > 0 | difference in ℝˢ needed, as stated; library toll, toll_step | none |
| 2.6(a)–(b) | k = 2; A = vert(scalar(1/2)) over ℚ(i) | allowances h, h + 1/3, h + 2/3; priceB(A) = log 2/n, c = 2, c·A = vert 1, htB = 0 ≤ log 2/n + 1/n | ℚ(i) is Galois and totally complex, as station parameters ask; (b) reduces to (a) by the injective ver(s, scalar 2); library stable_ok, stable_br | none |
| 3.7(a)–(b) | A = 0; y = μ_s | MM(s, x, y, 0) = v(x) × zone of ker ev(s, y); height 0 + height of the kernel zone; at y = μ_s the kernel is ⊥, height 0 | orientation ev(s, y)v = br(s, A)(ev(s, x)u), as RestrictionSpacesOfStationsPartII §3.13; library mem_MM, MM_zero | none |
| 3.7(c)–(e) | A = vert 1, x ≤ y; μ_s ≈_G μ_t | (a, a) ∈ MM(s, x, y, vert 1) for a pin of v(x); dim X(s) = unit·res μ_s = unit·res μ_t = dim X(t) | (d) uses v(x) ≤ v(x′) for x ≲_G x′, which RestrictionSpacesOfStationsPartIII §1.3(c) states at G; library ev_view, MM_width_le, MM_slot | none |
| 3.8(a), (a′) | x = ε, y = 2ε tiny; standard h | log y − log x = log 2, 1/x − 1/y = 1/(2ε): fail, and 1/x is not moderate; with 1/x ≤ s_hᶜ: tiny difference ≤ s_h^(−c−1) ≤ x/2, so 1/y ≤ 2s_hᶜ | hypothesis on 1/x needed and sufficient; library log_close, inv_close | none |
| 3.8(b)–(c) peers | bands (1, 2), (1 + ε, 2); bands (1, 1 + ε), (1 + 2ε, 1 + 3ε) | first pair: ℓ differ by log(1 + ε) ≤ ε, meet (1 + ε, 2), 2 ≤ 2(1 + ε); second pair: max a = 1 + 2ε > 1 + ε = min b, and μ = log(1 + ε) is tiny | 1 ≼_v(G) μ_s is what gives the meet; library Peer, meet, MM_peer | none |
| 3.9(a) | N = 10, x = 0.37; x = N = 10 | ⌊3.7⌋ = 3: 0.3 ≤ 0.37 ≤ 0.4; ⌈3.7⌉ = 4: 0.37 ≤ 0.4 ≤ 0.47; at x = 10 both give 100 = N² | N² + 1 points needed; library round | none |
| 3.9(b)–(d) | band (1.05, 2.1); band (1, 1.95); band (1, 1 + 1/(2N)); (a, b, t) = (1, 1.5, 0) | (1.1, 2.1): 2.1 ≤ 2.2; a rounded down: 2.1 > 2.0, fallback; (1.0, 1.9) ≤ (1, 1.95); third band holds at most one tick, fallback has b = 2 > 1 + 1/(2N), μ ≤ 1/(2N) tiny; t = 0: fallback (1, 2), t = 1 | rounding inwards; residue zero excluded; library shape, inside (Mod_G, res μ ≠ 0), Extra.inner | none |
| 3.10(a)–(b) | res μ_s = 0; res μ_t < res μ_s | dim X(s) = unit·0 = 0, so R_(μ_s) = ⊤ = ⊥ and both clauses hold; dim X(t) < dim X(s): surjective, not injective | PlusPage (3) at μ_t and at μ_s with (1) give resX(s, t)∘ev(s, μ_t) = id and resX(s, t) = ev(t, μ_s); library inner_res, Tuned, tune | none |
| 4.11 menu | depth 2, k 3, N 1, ports 11; tags 0..3 at a live, a plus not live, and another slot; k = 0 | 4·24·3·8·121 = 278 784; tag 0: ad(e); tag 1: notch; tag 2: voice of ev at plus, else notch; tag 3: voice of br∘ev at live, of ev at plus not live, else notch; [0] empty, menu empty | definitions as library Selector, Guards, Rig, branchChoice, pick, alarm, Attuned; the clause on the number of maps: C02 | C02 |
| 4.12 guard theorem | U = ⊥; U = V(1); n = 2 in the dial | both kept by every endomorphism, zones den and v(1) of height 0, reaches ⊥ and ⊤; logUnit(2) = ⌊2/0.6931⌋ = 2 ≥ 2, so 2^k ≥ 2, k ≥ 1 | hypotheses as library play: rig, height 0, every guard keeps U, Pages and PlusPage | none |
| 4.13(a)–(c) | U = ⊥; U = V(1); x = loft² in clause (5) | Z = ⊥: mass 0 = dim ⊥, dim Z = 0 = res W·0; U = V(1): dim Z = res W·unit, mass = unit; loft² ≤ ports and loft moderate at bigger = d | the six clauses of Sync and the two of RadixSync as RestrictionSpacesOfStationsPartIII §2.10; library spread_mass (Pages), Full.strut (no page), Attuned.radix | none |
| 4.14(a)–(d) probe | loft = 3, μ_s = log 2; f = 0; U = V(1); U = ⊥ | cuff = 11 − 0.6931 = 10.3069 ≥ 1; emitCols(s, x, y, 0)(u, v) = ev(s, y)v, kernel (V(c.x)^Quota × ker ev) × ⊥; U = V(1): both sides 0; U = ⊥: preimage of ⊥ is the kernel | sign of emitCols (ev(s, y)v − Σ br(c_i)(ev(s, x)u_i)) does not matter at f = 0; library tube, tube_surj, pocket, probe_eq, probe_zero | none |
| 5.15(a)–(c) | k = 0; card L = 3, dg = 2; dg = 4, k = 2 and 1; n = 10, E = 3 | log 0 = 0; depth ⌊log₂ 6⌋ = 2, 1.386 ≤ 1.792; log 4 ≤ 2 log 2 with equality, fails at k = 1; logUnit = 14, 42 ≤ 64, log 60 / log 2 = 5.907 | Arch K is the set of ring maps K → ℂ in RestrictionSpacesOfStations, so its cardinality is dg by `NumberField.Embeddings.card`; library depth_bound, windup, notch_span, guardTrim | none |
| 5.16(a)–(b) | y = 10, x = 5e¹⁰; j = 0; Cloud_1 against precision | log x = 11.61 ∈ [5, 20]; log Slack_0 = Qbits·log 2, a standard multiple of l, against log precision = l/log log l: precision < Slack_0; log Cloud_1 = 2^⌊Qbits/idx⌋ against at most C·Qbits | Qbits_i = 2^(idx^(i+1)), Λ = exp(c·log Q_K), Slackbits_i = ⌊Qbits_K/idx^i⌋ as the design of HyperfiniteLengthCategoriesPartII §5.14 has them; library log_horizon, log2_horizon, log3_horizon, slack_precision, low_slack (0 < j), cloud_thin | none |
| Conventions, witnesses | two lines in a plane; label 5; link at (1, x, x + 1) | D(U, V) = 1, D(U ⊔ V, V) = 1, D(V, U ⊔ V) = 0; bits 1, 0, 1, 0; first summand unshifted, second by cursor(1) = base | agree with 1.2, 2.4 and Part III §5.17(b) | none |

## Supplier citations of the needs lines

Every section of the README is new to the roadmap repository, so every citation of another roadmap on a needs line has a row: 165 rows. "Open head" means that I opened the section at the head of the open pull request that adds the roadmap and read there what the note names; "accepted design on the board" means that the roadmap exists only as a design on the board, where I read the section under the cited id. The citations of the Dependencies paragraphs repeat those of the needs lines, item for item.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | RestrictionToSynchronizedIntervalsPartIII 5.16 | yes, open head | yes | marquees, hub, act, wheel, enter injective, spread, (c) dim and height of spread, spread ⊥ = ⊥ |
| 1.1 | RestrictionToSynchronizedIntervalsPartIII 5.18 | yes, open head | yes | (a) reach, parcel, the membership rule; (b) full cuts, exact length, splice; (c) ports, rows, cues, ad, notch; (d) the dial and the dial theorem |
| 1.1 | RestrictionSpacesOfStations §1.6 | yes, open head | yes | slots (t > 0, b ≤ 2a), ℓ, μ, ν, self, the order, Mod_g; (b) 0 < ℓ < 1 |
| 1.1 | RestrictionSpacesOfStations §1.7 | yes, open head | yes | (c) G ≤ sharp, r < h < G, bar moderate at r, 1 ≺_v(u) bar, T⁴ ≺_v(sharp) n, the flag roomy |
| 1.1 | RestrictionSpacesOfStationsPartII §1.1 | yes, open head | yes | widths, live slots, floorWide, slotCap, loft, d; (b) the gaps among them; (c) live slots: μ_s a width below floorWide, s′ ≤ s live |
| 1.1 | RestrictionSpacesOfStationsPartII §1.2 | yes, open head | yes | mat, branch families, vert, natMat, logSize, ht, htB, price, priceB, OK, OkB, CheapB, Pass; (c) their laws |
| 1.1 | RestrictionSpacesOfStationsPartII §2.7 | yes, open head | yes | the printing: vx, ev, br, resX, ver |
| 1.1 | RestrictionSpacesOfStationsPartII §3.16 | yes, open head | yes | (a) Pages, the nine classes |
| 1.1 | RestrictionSpacesOfStationsPartII §5.19 | yes, open head | yes | (a) plus slots; PlusPage (1)–(3) |
| 1.1 | InterpolationAtRetainedPlacesPartII §1.9 | yes, open head | yes | logUnit(n) = ⌊n/log 2⌋, base(n) = 2^logUnit(n), Canopy |
| 1.1 | ExtractionOfGaussianFlags §1.1 | yes, open head | yes | (a) powers X^I, U^I, f^I |
| 1.1 | HyperfiniteLengthCategories 4.9 | yes, accepted design on the board | yes | legal families |
| 1.1 | HyperfiniteLengthCategories 4.11 | yes, accepted design on the board | yes | closure rules of legality |
| 1.1 | HyperfiniteLengthCategoriesPartII 1.1 | yes, accepted design on the board | yes | (a) ≼_g, ≺_g, ≤ₐ_g, =ₐ_g at s_g; (b) their laws |
| 1.1 | HyperfiniteLengthCategoriesPartIII 4.16 | yes, accepted design on the board | yes | (c) copi; (d) copi f(ΠU) = ⋁ f_i(U_i) |
| 1.2 | RestrictionToSynchronizedIntervalsPartIII 5.16 | yes, open head | yes | marquees, hub, act, wheel, enter injective, spread, (c) dim and height of spread, spread ⊥ = ⊥ |
| 1.2 | RestrictionToSynchronizedIntervalsPartIII 5.17 | yes, open head | yes | (a) cursor(1) = base, the Pass rules, logSize ≈ 0 on G-moderate naturals; (b) links bijective for x + y ≈ w; (c) enter∘vx; (d) torsion-free sections |
| 1.2 | RestrictionToSynchronizedIntervalsPartIII 5.18 | yes, open head | yes | (a) reach, parcel, the membership rule; (b) full cuts, exact length, splice; (c) ports, rows, cues, ad, notch; (d) the dial and the dial theorem |
| 1.2 | RestrictionSpacesOfStationsPartII §1.1 | yes, open head | yes | widths, live slots, floorWide, slotCap, loft, d; (b) the gaps among them; (c) live slots: μ_s a width below floorWide, s′ ≤ s live |
| 1.2 | RestrictionSpacesOfStationsPartII §3.9 | yes, open head | yes | ColdPage (1), (3), (4), (5), (7), (8), (9) |
| 1.2 | RestrictionSpacesOfStationsPartII §3.16 | yes, open head | yes | (a) Pages, the nine classes |
| 1.2 | RestrictionSpacesOfStationsPartII §5.19 | yes, open head | yes | (a) plus slots; PlusPage (1)–(3) |
| 1.2 | RestrictionSpacesOfStationsPartIII §1.4 | yes, open head | yes | (a) br(s, 0) = 0, ver(s, 1) = id; (b) br(s, b·A) = ver(s, scalar b)∘br(s, A), bijective for b ≠ 0 |
| 1.2 | HyperfiniteLengthCategoriesPartIII 2.8 | yes, accepted design on the board | yes | (a) monotonicity of D; (b) D(U ⊔ V, W) = D(U, V ⊔ W) + D(V, W) |
| 1.2 | HyperfiniteLengthCategoriesPartIII 3.9 | yes, accepted design on the board | yes | (a) views; (b) subobjects; (c) D = 0 iff ≤, U ≤ V with dim V ≤ dim U gives U = V; (d) hulls |
| 1.2 | HyperfiniteLengthCategoriesPartIII 3.14 | yes, accepted design on the board | yes | (b) D(f(U), f(V)) ≤ D(U, V), equality for injective f |
| 1.3 | RestrictionToSynchronizedIntervalsPartIII 1.7 | yes, open head | yes | (a) first clause, the discrete mean value for a legal F and G-moderate n > 0; (d) function types and testable maps at a pocket scale |
| 1.3 | RestrictionToSynchronizedIntervalsPartIII 5.18 | yes, open head | yes | (a) reach, parcel, the membership rule; (b) full cuts, exact length, splice; (c) ports, rows, cues, ad, notch; (d) the dial and the dial theorem |
| 1.3 | RestrictionSpacesOfStations §1.7 | yes, open head | yes | (c) G ≤ sharp, r < h < G, bar moderate at r, 1 ≺_v(u) bar, T⁴ ≺_v(sharp) n, the flag roomy |
| 1.3 | RestrictionSpacesOfStationsPartII §1.1 | yes, open head | yes | widths, live slots, floorWide, slotCap, loft, d; (b) the gaps among them; (c) live slots: μ_s a width below floorWide, s′ ≤ s live |
| 1.3 | RestrictionSpacesOfStationsPartII §1.2 | yes, open head | yes | mat, branch families, vert, natMat, logSize, ht, htB, price, priceB, OK, OkB, CheapB, Pass; (c) their laws |
| 1.3 | RestrictionSpacesOfStationsPartII §3.9 | yes, open head | yes | ColdPage (1), (3), (4), (5), (7), (8), (9) |
| 1.3 | RestrictionSpacesOfStationsPartII §3.16 | yes, open head | yes | (a) Pages, the nine classes |
| 1.3 | RestrictionSpacesOfStationsPartII §5.19 | yes, open head | yes | (a) plus slots; PlusPage (1)–(3) |
| 1.3 | HyperfiniteLengthCategories 2.5 | yes, accepted design on the board | yes | transfer |
| 1.3 | HyperfiniteLengthCategoriesPartII 1.2 | yes, accepted design on the board | yes | the horizon, scales, v(G), of(x), moderate and tiny elements |
| 1.3 | HyperfiniteLengthCategoriesPartIII 3.9 | yes, accepted design on the board | yes | (a) views; (b) subobjects; (c) D = 0 iff ≤, U ≤ V with dim V ≤ dim U gives U = V; (d) hulls |
| 2.4 | RestrictionSpacesOfStations §1.5 | yes, open head | yes | station fields Galois; Gal internally finite and nonempty; dg; Arch K the ring maps K → ℂ |
| 2.4 | RestrictionSpacesOfStations §1.7 | yes, open head | yes | (c) G ≤ sharp, r < h < G, bar moderate at r, 1 ≺_v(u) bar, T⁴ ≺_v(sharp) n, the flag roomy |
| 2.4 | RestrictionSpacesOfStationsPartII §1.2 | yes, open head | yes | mat, branch families, vert, natMat, logSize, ht, htB, price, priceB, OK, OkB, CheapB, Pass; (c) their laws |
| 2.4 | HyperfiniteLengthCategories 2.5 | yes, accepted design on the board | yes | transfer |
| 2.5 | RestrictionToSynchronizedIntervalsPartIII 1.3 | yes, open head | yes | (a) Z_G acts on elements and maps, f(a·x) = a·f(x); (b) torsion-free objects |
| 2.5 | RestrictionToSynchronizedIntervalsPartIII 3.12 | yes, open head | yes | forks (a, b, z), samples(k) = 4k + 4, fork-ready, (b) the descent |
| 2.5 | RestrictionToSynchronizedIntervalsPartIII 3.13 | yes, open head | yes | (a) a legal ℤˢ-module structure is scalar(X, ·) on Z_G |
| 2.5 | RestrictionToSynchronizedIntervalsPartIII 4.15 | yes, open head | yes | (a) depth, the 8(depth + 1) paddles; (b) x ↦ act(x·1); (d) loaded |
| 2.5 | RestrictionToSynchronizedIntervalsPartIII 5.16 | yes, open head | yes | marquees, hub, act, wheel, enter injective, spread, (c) dim and height of spread, spread ⊥ = ⊥ |
| 2.5 | RestrictionToSynchronizedIntervalsPartIII 5.17 | yes, open head | yes | (a) cursor(1) = base, the Pass rules, logSize ≈ 0 on G-moderate naturals; (b) links bijective for x + y ≈ w; (c) enter∘vx; (d) torsion-free sections |
| 2.5 | RestrictionToSynchronizedIntervalsPartIII 5.18 | yes, open head | yes | (a) reach, parcel, the membership rule; (b) full cuts, exact length, splice; (c) ports, rows, cues, ad, notch; (d) the dial and the dial theorem |
| 2.5 | RestrictionSpacesOfStations §1.7 | yes, open head | yes | (c) G ≤ sharp, r < h < G, bar moderate at r, 1 ≺_v(u) bar, T⁴ ≺_v(sharp) n, the flag roomy |
| 2.5 | RestrictionSpacesOfStationsPartII §1.1 | yes, open head | yes | widths, live slots, floorWide, slotCap, loft, d; (b) the gaps among them; (c) live slots: μ_s a width below floorWide, s′ ≤ s live |
| 2.5 | RestrictionSpacesOfStationsPartII §1.2 | yes, open head | yes | mat, branch families, vert, natMat, logSize, ht, htB, price, priceB, OK, OkB, CheapB, Pass; (c) their laws |
| 2.5 | RestrictionSpacesOfStationsPartII §2.7 | yes, open head | yes | the printing: vx, ev, br, resX, ver |
| 2.5 | RestrictionSpacesOfStationsPartII §3.9 | yes, open head | yes | ColdPage (1), (3), (4), (5), (7), (8), (9) |
| 2.5 | RestrictionSpacesOfStationsPartII §3.16 | yes, open head | yes | (a) Pages, the nine classes |
| 2.5 | RestrictionSpacesOfStationsPartIII §1.4 | yes, open head | yes | (a) br(s, 0) = 0, ver(s, 1) = id; (b) br(s, b·A) = ver(s, scalar b)∘br(s, A), bijective for b ≠ 0 |
| 2.5 | VerticalFluxReduction 1.1 | yes, accepted design on the board | yes | (a) Z_G; (b) scalar(X, a), natural in X |
| 2.5 | HyperfiniteLengthCategoriesPartII 1.2 | yes, accepted design on the board | yes | the horizon, scales, v(G), of(x), moderate and tiny elements |
| 2.6 | RestrictionToSynchronizedIntervalsPartIII 3.12 | yes, open head | yes | forks (a, b, z), samples(k) = 4k + 4, fork-ready, (b) the descent |
| 2.6 | RestrictionToSynchronizedIntervalsPartIII 5.17 | yes, open head | yes | (a) cursor(1) = base, the Pass rules, logSize ≈ 0 on G-moderate naturals; (b) links bijective for x + y ≈ w; (c) enter∘vx; (d) torsion-free sections |
| 2.6 | RestrictionToSynchronizedIntervalsPartIII 5.18 | yes, open head | yes | (a) reach, parcel, the membership rule; (b) full cuts, exact length, splice; (c) ports, rows, cues, ad, notch; (d) the dial and the dial theorem |
| 2.6 | RestrictionSpacesOfStationsPartII §1.1 | yes, open head | yes | widths, live slots, floorWide, slotCap, loft, d; (b) the gaps among them; (c) live slots: μ_s a width below floorWide, s′ ≤ s live |
| 2.6 | RestrictionSpacesOfStationsPartII §1.2 | yes, open head | yes | mat, branch families, vert, natMat, logSize, ht, htB, price, priceB, OK, OkB, CheapB, Pass; (c) their laws |
| 2.6 | RestrictionSpacesOfStationsPartII §3.16 | yes, open head | yes | (a) Pages, the nine classes |
| 2.6 | RestrictionSpacesOfStationsPartII §5.19 | yes, open head | yes | (a) plus slots; PlusPage (1)–(3) |
| 2.6 | RestrictionSpacesOfStationsPartIII §1.1 | yes, open head | yes | (a) scalar(c), ht(scalar c) = home(c)/n; (b) clearing a branch family |
| 2.6 | RestrictionSpacesOfStationsPartIII §1.4 | yes, open head | yes | (a) br(s, 0) = 0, ver(s, 1) = id; (b) br(s, b·A) = ver(s, scalar b)∘br(s, A), bijective for b ≠ 0 |
| 2.6 | HyperfiniteLengthCategoriesPartIII 3.9 | yes, accepted design on the board | yes | (a) views; (b) subobjects; (c) D = 0 iff ≤, U ≤ V with dim V ≤ dim U gives U = V; (d) hulls |
| 2.6 | HyperfiniteLengthCategoriesPartIII 3.13 | yes, accepted design on the board | yes | (a) injective, surjective, bijective maps and dimensions |
| 2.6 | HyperfiniteLengthCategoriesPartIII 3.14 | yes, accepted design on the board | yes | (b) D(f(U), f(V)) ≤ D(U, V), equality for injective f |
| 3.7 | RestrictionSpacesOfStations §5.19 | yes, open head | yes | (a) heights add on products; (c) height zero kept by meets and joins |
| 3.7 | RestrictionSpacesOfStationsPartII §1.1 | yes, open head | yes | widths, live slots, floorWide, slotCap, loft, d; (b) the gaps among them; (c) live slots: μ_s a width below floorWide, s′ ≤ s live |
| 3.7 | RestrictionSpacesOfStationsPartII §1.4 | yes, open head | yes | track, den, V(x), X(s) |
| 3.7 | RestrictionSpacesOfStationsPartII §2.7 | yes, open head | yes | the printing: vx, ev, br, resX, ver |
| 3.7 | RestrictionSpacesOfStationsPartII §3.8 | yes, open head | yes | SectionPage (2), (4), (5), (9) |
| 3.7 | RestrictionSpacesOfStationsPartII §3.9 | yes, open head | yes | ColdPage (1), (3), (4), (5), (7), (8), (9) |
| 3.7 | RestrictionSpacesOfStationsPartII §3.13 | yes, open head | yes | MM as the zone of the preimage of graph br(s, A) |
| 3.7 | RestrictionSpacesOfStationsPartII §3.16 | yes, open head | yes | (a) Pages, the nine classes |
| 3.7 | RestrictionSpacesOfStationsPartIII §1.3 | yes, open head | yes | (a) vx(view a) = view(track(A)a); (c) x ≲_G y gives v(x) ≤ v(y) |
| 3.7 | RestrictionSpacesOfStationsPartIII §1.4 | yes, open head | yes | (a) br(s, 0) = 0, ver(s, 1) = id; (b) br(s, b·A) = ver(s, scalar b)∘br(s, A), bijective for b ≠ 0 |
| 3.7 | RestrictionSpacesOfStationsPartIII §1.5 | yes, open head | yes | (b) resX(s, t) surjective; (d) dim X(s) = unit·res μ_s |
| 3.7 | HyperfiniteLengthCategoriesPartII 2.6 | yes, accepted design on the board | yes | (b) res: moderate x to its residue, every other x to 0; res x = res y iff x =ₐ y |
| 3.7 | HyperfiniteLengthCategoriesPartIII 2.5 | yes, accepted design on the board | yes | pins |
| 3.7 | HyperfiniteLengthCategoriesPartIII 3.9 | yes, accepted design on the board | yes | (a) views; (b) subobjects; (c) D = 0 iff ≤, U ≤ V with dim V ≤ dim U gives U = V; (d) hulls |
| 3.7 | HyperfiniteLengthCategoriesPartIII 3.13 | yes, accepted design on the board | yes | (a) injective, surjective, bijective maps and dimensions |
| 3.8 | RestrictionSpacesOfStations §1.6 | yes, open head | yes | slots (t > 0, b ≤ 2a), ℓ, μ, ν, self, the order, Mod_g; (b) 0 < ℓ < 1 |
| 3.8 | RestrictionSpacesOfStationsPartII §1.1 | yes, open head | yes | widths, live slots, floorWide, slotCap, loft, d; (b) the gaps among them; (c) live slots: μ_s a width below floorWide, s′ ≤ s live |
| 3.8 | RestrictionSpacesOfStationsPartII §3.16 | yes, open head | yes | (a) Pages, the nine classes |
| 3.8 | HyperfiniteLengthCategories 2.5 | yes, accepted design on the board | yes | transfer |
| 3.8 | HyperfiniteLengthCategoriesPartII 1.1 | yes, accepted design on the board | yes | (a) ≼_g, ≺_g, ≤ₐ_g, =ₐ_g at s_g; (b) their laws |
| 3.8 | HyperfiniteLengthCategoriesPartII 1.2 | yes, accepted design on the board | yes | the horizon, scales, v(G), of(x), moderate and tiny elements |
| 3.9 | RestrictionSpacesOfStations §1.6 | yes, open head | yes | slots (t > 0, b ≤ 2a), ℓ, μ, ν, self, the order, Mod_g; (b) 0 < ℓ < 1 |
| 3.9 | RestrictionSpacesOfStationsPartII §1.1 | yes, open head | yes | widths, live slots, floorWide, slotCap, loft, d; (b) the gaps among them; (c) live slots: μ_s a width below floorWide, s′ ≤ s live |
| 3.9 | RestrictionSpacesOfStationsPartII §5.19 | yes, open head | yes | (a) plus slots; PlusPage (1)–(3) |
| 3.9 | HyperfiniteLengthCategories 2.5 | yes, accepted design on the board | yes | transfer |
| 3.9 | HyperfiniteLengthCategoriesPartII 1.2 | yes, accepted design on the board | yes | the horizon, scales, v(G), of(x), moderate and tiny elements |
| 3.9 | HyperfiniteLengthCategoriesPartII 2.6 | yes, accepted design on the board | yes | (b) res: moderate x to its residue, every other x to 0; res x = res y iff x =ₐ y |
| 3.10 | RestrictionToSynchronizedIntervalsPartIII 5.18 | yes, open head | yes | (a) reach, parcel, the membership rule; (b) full cuts, exact length, splice; (c) ports, rows, cues, ad, notch; (d) the dial and the dial theorem |
| 3.10 | RestrictionSpacesOfStations §1.7 | yes, open head | yes | (c) G ≤ sharp, r < h < G, bar moderate at r, 1 ≺_v(u) bar, T⁴ ≺_v(sharp) n, the flag roomy |
| 3.10 | RestrictionSpacesOfStationsPartII §1.1 | yes, open head | yes | widths, live slots, floorWide, slotCap, loft, d; (b) the gaps among them; (c) live slots: μ_s a width below floorWide, s′ ≤ s live |
| 3.10 | RestrictionSpacesOfStationsPartII §3.8 | yes, open head | yes | SectionPage (2), (4), (5), (9) |
| 3.10 | RestrictionSpacesOfStationsPartII §3.9 | yes, open head | yes | ColdPage (1), (3), (4), (5), (7), (8), (9) |
| 3.10 | RestrictionSpacesOfStationsPartII §3.16 | yes, open head | yes | (a) Pages, the nine classes |
| 3.10 | RestrictionSpacesOfStationsPartII §5.19 | yes, open head | yes | (a) plus slots; PlusPage (1)–(3) |
| 3.10 | HyperfiniteLengthCategoriesPartII 1.2 | yes, accepted design on the board | yes | the horizon, scales, v(G), of(x), moderate and tiny elements |
| 3.10 | HyperfiniteLengthCategoriesPartIII 3.9 | yes, accepted design on the board | yes | (a) views; (b) subobjects; (c) D = 0 iff ≤, U ≤ V with dim V ≤ dim U gives U = V; (d) hulls |
| 3.10 | HyperfiniteLengthCategoriesPartIII 3.13 | yes, accepted design on the board | yes | (a) injective, surjective, bijective maps and dimensions |
| 3.10 | HyperfiniteLengthCategoriesPartIII 3.14 | yes, accepted design on the board | yes | (b) D(f(U), f(V)) ≤ D(U, V), equality for injective f |
| 4.11 | RestrictionToSynchronizedIntervalsPartIII 4.15 | yes, open head | yes | (a) depth, the 8(depth + 1) paddles; (b) x ↦ act(x·1); (d) loaded |
| 4.11 | RestrictionToSynchronizedIntervalsPartIII 5.16 | yes, open head | yes | marquees, hub, act, wheel, enter injective, spread, (c) dim and height of spread, spread ⊥ = ⊥ |
| 4.11 | RestrictionToSynchronizedIntervalsPartIII 5.18 | yes, open head | yes | (a) reach, parcel, the membership rule; (b) full cuts, exact length, splice; (c) ports, rows, cues, ad, notch; (d) the dial and the dial theorem |
| 4.11 | RestrictionSpacesOfStationsPartII §1.1 | yes, open head | yes | widths, live slots, floorWide, slotCap, loft, d; (b) the gaps among them; (c) live slots: μ_s a width below floorWide, s′ ≤ s live |
| 4.11 | RestrictionSpacesOfStationsPartII §2.7 | yes, open head | yes | the printing: vx, ev, br, resX, ver |
| 4.11 | RestrictionSpacesOfStationsPartII §3.16 | yes, open head | yes | (a) Pages, the nine classes |
| 4.11 | RestrictionSpacesOfStationsPartII §5.19 | yes, open head | yes | (a) plus slots; PlusPage (1)–(3) |
| 4.11 | ExtractionOfGaussianFlags §1.1 | yes, open head | yes | (a) powers X^I, U^I, f^I |
| 4.11 | HyperfiniteLengthCategories 3.6 | yes, accepted design on the board | yes | internal finiteness, [n], standard finite types |
| 4.11 | HyperfiniteLengthCategories 4.9 | yes, accepted design on the board | yes | legal families |
| 4.11 | HyperfiniteLengthCategories 4.11 | yes, accepted design on the board | yes | closure rules of legality |
| 4.12 | RestrictionToSynchronizedIntervalsPartIII 5.18 | yes, open head | yes | (a) reach, parcel, the membership rule; (b) full cuts, exact length, splice; (c) ports, rows, cues, ad, notch; (d) the dial and the dial theorem |
| 4.12 | RestrictionSpacesOfStationsPartII §3.8 | yes, open head | yes | SectionPage (2), (4), (5), (9) |
| 4.12 | RestrictionSpacesOfStationsPartII §3.16 | yes, open head | yes | (a) Pages, the nine classes |
| 4.12 | RestrictionSpacesOfStationsPartII §5.19 | yes, open head | yes | (a) plus slots; PlusPage (1)–(3) |
| 4.13 | RestrictionToSynchronizedIntervalsPartIII 5.16 | yes, open head | yes | marquees, hub, act, wheel, enter injective, spread, (c) dim and height of spread, spread ⊥ = ⊥ |
| 4.13 | RestrictionToSynchronizedIntervalsPartIII 5.18 | yes, open head | yes | (a) reach, parcel, the membership rule; (b) full cuts, exact length, splice; (c) ports, rows, cues, ad, notch; (d) the dial and the dial theorem |
| 4.13 | RestrictionSpacesOfStations §3.13 | yes, open head | yes | (b) whole objects, byMap carries a subobject to the subobject of the image zone |
| 4.13 | RestrictionSpacesOfStationsPartII §1.1 | yes, open head | yes | widths, live slots, floorWide, slotCap, loft, d; (b) the gaps among them; (c) live slots: μ_s a width below floorWide, s′ ≤ s live |
| 4.13 | RestrictionSpacesOfStationsPartII §3.16 | yes, open head | yes | (a) Pages, the nine classes |
| 4.13 | RestrictionSpacesOfStationsPartII §5.19 | yes, open head | yes | (a) plus slots; PlusPage (1)–(3) |
| 4.13 | RestrictionSpacesOfStationsPartIII §2.7 | yes, open head | yes | (a) integer grid; (b) strut; (c) grid actions |
| 4.13 | RestrictionSpacesOfStationsPartIII §2.10 | yes, open head | yes | restrict as a hull, mass, Sync (1)–(6), RadixSync |
| 4.13 | InterpolationAtRetainedPlacesPartIII §1.1 | yes, open head | yes | the integer table table(A) |
| 4.14 | RestrictionToSynchronizedIntervalsPartIII 5.16 | yes, open head | yes | marquees, hub, act, wheel, enter injective, spread, (c) dim and height of spread, spread ⊥ = ⊥ |
| 4.14 | RestrictionToSynchronizedIntervalsPartIII 5.17 | yes, open head | yes | (a) cursor(1) = base, the Pass rules, logSize ≈ 0 on G-moderate naturals; (b) links bijective for x + y ≈ w; (c) enter∘vx; (d) torsion-free sections |
| 4.14 | RestrictionToSynchronizedIntervalsPartIII 5.18 | yes, open head | yes | (a) reach, parcel, the membership rule; (b) full cuts, exact length, splice; (c) ports, rows, cues, ad, notch; (d) the dial and the dial theorem |
| 4.14 | RestrictionSpacesOfStations §5.19 | yes, open head | yes | (a) heights add on products; (c) height zero kept by meets and joins |
| 4.14 | RestrictionSpacesOfStationsPartII §1.1 | yes, open head | yes | widths, live slots, floorWide, slotCap, loft, d; (b) the gaps among them; (c) live slots: μ_s a width below floorWide, s′ ≤ s live |
| 4.14 | RestrictionSpacesOfStationsPartII §2.7 | yes, open head | yes | the printing: vx, ev, br, resX, ver |
| 4.14 | RestrictionSpacesOfStationsPartII §3.8 | yes, open head | yes | SectionPage (2), (4), (5), (9) |
| 4.14 | RestrictionSpacesOfStationsPartII §3.9 | yes, open head | yes | ColdPage (1), (3), (4), (5), (7), (8), (9) |
| 4.14 | RestrictionSpacesOfStationsPartII §3.16 | yes, open head | yes | (a) Pages, the nine classes |
| 4.14 | RestrictionSpacesOfStationsPartIII §1.4 | yes, open head | yes | (a) br(s, 0) = 0, ver(s, 1) = id; (b) br(s, b·A) = ver(s, scalar b)∘br(s, A), bijective for b ≠ 0 |
| 4.14 | RestrictionSpacesOfStationsPartIII §2.8 | yes, open head | yes | emitCols as a copair, maskCols, bill |
| 4.14 | RestrictionSpacesOfStationsPartIII §2.9 | yes, open head | yes | (a) Quota, quotes; (b) clients, carts; (c) costCart; (e) clients are live, wide when roomy |
| 4.14 | RestrictionSpacesOfStationsPartIII §2.10 | yes, open head | yes | restrict as a hull, mass, Sync (1)–(6), RadixSync |
| 4.14 | ExtractionOfGaussianFlags §1.1 | yes, open head | yes | (a) powers X^I, U^I, f^I |
| 4.14 | HyperfiniteLengthCategoriesPartIII 3.12 | yes, accepted design on the board | yes | maps, images, preimages, kernels |
| 4.14 | HyperfiniteLengthCategoriesPartIII 3.13 | yes, accepted design on the board | yes | (a) injective, surjective, bijective maps and dimensions |
| 5.15 | RestrictionToSynchronizedIntervals 4.12 | yes, open head | yes | (a) pocket scale: 1 ≺_v(G) log H |
| 5.15 | RestrictionToSynchronizedIntervalsPartIII 1.7 | yes, open head | yes | (a) first clause, the discrete mean value for a legal F and G-moderate n > 0; (d) function types and testable maps at a pocket scale |
| 5.15 | RestrictionToSynchronizedIntervalsPartIII 2.11 | yes, open head | yes | b_k, w_k, shots, coins, steps(k); ready at G |
| 5.15 | RestrictionToSynchronizedIntervalsPartIII 3.12 | yes, open head | yes | forks (a, b, z), samples(k) = 4k + 4, fork-ready, (b) the descent |
| 5.15 | RestrictionToSynchronizedIntervalsPartIII 4.15 | yes, open head | yes | (a) depth, the 8(depth + 1) paddles; (b) x ↦ act(x·1); (d) loaded |
| 5.15 | RestrictionToSynchronizedIntervalsPartIII 5.18 | yes, open head | yes | (a) reach, parcel, the membership rule; (b) full cuts, exact length, splice; (c) ports, rows, cues, ad, notch; (d) the dial and the dial theorem |
| 5.15 | RestrictionSpacesOfStations §1.5 | yes, open head | yes | station fields Galois; Gal internally finite and nonempty; dg; Arch K the ring maps K → ℂ |
| 5.15 | RestrictionSpacesOfStations §1.7 | yes, open head | yes | (c) G ≤ sharp, r < h < G, bar moderate at r, 1 ≺_v(u) bar, T⁴ ≺_v(sharp) n, the flag roomy |
| 5.15 | RestrictionSpacesOfStationsPartII §1.3 | yes, open head | yes | (a) coords = L × arch(k) |
| 5.15 | InterpolationAtRetainedPlacesPartII §1.9 | yes, open head | yes | logUnit(n) = ⌊n/log 2⌋, base(n) = 2^logUnit(n), Canopy |
| 5.15 | HyperfiniteLengthCategories 2.5 | yes, accepted design on the board | yes | transfer |
| 5.15 | HyperfiniteLengthCategoriesPartII 1.2 | yes, accepted design on the board | yes | the horizon, scales, v(G), of(x), moderate and tiny elements |
| 5.15 | HyperfiniteLengthCategoriesPartII 2.7 | yes, accepted design on the board | yes | (d) small types |
| 5.15 | HyperfiniteLengthCategoriesPartII 5.14 | yes, accepted design on the board | yes | (a) exponential gaps, 1/2 ≤ log 2 ≤ 1; (b) Qbits_i = 2^(idx^(i+1)); (c) the horizon exponent; (d) Slackbits, Slack |
| 5.16 | HyperfiniteLengthCategoriesPartII 1.1 | yes, accepted design on the board | yes | (a) ≼_g, ≺_g, ≤ₐ_g, =ₐ_g at s_g; (b) their laws |
| 5.16 | HyperfiniteLengthCategoriesPartII 1.2 | yes, accepted design on the board | yes | the horizon, scales, v(G), of(x), moderate and tiny elements |
| 5.16 | HyperfiniteLengthCategoriesPartII 5.14 | yes, accepted design on the board | yes | (a) exponential gaps, 1/2 ≤ log 2 ≤ 1; (b) Qbits_i = 2^(idx^(i+1)); (c) the horizon exponent; (d) Slackbits, Slack |
| 5.16 | HyperfiniteLengthCategoriesPartV 1.1 | yes, accepted design on the board | yes | (c) precision, ceiling, low scales, thin elements |

## The mechanical checks

The dependency check, with this roadmap movable in the merge order:

    depcheck: 173 roadmaps, 1013 edges, 0 problem(s)

No UPWARD and no CYCLE line. The section check (pull-request numbers written without their sign):

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ExtractionOfGaussianFlags (9330 at 33b19a5); InterpolationAtRetainedPlacesPartII (9347 at a2333eb); RestrictionSpacesOfStations (9131 at cbeab32); RestrictionSpacesOfStationsPartII (9230 at c369113); RestrictionSpacesOfStationsPartIII (9112 at cd41dea); InterpolationAtRetainedPlacesPartIII (9349 at b7018da)
    sections: 0 finding(s) against d42a74f04bcc (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

The second line is no finding because the check does not read the citations of S01, not because it read them. On a scratch copy with the sign added to the 66 citations of S01 it prints the same two lines with "RestrictionToSynchronizedIntervalsPartIII (9483 at 538a9fc)" and "RestrictionToSynchronizedIntervals (9486 at 25ea784)" added to the first, and again "0 finding(s)".

The pull request changes only the folder of the package (README.md, Suggested.lean, additions.json, metadata.toml, sources.toml and two reports); additions.json holds no addition, and the README states no gap. No Lean was run in this pass: the file declares nothing, so there is no elaborated signature to compare.

## Verified sound

- Declarations read: 0 (the file declares none); the module docstring's four entries were compared with 1.3, 2.6, 4.12 with 4.13(c), and 4.14(d), and each names the carriers it lacks. The two statable clauses 2.4(a′) and 2.4(c′) are pointwise facts about functions on a type, not headlines; the docstring says so. No `set_option`, no `lemma`, no sorry'd data, one `import Mathlib.<Module>` line.
- Targets read: 16 sections with every lettered clause, every route and all 53 Checks; every line of the README and of `Suggested.lean`.
- Library comparison: the ten files of OAI26lib that the Locators name were read whole at commit 25d68c0, and the hypotheses of each named declaration set beside the README's clause (Echo for 1.1–1.3, Ribbon for 2.4, Harp for 2.5–2.6, MM for 3.7, Peer for 3.8, Bench for 3.9–3.10, Rig for 4.11–4.13, Sleeve for 4.14, Trim for 5.15, ScaleOracle for 5.16), with the default stamp of RankCircuits/Square/Stamp.lean for 3.9(b). No clause asks less or claims more than its declaration.
- Locators verified: 23 of 23. The 16 Locator lines against the files; OAI26TSF Theorem 17.15 (p. 467), Definition 17.16 and Theorem 17.17 (p. 472), Definition 18.1 (p. 476), Definition 18.9 (p. 489) and the proof of Theorem 18.10 (p. 490, where the mesh denominator is said to be infinite); OAI26BSD Definition 3.62 (p. 85). The printed page numbers were read from the running heads.
- Checks tested: 53 recomputed; none false, none vacuous. One clause of one Check claims more than is shown (C02).
- Sibling citations checked: 165 on needs lines (table above), and the prose citations of the Conventions, of "Words with two meanings" and of Scope and ownership against the same texts (among them InterpolationAtRetainedPlacesPartIII §5.25, which defines the contract Guard under the heading of the cold contract; RestrictionSpacesOfStationsPartIII §§1.6 and 2.11; RestrictionToSynchronizedIntervalsPartIII §§1.2, 2.11, 3.12(b) and 4.15(d)).
- Pinned declarations: `Function.invFun`, `Function.leftInverse_invFun`, `Nat.floor_le`, `Nat.lt_floor_add_one`, `Nat.le_ceil`, `Nat.ceil_lt_add_one`, `Real.log_le_sub_one_of_pos`, `Real.log_le_self`, `Real.log_nonneg`, `NumberField.Embeddings.card`, `IsGalois.card_aut_eq_finrank`, `Nat.pow_log_le_self`, `Fintype.equivFin` are in the Mathlib files the contracts name, with the statements the README gives; `Nat.mod_mod`, `Nat.mod_mod_of_dvd` and `Nat.testBit_eq_decide_div_mod_eq` are in Lean core at the pinned toolchain; the module `TauCeti.CategoryTheory.Abelian.HaradaSai` exists at the pinned Tau Ceti.
- Ownership: jingles, voices, bit matrices of a ribbon, the guard menu, attuned cuts and the probe law are stated by no roadmap on main and by no open pull request (searched by object). On the board only the design of RestrictionToSynchronizedIntervalsPartVII restates 3.7 and 3.8, as round 1 recorded.
- Merge order: every roadmap on a needs line is earlier than this one (RestrictionToSynchronizedIntervalsPartIII is the line before it); Parts VI, VII and VIII and the three end goals are named as consumers only.
- Wording: no process words, no pull-request numbers and no machine paths in the README or the docstring; sources cited by printed number and page, the library by file and declaration name.
- Fidelity to the filed text (board issue 42330): §§1–17 were compared with 1.1–5.16 and "What the manuscripts state", statement by statement, status by status and citation by citation, with the Scope, Statuses, Conventions and "Owned elsewhere" paragraphs and the paragraph on why it matters. The two places where the filed text says "finite" for the mesh and the guard menu are carried as corrected after round 1, pass b, F01, and I checked that correction above; the default slot of the filed §9(b) is named precisely; 2.4(a′), 2.4(c′), 3.8(a′), the Checks and the tables of the Conventions are additions and were reviewed as such.

Filed text: 17 sections compared; departures: none

## Not verifiable

- HyperfiniteLengthCategories and its Parts II, III and V and VerticalFluxReduction are neither on main nor in an open pull request: their 86 citations on needs lines and in Dependencies paragraphs were read against the accepted designs on the board (the ids and what each section states agree), and the section check cannot read them in either form. When these roadmaps reach the roadmap repository their citations need the sign, as S01 asks for the two that have.
- That the collection's Lean development proves the named declarations: the ten files were read as text, nothing was built.
- Whether plates with unit = 0 satisfy the nine pages (the degenerate case named in C02): no supplier section settles it.

## Questions for the author

- none

## Source issues

- none

## For the human reviewers

- **Licence.** The filed text (board issue 42330, its last field) says the repository openai/math carries the Apache-2.0 text with the copyright placeholder unfilled and that the restated Lean files carry no copyright line; `sources.toml` records the three sources as `author-page`. I did not open the licence file.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "f3c982d057ff89961fc7ec871e21be4cb4908e7a", "job": "RT-RestrictionToSynchronizedIntervalsPartIV~2a", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x71"} -->
