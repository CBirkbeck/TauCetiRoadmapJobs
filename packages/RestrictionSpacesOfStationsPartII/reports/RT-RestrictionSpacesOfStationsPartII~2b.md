<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/45747#issuecomment-8088095781 -->
Red team round 2 pass b (claude) of 9737f0d

Verdict: accepted

> [!WARNING]
> **Possibly out of scope.** Field: number theory (mathematics), passed. Every source is an unrefereed OpenAI Math Release preprint or its Lean library (venues read in the texts and the manifest); the maintainers' decision 1 (formal Lean developments) covers the plates, pages, crops, wraps of length 2B and factories, which openai/math carries. It does not cover 4.21, the only statement of `Suggested.lean`, nor 5.20(c): both are the package's own short consequences, in neither development and in no refereed source. No cited author matches the pull request's.
>
> A maintainer decides whether this roadmap belongs in the project. This is not a finding and does not change the verdict.

**Source independence:** 12 passages compared with 3 sources (README 1.2, 3.8, 3.9, 3.10, 3.11 and 3.15 with OAI26TSF Definition 16.2, §16.1.3, Definition 16.9, Theorem 16.10 and Example 16.7; 3.15 with OAI26BSD Definition 4.13; 1.1, 3.13, 3.14, 3.15 and 5.19 with the docstrings of OAI26lib), none shared beyond 7 consecutive words (3.8, OAI26TSF line 21852); largest share OAI26lib, on 21 of 21 Locators lines; contents compared with OAI26lib's file list: the five layers are the roadmap's own, sections 3.8–3.15 each restate one structure of one file, as the filed text prescribes.

**Research link:** the plates and pages are the formal form of the restriction-space hypotheses of OpenAI (2026), Finiteness of Tate–Shafarevich groups, §16.1, recalled in OpenAI (2026), On the Birch and Swinnerton-Dyer Conjecture, §3.4.1, which those manuscripts use for their finiteness and rank results; README Summary and both texts, read at those sections.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** Possibly out of scope: 4.21(a), the only statement of `Suggested.lean`, and 5.20(c) are the package's own, in neither the formal development nor a refereed source. No finding (P1 or P2); one small correction and two format notes, none blocking. Every remark of round 1 is repaired at this head and no repair introduced an error. The whole README and `Suggested.lean` were read again, all 50 Checks recomputed, eight files of the formal library that this reviewer had not opened before compared field by field with the clauses that restate them, and all 130 supplier citations of the *Needs:* lines opened at the suppliers' current texts.

## The remarks of round 1 at this head

