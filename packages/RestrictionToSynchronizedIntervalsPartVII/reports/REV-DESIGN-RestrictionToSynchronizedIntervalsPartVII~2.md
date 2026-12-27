<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/47388#issuecomment-8110978329 -->
Review (claude) of 0ec6d34

Verdict: accepted

**Source independence:** 39 passages compared with 3 sources (10 manuscript locators and the docstrings and signatures of 33 library files), none shared beyond formulas; largest share OAI26lib, 29 of 39 locators; contents compared with OAI26lib: the folder has no table of contents, sections 1.1–5.25 correspond to its files as the filed text fixes them, and Layer 0 gathers 17 files of four folders by the part that owns them: independent.

**Research link:** the rolling family with its soundness, the mesh law, the gain law and the upgrade are hypotheses of the arrangement theorem that the collection's formal proofs on zeros of L-functions and ranks of elliptic curves over ℚ apply (OpenAI 2026: OAI26BSD Theorems 3.40 and 3.80, OAI26TSF Theorem 16.13); rests on the README's Summary and those locators.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): every headline target is carried only by the OpenAI mathematics collection (openai/math at commit 25d68c0, Lean folder EllipticRank/Rebase and two unrefereed preprints of 2026, read here), which meets the tests of published mathematics, personal mathematics, and importance and fit; the field is mathematics (arithmetic geometry through nonstandard length categories).

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** The three findings of the first round are repaired, and the new Layer 0 (0.26–0.29) states what the formal library proves: I compared every clause of the four new sections, and every statement of the fifteen sampled sections, with the declarations they name, and found the hypotheses, quantifiers and conclusions in agreement. No statement is false or unsupported, every supplier citation the repair added or kept resolves to a section that states what is used, and the filed text is carried without departure. Accepted; two small corrections and two format notes, none blocking.

## Repairs of the first round

