<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/45747#issuecomment-8086459370 -->
Red team round 1 pass a (claude) of fc9e974

Verdict: accepted

**Source independence:** 16 passages compared with 3 sources (README 1.2, 1.3, 1.6, 3.8–3.15 against OAI26TSF §16.1; 3.15 against OAI26BSD Definition 4.13 and Theorem 4.14; README 1.4, 3.11, 3.12, 5.19, 5.20 and the docstrings of `Suggested.lean` against the docstrings of OAI26lib), none copied; longest shared run 7 words (3.8, OAI26TSF line 21852, a list of defining properties); largest share OAI26lib, on 21 of 21 Locators lines (OAI26TSF on 15, OAI26BSD on 8); contents compared with OAI26lib's file list and with OAI26TSF §16.1.1–16.1.7: the layers are the roadmap's own and the manuscript's order is not followed; the sections are those the filed text fixes (see the last section).

**Research link:** The pages are the formal form of the hypotheses on restriction spaces of OpenAI (2026), *Finiteness of Tate–Shafarevich groups…*, §16.1, recalled in *On the Birch and Swinnerton-Dyer Conjecture…*, §3.4.1, used there toward finiteness of Ш and rank equal to order of vanishing; rests on the README's Summary and on both texts, which I read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the published-mathematics, personal-mathematics and importance tests: every notion and page is in openai/math, lean/OAI (31 files read); 4.21 and 5.20(c) are short consequences proved here. Field: number theory, passed on its own. No cited author matches the pull request's.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

No finding (P1 or P2). Four small corrections and two format notes follow; none blocks. Every page clause was compared with the formal library's class it restates, every Check was recomputed, and every supplier citation was opened.

## C01 — The product of two tensor units (`IsTensorUnitAt.mul`) follows from two library lemmas, so in `Suggested.lean` it tests nothing

`Suggested.lean` is the acceptance test, and this declaration asks an implementer for one term. With the file's own definitions the proof is the pair of `fun S h => S.mul_mem (hf.1 S h) (hg.1 S h)` (Mathlib `Subring.mul_mem`) and, for each σ and v, `map_mul` and `norm_mul` with the two hypotheses `‖v (f σ)‖ = 1` and `‖v (g σ)‖ = 1`. I read this off the definitions at lines 56–62 of `Suggested.lean`; I did not elaborate it. The source library proves the first half in exactly one line (OAI26lib Rect/TensorLift.lean, TensorLift.mul). Clause 4.21(a), `IsTensorLiftAt.norm_le_one`, is different: it needs the subring of integral maps to be built, and stays.

Delete `IsTensorUnitAt.mul` from `Suggested.lean`. The README keeps 4.21(b) as a statement; its name in code font at 4.21(b) (line 597), in the Conventions bullet "Formal statements" (line 47) and in the module docstring then goes too.

## C02 — Four families of consumers, one of them also named as an owner, exist only as filed targets

A reader who looks for RestrictionSpacesOfStationsPartV, InterpolationAtRetainedPlaces (and its Parts II–V), RestrictionToSynchronizedIntervals (and its Parts II–VIII) or InternalWeakCurvesPartII finds no text: each is a folder on the board with a filed target and no design, none is in the merge order, on main or an open pull request. Yet "Downstream consumers" (lines 687–691) says that they "use" and "prove" things, and "Scope and ownership" (line 711) leaves lands, volumes and berths "to RestrictionSpacesOfStationsPartV". Parts III and VI, by contrast, are open and do cite this roadmap by the numbering used here (their supplier contracts name §§1.1–5.20 as this README has them).

Say of these four families that they are planned ("is to use", as RestrictionSpacesOfStationsPartIV writes of this roadmap), and in the Scope line that lands, volumes and berths are outside this roadmap and planned for RestrictionSpacesOfStationsPartV.

## C03 — The first Check of 1.6 computes with n = 4, which is not the n of a station

"Words with other meanings" (line 39) says that n is always the parameter of z, and the route of 1.2(c) shows that this n lies above every standard power of v(sharp). So the Check "for the standard stamp with band (1, 2), thickness 1 and n = 4" (line 216) is not an instance of 1.6(c) as stated, and a reader cannot tell which object it computes on. The arithmetic is right (thickness min(1, 2/4) = 1/2, order ⌈4·1/2⌉ = 2 = min(4, 2); at i = 0 thickness 1/4 and order 1), and it is the notch of a standard stamp at a standard n, of which 1.6(c) is the transfer (OAI26lib Rect/Notch.lean, Stamp.notch, with n and i in ℕ).

Add that clause: "for a standard stamp and a standard n = 4, whose notch 1.6(c) transfers".

## C04 — 4.21 and RestrictionSpacesOfStationsPartIV §0.23 each say that the tensor lifts belong in the other roadmap

4.21 opens (line 591) by saying that it belongs in RestrictionSpacesOfStationsPartIV Layer 0, beside the tensor lifts of §0.23. At its open head, §0.23 of that roadmap opens by saying that it "belongs in RestrictionSpacesOfStationsPartII … and is stated here". Each statement has one text and one owner, so nothing is stated twice; but a reader who follows both sentences goes round in a circle. The sentence of 4.21 would read true from both sides as "this section belongs beside the tensor lifts and tensor units, which RestrictionSpacesOfStationsPartIV §0.23 states in its Layer 0, and is stated here".

## N01 — The manifest's locator for OAI26TSF differs from the README's in two places

