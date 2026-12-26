<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/46658#issuecomment-8100289208 -->
Red team round 2 pass b (claude) of 5311313

Verdict: accepted

**Source independence:** 12 passages compared with 3 sources, none shared beyond a hypothesis of seven words; largest share OAI26lib, 28 of 28 Locators lines; contents compared with OAI26lib only through the folder list of the manifest and one readable file: the layering is the filed text's, the order is forced by the needs; the other files of OAI26lib could not be read here.

**Research link:** Delivered (3.11(f)) is the formal counterpart of the statement side of Theorem 15.1, and 4.14 of the entropy bound of Theorem 8.19, of OpenAI (2026), Finiteness of Tate–Shafarevich groups; the collection's derivations on zeros and ranks of elliptic L-functions (OpenAI, 2026, Proposition 3.43 of the Birch and Swinnerton-Dyer preprint) apply the construction. Rests on the README Summary and both texts as read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by … the OpenAI mathematics collection") meets published mathematics, personal mathematics and importance and fit: the headlines are carried by openai/math, lean/OAI (Ambient/Delivered.lean read; the rest by the README's locators), beside two unrefereed preprints. Field: number theory. No cited author matches the pull request's author.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** Round 2. Every finding, small correction and format note of round 1 (both passes) is repaired at this head, except the one format note the repair left for the port, and no repair introduced an error. The full pass was run again, with fresh attention to the supplier sections behind the repairs, the routes of 4.14, 4.15(c) and 4.28, and the route of the premiere: no stated result was found false or unsupported. Accepted; one small correction and three format notes, none blocking. The 24 citations of SimultaneousArithmeticRealization still cannot be opened (Not verifiable; For the human reviewers).

## The findings of round 1, at this head

| Round 1 remark | State | Witness at this head |
| --- | --- | --- |
| pass a F01 (P2): surcharge undefined and its nonnegativity uncited | repaired | 4.15, opening sentence: "surcharge = surcharge(kit) = log[K : ℚ] + cost + 1 ≥ 0, the surcharge of the kit of z, cost being the cost of the kit (RestrictionSpacesOfStationsPartII §1.3(b))". That section, opened at its open head, states exactly this, with the bound "coordinates ≤ e^w ⇒ conjugates ≤ e^(surcharge + w)" that the route of (c) uses. §1.3 stands on the *Needs:* lines of 4.15, 4.16, 4.18 and 4.19, in the Layer 4 Dependencies and in the supplier contracts ("the surcharge of a kit, its nonnegativity and the comparison … (§1.3(b)), the overhead (§1.3(c))"). |
| pass b F01 (P2), pass a C02: the prime number theorem not discharged in 4.15(c); filed sentence dropped | repaired | Route of 4.15(c): "whose hypothesis the qualitative prime number theorem holds by Mathlib (`Chebyshev.isEquivalent_theta_id` composed with `Real.tendsto_exp_atTop` by `Asymptotics.IsEquivalent.comp_tendsto`; Conventions)". Conventions: "It is a hypothesis of 4.14 and 4.28(b) only: the route of 4.15(c) supplies it from Mathlib when it applies 4.14, so 4.15(c), and through it 4.16(d), 4.18(d) and 4.19, are stated without it." The three names are on the *Needs:* line of 4.15 and exist at the pin. |
| pass a C01, pass b C04: §5.31 of RestrictionSpacesOfStationsPartVI and the Checks-only needs | repaired | *Needs:* of 5.26: "RestrictionSpacesOfStationsPartVI §§1.1, 1.2, 1.4 and 5.31"; the Checks-only items stand on the lines of 1.2, 2.3, 2.7, 2.10, 2.29, 3.11, 4.17 and 5.21, each marked "(for the Checks only)", and in the Dependencies paragraphs. Every added id resolves (table below). |
| pass a C03: pages of §8.2.6 | repaired | "§8.2.6 (pp. 180–182)" in 4.14, in item 7 of the comparison, in References and in the manifest; OAI26TSF line 8927 (p. 180) to line 9027 (p. 182; the marker of p. 183 is line 9053). |
| pass a C04: combine and gather undefined | repaired | 5.21(d): "combine(x, y) … is the product bundle prod(x, y) on pair(a, b) (GlobalAndLocalRegisters §3.9(c)); … gather(x) is the product bundle orePi(x) on many(W) (InterpolationAtRetainedPlaces §6.21(a))". Both sections opened: §3.9(c) defines prod and proves its fineness; §6.21(a) gives orePi with zone(orePi x) = Π_i zone(x(i)) for fine x(i), which is the zone clause of 5.21(d). |
| pass a C05, pass b C02: numbering ranges of Parts I and II | repaired | Conventions: "…5.16–5.19, 5.22 and 6.20–6.21" and "…5.28–5.36"; the headings of both designs agree. |
| pass a N01: bare citations of the nine board-only suppliers | left for the port, with a reason that holds | The sign is refused for a roadmap with no text in the content repository; each id has its roadmap's name before it. See N03 for the one supplier whose state changed. |
| pass a N02, pass b C05: the vacuous-predicate Check | repaired | 3.12, Check 1: "So the theorem is not applicable with P ≡ false as soon as one such soundstage exists." |
| pass b C01: status of the Mathlib form of the table | repaired | Conventions: "…the Mathlib form of the table in 1.1(a) (its third bullet), the primed clauses, the Checks and the worked values are written here". |
| pass b C03: Rows and rows | repaired | "Words with two meanings", *rows*; route of 4.16(a): "Pad × Rows, with Rows = L × Arch K of cardinality rods". InterpolationAtRetainedPlacesPartII 1.2(a) reads "Put Rows = L × Arch K". |
| pass b N01: Pod | repaired | 4.19(b): "where Pod = ★Pad (InterpolationAtRetainedPlacesPartII §5.28)". |
| pass b N02: "hypothesis (4)" | repaired | 3.12, Check 2: "the K0 of the hypothesis on uniform fees". |

