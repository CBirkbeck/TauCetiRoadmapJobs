<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/45747#issuecomment-8087973173 -->
Red team round 2 pass a (claude) of 9737f0d

Verdict: accepted

**Source independence:** 9 passages compared with 3 sources (README 1.2 and 1.3 against OAI26TSF Definition 16.2; 3.8 against §16.1.3; 3.10 and 3.11 against Definition 16.9; 3.16 against Theorem 16.10; 3.15 against Example 16.7 and against OAI26BSD Definition 4.13 and Theorem 4.14; 2.7 against the docstrings of OAI26lib Rect/Plates.lean), none copied; longest shared run 7 words (3.8, OAI26TSF line 21852); largest share OAI26lib, on 21 of 21 Locators lines (OAI26TSF on 15, OAI26BSD on 8); contents compared with OAI26lib's file list and with OAI26TSF §16.1.1–16.1.7: the five layers are the roadmap's own and the manuscript's order is not followed; the sectioning is the one the filed text fixes.

**Research link:** The pages are the formal form of the hypotheses on restriction spaces of OpenAI (2026), *Finiteness of Tate–Shafarevich groups…*, §16.1, recalled in *On the Birch and Swinnerton-Dyer Conjecture…*, §3.4.1, used there toward finiteness of Ш and rank equal to order of vanishing; rests on the README's Summary and on both texts, which I read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the published-mathematics, personal-mathematics and importance tests: every notion and page is in openai/math, lean/OAI (31 files read); 4.21 and 5.20(c) are short consequences proved here. Field: number theory, passed on its own. No cited author matches the pull request's.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** No finding (P1 or P2) in this second round. The nine remarks of the first round are repaired at this head, one of them settled as not actionable for a reason that still holds, and no repair introduced an error. Two small corrections and one format note follow; none blocks. Every Check and convention was recomputed, every supplier citation was resolved again at the suppliers' present heads, and the filed text was compared section by section.

## The first round, remark by remark

| earlier remark | state at this head | witness |
| --- | --- | --- |
| pass a C01 and pass b C01: the product of tensor units in `Suggested.lean` is padding | repaired | `Suggested.lean` declares `tensorLiftGenerators`, `IsTensorLiftAt` and `IsTensorLiftAt.norm_le_one` only; its docstring says 4.21(b) "follows from the definitions by `Subring.mul_mem`, `map_mul` and `norm_mul`" (all three exist at the pin); README 4.21(b) (line 597) keeps the statement without a Lean name, and "Formal statements" (line 47) says it "is stated in this README only" |
| pass a C02: four families of consumers exist only as filed targets | repaired, differently | lines 689–691 now read "are to prove", "are to use", "is to use"; line 687 lists for RestrictionSpacesOfStationsPartV exactly 1.1, 1.2, 1.6, 2.7, 3.10 and 4.18, which are the six entries of that roadmap's supplier contract for this one at its open head 6bc38e1. RestrictionSpacesOfStationsPartV is an open roadmap, so the Scope line that leaves lands, volumes and berths to it stands |
| pass a C03: the Check of 1.6 uses n = 4 | repaired | line 216: "its formula can be tested at a standard n = 4, which is not the n of a station"; values recomputed below |
| pass a C04 and pass b C02: 4.21 and RestrictionSpacesOfStationsPartIV §0.23 each sent the statement to the other | repaired | line 591: "This section belongs beside the tensor lifts and tensor units, which RestrictionSpacesOfStationsPartIV states in its Layer 0 (§0.23), and is stated here"; line 701 the same. §0.23 at head b1f4b7f still says its definitions belong in this roadmap; the two sentences are now compatible (definitions there, 4.21 here) |
| pass a N01: the manifest's locator for OAI26TSF | repaired | `sources.toml`: "Definition 16.1 (p. 437); Definition 16.2 (pp. 437–438); … Definitions 16.4 and 16.6 and Example 16.7 (p. 439)", as in the References; Definition 16.2 does run from p. 437 onto p. 438 (OAI26TSF lines 21834–21850) |
| pass a N02: the letter h | repaired | line 39: "h alone is the scale of z …; in 3.11(19)–(20) and 3.14(12)–(13) … an element of ℝˢ moderate at G, in 5.19(c)(1) … with 0 ≤ h ≤ bar, and in 4.18 the exponent of a universal order"; I found no use of h outside these four |
| pass b C03: a clause of the hot page listed as a junk value | repaired | line 40: "and, for plates satisfying the hot page, the hot object Y(s, p, m) of a slot s that is not live is the window Vy(μ_s, p) (3.11(18))" |
| pass b N01: unsigned ids of the three HyperfiniteLengthCategories roadmaps on the *Needs:* lines | settled as not actionable; the reason holds | the three roadmaps are still designs on the board only (not on main, not open), and the section check accepts the present form with 0 findings; each id carries its roadmap's full name, so no id can be read as this roadmap's own |
| pass b N02: 3.8(8) uses HyperfiniteLengthCategoriesPartIII §3.14(a) | repaired | the *Needs:* lines of 3.8 (line 284) and 2.7 (line 248), and their Dependencies sentences, now list HyperfiniteLengthCategoriesPartIII 3.14; §3.14(a) there has subobjects as objects, restrictions and projections |
| pass b, question on the second Check of 3.16 | answered in the text | line 520: "Take any chassis with unit = 0 (the unit of a motor is any element of R, 1.4(a), so every chassis gives one)"; all 98 clauses rechecked on that model below |

No repair introduced an error: the changed sentences were each recomputed (the rows marked "changed in round 1" in the table of the adversarial pass).

## C01 — Six sections use the residue map, and three use ≲ or "moderate", without the section of HyperfiniteLengthCategoriesPartII that defines them on their *Needs:* line

The Conventions (line 35) say that the *Needs:* line of a section names every section it uses and that the Dependencies repeat it, so a reader who works from one section's line alone misses the definition of a symbol in its statement. The statements of 3.9 ((2) and (11)), 3.12 ((1), (7)), 3.13 ((c)), 3.14 ((6), (12), (13)), 3.15 ((3), (6)–(10)) and 5.19 ((c)(1)) apply res, which the Standing notation places in HyperfiniteLengthCategoriesPartII §2.6, and none of the six lines lists that section; 3.13(c)(2) and 3.15(8)–(9) use ≲ without HyperfiniteLengthCategoriesPartII 1.1; and 1.3(c) ("moderate at u") and 3.12 ("Seat j": load(j) moderate at d) use "moderate" without HyperfiniteLengthCategoriesPartII 1.2. For 3.9 the Layer 3 Dependencies add (line 528) "Its Checks alone use 3.8 and HyperfiniteLengthCategoriesPartII 2.6", although that section is not on the *Needs:* line of 3.9 (line 311) and the statement, not only the Checks, uses res. No edge between roadmaps is missing (other sections list all three ids, and the dependency check is unchanged by it).