`sources.toml` has "Definitions 16.1–16.2 (p. 437)" and "Definitions 16.4–16.6"; the README cites Definition 16.2 at pp. 437–438 (it does run onto p. 438, OAI26TSF line 21839) and cites 16.4 and 16.6 only.

## N02 — The letter h has three meanings and "Words with other meanings" fixes none

h is the scale of the parameters (Standing notation; 3.16(a)), an element moderate at G in 3.11(19)–(20), 3.14(12)–(13) and 5.19(c)(1), and the exponent of a universal order in 4.18. One line beside those for B, q, u and n would do.

## Headline theorems

From the Summary: crops of free bars (1.5(b), (c)); wraps (5.20(b), (c)); factories (3.16(b)); tensor lifts are integral (4.21). The first three need length categories at a scale, rolling actions and free bars, and for factories station parameters and gauges; none of these carriers is in the pinned Mathlib or Tau Ceti, and the module docstring names all three with what each lacks. 4.21(a) is stated. No statable headline is absent, and none is forced through a stand-in.

## Suggested.lean: every declaration

No `variable` block; every binder is in the declaration's own signature. The elaborated types agree with the signatures as written (five declarations, none lost a binder). `K ≃ₐ[ℚ] K` needs only the scalar action of ℚ that every field carries (Mathlib `AlgEquiv` asks `[SMul R A]`), so the statements are typed for every field, as the README says.

| declaration | context | README | instances and values | result |
| --- | --- | --- | --- | --- |
| `tensorLiftGenerators` (def) | p : ℕ, `Fact p.Prime`, K a field | T_p(K) of 4.18(a) and 4.21 | K = ℚ, p = 3: a = 2 gives ‖2‖ = 1 ≤ 1, in; a = 1/3 gives ‖1/3‖ = 3, out. K = 𝔽₃: no ring map to ℂ_3, every constant is in | agrees with RestrictionSpacesOfStationsPartIV §0.23 and with OAI26lib TensorLift (the same condition on every subring) |
| `IsTensorLiftAt` (def) | same | tensor lift at p | K = ℚ, p = 3: 3 = 1 + 1 + 1 is a lift; 1/3 is not (by `norm_le_one`, ‖1/3‖ = 3 > 1) | real body, no sorry |
| `IsTensorUnitAt` (def) | same | tensor unit at p | K = ℚ, p = 3: ‖2‖ = ‖5‖ = 1 units; ‖3‖ = 1/3 not a unit | real body |
| `IsTensorLiftAt.norm_le_one` | same; σ and v explicit | 4.21(a) | the maps with ‖v(f σ)‖ ≤ 1 for all σ, v: contain 0 and 1; sums by `PadicComplex.isNonarchimedean`; products by `norm_mul`; contain σ ↦ σ⁻¹(a) since v∘σ⁻¹ is a ring map. K = 𝔽₃: vacuous. K = ℚ(i), p = 5: (1, 0) is a lift with values 1, 0, both of norm ≤ 1 | true as typed, at the README's generality |
| `IsTensorUnitAt.mul` | same | 4.21(b) | 2·5 = 10, ‖10‖₃ = 1; 2·3 = 6 with ‖6‖₃ = 1/3 shows both hypotheses are used | true; C01 |

## README targets: the adversarial pass

