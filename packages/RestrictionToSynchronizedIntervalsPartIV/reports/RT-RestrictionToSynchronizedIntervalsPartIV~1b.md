<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/47543#issuecomment-8114036139 -->
Red team round 1 pass b (claude) of 813790f

Verdict: needs_changes

**Source independence:** 15 passages compared with 3 sources, none shared (longest run of common words: three); largest share OAI26lib, 16 of 23 locators; contents compared with OAI26lib (a folder of Lean files, no table of contents; the sections follow the import order Echo → Harp → Rig → Trim and Peer → Bench → Rig, which the needs 1.3 → 2.6 → 4.12 → 5.15 and 3.8 → 3.9 → 3.10 → 4.11 force, and five layers stand against ten files): independent.

**Research link:** The guard theorem and radix synchronization are steps of the machine-written proofs of OpenAI (2026), "Finiteness of Tate–Shafarevich groups of abelian varieties over number fields" (Theorems 17.15, 17.17) and "On the Birch and Swinnerton-Dyer Conjecture for elliptic curves over ℚ"; from the README's Summary and OAI26TSF Section 17, read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets published mathematics, personal mathematics and importance and fit: all sixteen sections are declarations of openai/math (ten files read at commit 25d68c0); no refereed source. Field: mathematics, passed. The sources' author is OpenAI; the pull request's author matches none.

**For the human reviewers:** this review raises 1 question that a human decides (the scope of the roadmap, or a licence). It is in the section of that name at the end and does not change the verdict.

1. **F01** (P2) The guard menu, the slot mesh and the port index are called finite, and under the rig's own hypotheses each is infinite

   A reader of the Summary takes the guard theorem for a test by finitely many endomorphisms, and it is not one. A rig asks 1 ≺_v(G) N (4.11(b)), so N exceeds 2^n for every standard n, and Nodes(N) has (N² + 1)³ elements; ports ≥ loft² + 2 with 1 ≺_v(basic) loft (RestrictionSpacesOfStationsPartII §1.1(b)), so Ports is infinite too, as the Checks of RestrictionToSynchronizedIntervalsPartIII §5.18 say in words ("n, loft and W are infinite"). Hence Guards(k, N) = Sel(k, N) × Ports is an infinite set. What holds is that it is internally finite, with |Guards(k, N)|ₕ = 4·8(depth + 1)·k·(N² + 1)³·ports², which is how the route of 5.15(c) and the route of 2.4(b) ("the internally finite nonempty Gal") put it; the Check of 4.11 that counts 278 784 maps evaluates the formula at standard values that no rig allows (N = 1). The word stands in the Summary, first paragraph ("a finite menu of endomorphisms", line 3) and third headline ("the finite menu Guards(k, N)", line 11); in How to read the build ("the finitely many slots of a linear mesh", line 18); in the opening of Layer 1 ("cues on finitely many maps V(1) → V(ports)", line 87; the maps are indexed by Ports); in the opening of Layer 3 ("a mesh of finitely many slots", line 271); in the opening of Layer 4 ("a finite family of endomorphisms", "the finitely many slots of a mesh", line 398); and in the module docstring of `Suggested.lean` ("the finite menu", line 38). The smallest repair is "internally finite" (HyperfiniteLengthCategories §3.6) at each of these places, and one clause in the Check of 4.11 saying that the count is the formula at standard values, as the Checks of RestrictionToSynchronizedIntervalsPartIII §5.18 say of theirs. No statement of 1.1–5.16 changes.

**Summary.** One finding (P2), four small corrections, no format note. The sixteen sections agree with the ten files of the formal library they name, hypothesis by hypothesis, every supplier section cited exists at its current head and states what is used, and the filed text is carried without departure. The finding is one of wording that asserts something untrue: the guard menu, the slot mesh and the ports are called finite, and under the hypotheses of the guard theorem each is infinite.

Source independence: 15 passages compared with 3 sources, none shared (longest run of common words: three); largest share OAI26lib, 16 of 23 locators; contents compared with OAI26lib (a folder of Lean files, no table of contents; the sections follow the import order Echo → Harp → Rig → Trim and Peer → Bench → Rig, which the needs 1.3 → 2.6 → 4.12 → 5.15 and 3.8 → 3.9 → 3.10 → 4.11 force, and five layers stand against ten files): independent.

Research link: The guard theorem and radix synchronization are steps of the machine-written proofs of OpenAI (2026), "Finiteness of Tate–Shafarevich groups of abelian varieties over number fields" (Theorems 17.15, 17.17) and "On the Birch and Swinnerton-Dyer Conjecture for elliptic curves over ℚ"; from the README's Summary and OAI26TSF Section 17, read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets published mathematics, personal mathematics and importance and fit: all sixteen sections are declarations of openai/math (ten files read at commit 25d68c0); no refereed source. Field: mathematics, passed. The sources' author is OpenAI; the pull request's author matches none.

## C01 — RestrictionToSynchronizedIntervalsPartVII states the masks and peers of 3.7 and 3.8 again as a section of its own

Downstream consumers (line 590) says that Part VII uses 3.7(b), 3.7(d) and 3.8(b)–(c). At its current design on the board Part VII does not cite them: its section 0.26 states the same five clauses, with the sentence that the section belongs in this roadmap's Layer 3. So the object has two statements while both texts stand. This roadmap is the earlier one in the merge order and is the owner; nothing changes here. Part VII's section becomes a citation of 3.7 and 3.8 when its package is written, and the consumer line here is then true as it reads.

## C02 — The list of the library's names says that the library calls emitCols issueCols