Add `HyperfiniteLengthCategoriesPartII 2.6` to the *Needs:* lines of 3.9, 3.12, 3.13, 3.14, 3.15 and 5.19, `HyperfiniteLengthCategoriesPartII 1.1` to those of 3.13 and 3.15, and `HyperfiniteLengthCategoriesPartII 1.2` to those of 1.3 and 3.12, with the same ids in the Dependencies; in the sentence on 3.9 keep only "Its Checks alone use 3.8".

## C02 — RestrictionSpacesOfStationsPartIII does not use Layer 4, so "it uses every layer" is not what its text shows

"Downstream consumers" (line 686) says of RestrictionSpacesOfStationsPartIII that "it uses every layer". At its open head cd41dea its supplier contract for this roadmap lists §§1.1–1.6, 2.7, 3.8, 3.9, 3.10, 3.13, 3.16 and 5.19, its *Needs:* lines cite no section 4.17, 4.18 or 4.21 of this roadmap, and the words "tail" and "tensor unit" do not occur in it. So tails, the gauge law and 4.21 have RestrictionSpacesOfStationsPartV and RestrictionSpacesOfStationsPartVI as consumers, not Part III. The sentence would be true as "it uses Layers 1, 2, 3 and 5", or with the sections named as the line on RestrictionSpacesOfStationsPartV now names them.

## N01 — The module docstring of `Suggested.lean` lists 1.3(b), (c) among the headline theorems that are not statable, and the Summary does not name 1.3 as one

The Summary's list of what the part proves has crops, wraps, factories and the integrality of tensor lifts; the docstring's list of what is not statable adds the comparison of kit coordinates (1.3(b), (c)), and "Formal statements" (line 47) mentions 1.3 only in a subordinate clause. One of the two lists would follow the other.

## Headline theorems

From the Summary: crops of free bars (1.5(b), (c)); wraps (5.20(b), (c)); factories (3.16(b)); tensor lifts are integral (4.21(a)). The first three are about length categories at a scale with rolling actions and free bars, and factories also about station parameters, gauges and this roadmap's plates; I searched the pinned Mathlib and Tau Ceti for a rolling action, a free bar, a length category at a scale and station parameters and found none, and the three HyperfiniteLengthCategories roadmaps and RestrictionSpacesOfStations are not yet in the library. The docstring names each with what it lacks. 4.21(a) is stated. No statable headline is absent, none is forced through a stand-in, and nothing in the file is padding: `IsTensorLiftAt.norm_le_one` needs the subring of the maps that are integral at every σ and v to be built (five closure properties), which no single library lemma or tactic gives.

## Suggested.lean: every declaration

The file has no `variable` block; every binder is in the declaration's own signature, and the elaborated types (read from the worker's `#check` output for this head) keep `[Fact (Nat.Prime p)]` and `[Field K]` in all three. At the pin `AlgEquiv` asks only `[SMul R A]` of its carrier (Mathlib `Mathlib/Algebra/Algebra/Equiv.lean`, the structure `AlgEquiv`), so `K ≃ₐ[ℚ] K` is typed for every field; a ring automorphism fixes every `(q : K) = q.num / q.den`, so in every characteristic it commutes with the ℚ-action and `K ≃ₐ[ℚ] K` is the group of ring automorphisms of K, as README 4.21 says.

| declaration | context | README | instances and values | result |
| --- | --- | --- | --- | --- |
| `tensorLiftGenerators` (def, real body) | p : ℕ, `Fact p.Prime`, K any field | T_p(K) of 4.18(a), 4.21 | K = ℚ, p = 3: a = 2, ‖2‖ = 1, in; a = 1/3, ‖1/3‖ = 3, out; a = 3, ‖3‖ = 1/3, in. K = 𝔽₃, p = 3: no ring map to ℂ_3, every constant and every inverse twist is in | the set of RestrictionSpacesOfStationsPartIV §0.23 |
| `IsTensorLiftAt` (def, real body) | same | tensor lift at p | K = ℚ, p = 3: 6 = 2·3 is a lift; 1/3 is not (it is outside the subring ℤ_(3), which contains T_3(ℚ)) | "in every subring containing T_p(K)", as §0.23 |
| `IsTensorLiftAt.norm_le_one` (theorem, `sorry`) | same; σ and v : K →+* ℂ_[p] explicit | 4.21(a) | S = {f : ‖v(f σ)‖ ≤ 1 for all σ, v} contains 0, 1; f + g by the ultrametric inequality; −f; fg by ‖xy‖ = ‖x‖‖y‖; σ ↦ a by the condition on a; σ ↦ σ⁻¹(a) since v∘σ⁻¹ is a ring map K → ℂ_p. K = ℚ, p = 3: ‖6‖ = 1/3 ≤ 1. K = ℚ(i), p = 5: the lift (1, 0) of §0.23's Check has values of norm 1 and 0. K = 𝔽₃: vacuous | true as typed, at the README's generality (every field) |