| statement | instances tried | values on each side | result |
| --- | --- | --- | --- |
| 1.1(b), (c), Checks | slot (1, 2), t = 1; t = 2·slotCap; loft with roomy on and off | b = 2 ≤ v(u) < slotCap, μ = log 2 < floorWide; 2·slotCap > slotCap, not live; loft moderate at bigger, not at basic | holds |
| 1.2(c) sums | A = A′ = 1 | rowHt(2) = log 2 ≤ 0 + 1, so ht ≤ max + 1/n; 1/n tiny at v(sharp) since T⁴ ≺ n | holds |
| 1.2(c) scalars | c = 1/2, c = 2, c = 0 | logHouse is log⁺, so ht(scalar 1/2) = 0 ≤ 0; price(scalar 1/2) = log 2/n (b = 2 clears; every clearing b has house ≥ 2); logHouse(0) = 0 | holds; the Check is right |
| 1.2(d) step | x = log p/(2n), x = −1, x = 0 | step 1, fare log p/n ∈ [x, x + log p/n]; step 0, fare 0 ≥ −1 and ≤ max(x, 0) + log p/n; step 0 | holds |
| 1.3(b) | ℚ(i), kit (1, i), cost 0; x = 1 + i | surcharge = log 2 + 1 ≈ 1.6931; √2 ≤ 2e ≈ 5.44; coordinates 1 ≤ e^2.0397 ≈ 7.69 | holds |
| 1.4(c) | (ℤ/p⁴)^m, B = 2 | film (ℤ/p³)^m, window (ℤ/p²)^m, lengths 4m, 3m, 2m = B·m | holds |
| 1.5(b), (c) | (ℤ/p³)² at (1, 2); ℤ/p³ at (2, 2); ℤ/p² → ℤ/p³ | (ℤ/p²)²; ℤ/p of length 1 ≠ 2; 1 ↦ p ≡ 0 mod p | holds; both hypotheses needed |
| 1.6(c) | t = 1, n = 4, i = 2, 0 | orders 2 and 1; thickness never 0 | holds (C03 on the label) |
| 2.7 | count of operations against the library's structure | 3 + 4 + 4 + 3 + 6 + 5 + 2 = 27 fields, 26 legality fields | agrees |
| 3.8–3.15 | each clause against the field of the library's class | 9, 13, 12, 23, 14 + 1, 1 (+ 2 of the price page), 13, 12 clauses; hypotheses, order of composition and constants equal | agrees, clause by clause |
| 3.9 Checks | I a point; I empty; unit = 0; x = −1 | unit·min(res μ, res μ) = dim X(s); 0 = unit·min(res x, 0); 0 = 0; −1 ≠ 0 at unit = 1 | holds |
| 3.10 Check | integral permit on all twelve clauses | exponents: (9) −e + e = 0; (11) sepBill ≥ 0; (12) ratioBill ≥ 0; (4) p^(sm−sm″)AA′ factors | all twelve hold |
| 3.10 Check | ℚ(i), p = 2 | diffLog = 2·log 2/2 = log 2, ⌈1⌉ = 1, sepBill = 2·ord(s) | holds |
| 3.11 Check | twist(canon, e), e ≥ 0 | cost = −unit·res(fare·ν); range dimension B·unit·res μ − unit·res(fare·ν) ≤ B·unit·res μ, by ν ≤ μ/a and fare/a < bar | holds |
| 3.12 Checks | m = unwind(p, j, canon), p = q and p ≠ q | (3B/2)M + c − c = (3B/2)M = dim Im_(B/2) of a bar of length 2B, mass M; poured slot: dim T − (dim T − B·M) = B·M | holds |
| 3.13 | A = vert 1; menu {2, 3} | htB = logSize(bookingNum); booking·log 6/n ∈ [floorWide·log 6, floorWide·log 6 + log 6/n) | holds |
| 3.14 Checks | b = a, b = a·p, x = s.t·log p | mass 0; mass unit·res x; mass unit·res(s.t·ℓ_s) = unit·res μ_s | holds |
| 3.15 Checks | bands (1, 2), (2, 4), t = 1, p = 2 | ν_t = 1/4, dimension unit·res(log 2/4) ≈ 0.1733·unit; c₂ = 0, c₁μ_s = (log 2)² ≈ 0.4805 | holds |
| 3.16 Check | zero liner, unit = 0, against all 98 clauses | every dimension 0 = unit·(…); 3.12(2): zone of the kernel ⊥ = red₂(p, ⊥); 3.11(18) by the choice Y = Vy(μ_s, p) | all hold; 9+13+12+23+14+1+1+13+12 = 98 |
| 4.17 | i = 0, i = ord(s) | Y(notch(s, 0)) of mass 0, tail = Y; notch = s, tail = ⊥ | holds |
| 4.18 Checks | k = (1, 0); k = (2, 1, 0) | [[ξ − 1, 0], [0, 0]], not in (x − 1)² over ℤ[x, x⁻¹]; (ξ − 1)² | holds |
| 4.21 Checks | ℚ at 3; 𝔽₃ at 3 | ‖3‖ = 1/3, ‖1/3‖ = 3; constant 0 is a unit | holds |
| 5.19 Checks | band (1/bar, 2/bar), t = 1; U = ⊥ | 1/a = bar ≤ bar², b = 2/bar ≤ slotCap, bar > slotCap; onMiddle(⊥) = ⊥ | holds |
| 5.20(c) (stated here) | route reread; ℤ/p³ with B = 1; ℤ/p² with B = 2; B = 0 | Ker_t(X) = Im_(B′−t)(X) ≤ Im_B(X) ≤ S for t ≤ B since B′ − t ≥ B; dim ρ_t π(D) = (dim D − tm) − (dim D − Bm) = (B − t)m; ℤ/p free (1, 1); 0 not free (2, 1); Z = 0 | holds; 2B ≤ B′ needed |

## Supplier citations of the changed sections

