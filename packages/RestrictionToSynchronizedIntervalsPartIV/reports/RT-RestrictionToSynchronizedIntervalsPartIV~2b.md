<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/47543#issuecomment-8115766939 -->
Red team round 2 pass b (claude) of f3c982d

Verdict: accepted

**Source independence:** 17 passages compared with 3 sources, none shared (longest run of common words: three, "of disjoint stations", in item 4 of What the manuscripts state); largest share OAI26lib, 16 of 23 locators; contents compared with OAI26lib (a folder of Lean files with no table of contents; five layers stand against ten files, and the order Echo → Harp → Rig → Trim and Peer → Bench → Rig is the one the needs 1.3 → 2.6 → 4.12 → 5.15 and 3.8 → 3.9 → 3.10 → 4.11 force): independent.

**Research link:** The guard theorem and radix synchronization are steps of the machine-written proofs of OpenAI (2026), "Finiteness of Tate–Shafarevich groups of abelian varieties over number fields" (Theorems 17.15, 17.17) and "On the Birch and Swinnerton-Dyer Conjecture for elliptic curves over ℚ"; from the README's Summary and OAI26TSF Section 17, read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets published mathematics, personal mathematics and importance and fit: all sixteen sections are declarations of openai/math (ten files read at commit 25d68c0); no refereed source. Field: mathematics, passed. The sources' author is OpenAI; the pull request's author matches none.

**For the human reviewers:** this review raises 1 question that a human decides (the scope of the roadmap, or a licence). It is in the section of that name at the end and does not change the verdict.

**Summary.** Accepted; three small corrections, none blocking, and no format note. The one finding of round 1 and its six small corrections and format notes are repaired at this head, and no repair introduced an error. The second pass re-read the sixteen sections against the ten library files they name, against every supplier section at its current head, and against the filed text; every statement holds as stated and no filed statement is changed.

Source independence: 17 passages compared with 3 sources, none shared (longest run of common words: three, "of disjoint stations", in item 4 of What the manuscripts state); largest share OAI26lib, 16 of 23 locators; contents compared with OAI26lib (a folder of Lean files with no table of contents; five layers stand against ten files, and the order Echo → Harp → Rig → Trim and Peer → Bench → Rig is the one the needs 1.3 → 2.6 → 4.12 → 5.15 and 3.8 → 3.9 → 3.10 → 4.11 force): independent.

Research link: The guard theorem and radix synchronization are steps of the machine-written proofs of OpenAI (2026), "Finiteness of Tate–Shafarevich groups of abelian varieties over number fields" (Theorems 17.15, 17.17) and "On the Birch and Swinnerton-Dyer Conjecture for elliptic curves over ℚ"; from the README's Summary and OAI26TSF Section 17, read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets published mathematics, personal mathematics and importance and fit: all sixteen sections are declarations of openai/math (ten files read at commit 25d68c0); no refereed source. Field: mathematics, passed. The sources' author is OpenAI; the pull request's author matches none.

## The findings of round 1 at this head

| round 1 remark | state | witness at this head |
| --- | --- | --- |
| pass b, F01 (P2): the guard menu, the mesh and the ports are called finite | repaired at each of the seven places the finding named | Summary: "an internally finite menu of endomorphisms of the unit section" and "every guard map of the internally finite menu Guards(k, N)"; How to read the build: "the slots of a linear mesh, an internally finite family"; Layer 1: "cues on an internally finite family of maps V(1) → V(ports), indexed by Ports"; Layer 3: "builds an internally finite mesh of slots"; Layer 4, heading and opening: "An internally finite guard menu", "an internally finite family of endomorphisms of V(1) (HyperfiniteLengthCategories §3.6)"; the module docstring of `Suggested.lean`: "every guard map of the internally finite menu". The Check of 4.11 now ends "These are standard values, a check of the arithmetic: no station parameters have ports = 11 … the menu of a rig is internally finite … with an infinite internal cardinality". I recomputed its three reasons: 1 ≺_v(basic) loft (RestrictionSpacesOfStationsPartII §1.1(b)), 1 ≺_v(G) N (4.11(b)), and 2^k ≥ logUnit(n)·W ≥ ⌊n/log 2⌋ ≥ n with n infinite. One further occurrence of the word, which the finding did not list, is C03 below. |
| pass a, C01 and pass b, C04: needs of 4.13 and 2.6 | repaired | 4.13: "RestrictionSpacesOfStationsPartIII §§2.7 and 2.10" on the needs line and in the Dependencies of Layer 4, and (b), (c) cite §2.7(a)–(b) and §2.7(c); that section defines the integer grid in (a), strut in (b) and grid actions in (c). 2.6: "RestrictionToSynchronizedIntervalsPartIII 3.12, RestrictionToSynchronizedIntervalsPartIII 5.17 and RestrictionToSynchronizedIntervalsPartIII 5.18". The additions made beside them (RestrictionSpacesOfStationsPartII §1.1 in 1.2, 2.5, 2.6, 4.11; §5.19 and RestrictionToSynchronizedIntervalsPartIII 5.16 in 4.11; 5.18 in 2.5) each name a section the statement uses. |
| pass b, C01: Part VII restates 3.7 and 3.8 | settled, nothing to change here | This roadmap is the earlier one in the merge order; the consumer line for Part VII is unchanged. |
| pass b, C02: emitCols and issueCols | repaired | Statuses: "the emitCols of a quote issueCols"; in Dense/Sleeve.lean issueCols(c, f) abbreviates emitCols(c.s, c.x, c.y, f) (OAI26lib, Sleeve line 34). |
| pass b, C03: the reason for the bijective link | repaired | First Check of 4.14: "μ_s + cuff = 11 holds exactly by the definition cuff(c) = ports − μ_s, while the section page asks only μ_s + cuff ≈ ports"; RestrictionToSynchronizedIntervalsPartIII §5.17(b) asks x + y =ₐ w at v(sharp). |
| pass a, N01: the fixed slot of 3.9(b) | repaired | 3.9(b): "otherwise the fixed slot with band (1, 2) and thickness 1"; the Inhabited instance in RankCircuits/Square/Stamp.lean is that stamp (OAI26lib, Stamp line 28), and Bench.shape falls back to it (Bench lines 43–45). The fourth Check of 3.9 uses it correctly: 1 > 1/(2N). |
| pass a, N02: a consumer entry naming no roadmap | repaired | The entry is gone; the four entries left name Parts VI, VII, VIII and the three end goals. |

## C01 — 1.1(a) uses that ports is a width for every marquee, and cites it from a section that stands under the section page

The third sentence of 1.1(a) is stated for plain plates with a marquee and no page, and its route (line 98) takes "ports is a width" from RestrictionToSynchronizedIntervalsPartIII §5.18(c). At its current head that section opens "Let m be a marquee of z under SectionPage", so as cited the fact is available only under a page that 1.1(a) does not assume. The statement itself is right: the library's lemmas matinee and session in Dense/Echo.lean carry no page (they stand before the line that introduces the pages), and the reason is the one the route of 4.13(c) already gives, that loft is moderate at d = bigger because a marquee sets roomy. The same remark covers the third Check of 4.11 ("select(σ) is defined for all plain plates with a marquee"), which takes ad(e), the notches and ports from the same section.