- **F01 (the seven statements planned for a Layer 0 were not in the README): repaired.** The README now has "## Layer 0: graph masks, rows, flights, the sky, lengths of bindings and fluency" with 0.26–0.29, each opening with its owner ("This section belongs in RestrictionToSynchronizedIntervalsPartIV, Layer 3 …", "… PartVI, Layer 1 …", "… PartVI, Layer 2 …", "… PartII, Layer 4 …"), and the plan has four `gaps` entries, all with this roadmap as supplier, each used by a `gap:` prerequisite and none undeclared. The three entries for Part V left the plan because Part V is now an accepted design in the board's merge order on its main branch (lines 650 and 651 there hold RestrictionToSynchronizedIntervalsPartIII and RestrictionToSynchronizedIntervalsPartV); I opened that design and checked the citations below. The Summary now says of Parts II, IV and VI that their statements "are stated in Layer 0, in sections that say where they belong"; no sentence says that those parts state them today.
- **F02 (the Check "The clamp" of 1.2 called ledge moderate at basic): repaired.** The Check now reads "ledge = v(mid(basic, mid(basic, bigger))) is the value of a scale below bigger, so ledge and 2·ledge are moderate at bigger, which is d as z is roomy". RestrictionSpacesOfStationsPartII §1.1 defines ledge by exactly that formula. No other sentence calls ledge or loft moderate at basic.
- **F03 (a filed citation re-pointed to Part V §2.7): repaired.** The route of 1.2(a) reads "restrict(T, x) being the hull (T ⊓ v(x)) ⊔ den with den = ⊥ (RestrictionSpacesOfStationsPartIII §2.10)", and so do the routes of 3.17(c) and 4.19(d).
- The three small corrections were applied: the route of 4.24(d) derives CheapB(A) before the peer step (the library's proof does the same, by the cheapness of a family bought at a client with wide y); "Formal statements" says that no headline theorem is statable at the pins and names the missing carriers; 4.21(d) takes ℓ_s ≤ log 2 from b ≤ 2a in the definition of a stamp.

## C01 — The route of 0.27(e) says the leakage "does not increase" along the sequence, where the argument needs that it does not decrease

A reader who follows the winding-down step as written cannot conclude: a quantity that does not increase and vanishes at the end of the sequence may be positive at its start, and the start is what the claim is about. In the library's proof (RB/Global.lean, winddown) the quantity is the leakage out of V of the image of U under (i-th power of the winding map)∘(i-th term); it is shown to satisfy q_i ≤ q_(i+1), it is 0 at the last index because the power of the winding map vanishes there, and so q_0 = 0. HyperfiniteLengthCategoriesPartII §4.13(e), which the route cites, has both directions ("f(i) ≤ f(i + 1) for all i < n gives f(0) ≤ f(n)").

In the route of 0.27(e), line 161, write "does not decrease along the sequence and vanishes at its end, so it vanishes at the start", and say which image is meant (that of knot₂(U, s, p) under wind₂(s, p, i·n) composed with the air map of the i-th term).

## C02 — The route of 0.27(g) rests on the library's cleared action, whose proof is in files that the section does not name

The Conventions say of a T2 route that the detailed proof is the collection's "in the files named at the section". The hardest step of Layer 0, that vertical(p, powMat(p, sepBill(s, p)))·a is in the sky for OkLocal a, is the library's sky_cleared in RB/Sky.lean, which is one line calling `cleared`; that theorem is in RB/Approx.lean, on top of cleared_line, cleared_branch and cleared_worlds in RB/Worlds.lean (which import RB/TreeZero.lean, RB/Count.lean, RB/Budget.lean and EllipticRank/Down/Pencil.lean; Approx.lean imports RankCircuits/Place/Weak.lean). None of these is in the Locator of 0.27, so a reader looking for the interpolation tree and the approximation at p that the route describes does not find them in the files named.

Add RB/Approx.lean (cleared) and RB/Worlds.lean (cleared_line, cleared_branch, cleared_worlds) to the Locator of 0.27, and to the list of Layer 0 files in the manifest's entry for the library.

## N01 — The letter n is used without introduction

In the route of 0.27(e) (wind₂(s, p, n), wind₂(s, p, k·n)) and of 3.17(a) (x + κ/n), n is the natural parameter of the settings of a station (RestrictionSpacesOfStations §1.7(c)); "Notation of z" in the Conventions does not list it. One clause there would do.

## N02 — The Check of 1.3 uses HotPage (2), which is on no line of 1.3

"The reflexive sight" uses HotPage (2) (RestrictionSpacesOfStationsPartII §3.11); the Dependencies paragraph of Layer 1, which lists what the Checks use beyond the *Needs:* lines, does not mention it.

## Adversarial table

Values computed in this review. The rows of the first round for sections the repair did not touch carry computed values and are relied on; the rows below are the new and changed statements, the sampled sections and the headline theorems.

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 0.26(b) | A = 0 | equation of (a) reads ev(s, y)(view a₂) = 0: a₁ free in v(x); height v(x) = 0, so heights agree | holds | none |
| 0.26(d), Check "Peers, computed" | bands (1, 2), (1 + ε, 2), thickness 1 | μ: log 2 against log 2 − log(1 + ε), gap ≤ ε; ν: 1/2 against 1/(1 + ε) − 1/2, gap ε/(1 + ε) ≤ ε; u = (1 + ε, 2, 1), and 2 ≤ 2(1 + ε) keeps it a stamp | peers; Check true | none |
| 0.26(d), Check on the lower bound | bands (1, 1 + ε), (1 + 2ε, 1 + 3ε) | max a = 1 + 2ε > 1 + ε = min b; μ_s = log(1 + ε) tiny, so 1 ≼ μ_s fails | no common lower slot, and not peers | none |
| 0.26(d) route | band of u | s.b − s.a = s.a(e^ℓ − 1) ≥ s.a·ℓ_s, with ℓ_s = μ_s/s.t and 1/s.a, s.t moderate | not tiny | none |
| 0.27(a), Check | ℤ/3, f = x = y = id | v − u vanishes on the diagonal; v + u at (1, 1) is 2 ≠ 0 | sign fixed | none |
| 0.27(c) | counting | dim T₂ − dim red₂(zone(T ⊓ ker row)) = 2B·mass(U)·res μ_s = dim knot₂ ≤ dim row₂(T₂) | inclusion of zones is an equality | none |
| 0.27(f) | e = 0 | verY(m, m, 1) = id; range powY = Y; unit·(B·res μ_s − 0) = dim Y (HotPage (1)) | holds | none |
| 0.27(f) | powY against changeY | powY(m, e) = verY(m, m, powMat) = changeY(twist(m, e), m)∘verY(m, twist(m, e), powMat) by HotPage (14); dim = B·unit·res μ − (cost(m) − cost(twist(m, e))) = B·unit·res μ − unit·res(fare·ν) by HotPage (22)–(23) | agrees with (f) | none |
| 0.27(g), (h) | Sub directions | liftBill(m, m′) = sepBill + gapBill(m′, m); Sub(twist(m′, gapBill(m′, m)), m) (RestrictionSpacesOfStationsPartIII §1.6(f)); A flies m → m′, the power m′ → twist, the change twist → m | consistent in 0.27, 0.28(e) and 2.8(e) | none |
| 0.27(e) route | winddown | q_i ≤ q_(i+1), q_last = 0, so q_0 = 0; "does not increase" gives nothing | step misdirected | C01 |
| 0.28(a), Check | (ℤ/4)², f second projection, U, V the factors | c = 2 = β: Im_2(Y) = 0 ≤ range f, f(U) = 0, V ⊓ range f = V; c = 1: Im_1(Y) = (2ℤ/4)² ⊄ 0 ⊕ ℤ/4 | c < β needed | none |
| 0.28(a) | (ℤ/4)², f(e₁) = 2e₂, f(e₂) = e₁, c = 1 | range f ⊇ 2Y; V ⊓ range f = ⟨2e₂⟩ = f(U) | holds | none |
| 0.28(a) route | t = β − c | D(ker f, Im_(β−c)(X)) = D(Im_c(Y), range f) + 0 = 0 | ker f ≤ Im_(β−c)(X) | none |
| 0.28(c) | masses | x·share(p, s.a, s.b) = (s.t + t.t)·ℓ_s = μ_s + μ_t (ℓ_s = ℓ_t under Pairing); source and target of the joint map both of mass unit·(res μ_s + res μ_t) | hypotheses of (a) met | none |
| 0.28(d) | U = ⊥; U = top | 0 = 0; glaze = range lo = Lens, of dimension unit·res(s.t·ν_t·log p) (LensPage (1), (3)) | holds | none |
| 0.28(e), Check | e = 0; full cut | both sides 0; dim Y − rank powY = unit·res(fare·ν), the formula of 0.27(f) | holds | none |
| 0.28(f) | b = (U, U); e = 0; route | 0 ≤ D; 0 ≤ D; (mass U₁ − mass U₀)·res(fare·ν) from the power cost at canon, bounded by the crop gap; TrayPage (12) at (canon, canon) is the mount used | holds | none |
| 0.29(a), Check | two points | x ↦ (x, x) has rank 1, ranks add to 2; projections of k² give rank 2 | joint rank | none |
| 0.29(b) | I empty | 0 + 0 + 0 ≤ 0 | holds | none |
| 1.2, Check "The clamp" | x = 2·ledge, a > 0 | a·res(ledge) against 2a·res(ledge), res(ledge) ≥ 1 | differ; reason now true | none |
| 1.4, Check | canon, j = 0 | (2B − B/2)·aμ = (3/4)·2B·aμ; with 1/2: (B/2)·aμ | 3/4 normalises | none |
| 1.5 | table against the library | twenty conditions, one by one, equal those of etch_vx … etch_beam | agree | none |
| 2.7(a) | L₀ = U₀ | X′ = 0, both sides 0 | holds | none |
| 2.9(b)–(d) | m = canon, e Seat; j = 0 | cost′(twist(canon, e)) = −a·res(fare·ν) ≤ 0; c₀ = 0 and (d) is the definition of cost′ | consistent | none |
| 2.12(c) | t = s | B·(aμ_s − aμ_s) = 0, and res₂′(s, s, p) = id | holds | none |
| 2.15(c) | hypotheses against the library | first claim under s.t·log p + h·s.b ≲ α, second under α ≈ fare(p, e) and α + h·s.b ≲ s.t·log p | as stated | none |
| 2.16(c) | a = μ = B = 1, T = 0; B = 2μ, T = 0 and 2Baμ | 3/2 > 1; 3aμ² and aμ² ≤ 4aμ² | hypothesis needed; holds | none |
| 4.20(b), (c) | derivation | (a) for i, E, g⁻¹P gives (b); (b) at (P′, P, f⁻¹P) and at (Q, ⊤, ⊤) add to (c), g⁻¹⊤ = f⁻¹⊤ = X | holds | none |
| 4.20(f), Check | w = dim | dim(E ⊓ ker f) + dim f(E) + dim F = dim E + dim F | equality | none |
| 4.23(a) | I a point | unplug = 0, both sides copair(0, v) | holds | none |
| 4.23(e), Check | k², f(e₂) = e₁, K₀ = k·e₁ | f⁻¹K₀ = k², descent k²/k·e₁ = ker f′; descent of ker f is 0 | holds | none |
| 4.24(d) | order of the two steps | README: slot first (0.26(e), widths x, y), then widths at the live slot c′.s (0.26(c)); library: widths first, then slot; both need only widths and CheapB | both valid | none |
| 4.24(e) | N = 100 instance; no shift | 1.52 ≤ 1.58; x + 2/N > x − 1/N | holds; shift needed | none |
| 3.18(c), 5.25(c) | b = (U, U) | spreads of (⊥, U) and (U, top) telescope to D(Y, ker f) = rank f; amounts U-mass + 0 + unit − U-mass | holds | none |

## Verified sound

- **Sampled sections against the library, all fifteen.** 0.28 (BarSaturation, Spread, Joint, Glaze, Layer, Ratio, CropGap), 0.29 (Down/Fluency, Down/SoundScan), 1.1 (Tablet), 1.2 (Slit), 1.3 (Sight), 1.4 (Basin), 1.5 (Etch, Print), 2.7 (Frost), 2.9 (Calibration), 2.12 (Tide), 2.15 (FullRead, Datum), 2.16 (Total), 4.20 (Segment), 4.23 (Replace, Value), 4.24 (Upgrade): every declaration named in the Locator lines exists, and each statement agrees with its declaration. Examples: saturation takes the four freeness hypotheses, c < B, the roll image inside the range and f(U) ≤ V; Sync.arc_free takes Slim x, a prime of the menu and an arc; Sync.pow_cost a Seat and a valid mode; SoundScan quantifies over s live for z and for the sheets of b and asks the flights of every trial, as 0.29(b) writes; the case distinction of yTab is that of 1.1(c); flood has the factor 3/4; swing asks x ≤ y; helm_paid has the client, positivity, `1 ≼ₐ[Ej 12]`, payment and purchase; upgrade has Pages, the two scales, not roomy and unit 1.
- **The rest of Layer 0.** 0.26 (MM, Peer) and 0.27 (Toll, Shadow, Wind, Global, Sky, RankCircuits/Rectangle/Fly) compared in the same way: Peer has exactly the six fields of 0.26(d); MM_peer takes Pages, a peer, two widths and CheapB; Sync.row a width, a wide width and CheapB; row_sync two wide widths, CheapB and FliesB; shadow_push the three pages and the two passes; Sky the two fields of the definition. None of the 33 files opened contains `sorry`, `admit`, an axiom or `native_decide`. The form of 0.27 for every air is sound: the library's air is a choice from the existence clause of Rooted and its only recorded property is the air page.
- **Supplier citations the repair added or kept, resolved now.** RestrictionToSynchronizedIntervalsPartV (accepted design): §2.6(a), (c), (d), §2.7 Preliminaries, Definition, (a), (b), §2.8(f), §2.9 Definition, (b), (c), (d), (e), §2.10(a)–(d) state what 0.27, 0.28 and Layers 1–4 use (for instance §2.7(a) gives ev(s, x)(restrict(U, x)) = restrict(U, μ_s) for μ_s ≲ x, and §2.9(d) the stability of knot₂ under ver₂ for a family of moderate height, which is the step for wind₂(s, p, n)). RestrictionToSynchronizedIntervalsPartIII §1.2(d) is the inner-point form of the rank sums of a pencil. PressureLawsAndTaggedPacketsPartIII §3.6(c) is the approximation at a place as the contracts describe it. HyperfiniteLengthCategoriesPartII §4.13(e) is the monotone principle. RestrictionSpacesOfStations §§1.4, 1.7(c), 5.17(a), 5.18(c), 5.19(a)–(c); RestrictionSpacesOfStationsPartII §§1.1, 1.2, 2.7(b), 3.9 (clauses (5), (7), (8), (9)), 3.10 ((4), (6)–(11)), 3.11 ((1), (12)–(16), (19)–(23)), 3.12 ((8), (9), (12)), 3.15 ((1), (3)–(6), (10)–(12)), 5.19(c) ((5), (7), (8), (9)); RestrictionSpacesOfStationsPartIII §§1.2, 1.3(a), 1.4(a), 1.5(a)–(b), 1.6(a), (e), (f): each clause number cited in Layer 0 is the clause used.
- **Library names at the pins.** `Real.log_le_sub_one_of_pos` (Mathlib/Analysis/SpecialFunctions/Log/Basic.lean), new in this round, exists and states log x ≤ x − 1 for 0 < x; the twelve names of the first round were opened again and exist.
- **Direction of supply.** The dependency check reports "RestrictionToSynchronizedIntervalsPartVII is not in the merge order yet; checked as if placed after RestrictionSpacesOfStationsPartIII" and "depcheck: 162 roadmaps, 929 edges, 0 problem(s)"; with the merge order of the board's main branch it places the roadmap after RestrictionToSynchronizedIntervalsPartV, again with 0 problems. No UPWARD and no CYCLE line. The section check reports 130 lines, all "UNRESOLVED … no roadmap has that name": HyperfiniteLengthCategories 5, its Part II 16, Part III 31, Part VI 1, VerticalFluxReduction 2, RestrictionToSynchronizedIntervalsPartIII 1, RestrictionToSynchronizedIntervalsPartV 74; no CYCLE, HELD, NO-NEEDS or UNSECTIONED line. All seven are accepted designs earlier in the merge order that are not yet roadmap pull requests; I read the cited sections in the designs.
- **Plan.** 29 targets in six layers, 53 tests, 4 `gaps` entries, each with this roadmap as supplier and a section of its own in the README; every `gap:` prerequisite is declared, every entry is used, and no `target:` prerequisite is missing.
- **Duplication.** A search of the roadmaps on main and at the open heads for the sound scan, fluency, peers, glaze, the wind gap, row₂ and the sky finds nothing; "rebased plates" and "rolling family" occur only in RestrictionSpacesOfStationsPartIII and RestrictionSpacesOfStationsPartII, which define the contracts. ZerosOfEllipticLFunctions, RankAndOrderOfVanishing and TateShafarevichFiniteness, named in the Summary, exist (the last on main).
- Overlap check: read RestrictionSpacesOfStationsPartIII, RestrictionSpacesOfStationsPartII, RestrictionSpacesOfStationsPartVI, InterpolationAtRetainedPlacesPartIV, RestrictionSpacesOfStations; shared objects are the contracts of rebasing, whose definitions RestrictionSpacesOfStationsPartIII owns and whose proofs this roadmap owns; the Layer 0 statements are owned by Parts II, IV and VI of this family and only stated here; nothing has two owners.
- Downstream use: every rooted z has a sound rolling family passing the sound scan (5.25; the plan's consumers, Part VIII §5.19), 7 clauses: rooted z → RestrictionSpacesOfStationsPartIII §2.12(b); rolling family → its §2.13(a); printing of each span → 1.5; Pages → 2.6–2.15; Total → 2.16; sound → its §2.13(b) through 3.17(b), 3.17(d) and 4.23(g); sound scan → 0.29(b), the planned section, through 3.18(b)–(c).
- Downstream use: watered plates satisfy the gain law (4.22(b)), 4 clauses: watered → RestrictionSpacesOfStationsPartIII §2.12(c); Quota G-small → its §2.9(a); gain of a span, client and filled cart → its §§2.9(b) and 2.12(d); the law → its §2.13(c).
- Downstream use: the upgrade (4.24(d)), 5 clauses: the hypotheses → RestrictionSpacesOfStationsPartII §§1.1, 3.16; net → RestrictionSpacesOfStationsPartIII §2.9(d) with 4.21(c); MeshSale → its §2.11(d); PricePage → RestrictionSpacesOfStationsPartII §3.13; peers and mask identities → 0.26, the planned section.
- Source independence: 39 passages compared with 3 sources (10 manuscript locators and the docstrings and signatures of 33 library files), none shared beyond formulas; largest share OAI26lib, 29 of 39 locators; contents compared with OAI26lib: the folder has no table of contents, sections 1.1–5.25 correspond to its files as the filed text fixes them, and Layer 0 gathers 17 files of four folders by the part that owns them: independent.
- Research link: the rolling family with its soundness, the mesh law, the gain law and the upgrade are hypotheses of the arrangement theorem that the collection's formal proofs on zeros of L-functions and ranks of elliptic curves over ℚ apply (OpenAI 2026: OAI26BSD Theorems 3.40 and 3.80, OAI26TSF Theorem 16.13); rests on the README's Summary and those locators.
- Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): every headline target is carried only by the OpenAI mathematics collection (openai/math at commit 25d68c0, Lean folder EllipticRank/Rebase and two unrefereed preprints of 2026, read here), which meets the tests of published mathematics, personal mathematics, and importance and fit; the field is mathematics (arithmetic geometry through nonstandard length categories).
- Filed text: 32 sections compared (the opening paragraphs, §§1–25, the manuscripts paragraph); departures: none. Outside Layer 0 the repair changed citations only, which I read change by change against the filed text of board issue 42333; §§9, 12, 16, 20 and 24 and the end goal of "Why it matters for the library" were compared in full again. The filed citations of Parts II, IV and VI are carried as the planned sections 0.26–0.29, which name those parts as owners.

## Beyond the filed text

Layer 0 (0.26–0.29) with its Checks; the form of 0.27 for every air with the air page; the citations of RestrictionToSynchronizedIntervalsPartIII §1.2(d) and PressureLawsAndTaggedPacketsPartIII §3.6(c) in the route of 0.27(g); and, as before, 2.16(c), 4.20(f), 4.21(f)–(h) and 4.24(e). All are true by the comparisons and computations above.

## Not verifiable

- The designs of RestrictionToSynchronizedIntervalsPartII, PartIV and PartVI are not among the texts I could open (their folders hold the filed targets only), so the ids Layer 0 expects of them (§4.12, §§3.7–3.8, §§1.1–1.3, 1.6, 1.10–1.11, 2.12–2.17) and the statement that Part VI's design also takes the air as a parameter were not checked; the statements of Layer 0 were checked against the library instead.
- The proof of the cleared action behind 0.27(g) (RB/Approx.lean, RB/Worlds.lean and what they import) was located and its statement read; its steps were not followed.
- The merge order in the checkout under review does not yet hold RestrictionToSynchronizedIntervalsPartIII and RestrictionToSynchronizedIntervalsPartV; I read them in the merge order of the board's main branch.
- No Lean file exists at the design stage and this lane does not elaborate; nothing was elaborated.
- Automatic checks set aside as false positives: the 130 unresolved citations of the section check, all of accepted designs that are in no roadmap pull request yet; and the ten citation leads of the same kind (the roadmaps named are designs on the board).

## Source issues

- none

## For the human reviewers

- Sequencing: sections 0.26–0.29 are written only if Parts II, IV and VI have not entered the merge order when the package is written (the plan's four `gaps` entries); which of them the package cites instead is decided then.
- Licence: the manifest records the three sources as the authors' repository openai/math at commit 25d68c0 under Apache-2.0, machine-written and unrefereed; the README restates 47 Lean files in its own words, with no declaration copied.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "0ec6d34742b4f6f8788af55b62f6501af5fdbc2e", "job": "REV-DESIGN-RestrictionToSynchronizedIntervalsPartVII~2", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x72"} -->