Every section is new, so every *Needs:* citation of another roadmap is listed: 128 rows. RestrictionSpacesOfStations, RestrictionSpacesOfStationsPartIV and PressureLawsAndTaggedPacketsPartIII were read at the heads of their open pull requests; HyperfiniteLengthCategories and its Parts II and III are neither on main nor open, and were read in their designs on the board (`packages/<name>/design/README.md`). All six are earlier in the merge order.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | RestrictionSpacesOfStations §1.6 | open head of RestrictionSpacesOfStations | yes | stamps, slots (t > 0, b ≤ 2a), order, μ, ν, self, apart, cells; ν ≤ μ/a in (b) |
| 1.1 | RestrictionSpacesOfStations §1.7 | open head of RestrictionSpacesOfStations | yes | settings (c): n > 0, T⁴ ≺ n, u < r; fit (d); mat |
| 1.1 | HyperfiniteLengthCategoriesPartII 1.1 | board design | yes | (a) ≼, ≺, ≤ₐ, =ₐ |
| 1.1 | HyperfiniteLengthCategoriesPartII 1.2 | board design | yes | (b) scales, of, v ≥ 2; (c) order; (d) moderate and tiny |
| 1.1 | HyperfiniteLengthCategoriesPartII 1.4 | board design | yes | (b) mid with both ≺ relations |
| 1.2 | RestrictionSpacesOfStations §1.1 | open head of RestrictionSpacesOfStations | yes | rowHt and logHouse as log⁺, laws (a)–(b) |
| 1.2 | RestrictionSpacesOfStations §1.2 | open head of RestrictionSpacesOfStations | yes | clearing, commonPrice, rowPrice ≤ rowHt on integral matrices |
| 1.2 | RestrictionSpacesOfStations §1.5 | open head of RestrictionSpacesOfStations | yes | station fields, transferred sizes, log p > 0 in (b) |
| 1.2 | RestrictionSpacesOfStations §1.7 | open head of RestrictionSpacesOfStations | yes | settings (c): n > 0, T⁴ ≺ n, u < r; fit (d); mat |
| 1.2 | HyperfiniteLengthCategories 2.5 | board design | yes | transfer |
| 1.2 | HyperfiniteLengthCategories 3.7 | board design | yes | hyper arithmetic |
| 1.2 | HyperfiniteLengthCategoriesPartII 1.1 | board design | yes | (a) ≼, ≺, ≤ₐ, =ₐ |
| 1.2 | HyperfiniteLengthCategoriesPartII 1.2 | board design | yes | (b) scales, of, v ≥ 2; (c) order; (d) moderate and tiny |
| 1.2 | PressureLawsAndTaggedPacketsPartIII Conventions | open head of PressureLawsAndTaggedPacketsPartIII | yes | Frobenius at v, Frob_v, diffLog = v_p(disc K)·log p/n_K |
| 1.2 | PressureLawsAndTaggedPacketsPartIII §3.6 | open head of PressureLawsAndTaggedPacketsPartIII | yes | (a) a Frobenius at v exists for K Galois |
| 1.3 | RestrictionSpacesOfStations §1.1 | open head of RestrictionSpacesOfStations | yes | rowHt and logHouse as log⁺, laws (a)–(b) |
| 1.3 | RestrictionSpacesOfStations §1.20 | open head of RestrictionSpacesOfStations | yes | row-sum size N |
| 1.3 | RestrictionSpacesOfStations §1.21 | open head of RestrictionSpacesOfStations | yes | coordinates against conjugates |
| 1.3 | RestrictionSpacesOfStations §1.4 | open head of RestrictionSpacesOfStations | yes | kits and the bounds (a), constants n_K·e^cost and 2 |
| 1.3 | RestrictionSpacesOfStations §1.5 | open head of RestrictionSpacesOfStations | yes | station fields, transferred sizes, log p > 0 in (b) |
| 1.3 | RestrictionSpacesOfStations §1.7 | open head of RestrictionSpacesOfStations | yes | settings (c): n > 0, T⁴ ≺ n, u < r; fit (d); mat |
| 1.3 | HyperfiniteLengthCategories 2.5 | board design | yes | transfer |
| 1.4 | RestrictionSpacesOfStations §1.7 | open head of RestrictionSpacesOfStations | yes | settings (c): n > 0, T⁴ ≺ n, u < r; fit (d); mat |
| 1.4 | RestrictionSpacesOfStations §2.10 | open head of RestrictionSpacesOfStations | yes | (d) quotient by a free sub-bar; (f) X/Im_t free (t, m) |
| 1.4 | RestrictionSpacesOfStations §2.8 | open head of RestrictionSpacesOfStations | yes | rolls; (c) Galois connection, (d) antitony, (e) maps commute |
| 1.4 | RestrictionSpacesOfStations §2.9 | open head of RestrictionSpacesOfStations | yes | free bars; (a) Ker_t = Im_(B−t), U ⊓ Im_t = ρ_t U; criterion (d) |
| 1.4 | RestrictionSpacesOfStations §5.17 | open head of RestrictionSpacesOfStations | yes | reduction data (a), gauges with δ ≥ 0 (b) |
| 1.4 | RestrictionSpacesOfStations §5.18 | open head of RestrictionSpacesOfStations | yes | (a) red_p(0) = 0, monotone |
| 1.4 | HyperfiniteLengthCategoriesPartII 1.2 | board design | yes | (b) scales, of, v ≥ 2; (c) order; (d) moderate and tiny |
| 1.4 | HyperfiniteLengthCategoriesPartII 2.6 | board design | yes | R_G, val, res |
| 1.4 | HyperfiniteLengthCategoriesPartIII 1.2 | board design | yes | signatures |
| 1.4 | HyperfiniteLengthCategoriesPartIII 2.4 | board design | yes | length categories |
| 1.4 | HyperfiniteLengthCategoriesPartIII 3.14 | board design | yes | (a) subobjects as objects, quotients, projections |
| 1.4 | HyperfiniteLengthCategoriesPartIII 3.9 | board design | yes | objects, subobjects, (c) dim U = dim zone − dim den, (d) hull |
| 1.5 | RestrictionSpacesOfStations §2.10 | open head of RestrictionSpacesOfStations | yes | (d) quotient by a free sub-bar; (f) X/Im_t free (t, m) |
| 1.5 | RestrictionSpacesOfStations §2.8 | open head of RestrictionSpacesOfStations | yes | rolls; (c) Galois connection, (d) antitony, (e) maps commute |
| 1.5 | RestrictionSpacesOfStations §2.9 | open head of RestrictionSpacesOfStations | yes | free bars; (a) Ker_t = Im_(B−t), U ⊓ Im_t = ρ_t U; criterion (d) |
| 1.5 | HyperfiniteLengthCategoriesPartIII 3.12 | board design | yes | maps, images, kernels; (c) rank–nullity |
| 1.5 | HyperfiniteLengthCategoriesPartIII 3.13 | board design | yes | injective, surjective, bijective |
| 1.5 | HyperfiniteLengthCategoriesPartIII 3.14 | board design | yes | (a) subobjects as objects, quotients, projections |
| 1.6 | RestrictionSpacesOfStationsPartIV §0.23 | open head of RestrictionSpacesOfStationsPartIV | yes | lattice modes, T_p(K), tensor lifts and units, universal orders; (a) the subring |
| 1.6 | RestrictionSpacesOfStations §1.6 | open head of RestrictionSpacesOfStations | yes | stamps, slots (t > 0, b ≤ 2a), order, μ, ν, self, apart, cells; ν ≤ μ/a in (b) |
| 1.6 | RestrictionSpacesOfStations §1.7 | open head of RestrictionSpacesOfStations | yes | settings (c): n > 0, T⁴ ≺ n, u < r; fit (d); mat |
| 1.6 | HyperfiniteLengthCategories 2.5 | board design | yes | transfer |
| 1.6 | HyperfiniteLengthCategoriesPartII 1.2 | board design | yes | (b) scales, of, v ≥ 2; (c) order; (d) moderate and tiny |
| 1.6 | HyperfiniteLengthCategoriesPartII 2.6 | board design | yes | R_G, val, res |
| 2.7 | RestrictionSpacesOfStations §1.5 | open head of RestrictionSpacesOfStations | yes | station fields, transferred sizes, log p > 0 in (b) |
| 2.7 | RestrictionSpacesOfStations §1.6 | open head of RestrictionSpacesOfStations | yes | stamps, slots (t > 0, b ≤ 2a), order, μ, ν, self, apart, cells; ν ≤ μ/a in (b) |
| 2.7 | RestrictionSpacesOfStations §3.11 | open head of RestrictionSpacesOfStations | yes | radial views, slice, "on [a, b]" |
| 2.7 | HyperfiniteLengthCategories 3.6 | board design | yes | internal maps and predicates |
| 2.7 | HyperfiniteLengthCategories 4.9 | board design | yes | legal families |
| 2.7 | HyperfiniteLengthCategoriesPartIII 3.12 | board design | yes | maps, images, kernels; (c) rank–nullity |
| 2.7 | HyperfiniteLengthCategoriesPartIII 3.9 | board design | yes | objects, subobjects, (c) dim U = dim zone − dim den, (d) hull |
| 3.8 | RestrictionSpacesOfStations §5.17 | open head of RestrictionSpacesOfStations | yes | reduction data (a), gauges with δ ≥ 0 (b) |
| 3.8 | HyperfiniteLengthCategoriesPartII 1.1 | board design | yes | (a) ≼, ≺, ≤ₐ, =ₐ |
| 3.8 | HyperfiniteLengthCategoriesPartII 2.6 | board design | yes | R_G, val, res |
| 3.8 | HyperfiniteLengthCategoriesPartIII 3.10 | board design | yes | (a) descending arrows; products |
| 3.8 | HyperfiniteLengthCategoriesPartIII 3.12 | board design | yes | maps, images, kernels; (c) rank–nullity |
| 3.8 | HyperfiniteLengthCategoriesPartIII 3.13 | board design | yes | injective, surjective, bijective |
| 3.9 | RestrictionSpacesOfStations §1.6 | open head of RestrictionSpacesOfStations | yes | stamps, slots (t > 0, b ≤ 2a), order, μ, ν, self, apart, cells; ν ≤ μ/a in (b) |
| 3.9 | RestrictionSpacesOfStations §3.11 | open head of RestrictionSpacesOfStations | yes | radial views, slice, "on [a, b]" |
| 3.9 | HyperfiniteLengthCategoriesPartII 2.7 | board design | yes | (d) small types |
| 3.9 | HyperfiniteLengthCategoriesPartII 4.12 | board design | yes | residue sums, light sets |
| 3.9 | HyperfiniteLengthCategoriesPartIII 3.12 | board design | yes | maps, images, kernels; (c) rank–nullity |
| 3.9 | HyperfiniteLengthCategoriesPartIII 3.13 | board design | yes | injective, surjective, bijective |
| 3.9 | HyperfiniteLengthCategoriesPartIII 4.15 | board design | yes | (c) tuples of maps into a hyperfinite product |
| 3.10 | RestrictionSpacesOfStations §1.6 | open head of RestrictionSpacesOfStations | yes | stamps, slots (t > 0, b ≤ 2a), order, μ, ν, self, apart, cells; ν ≤ μ/a in (b) |
| 3.10 | PressureLawsAndTaggedPacketsPartIII Conventions | open head of PressureLawsAndTaggedPacketsPartIII | yes | Frobenius at v, Frob_v, diffLog = v_p(disc K)·log p/n_K |
| 3.11 | RestrictionSpacesOfStations §1.6 | open head of RestrictionSpacesOfStations | yes | stamps, slots (t > 0, b ≤ 2a), order, μ, ν, self, apart, cells; ν ≤ μ/a in (b) |
| 3.11 | RestrictionSpacesOfStations §2.8 | open head of RestrictionSpacesOfStations | yes | rolls; (c) Galois connection, (d) antitony, (e) maps commute |
| 3.11 | RestrictionSpacesOfStations §2.9 | open head of RestrictionSpacesOfStations | yes | free bars; (a) Ker_t = Im_(B−t), U ⊓ Im_t = ρ_t U; criterion (d) |
| 3.11 | RestrictionSpacesOfStations §3.11 | open head of RestrictionSpacesOfStations | yes | radial views, slice, "on [a, b]" |
| 3.11 | HyperfiniteLengthCategoriesPartII 1.1 | board design | yes | (a) ≼, ≺, ≤ₐ, =ₐ |
| 3.11 | HyperfiniteLengthCategoriesPartII 1.2 | board design | yes | (b) scales, of, v ≥ 2; (c) order; (d) moderate and tiny |
| 3.11 | HyperfiniteLengthCategoriesPartII 2.6 | board design | yes | R_G, val, res |
| 3.11 | HyperfiniteLengthCategoriesPartIII 3.12 | board design | yes | maps, images, kernels; (c) rank–nullity |
| 3.11 | HyperfiniteLengthCategoriesPartIII 3.13 | board design | yes | injective, surjective, bijective |
| 3.12 | RestrictionSpacesOfStations §1.6 | open head of RestrictionSpacesOfStations | yes | stamps, slots (t > 0, b ≤ 2a), order, μ, ν, self, apart, cells; ν ≤ μ/a in (b) |
| 3.12 | RestrictionSpacesOfStations §2.8 | open head of RestrictionSpacesOfStations | yes | rolls; (c) Galois connection, (d) antitony, (e) maps commute |
| 3.12 | RestrictionSpacesOfStations §2.9 | open head of RestrictionSpacesOfStations | yes | free bars; (a) Ker_t = Im_(B−t), U ⊓ Im_t = ρ_t U; criterion (d) |
| 3.12 | RestrictionSpacesOfStations §5.17 | open head of RestrictionSpacesOfStations | yes | reduction data (a), gauges with δ ≥ 0 (b) |
| 3.12 | HyperfiniteLengthCategoriesPartIII 3.12 | board design | yes | maps, images, kernels; (c) rank–nullity |
| 3.12 | HyperfiniteLengthCategoriesPartIII 3.14 | board design | yes | (a) subobjects as objects, quotients, projections |
| 3.12 | HyperfiniteLengthCategoriesPartIII 3.9 | board design | yes | objects, subobjects, (c) dim U = dim zone − dim den, (d) hull |
| 3.13 | RestrictionSpacesOfStations §1.6 | open head of RestrictionSpacesOfStations | yes | stamps, slots (t > 0, b ≤ 2a), order, μ, ν, self, apart, cells; ν ≤ μ/a in (b) |
| 3.13 | RestrictionSpacesOfStations §1.7 | open head of RestrictionSpacesOfStations | yes | settings (c): n > 0, T⁴ ≺ n, u < r; fit (d); mat |
| 3.13 | RestrictionSpacesOfStations §5.17 | open head of RestrictionSpacesOfStations | yes | reduction data (a), gauges with δ ≥ 0 (b) |
| 3.13 | HyperfiniteLengthCategoriesPartIII 2.6 | board design | yes | zones |
| 3.13 | HyperfiniteLengthCategoriesPartIII 3.10 | board design | yes | (a) descending arrows; products |
| 3.13 | HyperfiniteLengthCategoriesPartIII 3.12 | board design | yes | maps, images, kernels; (c) rank–nullity |
| 3.13 | HyperfiniteLengthCategoriesPartIII 3.14 | board design | yes | (a) subobjects as objects, quotients, projections |
| 3.13 | HyperfiniteLengthCategoriesPartIII 3.9 | board design | yes | objects, subobjects, (c) dim U = dim zone − dim den, (d) hull |
| 3.14 | RestrictionSpacesOfStations §1.6 | open head of RestrictionSpacesOfStations | yes | stamps, slots (t > 0, b ≤ 2a), order, μ, ν, self, apart, cells; ν ≤ μ/a in (b) |
| 3.14 | RestrictionSpacesOfStations §2.8 | open head of RestrictionSpacesOfStations | yes | rolls; (c) Galois connection, (d) antitony, (e) maps commute |
| 3.14 | RestrictionSpacesOfStations §2.9 | open head of RestrictionSpacesOfStations | yes | free bars; (a) Ker_t = Im_(B−t), U ⊓ Im_t = ρ_t U; criterion (d) |
| 3.14 | RestrictionSpacesOfStations §3.11 | open head of RestrictionSpacesOfStations | yes | radial views, slice, "on [a, b]" |
| 3.14 | HyperfiniteLengthCategoriesPartII 1.1 | board design | yes | (a) ≼, ≺, ≤ₐ, =ₐ |
| 3.14 | HyperfiniteLengthCategoriesPartII 1.2 | board design | yes | (b) scales, of, v ≥ 2; (c) order; (d) moderate and tiny |
| 3.14 | HyperfiniteLengthCategoriesPartIII 3.12 | board design | yes | maps, images, kernels; (c) rank–nullity |
| 3.15 | RestrictionSpacesOfStations §1.6 | open head of RestrictionSpacesOfStations | yes | stamps, slots (t > 0, b ≤ 2a), order, μ, ν, self, apart, cells; ν ≤ μ/a in (b) |
| 3.15 | RestrictionSpacesOfStations §2.8 | open head of RestrictionSpacesOfStations | yes | rolls; (c) Galois connection, (d) antitony, (e) maps commute |
| 3.15 | RestrictionSpacesOfStations §2.9 | open head of RestrictionSpacesOfStations | yes | free bars; (a) Ker_t = Im_(B−t), U ⊓ Im_t = ρ_t U; criterion (d) |
| 3.15 | HyperfiniteLengthCategoriesPartIII 3.12 | board design | yes | maps, images, kernels; (c) rank–nullity |
| 3.15 | HyperfiniteLengthCategoriesPartIII 3.13 | board design | yes | injective, surjective, bijective |
| 3.16 | RestrictionSpacesOfStations §5.17 | open head of RestrictionSpacesOfStations | yes | reduction data (a), gauges with δ ≥ 0 (b) |
| 3.16 | RestrictionSpacesOfStations §5.18 | open head of RestrictionSpacesOfStations | yes | (a) red_p(0) = 0, monotone |
| 3.16 | RestrictionSpacesOfStations §5.19 | open head of RestrictionSpacesOfStations | yes | (a) ht(0) = 0 |
| 3.16 | HyperfiniteLengthCategoriesPartII 1.1 | board design | yes | (a) ≼, ≺, ≤ₐ, =ₐ |
| 3.16 | HyperfiniteLengthCategoriesPartII 2.6 | board design | yes | R_G, val, res |
| 3.16 | HyperfiniteLengthCategoriesPartIII 3.9 | board design | yes | objects, subobjects, (c) dim U = dim zone − dim den, (d) hull |
| 4.17 | HyperfiniteLengthCategoriesPartIII 3.12 | board design | yes | maps, images, kernels; (c) rank–nullity |
| 4.18 | RestrictionSpacesOfStationsPartIV §0.23 | open head of RestrictionSpacesOfStationsPartIV | yes | lattice modes, T_p(K), tensor lifts and units, universal orders; (a) the subring |
| 4.18 | HyperfiniteLengthCategories 2.5 | board design | yes | transfer |
| 4.18 | HyperfiniteLengthCategories 3.6 | board design | yes | internal maps and predicates |
| 4.18 | HyperfiniteLengthCategoriesPartIII 3.12 | board design | yes | maps, images, kernels; (c) rank–nullity |
| 4.18 | HyperfiniteLengthCategoriesPartIII 3.13 | board design | yes | injective, surjective, bijective |
| 4.21 | RestrictionSpacesOfStationsPartIV §0.23 | open head of RestrictionSpacesOfStationsPartIV | yes | lattice modes, T_p(K), tensor lifts and units, universal orders; (a) the subring |
| 5.19 | RestrictionSpacesOfStations §1.6 | open head of RestrictionSpacesOfStations | yes | stamps, slots (t > 0, b ≤ 2a), order, μ, ν, self, apart, cells; ν ≤ μ/a in (b) |
| 5.19 | RestrictionSpacesOfStations §2.8 | open head of RestrictionSpacesOfStations | yes | rolls; (c) Galois connection, (d) antitony, (e) maps commute |
| 5.19 | RestrictionSpacesOfStations §5.17 | open head of RestrictionSpacesOfStations | yes | reduction data (a), gauges with δ ≥ 0 (b) |
| 5.19 | HyperfiniteLengthCategoriesPartIII 3.12 | board design | yes | maps, images, kernels; (c) rank–nullity |
| 5.19 | HyperfiniteLengthCategoriesPartIII 3.14 | board design | yes | (a) subobjects as objects, quotients, projections |
| 5.19 | HyperfiniteLengthCategoriesPartIII 3.9 | board design | yes | objects, subobjects, (c) dim U = dim zone − dim den, (d) hull |
| 5.20 | RestrictionSpacesOfStations §2.10 | open head of RestrictionSpacesOfStations | yes | (d) quotient by a free sub-bar; (f) X/Im_t free (t, m) |
| 5.20 | RestrictionSpacesOfStations §2.8 | open head of RestrictionSpacesOfStations | yes | rolls; (c) Galois connection, (d) antitony, (e) maps commute |
| 5.20 | RestrictionSpacesOfStations §2.9 | open head of RestrictionSpacesOfStations | yes | free bars; (a) Ker_t = Im_(B−t), U ⊓ Im_t = ρ_t U; criterion (d) |
| 5.20 | HyperfiniteLengthCategoriesPartIII 3.12 | board design | yes | maps, images, kernels; (c) rank–nullity |
| 5.20 | HyperfiniteLengthCategoriesPartIII 3.14 | board design | yes | (a) subobjects as objects, quotients, projections |