No repair changed a statement; the changed sentences were recomputed (rows "4.15(c)", "5.21(d)" and "4.16(a)" of the pass below).

## C01 — In 4.28 a "finite place" is a pair (p, ι) with ι : K → ℂ_p, and the averaging of (b) is right only in that sense

A reader who takes "finite place v of K" in 4.28(a) and "every place v over p" in the route of (b) as prime ideals finds D/f places over an unramified p of residue degree f, and the step "averaging over the D colours gives some σ at least the mean" then yields wt_K·Σ_p coin(p)/f_p, short of the rate claimed whenever f_p > 1. The route is correct in the sense of its supplier: PressureLawsAndTaggedPackets §2.5 opens "Let v = (p, ι_v) be a finite place", and step 2 of the route of PressureLawsAndTaggedPacketsPartIV §3.6(b) says that each p has n_K embeddings into ℂ_p, so that the D pairs over p, one colour each for a given entry, average to wt_K·Σ coin. The README never says which sense it uses (Conventions defines Arch K only). One clause in 4.28(a) settles it: "a finite place v = (p, ι_v), ι_v : K → ℂ_p a ring map (PressureLawsAndTaggedPackets §2.5), D of them over each p".

## N01 — In 4.18 the letter s stands for the dial's parameter and, two lines away, for stamps

"tix + s^5 ≤ trim" in Curtained (4.18(a)) and "Fit(N^10, s^5, …)" in the route of (b) use the s of the dial (the one with H^10000 ≤ 1/s in the route of 4.13), while s_f is the stamp of the flyer and Reach(s, x) a family of stamps. Say "s the parameter of the dial" at Curtained.

## N02 — many(W) in 5.21(d) is the product register, not the block map many(a) of 2.4(b)

5.21(d) puts gather(x) "on many(W)", the product of a family of registers (GlobalAndLocalRegisters §3.7, through InterpolationAtRetainedPlaces §6.21(a)); 2.4(b) defines many(a) as a block map. A line under "Words with two meanings", or "the product register many(W) of GlobalAndLocalRegisters §3.7", would keep them apart.

## N03 — ObstructionToMixingPartIII now has a roadmap text at an open head, so its citations can carry the section sign

The Conventions sentence lists it among the nine suppliers written without a sign because no text of them is in the content repository. Its roadmap is now readable at an open head, with §6.21(b) the veto and §6.21(d) the goal as cited; the two *Needs:* items (3.11, 3.12) and the two Dependencies clauses can be written `ObstructionToMixingPartIII §6.21`, and the name leaves that list. The other eight stay as they are until the port.

## Verified sound

Counts: 0 declarations in `Suggested.lean` (63 lines read; module docstring and empty namespace); 28 README sections read in full (990 lines), with their primed clauses; 58 Checks read, 24 recomputed this round; 12 manuscript locators verified against the texts and 1 library file compared in statement; 14 Mathlib names opened at the pin; 110 supplier citations on 28 *Needs:* lines resolved (table below), 99 against a text, of which 22 distinct supplier sections were read clause by clause this round, 11 with no text.

**Suggested.lean.** Declarations: none; variables and instance context: none. One import, `Mathlib.NumberTheory.NumberField.Basic`, a module of the pin. The headline theorems of the Summary are three: the premiere (3.12(c), with Delivered 3.11(f)), the strict entropy bound (4.14) and the action of the hall (2.7, 2.9, 2.10(a)). None is statable: the pinned Tau Ceti and Mathlib have no soundstage, playhouse or showpiece (grep of both: no file), no setup with desks and tagged entries, and no length category at a scale; the docstring names each theorem with the carriers it lacks and states nothing in its place. 1.1(a), 4.13 and 4.16(a) are statable but are not headlines (the docstring says why). No padding, no stand-in, no `set_option`, no `lemma`.