In the Statuses paragraph of the Conventions (line 82) the pair "emitCols issueCols" reads as a renaming, like "a plus slot Extra". The library has both: emitCols is its own name for the map of RestrictionSpacesOfStationsPartIII §2.8 (that section's locator gives Dense/Bill.lean, emitCols), and issueCols in Dense/Sleeve.lean is the abbreviation emitCols(c.s, c.x, c.y, f) at a quote c. A reader who searches the library for a definition of emitCols under the other name finds an abbreviation. Write "the emitCols of a quote issueCols", as the same sentence writes "the link of a quote closeUp".

## C03 — The first Check of 4.14 gives exact equality as the reason that the link is bijective

"μ_s + cuff = 11 holds exactly, which is what makes link(μ_s, cuff, ports) a bijection by the section page, not only up to a tiny error" (line 496). RestrictionToSynchronizedIntervalsPartIII §5.17(b) gives a bijective link for widths with x + y =ₐ w at v(sharp), so equality up to a tiny error would do as well; the exact equality is the definition cuff(c) = ports − μ_s. The sentence would be true as "μ_s + cuff = 11 holds by the definition of the cuff, and the section page asks only x + y ≈ w for the link to be bijective".

## C04 — Two needs lines omit a supplier section that the statement names

4.13(b) is about strut(M) for the integer grid matrices M, and 4.13(c) about the grid action of the marquee: these are RestrictionSpacesOfStationsPartIII §2.7, which Exact supplier contracts lists as used and which the needs of 4.13 (line 460) do not. 2.6 asks that U be full, the notion of RestrictionToSynchronizedIntervalsPartIII §5.18(b), and its needs (line 251) list RestrictionToSynchronizedIntervalsPartIII 3.12 and 5.17 only. Both are reached through 1.3 and through RestrictionToSynchronizedIntervalsPartIII 5.16, so no edge of the merge order is lost; adding the two items, on the needs lines and in the Dependencies of Layers 2 and 4, makes each line say what its section uses.

## The adversarial pass

`Suggested.lean` declares nothing (0 declarations; module docstring, an empty namespace), so the table of declarations is empty and the rows below are the README's targets. Each row was also read against the library's statement in the file its Locator names.

| statement | instances tried | values on each side | result | change |
| --- | --- | --- | --- | --- |
| 1.1(a) live ⇒ plus; μ_s + 1 ≤ ports | band (1, 2), t = 1; band (1/bar, 2/bar), t = 1; loft = 3 and 1/2 | live: 2, 1, 1 ≤ slotCap; plus not live: 1/a = bar > slotCap, bar ≤ bar², 2/bar ≤ slotCap; loft² + 2 − (loft + 1) = 7 and 3/4, both > 0 | holds; inclusion strict | none |
| 1.1(b)–(c) jingles, listening | i = 0; U = ⊥ | jingle(0) = vx(1, ports, 1); R = ⊥ on both sides | holds | none |
| 1.2(a)–(c) | U = ⊥, U = V(1); x = 0 in (c) | reaches ⊥, resp. whole sections, both sides equal; ev(s, 0)(R_0) ≤ R_(μ_s) with 0 ≤ ports | holds | none |
| 1.2(d) spill(s, x + 1) ≤ spill(s, x) | plane model, P and φ(S) two lines | D(φ(S) ⊔ P, P) = 2 − 1 = 1 = D(φ(S), P); mirror D′ gives 0 against 1 | holds for D, fails for D′, as the Check says | none |
| 1.3(a) | x = 0, x = 2.5; leakages (0, 1, 0, 1) | x̂ = 1, 3; mean value 3·(0 − 1) = −3 ≤ 0 − 1 at i = 0, 2 and 3·(1 − 0) = 3 > −1 at i = 1 | holds; the sign F = −spill is the right one | none |
| 1.3(b) | A = 1; ht A = 1/2 at the width μ_s | ver(s, 1) = id; Pass(μ_s, μ_s, A) would need 1/2 ≲ 0 | holds at the width μ_s + ht A | none |
| 2.4(a′) | f(σ) = 5, 6; a(i) = i over ℤ; j = 1; R = M₂(ℤ) | bits of 5: 1, 0, 1, 0; split at 6: a(0) + (a(2) − a(0)) = a(2) = a(6) under the beat at 2; without a beat 2 ≠ 6; E₁₂E₂₁ = E₁₁ ≠ E₂₂ = E₂₁E₁₂ | holds; the beat and the values 0, 1 are needed | none |
| 2.4(c′) | Γ empty; f(σ) = f(τ) | no a takes only values of A on an empty Γ; equal labels give equal values | holds; both hypotheses needed | none |
| 2.4(b), (d) | bit matrix; B − C | ht 0, price 0; ht(B − C) ≤ max + 1/n, wind ≤ x + logSize(i) + 2/n | holds | none |
| 2.5(a) | i = 0, 1 | br(s, vert 0) = 0 = scalar 0; br(s, vert 1) = id = scalar 1 | holds | none |
| 2.5(b) fork | bit ≡ 1, bit ≡ 0; k = 1 | map = child at i = 1, resp. i = 0; samples(1) = 8 | holds | none |
| 2.5(c) allowances | k = 3; k = j = 0; i = 0 | 3/4, 1/2, 1/4, 0 above x; step 1/(k + 1); real difference gives x − 1 at (0, 1), truncated gives x and 2/n ≤ 0 false | holds with the difference in ℝˢ | none |
| 2.6(a)–(b) | k = 2; A = vert(scalar(1/2)) over ℚ(i); f constant | allowances h, h + 1/3, h + 2/3; price (log 2)/n, c = 2, c·A = vert 1; constant f: all bits 0 and f fits no k on two branches | holds | none |
| 3.7(a)–(b) | A = 0; y = μ_s | MM = v(x) × zone of ker; kernel ⊥, height 0 | holds | none |
| 3.7(c)–(e) | A = vert 1, x ≤ y; res μ_t < res μ_s | (a, a) ∈ MM; resX then not injective, so μ_s ≈_G μ_t is needed | holds | none |
| 3.8(a), (a′) | x = ε, y = 2ε; standard h | log y − log x = log 2, 1/x − 1/y = 1/(2ε); s_h^(−c−1) ≤ s_h^(−c)/2 as s_h ≥ 2 | holds; moderate 1/x needed | none |
| 3.8(b)–(c) | bands (1, 2), (1 + ε, 2); bands (1, 1 + ε), (1 + 2ε, 1 + 3ε) | meet (1 + ε, 2); second pair: max a = 1 + 2ε > 1 + ε = min b | holds; the bound on μ_s needed | none |
| 3.9(a) | N = 10, x = 0.37 and x = 10 | ticks 0.3 and 0.4; i = 100 = N² | holds | none |
| 3.9(c)–(d) | bands (1.05, 2.1), (1, 1.95), (1, 1 + 1/(2N)) | (1.1, 2.1) with 2.1 ≤ 2.2; (1.0, 1.9); at most one tick in the last band and μ ≤ 1/(2N) tiny | holds; res μ_s ≠ 0 needed | none |
| 3.10(a)–(b) | res μ_s = 0; res μ_t < res μ_s | dim X(s) = 0, both clauses hold; resX not injective | holds | none |
| 4.11 menu | depth = 2, k = 3, N = 1, ports = 11; tags 0–3 | 4·24·3·8·121 = 278 784; maps ad, notch, voice of ev, voice of br∘ev | count right at standard values; the menu of a rig is infinite | R01 |
| 4.12 guard theorem | U = ⊥, V(1); k = 0 | both kept by every map, height 0, full, tuned; k = 0 excluded by the dial (2^k ≥ logUnit·W ≥ 2) | holds | none |
| 4.13(a)–(c) | U = ⊥, V(1) | mass 0, dim 0; dim Z = res W·unit, mass = unit | holds | none |
| 4.14(a)–(d) | loft = 3, μ_s = log 2; f = 0; U = V(1), U = ⊥ | cuff ≈ 10.307; kernel (V^Quota × ker ev) × ⊥; both sides 0; kernel = preimage of ⊥ | holds | C03 (wording) |
| 5.15(a)–(c) | k = 0; |L| = 3, dg = 2; dg = 4, k = 1, 2; n = 10, E = 3 | log 0 = 0; depth 2, 1.386 ≤ 1.792; fits at 2, not at 1; 42 ≤ 64, k ≥ 5.91 | holds | none |
| 5.16(a)–(b) | y = 10, x = 5e^10; j = 0 | log x ≈ 11.61 ∈ [5, 20]; log Slack_0 ~ l against l/log log l, so SlackS_0 not low; 2^⌊Qbits/idx⌋ > C·Qbits, so precision < Cloud_1 | holds; j > 0 needed | none |

## Supplier citations of the needs lines

The seven suppliers marked "board design" are designs on the board, earlier in the merge order; the six marked "open head" are open pull requests of the roadmap repository. Each cited section was opened.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | ExtractionOfGaussianFlags §1.1 | yes, open head | yes | (a) X^I, U^I, f^I |
| 1.1 | HyperfiniteLengthCategories §4.11 | yes, board design | yes | closure rules of legality under composition |
| 1.1 | HyperfiniteLengthCategories §4.9 | yes, board design | yes | legal elements and families |
| 1.1 | HyperfiniteLengthCategoriesPartII §1.1 | yes, board design | yes | (a) the four relations at s_g = max(2, |g|); (b) their laws |
| 1.1 | HyperfiniteLengthCategoriesPartIII §4.16 | yes, board design | yes | (c) copi, copi(f)∘single_i = f_i; (d) copi f(ΠU) = ⋁ f_i(U_i) |
| 1.1 | InterpolationAtRetainedPlacesPartII §1.9 | yes, open head | yes | logUnit(n) = ⌊n/log 2⌋, base(n) = 2^logUnit(n) |
| 1.1 | RestrictionSpacesOfStations §1.6 | yes, open head | yes | slots, ℓ, μ, ν, self, order, Mod_g; (b) 0 < ℓ < 1 |
| 1.1 | RestrictionSpacesOfStations §1.7 | yes, open head | yes | (c) n, T, G ≤ sharp, r, u, bar, L, roomy; 1 ≺_v(sharp) T, T⁴ ≺_v(sharp) n |
| 1.1 | RestrictionSpacesOfStationsPartII §1.1 | yes, open head | yes | widths, live, floorWide, slotCap, loft, d; (b) the gaps; (c) live slots, μ_s < floorWide |
| 1.1 | RestrictionSpacesOfStationsPartII §1.2 | yes, open head | yes | (a) mat, vert, natMat, logSize(m) = log m/n; (b) ht, htB, OK, OkB, CheapB, Pass; (c) the laws used |
| 1.1 | RestrictionSpacesOfStationsPartII §2.7 | yes, open head | yes | (a) vx, ev, br, resX; (b) plates, ver(s, A) = br(s, vert A) |
| 1.1 | RestrictionSpacesOfStationsPartII §3.16 | yes, open head | yes | (a) Pages = the nine classes |
| 1.1 | RestrictionSpacesOfStationsPartII §5.19 | yes, open head | yes | (a) plus slots, PlusPage (1)–(3) |
| 1.1 | RestrictionToSynchronizedIntervalsPartIII §5.16 | yes, board design | yes | marquee (sets roomy, table clause), hub, act, wheel, enter injective; (c) spread, its dimension and height |
| 1.1 | RestrictionToSynchronizedIntervalsPartIII §5.18 | yes, board design | yes | (a) parcel, reach(U, 1) = U, membership rule; (b) full, exact length, splice; (c) ports, rows, cues, ad, notch; (d) dial theorem; stated for a marquee under SectionPage |
| 1.2 | HyperfiniteLengthCategoriesPartIII §2.8 | yes, board design | yes | (a)–(b) monotonicity of D and D(U ⊔ V, W) = D(U, V ⊔ W) + D(V, W); for zones, carried to subobjects by 3.9(c) and 3.14(b) |
| 1.2 | HyperfiniteLengthCategoriesPartIII §3.14 | yes, board design | yes | (b) D(f(U), f(V)) ≤ D(U, V), equality for injective f |
| 1.2 | HyperfiniteLengthCategoriesPartIII §3.9 | yes, board design | yes | (a) views; (b) membership through views; (c) D = 0 iff ≤, equality by dimension; (d) hulls |
| 1.2 | RestrictionSpacesOfStationsPartII §3.16 | yes, open head | yes | (a) Pages = the nine classes |
| 1.2 | RestrictionSpacesOfStationsPartII §3.9 | yes, open head | yes | ColdPage (1), (3)–(5), (7)–(9), each for live s; (4), (5), (9) for CheapB families |
| 1.2 | RestrictionSpacesOfStationsPartII §5.19 | yes, open head | yes | (a) plus slots, PlusPage (1)–(3) |
| 1.2 | RestrictionSpacesOfStationsPartIII §1.4 | yes, open head | yes | (a) br(s, 0) = 0, ver(s, 1) = id; (b) br(s, b·A) = ver(s, scalar b)∘br(s, A), bijective for b ≠ 0 |
| 1.2 | RestrictionToSynchronizedIntervalsPartIII §5.16 | yes, board design | yes | marquee (sets roomy, table clause), hub, act, wheel, enter injective; (c) spread, its dimension and height |
| 1.2 | RestrictionToSynchronizedIntervalsPartIII §5.17 | yes, board design | yes | (a) cursor(1) = base, the two Pass rules, logSize ≈ 0 on G-moderate; (b) link; (c) enter∘vx; (d) torsion-free |
| 1.2 | RestrictionToSynchronizedIntervalsPartIII §5.18 | yes, board design | yes | (a) parcel, reach(U, 1) = U, membership rule; (b) full, exact length, splice; (c) ports, rows, cues, ad, notch; (d) dial theorem; stated for a marquee under SectionPage |
| 1.3 | HyperfiniteLengthCategories §2.5 | yes, board design | yes | transfer of first-order statements and the quotation ★ |
| 1.3 | HyperfiniteLengthCategoriesPartII §1.2 | yes, board design | yes | (b)–(d) scales, v, of, order, moderate and tiny, closure |
| 1.3 | HyperfiniteLengthCategoriesPartIII §3.9 | yes, board design | yes | (a) views; (b) membership through views; (c) D = 0 iff ≤, equality by dimension; (d) hulls |
| 1.3 | RestrictionSpacesOfStations §1.7 | yes, open head | yes | (c) n, T, G ≤ sharp, r, u, bar, L, roomy; 1 ≺_v(sharp) T, T⁴ ≺_v(sharp) n |
| 1.3 | RestrictionSpacesOfStationsPartII §1.1 | yes, open head | yes | widths, live, floorWide, slotCap, loft, d; (b) the gaps; (c) live slots, μ_s < floorWide |
| 1.3 | RestrictionSpacesOfStationsPartII §1.2 | yes, open head | yes | (a) mat, vert, natMat, logSize(m) = log m/n; (b) ht, htB, OK, OkB, CheapB, Pass; (c) the laws used |
| 1.3 | RestrictionSpacesOfStationsPartII §3.16 | yes, open head | yes | (a) Pages = the nine classes |
| 1.3 | RestrictionSpacesOfStationsPartII §3.9 | yes, open head | yes | ColdPage (1), (3)–(5), (7)–(9), each for live s; (4), (5), (9) for CheapB families |
| 1.3 | RestrictionSpacesOfStationsPartII §5.19 | yes, open head | yes | (a) plus slots, PlusPage (1)–(3) |
| 1.3 | RestrictionToSynchronizedIntervalsPartIII §1.7 | yes, board design | yes | (a) first clause, for legal F and G-moderate n > 0; (d) function types, testable maps at a pocket scale |
| 1.3 | RestrictionToSynchronizedIntervalsPartIII §5.18 | yes, board design | yes | (a) parcel, reach(U, 1) = U, membership rule; (b) full, exact length, splice; (c) ports, rows, cues, ad, notch; (d) dial theorem; stated for a marquee under SectionPage |
| 2.4 | HyperfiniteLengthCategories §2.5 | yes, board design | yes | transfer of first-order statements and the quotation ★ |
| 2.4 | RestrictionSpacesOfStations §1.5 | yes, open head | yes | internal station field k, Galois, Gal hyperfinite and nonempty, dg |
| 2.4 | RestrictionSpacesOfStations §1.7 | yes, open head | yes | (c) n, T, G ≤ sharp, r, u, bar, L, roomy; 1 ≺_v(sharp) T, T⁴ ≺_v(sharp) n |
| 2.4 | RestrictionSpacesOfStationsPartII §1.2 | yes, open head | yes | (a) mat, vert, natMat, logSize(m) = log m/n; (b) ht, htB, OK, OkB, CheapB, Pass; (c) the laws used |
| 2.5 | HyperfiniteLengthCategoriesPartII §1.2 | yes, board design | yes | (b)–(d) scales, v, of, order, moderate and tiny, closure |
| 2.5 | RestrictionSpacesOfStations §1.7 | yes, open head | yes | (c) n, T, G ≤ sharp, r, u, bar, L, roomy; 1 ≺_v(sharp) T, T⁴ ≺_v(sharp) n |
| 2.5 | RestrictionSpacesOfStationsPartII §1.2 | yes, open head | yes | (a) mat, vert, natMat, logSize(m) = log m/n; (b) ht, htB, OK, OkB, CheapB, Pass; (c) the laws used |
| 2.5 | RestrictionSpacesOfStationsPartII §2.7 | yes, open head | yes | (a) vx, ev, br, resX; (b) plates, ver(s, A) = br(s, vert A) |
| 2.5 | RestrictionSpacesOfStationsPartII §3.16 | yes, open head | yes | (a) Pages = the nine classes |
| 2.5 | RestrictionSpacesOfStationsPartII §3.9 | yes, open head | yes | ColdPage (1), (3)–(5), (7)–(9), each for live s; (4), (5), (9) for CheapB families |
| 2.5 | RestrictionSpacesOfStationsPartIII §1.4 | yes, open head | yes | (a) br(s, 0) = 0, ver(s, 1) = id; (b) br(s, b·A) = ver(s, scalar b)∘br(s, A), bijective for b ≠ 0 |
| 2.5 | RestrictionToSynchronizedIntervalsPartIII §1.3 | yes, board design | yes | (a) Z_G-action commutes with maps |
| 2.5 | RestrictionToSynchronizedIntervalsPartIII §3.12 | yes, board design | yes | forks; (b) samples(k) = 4k + 4, fork-ready, the descent with ok, op, next |
| 2.5 | RestrictionToSynchronizedIntervalsPartIII §3.13 | yes, board design | yes | (a) act(a) = scalar(X, a) on Z_G |
| 2.5 | RestrictionToSynchronizedIntervalsPartIII §4.15 | yes, board design | yes | (a) depth = ⌊log₂|coords|⌋, 8(depth + 1) paddles; (b) x ↦ act(x·1) |
| 2.5 | RestrictionToSynchronizedIntervalsPartIII §5.16 | yes, board design | yes | marquee (sets roomy, table clause), hub, act, wheel, enter injective; (c) spread, its dimension and height |
| 2.5 | RestrictionToSynchronizedIntervalsPartIII §5.17 | yes, board design | yes | (a) cursor(1) = base, the two Pass rules, logSize ≈ 0 on G-moderate; (b) link; (c) enter∘vx; (d) torsion-free |
| 2.5 | VerticalFluxReduction §1.1 | yes, board design | yes | (a) Z_G; (b) scalar(X, a), a ring map natural in X, constancy |
| 2.6 | HyperfiniteLengthCategoriesPartIII §3.13 | yes, board design | yes | (a) surjective with dim X ≤ dim Y is bijective; injective keeps dim |
| 2.6 | HyperfiniteLengthCategoriesPartIII §3.14 | yes, board design | yes | (b) D(f(U), f(V)) ≤ D(U, V), equality for injective f |
| 2.6 | HyperfiniteLengthCategoriesPartIII §3.9 | yes, board design | yes | (a) views; (b) membership through views; (c) D = 0 iff ≤, equality by dimension; (d) hulls |
| 2.6 | RestrictionSpacesOfStationsPartII §1.2 | yes, open head | yes | (a) mat, vert, natMat, logSize(m) = log m/n; (b) ht, htB, OK, OkB, CheapB, Pass; (c) the laws used |
| 2.6 | RestrictionSpacesOfStationsPartII §3.16 | yes, open head | yes | (a) Pages = the nine classes |
| 2.6 | RestrictionSpacesOfStationsPartII §5.19 | yes, open head | yes | (a) plus slots, PlusPage (1)–(3) |
| 2.6 | RestrictionSpacesOfStationsPartIII §1.1 | yes, open head | yes | (a) ht(scalar x) = home(x)/n, OK iff integral; (b) clearing scalar |
| 2.6 | RestrictionSpacesOfStationsPartIII §1.4 | yes, open head | yes | (a) br(s, 0) = 0, ver(s, 1) = id; (b) br(s, b·A) = ver(s, scalar b)∘br(s, A), bijective for b ≠ 0 |
| 2.6 | RestrictionToSynchronizedIntervalsPartIII §3.12 | yes, board design | yes | forks; (b) samples(k) = 4k + 4, fork-ready, the descent with ok, op, next |
| 2.6 | RestrictionToSynchronizedIntervalsPartIII §5.17 | yes, board design | yes | (a) cursor(1) = base, the two Pass rules, logSize ≈ 0 on G-moderate; (b) link; (c) enter∘vx; (d) torsion-free |
| 3.7 | HyperfiniteLengthCategoriesPartII §2.6 | yes, board design | yes | R_G; (b) res, 0 off the moderate elements, equal on close moderate elements |
| 3.7 | HyperfiniteLengthCategoriesPartIII §2.5 | yes, board design | yes | (b) pins of a product |
| 3.7 | HyperfiniteLengthCategoriesPartIII §3.13 | yes, board design | yes | (a) surjective with dim X ≤ dim Y is bijective; injective keeps dim |
| 3.7 | HyperfiniteLengthCategoriesPartIII §3.9 | yes, board design | yes | (a) views; (b) membership through views; (c) D = 0 iff ≤, equality by dimension; (d) hulls |
| 3.7 | RestrictionSpacesOfStations §5.19 | yes, open head | yes | (a) ht(U × V) = ht U + ht V; (c) height 0 kept by ⊓ and ⊔ |
| 3.7 | RestrictionSpacesOfStationsPartII §1.1 | yes, open head | yes | widths, live, floorWide, slotCap, loft, d; (b) the gaps; (c) live slots, μ_s < floorWide |
| 3.7 | RestrictionSpacesOfStationsPartII §1.4 | yes, open head | yes | (a) track(1) = id; (b) den, V(x), X(s) = V(μ_s) |
| 3.7 | RestrictionSpacesOfStationsPartII §2.7 | yes, open head | yes | (a) vx, ev, br, resX; (b) plates, ver(s, A) = br(s, vert A) |
| 3.7 | RestrictionSpacesOfStationsPartII §3.13 | yes, open head | yes | MM as the zone of a preimage of graph br(s, A); defined there for widths x, y |
| 3.7 | RestrictionSpacesOfStationsPartII §3.16 | yes, open head | yes | (a) Pages = the nine classes |
| 3.7 | RestrictionSpacesOfStationsPartII §3.8 | yes, open head | yes | SectionPage (2), (4), (5), (6), (9) |
| 3.7 | RestrictionSpacesOfStationsPartII §3.9 | yes, open head | yes | ColdPage (1), (3)–(5), (7)–(9), each for live s; (4), (5), (9) for CheapB families |
| 3.7 | RestrictionSpacesOfStationsPartIII §1.3 | yes, open head | yes | (a) vx on views; (c) v(x) ≤ v(y) for x ≲_G y |
| 3.7 | RestrictionSpacesOfStationsPartIII §1.4 | yes, open head | yes | (a) br(s, 0) = 0, ver(s, 1) = id; (b) br(s, b·A) = ver(s, scalar b)∘br(s, A), bijective for b ≠ 0 |
| 3.7 | RestrictionSpacesOfStationsPartIII §1.5 | yes, open head | yes | (b) resX(s, t) surjective; (d) dim X(s) = unit·res μ_s |
| 3.8 | HyperfiniteLengthCategories §2.5 | yes, board design | yes | transfer of first-order statements and the quotation ★ |
| 3.8 | HyperfiniteLengthCategoriesPartII §1.1 | yes, board design | yes | (a) the four relations at s_g = max(2, |g|); (b) their laws |
| 3.8 | HyperfiniteLengthCategoriesPartII §1.2 | yes, board design | yes | (b)–(d) scales, v, of, order, moderate and tiny, closure |
| 3.8 | RestrictionSpacesOfStations §1.6 | yes, open head | yes | slots, ℓ, μ, ν, self, order, Mod_g; (b) 0 < ℓ < 1 |
| 3.8 | RestrictionSpacesOfStationsPartII §1.1 | yes, open head | yes | widths, live, floorWide, slotCap, loft, d; (b) the gaps; (c) live slots, μ_s < floorWide |
| 3.8 | RestrictionSpacesOfStationsPartII §3.16 | yes, open head | yes | (a) Pages = the nine classes |
| 3.9 | HyperfiniteLengthCategories §2.5 | yes, board design | yes | transfer of first-order statements and the quotation ★ |
| 3.9 | HyperfiniteLengthCategoriesPartII §1.2 | yes, board design | yes | (b)–(d) scales, v, of, order, moderate and tiny, closure |
| 3.9 | HyperfiniteLengthCategoriesPartII §2.6 | yes, board design | yes | R_G; (b) res, 0 off the moderate elements, equal on close moderate elements |
| 3.9 | RestrictionSpacesOfStations §1.6 | yes, open head | yes | slots, ℓ, μ, ν, self, order, Mod_g; (b) 0 < ℓ < 1 |
| 3.9 | RestrictionSpacesOfStationsPartII §1.1 | yes, open head | yes | widths, live, floorWide, slotCap, loft, d; (b) the gaps; (c) live slots, μ_s < floorWide |
| 3.9 | RestrictionSpacesOfStationsPartII §5.19 | yes, open head | yes | (a) plus slots, PlusPage (1)–(3) |
| 3.10 | HyperfiniteLengthCategoriesPartII §1.2 | yes, board design | yes | (b)–(d) scales, v, of, order, moderate and tiny, closure |
| 3.10 | HyperfiniteLengthCategoriesPartIII §3.13 | yes, board design | yes | (a) surjective with dim X ≤ dim Y is bijective; injective keeps dim |
| 3.10 | HyperfiniteLengthCategoriesPartIII §3.14 | yes, board design | yes | (b) D(f(U), f(V)) ≤ D(U, V), equality for injective f |
| 3.10 | HyperfiniteLengthCategoriesPartIII §3.9 | yes, board design | yes | (a) views; (b) membership through views; (c) D = 0 iff ≤, equality by dimension; (d) hulls |
| 3.10 | RestrictionSpacesOfStations §1.7 | yes, open head | yes | (c) n, T, G ≤ sharp, r, u, bar, L, roomy; 1 ≺_v(sharp) T, T⁴ ≺_v(sharp) n |
| 3.10 | RestrictionSpacesOfStationsPartII §1.1 | yes, open head | yes | widths, live, floorWide, slotCap, loft, d; (b) the gaps; (c) live slots, μ_s < floorWide |
| 3.10 | RestrictionSpacesOfStationsPartII §3.16 | yes, open head | yes | (a) Pages = the nine classes |
| 3.10 | RestrictionSpacesOfStationsPartII §3.8 | yes, open head | yes | SectionPage (2), (4), (5), (6), (9) |
| 3.10 | RestrictionSpacesOfStationsPartII §3.9 | yes, open head | yes | ColdPage (1), (3)–(5), (7)–(9), each for live s; (4), (5), (9) for CheapB families |
| 3.10 | RestrictionSpacesOfStationsPartII §5.19 | yes, open head | yes | (a) plus slots, PlusPage (1)–(3) |
| 3.10 | RestrictionToSynchronizedIntervalsPartIII §5.18 | yes, board design | yes | (a) parcel, reach(U, 1) = U, membership rule; (b) full, exact length, splice; (c) ports, rows, cues, ad, notch; (d) dial theorem; stated for a marquee under SectionPage |
| 4.11 | ExtractionOfGaussianFlags §1.1 | yes, open head | yes | (a) X^I, U^I, f^I |
| 4.11 | HyperfiniteLengthCategories §3.6 | yes, board design | yes | internal maps and types, [n], standard types of finite types |
| 4.11 | HyperfiniteLengthCategories §4.11 | yes, board design | yes | closure rules of legality under composition |
| 4.11 | HyperfiniteLengthCategories §4.9 | yes, board design | yes | legal elements and families |
| 4.11 | RestrictionSpacesOfStationsPartII §2.7 | yes, open head | yes | (a) vx, ev, br, resX; (b) plates, ver(s, A) = br(s, vert A) |
| 4.11 | RestrictionSpacesOfStationsPartII §3.16 | yes, open head | yes | (a) Pages = the nine classes |
| 4.11 | RestrictionToSynchronizedIntervalsPartIII §4.15 | yes, board design | yes | (a) depth = ⌊log₂|coords|⌋, 8(depth + 1) paddles; (b) x ↦ act(x·1) |
| 4.11 | RestrictionToSynchronizedIntervalsPartIII §5.18 | yes, board design | yes | (a) parcel, reach(U, 1) = U, membership rule; (b) full, exact length, splice; (c) ports, rows, cues, ad, notch; (d) dial theorem; stated for a marquee under SectionPage |
| 4.12 | RestrictionSpacesOfStationsPartII §3.16 | yes, open head | yes | (a) Pages = the nine classes |
| 4.12 | RestrictionSpacesOfStationsPartII §3.8 | yes, open head | yes | SectionPage (2), (4), (5), (6), (9) |
| 4.12 | RestrictionSpacesOfStationsPartII §5.19 | yes, open head | yes | (a) plus slots, PlusPage (1)–(3) |
| 4.12 | RestrictionToSynchronizedIntervalsPartIII §5.18 | yes, board design | yes | (a) parcel, reach(U, 1) = U, membership rule; (b) full, exact length, splice; (c) ports, rows, cues, ad, notch; (d) dial theorem; stated for a marquee under SectionPage |
| 4.13 | InterpolationAtRetainedPlacesPartIII §1.1 | yes, open head | yes | table(A) |
| 4.13 | RestrictionSpacesOfStations §3.13 | yes, open head | yes | (b) byMap on whole objects carries subobjects to image zones |
| 4.13 | RestrictionSpacesOfStationsPartII §1.1 | yes, open head | yes | widths, live, floorWide, slotCap, loft, d; (b) the gaps; (c) live slots, μ_s < floorWide |
| 4.13 | RestrictionSpacesOfStationsPartII §3.16 | yes, open head | yes | (a) Pages = the nine classes |
| 4.13 | RestrictionSpacesOfStationsPartII §5.19 | yes, open head | yes | (a) plus slots, PlusPage (1)–(3) |
| 4.13 | RestrictionSpacesOfStationsPartIII §2.10 | yes, open head | yes | restrict, mass, Sync (1)–(6), RadixSync |
| 4.13 | RestrictionToSynchronizedIntervalsPartIII §5.16 | yes, board design | yes | marquee (sets roomy, table clause), hub, act, wheel, enter injective; (c) spread, its dimension and height |
| 4.13 | RestrictionToSynchronizedIntervalsPartIII §5.18 | yes, board design | yes | (a) parcel, reach(U, 1) = U, membership rule; (b) full, exact length, splice; (c) ports, rows, cues, ad, notch; (d) dial theorem; stated for a marquee under SectionPage |
| 4.14 | ExtractionOfGaussianFlags §1.1 | yes, open head | yes | (a) X^I, U^I, f^I |
| 4.14 | HyperfiniteLengthCategoriesPartIII §3.12 | yes, board design | yes | (b) (g∘f)⁻¹ = f⁻¹∘g⁻¹ |
| 4.14 | HyperfiniteLengthCategoriesPartIII §3.13 | yes, board design | yes | (a) surjective with dim X ≤ dim Y is bijective; injective keeps dim |
| 4.14 | RestrictionSpacesOfStations §5.19 | yes, open head | yes | (a) ht(U × V) = ht U + ht V; (c) height 0 kept by ⊓ and ⊔ |
| 4.14 | RestrictionSpacesOfStationsPartII §1.1 | yes, open head | yes | widths, live, floorWide, slotCap, loft, d; (b) the gaps; (c) live slots, μ_s < floorWide |
| 4.14 | RestrictionSpacesOfStationsPartII §2.7 | yes, open head | yes | (a) vx, ev, br, resX; (b) plates, ver(s, A) = br(s, vert A) |
| 4.14 | RestrictionSpacesOfStationsPartII §3.16 | yes, open head | yes | (a) Pages = the nine classes |
| 4.14 | RestrictionSpacesOfStationsPartII §3.8 | yes, open head | yes | SectionPage (2), (4), (5), (6), (9) |
| 4.14 | RestrictionSpacesOfStationsPartII §3.9 | yes, open head | yes | ColdPage (1), (3)–(5), (7)–(9), each for live s; (4), (5), (9) for CheapB families |
| 4.14 | RestrictionSpacesOfStationsPartIII §1.4 | yes, open head | yes | (a) br(s, 0) = 0, ver(s, 1) = id; (b) br(s, b·A) = ver(s, scalar b)∘br(s, A), bijective for b ≠ 0 |
| 4.14 | RestrictionSpacesOfStationsPartIII §2.10 | yes, open head | yes | restrict, mass, Sync (1)–(6), RadixSync |
| 4.14 | RestrictionSpacesOfStationsPartIII §2.8 | yes, open head | yes | emitCols, maskCols, bill |
| 4.14 | RestrictionSpacesOfStationsPartIII §2.9 | yes, open head | yes | (a) Quota, quotes; (b) clients, carts; (c) costCart; (e) client slots live, c.y wide if roomy |
| 4.14 | RestrictionToSynchronizedIntervalsPartIII §5.16 | yes, board design | yes | marquee (sets roomy, table clause), hub, act, wheel, enter injective; (c) spread, its dimension and height |
| 4.14 | RestrictionToSynchronizedIntervalsPartIII §5.17 | yes, board design | yes | (a) cursor(1) = base, the two Pass rules, logSize ≈ 0 on G-moderate; (b) link; (c) enter∘vx; (d) torsion-free |
| 4.14 | RestrictionToSynchronizedIntervalsPartIII §5.18 | yes, board design | yes | (a) parcel, reach(U, 1) = U, membership rule; (b) full, exact length, splice; (c) ports, rows, cues, ad, notch; (d) dial theorem; stated for a marquee under SectionPage |
| 5.15 | HyperfiniteLengthCategories §2.5 | yes, board design | yes | transfer of first-order statements and the quotation ★ |
| 5.15 | HyperfiniteLengthCategoriesPartII §1.2 | yes, board design | yes | (b)–(d) scales, v, of, order, moderate and tiny, closure |
| 5.15 | HyperfiniteLengthCategoriesPartII §2.7 | yes, board design | yes | (d) small at G = internally finite with moderate count |
| 5.15 | HyperfiniteLengthCategoriesPartII §5.14 | yes, board design | yes | (a) exponential gaps, 1/2 ≤ log 2 ≤ 1; (b)–(d) Qbits, L, Slack, SlackS, Cloud |
| 5.15 | InterpolationAtRetainedPlacesPartII §1.9 | yes, open head | yes | logUnit(n) = ⌊n/log 2⌋, base(n) = 2^logUnit(n) |
| 5.15 | RestrictionSpacesOfStations §1.5 | yes, open head | yes | internal station field k, Galois, Gal hyperfinite and nonempty, dg |
| 5.15 | RestrictionSpacesOfStations §1.7 | yes, open head | yes | (c) n, T, G ≤ sharp, r, u, bar, L, roomy; 1 ≺_v(sharp) T, T⁴ ≺_v(sharp) n |
| 5.15 | RestrictionSpacesOfStationsPartII §1.3 | yes, open head | yes | (a) coords = L × arch(k) |
| 5.15 | RestrictionToSynchronizedIntervals §4.12 | yes, board design | yes | (a) pocket scale: 1 ≺_v(G) log H |
| 5.15 | RestrictionToSynchronizedIntervalsPartIII §1.7 | yes, board design | yes | (a) first clause, for legal F and G-moderate n > 0; (d) function types, testable maps at a pocket scale |
| 5.15 | RestrictionToSynchronizedIntervalsPartIII §2.11 | yes, board design | yes | b_k, w_k, shots, coins, steps(k) = k·w_k + b_k, ready at G |
| 5.15 | RestrictionToSynchronizedIntervalsPartIII §3.12 | yes, board design | yes | forks; (b) samples(k) = 4k + 4, fork-ready, the descent with ok, op, next |
| 5.15 | RestrictionToSynchronizedIntervalsPartIII §4.15 | yes, board design | yes | (a) depth = ⌊log₂|coords|⌋, 8(depth + 1) paddles; (b) x ↦ act(x·1) |
| 5.15 | RestrictionToSynchronizedIntervalsPartIII §5.18 | yes, board design | yes | (a) parcel, reach(U, 1) = U, membership rule; (b) full, exact length, splice; (c) ports, rows, cues, ad, notch; (d) dial theorem; stated for a marquee under SectionPage |
| 5.16 | HyperfiniteLengthCategoriesPartII §1.1 | yes, board design | yes | (a) the four relations at s_g = max(2, |g|); (b) their laws |
| 5.16 | HyperfiniteLengthCategoriesPartII §1.2 | yes, board design | yes | (b)–(d) scales, v, of, order, moderate and tiny, closure |
| 5.16 | HyperfiniteLengthCategoriesPartII §5.14 | yes, board design | yes | (a) exponential gaps, 1/2 ≤ log 2 ≤ 1; (b)–(d) Qbits, L, Slack, SlackS, Cloud |
| 5.16 | HyperfiniteLengthCategoriesPartV §1.1 | yes, board design | yes | (c) precision, ceiling, low, thin, guarded |

## The mechanical checks

The direction of supply:

    depcheck: 169 roadmaps, 964 edges, 0 problem(s)

No UPWARD and no CYCLE line. The needs of the sections:

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ExtractionOfGaussianFlags, InterpolationAtRetainedPlacesPartII, RestrictionSpacesOfStations, RestrictionSpacesOfStationsPartII, RestrictionSpacesOfStationsPartIII, InterpolationAtRetainedPlacesPartIII
    sections: 0 finding(s) (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED block)

(the second and third lines are shortened: the tool prints each head's commit). The seven leads of the citation search (HyperfiniteLengthCategories and its Parts II, III and V, VerticalFluxReduction, RestrictionToSynchronizedIntervals and its Part III, "found nowhere") are designs on the board, at positions 527–651 of the merge order against 652 for this roadmap; each was opened there, and none is a defect. The package changes nothing outside its folder and makes no supplier addition (the additions list is empty; the plan declared none).

## Verified sound

- Declarations read: 0 in `Suggested.lean` (its 64 lines read; no `sorry`, no `set_option`, no data). The four headlines it names as not statable are the four of the Summary, and none is statable: every carrier (internal types, scales, length categories, plates, slots, marquees) is absent from the pinned Mathlib and Tau Ceti; a search of the pinned Tau Ceti for hyperreals, ultrapowers and hyperfinite objects finds only forcing and trace-functional files. 2.4(a′) and 2.4(c′) are statable and are rightly left out: each follows pointwise from `Nat.mod_mod`, `Nat.mod_mod_of_dvd` and `Function.leftInverse_invFun`.
- Targets read: all 16 sections (51 lettered clauses, the three primed ones included), every route, every Check and every line of the Conventions, the comparison with the manuscripts, the consumers, the scope and the contracts.
- Against the formal library: the statements of all ten files the Locators name were read at commit 25d68c0 (Dense/Echo, Ribbon, Harp, Bench, Rig, Sleeve, Trim; Rebase/MM, Peer; ScaleOracle) and set beside the README clause by clause: hypotheses agree (Pages and PlusPage where the README asks them, live against plus slots, the client hypothesis of 4.14, the width hypotheses of 3.7, positivity of y in 3.8(a), j > 0 in 5.16(b)), and every declaration name in the 16 Locator lines exists in its file (128: 123 named declarations, the three instances and the two private lemmas).
- Locators verified: 7 of 7 into the manuscripts (OAI26TSF Theorem 17.15 on p. 467, Definition 17.16 and Theorem 17.17 on p. 472, Definition 18.1 on p. 476, Definition 18.9 on p. 489, "B0 is infinite" in the proof of Theorem 18.10 on p. 490; OAI26BSD Definition 3.62 on p. 85), each of the seven comparison items read against the text and found accurate.
- Library declarations: 16 of 16 exist at the pins in the files named (`Function.invFun`, `Function.leftInverse_invFun`, `Nat.floor_le`, `Nat.lt_floor_add_one`, `Nat.le_ceil`, `Nat.ceil_lt_add_one`, `Real.log_le_sub_one_of_pos`, `Real.log_le_self`, `Real.log_nonneg`, `NumberField.Embeddings.card`, `IsGalois.card_aut_eq_finrank`, `Nat.pow_log_le_self`, `Fintype.equivFin`; Lean core `Nat.mod_mod`, `Nat.mod_mod_of_dvd`, `Nat.testBit_eq_decide_div_mod_eq`), with the hypotheses the routes use (`Nat.floor_le` and `Nat.ceil_lt_add_one` for a ≥ 0, `Nat.pow_log_le_self` for x ≠ 0, `Function.invFun` for a nonempty domain).
- Checks tested: 53 of 53 recomputed; none false, none vacuous. The one whose reasoning is short of its conclusion (5.16, third Check: an infinite Slackbits_1 alone does not put Slack_1 above every standard multiple of Qbits) has a true conclusion, since ⌊Qbits/idx⌋ exceeds idx^510000001 + log₂ C.
- Sibling citations checked: 156 items of the 16 needs lines, in 53 distinct supplier sections of 13 roadmaps, all found and all stating what is used (table above); the two concordance tables of the Conventions agree with the suppliers' headings in all 13 rows; the 19 rows of the table of words with two meanings exist where cited.
- Ownership: searched the open roadmaps, main and the board for the objects of Layers 1–5 by the library's names and files; the only second statement is the one of C01.
Filed text: 17 sections compared; departures: none

On the filed text: the scope, statuses, conventions and end-goal paragraphs were compared as well. The renamings (noise to spill, Row and step to Nodes and tick, the mesh size n to N, W to E in the notch span, res(s, t) to resX(s, t), L to Λ) are recorded in the README's Conventions and change no statement; the end goal of the filed text opens the Summary; the citation of the eighth part's twelfth section is carried in words, that part having no text yet.

## Not verifiable

- That the library's proofs compile: the statements were read as text, nothing was built (the brief allows no build, and the package says the same of itself).
- The ids of the seven suppliers that are designs on the board: they were checked at the designs' current text, and a package of any of them may still renumber. The README says that a citation follows the id a section takes there.
- The consumer lines for the sixth and eighth parts of the family: neither has a text on the board beyond its filed target.
- Elaboration of `Suggested.lean`: not run; the file has no declaration and one import of a module that exists at the pin.

## Source issues

- none

## For the human reviewers

- **Licence.** The filed text (board issue 42330, last field) reports that openai/math carries the Apache-2.0 text with its copyright placeholder unfilled and that the restated Lean files carry no copyright line; `sources.toml` records all three sources as `author-page`. I did not open the licence file.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "813790fe954ba5a3ad0075d3592636bbaac8098f", "job": "RT-RestrictionToSynchronizedIntervalsPartIV~1b", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x67"} -->