## Dependency check

    depcheck: 146 roadmaps, 746 edges, 0 problem(s)

## Section check

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: RestrictionSpacesOfStations (at 6d21986); PressureLawsAndTaggedPacketsPartIII (at 2c122f3); RestrictionSpacesOfStationsPartIV (at e5203eb)
    sections: 0 finding(s) against e86894938a55 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

The check cannot read the three HyperfiniteLengthCategories roadmaps, which no pull request carries yet; their ids were checked by hand against the designs (table above). The form of those citations (full name before each id, no section sign) was settled by the last repair with its reasons, and I do not raise it again: its reason stands, since a signed citation of a roadmap the content tree cannot resolve is refused.

## Verified sound

- Declarations read: 5 of 5, with the elaborated types compared. No `set_option`, no sorry'd data, no `lemma`, `theorem` only; imports are two Mathlib modules that exist at the pin.
- Targets read: 21 sections of 21, every line of the README and of `Suggested.lean`.
- Formal library: all 31 restated files of OAI26lib opened. The nine page classes, the price page, the plus page, the air page and the gauge law were compared field by field with the README's clauses (98 + 2 + 3 + 9 + 2); hypotheses, quantifier order, direction of each composite and every constant agree. Every declaration name on the 21 Locators lines is in the file named (scripted, five names with subscripts or primes by hand). None of the 31 files contains `sorry`, an `axiom` or `native_decide`.
- Manuscript locators verified, with printed page: 13 of OAI26TSF (§16.1, Definitions 16.1–16.4, 16.6, 16.8, 16.9, Example 16.7, §§16.1.3, 16.1.5, 16.1.6, Theorem 16.10) and 11 of OAI26BSD (§§3.4.1, 3.4.4, Definitions 3.30–3.33, 3.35, 3.81, 4.13, Theorems 3.34, 4.14). Each comparison sentence was read against the text; all support what is said (for instance the node length of Example 16.7 against 3.15(3), the bridge depth of OAI26BSD Definition 4.13 against 3.15(7), the slack of Definition 16.9 against 3.11(19)–(20)).
- Checks tested: 50 of 50, and the five conventions with witnesses; all true, none vacuous. The Checks of 1.5, 3.9, 4.21 and 5.20 are negative controls that do fail without the hypothesis they test.
- Sibling citations checked: 128 of 128 (table). The sections of RestrictionSpacesOfStationsPartVI named in Scope (1.2, 1.4, 5.31) and of PressureLawsAndTaggedPacketsPartIII (3.7, 3.8) exist with the subjects given. The open Parts III and VI cite this roadmap by the ids it has.
- Mathlib at the pin: `Subring.closure`, `Subring.mem_closure`, `PadicComplex`, `PadicComplex.isNonarchimedean`, `norm_mul`, `Matrix.diagonal`, `Int.castRingHom`, `Nat.le_ceil`, `Nat.ceil_lt_add_one` (for 0 ≤ a), `Nat.ceil_mono`, `Nat.ceil_natCast`, `Module.Basis.equivFun`: all present with the meaning the contracts give.
- Ownership: no roadmap on main, open, or on the board states 4.21 or 5.20(c); RestrictionSpacesOfStationsPartIV 5.20(d) (tensor lifts lie in the cable) is another statement. No other `Suggested.lean` declares the three definitions' names. The one section added beyond the suppliers, 4.21, is stated here because its home is still a pull request, with the sentence the rule asks for (C04 on its wording); `additions.json` records it under this roadmap, with no unit file.
- Policy: no pull-request number, process narrative, machine path or library line number in the README or the Lean file; every section has locators and a *Needs:* line; the pull request changes only this package's folder.
- The filed text (board issue 41561) was compared section by section, with its Scope and notation paragraphs. §18(a) is carried as a citation of RestrictionSpacesOfStationsPartIV §0.23, which differs from the filed wording only in the name of the label type and in asking the test rings in the lowest universe, with the reduction to that case written there and in the third Check of 4.18. The filed need of §3 on the roadmap on linear forms in logarithms follows that text to RestrictionSpacesOfStations 1.20 and 1.21, where the board placed it. No earlier report has a `corrected:` row.