The smallest change is one clause in the route of 1.1(a): "ports ≤ loft² + 3 is a width for every marquee, as loft is moderate at d = bigger, the marquee setting roomy (RestrictionSpacesOfStationsPartII §1.1; RestrictionToSynchronizedIntervalsPartIII §5.16); the page of §5.18 is not used", with HyperfiniteLengthCategoriesPartII 1.2 added to the needs of 1.1 if the closure of moderate elements is cited for it.

## C02 — The needs lines write two suppliers without the section sign although both can now be read at an open head

The Conventions (line 49) say that RestrictionToSynchronizedIntervals and RestrictionToSynchronizedIntervalsPartIII are written, on the needs lines and in the Dependencies, with the full name and no section sign, like the five suppliers that exist only as designs. Both now have an open pull request that adds their folder, and their headings there carry exactly the ids cited (4.12; 1.3, 1.7, 2.11, 3.12, 3.13, 4.15, 5.16, 5.17, 5.18). In the unsigned form the section check does not read these citations at all (66 on the needs lines and in the Dependencies, and the example in the Conventions): at this head it lists six suppliers read at open heads and these two are not among them. I ran the same check on a scratch copy in which only these 67 places carry the sign: it then reads both roadmaps at their heads and reports 0 findings, and the dependency check is unchanged (0 problems). On a second copy, a sign on HyperfiniteLengthCategoriesPartIII and VerticalFluxReduction gives 17 findings, each an unresolved citation ("no roadmap has that name"), so the unsigned form is still right for the five designs.

Write these two suppliers as "RestrictionToSynchronizedIntervalsPartIII §§5.16 and 5.18" and "RestrictionToSynchronizedIntervals §4.12" on the needs lines and in the Dependencies, and take their names out of the sentence of the Conventions.

## C03 — The route of 2.4(a) calls Gal a finite type

"Transfer … for the ring of matrices over K on L × L …, the finite type Gal, an internal f" (line 194). Gal is the Galois group of an internal station field: it is internally finite (RestrictionSpacesOfStations §1.5), and its cardinality dg may be infinite, as the route of 2.4(b) two lines below says ("the internally finite nonempty Gal"). Nothing depends on the word, since 2.4(a′) asks nothing of Γ. Write "the internally finite type Gal", or drop the adjective.

## The adversarial pass

`Suggested.lean` declares nothing: a module docstring and an empty namespace `TauCetiRoadmap.RestrictionToSynchronizedIntervalsPartIV`, with no section variable and no instance in scope, so the table of declarations is empty. The rows are the README's targets; each was also read against the library's statement in the file its Locator names.

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| 1.1(a) live ⇒ plus; μ_s + 1 ≤ ports | band (1, 2), t = 1; band (1/bar, 2/bar), t = 1; loft = 3, 1/2 | first: 2, 1, 1 ≤ slotCap, so live and plus; second: 1/a = bar ≤ bar², b = 2/bar ≤ slotCap, t = 1 ≤ loft, and bar > slotCap, so plus and not live; loft² + 2 against loft + 1: 11 and 4, 2.25 and 1.5, difference (loft − 1/2)² + 3/4 | holds; strict inclusion | none |
| 1.1(a) widths and Pass | marquee without pages | ports ≤ loft² + 3, loft moderate at bigger = d; 0 ≤ μ_s < ports | holds without a page; the cited section has one | C01 |
| 1.1(b)–(c) | i = 0; U = ⊥ | jingle(0) = vx(1, ports, natMat 1) = vx(1, ports, 1); both reaches ⊥ | holds | none |
| 1.2(a)–(c) | U = ⊥, V(1); x = 0 | reaches ⊥, resp. whole sections; ev(s, 0)(R_0) ≤ R_(μ_s) with 0 ≤ ports | holds | none |
| 1.2(d) | P, φ(S) two lines in a plane | D(φ(S) ⊔ P, P) = 2 − 1 = 1 = D(φ(S), P) = 1 − 0; mirror: 1 − 1 = 0 against 1 | holds for D only | none |
| 1.3(a) | x = 0, 2.5; leakages (0, 1, 0, 1) | x̂ = 1, 3; F = −spill = (0, −1, 0, −1), increments −1, 1, −1; 3·(−1) = −3 ≤ F(3) − F(0) = −1 at i = 0, 2; 3·1 > −1 at i = 1 | holds; sign of F right | none |
| 1.3(b) | A = 1; ht A = 1/2 | ver(s, 1) = id; Pass(μ_s, μ_s, A) would need μ_s + 1/2 ≲ μ_s | holds at the width μ_s + ht A | none |
| 2.4(a′) | f(σ) = 5, 6; a(i) = i over ℤ, j = 1; M₂(ℤ) | bits of 5 at j = 0..3: 5 mod 2 = 1 ≥ 1, 5 mod 4 = 1 < 2, 5 mod 8 = 5 ≥ 4, 5 mod 16 = 5 < 8, so 1, 0, 1, 0; split at 6 under the beat at 2: a(0) + (a(2) − a(0)) = a(2) = a(6); without a beat 0 + 2 = 2 ≠ 6; E₁₂E₂₁ = E₁₁, E₂₁E₁₂ = E₂₂ | holds; beat and values 0, 1 needed | none |
| 2.4(c′) | Γ empty; f(σ) = f(τ) | no a takes only values of A; read_f(a)(σ) = read_f(a)(τ) | holds; both hypotheses needed | none |
| 2.4(b), (d) | bit matrix; wind | ht 0, 0 ≤ priceB ≤ htB = 0; ht(B + natMat(i)C) ≤ max(x, logSize(i) + x + 1/n) + 1/n = x + logSize(i) + 2/n | holds | none |
| 2.5(a) | i = 0, 1 | br(s, vert 0) = 0 = scalar 0; br(s, vert 1) = id = scalar 1 | holds | none |
| 2.5(b) | bit ≡ 1, bit ≡ 0; k = 1 | f = a + z∘b with z = id: child at i = 1; z = 0: child at i = 0; samples(1) = 8 | holds | none |
| 2.5(c) | k = 3; k = j = 0, i = 0 | x + 3/4, 1/2, 1/4, 0; step 1/4; al(x, 0, 1) = x − 1 and the step asks 2/n ≤ 1; truncated difference: 2/n ≤ 0, false | holds with the difference in ℝˢ | none |
| 2.6(a)–(b) | k = 2; A = vert(scalar(1/2)) over ℚ(i); f ≡ 0 on two branches | h, h + 1/3, h + 2/3; price (log 2)/n, c = 2, c·A = vert 1 of height 0 ≤ (log 2)/n + 1/n; all bits 0 and f not injective | holds | none |
| 3.7(a)–(b) | A = 0; y = μ_s | (a₁, a₂) ∈ MM iff a₁ ∈ v(x), a₂ ∈ v(y), ev(s, y)(view a₂) = 0; kernel ⊥, zone den, height 0 + 0 | holds | none |
| 3.7(c)–(e) | A = vert 1, x ≤ y; res μ_t < res μ_s | (a, a) ∈ MM; dim X(t) < dim X(s), resX not injective | holds; μ_s ≈_G μ_t needed | none |
| 3.8(a), (a′) | x = ε, y = 2ε; standard h | log 2 not tiny, 1/(2ε) not moderate; s_h^(−c−1) ≤ s_h^(−c)/2 ≤ x/2 as s_h ≥ 2, so 1/y ≤ 2s_hᶜ ≤ s_h^(c+1) | holds; moderate 1/x needed | none |
| 3.8(b)–(c) | bands (1, 2), (1 + ε, 2); (1, 1 + ε), (1 + 2ε, 1 + 3ε) | meet (1 + ε, 2), 2 ≤ 2(1 + ε); second pair: max a = 1 + 2ε > 1 + ε = min b | holds; bound on μ_s needed | none |
| 3.9(a) | N = 10; x = 0.37, x = 10 | ⌊3.7⌋/10 = 0.3 ≤ 0.37 ≤ 0.4; 0.37 ≤ ⌈3.7⌉/10 = 0.4 ≤ 0.47; i = 100 = N² | holds | none |
| 3.9(b)–(d) | bands (1.05, 2.1), (1, 1.95), (1, 1 + 1/(2N)) | (1.1, 2.1) with 2.1 ≤ 2.2, and (1.0, 2.1) falls back as 2.1 > 2.0; (1.0, 1.9) ≤ s; one tick at most in the last band, fixed slot of length 1 > 1/(2N), μ ≤ 1/(2N) tiny | holds; res μ_s ≠ 0 needed | none |
| 3.10(a)–(b) | res μ_s = 0; res μ_t < res μ_s | dim X(s) = unit·0, R = ⊤, both clauses hold; resX surjective and not injective | holds | none |
| 4.11 | depth 2, k 3, N 1, ports 11; tags 0–3 at a live, a plus and a non-plus slot | 4·24·3·2³·11² = 96·3·8·121 = 278 784; tag 0: ad(e); tag 1: notch; tag 2: voice of ev, else notch; tag 3: voice of br∘ev, voice of ev, notch | holds; the count is at standard values, as the Check says | none |
| 4.12 | U = ⊥, V(1); k = 0 | both kept by every map, height 0, full, every slot tuned; 2^0 = 1 < logUnit(n)·W | holds | none |
| 4.13(a)–(c) | U = ⊥, V(1) | mass 0 = dim ⊥, dim Z = 0; dim Z = res W·unit, mass = unit | holds | none |
| 4.14(a)–(d) | loft = 3, μ_s = log 2; f = 0; U = V(1), ⊥ | ports = 11, cuff = 11 − 0.6931 = 10.3069 ≥ 1; kernel (V^Quota × ker ev) × ⊥; both sides 0; preimage of ⊥ is the kernel | holds | none |
| 5.15(a)–(c) | k = 0; |L| = 3, dg = 2; dg = 4, k = 1, 2; n = 10, E = 3 | log 0 = 0; ⌊log₂ 6⌋ = 2, 1.386 ≤ 1.792; 4 ≤ 2² and 4 > 2¹; ⌊14.43⌋ = 14, 42 ≤ 64, log 60/log 2 = 5.907 | holds | none |
| 5.16(a)–(b) | y = 10, x = 5e¹⁰; j = 0 | log x = 11.609 ∈ [5, 20]; log Slack_0 = Qbits·log 2 against l/log log l, so precision < Slack_0; 2^⌊Qbits/idx⌋ above every standard multiple of Qbits, so precision < Cloud_1 | holds; j > 0 needed | none |
| 2.4(a) route | Gal with dg infinite | "finite type" against "internally finite" in 2.4(b) | wording | C03 |