**The adversarial pass** (this round's recomputation; values on each side).

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 1.1(a), third bullet | K = ℚ(i), b = (1, i), L a point | `Algebra.leftMulMatrix` b at i: columns (0, 1) and (−1, 0); `Matrix.compAlgEquiv` puts M i j k l at ((i, k), (j, l)); table(i) = [[0, −1], [1, 0]], square −1 | holds | none |
| 2.3(a), (b) | add at (1, 1) on V = K, a = b = id, c = 0; shift; square at (b, d, a, c) | report (i − x, j − x, k − x, l − j, y, y + i + j): kernel 0 in characteristic ≠ 2 (image 6 > 5), a line over 𝔽₂ (image 5 ≤ 5); answers (0, sap − btp), (0, cap − dbp); the square query at (b, d, a, c) gives a∘b = c∘d, as 2.9(a) needs | holds | none |
| 2.3(c), (e) | u = 0; a = 0 | X ≤ F(X × X); dim ker 0 = dim V ≤ e | holds, sharp | none |
| 2.29 | K × K; 0 × K; diagonal; against HyperfiniteLengthCategoriesPartIII 3.9(c), 3.11(b), (d) | (dim R, dim dom R) = (2, 1), (1, 0), (1, 1); dom R = ⊤ by "U ≤ V with dim V ≤ dim U gives U = V"; vert R = ⊥ by "dim U = 0 iff U = ⊥" | holds; both hypotheses needed | none |
| 2.6(b), (d) | pad = 1, 2 | 2·res(vol) ≤ dim fst U + res(vol); res(pad)·res(width) = res(volume) | holds | none |
| 2.10(b) | res(pad) > 0 | dim ker play a = res(pad)·dim ker(recital gate a) ≤ res(tol)·res(pad)·dim booth | holds | none |
| 3.11(f) | against the library's Delivered (OAI26lib lines 18–22) | ∃ K0 ≥ 10^12 ∀ s (s.K0 = ★K0, internal i² = −1) ∃ z b: sound, Premiere, Gauges(mid, big) | identical | none |
| 3.12(c) route | each step against InterpolationAtRetainedPlacesPartII 2.13, 2.14, 2.15, 3.19(c) | premises: WAPI, goal, Hospitality, Uniform(K0), u² = −1 ⇒ Premises(σ), snapshot = s; booking: Audience and a house ⇒ inked production; Provisions = Premises, ★bits + 1 = Ejbits_30, inked; playhouse from Ready and a delivery; Choreography gives q with ★bits = runbits = Ejbits_30 − 1 | every hypothesis of (c) is used once and none is missing | none |
| 4.13(a)–(e) | N = 10^6; satisfiability | n^(−100) ≤ 10^(−6·10^6); 2N^13 = 2·10^78 ≤ n; 4 ≤ N^88; 200·ε^97 ≤ 1; a dial exists when 10^14·log N ≤ N^(1/10000), e.g. log N = 10^6: 10^20 ≤ e^100 ≈ 2.7·10^43 | holds | none |
| 4.14 route | steps 2–5 | a·d = wt_K·η²/(1 + η²) ≤ 1 ≤ ℓ − 6 − B − w; d·e_x ≤ C + ht_x − ht_y + d·e_y ≤ C + ht_x with C = #J·100·e^(−w)/a; times a, then t → ∞ | holds | none |
| 4.14 Check 2 | ℚ, order 26 on (1, 2), η = 1/32, w = 10 | breadth 26, ℓ = 18.0218; 0.8125, 0.5632, 17 ≤ ℓ; harvest 100·log 48.02 = 387.17; strict 1025·100·e^(−10) = 4.6535 | holds | none |
| 4.28(b) | window; denominator; ℓ ≥ 6 and ℓ < 6; e empty | η² + η < 2η; e^(−t)·(1 + η² + η/2) = e^(−t)·bill; (1 + η)(ℓ − 6) ≤ ℓ − 5 − 6η < ℓ − 4 ≤ ℓ − 4η·breadth; ℓ − 4η·breadth = wt·Σ m_i(ℓ_i − 4η) ≤ wt·Σ m_i·max(0, ℓ_i − 4η); empty family: −6·bill < 0 ≤ 0 | holds (the sense of "place": C01) | C01 |
| 4.28(c) | one lane, against the sensor clause of PressureLawsAndTaggedPackets §2.5 | (e_y′ − e_y″)·((B + w)/a − wt·Σ r_v) ≤ −d·(e_y′ − e_y″), as r ≤ wt·Σ r_v, d ≤ r − (B + w)/a and e_y″ ≤ e_y′ | holds | none |
| 4.15(b) | ringed and non-ringed terms; against InterpolationAtRetainedPlaces 2.9(a) | t_iℓ(core s_i) ≥ t_iℓ_i − 2N·trim; 0 ≥ t_iℓ_i − 2N·trim; breadth ≤ #I·(nN + 1); ℓ ≤ breadth as ℓ_s ≤ log 2 | holds | none |
| 4.15(c), repaired | x < fold; x ≥ fold; surcharge of ℚ(i) with cost 0 | f = 0; B = surcharge + n(x − fold) ≥ 0; B + 7 + N² ≤ N + 7 + N² + nx − n·fold ≤ nx − 2nN²·trim by 4.13(d); surcharge = log 2 + 1 = 1.6931 | holds | none |
| 4.16(a), repaired; (c), (d) | one slot; L empty | attendance = #r·2N·Σω, E = n·#r·2N·rods·Σω = attendance·par; E > 0 needs rods > 0, and a scenery has L nonempty; rods·ε^101 ≤ mass·par/n | holds | none |
| 4.17(b) | Within(0) + Within(0); x = 0 | 2 ≤ e; 2e^x + 1 = 3 ≤ e² | holds | none |
| 4.18(b), (d) | span = 0; pad = 1, x_0 = 0 | width + N^10 ≤ n(span − fold); Within(−n·fold) forces 0; 3/n | holds | none |
| 5.21(d), repaired | the empty family; two factors | zone of the empty product has dimension 0; zone(x(1)) × zone(x(2)) | holds | N02 |
| 5.22(b) | fine x | count(x) < Γ ≤ M ≤ M^5 | holds | none |
| 5.23(b) | U = ⊥; f = 0 | Tapped(⊥, f); Tapped(U, 0) fails when a spool is nonzero on U | holds | none |

**Mathlib at the pin.** `LinearMap.toMatrix'`, `Algebra.leftMulMatrix`, `Algebra.leftMulMatrix_mulVec_repr` (LinearAlgebra/Matrix/ToLin.lean), `AlgHom.mapMatrix` (Data/Matrix/Basic.lean), `Matrix.compAlgEquiv` (Data/Matrix/Composition.lean), `convexHull_min`, `ge_of_tendsto` (Topology/Order/OrderClosed.lean), `Real.tendsto_exp_atTop`, `Chebyshev.isEquivalent_theta_id` (θ ~ id at infinity), `Asymptotics.IsEquivalent.comp_tendsto`, `NumberField.Embeddings.card`, `ZMod.valMinAbs`, `ZMod.coe_valMinAbs`: all present with the statements the README describes.

**Supplier citations.** "Open head" is the head of the open pull request that adds the roadmap; "board design" is the accepted design of a roadmap that has no text in the content repository yet.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | RestrictionSpacesOfStations §§1.4, 1.7, 1.21 | open head | yes: resolved by heading this round, clauses as read in round 1 |  |
| 1.1 | RestrictionSpacesOfStationsPartII §§1.2, 1.3 | open head | yes: 1.3 read this round; the others resolved by heading, clauses as read in round 1 | 1.3: (b) surcharge = log[K : ℚ] + cost + 1 ≥ 0 with both comparisons; (c) overhead |
| 1.1 | RestrictionSpacesOfStationsPartIII §2.7 | open head | yes: resolved by heading this round, clauses as read in round 1 |  |
| 1.1 | HyperfiniteLengthCategories 2.5 | board design | yes: resolved by heading this round, clauses as read in round 1 |  |
| 1.2 | RestrictionSpacesOfStations §5.17 | open head | yes: resolved by heading this round, clauses as read in round 1 |  |
| 1.2 | RestrictionSpacesOfStationsPartII §§1.4, 3.8 | open head | yes: resolved by heading this round, clauses as read in round 1 |  |
| 1.2 | RestrictionSpacesOfStationsPartIII §§2.7, 2.12 | open head | yes: resolved by heading this round, clauses as read in round 1 |  |
| 1.2 | GlobalAndLocalRegisters §§2.5, 4.12, 5.13, 5.15 | open head | yes: resolved by heading this round, clauses as read in round 1 |  |
| 1.2 | HyperfiniteLengthCategories 4.12 | board design | yes: resolved by heading this round, clauses as read in round 1 |  |
| 1.2 | HyperfiniteLengthCategoriesPartII 5.14 | board design | yes: resolved by heading this round, clauses as read in round 1 |  |
| 1.2 | InterpolationAtRetainedPlacesPartII 1.1, 1.6, 1.8 | board design | yes: resolved by heading this round, clauses as read in round 1 |  |
| 1.2 | HyperfiniteLengthCategoriesPartIII 2.22, 4.17 | board design | yes: 4.17 read this round; the others resolved by heading, clauses as read in round 1 | 4.17: (a)–(d) |
| 2.3 | RestrictionSpacesOfStations §3.13 | open head | yes: resolved by heading this round, clauses as read in round 1 |  |
| 2.3 | HyperfiniteLengthCategoriesPartIII 2.4, 3.9, 3.10, 3.11, 3.12, 3.13, 2.22 | board design | yes: 3.9, 3.11, 3.12 read this round; the others resolved by heading, clauses as read in round 1 | 3.9: (c) dimension detects equality and ⊥; 3.11: (b), (d); 3.12: (a), (c) |
| 2.4 | RestrictionSpacesOfStations §3.13 | open head | yes: resolved by heading this round, clauses as read in round 1 |  |
| 2.4 | HyperfiniteLengthCategoriesPartIII 3.12, 3.13, 4.15, 4.17 | board design | yes: 3.12, 4.17 read this round; the others resolved by heading, clauses as read in round 1 | 3.12: (a), (c); 4.17: (a)–(d) |
| 2.4 | ObstructionToMixingPartII 1.1 | board design | yes: resolved by heading this round, clauses as read in round 1 |  |
| 2.5 | SimultaneousFeasibilityOfPrices §1.7 | open head | yes: resolved by heading this round, clauses as read in round 1 |  |
| 2.5 | GlobalAndLocalRegisters §§2.6, 3.10, 5.13 | open head | yes: resolved by heading this round, clauses as read in round 1 |  |
| 2.5 | SimultaneousArithmeticRealization 2.7, 3.13, 3.14, 3.15 | no text | not checked | see Not verifiable |
| 2.5 | HyperfiniteLengthCategoriesPartII 2.6 | board design | yes: resolved by heading this round, clauses as read in round 1 |  |
| 2.5 | InterpolationAtRetainedPlacesPartII 1.3, 1.7 | board design | yes: resolved by heading this round, clauses as read in round 1 |  |
| 2.6 | GlobalAndLocalRegisters §5.13 | open head | yes: resolved by heading this round, clauses as read in round 1 |  |
| 2.6 | RestrictionSpacesOfStations §§3.13, 5.17 | open head | yes: resolved by heading this round, clauses as read in round 1 |  |
| 2.6 | HyperfiniteLengthCategoriesPartII 2.6 | board design | yes: resolved by heading this round, clauses as read in round 1 |  |
| 2.6 | HyperfiniteLengthCategoriesPartIII 3.9, 3.13, 4.17 | board design | yes: 3.9, 4.17 read this round; the others resolved by heading, clauses as read in round 1 | 3.9: (c) dimension detects equality and ⊥; 4.17: (a)–(d) |
| 2.6 | InterpolationAtRetainedPlacesPartII 1.5, 1.6, 1.7 | board design | yes: resolved by heading this round, clauses as read in round 1 |  |
| 2.7 | SimultaneousArithmeticRealization 1.2, 3.15 | no text | not checked | see Not verifiable |
| 2.7 | InterpolationAtRetainedPlacesPartII 1.7 | board design | yes: resolved by heading this round, clauses as read in round 1 |  |
| 2.7 | HyperfiniteLengthCategoriesPartIII 3.13 | board design | yes: resolved by heading this round, clauses as read in round 1 |  |
| 2.8 | GlobalAndLocalRegisters §5.13 | open head | yes: resolved by heading this round, clauses as read in round 1 |  |
| 2.8 | SimultaneousArithmeticRealization 3.14 | no text | not checked | see Not verifiable |
| 2.9 | RestrictionSpacesOfStations §3.13 | open head | yes: resolved by heading this round, clauses as read in round 1 |  |
| 2.9 | SimultaneousArithmeticRealization 1.2, 3.14, 3.15 | no text | not checked | see Not verifiable |
| 2.9 | InterpolationAtRetainedPlacesPartII 1.6, 1.7 | board design | yes: resolved by heading this round, clauses as read in round 1 |  |
| 2.10 | ObstructionToMixingPartII 1.1 | board design | yes: resolved by heading this round, clauses as read in round 1 |  |
| 2.10 | HyperfiniteLengthCategoriesPartIII 4.17 | board design | yes, read this round | 4.17: (a)–(d) |
| 2.10 | InterpolationAtRetainedPlacesPartII 1.6, 1.7, 1.2 | board design | yes: 1.2 read this round; the others resolved by heading, clauses as read in round 1 | 1.2: (a) K Galois, L nonempty, pad ≠ 0, Rows; (b) lanes Pad × Rows |
| 2.29 | HyperfiniteLengthCategoriesPartIII 3.9, 3.11, 3.12, 2.22, 3.23 | board design | yes: 3.9, 3.11, 3.12 read this round; the others resolved by heading, clauses as read in round 1 | 3.9: (c) dimension detects equality and ⊥; 3.11: (b), (d); 3.12: (a), (c) |
| 3.11 | RestrictionSpacesOfStationsPartII §§1.1, 1.2, 1.4, 2.7, 3.16, 4.18, 5.19 | open head | yes: resolved by heading this round, clauses as read in round 1 |  |
| 3.11 | RestrictionSpacesOfStationsPartIII §§2.7, 2.8, 2.9, 2.12 | open head | yes: resolved by heading this round, clauses as read in round 1 |  |
| 3.11 | ObstructionToMixingPartIII §6.21 | open head | yes, read this round | 6.21: (b) Veto; (d) the goal |
| 3.11 | InterpolationAtRetainedPlacesPartII 1.1, 1.6, 1.7, 1.8, 1.9, 2.13 | board design | yes: 2.13 read this round; the others resolved by heading, clauses as read in round 1 | 2.13: the premises theorem and its hypotheses |
| 3.11 | HyperfiniteLengthCategories 3.6 | board design | yes: resolved by heading this round, clauses as read in round 1 |  |
| 3.12 | GlobalAndLocalRegisters §5.15 | open head | yes: resolved by heading this round, clauses as read in round 1 |  |
| 3.12 | PressureLawsAndTaggedPackets §2.1 | open head | yes: resolved by heading this round, clauses as read in round 1 |  |
| 3.12 | PressureLawsAndTaggedPacketsPartIII §4.9 | open head | yes: resolved by heading this round, clauses as read in round 1 |  |
| 3.12 | InterpolationAtRetainedPlacesPartII 1.4, 1.8, 2.13, 2.14, 2.15, 3.19 | board design | yes: 2.13, 2.14, 2.15, 3.19 read this round; the others resolved by heading, clauses as read in round 1 | 2.13: the premises theorem and its hypotheses; 2.14: booking from Audience and a house; 2.15: Provisions; the playhouse from Ready and a delivery; 3.19: (c) Choreography |
| 3.12 | ObstructionToMixingPartIII §6.21 | open head | yes, read this round | 6.21: (b) Veto; (d) the goal |
| 3.12 | SimultaneousArithmeticRealization 3.15, 4.16, 4.17 | no text | not checked | see Not verifiable |
| 3.12 | HyperfiniteLengthCategoriesPartV 1.2 | board design | yes: resolved by heading this round, clauses as read in round 1 |  |
| 3.12 | HyperfiniteLengthCategories 2.5 | board design | yes: resolved by heading this round, clauses as read in round 1 |  |
| 4.13 | SimultaneousArithmeticRealization 2.7 | no text | not checked | see Not verifiable |
| 4.14 | PressureLawsAndTaggedPackets §§1.6, 1.7, 1.8, 1.9, 2.1, 2.3, 2.5, 2.6 | open head | yes: 1.9, 2.3, 2.5, 2.6 read this round; the others resolved by heading, clauses as read in round 1 | 1.9: desks, H_x, e_x, ht_x, Carries, the simple tag; 2.3: Grading: a desk with e = log #α; image and kernel clauses; 2.5: the sensor clause with rewards; Laws; 2.6: ℓ(e) = wt·Σ m_iℓ_i, breadth(e) = wt·Σ m_i; both clauses of Harvest |
| 4.14 | PressureLawsAndTaggedPacketsPartIII §§3.7, 3.8, 4.9 | open head | yes: resolved by heading this round, clauses as read in round 1 |  |
| 4.14 | PressureLawsAndTaggedPacketsPartIV §3.6 | open head | yes, read this round | 3.6: (a), (b) and route steps 1, 2, 4, 7 |
| 4.15 | RestrictionSpacesOfStations §1.6 | open head | yes: resolved by heading this round, clauses as read in round 1 |  |
| 4.15 | RestrictionSpacesOfStationsPartII §1.3 | open head | yes, read this round | 1.3: (b) surcharge = log[K : ℚ] + cost + 1 ≥ 0 with both comparisons; (c) overhead |
| 4.15 | PressureLawsAndTaggedPackets §2.6 | open head | yes, read this round | 2.6: ℓ(e) = wt·Σ m_iℓ_i, breadth(e) = wt·Σ m_i; both clauses of Harvest |
| 4.15 | InterpolationAtRetainedPlaces 1.3, 2.9 | board design | yes, read this round | 1.3: entry(n, s, σ); 2.9: (a) Trim, separation, ℓ ≤ breadth ≤ #I·(nb + 1) |
| 4.15 | InterpolationAtRetainedPlacesPartII 1.2 | board design | yes, read this round | 1.2: (a) K Galois, L nonempty, pad ≠ 0, Rows; (b) lanes Pad × Rows |
| 4.16 | RestrictionSpacesOfStationsPartII §1.3 | open head | yes, read this round | 1.3: (b) surcharge = log[K : ℚ] + cost + 1 ≥ 0 with both comparisons; (c) overhead |
| 4.16 | PressureLawsAndTaggedPackets §1.8 | open head | yes: resolved by heading this round, clauses as read in round 1 |  |
| 4.16 | SimultaneousArithmeticRealization 2.8, 2.9, 2.10 | no text | not checked | see Not verifiable |
| 4.16 | InterpolationAtRetainedPlaces 2.6 | board design | yes, read this round | 2.6: (a) finite subadditivity |
| 4.16 | InterpolationAtRetainedPlacesPartII 1.2 | board design | yes, read this round | 1.2: (a) K Galois, L nonempty, pad ≠ 0, Rows; (b) lanes Pad × Rows |
| 4.17 | ActivationOfProjectedProductsPartII §§1.2, 1.3 | open head | yes: resolved by heading this round, clauses as read in round 1 |  |
| 4.17 | PressureLawsAndTaggedPackets §2.5 | open head | yes, read this round | 2.5: the sensor clause with rewards; Laws |
| 4.17 | PressureLawsAndTaggedPacketsPartIII §3.8 | open head | yes: resolved by heading this round, clauses as read in round 1 |  |
| 4.17 | RestrictionSpacesOfStationsPartII §1.3 | open head | yes, read this round | 1.3: (b) surcharge = log[K : ℚ] + cost + 1 ≥ 0 with both comparisons; (c) overhead |
| 4.17 | SimultaneousArithmeticRealization 3.13 | no text | not checked | see Not verifiable |
| 4.17 | InterpolationAtRetainedPlaces 1.1, 1.3, 1.4, 2.7 | board design | yes: 1.3 read this round; the others resolved by heading, clauses as read in round 1 | 1.3: entry(n, s, σ) |
| 4.17 | InterpolationAtRetainedPlacesPartII 1.6, 3.16 | board design | yes: resolved by heading this round, clauses as read in round 1 |  |
| 4.18 | RestrictionSpacesOfStationsPartII §1.3 | open head | yes, read this round | 1.3: (b) surcharge = log[K : ℚ] + cost + 1 ≥ 0 with both comparisons; (c) overhead |
| 4.18 | PressureLawsAndTaggedPackets §§2.3, 2.5 | open head | yes, read this round | 2.3: Grading: a desk with e = log #α; image and kernel clauses; 2.5: the sensor clause with rewards; Laws |
| 4.18 | SimultaneousArithmeticRealization 3.13 | no text | not checked | see Not verifiable |
| 4.18 | InterpolationAtRetainedPlaces 1.1, 1.4, 2.6 | board design | yes: 2.6 read this round; the others resolved by heading, clauses as read in round 1 | 2.6: (a) finite subadditivity |
| 4.18 | InterpolationAtRetainedPlacesPartII 3.16, 3.17 | board design | yes: resolved by heading this round, clauses as read in round 1 |  |
| 4.19 | RestrictionSpacesOfStationsPartII §1.3 | open head | yes, read this round | 1.3: (b) surcharge = log[K : ℚ] + cost + 1 ≥ 0 with both comparisons; (c) overhead |
| 4.19 | InterpolationAtRetainedPlacesPartII 5.28, 5.29, 5.30, 5.33, 5.34 | board design | yes: resolved by heading this round, clauses as read in round 1 |  |
| 4.28 | PressureLawsAndTaggedPackets §§1.5, 1.9, 2.1, 2.5, 2.6 | open head | yes: 1.9, 2.5, 2.6 read this round; the others resolved by heading, clauses as read in round 1 | 1.9: desks, H_x, e_x, ht_x, Carries, the simple tag; 2.5: the sensor clause with rewards; Laws; 2.6: ℓ(e) = wt·Σ m_iℓ_i, breadth(e) = wt·Σ m_i; both clauses of Harvest |
| 4.28 | PressureLawsAndTaggedPacketsPartIII §3.7 | open head | yes: resolved by heading this round, clauses as read in round 1 |  |
| 4.28 | PressureLawsAndTaggedPacketsPartIV §§3.4, 3.6 | open head | yes, read this round | 3.4: (b) window sums of (log p)/p; 3.6: (a), (b) and route steps 1, 2, 4, 7 |
| 5.20 | GlobalAndLocalRegisters §3.9 | open head | yes, read this round | 3.9: (a) projects; (c) prod and its fineness |
| 5.20 | SimultaneousArithmeticRealization 2.8, 3.13, 3.15 | no text | not checked | see Not verifiable |
| 5.20 | InterpolationAtRetainedPlacesPartII 1.6 | board design | yes: resolved by heading this round, clauses as read in round 1 |  |
| 5.21 | GlobalAndLocalRegisters §§3.7, 3.9, 5.13 | open head | yes: 3.9 read this round; the others resolved by heading, clauses as read in round 1 | 3.9: (a) projects; (c) prod and its fineness |
| 5.21 | HyperfiniteLengthCategories 2.5 | board design | yes: resolved by heading this round, clauses as read in round 1 |  |
| 5.21 | InterpolationAtRetainedPlaces 6.21 | board design | yes, read this round | 6.21: (a) orePi and its zone |
| 5.21 | InterpolationAtRetainedPlacesPartII 1.8, 5.29, 1.7 | board design | yes: resolved by heading this round, clauses as read in round 1 |  |
| 5.22 | GlobalAndLocalRegisters §§2.5, 2.6, 5.13 | open head | yes: resolved by heading this round, clauses as read in round 1 |  |
| 5.22 | SimultaneousArithmeticRealization 2.9, 3.13 | no text | not checked | see Not verifiable |
| 5.22 | HyperfiniteLengthCategoriesPartII 1.2 | board design | yes: resolved by heading this round, clauses as read in round 1 |  |
| 5.23 | RestrictionSpacesOfStations §§5.17, 5.18 | open head | yes: resolved by heading this round, clauses as read in round 1 |  |
| 5.23 | HyperfiniteLengthCategoriesPartIII 2.7 | board design | yes: resolved by heading this round, clauses as read in round 1 |  |
| 5.24 | GlobalAndLocalRegisters §5.13 | open head | yes: resolved by heading this round, clauses as read in round 1 |  |
| 5.24 | RestrictionSpacesOfStations §5.17 | open head | yes: resolved by heading this round, clauses as read in round 1 |  |
| 5.24 | RestrictionSpacesOfStationsPartII §§1.4, 3.8 | open head | yes: resolved by heading this round, clauses as read in round 1 |  |
| 5.24 | PressureLawsAndTaggedPacketsPartIII §§3.7, 3.8 | open head | yes: resolved by heading this round, clauses as read in round 1 |  |
| 5.24 | HyperfiniteLengthCategoriesPartII 2.6 | board design | yes: resolved by heading this round, clauses as read in round 1 |  |
| 5.24 | InterpolationAtRetainedPlacesPartII 1.1, 1.2, 1.8, 1.9, 3.17, 5.28, 5.29, 5.33, 5.34 | board design | yes: 1.2 read this round; the others resolved by heading, clauses as read in round 1 | 1.2: (a) K Galois, L nonempty, pad ≠ 0, Rows; (b) lanes Pad × Rows |
| 5.25 | RestrictionSpacesOfStationsPartII §§3.8, 3.9, 3.13, 5.19 | open head | yes: resolved by heading this round, clauses as read in round 1 |  |
| 5.25 | RestrictionSpacesOfStationsPartIII §§2.8, 2.9 | open head | yes: resolved by heading this round, clauses as read in round 1 |  |
| 5.25 | PressureLawsAndTaggedPacketsPartIII §3.8 | open head | yes: resolved by heading this round, clauses as read in round 1 |  |
| 5.25 | InterpolationAtRetainedPlacesPartII 5.28, 5.29, 5.32, 5.33, 5.34 | board design | yes: resolved by heading this round, clauses as read in round 1 |  |
| 5.26 | RestrictionSpacesOfStationsPartVI §§1.1, 1.2, 1.4, 5.31 | open head | yes: resolved by heading this round, clauses as read in round 1 |  |
| 5.26 | PressureLawsAndTaggedPackets §2.1 | open head | yes: resolved by heading this round, clauses as read in round 1 |  |
| 5.26 | PressureLawsAndTaggedPacketsPartIII §§3.8, 4.9 | open head | yes: resolved by heading this round, clauses as read in round 1 |  |
| 5.26 | InterpolationAtRetainedPlacesPartII 2.15, 5.28 | board design | yes: 2.15 read this round; the others resolved by heading, clauses as read in round 1 | 2.15: Provisions; the playhouse from Ready and a delivery |

Prose citations outside the *Needs:* lines: SimultaneousNearMinimizers §4.21 and SimultaneousArithmeticRealizationPartV §5.24 (open heads, headings found); EntropyAndSourceCoding §1.1 (on main: "Joint labels and submodularity"); ZerosOfEllipticLFunctions and RankAndOrderOfVanishing (open heads) and TateShafarevichFiniteness (on main), named in the Summary only.

**Additions.** 2.29 and 4.28 are stated in this roadmap, each at the end of its layer and each with the sentence saying where it belongs (HyperfiniteLengthCategoriesPartIII, Layer 3; PressureLawsAndTaggedPacketsPartIV, Layer 3). Neither owner is on main (an accepted design; an open pull request), so a section of this roadmap is the right place, and `additions.json` records both with this roadmap as supplier, with the layer headings as the README writes them. Neither is stated elsewhere: HyperfiniteLengthCategoriesPartIII 3.11(d) gives the elementwise criterion and 3.12(c) dim graph f = dim X; PressureLawsAndTaggedPacketsPartIV §3.6(b) takes offers and moves inside its route (steps 2–4 and 7). The "graph criterion" of ContinuousRankLatticesAndFiltrations is about distinguished subspaces of a finite mass system, another carrier. No gap token and no "must provide" line in the README, the Lean file or the additions record.

**Ownership.** Searched the roadmaps on main and the open heads for showpieces, soundstages, playhouses, the strict entropy bound, rank queries and the graph criterion: no second owner. Board packages other than accepted designs were not searched.

**Policy.** The pull request changes only the package's folder (README, Lean file, additions record, metadata, manifest and two reports). No pull-request number, process narrative, machine path, `lemma` or `set_option` in the README or the Lean file; all 28 sections have a *Needs:* line and a Locators line.

**Dependency check.**

```
depcheck: 159 roadmaps, 844 edges, 0 problem(s)
```

**Section check.**

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: RestrictionSpacesOfStations (9131 at 6d21986); RestrictionSpacesOfStationsPartII (9230 at c369113); RestrictionSpacesOfStationsPartIII (9112 at cd41dea); GlobalAndLocalRegisters (9167 at e7d3cee); SimultaneousFeasibilityOfPrices (8975 at 2c1a1af); PressureLawsAndTaggedPackets (7656 at 4300cfd); PressureLawsAndTaggedPacketsPartIII (8415 at 2c122f3); PressureLawsAndTaggedPacketsPartIV (8422 at 9924448); ActivationOfProjectedProductsPartII (8982 at 493e61a); RestrictionSpacesOfStationsPartVI (9166 at befb4d3)
sections: 0 finding(s) against 6ec999dcf20b (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

**Sources.** OAI26TSF: Theorem 8.19 (p. 175, line 8643), §8.2.6 (pp. 180–182, lines 8927–9026: the unramified prime and the prime number theorem, then Chebotarev's density theorem and the probes), 15.1.1 (p. 398, line 19872), Theorem 15.1 and Definition 15.2 (p. 399, lines 19906 and 19918), 15.1.4 and Definition 15.8 (p. 401, lines 20017 and 20024, with the height bound before the marker of p. 402), §15.2 (p. 406, line 20276). OAI26BSD: Definition 3.42 and Proposition 3.43 (p. 63, lines 3067 and 3077), Definition 3.44 (p. 68, line 3341). Each of the nine lines of "What the manuscripts state" says what its locator holds, in the roadmap's words. OAI26lib: Ambient/Delivered.lean agrees with 3.11(f).

**Wording and arrangement.** Twelve passages put beside their sources (the nine comparison lines, 3.11(f), the first Check of 3.11, the comparison clause of 4.14): the longest shared run is the hypothesis of item 5 ("the canonical lattice at every ramified place", seven words, a hypothesis that can be written one way). The layers are the filed text's; Layers 2, 4 and 5 have the scope of the library's folders Arrow, Acoustics and Gallery, and the order is forced by the needs 2.10 → 1.2, 3.11 → 1.2 and 2.6, 5.20 → 4.17, 5.24 → 3.11 and 5.23.

Filed text: 27 sections compared (and the scope, status, ownership, notation and purpose paragraphs of board issue 41810); departures: none. The sentence of "What the statuses mean" on where the prime number theorem is supplied is carried again (Conventions; route of 4.15(c)); §3(d) is carried as 2.3(d) beside its general form 2.29; the citations of the pressure-law roadmaps follow those texts to the ids they have now; "PL §15(b)" is read as Mathlib, the plain slip the earlier reports record.

Source independence: 12 passages compared with 3 sources, none shared beyond a hypothesis of seven words; largest share OAI26lib, 28 of 28 Locators lines; contents compared with OAI26lib only through the folder list of the manifest and one readable file: the layering is the filed text's, the order is forced by the needs; the other files of OAI26lib could not be read here.

Research link: Delivered (3.11(f)) is the formal counterpart of the statement side of Theorem 15.1, and 4.14 of the entropy bound of Theorem 8.19, of OpenAI (2026), Finiteness of Tate–Shafarevich groups; the collection's derivations on zeros and ranks of elliptic L-functions (OpenAI, 2026, Proposition 3.43 of the Birch and Swinnerton-Dyer preprint) apply the construction. Rests on the README Summary and both texts as read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by … the OpenAI mathematics collection") meets published mathematics, personal mathematics and importance and fit: the headlines are carried by openai/math, lean/OAI (Ambient/Delivered.lean read; the rest by the README's locators), beside two unrefereed preprints. Field: number theory. No cited author matches the pull request's author.

## Not verifiable

- **SimultaneousArithmeticRealization** (24 cited ids, in 2.5, 2.7–2.9, 3.12, 4.13, 4.16–4.18, 5.20 and 5.22). There is no roadmap of that name on main or at an open head, no accepted design on the board and no line in the merge order; only its filed text exists. So the six constraints of a dial behind 4.13, Ready(tol, ·), Echo, Voice, Square and Missing behind 2.7–2.9, the site masses behind 4.16, and Audience, Hospitality and Uniform among the six hypotheses of 3.12(c) could not be compared with a roadmap text, and the ids cited are those its text is expected to take.
- **The eight suppliers that are accepted designs only** (HyperfiniteLengthCategories and its Parts II, III and V, InterpolationAtRetainedPlaces and its Part II, ObstructionToMixingPartII): checked against the designs on the board, not against roadmap text.
- **OAI26lib beyond Ambient/Delivered.lean.** The declaration names on the Locators lines, the status "has a declaration with a closed term at its locator" and the sentence "The library proves (d) for whole V only" (2.3) were not checked this round; pass a of round 1 compared twelve further files.
- **The T2 statements whose side conditions are the library's scale tactic** (1.2(d), 4.19(a)–(c), the print arithmetic of 4.18(b)): read against the cited sections and consistent with them, not recomputed from the scale sequences.

## Source issues

- none

## For the human reviewers

- **Supplier without a text.** SimultaneousArithmeticRealization is cited 24 times on *Needs:* lines and supplies three of the six hypotheses of 3.12(c); it has no accepted design and no line in the merge order, so the dependency check draws no edge to it.
- **Not tested.** OAI26lib carries all 28 Locators lines and one of its files is readable here, so wording and arrangement were compared with that file only; Layers 2, 4 and 5 have the scope of its folders Arrow, Acoustics and Gallery, a layering the filed text (board issue 41810) prescribes.
- **Licence.** The manifest records openai/math at commit 25d68c0 as Apache-2.0; the filed text says the copyright placeholder of its licence is unfilled and the Lean files carry no copyright line. The README restates that library's definitions in its own words.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "53113130744961534fcb0c5b016a5509adb2a874", "job": "RT-InterpolationAtRetainedPlacesPartIII~2b", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x68"} -->