Filed text: 20 sections compared; departures: none

## Not verifiable

- The three HyperfiniteLengthCategories roadmaps exist only as designs on the board; the cited ids were read there, and may move when their packages are written.
- GlobalAndLocalRegistersPartII, whose "motor" the README distinguishes from its own, exists only as a filed target (the word does occur there); the planned consumers of C02 have no text to compare.
- No Lean was run in this pass; the proof term of C01 was read, not elaborated.
- Whether every theorem marked T1 type-checks in the source library was not tested (nothing is built); what was checked is that each has a declaration with a closed term and that the files contain no `sorry`.

## Source issues

- none

Source independence: 16 passages compared with 3 sources (README 1.2, 1.3, 1.6, 3.8–3.15 against OAI26TSF §16.1; 3.15 against OAI26BSD Definition 4.13 and Theorem 4.14; README 1.4, 3.11, 3.12, 5.19, 5.20 and the docstrings of `Suggested.lean` against the docstrings of OAI26lib), none copied; longest shared run 7 words (3.8, OAI26TSF line 21852, a list of defining properties); largest share OAI26lib, on 21 of 21 Locators lines (OAI26TSF on 15, OAI26BSD on 8); contents compared with OAI26lib's file list and with OAI26TSF §16.1.1–16.1.7: the layers are the roadmap's own and the manuscript's order is not followed; the sections are those the filed text fixes (see the last section).