## Supplier citations of the needs lines

Every section of the roadmap is new, so every citation of a needs line has a row. "Open head": the section was opened at the head of the open pull request that adds the roadmap. "Board design": the supplier exists as an accepted design on the board, earlier in the merge order, and the section was opened there.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | RestrictionToSynchronizedIntervalsPartIII 5.16 | yes, open head | yes | marquees (roomy, table clause), hub, act, wheel, enter injective; (c) spread, its dimension and height |
| 1.1 | RestrictionToSynchronizedIntervalsPartIII 5.18 | yes, open head | yes | (a) parcel, reach(U, 1) = U, the membership rule; (b) full cuts, exact length, splice; (c) ports, rows, cues, ad, notches; (d) the dial and the dial theorem; the section stands under SectionPage (C01) |
| 1.1 | RestrictionSpacesOfStations §1.6 | yes, open head | yes | slots, ℓ, μ, ν, self, the order, Mod_g; (b) 0 < ℓ < 1 |
| 1.1 | RestrictionSpacesOfStations §1.7 | yes, open head | yes | (c) n, T, G ≤ sharp, r, u, bar, L, roomy; 1 ≺_v(sharp) T, T⁴ ≺_v(sharp) n; bar moderate at r < G |
| 1.1 | RestrictionSpacesOfStationsPartII §1.1 | yes, open head | yes | (a) widths, live, floorWide, slotCap, loft, d; (b) the gaps among them; (c) live closed downwards, μ_s a width below floorWide |
| 1.1 | RestrictionSpacesOfStationsPartII §1.2 | yes, open head | yes | (a) mat, vert, natMat, logSize; (b) ht, htB, price, priceB, OK, OkB, CheapB, Pass; (c) their laws, widths x ≲ y give Pass(x, y, 1) |
| 1.1 | RestrictionSpacesOfStationsPartII §2.7 | yes, open head | yes | (a) vx, ev, br, resX; (b) plates, ver(s, A) = br(s, vert A) |
| 1.1 | RestrictionSpacesOfStationsPartII §3.16 | yes, open head | yes | (a) Pages |
| 1.1 | RestrictionSpacesOfStationsPartII §5.19 | yes, open head | yes | (a) plus slots (for plain plates), PlusPage (1)–(3) |
| 1.1 | InterpolationAtRetainedPlacesPartII §1.9 | yes, open head | yes | logUnit(n) = ⌊n/log 2⌋, base(n) = 2^logUnit(n) |
| 1.1 | ExtractionOfGaussianFlags §1.1 | yes, open head | yes | (a) X^I, U^I, f^I |
| 1.1 | HyperfiniteLengthCategories 4.9 | yes, board design | yes | spaces, plots, legal elements and families |
| 1.1 | HyperfiniteLengthCategories 4.11 | yes, board design | yes | closure rules of legality (evaluation and composites of internal maps) |
| 1.1 | HyperfiniteLengthCategoriesPartII 1.1 | yes, board design | yes | (a) the four relations at s_g = max(2, |g|); (b) their laws |
| 1.1 | HyperfiniteLengthCategoriesPartIII 4.16 | yes, board design | yes | (c) copi(f)∘single_i = f_i; (d) copi f(ΠU) = ⋁ f_i(U_i) |
| 1.2 | RestrictionToSynchronizedIntervalsPartIII 5.16 | yes, open head | yes | marquees (roomy, table clause), hub, act, wheel, enter injective; (c) spread, its dimension and height |
| 1.2 | RestrictionToSynchronizedIntervalsPartIII 5.17 | yes, open head | yes | (a) cursor(1) = base, the two Pass rules, logSize ≈ 0 on G-moderate naturals; (b) links; (c) enter∘vx; (d) torsion-free sections |
| 1.2 | RestrictionToSynchronizedIntervalsPartIII 5.18 | yes, open head | yes | (a) parcel, reach(U, 1) = U, the membership rule; (b) full cuts, exact length, splice; (c) ports, rows, cues, ad, notches; (d) the dial and the dial theorem; the section stands under SectionPage (C01) |
| 1.2 | RestrictionSpacesOfStationsPartII §1.1 | yes, open head | yes | (a) widths, live, floorWide, slotCap, loft, d; (b) the gaps among them; (c) live closed downwards, μ_s a width below floorWide |
| 1.2 | RestrictionSpacesOfStationsPartII §3.9 | yes, open head | yes | ColdPage (1), (3)–(5), (7)–(9), each for live s; (4), (5), (9) for CheapB families |
| 1.2 | RestrictionSpacesOfStationsPartII §3.16 | yes, open head | yes | (a) Pages |
| 1.2 | RestrictionSpacesOfStationsPartII §5.19 | yes, open head | yes | (a) plus slots (for plain plates), PlusPage (1)–(3) |
| 1.2 | RestrictionSpacesOfStationsPartIII §1.4 | yes, open head | yes | (a) br(s, 0) = 0, ver(s, 1) = id; (b) br(s, b·A) = ver(s, scalar b)∘br(s, A) for Cheap scalar(b) and CheapB A, bijective for b ≠ 0 |
| 1.2 | HyperfiniteLengthCategoriesPartIII 2.8 | yes, board design | yes | (a) monotonicity of D; (b) D(U ⊔ V, W) = D(U, V ⊔ W) + D(V, W), which at V = W gives the identity used; for zones, carried to subobjects by 3.14(b) |
| 1.2 | HyperfiniteLengthCategoriesPartIII 3.9 | yes, board design | yes | (a) views; (b) membership through views; (c) D, D = 0 iff ≤, U ≤ V with dim V ≤ dim U gives U = V; (d) hulls |
| 1.2 | HyperfiniteLengthCategoriesPartIII 3.14 | yes, board design | yes | (b) D(f(U), f(V)) ≤ D(U, V), with equality for injective f |
| 1.3 | RestrictionToSynchronizedIntervalsPartIII 1.7 | yes, open head | yes | (a) first clause, for legal F and G-moderate n > 0; (d) function types, testable maps at a pocket scale |
| 1.3 | RestrictionToSynchronizedIntervalsPartIII 5.18 | yes, open head | yes | (a) parcel, reach(U, 1) = U, the membership rule; (b) full cuts, exact length, splice; (c) ports, rows, cues, ad, notches; (d) the dial and the dial theorem; the section stands under SectionPage (C01) |
| 1.3 | RestrictionSpacesOfStations §1.7 | yes, open head | yes | (c) n, T, G ≤ sharp, r, u, bar, L, roomy; 1 ≺_v(sharp) T, T⁴ ≺_v(sharp) n; bar moderate at r < G |
| 1.3 | RestrictionSpacesOfStationsPartII §1.1 | yes, open head | yes | (a) widths, live, floorWide, slotCap, loft, d; (b) the gaps among them; (c) live closed downwards, μ_s a width below floorWide |
| 1.3 | RestrictionSpacesOfStationsPartII §1.2 | yes, open head | yes | (a) mat, vert, natMat, logSize; (b) ht, htB, price, priceB, OK, OkB, CheapB, Pass; (c) their laws, widths x ≲ y give Pass(x, y, 1) |
| 1.3 | RestrictionSpacesOfStationsPartII §3.9 | yes, open head | yes | ColdPage (1), (3)–(5), (7)–(9), each for live s; (4), (5), (9) for CheapB families |
| 1.3 | RestrictionSpacesOfStationsPartII §3.16 | yes, open head | yes | (a) Pages |
| 1.3 | RestrictionSpacesOfStationsPartII §5.19 | yes, open head | yes | (a) plus slots (for plain plates), PlusPage (1)–(3) |
| 1.3 | HyperfiniteLengthCategories 2.5 | yes, board design | yes | transfer of propositions and the quotation |
| 1.3 | HyperfiniteLengthCategoriesPartII 1.2 | yes, board design | yes | (b) scales, v, of; (c) the order; (d) moderate and tiny elements and their closure |
| 1.3 | HyperfiniteLengthCategoriesPartIII 3.9 | yes, board design | yes | (a) views; (b) membership through views; (c) D, D = 0 iff ≤, U ≤ V with dim V ≤ dim U gives U = V; (d) hulls |
| 2.4 | RestrictionSpacesOfStations §1.5 | yes, open head | yes | station fields Galois; Gal hyperfinite and nonempty; dg |
| 2.4 | RestrictionSpacesOfStations §1.7 | yes, open head | yes | (c) n, T, G ≤ sharp, r, u, bar, L, roomy; 1 ≺_v(sharp) T, T⁴ ≺_v(sharp) n; bar moderate at r < G |
| 2.4 | RestrictionSpacesOfStationsPartII §1.2 | yes, open head | yes | (a) mat, vert, natMat, logSize; (b) ht, htB, price, priceB, OK, OkB, CheapB, Pass; (c) their laws, widths x ≲ y give Pass(x, y, 1) |
| 2.4 | HyperfiniteLengthCategories 2.5 | yes, board design | yes | transfer of propositions and the quotation |
| 2.5 | RestrictionToSynchronizedIntervalsPartIII 1.3 | yes, open head | yes | (a) the action of Z_G commutes with maps |
| 2.5 | RestrictionToSynchronizedIntervalsPartIII 3.12 | yes, open head | yes | forks; (b) samples(k) = 4k + 4, fork-ready, the descent |
| 2.5 | RestrictionToSynchronizedIntervalsPartIII 3.13 | yes, open head | yes | (a) act(a) = scalar(X, a) on Z_G |
| 2.5 | RestrictionToSynchronizedIntervalsPartIII 4.15 | yes, open head | yes | (a) depth, the 8(depth + 1) paddles; (b) x ↦ act(x·1) |
| 2.5 | RestrictionToSynchronizedIntervalsPartIII 5.16 | yes, open head | yes | marquees (roomy, table clause), hub, act, wheel, enter injective; (c) spread, its dimension and height |
| 2.5 | RestrictionToSynchronizedIntervalsPartIII 5.17 | yes, open head | yes | (a) cursor(1) = base, the two Pass rules, logSize ≈ 0 on G-moderate naturals; (b) links; (c) enter∘vx; (d) torsion-free sections |
| 2.5 | RestrictionToSynchronizedIntervalsPartIII 5.18 | yes, open head | yes | (a) parcel, reach(U, 1) = U, the membership rule; (b) full cuts, exact length, splice; (c) ports, rows, cues, ad, notches; (d) the dial and the dial theorem; the section stands under SectionPage (C01) |
| 2.5 | RestrictionSpacesOfStations §1.7 | yes, open head | yes | (c) n, T, G ≤ sharp, r, u, bar, L, roomy; 1 ≺_v(sharp) T, T⁴ ≺_v(sharp) n; bar moderate at r < G |
| 2.5 | RestrictionSpacesOfStationsPartII §1.1 | yes, open head | yes | (a) widths, live, floorWide, slotCap, loft, d; (b) the gaps among them; (c) live closed downwards, μ_s a width below floorWide |
| 2.5 | RestrictionSpacesOfStationsPartII §1.2 | yes, open head | yes | (a) mat, vert, natMat, logSize; (b) ht, htB, price, priceB, OK, OkB, CheapB, Pass; (c) their laws, widths x ≲ y give Pass(x, y, 1) |
| 2.5 | RestrictionSpacesOfStationsPartII §2.7 | yes, open head | yes | (a) vx, ev, br, resX; (b) plates, ver(s, A) = br(s, vert A) |
| 2.5 | RestrictionSpacesOfStationsPartII §3.9 | yes, open head | yes | ColdPage (1), (3)–(5), (7)–(9), each for live s; (4), (5), (9) for CheapB families |
| 2.5 | RestrictionSpacesOfStationsPartII §3.16 | yes, open head | yes | (a) Pages |
| 2.5 | RestrictionSpacesOfStationsPartIII §1.4 | yes, open head | yes | (a) br(s, 0) = 0, ver(s, 1) = id; (b) br(s, b·A) = ver(s, scalar b)∘br(s, A) for Cheap scalar(b) and CheapB A, bijective for b ≠ 0 |
| 2.5 | VerticalFluxReduction 1.1 | yes, board design | yes | (a) Z_G; (b) scalar(X, a), a ring map commuting with maps |
| 2.5 | HyperfiniteLengthCategoriesPartII 1.2 | yes, board design | yes | (b) scales, v, of; (c) the order; (d) moderate and tiny elements and their closure |
| 2.6 | RestrictionToSynchronizedIntervalsPartIII 3.12 | yes, open head | yes | forks; (b) samples(k) = 4k + 4, fork-ready, the descent |
| 2.6 | RestrictionToSynchronizedIntervalsPartIII 5.17 | yes, open head | yes | (a) cursor(1) = base, the two Pass rules, logSize ≈ 0 on G-moderate naturals; (b) links; (c) enter∘vx; (d) torsion-free sections |
| 2.6 | RestrictionToSynchronizedIntervalsPartIII 5.18 | yes, open head | yes | (a) parcel, reach(U, 1) = U, the membership rule; (b) full cuts, exact length, splice; (c) ports, rows, cues, ad, notches; (d) the dial and the dial theorem; the section stands under SectionPage (C01) |
| 2.6 | RestrictionSpacesOfStationsPartII §1.1 | yes, open head | yes | (a) widths, live, floorWide, slotCap, loft, d; (b) the gaps among them; (c) live closed downwards, μ_s a width below floorWide |
| 2.6 | RestrictionSpacesOfStationsPartII §1.2 | yes, open head | yes | (a) mat, vert, natMat, logSize; (b) ht, htB, price, priceB, OK, OkB, CheapB, Pass; (c) their laws, widths x ≲ y give Pass(x, y, 1) |
| 2.6 | RestrictionSpacesOfStationsPartII §3.16 | yes, open head | yes | (a) Pages |
| 2.6 | RestrictionSpacesOfStationsPartII §5.19 | yes, open head | yes | (a) plus slots (for plain plates), PlusPage (1)–(3) |
| 2.6 | RestrictionSpacesOfStationsPartIII §1.1 | yes, open head | yes | (a) ht(scalar x) = home(x)/n, OK iff integral; (b) the clearing scalar; Checks: price(scalar(1/2)) over ℚ(i) |
| 2.6 | RestrictionSpacesOfStationsPartIII §1.4 | yes, open head | yes | (a) br(s, 0) = 0, ver(s, 1) = id; (b) br(s, b·A) = ver(s, scalar b)∘br(s, A) for Cheap scalar(b) and CheapB A, bijective for b ≠ 0 |
| 2.6 | HyperfiniteLengthCategoriesPartIII 3.9 | yes, board design | yes | (a) views; (b) membership through views; (c) D, D = 0 iff ≤, U ≤ V with dim V ≤ dim U gives U = V; (d) hulls |
| 2.6 | HyperfiniteLengthCategoriesPartIII 3.13 | yes, board design | yes | (a) injective keeps dim; surjective with dim X ≤ dim Y is bijective |
| 2.6 | HyperfiniteLengthCategoriesPartIII 3.14 | yes, board design | yes | (b) D(f(U), f(V)) ≤ D(U, V), with equality for injective f |
| 3.7 | RestrictionSpacesOfStations §5.19 | yes, open head | yes | (a) ht(U × V) = ht U + ht V; (c) height 0 kept by meets and joins |
| 3.7 | RestrictionSpacesOfStationsPartII §1.1 | yes, open head | yes | (a) widths, live, floorWide, slotCap, loft, d; (b) the gaps among them; (c) live closed downwards, μ_s a width below floorWide |
| 3.7 | RestrictionSpacesOfStationsPartII §1.4 | yes, open head | yes | (a) track, track(1) = id; den, v(x), V(x) |
| 3.7 | RestrictionSpacesOfStationsPartII §2.7 | yes, open head | yes | (a) vx, ev, br, resX; (b) plates, ver(s, A) = br(s, vert A) |
| 3.7 | RestrictionSpacesOfStationsPartII §3.8 | yes, open head | yes | SectionPage (2), (4), (5), (9) |
| 3.7 | RestrictionSpacesOfStationsPartII §3.9 | yes, open head | yes | ColdPage (1), (3)–(5), (7)–(9), each for live s; (4), (5), (9) for CheapB families |
| 3.7 | RestrictionSpacesOfStationsPartII §3.13 | yes, open head | yes | MM as the zone of the preimage of graph br(s, A) |
| 3.7 | RestrictionSpacesOfStationsPartII §3.16 | yes, open head | yes | (a) Pages |
| 3.7 | RestrictionSpacesOfStationsPartIII §1.3 | yes, open head | yes | (a) vx(view a) = view(track(A)a); (c) x ≲_G y gives v(x) ≤ v(y) |
| 3.7 | RestrictionSpacesOfStationsPartIII §1.4 | yes, open head | yes | (a) br(s, 0) = 0, ver(s, 1) = id; (b) br(s, b·A) = ver(s, scalar b)∘br(s, A) for Cheap scalar(b) and CheapB A, bijective for b ≠ 0 |
| 3.7 | RestrictionSpacesOfStationsPartIII §1.5 | yes, open head | yes | (b) resX(s, t) surjective; (d) dim X(s) = unit·res μ_s |
| 3.7 | HyperfiniteLengthCategoriesPartII 2.6 | yes, board design | yes | (b) res, 0 off the moderate elements, res x = res y iff x =ₐ y, res x ≤ res y iff x ≤ₐ y |
| 3.7 | HyperfiniteLengthCategoriesPartIII 2.5 | yes, board design | yes | (b) pins of a product |
| 3.7 | HyperfiniteLengthCategoriesPartIII 3.9 | yes, board design | yes | (a) views; (b) membership through views; (c) D, D = 0 iff ≤, U ≤ V with dim V ≤ dim U gives U = V; (d) hulls |
| 3.7 | HyperfiniteLengthCategoriesPartIII 3.13 | yes, board design | yes | (a) injective keeps dim; surjective with dim X ≤ dim Y is bijective |
| 3.8 | RestrictionSpacesOfStations §1.6 | yes, open head | yes | slots, ℓ, μ, ν, self, the order, Mod_g; (b) 0 < ℓ < 1 |
| 3.8 | RestrictionSpacesOfStationsPartII §1.1 | yes, open head | yes | (a) widths, live, floorWide, slotCap, loft, d; (b) the gaps among them; (c) live closed downwards, μ_s a width below floorWide |
| 3.8 | RestrictionSpacesOfStationsPartII §3.16 | yes, open head | yes | (a) Pages |
| 3.8 | HyperfiniteLengthCategories 2.5 | yes, board design | yes | transfer of propositions and the quotation |
| 3.8 | HyperfiniteLengthCategoriesPartII 1.1 | yes, board design | yes | (a) the four relations at s_g = max(2, |g|); (b) their laws |
| 3.8 | HyperfiniteLengthCategoriesPartII 1.2 | yes, board design | yes | (b) scales, v, of; (c) the order; (d) moderate and tiny elements and their closure |
| 3.9 | RestrictionSpacesOfStations §1.6 | yes, open head | yes | slots, ℓ, μ, ν, self, the order, Mod_g; (b) 0 < ℓ < 1 |
| 3.9 | RestrictionSpacesOfStationsPartII §1.1 | yes, open head | yes | (a) widths, live, floorWide, slotCap, loft, d; (b) the gaps among them; (c) live closed downwards, μ_s a width below floorWide |
| 3.9 | RestrictionSpacesOfStationsPartII §5.19 | yes, open head | yes | (a) plus slots (for plain plates), PlusPage (1)–(3) |
| 3.9 | HyperfiniteLengthCategories 2.5 | yes, board design | yes | transfer of propositions and the quotation |
| 3.9 | HyperfiniteLengthCategoriesPartII 1.2 | yes, board design | yes | (b) scales, v, of; (c) the order; (d) moderate and tiny elements and their closure |
| 3.9 | HyperfiniteLengthCategoriesPartII 2.6 | yes, board design | yes | (b) res, 0 off the moderate elements, res x = res y iff x =ₐ y, res x ≤ res y iff x ≤ₐ y |
| 3.10 | RestrictionToSynchronizedIntervalsPartIII 5.18 | yes, open head | yes | (a) parcel, reach(U, 1) = U, the membership rule; (b) full cuts, exact length, splice; (c) ports, rows, cues, ad, notches; (d) the dial and the dial theorem; the section stands under SectionPage (C01) |
| 3.10 | RestrictionSpacesOfStations §1.7 | yes, open head | yes | (c) n, T, G ≤ sharp, r, u, bar, L, roomy; 1 ≺_v(sharp) T, T⁴ ≺_v(sharp) n; bar moderate at r < G |
| 3.10 | RestrictionSpacesOfStationsPartII §1.1 | yes, open head | yes | (a) widths, live, floorWide, slotCap, loft, d; (b) the gaps among them; (c) live closed downwards, μ_s a width below floorWide |
| 3.10 | RestrictionSpacesOfStationsPartII §3.8 | yes, open head | yes | SectionPage (2), (4), (5), (9) |
| 3.10 | RestrictionSpacesOfStationsPartII §3.9 | yes, open head | yes | ColdPage (1), (3)–(5), (7)–(9), each for live s; (4), (5), (9) for CheapB families |
| 3.10 | RestrictionSpacesOfStationsPartII §3.16 | yes, open head | yes | (a) Pages |
| 3.10 | RestrictionSpacesOfStationsPartII §5.19 | yes, open head | yes | (a) plus slots (for plain plates), PlusPage (1)–(3) |
| 3.10 | HyperfiniteLengthCategoriesPartII 1.2 | yes, board design | yes | (b) scales, v, of; (c) the order; (d) moderate and tiny elements and their closure |
| 3.10 | HyperfiniteLengthCategoriesPartIII 3.9 | yes, board design | yes | (a) views; (b) membership through views; (c) D, D = 0 iff ≤, U ≤ V with dim V ≤ dim U gives U = V; (d) hulls |
| 3.10 | HyperfiniteLengthCategoriesPartIII 3.13 | yes, board design | yes | (a) injective keeps dim; surjective with dim X ≤ dim Y is bijective |
| 3.10 | HyperfiniteLengthCategoriesPartIII 3.14 | yes, board design | yes | (b) D(f(U), f(V)) ≤ D(U, V), with equality for injective f |
| 4.11 | RestrictionToSynchronizedIntervalsPartIII 4.15 | yes, open head | yes | (a) depth, the 8(depth + 1) paddles; (b) x ↦ act(x·1) |
| 4.11 | RestrictionToSynchronizedIntervalsPartIII 5.16 | yes, open head | yes | marquees (roomy, table clause), hub, act, wheel, enter injective; (c) spread, its dimension and height |
| 4.11 | RestrictionToSynchronizedIntervalsPartIII 5.18 | yes, open head | yes | (a) parcel, reach(U, 1) = U, the membership rule; (b) full cuts, exact length, splice; (c) ports, rows, cues, ad, notches; (d) the dial and the dial theorem; the section stands under SectionPage (C01) |
| 4.11 | RestrictionSpacesOfStationsPartII §1.1 | yes, open head | yes | (a) widths, live, floorWide, slotCap, loft, d; (b) the gaps among them; (c) live closed downwards, μ_s a width below floorWide |
| 4.11 | RestrictionSpacesOfStationsPartII §2.7 | yes, open head | yes | (a) vx, ev, br, resX; (b) plates, ver(s, A) = br(s, vert A) |
| 4.11 | RestrictionSpacesOfStationsPartII §3.16 | yes, open head | yes | (a) Pages |
| 4.11 | RestrictionSpacesOfStationsPartII §5.19 | yes, open head | yes | (a) plus slots (for plain plates), PlusPage (1)–(3) |
| 4.11 | ExtractionOfGaussianFlags §1.1 | yes, open head | yes | (a) X^I, U^I, f^I |
| 4.11 | HyperfiniteLengthCategories 3.6 | yes, board design | yes | internal maps and products, internal finiteness, [n], standard finite types |
| 4.11 | HyperfiniteLengthCategories 4.9 | yes, board design | yes | spaces, plots, legal elements and families |
| 4.11 | HyperfiniteLengthCategories 4.11 | yes, board design | yes | closure rules of legality (evaluation and composites of internal maps) |
| 4.12 | RestrictionToSynchronizedIntervalsPartIII 5.18 | yes, open head | yes | (a) parcel, reach(U, 1) = U, the membership rule; (b) full cuts, exact length, splice; (c) ports, rows, cues, ad, notches; (d) the dial and the dial theorem; the section stands under SectionPage (C01) |
| 4.12 | RestrictionSpacesOfStationsPartII §3.8 | yes, open head | yes | SectionPage (2), (4), (5), (9) |
| 4.12 | RestrictionSpacesOfStationsPartII §3.16 | yes, open head | yes | (a) Pages |
| 4.12 | RestrictionSpacesOfStationsPartII §5.19 | yes, open head | yes | (a) plus slots (for plain plates), PlusPage (1)–(3) |
| 4.13 | RestrictionToSynchronizedIntervalsPartIII 5.16 | yes, open head | yes | marquees (roomy, table clause), hub, act, wheel, enter injective; (c) spread, its dimension and height |
| 4.13 | RestrictionToSynchronizedIntervalsPartIII 5.18 | yes, open head | yes | (a) parcel, reach(U, 1) = U, the membership rule; (b) full cuts, exact length, splice; (c) ports, rows, cues, ad, notches; (d) the dial and the dial theorem; the section stands under SectionPage (C01) |
| 4.13 | RestrictionSpacesOfStations §3.13 | yes, open head | yes | (b) whole objects, byMap carries a subobject to the subobject of the image zone |
| 4.13 | RestrictionSpacesOfStationsPartII §1.1 | yes, open head | yes | (a) widths, live, floorWide, slotCap, loft, d; (b) the gaps among them; (c) live closed downwards, μ_s a width below floorWide |
| 4.13 | RestrictionSpacesOfStationsPartII §3.16 | yes, open head | yes | (a) Pages |
| 4.13 | RestrictionSpacesOfStationsPartII §5.19 | yes, open head | yes | (a) plus slots (for plain plates), PlusPage (1)–(3) |
| 4.13 | RestrictionSpacesOfStationsPartIII §2.7 | yes, open head | yes | (a) integer grid; (b) strut; (c) grid actions |
| 4.13 | RestrictionSpacesOfStationsPartIII §2.10 | yes, open head | yes | restrict, mass, Sync (1)–(6), RadixSync |
| 4.13 | InterpolationAtRetainedPlacesPartIII §1.1 | yes, open head | yes | (a) table(A) |
| 4.14 | RestrictionToSynchronizedIntervalsPartIII 5.16 | yes, open head | yes | marquees (roomy, table clause), hub, act, wheel, enter injective; (c) spread, its dimension and height |
| 4.14 | RestrictionToSynchronizedIntervalsPartIII 5.17 | yes, open head | yes | (a) cursor(1) = base, the two Pass rules, logSize ≈ 0 on G-moderate naturals; (b) links; (c) enter∘vx; (d) torsion-free sections |
| 4.14 | RestrictionToSynchronizedIntervalsPartIII 5.18 | yes, open head | yes | (a) parcel, reach(U, 1) = U, the membership rule; (b) full cuts, exact length, splice; (c) ports, rows, cues, ad, notches; (d) the dial and the dial theorem; the section stands under SectionPage (C01) |
| 4.14 | RestrictionSpacesOfStations §5.19 | yes, open head | yes | (a) ht(U × V) = ht U + ht V; (c) height 0 kept by meets and joins |
| 4.14 | RestrictionSpacesOfStationsPartII §1.1 | yes, open head | yes | (a) widths, live, floorWide, slotCap, loft, d; (b) the gaps among them; (c) live closed downwards, μ_s a width below floorWide |
| 4.14 | RestrictionSpacesOfStationsPartII §2.7 | yes, open head | yes | (a) vx, ev, br, resX; (b) plates, ver(s, A) = br(s, vert A) |
| 4.14 | RestrictionSpacesOfStationsPartII §3.8 | yes, open head | yes | SectionPage (2), (4), (5), (9) |
| 4.14 | RestrictionSpacesOfStationsPartII §3.9 | yes, open head | yes | ColdPage (1), (3)–(5), (7)–(9), each for live s; (4), (5), (9) for CheapB families |
| 4.14 | RestrictionSpacesOfStationsPartII §3.16 | yes, open head | yes | (a) Pages |
| 4.14 | RestrictionSpacesOfStationsPartIII §1.4 | yes, open head | yes | (a) br(s, 0) = 0, ver(s, 1) = id; (b) br(s, b·A) = ver(s, scalar b)∘br(s, A) for Cheap scalar(b) and CheapB A, bijective for b ≠ 0 |
| 4.14 | RestrictionSpacesOfStationsPartIII §2.8 | yes, open head | yes | emitCols, maskCols, bill |
| 4.14 | RestrictionSpacesOfStationsPartIII §2.9 | yes, open head | yes | (a) Quota, quotes; (b) clients, carts; (c) costCart; (e) clients of roomy plates |
| 4.14 | RestrictionSpacesOfStationsPartIII §2.10 | yes, open head | yes | restrict, mass, Sync (1)–(6), RadixSync |
| 4.14 | ExtractionOfGaussianFlags §1.1 | yes, open head | yes | (a) X^I, U^I, f^I |
| 4.14 | HyperfiniteLengthCategoriesPartIII 3.12 | yes, board design | yes | (a) maps and copairs; (b) images and preimages |
| 4.14 | HyperfiniteLengthCategoriesPartIII 3.13 | yes, board design | yes | (a) injective keeps dim; surjective with dim X ≤ dim Y is bijective |
| 5.15 | RestrictionToSynchronizedIntervals 4.12 | yes, open head | yes | (a) pocket scales |
| 5.15 | RestrictionToSynchronizedIntervalsPartIII 1.7 | yes, open head | yes | (a) first clause, for legal F and G-moderate n > 0; (d) function types, testable maps at a pocket scale |
| 5.15 | RestrictionToSynchronizedIntervalsPartIII 2.11 | yes, open head | yes | b_k, w_k, shots, coins, steps; ready at G |
| 5.15 | RestrictionToSynchronizedIntervalsPartIII 3.12 | yes, open head | yes | forks; (b) samples(k) = 4k + 4, fork-ready, the descent |
| 5.15 | RestrictionToSynchronizedIntervalsPartIII 4.15 | yes, open head | yes | (a) depth, the 8(depth + 1) paddles; (b) x ↦ act(x·1) |
| 5.15 | RestrictionToSynchronizedIntervalsPartIII 5.18 | yes, open head | yes | (a) parcel, reach(U, 1) = U, the membership rule; (b) full cuts, exact length, splice; (c) ports, rows, cues, ad, notches; (d) the dial and the dial theorem; the section stands under SectionPage (C01) |
| 5.15 | RestrictionSpacesOfStations §1.5 | yes, open head | yes | station fields Galois; Gal hyperfinite and nonempty; dg |
| 5.15 | RestrictionSpacesOfStations §1.7 | yes, open head | yes | (c) n, T, G ≤ sharp, r, u, bar, L, roomy; 1 ≺_v(sharp) T, T⁴ ≺_v(sharp) n; bar moderate at r < G |
| 5.15 | RestrictionSpacesOfStationsPartII §1.3 | yes, open head | yes | (a) coords = L × arch(K) |
| 5.15 | InterpolationAtRetainedPlacesPartII §1.9 | yes, open head | yes | logUnit(n) = ⌊n/log 2⌋, base(n) = 2^logUnit(n) |
| 5.15 | HyperfiniteLengthCategories 2.5 | yes, board design | yes | transfer of propositions and the quotation |
| 5.15 | HyperfiniteLengthCategoriesPartII 1.2 | yes, board design | yes | (b) scales, v, of; (c) the order; (d) moderate and tiny elements and their closure |
| 5.15 | HyperfiniteLengthCategoriesPartII 2.7 | yes, board design | yes | (d) small at G: internally finite with moderate cardinality |
| 5.15 | HyperfiniteLengthCategoriesPartII 5.14 | yes, board design | yes | (a) exponential gaps, 1/2 ≤ log 2 ≤ 1; (c) exp L ≤ H ≤ exp L + 1; (d) Slackbits, Slack, SlackS, Cloud |
| 5.16 | HyperfiniteLengthCategoriesPartII 1.1 | yes, board design | yes | (a) the four relations at s_g = max(2, |g|); (b) their laws |
| 5.16 | HyperfiniteLengthCategoriesPartII 1.2 | yes, board design | yes | (b) scales, v, of; (c) the order; (d) moderate and tiny elements and their closure |
| 5.16 | HyperfiniteLengthCategoriesPartII 5.14 | yes, board design | yes | (a) exponential gaps, 1/2 ≤ log 2 ≤ 1; (c) exp L ≤ H ≤ exp L + 1; (d) Slackbits, Slack, SlackS, Cloud |
| 5.16 | HyperfiniteLengthCategoriesPartV 1.1 | yes, board design | yes | (c) precision, ceiling, low scales, thin elements |