## README targets: the adversarial pass

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 1.1(b) relations among the scales | each of floorWide, slotCap, loft, ledge written as v(mid(G, G′)) | mid gives 1 ≺_v(G) v(mid) and 1 ≺_v(mid) v(G′) (HyperfiniteLengthCategoriesPartII §1.4(b)): slotCap = v(mid(u, M)) with floorWide = v(M), so 1 ≺_slotCap floorWide; ledge = v(mid(basic, N)) with loft = v(N), so 1 ≺_ledge loft | all listed relations follow | none |
| 1.1(c) and Checks | slot (1, 2), t = 1; t = 2·slotCap; roomy on and off | μ = log 2 ≈ 0.6931 ≤ t ≤ slotCap < floorWide; thickness 2·slotCap > slotCap, still a stamp (t > 0, b ≤ 2a); loft moderate at bigger, not at basic | hold | none |
| 1.2(c)–(d) | A = scalar(1/2); p·1; x = log p/(2n), x = −1 | ht = log⁺(1/2)/n = 0, price = log 2/n; ht = home(p)/n = log p/n = fare(p, 1); step = ⌈1/2⌉ = 1, fare = log p/n ∈ [x, x + log p/n]; step(−1) = 0, fare 0 ≥ −1 | hold; price ≤ ht needs integrality | none |
| 1.3(b) | ℚ(i), kit (1, i), cost 0 (the supplier's Check); x = 1 + i | surcharge = log 2 + 1 ≈ 1.6931; |σ(x)| = 1.414 ≤ e^1.6931 = 2e ≈ 5.437; w = 0.3466 gives e^2.0397 ≈ 7.69 ≥ 1; third bound e^(w + rowHt + 2·surcharge) from the first two | hold | none |
| 1.4(c) and Checks | (ℤ/p⁴)^m, B = 2 | film = pV₂ ≅ (ℤ/p³)^m, Vy ≅ (ℤ/p²)^m, length 2m = B·m; dims 2B, 3B/2, B/2, B times the mass | hold | none |
| 1.5(b), (c) | (ℤ/p³)², (a, b) = (1, 2); ℤ/p³, (2, 2); ℤ/p² → ℤ/p³, x ↦ px | (ℤ/p²)², free of length 2; ℤ/p of length 1 ≠ 2; injective, zero modulo p | hold; a + b ≤ B and equal lengths needed | none |
| 1.6(c) and Check (changed in round 1) | standard n = 4, band (1, 2), t = 1; i = 0, 2, 4 | orders ⌈4⌉ = 4; t = 1/2, order 2 = min(4, 2); t = 1/4, order 1 = min(4, 1); i = 4: t = min(1, 1) = 1, notch = s; res μ of the first notch: μ ≤ (log 2)/n, tiny | hold | none |
| 2.7 count and Checks | the structure Printing of OAI26lib Rect/Plates.lean | 27 operations (3 + 4 + 4 + 3 + 6 + 5 + 2), 26 fields legal_…, permit without one; permit's type is (stamp, prime, mode, mode, local family) → Prop (OAI26lib lines 22–24, 29–129) | agree | none |
| 3.8 Checks | m = 1; dimensions in (9) | logSize(1) = 0; unit·(res x + res y) = unit·res w | hold | none |
| 3.9 Checks | I a point, I empty, x = −1 without the width hypothesis | unit·min(res μ, res μ) = dim X(s); 0 = unit·min(res x, 0) for x ≥ 0; −1 ≠ 0 at unit = 1 | hold | none |
| 3.10 Check, the integral permit | the twelve clauses | (4): p^(a−c)AA′ = (p^(b−c)A)(p^(a−b)A′); (9): exponent −e, p^(−e)p^e = 1; (7), (8), (10)–(12): exponent ≥ 0 | consistent | none |
| 3.10 Check, sepBill | ℚ(i), p = 2; p ∤ disc | diffLog = v₂(−4)·log 2/2 = log 2 (as PressureLawsAndTaggedPacketsPartIII's own Check has it), ⌈1⌉ = 1, sepBill = 2·ord(s); 0 | hold | none |
| 3.11 Checks | twist(canon, e), e ≥ 0; the cell (s.a, s.b); e = 0, h = 0 in a ratio mode | cost = −unit·res(fare·ν_s); range of dimension B·unit·res μ_s − unit·res(fare·ν_s) ∈ [0, dim Y] since ν_s ≤ μ_s/s.a and fare/s.a < bar; Y ≤ Y twice | hold; the sign is pinned | none |
| Junk value Y off the live slots (changed in round 1) | plates with and without HotPage | 3.11(18) fixes it; 2.7(a) leaves Y free | holds under the stated hypothesis | none |
| 3.12 Checks | m = unwind(p, j, canon), p = q and p ≠ q; T ⊇ Im_B(Y₂) | (7) gives (3B/2)·unit·res μ_s in both cases = dim Im_(B/2)(Y₂); dim T − dim Im_B(T) = B·unit·res μ_s | (6), (7) and 3.11(1) agree | none |
| 3.13(b) and Checks | A = vert 1; menu {2, 3} | htB(booked) = logSize(bookingNum), equality; logSize = booking·log 6/n ∈ [floorWide·log 6, floorWide·log 6 + log 6/n) | hold | none |
| 3.14 Checks | b = a, b = a·p; x = s.t·log p, b = s.b | masses 0 and unit·res x; mass unit·res(s.t·ℓ_s) = unit·res μ_s, dimension that of Y | hold | none |
| 3.15 Checks | bands (1, 2), (2, 4), t = 1, p = 2, k = 1 | ν_t = 1/4, dim Lens = unit·res((log 2)/4) ≈ 0.1733·unit; c₂ = 0, c₁μ_s = (log 2)² ≈ 0.4805 ≥ 0.1733; in general c₂μ_s ≤ s.t·ν_t·log p ≤ c₁μ_s by 1 − a/b ≤ log(b/a) ≤ b/a − 1 | hold | none |
| 3.16(a) count; second Check (changed in round 1) | unit = 0, v = ⊥, all objects zero, the integral permit | 9 + 13 + 12 + 23 + 14 + 1 + 1 + 13 + 12 = 98; each clause read on the model: masses unit·(…) = 0, 3.12(7) 0 = 0 + 0 − 0, 3.11(22)–(23) 0 = 0, 3.12(2) red₂(p, ⊥) = ⊥, 3.8(4)–(5) ht(⊥) = 0; at the width 1, dim V(1) = 0 ≠ 1 = res 1 | holds on every chassis | none |
| 4.17 and Check | i = 0; i ≥ ord(s) | notch(s, 0) live with res μ = 0, so Y(notch) has dimension 0 and the tail is Y; notch = s and the tail is ⊥ | hold | none |
| 4.18 Checks | L of 2 and 3 points | [[1, −1], [0, 0]]·diag(ξ, 1)·[[1, 0], [1, 0]] = [[ξ − 1, 0], [0, 0]]; x − 1 ∉ (x − 1)² in ℤ[x, x⁻¹]; (1, −2, 1)·(ξ², ξ, 1) = (ξ − 1)² | hold | none |
| 4.21(a), (b) and Checks | ℚ at 3; 𝔽₃ at 3; constants 1, p, 1/p | ‖3‖ = 1/3, ‖1/3‖ = 3, ‖2‖ = ‖5‖ = ‖10‖ = 1, ‖6‖ = 1/3; no ring map 𝔽₃ → ℂ_3, so every lift is a unit there | hold; (b) needs both factors units | none |
| 5.19 Checks | band (1/bar, 2/bar), t = 1; U = ⊥ | 1/a = bar ≤ bar², b = 2/bar ≤ 1 < slotCap, t = 1 ≤ loft, a stamp (b = 2a); bar > slotCap, not live; onMiddle(⊥) = ⊥ | hold | none |
| 5.20(b), (c) and Checks | ℤ/p⁴, B = 2; ℤ/p³, B = 1; ℤ/p², B = 2, S = 0 | drip ≅ ℤ/p², free (2, 1); drip ≅ ℤ/p, free (1, 1); drip = 0, not free (2, 1). Route of (c): Ker_t(X) = Im_(B′−t)(X) ≤ Im_B(X) ≤ S for 0 ≤ t ≤ B because B′ − t ≥ B; dim π(ρ_t D) = (dim D − tm) − (dim D − Bm) = (B − t)m | hold; 2B ≤ B′ needed | none |
| Consumer line of RestrictionSpacesOfStationsPartV (changed in round 1) | its supplier contract at head 6bc38e1 | entries §1.1, §1.2, §1.6, §2.7, §3.10, §4.18 and no other | agrees | none |
| Consumer line of RestrictionSpacesOfStationsPartIII | its supplier contract at head cd41dea | Layers 1, 2, 3 and 5 only | "every layer" does not hold | C02 |

## Supplier citations of the changed sections

Every section is new, so every citation of every *Needs:* line is listed: 130 rows. RestrictionSpacesOfStations was read at its open head 6d21986, RestrictionSpacesOfStationsPartIV at b1f4b7f, PressureLawsAndTaggedPacketsPartIII at 2c122f3, and the three HyperfiniteLengthCategories roadmaps in their designs on the board. All six are earlier in the merge order.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | RestrictionSpacesOfStations §1.6 | yes, open head 6d21986 | yes | stamps and slots (t > 0, b ≤ 2a), order ⌈nt⌉, μ, ν, self, apart, cells; (b) μ/b ≤ ν ≤ μ/a |
| 1.1 | RestrictionSpacesOfStations §1.7 | yes, open head 6d21986 | yes | station parameters; (c) u < r < h < G ≤ sharp, n > 0, T⁴ ≺ n; (d) the fit, mat = mat(L, L) |
| 1.1 | HyperfiniteLengthCategoriesPartII 1.1 | yes, board design | yes | (a) ≼_g, ≺_g, ≤ₐ, =ₐ; (b) their laws |
| 1.1 | HyperfiniteLengthCategoriesPartII 1.2 | yes, board design | yes | (b) scales, of, v; (c) the order; (d) moderate and tiny |
| 1.1 | HyperfiniteLengthCategoriesPartII 1.4 | yes, board design | yes | (b) mid(G, G′) with the two ≺ relations |
| 1.2 | RestrictionSpacesOfStations §1.1 | yes, open head 6d21986 | yes | rowHt = log⁺ N, logHouse, the laws (a)–(b) |
| 1.2 | RestrictionSpacesOfStations §1.2 | yes, open head 6d21986 | yes | clearing, commonPrice, rowPrice ≤ rowHt on integral matrices |
| 1.2 | RestrictionSpacesOfStations §1.5 | yes, open head 6d21986 | yes | station fields, embeddings at an internal prime, home, ht, price, total; (b) log p > 0 |
| 1.2 | RestrictionSpacesOfStations §1.7 | yes, open head 6d21986 | yes | station parameters; (c) u < r < h < G ≤ sharp, n > 0, T⁴ ≺ n; (d) the fit, mat = mat(L, L) |
| 1.2 | HyperfiniteLengthCategories 2.5 | yes, board design | yes | transfer and ★ |
| 1.2 | HyperfiniteLengthCategories 3.7 | yes, board design | yes | hyper arithmetic, casts, hlog and the ceiling |
| 1.2 | HyperfiniteLengthCategoriesPartII 1.1 | yes, board design | yes | (a) ≼_g, ≺_g, ≤ₐ, =ₐ; (b) their laws |
| 1.2 | HyperfiniteLengthCategoriesPartII 1.2 | yes, board design | yes | (b) scales, of, v; (c) the order; (d) moderate and tiny |
| 1.2 | PressureLawsAndTaggedPacketsPartIII Conventions | yes, open head 2c122f3 | yes | Frobenius at v, the chosen Frob_v, diffLog(K, p) = v_p(disc K)·log p/n_K |
| 1.2 | PressureLawsAndTaggedPacketsPartIII §3.6 | yes, open head 2c122f3 | yes | (a) a Frobenius at v exists for Galois K |
| 1.3 | RestrictionSpacesOfStations §1.1 | yes, open head 6d21986 | yes | rowHt = log⁺ N, logHouse, the laws (a)–(b) |
| 1.3 | RestrictionSpacesOfStations §1.4 | yes, open head 6d21986 | yes | kits and the bounds (a); Checks have the kit (1, i) of ℚ(i) at cost 0 |
| 1.3 | RestrictionSpacesOfStations §1.5 | yes, open head 6d21986 | yes | station fields, embeddings at an internal prime, home, ht, price, total; (b) log p > 0 |
| 1.3 | RestrictionSpacesOfStations §1.7 | yes, open head 6d21986 | yes | station parameters; (c) u < r < h < G ≤ sharp, n > 0, T⁴ ≺ n; (d) the fit, mat = mat(L, L) |
| 1.3 | RestrictionSpacesOfStations §1.20 | yes, open head 6d21986 | yes | row-sum size N with its laws |
| 1.3 | RestrictionSpacesOfStations §1.21 | yes, open head 6d21986 | yes | coordinates in a basis against conjugates, the clause on matrices |
| 1.3 | HyperfiniteLengthCategories 2.5 | yes, board design | yes | transfer and ★ |
| 1.4 | RestrictionSpacesOfStations §1.7 | yes, open head 6d21986 | yes | station parameters; (c) u < r < h < G ≤ sharp, n > 0, T⁴ ≺ n; (d) the fit, mat = mat(L, L) |
| 1.4 | RestrictionSpacesOfStations §2.8 | yes, open head 6d21986 | yes | rolling actions; (c) Galois connection and antitony, (d) Im_t, Ker_t, (e) maps commute with rolls |
| 1.4 | RestrictionSpacesOfStations §2.9 | yes, open head 6d21986 | yes | Free(U, B, m) with B ≥ 0; (a) Ker_t = Im_(B−t), U ⊓ Im_t = ρ_t U; (d) the criterion on [0, B] |
| 1.4 | RestrictionSpacesOfStations §2.10 | yes, open head 6d21986 | yes | (d) quotient by a free sub-bar of the same length; (f) X/Im_t free of length t for 0 ≤ t ≤ B |
| 1.4 | RestrictionSpacesOfStations §5.17 | yes, open head 6d21986 | yes | (a) reduction data, red_p free of length D and mass dim U at the labels; (b) gauges, ht, δ ≥ 0 |
| 1.4 | RestrictionSpacesOfStations §5.18 | yes, open head 6d21986 | yes | (a) red_p(0) = 0, red_p monotone |
| 1.4 | HyperfiniteLengthCategoriesPartII 1.2 | yes, board design | yes | (b) scales, of, v; (c) the order; (d) moderate and tiny |
| 1.4 | HyperfiniteLengthCategoriesPartII 2.6 | yes, board design | yes | (a) R_G, val; (b) res |
| 1.4 | HyperfiniteLengthCategoriesPartIII 1.2 | yes, board design | yes | (c) signatures at G |
| 1.4 | HyperfiniteLengthCategoriesPartIII 2.4 | yes, board design | yes | length categories at a scale |
| 1.4 | HyperfiniteLengthCategoriesPartIII 3.9 | yes, board design | yes | (a) objects, (b) subobjects, (c) dim and D(U, V), (d) hull |
| 1.4 | HyperfiniteLengthCategoriesPartIII 3.14 | yes, board design | yes | (a) subobjects as objects, quotients, inclusions, restrictions, projections |
| 1.5 | RestrictionSpacesOfStations §2.8 | yes, open head 6d21986 | yes | rolling actions; (c) Galois connection and antitony, (d) Im_t, Ker_t, (e) maps commute with rolls |
| 1.5 | RestrictionSpacesOfStations §2.9 | yes, open head 6d21986 | yes | Free(U, B, m) with B ≥ 0; (a) Ker_t = Im_(B−t), U ⊓ Im_t = ρ_t U; (d) the criterion on [0, B] |
| 1.5 | RestrictionSpacesOfStations §2.10 | yes, open head 6d21986 | yes | (d) quotient by a free sub-bar of the same length; (f) X/Im_t free of length t for 0 ≤ t ≤ B |
| 1.5 | HyperfiniteLengthCategoriesPartIII 3.12 | yes, board design | yes | (a) maps, ⟨f, g⟩, f × g, copair, graphs; (b) images, preimages, ker, range, rank; (c) rank–nullity |
| 1.5 | HyperfiniteLengthCategoriesPartIII 3.13 | yes, board design | yes | (a) injective, surjective, bijective; (c) automorphisms |
| 1.5 | HyperfiniteLengthCategoriesPartIII 3.14 | yes, board design | yes | (a) subobjects as objects, quotients, inclusions, restrictions, projections |
| 1.6 | RestrictionSpacesOfStationsPartIV §0.23 | yes, open head b1f4b7f | yes | lattice modes, T_p(K), tensor lifts, tensor units, universal orders; (a) the subring; Checks: ℤ_(p) for K = ℚ |
| 1.6 | RestrictionSpacesOfStations §1.6 | yes, open head 6d21986 | yes | stamps and slots (t > 0, b ≤ 2a), order ⌈nt⌉, μ, ν, self, apart, cells; (b) μ/b ≤ ν ≤ μ/a |
| 1.6 | RestrictionSpacesOfStations §1.7 | yes, open head 6d21986 | yes | station parameters; (c) u < r < h < G ≤ sharp, n > 0, T⁴ ≺ n; (d) the fit, mat = mat(L, L) |
| 1.6 | HyperfiniteLengthCategories 2.5 | yes, board design | yes | transfer and ★ |
| 1.6 | HyperfiniteLengthCategoriesPartII 1.2 | yes, board design | yes | (b) scales, of, v; (c) the order; (d) moderate and tiny |
| 1.6 | HyperfiniteLengthCategoriesPartII 2.6 | yes, board design | yes | (a) R_G, val; (b) res |
| 2.7 | RestrictionSpacesOfStations §1.5 | yes, open head 6d21986 | yes | station fields, embeddings at an internal prime, home, ht, price, total; (b) log p > 0 |
| 2.7 | RestrictionSpacesOfStations §1.6 | yes, open head 6d21986 | yes | stamps and slots (t > 0, b ≤ 2a), order ⌈nt⌉, μ, ν, self, apart, cells; (b) μ/b ≤ ν ≤ μ/a |
| 2.7 | RestrictionSpacesOfStations §3.11 | yes, open head 6d21986 | yes | (b) radial views, slice, radial view on [a, b] |
| 2.7 | HyperfiniteLengthCategories 3.6 | yes, board design | yes | internal maps and predicates, internal finiteness |
| 2.7 | HyperfiniteLengthCategories 4.9 | yes, board design | yes | spaces, laws, legal elements and families |
| 2.7 | HyperfiniteLengthCategoriesPartIII 3.9 | yes, board design | yes | (a) objects, (b) subobjects, (c) dim and D(U, V), (d) hull |
| 2.7 | HyperfiniteLengthCategoriesPartIII 3.12 | yes, board design | yes | (a) maps, ⟨f, g⟩, f × g, copair, graphs; (b) images, preimages, ker, range, rank; (c) rank–nullity |
| 2.7 | HyperfiniteLengthCategoriesPartIII 3.14 | yes, board design | yes | (a) subobjects as objects, quotients, inclusions, restrictions, projections |
| 3.8 | RestrictionSpacesOfStations §5.17 | yes, open head 6d21986 | yes | (a) reduction data, red_p free of length D and mass dim U at the labels; (b) gauges, ht, δ ≥ 0 |
| 3.8 | HyperfiniteLengthCategoriesPartII 1.1 | yes, board design | yes | (a) ≼_g, ≺_g, ≤ₐ, =ₐ; (b) their laws |
| 3.8 | HyperfiniteLengthCategoriesPartII 2.6 | yes, board design | yes | (a) R_G, val; (b) res |
| 3.8 | HyperfiniteLengthCategoriesPartIII 3.10 | yes, board design | yes | (a) descending arrows; (b) X × Y |
| 3.8 | HyperfiniteLengthCategoriesPartIII 3.12 | yes, board design | yes | (a) maps, ⟨f, g⟩, f × g, copair, graphs; (b) images, preimages, ker, range, rank; (c) rank–nullity |
| 3.8 | HyperfiniteLengthCategoriesPartIII 3.13 | yes, board design | yes | (a) injective, surjective, bijective; (c) automorphisms |
| 3.8 | HyperfiniteLengthCategoriesPartIII 3.14 | yes, board design | yes | (a) subobjects as objects, quotients, inclusions, restrictions, projections |
| 3.9 | RestrictionSpacesOfStations §1.6 | yes, open head 6d21986 | yes | stamps and slots (t > 0, b ≤ 2a), order ⌈nt⌉, μ, ν, self, apart, cells; (b) μ/b ≤ ν ≤ μ/a |
| 3.9 | RestrictionSpacesOfStations §3.11 | yes, open head 6d21986 | yes | (b) radial views, slice, radial view on [a, b] |
| 3.9 | HyperfiniteLengthCategoriesPartII 2.7 | yes, board design | yes | (d) small types |
| 3.9 | HyperfiniteLengthCategoriesPartII 4.12 | yes, board design | yes | (b) residue sums |
| 3.9 | HyperfiniteLengthCategoriesPartIII 3.12 | yes, board design | yes | (a) maps, ⟨f, g⟩, f × g, copair, graphs; (b) images, preimages, ker, range, rank; (c) rank–nullity |
| 3.9 | HyperfiniteLengthCategoriesPartIII 3.13 | yes, board design | yes | (a) injective, surjective, bijective; (c) automorphisms |
| 3.9 | HyperfiniteLengthCategoriesPartIII 4.15 | yes, board design | yes | (b) hyperfinite products; (c) the tuple map Πf |
| 3.10 | RestrictionSpacesOfStations §1.6 | yes, open head 6d21986 | yes | stamps and slots (t > 0, b ≤ 2a), order ⌈nt⌉, μ, ν, self, apart, cells; (b) μ/b ≤ ν ≤ μ/a |
| 3.10 | PressureLawsAndTaggedPacketsPartIII Conventions | yes, open head 2c122f3 | yes | Frobenius at v, the chosen Frob_v, diffLog(K, p) = v_p(disc K)·log p/n_K |
| 3.11 | RestrictionSpacesOfStations §1.6 | yes, open head 6d21986 | yes | stamps and slots (t > 0, b ≤ 2a), order ⌈nt⌉, μ, ν, self, apart, cells; (b) μ/b ≤ ν ≤ μ/a |
| 3.11 | RestrictionSpacesOfStations §2.8 | yes, open head 6d21986 | yes | rolling actions; (c) Galois connection and antitony, (d) Im_t, Ker_t, (e) maps commute with rolls |
| 3.11 | RestrictionSpacesOfStations §2.9 | yes, open head 6d21986 | yes | Free(U, B, m) with B ≥ 0; (a) Ker_t = Im_(B−t), U ⊓ Im_t = ρ_t U; (d) the criterion on [0, B] |
| 3.11 | RestrictionSpacesOfStations §3.11 | yes, open head 6d21986 | yes | (b) radial views, slice, radial view on [a, b] |
| 3.11 | HyperfiniteLengthCategoriesPartII 1.1 | yes, board design | yes | (a) ≼_g, ≺_g, ≤ₐ, =ₐ; (b) their laws |
| 3.11 | HyperfiniteLengthCategoriesPartII 1.2 | yes, board design | yes | (b) scales, of, v; (c) the order; (d) moderate and tiny |
| 3.11 | HyperfiniteLengthCategoriesPartII 2.6 | yes, board design | yes | (a) R_G, val; (b) res |
| 3.11 | HyperfiniteLengthCategoriesPartIII 3.12 | yes, board design | yes | (a) maps, ⟨f, g⟩, f × g, copair, graphs; (b) images, preimages, ker, range, rank; (c) rank–nullity |
| 3.11 | HyperfiniteLengthCategoriesPartIII 3.13 | yes, board design | yes | (a) injective, surjective, bijective; (c) automorphisms |
| 3.12 | RestrictionSpacesOfStations §1.6 | yes, open head 6d21986 | yes | stamps and slots (t > 0, b ≤ 2a), order ⌈nt⌉, μ, ν, self, apart, cells; (b) μ/b ≤ ν ≤ μ/a |
| 3.12 | RestrictionSpacesOfStations §2.8 | yes, open head 6d21986 | yes | rolling actions; (c) Galois connection and antitony, (d) Im_t, Ker_t, (e) maps commute with rolls |
| 3.12 | RestrictionSpacesOfStations §2.9 | yes, open head 6d21986 | yes | Free(U, B, m) with B ≥ 0; (a) Ker_t = Im_(B−t), U ⊓ Im_t = ρ_t U; (d) the criterion on [0, B] |
| 3.12 | RestrictionSpacesOfStations §5.17 | yes, open head 6d21986 | yes | (a) reduction data, red_p free of length D and mass dim U at the labels; (b) gauges, ht, δ ≥ 0 |
| 3.12 | HyperfiniteLengthCategoriesPartIII 3.9 | yes, board design | yes | (a) objects, (b) subobjects, (c) dim and D(U, V), (d) hull |
| 3.12 | HyperfiniteLengthCategoriesPartIII 3.12 | yes, board design | yes | (a) maps, ⟨f, g⟩, f × g, copair, graphs; (b) images, preimages, ker, range, rank; (c) rank–nullity |
| 3.12 | HyperfiniteLengthCategoriesPartIII 3.14 | yes, board design | yes | (a) subobjects as objects, quotients, inclusions, restrictions, projections |
| 3.13 | RestrictionSpacesOfStations §1.6 | yes, open head 6d21986 | yes | stamps and slots (t > 0, b ≤ 2a), order ⌈nt⌉, μ, ν, self, apart, cells; (b) μ/b ≤ ν ≤ μ/a |
| 3.13 | RestrictionSpacesOfStations §1.7 | yes, open head 6d21986 | yes | station parameters; (c) u < r < h < G ≤ sharp, n > 0, T⁴ ≺ n; (d) the fit, mat = mat(L, L) |
| 3.13 | RestrictionSpacesOfStations §5.17 | yes, open head 6d21986 | yes | (a) reduction data, red_p free of length D and mass dim U at the labels; (b) gauges, ht, δ ≥ 0 |
| 3.13 | HyperfiniteLengthCategoriesPartIII 2.6 | yes, board design | yes | zones, their lattice, where(U, f, V) |
| 3.13 | HyperfiniteLengthCategoriesPartIII 3.9 | yes, board design | yes | (a) objects, (b) subobjects, (c) dim and D(U, V), (d) hull |
| 3.13 | HyperfiniteLengthCategoriesPartIII 3.10 | yes, board design | yes | (a) descending arrows; (b) X × Y |
| 3.13 | HyperfiniteLengthCategoriesPartIII 3.12 | yes, board design | yes | (a) maps, ⟨f, g⟩, f × g, copair, graphs; (b) images, preimages, ker, range, rank; (c) rank–nullity |
| 3.13 | HyperfiniteLengthCategoriesPartIII 3.14 | yes, board design | yes | (a) subobjects as objects, quotients, inclusions, restrictions, projections |
| 3.14 | RestrictionSpacesOfStations §1.6 | yes, open head 6d21986 | yes | stamps and slots (t > 0, b ≤ 2a), order ⌈nt⌉, μ, ν, self, apart, cells; (b) μ/b ≤ ν ≤ μ/a |
| 3.14 | RestrictionSpacesOfStations §2.8 | yes, open head 6d21986 | yes | rolling actions; (c) Galois connection and antitony, (d) Im_t, Ker_t, (e) maps commute with rolls |
| 3.14 | RestrictionSpacesOfStations §2.9 | yes, open head 6d21986 | yes | Free(U, B, m) with B ≥ 0; (a) Ker_t = Im_(B−t), U ⊓ Im_t = ρ_t U; (d) the criterion on [0, B] |
| 3.14 | RestrictionSpacesOfStations §3.11 | yes, open head 6d21986 | yes | (b) radial views, slice, radial view on [a, b] |
| 3.14 | HyperfiniteLengthCategoriesPartII 1.1 | yes, board design | yes | (a) ≼_g, ≺_g, ≤ₐ, =ₐ; (b) their laws |
| 3.14 | HyperfiniteLengthCategoriesPartII 1.2 | yes, board design | yes | (b) scales, of, v; (c) the order; (d) moderate and tiny |
| 3.14 | HyperfiniteLengthCategoriesPartIII 3.12 | yes, board design | yes | (a) maps, ⟨f, g⟩, f × g, copair, graphs; (b) images, preimages, ker, range, rank; (c) rank–nullity |
| 3.15 | RestrictionSpacesOfStations §1.6 | yes, open head 6d21986 | yes | stamps and slots (t > 0, b ≤ 2a), order ⌈nt⌉, μ, ν, self, apart, cells; (b) μ/b ≤ ν ≤ μ/a |
| 3.15 | RestrictionSpacesOfStations §2.8 | yes, open head 6d21986 | yes | rolling actions; (c) Galois connection and antitony, (d) Im_t, Ker_t, (e) maps commute with rolls |
| 3.15 | RestrictionSpacesOfStations §2.9 | yes, open head 6d21986 | yes | Free(U, B, m) with B ≥ 0; (a) Ker_t = Im_(B−t), U ⊓ Im_t = ρ_t U; (d) the criterion on [0, B] |
| 3.15 | HyperfiniteLengthCategoriesPartIII 3.12 | yes, board design | yes | (a) maps, ⟨f, g⟩, f × g, copair, graphs; (b) images, preimages, ker, range, rank; (c) rank–nullity |
| 3.15 | HyperfiniteLengthCategoriesPartIII 3.13 | yes, board design | yes | (a) injective, surjective, bijective; (c) automorphisms |
| 3.16 | RestrictionSpacesOfStations §5.17 | yes, open head 6d21986 | yes | (a) reduction data, red_p free of length D and mass dim U at the labels; (b) gauges, ht, δ ≥ 0 |
| 3.16 | RestrictionSpacesOfStations §5.18 | yes, open head 6d21986 | yes | (a) red_p(0) = 0, red_p monotone |
| 3.16 | RestrictionSpacesOfStations §5.19 | yes, open head 6d21986 | yes | (a) ht(0) = 0 |
| 3.16 | HyperfiniteLengthCategoriesPartII 1.1 | yes, board design | yes | (a) ≼_g, ≺_g, ≤ₐ, =ₐ; (b) their laws |
| 3.16 | HyperfiniteLengthCategoriesPartII 2.6 | yes, board design | yes | (a) R_G, val; (b) res |
| 3.16 | HyperfiniteLengthCategoriesPartIII 3.9 | yes, board design | yes | (a) objects, (b) subobjects, (c) dim and D(U, V), (d) hull |
| 4.17 | HyperfiniteLengthCategoriesPartIII 3.12 | yes, board design | yes | (a) maps, ⟨f, g⟩, f × g, copair, graphs; (b) images, preimages, ker, range, rank; (c) rank–nullity |
| 4.18 | RestrictionSpacesOfStationsPartIV §0.23 | yes, open head b1f4b7f | yes | lattice modes, T_p(K), tensor lifts, tensor units, universal orders; (a) the subring; Checks: ℤ_(p) for K = ℚ |
| 4.18 | HyperfiniteLengthCategories 2.5 | yes, board design | yes | transfer and ★ |
| 4.18 | HyperfiniteLengthCategories 3.6 | yes, board design | yes | internal maps and predicates, internal finiteness |
| 4.18 | HyperfiniteLengthCategoriesPartIII 3.12 | yes, board design | yes | (a) maps, ⟨f, g⟩, f × g, copair, graphs; (b) images, preimages, ker, range, rank; (c) rank–nullity |
| 4.18 | HyperfiniteLengthCategoriesPartIII 3.13 | yes, board design | yes | (a) injective, surjective, bijective; (c) automorphisms |
| 4.21 | RestrictionSpacesOfStationsPartIV §0.23 | yes, open head b1f4b7f | yes | lattice modes, T_p(K), tensor lifts, tensor units, universal orders; (a) the subring; Checks: ℤ_(p) for K = ℚ |
| 5.19 | RestrictionSpacesOfStations §1.6 | yes, open head 6d21986 | yes | stamps and slots (t > 0, b ≤ 2a), order ⌈nt⌉, μ, ν, self, apart, cells; (b) μ/b ≤ ν ≤ μ/a |
| 5.19 | RestrictionSpacesOfStations §2.8 | yes, open head 6d21986 | yes | rolling actions; (c) Galois connection and antitony, (d) Im_t, Ker_t, (e) maps commute with rolls |
| 5.19 | RestrictionSpacesOfStations §5.17 | yes, open head 6d21986 | yes | (a) reduction data, red_p free of length D and mass dim U at the labels; (b) gauges, ht, δ ≥ 0 |
| 5.19 | HyperfiniteLengthCategoriesPartIII 3.9 | yes, board design | yes | (a) objects, (b) subobjects, (c) dim and D(U, V), (d) hull |
| 5.19 | HyperfiniteLengthCategoriesPartIII 3.12 | yes, board design | yes | (a) maps, ⟨f, g⟩, f × g, copair, graphs; (b) images, preimages, ker, range, rank; (c) rank–nullity |
| 5.19 | HyperfiniteLengthCategoriesPartIII 3.14 | yes, board design | yes | (a) subobjects as objects, quotients, inclusions, restrictions, projections |
| 5.20 | RestrictionSpacesOfStations §2.8 | yes, open head 6d21986 | yes | rolling actions; (c) Galois connection and antitony, (d) Im_t, Ker_t, (e) maps commute with rolls |
| 5.20 | RestrictionSpacesOfStations §2.9 | yes, open head 6d21986 | yes | Free(U, B, m) with B ≥ 0; (a) Ker_t = Im_(B−t), U ⊓ Im_t = ρ_t U; (d) the criterion on [0, B] |
| 5.20 | RestrictionSpacesOfStations §2.10 | yes, open head 6d21986 | yes | (d) quotient by a free sub-bar of the same length; (f) X/Im_t free of length t for 0 ≤ t ≤ B |
| 5.20 | HyperfiniteLengthCategoriesPartIII 3.12 | yes, board design | yes | (a) maps, ⟨f, g⟩, f × g, copair, graphs; (b) images, preimages, ker, range, rank; (c) rank–nullity |
| 5.20 | HyperfiniteLengthCategoriesPartIII 3.14 | yes, board design | yes | (a) subobjects as objects, quotients, inclusions, restrictions, projections |

## Dependency check

    depcheck: 152 roadmaps, 789 edges, 0 problem(s)

No UPWARD, CYCLE or moved line.

## Section check

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: RestrictionSpacesOfStations (#9131 at 6d21986); PressureLawsAndTaggedPacketsPartIII (#8415 at 2c122f3); RestrictionSpacesOfStationsPartIV (#9137 at b1f4b7f)
    sections: 0 finding(s) against e7d1205e7b65 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

## Verified sound

- Declarations read: 3 of 3, with the elaborated types compared with README 4.21. No `set_option`, no sorry'd data, no `lemma`; the two imported Mathlib modules exist at the pin. No Lean was run in this pass.
- Targets read: 21 sections of 21, every line of the README and of `Suggested.lean`.
- Checks tested: 50 Checks and the five conventions with witnesses, all recomputed (table above); all true, none vacuous.
- Locators verified this round, with the printed page read from the running heads: 13 of OAI26TSF (§16.1 p. 436; Definitions 16.1, 16.2, 16.3, 16.4, 16.6, 16.8, 16.9; Example 16.7; §§16.1.3, 16.1.5, 16.1.6; Theorem 16.10) and 11 of OAI26BSD (§§3.4.1, 3.4.4; Definitions 3.30–3.33, 3.35, 3.81, 4.13; Theorems 3.34, 4.14). The comparison sentences of 1.2, 1.3, 3.8, 3.10, 3.11, 3.15 and 3.16 were read against the text and say what it says (the cost of Definition 16.2; the depths 2tR_p/a and tℓ/a of Definition 16.9; the node length of Example 16.7; the bridge depth (t − w)·log p/(Pb) of OAI26BSD Definition 4.13 and the thickness w + t/P of Theorem 4.14).
- OAI26lib: Rect/Plates.lean opened this round (27 operations, 26 legality fields, the type of permit). The other thirty restated files were not reopened; the first round's field-by-field comparison of the pages is relied on for them, and the page clauses were compared this round with the filed text instead.
- Sibling citations checked: 130 of 130 (table). RestrictionSpacesOfStationsPartVI §§1.2, 1.4 and 5.31 and PressureLawsAndTaggedPacketsPartIII §§3.7 and 3.8, named in Scope, exist with the subjects given.
- Mathlib at the pin: `Subring.closure`, `Subring.mem_closure`, `Subring.mul_mem`, `PadicComplex` with the notation `ℂ_[p]`, `PadicComplex.isNonarchimedean`, `norm_mul`, `Matrix.diagonal`, `Int.castRingHom`, `Nat.le_ceil`, `Nat.ceil_lt_add_one` (for 0 ≤ a), `Nat.ceil_mono`, `Nat.ceil_natCast`, `Module.Basis.equivFun`: present, with the meaning the contracts give.
- Ownership: the definitions of tensor lifts, tensor units, lattice modes and universal orders have one owner, RestrictionSpacesOfStationsPartIV §0.23, earlier in the merge order, and are cited; its `Suggested.lean` declares none of the three names of this file. 4.21 is stated here, in a section of its own that says where it belongs, its home being a roadmap that is still a pull request; `additions.json` records it under this roadmap with no unit, and the folder has no `additions/` directory. No gap token or "must provide" line occurs.
- Policy: no pull-request number, process narrative, machine path or library line number in the README or the Lean file; every section has a Locators line and a *Needs:* line; the pull request changes only this package's folder.
- The filed text (board issue 41561): its Scope, notation and "owned elsewhere" paragraphs and §§1–20 compared with the README, clause by clause for the pages (9, 13, 12, 23, 14 + 1, 1 + 2, 13, 12 clauses), the plus page (3), the air page (9) and the gauge law (2). Hypotheses, quantifier order and constants agree; letters are renamed (m′ for n, j for q, A′ for B, proj for slice, resX for res). §18(a) is carried as a citation of RestrictionSpacesOfStationsPartIV §0.23, which states the same definitions and, in its clause (a), that the tensor lifts contain 1 and finite products; the filed status T1 of that clause is the status §0.23 gives it. The filed need of §3 follows the additions of Part I to RestrictionSpacesOfStations §§1.20 and 1.21, where that text now is. The statuses of §§1–20 are as filed. The end goal of the filed "Why it matters" is the first sentence of the Summary. No report has a `corrected:` row.

Filed text: 20 sections compared; departures: none

## Beyond the filed text

Section 4.21, clauses 4.18(d) and 5.20(c), the Checks, the conventions with witnesses, the lettering of 2.7 and 3.13 and `Suggested.lean`; each is covered by the tables above.

## Not verifiable

- The three HyperfiniteLengthCategories roadmaps exist only as designs on the board; the cited ids and clauses were read there and may move when their packages are written.
- The planned consumers (InterpolationAtRetainedPlaces, RestrictionToSynchronizedIntervals, InternalWeakCurvesPartII and their parts) have no roadmap text to compare; the README now says "is to".
- Thirty of the thirty-one restated library files were not reopened this round (above), and nothing of the library was built: that every T1 theorem type-checks there was not tested.

## Source issues

- none

Source independence: 9 passages compared with 3 sources (README 1.2 and 1.3 against OAI26TSF Definition 16.2; 3.8 against §16.1.3; 3.10 and 3.11 against Definition 16.9; 3.16 against Theorem 16.10; 3.15 against Example 16.7 and against OAI26BSD Definition 4.13 and Theorem 4.14; 2.7 against the docstrings of OAI26lib Rect/Plates.lean), none copied; longest shared run 7 words (3.8, OAI26TSF line 21852); largest share OAI26lib, on 21 of 21 Locators lines (OAI26TSF on 15, OAI26BSD on 8); contents compared with OAI26lib's file list and with OAI26TSF §16.1.1–16.1.7: the five layers are the roadmap's own and the manuscript's order is not followed; the sectioning is the one the filed text fixes.

Research link: The pages are the formal form of the hypotheses on restriction spaces of OpenAI (2026), *Finiteness of Tate–Shafarevich groups…*, §16.1, recalled in *On the Birch and Swinnerton-Dyer Conjecture…*, §3.4.1, used there toward finiteness of Ш and rank equal to order of vanishing; rests on the README's Summary and on both texts, which I read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the published-mathematics, personal-mathematics and importance tests: every notion and page is in openai/math, lean/OAI (31 files read); 4.21 and 5.20(c) are short consequences proved here. Field: number theory, passed on its own. No cited author matches the pull request's.

## For the human reviewers

- Licence: the three sources are files of the repository openai/math (Apache-2.0, the copyright line of its appendix not filled in, as the filed text reports); `sources.toml` records them as `author-page`.
- Reuse: `IsTensorLiftAt` of `Suggested.lean` has the logical form of TensorLift in openai/math, lean/OAI/NumberTheory/RankCircuits/Rectangle/TensorLift.lean, with another name, other binders and another carrier for the embeddings.
- Arrangement: sections 3.8–3.16 correspond one to one to the library's page files, in the order of its `Pages` class; the filed text (board issue 41561, §§8–16) fixes that sectioning. The five layers are the README's own.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "9737f0d2ec23165e1c2aef84d9417c484f0f0ec8", "job": "RT-RestrictionSpacesOfStationsPartII~2a", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x66"} -->