Research link: The pages are the formal form of the hypotheses on restriction spaces of OpenAI (2026), *Finiteness of Tate–Shafarevich groups…*, §16.1, recalled in *On the Birch and Swinnerton-Dyer Conjecture…*, §3.4.1, used there toward finiteness of Ш and rank equal to order of vanishing; rests on the README's Summary and on both texts, which I read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the published-mathematics, personal-mathematics and importance tests: every notion and page is in openai/math, lean/OAI (31 files read); 4.21 and 5.20(c) are short consequences proved here. Field: number theory, passed on its own. No cited author matches the pull request's.

## For the human reviewers

- Licence: the three sources are files of the repository openai/math (Apache-2.0, copyright line of the appendix not filled in, as the filed text reports); `sources.toml` records them as `author-page`.
- Reuse: `IsTensorLiftAt` and `IsTensorUnitAt` of `Suggested.lean` have the logical form of TensorLift and TensorUnit in openai/math, lean/OAI/NumberTheory/RankCircuits/Rectangle/TensorLift.lean and Gauges.lean, with other names, binders and carrier for embeddings.
- Arrangement: sections 3.8–3.16 correspond one to one to the library's page files, in the order of its `Pages` class; the filed text (board issue 41561, §§8–16) fixes that sectioning. The five layers are the README's own.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "fc9e97467e6ce3992e19c8bea31830c5dda369c3", "job": "RT-RestrictionSpacesOfStationsPartII~1a", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x26"} -->