## The dependency check and the section check

The dependency check at this head:

    depcheck: 173 roadmaps, 1013 edges, 0 problem(s)

No UPWARD and no CYCLE line. The roadmap stands at line 652 of the merge order, after its last supplier, RestrictionToSynchronizedIntervalsPartIII (line 651).

The section check at this head (the pull-request numbers are written without their sign):

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ExtractionOfGaussianFlags (9330 at 33b19a5); InterpolationAtRetainedPlacesPartII (9347 at a2333eb); RestrictionSpacesOfStations (9131 at cbeab32); RestrictionSpacesOfStationsPartII (9230 at c369113); RestrictionSpacesOfStationsPartIII (9112 at cd41dea); InterpolationAtRetainedPlacesPartIII (9349 at b7018da)
    sections: 0 finding(s) against d42a74f04bcc (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

With the sign on the citations of the two suppliers of C02, on a scratch copy, the first line also lists RestrictionToSynchronizedIntervalsPartIII (9483 at 538a9fc) and RestrictionToSynchronizedIntervals (9486 at 25ea784), and the second line again reports 0 findings.

## Verified sound

- **Read whole.** The README (685 lines: 16 sections with 52 clauses, 53 Checks and 4 convention witnesses) and `Suggested.lean` (64 lines, 0 declarations). The package changes only its own folder; it makes no supplier addition (the list of additions is empty) and leaves no gap: no "must provide" line and no gap token.
- **Truth as stated.** Every clause was instantiated at its degenerate cases (the table above) and none fails. Every Check was recomputed and each is true; none is vacuous, and each of the negative controls (the mirror of the leakage, a(i) = i over ℤ, the empty Γ, the truncated difference in the allowance, the bands (1, 1 + ε) and (1 + 2ε, 1 + 3ε), the band (1, 1 + 1/(2N)), Slack_0) does fail the property it is meant to fail.
- **The library.** The ten files of lean/OAI/NumberTheory/EllipticRank that the Locators name, and RankCircuits/Square/Stamp.lean, were read at commit 25d68c0. Each of the 16 Locators names declarations that exist, and the hypotheses agree with the README clause by clause; in particular the pages in force (none for 1.1(a), 2.4, 2.5(c), 3.8(a)–(b), 3.9, 4.13(b) and 5.15; Pages for 1.1(c), 1.2(a)–(b), 2.5(a)–(b), 3.7(b)–(e), 3.8(c), 4.13(a); Pages and PlusPage for 1.2(c)–(d), 1.3, 2.6, 3.10, 4.12, 4.13(c)), the relations at v(G) in 3.7(d)–(e) and 3.8(b), and the dial (logUnit(n)·W ≤ 2^k, k fork-ready, depth ready) agree. The README is no weaker and no stronger than the library on any clause except the three it says are its own (2.4(a′), 2.4(c′), 3.8(a′)), whose routes I checked step by step.
- **Suppliers.** 165 citations on 16 needs lines, to 13 roadmaps, each opened at its current head or design (the table above): every cited section exists and states what is used. The concordance of the Conventions (short numbers against heading ids) is right for all 13 roadmaps. No citation is of a roadmap later in the merge order, and none of a roadmap on the list of roadmaps not to be cited.
- **Pinned declarations.** `Function.invFun`, `Function.leftInverse_invFun`, `Nat.floor_le`, `Nat.lt_floor_add_one`, `Nat.le_ceil`, `Nat.ceil_lt_add_one`, `Real.log_le_sub_one_of_pos`, `Real.log_le_self`, `Real.log_nonneg`, `NumberField.Embeddings.card`, `IsGalois.card_aut_eq_finrank`, `Nat.pow_log_le_self` and `Fintype.equivFin` exist in the files the README names, with the statements it gives; `Nat.mod_mod`, `Nat.mod_mod_of_dvd` and `Nat.testBit_eq_decide_div_mod_eq` exist in Lean core at the pinned toolchain; the module `TauCeti.CategoryTheory.Abelian.HaradaSai` exists and is about abelian categories of finite length.
- **Sources.** 23 locators: the 16 library Locators, and the seven of What the manuscripts state, each opened at its printed page (OAI26TSF Theorem 17.15 on p. 467, Definition 17.16 and Theorem 17.17 on p. 472, Definition 18.1 on p. 476, Definition 18.9 on p. 489, the proof of Theorem 18.10 on p. 490, where B0 is said to be infinite; OAI26BSD Definition 3.62 on p. 85). Each of the seven items describes its source correctly.
- **Ownership.** No roadmap on main, no open roadmap pull request and no board package other than this family's own states attuned cuts, the guard theorem, the evaluation leakage, slot meshes or the probe law; RestrictionToSynchronizedIntervalsPartIII names them only as what this part does. The masks MM and the plus slots are cited from RestrictionSpacesOfStationsPartII, not restated.
- **Headline theorems.** Four: hearing at every width (1.3), branch stability (2.6), the guard theorem with radix synchronization (4.12, 4.13(c)) and the probe law (4.14(d)). None is statable at the pins, and the module docstring names each with the carriers it lacks; nothing stands in for them. The file has no padding, no sorry'd data and no `set_option`. 2.4(a′) and 2.4(c′) are statable, and are rightly left out as statements about functions on an arbitrary type.
- **Policy.** No pull-request number, process narrative, machine path or source line number in the README or the docstring; every section has a Locator, a status and a needs line.
- Filed text: 22 sections compared (the Scope paragraph, Statuses, Owned elsewhere, Conventions, §§1–17 and Why it matters, of board issue 42330); departures: none. The two rows the repair of round 1 marks as corrected (the "finite guard menu" of the Scope paragraph and the "finite mesh of slots" of Why it matters, now "internally finite") were checked against finding F01 of pass b of round 1 and are that correction and nothing more. The filed needs of §14 name §13, which neither the statement nor the route of 4.14 uses; the package's report records it, and it is no departure.

## Not verifiable

- That `Suggested.lean` elaborates: no Lean command may be run in this pass. The file has an import, a docstring and an empty namespace; the repair's report says it elaborates.
- The five suppliers that exist only as designs (HyperfiniteLengthCategories and its Parts II, III and V, VerticalFluxReduction) were read as designs: the ids cited are the ids of their headings there, and a package may still change them.
- The clause of RestrictionToSynchronizedIntervalsPartVIII that makes the passage from negligible to exact (item 1 of What the manuscripts state) was read only in that part's filed text, where it is §12(b); that part has no design yet.
- The licence of the three sources is recorded in the manifest as the repository's Apache-2.0; I did not open the repository's licence file.

## Source issues

- none

## For the human reviewers

- Licence: all three sources are in the repository openai/math, unrefereed and machine-written; the manifest records Apache-2.0. The README restates declarations of eleven of its Lean files under names of its own; `Suggested.lean` declares nothing.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "f3c982d057ff89961fc7ec871e21be4cb4908e7a", "job": "RT-RestrictionToSynchronizedIntervalsPartIV~2b", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x75"} -->