| remark | status | witness at 9737f0d |
| --- | --- | --- |
| a/C01, b/C01 (`IsTensorUnitAt.mul` is padding) | repaired | `Suggested.lean` declares `tensorLiftGenerators`, `IsTensorLiftAt` and `IsTensorLiftAt.norm_le_one` only; the bullet "Formal statements" reads "The closure of tensor units under products (4.21(b)) follows from the definitions in two lines and is stated in this README only"; 4.21(b) keeps the statement, without a Lean name. The three lemmas the docstring names (`Subring.mul_mem`, `map_mul`, `norm_mul`) exist at the pin. |
| a/C02 (consumers that are filed targets only) | repaired | "InterpolationAtRetainedPlaces and its Parts II–V are to prove …", "RestrictionToSynchronizedIntervals and its Parts II–VIII are to use …", "InternalWeakCurvesPartII is to use …". The line on RestrictionSpacesOfStationsPartV now lists 1.1, 1.2, 1.6, 2.7, 3.10 and 4.18; at that roadmap's open head these are exactly the sections it cites (§§1.1, 1.2, 1.6, 2.7, 3.10, 4.18, counted by search; no other id of this roadmap occurs). |
| a/C03 (n = 4 in the Check of 1.6) | repaired | "The notch of (c) is the transfer of the notch of standard stamps at a standard n, so its formula can be tested at a standard n = 4, which is not the n of a station." The library's `Stamp.notch` does take n, i ∈ ℕ (Rect/Notch.lean), and `notch` is its transfer at n = z.n. |
| a/C04, b/C02 (4.21 and §0.23 each sending the text to the other roadmap) | repaired | 4.21 opens "This section belongs beside the tensor lifts and tensor units, which RestrictionSpacesOfStationsPartIV states in its Layer 0 (§0.23), and is stated here"; the Scope bullet says the same. Ownership is single: the definitions in RestrictionSpacesOfStationsPartIV §0.23 (earlier in the merge order), 4.21 here. |
| a/N01 (manifest locator) | repaired | `sources.toml` has "Definition 16.2 (pp. 437–438)" and "Definitions 16.4 and 16.6"; Definition 16.2 starts on p. 437 and runs onto p. 438 (OAI26TSF lines 21834–21850). |
| a/N02 (three meanings of h) | repaired | "h alone is the scale of z … in 3.11(19)–(20) and 3.14(12)–(13) h is an element of ℝˢ moderate at G, in 5.19(c)(1) an element of ℝˢ with 0 ≤ h ≤ bar, and in 4.18 the exponent of a universal order"; each occurrence of h in the README falls under one clause (AirPage's field has 0 ≤ h and h ≤ bar, RB/Raw.lean). |
| b/C03 (a page clause listed as a junk value) | repaired | "and, for plates satisfying the hot page, the hot object Y(s, p, m) of a slot s that is not live is the window Vy(μ_s, p) (3.11(18))". |
| b/N01 (unsigned ids of the three HyperfiniteLengthCategories roadmaps) | settled, not actionable now | The reason given stands: those three roadmaps are still on no branch of the roadmap repository, so a signed citation of them cannot be resolved. Kept below as N02, for the port. |
| b/N02 (3.8 uses HyperfiniteLengthCategoriesPartIII 3.14) | repaired | The *Needs:* lines of 3.8 and of 2.7, and their sentences in the Dependencies, end with `HyperfiniteLengthCategoriesPartIII 3.14`; §3.14(a) there has subobjects as objects, "f from U to V when f(U) ≤ V" and the projections. |
| b, question (which chassis the second Check of 3.16 uses) | answered | "Take any chassis with unit = 0 (the unit of a motor is any element of R, 1.4(a), so every chassis gives one)"; the conclusion is now "on every chassis", with the witness dim V(1) = 0 against res 1 = 1. Recomputed below. |

## C01 — The module docstring lists the comparison of 1.3(b) among the headline theorems that cannot be stated, and the reason it gives does not hold

A reader of `Suggested.lean` is told that four results are "not statable at the pins"; three of them are the headline theorems of the Summary (crops, wraps, factories), and the fourth, "the comparison of kit coordinates with conjugates (README 1.3(b), (c))", is said to lack "the kits of RestrictionSpacesOfStations Layer 1". The README does not count it as a headline: the Summary lists four results under "What this part proves" and 1.3 is not among them, and the bullet "Formal statements" says "The other headline theorems, the crops of 1.5, the wraps of 5.20 and the factories of 3.16(b)", naming 1.3 separately. Nor is a kit a missing carrier in the sense of the other three: by RestrictionSpacesOfStations §1.4 it is a ℤ-basis of O_K indexed by the embeddings K → ℂ, two real matrices and a real cost, all of which Mathlib has. What keeps 1.3(b) out of the file is that it is RestrictionSpacesOfStations §1.4(a) with the constants gathered (n_K = e^(log n_K), 1 ≤ e, 2 ≤ e; the route of 1.3 says so), so it would test nothing.

The smallest change: drop the last bullet of the docstring's list and the clause "1.3 needs the kits of RestrictionSpacesOfStations §1.4" of "Formal statements"; or keep both and say that 1.3(b) is not a headline, being §1.4(a) of that roadmap with the constants gathered, kits being that roadmap's.

## N01 — Six sections use res in their clauses and do not list HyperfiniteLengthCategoriesPartII 2.6

3.9 (clauses (2), (11)), 3.12, 3.13, 3.14, 3.15 and 5.19 write res in their statements, and their *Needs:* lines omit `HyperfiniteLengthCategoriesPartII 2.6`, which 3.8, 3.11 and 3.16 list; 3.13 and 3.15 also use ≲ without `HyperfiniteLengthCategoriesPartII 1.1`. Each reaches both through 1.4 or 1.2, so no edge between roadmaps is lost. In the Layer 3 Dependencies, "Its Checks alone use 3.8 and HyperfiniteLengthCategoriesPartII 2.6" (of 3.9) is then inexact for 2.6.

## N02 — For the port: the ids of the three HyperfiniteLengthCategories roadmaps carry no section sign

They are written with the roadmap's full name before every id, as the Conventions say; the signs come back when those roadmaps are on main or in an open pull request. All 67 ids were checked by hand (table below).

## Headline theorems

From the Summary: crops of free bars (1.5(b), (c)); wraps (5.20(b), (c)); factories (3.16(b)); tensor lifts are integral (4.21). The first three are about length categories at a scale with rolling actions and free bars, and, for factories, station parameters, gauges and plates; none of these carriers is in the pinned Mathlib or Tau Ceti (searched by object: no length category at a scale, rolling action or free bar in either), and the docstring names each with what it lacks. A statement in the classical model (finite abelian p-groups) would be a stand-in and is rightly absent. 4.21(a) is stated. No statable headline is absent. Padding: none left; `IsTensorLiftAt.norm_le_one` needs the subring of integral maps to be built and shown to contain T_p(K), which is not one tactic or one library lemma.

## The adversarial pass

Declarations of `Suggested.lean`. There is no `variable` block: every binder stands in the declaration's own signature, and the elaborated types (read, not re-elaborated) carry `[Fact (Nat.Prime p)]`, `[Field K]`, σ and v. Mathlib's `AlgEquiv` at the pin asks only `[SMul R A]` (Mathlib/Algebra/Algebra/Equiv.lean), so `K ≃ₐ[ℚ] K` is typed for every field, and it is the group of ring automorphisms of K: a field automorphism fixes the image of ℚ, also in characteristic p, where the cast of ℚ is num/den with 1/0 = 0.

| declaration | section and context | instances tried | values on each side | result |
| --- | --- | --- | --- | --- |
| `tensorLiftGenerators` | Layer 4, 4.21; `(p : ℕ) [Fact p.Prime] (K) [Field K]` | K = ℚ, p = 3, a = 2, 1/3; K = 𝔽₃, p = 3 | ‖2‖₃ = 1 ≤ 1: in; ‖1/3‖₃ = 3: out; 𝔽₃ has no ring map to ℂ_3 (3 = 0 against 3 ≠ 0), so every constant and every twist is in | the set T_p(K) of RestrictionSpacesOfStationsPartIV §0.23; `σ.symm a` is σ⁻¹(a) |
| `IsTensorLiftAt` | same, `{K}` | ℚ at 3: 3, 6, 1/3 | 3 = 1 + 1 + 1 and 6 lie in every subring; 1/3 is excluded by 4.21(a) | the definition of §0.23, real body |
| `IsTensorLiftAt.norm_le_one` | same; σ and v explicit | ℚ at 3 with f = 6; ℚ(i) at 5 with f = (1, 0); 𝔽₃ | ‖6‖₃ = 1/3 ≤ 1; values 1 and 0, norms 1 and 0; vacuous. The maps with ‖v(f σ)‖ ≤ 1: 0, 1, sums by `PadicComplex.isNonarchimedean`, products by `norm_mul`, and σ ↦ σ⁻¹(a) since v∘σ⁻¹ is a ring map | true as typed, at the generality of README 4.21(a) |

README targets. "Lib" means that the clause was compared in this pass with the library file named, at commit 25d68c0.

| statement | instances tried | values on each side | result | change |
| --- | --- | --- | --- | --- |
| 1.1(b), (c), Checks | band (1, 2), t = 1; t = 2·slotCap; loft; roomy on and off | b = 2 ≤ slotCap, 1/a = 1, μ = log 2 = 0.6931 < floorWide; 2·slotCap > slotCap, still a stamp (t > 0, b ≤ 2a); loft moderate at bigger, not at basic. Lib Rect/Guards.lean: basic, bigger, d, floorWide, slotCap, Live, Width, Wide, Dyad as stated | hold | none |
| 1.2(c), (d), Checks | p·1; scalar(1/2); x = log p/(2n), x = −1; m = 0 | ht = log p/n = fare(p, 1); ht = 0, price = log 2/n (any clearing b has b/2 integral, so logHouse b ≥ log 2; b = 2 clears at log 2); step 1, fare log p/n ≥ x; step 0; log 0 = 0 | hold | none |
| 1.3(b), Checks | ℚ(i), kit (1, i), cost 0, x = 1 + i; act((1/2)) | surcharge 1.6931; √2 = 1.414 ≤ e^1.6931 = 5.44; coordinates 1 ≤ e^2.0397 = 7.69; n_K·e^cost·2 ≤ e^surcharge as 2 ≤ e; act = 0 against x/2 ≠ 0 | hold | C01 on the docstring |
| 1.4(a), (c), Checks | (ℤ/p⁴)^m, B = 2 | film (ℤ/p³)^m, window (ℤ/p²)^m, length 2m = B·m; dimensions 2B, 3B/2, B/2, B times the mass; track(0) = track(0) + track(0) | hold | none |
| 1.5(b), (c), Checks | (ℤ/p³)² at (1, 2); ℤ/p³ at (2, 2); x ↦ px, ℤ/p² → ℤ/p³; b > B; b < 0 | (ℤ/p²)², free (2, 2); length 1 against 2; 1 ↦ p ≡ 0 mod p; quotients by 0, so f itself; both quotients 0. Lib Rect/Crop.lean: Free.crop asks 0 ≤ a, 0 ≤ b, a + b ≤ B; Injective.quo_prefix and Injective.crop take masses m, n | hold | none |
| 1.6(c), Checks | standard n = 4, band (1, 2), t = 1, i = 2, 0, 4 | thickness 1/2, order 2 = min(4, 2); 1/4, order 1; i = 4: thickness 1 = s.t. Lib Rect/Notch.lean: min(t, max(i, 1)/max(n, 1)), notch_m, notch_full | hold | none |
| 2.7, Checks | the count; powY at e = 0; bands (1, 2), (2, 4), (3, 6) at p = 2 | 3 + 4 + 4 + 3 + 6 + 5 + 2 = 27; fly(s, p, m, m, vertical(p, 1)); 2 = 2·1, 4 = 2·2; 3 ≠ 2 | hold | none |
| 3.8, Checks | (9) at m = 1 | logSize(1) = 0, dim V(x) = 0; dims add, res(x + y) = res w | hold | none |
| 3.9, Checks | I a point; I empty; x = −1 | unit·res μ_s = dim X(s); 0 = unit·min(res x, 0); −unit against 0 | hold | N01 |
| 3.10, Checks | integral permit, clauses (1)–(12); ℚ(i) at 2 | exponents add in (4), cancel in (9), ≥ 0 in (7), (8), (10)–(12); diff(2) = 2·log 2/2 = log 2, sepBill = 2·ord(s) | hold | none |
| 3.11, Checks | twist(canon, e), e ≥ 0; e = 0, h = 0 in a ratio mode | cost −unit·res(fare·ν_s); range of dimension B·unit·res μ_s − unit·res(fare·ν_s), at most dim Y since ν_s ≤ μ_s/s.a and unit ≥ 0 (forced by (1) at a slot with res μ_s > 0, as B > 0); both clauses read Y ≤ Y | hold | none |
| 3.12, Checks | p ≠ q; p = q at twist(canon, −j) | (3B/2)·unit·res μ_s both times (cost = c at q); dim Y = dim T − (dim T − B·mass) | hold | none |
| 3.13(b), (c), Checks | A = vert 1; menu {2, 3} | equality in (b); logSize = booking·log 6/n in [floorWide·log 6, floorWide·log 6 + log 6/n). Lib Rect/MaskPage.lean: MM, emit, escape, emit_MM, booking, bookingNum over the menu, ht_ev, ht_MM as stated | hold | none |
| 3.14, Checks | b = a; b = a·p; x = s.t·log p | mass 0; unit·res x; unit·res μ_s, dimension B·unit·res μ_s. Lib Rect/DigitPage.lean: thirteen fields, hypotheses, order of composites and both preimages as stated | hold | none |
| 3.15, Checks | bands (1, 2), (2, 4), t = 1, p = 2, k = 1 | ν_t = 1/4, dim Lens = 0.1733·unit; c₂ = 0, c₁·μ_s = (log 2)² = 0.4805 ≥ 0.1733; in general (t.t − s.t)ℓ ≤ t.t(t.b/t.a − 1) and t.t(1 − t.a/t.b) ≤ (t.t + s.t)ℓ. Lib Rect/LensPage.lean: twelve fields as stated, depths (t.t + s.t)·log p/t.a and (t.t − s.t)·log p/t.b | hold | none |
| 3.16, Checks | the count; unit = 0, v = ⊥ on any chassis; a factory | 9 + 13 + 12 + 23 + 14 + 1 + 1 + 13 + 12 = 98; every clause reads 0 = 0·(…), a map of zero objects, a zero radial view (0 = id), or a flight clause of the integral permit; 3.12(2): both zones are ⊥; dim V(1) = 0 ≠ 1 = res 1. Lib Rect/Pages.lean: Pages extends the nine classes, Factory has unit = 1, rate.val ≺ at h, PricePage | hold | none |
| 4.17, Check | i = 0; i ≥ ord(s) | Y(notch(s, 0)) has mass 0, tail = Y; notch = s, tail ⊥ | hold | none |
| 4.18, Checks | L = {1, 2}, k = (1, 0); L = {1, 2, 3}, k = (2, 1, 0); group ring of ℤ^J | entry ξ − 1, not in (x − 1)² over ℤ[x, x⁻¹]; (ξ − 1)²; augmentation ideal generated by the ξ_j − 1 (gh − 1 = g(h − 1) + (g − 1)) | hold | none |
| 4.21(a), (b), Checks | ℚ at 3; 𝔽₃ at 3; constants 1, p, 1/p | as in the first table; ‖v(p)‖ = 1/p, ‖v(1/p)‖ = p; ‖10‖₃ = 1, ‖6‖₃ = 1/3 | hold | none |
| 5.19, Checks | band (1/bar, 2/bar), t = 1; U = ⊥ | 1/a = bar ≤ bar², b = 2/bar ≤ 1 < slotCap, 1 < loft; bar > slotCap, not live; onMiddle(⊥) = ⊥. Lib RB/Raw.lean: Extra, PlusPage, onDouble, onMiddle, Air, the nine fields of AirPage as stated | hold | none |
| 5.20(b), (c), Checks | ℤ/p⁴, B = 2, S = pX; ℤ/p³, B = 1; ℤ/p², B = 2, S = 0; B = 0; in (ℤ/p^B′)^k: D[p^t] = U[p^t] for t ≤ B′ − B | ℤ/p², free (2, 1); ℤ/p, free (1, 1); drip 0 against dimension 2; B = 0: Z = 0, free of length 0; every cyclic summand of D = S ∩ U has order at least p^(B′−B) ≥ p^B, so D/p^B·D ≅ (ℤ/p^B)^m | hold; 2B ≤ B′ is needed | none |
| junk values of res (0 off the moderate elements) | every res in a clause | B = res(bar), widths, h moderate at G, 0 ≤ h ≤ bar with s.b ≤ slotCap, live data: all moderate at G | no junk value enters | none |

## Supplier citations of the sections

The pull request adds the whole roadmap, so every *Needs:* line is listed. RestrictionSpacesOfStations, RestrictionSpacesOfStationsPartIV and PressureLawsAndTaggedPacketsPartIII were read at their open heads; the three HyperfiniteLengthCategories roadmaps in their designs on the board, the only text they have.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | RestrictionSpacesOfStations §1.6 | yes, open head 6d21986 | yes | stamps (t > 0, b ≤ 2a), slots, order, μ, ν, self, apart, cells; μ/b ≤ ν ≤ μ/a (b) |
| 1.1 | RestrictionSpacesOfStations §1.7 | yes, open head 6d21986 | yes | settings (c): u < r < h < G ≤ sharp, 1 ≺ T, T⁴ ≺ n, n > 0; fit (d); mat = mat(L, L) |
| 1.1 | HyperfiniteLengthCategoriesPartII 1.1 | yes, board design | yes | (a) ≼_g, ≺_g, ≤ₐ, =ₐ |
| 1.1 | HyperfiniteLengthCategoriesPartII 1.2 | yes, board design | yes | (b) of, v ≥ 2; (c) order of scales; (d) moderate and tiny |
| 1.1 | HyperfiniteLengthCategoriesPartII 1.4 | yes, board design | yes | (b) mid(G, G′) with its two ≺ relations |
| 1.2 | RestrictionSpacesOfStations §1.1 | yes, open head 6d21986 | yes | rowHt, logHouse and their laws (a), (b) |
| 1.2 | RestrictionSpacesOfStations §1.2 | yes, open head 6d21986 | yes | clearing, commonPrice, rowPrice with their laws |
| 1.2 | RestrictionSpacesOfStations §1.5 | yes, open head 6d21986 | yes | station fields, mat, embeddings at p, home/ht/price/total, log p > 0 (b) |
| 1.2 | RestrictionSpacesOfStations §1.7 | yes, open head 6d21986 | yes | settings (c): u < r < h < G ≤ sharp, 1 ≺ T, T⁴ ≺ n, n > 0; fit (d); mat = mat(L, L) |
| 1.2 | PressureLawsAndTaggedPacketsPartIII §3.6 | yes, open head 2c122f3 | yes | (a) a Frobenius at v exists for K Galois |
| 1.2 | PressureLawsAndTaggedPacketsPartIII Conventions | yes, open head 2c122f3 | yes | Frobenius at v, Frob_v, diffLog(K, p) = v_p(disc K)·log p/n_K |
| 1.2 | HyperfiniteLengthCategories 2.5 | yes, board design | yes | transfer |
| 1.2 | HyperfiniteLengthCategories 3.7 | yes, board design | yes | hyper arithmetic: ★ of log and of the natural ceiling |
| 1.2 | HyperfiniteLengthCategoriesPartII 1.1 | yes, board design | yes | (a) ≼_g, ≺_g, ≤ₐ, =ₐ |
| 1.2 | HyperfiniteLengthCategoriesPartII 1.2 | yes, board design | yes | (b) of, v ≥ 2; (c) order of scales; (d) moderate and tiny |
| 1.3 | RestrictionSpacesOfStations §1.1 | yes, open head 6d21986 | yes | rowHt, logHouse and their laws (a), (b) |
| 1.3 | RestrictionSpacesOfStations §1.4 | yes, open head 6d21986 | yes | kits; (a) the three bounds with n_K·e^cost and the factor 2 |
| 1.3 | RestrictionSpacesOfStations §1.5 | yes, open head 6d21986 | yes | station fields, mat, embeddings at p, home/ht/price/total, log p > 0 (b) |
| 1.3 | RestrictionSpacesOfStations §1.7 | yes, open head 6d21986 | yes | settings (c): u < r < h < G ≤ sharp, 1 ≺ T, T⁴ ≺ n, n > 0; fit (d); mat = mat(L, L) |
| 1.3 | RestrictionSpacesOfStations §1.20 | yes, open head 6d21986 | yes | row-sum size N, rowHt = log⁺ N |
| 1.3 | RestrictionSpacesOfStations §1.21 | yes, open head 6d21986 | yes | coordinates in a basis against conjugates, with ℓ¹ row norms as constants |
| 1.3 | HyperfiniteLengthCategories 2.5 | yes, board design | yes | transfer |
| 1.4 | RestrictionSpacesOfStations §1.7 | yes, open head 6d21986 | yes | settings (c): u < r < h < G ≤ sharp, 1 ≺ T, T⁴ ≺ n, n > 0; fit (d); mat = mat(L, L) |
| 1.4 | RestrictionSpacesOfStations §2.8 | yes, open head 6d21986 | yes | rolling actions; (c) Galois connection, (d) antitony of Im_t, dim formulas, (e) maps commute with rolls |
| 1.4 | RestrictionSpacesOfStations §2.9 | yes, open head 6d21986 | yes | Free(U, B, m) with B ≥ 0; (a) Ker_t = Im_(B−t), U ⊓ Im_t = ρ_t U, rolled bar; (d) criterion on [0, B] |
| 1.4 | RestrictionSpacesOfStations §2.10 | yes, open head 6d21986 | yes | (d) quotient by a free sub-bar of the same length; (f) X/Im_t free (t, m) |
| 1.4 | RestrictionSpacesOfStations §5.17 | yes, open head 6d21986 | yes | reduction data (a): red_p free of length D and mass dim U at labels; gauge (b): ht, δ ≥ 0 |
| 1.4 | RestrictionSpacesOfStations §5.18 | yes, open head 6d21986 | yes | (a) red_p(0) = 0, red_p monotone |
| 1.4 | HyperfiniteLengthCategoriesPartII 1.2 | yes, board design | yes | (b) of, v ≥ 2; (c) order of scales; (d) moderate and tiny |
| 1.4 | HyperfiniteLengthCategoriesPartII 2.6 | yes, board design | yes | (a) R_G, val; (b) res: 0 off the moderate elements, order, fixes integers |
| 1.4 | HyperfiniteLengthCategoriesPartIII 1.2 | yes, board design | yes | signatures |
| 1.4 | HyperfiniteLengthCategoriesPartIII 2.4 | yes, board design | yes | length categories at a scale |
| 1.4 | HyperfiniteLengthCategoriesPartIII 3.9 | yes, board design | yes | objects (wire, num, den), subobjects; (c) dim and D; (d) hull |
| 1.4 | HyperfiniteLengthCategoriesPartIII 3.14 | yes, board design | yes | (a) subobjects as objects, quotients, restrictions, projections |
| 1.5 | RestrictionSpacesOfStations §2.8 | yes, open head 6d21986 | yes | rolling actions; (c) Galois connection, (d) antitony of Im_t, dim formulas, (e) maps commute with rolls |
| 1.5 | RestrictionSpacesOfStations §2.9 | yes, open head 6d21986 | yes | Free(U, B, m) with B ≥ 0; (a) Ker_t = Im_(B−t), U ⊓ Im_t = ρ_t U, rolled bar; (d) criterion on [0, B] |
| 1.5 | RestrictionSpacesOfStations §2.10 | yes, open head 6d21986 | yes | (d) quotient by a free sub-bar of the same length; (f) X/Im_t free (t, m) |
| 1.5 | HyperfiniteLengthCategoriesPartIII 3.12 | yes, board design | yes | (a) maps, ⟨f, g⟩, f × g, copair; (b) images, kernels, ranges, rank; (c) rank–nullity |
| 1.5 | HyperfiniteLengthCategoriesPartIII 3.13 | yes, board design | yes | injective, surjective, bijective maps; automorphisms |
| 1.5 | HyperfiniteLengthCategoriesPartIII 3.14 | yes, board design | yes | (a) subobjects as objects, quotients, restrictions, projections |
| 1.6 | RestrictionSpacesOfStationsPartIV §0.23 | yes, open head b1f4b7f | yes | lattice modes; T_p(K), tensor lifts and units; universal orders; (a) the subring generated by T_p(K) |
| 1.6 | RestrictionSpacesOfStations §1.6 | yes, open head 6d21986 | yes | stamps (t > 0, b ≤ 2a), slots, order, μ, ν, self, apart, cells; μ/b ≤ ν ≤ μ/a (b) |
| 1.6 | RestrictionSpacesOfStations §1.7 | yes, open head 6d21986 | yes | settings (c): u < r < h < G ≤ sharp, 1 ≺ T, T⁴ ≺ n, n > 0; fit (d); mat = mat(L, L) |
| 1.6 | HyperfiniteLengthCategories 2.5 | yes, board design | yes | transfer |
| 1.6 | HyperfiniteLengthCategoriesPartII 1.2 | yes, board design | yes | (b) of, v ≥ 2; (c) order of scales; (d) moderate and tiny |
| 1.6 | HyperfiniteLengthCategoriesPartII 2.6 | yes, board design | yes | (a) R_G, val; (b) res: 0 off the moderate elements, order, fixes integers |
| 2.7 | RestrictionSpacesOfStations §1.5 | yes, open head 6d21986 | yes | station fields, mat, embeddings at p, home/ht/price/total, log p > 0 (b) |
| 2.7 | RestrictionSpacesOfStations §1.6 | yes, open head 6d21986 | yes | stamps (t > 0, b ≤ 2a), slots, order, μ, ν, self, apart, cells; μ/b ≤ ν ≤ μ/a (b) |
| 2.7 | RestrictionSpacesOfStations §3.11 | yes, open head 6d21986 | yes | radial views, slice, radial view on [a, b] (b) |
| 2.7 | HyperfiniteLengthCategories 3.6 | yes, board design | yes | internal maps and predicates, internal finiteness |
| 2.7 | HyperfiniteLengthCategories 4.9 | yes, board design | yes | spaces, laws, plots, legal elements |
| 2.7 | HyperfiniteLengthCategoriesPartIII 3.9 | yes, board design | yes | objects (wire, num, den), subobjects; (c) dim and D; (d) hull |
| 2.7 | HyperfiniteLengthCategoriesPartIII 3.12 | yes, board design | yes | (a) maps, ⟨f, g⟩, f × g, copair; (b) images, kernels, ranges, rank; (c) rank–nullity |
| 2.7 | HyperfiniteLengthCategoriesPartIII 3.14 | yes, board design | yes | (a) subobjects as objects, quotients, restrictions, projections |
| 3.8 | RestrictionSpacesOfStations §5.17 | yes, open head 6d21986 | yes | reduction data (a): red_p free of length D and mass dim U at labels; gauge (b): ht, δ ≥ 0 |
| 3.8 | HyperfiniteLengthCategoriesPartII 1.1 | yes, board design | yes | (a) ≼_g, ≺_g, ≤ₐ, =ₐ |
| 3.8 | HyperfiniteLengthCategoriesPartII 2.6 | yes, board design | yes | (a) R_G, val; (b) res: 0 off the moderate elements, order, fixes integers |
| 3.8 | HyperfiniteLengthCategoriesPartIII 3.10 | yes, board design | yes | (a) descending arrows; (b) X × Y |
| 3.8 | HyperfiniteLengthCategoriesPartIII 3.12 | yes, board design | yes | (a) maps, ⟨f, g⟩, f × g, copair; (b) images, kernels, ranges, rank; (c) rank–nullity |
| 3.8 | HyperfiniteLengthCategoriesPartIII 3.13 | yes, board design | yes | injective, surjective, bijective maps; automorphisms |
| 3.8 | HyperfiniteLengthCategoriesPartIII 3.14 | yes, board design | yes | (a) subobjects as objects, quotients, restrictions, projections |
| 3.9 | RestrictionSpacesOfStations §1.6 | yes, open head 6d21986 | yes | stamps (t > 0, b ≤ 2a), slots, order, μ, ν, self, apart, cells; μ/b ≤ ν ≤ μ/a (b) |
| 3.9 | RestrictionSpacesOfStations §3.11 | yes, open head 6d21986 | yes | radial views, slice, radial view on [a, b] (b) |
| 3.9 | HyperfiniteLengthCategoriesPartII 2.7 | yes, board design | yes | (d) small types |
| 3.9 | HyperfiniteLengthCategoriesPartII 4.12 | yes, board design | yes | (b) residue sums |
| 3.9 | HyperfiniteLengthCategoriesPartIII 3.12 | yes, board design | yes | (a) maps, ⟨f, g⟩, f × g, copair; (b) images, kernels, ranges, rank; (c) rank–nullity |
| 3.9 | HyperfiniteLengthCategoriesPartIII 3.13 | yes, board design | yes | injective, surjective, bijective maps; automorphisms |
| 3.9 | HyperfiniteLengthCategoriesPartIII 4.15 | yes, board design | yes | (c) the tuple map Πf into a hyperfinite product |
| 3.10 | RestrictionSpacesOfStations §1.6 | yes, open head 6d21986 | yes | stamps (t > 0, b ≤ 2a), slots, order, μ, ν, self, apart, cells; μ/b ≤ ν ≤ μ/a (b) |
| 3.10 | PressureLawsAndTaggedPacketsPartIII Conventions | yes, open head 2c122f3 | yes | Frobenius at v, Frob_v, diffLog(K, p) = v_p(disc K)·log p/n_K |
| 3.11 | RestrictionSpacesOfStations §1.6 | yes, open head 6d21986 | yes | stamps (t > 0, b ≤ 2a), slots, order, μ, ν, self, apart, cells; μ/b ≤ ν ≤ μ/a (b) |
| 3.11 | RestrictionSpacesOfStations §2.8 | yes, open head 6d21986 | yes | rolling actions; (c) Galois connection, (d) antitony of Im_t, dim formulas, (e) maps commute with rolls |
| 3.11 | RestrictionSpacesOfStations §2.9 | yes, open head 6d21986 | yes | Free(U, B, m) with B ≥ 0; (a) Ker_t = Im_(B−t), U ⊓ Im_t = ρ_t U, rolled bar; (d) criterion on [0, B] |
| 3.11 | RestrictionSpacesOfStations §3.11 | yes, open head 6d21986 | yes | radial views, slice, radial view on [a, b] (b) |
| 3.11 | HyperfiniteLengthCategoriesPartII 1.1 | yes, board design | yes | (a) ≼_g, ≺_g, ≤ₐ, =ₐ |
| 3.11 | HyperfiniteLengthCategoriesPartII 1.2 | yes, board design | yes | (b) of, v ≥ 2; (c) order of scales; (d) moderate and tiny |
| 3.11 | HyperfiniteLengthCategoriesPartII 2.6 | yes, board design | yes | (a) R_G, val; (b) res: 0 off the moderate elements, order, fixes integers |
| 3.11 | HyperfiniteLengthCategoriesPartIII 3.12 | yes, board design | yes | (a) maps, ⟨f, g⟩, f × g, copair; (b) images, kernels, ranges, rank; (c) rank–nullity |
| 3.11 | HyperfiniteLengthCategoriesPartIII 3.13 | yes, board design | yes | injective, surjective, bijective maps; automorphisms |
| 3.12 | RestrictionSpacesOfStations §1.6 | yes, open head 6d21986 | yes | stamps (t > 0, b ≤ 2a), slots, order, μ, ν, self, apart, cells; μ/b ≤ ν ≤ μ/a (b) |
| 3.12 | RestrictionSpacesOfStations §2.8 | yes, open head 6d21986 | yes | rolling actions; (c) Galois connection, (d) antitony of Im_t, dim formulas, (e) maps commute with rolls |
| 3.12 | RestrictionSpacesOfStations §2.9 | yes, open head 6d21986 | yes | Free(U, B, m) with B ≥ 0; (a) Ker_t = Im_(B−t), U ⊓ Im_t = ρ_t U, rolled bar; (d) criterion on [0, B] |
| 3.12 | RestrictionSpacesOfStations §5.17 | yes, open head 6d21986 | yes | reduction data (a): red_p free of length D and mass dim U at labels; gauge (b): ht, δ ≥ 0 |
| 3.12 | HyperfiniteLengthCategoriesPartIII 3.9 | yes, board design | yes | objects (wire, num, den), subobjects; (c) dim and D; (d) hull |
| 3.12 | HyperfiniteLengthCategoriesPartIII 3.12 | yes, board design | yes | (a) maps, ⟨f, g⟩, f × g, copair; (b) images, kernels, ranges, rank; (c) rank–nullity |
| 3.12 | HyperfiniteLengthCategoriesPartIII 3.14 | yes, board design | yes | (a) subobjects as objects, quotients, restrictions, projections |
| 3.13 | RestrictionSpacesOfStations §1.6 | yes, open head 6d21986 | yes | stamps (t > 0, b ≤ 2a), slots, order, μ, ν, self, apart, cells; μ/b ≤ ν ≤ μ/a (b) |
| 3.13 | RestrictionSpacesOfStations §1.7 | yes, open head 6d21986 | yes | settings (c): u < r < h < G ≤ sharp, 1 ≺ T, T⁴ ≺ n, n > 0; fit (d); mat = mat(L, L) |
| 3.13 | RestrictionSpacesOfStations §5.17 | yes, open head 6d21986 | yes | reduction data (a): red_p free of length D and mass dim U at labels; gauge (b): ht, δ ≥ 0 |
| 3.13 | HyperfiniteLengthCategoriesPartIII 2.6 | yes, board design | yes | zones and their lattice |
| 3.13 | HyperfiniteLengthCategoriesPartIII 3.9 | yes, board design | yes | objects (wire, num, den), subobjects; (c) dim and D; (d) hull |
| 3.13 | HyperfiniteLengthCategoriesPartIII 3.10 | yes, board design | yes | (a) descending arrows; (b) X × Y |
| 3.13 | HyperfiniteLengthCategoriesPartIII 3.12 | yes, board design | yes | (a) maps, ⟨f, g⟩, f × g, copair; (b) images, kernels, ranges, rank; (c) rank–nullity |
| 3.13 | HyperfiniteLengthCategoriesPartIII 3.14 | yes, board design | yes | (a) subobjects as objects, quotients, restrictions, projections |
| 3.14 | RestrictionSpacesOfStations §1.6 | yes, open head 6d21986 | yes | stamps (t > 0, b ≤ 2a), slots, order, μ, ν, self, apart, cells; μ/b ≤ ν ≤ μ/a (b) |
| 3.14 | RestrictionSpacesOfStations §2.8 | yes, open head 6d21986 | yes | rolling actions; (c) Galois connection, (d) antitony of Im_t, dim formulas, (e) maps commute with rolls |
| 3.14 | RestrictionSpacesOfStations §2.9 | yes, open head 6d21986 | yes | Free(U, B, m) with B ≥ 0; (a) Ker_t = Im_(B−t), U ⊓ Im_t = ρ_t U, rolled bar; (d) criterion on [0, B] |
| 3.14 | RestrictionSpacesOfStations §3.11 | yes, open head 6d21986 | yes | radial views, slice, radial view on [a, b] (b) |
| 3.14 | HyperfiniteLengthCategoriesPartII 1.1 | yes, board design | yes | (a) ≼_g, ≺_g, ≤ₐ, =ₐ |
| 3.14 | HyperfiniteLengthCategoriesPartII 1.2 | yes, board design | yes | (b) of, v ≥ 2; (c) order of scales; (d) moderate and tiny |
| 3.14 | HyperfiniteLengthCategoriesPartIII 3.12 | yes, board design | yes | (a) maps, ⟨f, g⟩, f × g, copair; (b) images, kernels, ranges, rank; (c) rank–nullity |
| 3.15 | RestrictionSpacesOfStations §1.6 | yes, open head 6d21986 | yes | stamps (t > 0, b ≤ 2a), slots, order, μ, ν, self, apart, cells; μ/b ≤ ν ≤ μ/a (b) |
| 3.15 | RestrictionSpacesOfStations §2.8 | yes, open head 6d21986 | yes | rolling actions; (c) Galois connection, (d) antitony of Im_t, dim formulas, (e) maps commute with rolls |
| 3.15 | RestrictionSpacesOfStations §2.9 | yes, open head 6d21986 | yes | Free(U, B, m) with B ≥ 0; (a) Ker_t = Im_(B−t), U ⊓ Im_t = ρ_t U, rolled bar; (d) criterion on [0, B] |
| 3.15 | HyperfiniteLengthCategoriesPartIII 3.12 | yes, board design | yes | (a) maps, ⟨f, g⟩, f × g, copair; (b) images, kernels, ranges, rank; (c) rank–nullity |
| 3.15 | HyperfiniteLengthCategoriesPartIII 3.13 | yes, board design | yes | injective, surjective, bijective maps; automorphisms |
| 3.16 | RestrictionSpacesOfStations §5.17 | yes, open head 6d21986 | yes | reduction data (a): red_p free of length D and mass dim U at labels; gauge (b): ht, δ ≥ 0 |
| 3.16 | RestrictionSpacesOfStations §5.18 | yes, open head 6d21986 | yes | (a) red_p(0) = 0, red_p monotone |
| 3.16 | RestrictionSpacesOfStations §5.19 | yes, open head 6d21986 | yes | (a) ht(0) = 0; used by the second Check of 3.16 only |
| 3.16 | HyperfiniteLengthCategoriesPartII 1.1 | yes, board design | yes | (a) ≼_g, ≺_g, ≤ₐ, =ₐ |
| 3.16 | HyperfiniteLengthCategoriesPartII 2.6 | yes, board design | yes | (a) R_G, val; (b) res: 0 off the moderate elements, order, fixes integers |
| 3.16 | HyperfiniteLengthCategoriesPartIII 3.9 | yes, board design | yes | objects (wire, num, den), subobjects; (c) dim and D; (d) hull |
| 4.17 | HyperfiniteLengthCategoriesPartIII 3.12 | yes, board design | yes | (a) maps, ⟨f, g⟩, f × g, copair; (b) images, kernels, ranges, rank; (c) rank–nullity |
| 4.18 | RestrictionSpacesOfStationsPartIV §0.23 | yes, open head b1f4b7f | yes | lattice modes; T_p(K), tensor lifts and units; universal orders; (a) the subring generated by T_p(K) |
| 4.18 | HyperfiniteLengthCategories 2.5 | yes, board design | yes | transfer |
| 4.18 | HyperfiniteLengthCategories 3.6 | yes, board design | yes | internal maps and predicates, internal finiteness |
| 4.18 | HyperfiniteLengthCategoriesPartIII 3.12 | yes, board design | yes | (a) maps, ⟨f, g⟩, f × g, copair; (b) images, kernels, ranges, rank; (c) rank–nullity |
| 4.18 | HyperfiniteLengthCategoriesPartIII 3.13 | yes, board design | yes | injective, surjective, bijective maps; automorphisms |
| 4.21 | RestrictionSpacesOfStationsPartIV §0.23 | yes, open head b1f4b7f | yes | lattice modes; T_p(K), tensor lifts and units; universal orders; (a) the subring generated by T_p(K) |
| 5.19 | RestrictionSpacesOfStations §1.6 | yes, open head 6d21986 | yes | stamps (t > 0, b ≤ 2a), slots, order, μ, ν, self, apart, cells; μ/b ≤ ν ≤ μ/a (b) |
| 5.19 | RestrictionSpacesOfStations §2.8 | yes, open head 6d21986 | yes | rolling actions; (c) Galois connection, (d) antitony of Im_t, dim formulas, (e) maps commute with rolls |
| 5.19 | RestrictionSpacesOfStations §5.17 | yes, open head 6d21986 | yes | reduction data (a): red_p free of length D and mass dim U at labels; gauge (b): ht, δ ≥ 0 |
| 5.19 | HyperfiniteLengthCategoriesPartIII 3.9 | yes, board design | yes | objects (wire, num, den), subobjects; (c) dim and D; (d) hull |
| 5.19 | HyperfiniteLengthCategoriesPartIII 3.12 | yes, board design | yes | (a) maps, ⟨f, g⟩, f × g, copair; (b) images, kernels, ranges, rank; (c) rank–nullity |
| 5.19 | HyperfiniteLengthCategoriesPartIII 3.14 | yes, board design | yes | (a) subobjects as objects, quotients, restrictions, projections |
| 5.20 | RestrictionSpacesOfStations §2.8 | yes, open head 6d21986 | yes | rolling actions; (c) Galois connection, (d) antitony of Im_t, dim formulas, (e) maps commute with rolls |
| 5.20 | RestrictionSpacesOfStations §2.9 | yes, open head 6d21986 | yes | Free(U, B, m) with B ≥ 0; (a) Ker_t = Im_(B−t), U ⊓ Im_t = ρ_t U, rolled bar; (d) criterion on [0, B] |
| 5.20 | RestrictionSpacesOfStations §2.10 | yes, open head 6d21986 | yes | (d) quotient by a free sub-bar of the same length; (f) X/Im_t free (t, m) |
| 5.20 | HyperfiniteLengthCategoriesPartIII 3.12 | yes, board design | yes | (a) maps, ⟨f, g⟩, f × g, copair; (b) images, kernels, ranges, rank; (c) rank–nullity |
| 5.20 | HyperfiniteLengthCategoriesPartIII 3.14 | yes, board design | yes | (a) subobjects as objects, quotients, restrictions, projections |

130 rows: 57 of RestrictionSpacesOfStations, 3 of RestrictionSpacesOfStationsPartIV, 3 of PressureLawsAndTaggedPacketsPartIII, 8 of HyperfiniteLengthCategories, 20 of HyperfiniteLengthCategoriesPartII, 39 of HyperfiniteLengthCategoriesPartIII. Points checked beyond the existence of the section: Free(U, B, m) of RestrictionSpacesOfStations §2.9 includes B ≥ 0 and is stated for every t ∈ R_G, which the routes of 1.5(c) and 5.20(c) use outside [0, B]; its §2.9(d) is the criterion "dim ρ_t(U) = (B − t)m on [0, B]" that 5.20(c) ends with; its §2.10(f) gives X/Im_t free (t, m) for 0 ≤ t ≤ B, as 1.5(b) needs; its §5.17(a) has C and H of one signature, so that the lane wire of 1.4 is a wire of both; RestrictionSpacesOfStationsPartIV §0.23 quantifies the universal order over rings of the lowest universe and proves that the universe does not change the notion, so 4.18(a), which says "every commutative ring", recalls the same notion; PressureLawsAndTaggedPacketsPartIII takes Frob_v to be a chosen Frobenius at v and proves existence for K Galois in §3.6(a), and the field of a station is Galois (RestrictionSpacesOfStations §1.5).

Citations outside the *Needs:* lines: RestrictionSpacesOfStationsPartVI §§1.2, 1.4 and 5.31 and PressureLawsAndTaggedPacketsPartIII §§3.7 and 3.8, named in the Summary and in Scope, exist at the open heads with the subjects given. RestrictionSpacesOfStationsPartIV names this roadmap as a consumer only ("is to use"), so there is no cycle between the two.

## The two checks

    depcheck: 150 roadmaps, 787 edges, 0 problem(s)

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: RestrictionSpacesOfStations (#9131 at 6d21986); PressureLawsAndTaggedPacketsPartIII (#8415 at 2c122f3); RestrictionSpacesOfStationsPartIV (#9137 at b1f4b7f)
    sections: 0 finding(s) against e7d1205e7b65 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

No UPWARD, CYCLE or moved line. The section check reads no id of the three HyperfiniteLengthCategories roadmaps (N02); those were checked by hand.

## Verified sound

- Declarations read: 3 of 3 (2 definitions, 1 theorem), each against README 4.21 and RestrictionSpacesOfStationsPartIV §0.23. No `set_option`, no `lemma`, no sorry'd data, no `True` placeholder; one module docstring; two Mathlib imports, both modules present at the pin; no import of a roadmap.
- Targets read: 21 sections of 21 (1.1–1.6, 2.7, 3.8–3.16, 4.17, 4.18, 4.21, 5.19, 5.20), every line of the README, with the Conventions, Scope and supplier contracts.
- Checks tested: 50 of 50 recomputed, and the five conventions with witnesses; none false, none vacuous, none a restatement of a definition. The Checks of 1.5, 3.9, 4.21 and 5.20 are negative controls that fail without the hypothesis they test.
- 5.20(c), which the package adds, was proved again in the classical model and its route read step by step against RestrictionSpacesOfStations §§2.8(c)–(e), 2.9(a), 2.9(d) and HyperfiniteLengthCategoriesPartIII §3.12(c); 4.21(a), (b) likewise against Mathlib.
- Formal library, this pass: 8 files opened that this reviewer had not opened in round 1 (Rect/Guards, Crop, Notch, Pages, MaskPage, DigitPage, LensPage; RB/Raw), and RB/Mount again. The clauses of 3.13, 3.14, 3.15, 5.19 and the definitions of 1.1, 1.5, 1.6 and 3.16(a) agree with them field by field (hypotheses, direction of each composite, every constant), and the declaration names that the Locators lines of 1.1, 1.5, 1.6, 3.13, 3.14, 3.15, 5.19 and 5.20 give for these files are in them.
- Locators verified, with printed page: OAI26TSF 8 (Definition 16.2, pp. 437–438; §16.1.3 and Definition 16.3, p. 438; Example 16.7, p. 439; §16.1.5 and Definition 16.8, p. 440; Definition 16.9 and Theorem 16.10, p. 441); OAI26BSD 5 (Definition 3.35, p. 54; §3.4.4, p. 58; Definition 3.81, p. 104; Definition 4.13, p. 122; Theorem 4.14, p. 123). The comparison sentences of 1.2, 3.8, 3.10, 3.11 and 3.15 say what the texts say there (the cost of Definition 16.2; the depths 2tR_p/a and tℓ/a and the slack tℓ/a of Definition 16.9; the node length of Example 16.7; the bridge depth (t − w)·log p/(Pb) of Definition 4.13).
- Sibling citations checked: 130 of 130 on the *Needs:* lines (table), and 5 in the Summary and Scope.
- Mathlib at the pin: `AlgEquiv`, `Subring.mem_closure`, `PadicComplex`, `PadicComplex.isNonarchimedean`, `Nat.le_ceil`, `Nat.ceil_lt_add_one` (for 0 ≤ a), `Nat.ceil_mono`, `Nat.ceil_natCast` opened. No declaration of the pinned Mathlib or Tau Ceti states 4.21, and neither library has length categories at a scale, rolling actions or free bars (searched by object).
- Ownership: no roadmap on main or open states 4.21 or 5.20(c) (searched for tensor lifts by object; the only other texts are RestrictionSpacesOfStationsPartIV §0.23 and its 5.20(d), which are other statements); no other `Suggested.lean` declares the three names (RestrictionSpacesOfStationsPartIV's declares no tensor lift, PressureLawsAndTaggedPacketsPartIII's declares `IsFrobeniusAt` and `frobeniusAt` only). The one addition, 4.21, is a section of this roadmap, recorded as such with no unit file, and says where it belongs; there is no gap wording.
- Policy: the pull request changes only this package's folder; no pull-request number, process narrative, machine path, library line number or extraction line in the README, the Lean file or the manifest; every section has a *Needs:* line, a status and locators.
- Filed text: 20 sections compared; departures: none

The comparison with the filed text of board issue 41561, section by section: §§1–2, 4–17, 19 and 20 are carried with every clause, hypothesis and constant, the statuses as filed (definitions; T1; "proved in the collection's Lean development" on each theorem's Locators line), and letters renamed where the filed text reuses one (the spare exponent q is j; modes n, o are m′, m″; the projection slice is proj), each renaming listed under "Words with other meanings". §3 is carried; its filed need of the roadmap on linear forms in logarithms follows that text to RestrictionSpacesOfStations §§1.20 and 1.21, where the board placed it. §18(a) is carried as the citation of RestrictionSpacesOfStationsPartIV §0.23 and recalled in full in 4.18(a); its filed status ((a) T1) is that of §0.23(a). The end goal of the filed "Why it matters" is the first sentence of the Summary. No report under the package's `reports/` has a `corrected:` row. Beyond the filed text: 4.21, 5.20(c), the Checks, the conventions with witnesses, and the supplier contracts; each was reviewed above.

## Not verifiable

- The three HyperfiniteLengthCategories roadmaps exist only as designs on the board; the cited ids and clauses were read there and may move when their packages are written.
- OAI26lib: 14 of the 31 restated files were opened by this reviewer over the two rounds; for the other 17 (among them Manifest, Tariff, Lanes, Boot, Sheets, Film, Symbols, Track, SlotOrder) the declaration lists rest on pass a of round 1, which opened all 31.
- No Lean was run in this pass, which is read-only: the elaborated types were read, not produced, and that `Suggested.lean` elaborates rests on the repair's record.
- Whether every theorem marked T1 type-checks in the source library was not tested; nothing is built.
- InterpolationAtRetainedPlaces, RestrictionToSynchronizedIntervals and InternalWeakCurvesPartII are filed targets with no roadmap text; what they "are to" use cannot be compared with anything.

## Source issues

- none

Source independence: 12 passages compared with 3 sources (README 1.2, 3.8, 3.9, 3.10, 3.11 and 3.15 with OAI26TSF Definition 16.2, §16.1.3, Definition 16.9, Theorem 16.10 and Example 16.7; 3.15 with OAI26BSD Definition 4.13; 1.1, 3.13, 3.14, 3.15 and 5.19 with the docstrings of OAI26lib), none shared beyond 7 consecutive words (3.8, OAI26TSF line 21852); largest share OAI26lib, on 21 of 21 Locators lines; contents compared with OAI26lib's file list: the five layers are the roadmap's own, sections 3.8–3.15 each restate one structure of one file, as the filed text prescribes.
Research link: the plates and pages are the formal form of the restriction-space hypotheses of OpenAI (2026), Finiteness of Tate–Shafarevich groups, §16.1, recalled in OpenAI (2026), On the Birch and Swinnerton-Dyer Conjecture, §3.4.1, which those manuscripts use for their finiteness and rank results; README Summary and both texts, read at those sections.
Scope: POSSIBLY OUT OF SCOPE — field: number theory (mathematics), passed. Every source is an unrefereed OpenAI Math Release preprint or its Lean library (venues read in the texts and the manifest); the maintainers' decision 1 (formal Lean developments) covers the plates, pages, crops, wraps of length 2B and factories, which openai/math carries. It does not cover 4.21, the only statement of `Suggested.lean`, nor 5.20(c): both are the package's own short consequences, in neither development and in no refereed source. No cited author matches the pull request's.

## For the human reviewers

- Scope: 4.21(a), (b) and 5.20(c) are stated by the package with complete routes; openai/math has neither (Rect/TensorLift.lean has three theorems, none of them these; RB/Mount.lean has wraps for length 2B only), and no refereed source states them.
- Licence: sections 2.7 and 3.8–3.15 restate the fields of the structures of openai/math (Apache-2.0, machine-written, no copyright line in the files) one by one and in the files' order, as the filed text of board issue 41561 asks.
- Licence: `sources.toml` records the three sources, files of the repository openai/math, with the class `author-page`.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "9737f0d2ec23165e1c2aef84d9417c484f0f0ec8", "job": "RT-RestrictionSpacesOfStationsPartII~2b", "model": "fable", "scope": "flagged", "supplier_gaps": "add", "worker": "chris-x68"} -->
