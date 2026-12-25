# Report: DESIGN-RestrictionSpacesOfStationsPartII

Design of **RestrictionSpacesOfStationsPartII**, Part II of the six-part family RestrictionSpacesOfStations (base: RestrictionSpacesOfStations). Deliverables:
- `packages/RestrictionSpacesOfStationsPartII/design/README.md`;
- `packages/RestrictionSpacesOfStationsPartII/design/plan.json`;
- `packages/RestrictionSpacesOfStationsPartII/sources.toml`: `cited_for` changed to the section ids; `sources check` gives 0 problems.

Results:
- **Plan validator** (`design.validate_plan`): `[]`. Design summary: 5 layers, 20 README targets (22 plan targets, with the added clauses 4.18(d) and 5.20(c) as targets of their own), 48 tests, 0 gaps.
- **Scans** (all `gates.scan_*` on the README): clean. The one hit is `scan_no_imports`, which applies to Lean files only.
- **Citation signs** (`depgraph.sign_problems`): 0 problems, with the four board designs as known suppliers.
- **Backticked names:** every one is a Mathlib declaration, each checked at the pin (list below).

## What the design covers

The design follows the triage's C1: the twenty filed sections become sections k.n, with n the filed number:
- Layer 1, widths, matrices and sections at a station: 1.1–1.6;
- Layer 2, printings and plates: 2.7;
- Layer 3, the pages: 3.8–3.16;
- Layer 4, tails, tensor units and the gauge law: 4.17–4.18;
- Layer 5, plus slots, air, drips, mounts and wraps: 5.19–5.20.

Every clause letter and every page-clause number (1)–(23) is kept. Two added clauses take the next free letter:
- 4.18(d), tensor lifts as the subring closure (triage G1);
- 5.20(c), wraps inside free bars of any length B′ ≥ 2B (triage G2).

The filed text has no letters in §7 and §13. The README gives them (a)–(b) and (a)–(c) for readability; the numbered clauses of PricePage stay (1)–(2), inside 3.13(c).

How the README is laid out:
- Each section states the filed definitions and statements in the README's own words, with the filed T1 routes written out (the inequalities among scales included).
- Locators name the library files and declarations at commit 25d68c0, not line numbers. Every file named was read through the sources cache, and none contains sorry, an axiom or native_decide.
- The comparisons with the manuscripts cite M2 and M1 by printed number and page, never by `build/main.tex` lines.
- Each layer ends with `### Examples` and `### Dependencies`.
- The overview opens with the filed end goal (the three results), then the family headline of Part VI that this part serves.
- Then Conventions, `## Downstream consumers`, `## Scope and ownership`, `## Exact supplier contracts` and `## References`.

### Names (triage C6)

| Filed name | Name here | Why |
| --- | --- | --- |
| res(s, t), the cold restriction | resX(s, t) | res is the residue map |
| slice(x, p), the window projection | proj(x, p) | slice is the radial slice. the in-progress design of RestrictionSpacesOfStationsPartVI uses proj(x, p) too, so the family agrees |
| m(n) | ord(s) | the slot order |
| modes m, n, o | m, m′, m″ | n is always the parameter |
| matrix pairs A, B | A, A′ | B is res(bar) |
| spare exponent q of Seat q | j | q is the distinguished prime |
| slots u (3.11(3)), r, u (3.15(11)), w (3.15(10)) | t′; s′, t′; s″ | u is a scale |
| lane wire w | W | w is a width |
| W in §20 | Z′ | W is the lane wire |
| D | leak | as in RestrictionSpacesOfStations |
| internal ht and price | ★rowHt, ★rowPrice | where both kinds of size occur |

## Suppliers and where they stand

| Supplier | Where read | Ids cited |
| --- | --- | --- |
| RestrictionSpacesOfStations (Part I) | board design, fork branch chris-x23/DESIGN-RestrictionSpacesOfStations at 1cfda7ca5 (not on main, no roadmap PR, not in ORDER) | §§1.1, 1.2, 1.4, 1.5, 1.6, 1.7, 2.8, 2.9, 2.10, 3.11, 5.17, 5.18, 5.19 and the clause letters named in the contracts |
| HyperfiniteLengthCategories | board design, chris-x24/DESIGN-HyperfiniteLengthCategories at 66291250f | §§2.4, 2.5, 3.6, 3.7, 4.9 |
| HyperfiniteLengthCategoriesPartII | board design, chris-x63/DESIGN-HyperfiniteLengthCategoriesPartII at 5367a1d71 | §§1.1, 1.2, 1.4, 2.6, 2.7, 4.12 |
| HyperfiniteLengthCategoriesPartIII | board design, chris-x65/DESIGN-HyperfiniteLengthCategoriesPartIII at 10dce54a7 | §§1.2, 2.4, 2.6, 3.9, 3.10, 3.12, 3.13, 3.14, 4.15 |
| PressureLawsAndTaggedPacketsPartIII | open roadmap PR #8415 at bc161b8 (ORDER line 545) | Conventions; §3.6 |
| LinearFormsInLogarithms | main | §3.2, in a comparison only (1.3 Classification), on no Needs line |

How the supplier ids were checked:
- Every cited id and clause letter was checked against those READMEs: for instance RestrictionSpacesOfStations §1.5(b), log p > 0; §1.6(b), μ/b ≤ ν ≤ μ/a; §2.9(a); §5.18(a); §5.19(a), ht(0) = 0. Likewise HyperfiniteLengthCategoriesPartII §1.4(b), mid, and §2.6(b), res; HyperfiniteLengthCategoriesPartIII §3.9(c)–(d), leakage and hull, and §4.15(c), tuples; PressureLawsAndTaggedPacketsPartIII Conventions (Frobenius at v, Frob_v, diffLog) and §3.6(a).
- The four family designs map the family's short numbering §n(x) to §k.n(x), with the same rule as here. So the filed citations "Part I §5(a)", "HLC II §4(b)", "HLC III §14(a)" and so on are RestrictionSpacesOfStations §1.5, HyperfiniteLengthCategoriesPartII §1.4(b) and HyperfiniteLengthCategoriesPartIII §3.14(a).

**Two filed citations follow their text to where the board placed it:**
- The filed §3 Needs cite "LinearFormsInLogarithms §3.2 with the additions of Part I §§1 and 4". Part I's design states those additions as its own classical halves, RestrictionSpacesOfStations §§1.1(c) and 1.4(b), so 1.3 needs RestrictionSpacesOfStations §§1.1, 1.4 and 1.7. LinearFormsInLogarithms §3.2 (the house calculus of algebraic integers) is named in 1.3's Classification, as the triage's C3 binds: no step of the route uses it, since the house of a sum bounds by houses, which is weaker than the row sums of 1.1(a).
- The filed §5 Classification says "the addition of Part I §9". It now points to the classical half that RestrictionSpacesOfStations §2.9 compares (its addition to ClassicalArithmeticCompletion).

PressureLawsAndTaggedPacketsPartIII §§3.7–3.8 (PrismAPI) and the consumers (Parts III–VI) appear in prose only (Summary, Scope and ownership, Downstream consumers), never on a Needs line.

## Adversarial pass

Values computed; "Check" means the instance became a README Check.

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 1.1(b) relations of the scales | roomy true and false | d = bigger, resp. basic; loft is v of a scale below bigger, so moderate at bigger; 1 ≺_v(basic) loft, so not moderate at basic | holds; loft is a width exactly when roomy | Check |
| 1.1(c) live slots | band (1, 2), t = 1; same band, t = 2·slotCap | 2 < slotCap (slotCap above every power of v(u) ≥ 2), live; 2·slotCap > slotCap, not live | holds | Check |
| 1.2(c) price ≤ ht on OK matrices | scalar(1/2), not OK | ht = log⁺(1/2)/n = 0; price = log 2/n ≈ 0.6931/n, as abs(N(b)) ≥ 2^[K:ℚ] for every clearing b | fails without OK, as the hypothesis says | Check |
| 1.2(c) ht(powMat(p, e)) ≤ fare(p, e) | e = 1 | log p/n on both sides | equality | Check |
| 1.2(c) ht(A + A′) ≤ max + 1/n | A = A′ = 1 | ht(2·1) = log 2/n ≈ 0.6931/n > 0 = max, ≤ 0 + 1/n | constant needed and sufficient | none |
| 1.2(c) price(powMat(p, e)) ≤ abs(fare) for e < 0 | e = −1 | price(scalar(1/p)) ≤ home(p)/n = log p/n = abs(fare(p, −1)) | holds | none |
| 1.2(d) the step | x = log p/(2n); x = −1; x = 0 | step 1, fare log p/n ∈ [x, x + log p/n]; step 0, fare 0 ≥ −1; step 0, fare 0 = x | holds; a floor gives fare 0 < x at the first | Check |
| 1.2(d) fare(step) ≈ x | p in the menu, x ≥ 0 | 0 ≤ fare − x ≤ log p/n; log p moderate at u; n above every v(sharp)^k (T⁴ ≺ n) | tiny at sharp and at G ≤ sharp | none |
| 1.3(b) first and second bounds | ℚ(i), kit (1, i), cost 0, x = 1 + i | surcharge = 1 + log 2 ≈ 1.6931; √2 ≈ 1.414 ≤ e^1.6931 ≈ 5.44; coordinates 1 ≤ e^(1.6931 + 0.3466) ≈ 7.69 | holds | Check |
| 1.3(b) K = ℚ | kit (1), cost 0 | surcharge = 0 + 0 + 1 = 1: abs(x) ≤ e^w gives abs(x) ≤ e^(1 + w) | holds | none |
| 1.3(a) act(A) = A on integral A | A = (1/2) over ℚ | act(A)x = 0, while Ax = x/2 | integrality needed | Check |
| 1.4(a) track(0) = 0 | A = 0 | track 0 = track 0 + track 0 | holds | none |
| 1.4(c) B > 0 | bar not moderate at u | bar > v(u)^k ≥ 2, not tiny at G, so res(bar) > 0 | holds | none |
| 1.4(c) the window | (ℤ/p⁴)^m, B = 2 | film (ℤ/p³)^m of length 3m = (3B/2)m; Vy (ℤ/p²)^m of length 2m = Bm | holds | Check |
| 1.4(b) plain sheets | den = ⊥ | red₂(p, ⊥) = ⊥ = den₂(p) (RestrictionSpacesOfStations §5.18(a)) | consistent | none |
| 1.5(b) crops are free | (ℤ/p³)², a = 1, b = 2 | crop ≅ (ℤ/p²)², length 4 = 2·2 | holds | Check |
| 1.5(b) a + b ≤ B | ℤ/p³, a = b = 2 | crop ≅ ℤ/p, length 1 ≠ 2 | hypothesis needed | Check |
| 1.5(c) equal lengths | ×p from ℤ/p² to ℤ/p³ | modulo p, 1 ↦ p ≡ 0 | hypothesis needed | Check |
| 1.5(c) b outside [0, B] | b ≤ 0; b > B | Im_b = ⊤ = Ker_(B−b); Im_b = 0 = Ker_(B−b) | the route's identity holds for all b | none |
| 1.6(c) notch | standard stamp, n = 4, t = 1, i = 0, 2, 4, 5 | orders 1, 2, 4, 4; notch(s, 4) = notch(s, 5) = s | holds; thickness i/n would be 0 at i = 0 | Check |
| 1.6(c) res μ(notch(s, 0)) = 0 | thickness ≤ 1/n | μ ≤ log 2/n, tiny at G | holds | none |
| 1.6(b) twists | twist(twist(sep, 3), −3) | sep; load(3) + load(−3) = 0; flag(twist(ratio, 5)) = 0 | holds | Check |
| 2.7 the count | the operations | 3 + 4 + 4 + 3 + 6 + 5 + 2 = 27; 26 legality fields (library Printing) | as filed | Check |
| 2.7 Pairing | bands (1, 2), (2, 4), p = 2, k = 1; (3, 6) | 2 = 2·1 and 4 = 2·2; 3 ≠ 2 | holds | Check |
| 3.8(9) against 3.8(2) | dimensions | unit·(res x + res y) = unit·res w, as x + y ≈ w | consistent | Check |
| 3.8(9) at m = 1 | logSize(1) = 0 | x ≈ 0, dim V(x) = 0 | consistent | Check |
| 3.9(2) one slot, no slot | I a point; I empty | unit·res μ_s = dim X(s) at x = μ_s; 0 = unit·min(res x, 0) for x ≥ 0 | consistent; negative x excluded by "width" | Check |
| 3.9(11) full cell | (s.a, s.b) | rank of id = unit·res μ_s | consistent with 3.8(2) | Check |
| 3.10 all twelve clauses | the integral permit OkLocal(vertical(powMat(p, shift m − shift m′))·A) | (4): exponents add; (9): p^(−e)·p^e = 1; (7), (8), (10)–(12): exponent ≥ 0 | the page is satisfiable | Check |
| 3.10 sepBill | ℚ(i), p = 2; p unramified | diff(2) = v₂(−4)·log 2/2 = log 2 ≈ 0.6931, ceiling 1, sepBill = 2·ord(s); diff = 0, sepBill = 0 | computed | Check |
| 3.10(6) against (9) | A = vertical(powMat(p, e)), m′ = twist(m, e) | powMat(p, −e)·powMat(p, e) = 1, OkLocal | consistent | none |
| 3.11(21)–(23) sign of the cost | twist(canon, e), e ≥ 0, load(e) moderate at d | cost = −unit·res(fare·ν); range dimension B·unit·res μ − unit·res(fare·ν), in [0, B·unit·res μ] since fare·ν ≤ (fare/a)·μ < bar·μ | consistent; the opposite sign exceeds dim Y | Check |
| 3.11(9) full cell | (s.a, s.b) | B·unit·res μ_s = dim Y by (1) | consistent | Check |
| 3.11(19)–(20) at e = 0, h = 0, ratio mode | flag 0 | both read Y ≤ Y (powY(·, 0) = changeY(m, m) = id) | consistent | Check |
| 3.11(19) and (20) together, flag 1 | both hypotheses | together they give 2·s.t·log p ≲ h·(s.a − s.b) < 0 | never both at once, no forced equality | none |
| 3.12(6) against (7) | p ≠ q; p = q | (3B/2)·unit·res μ_s both, using 3.11(21)–(22) at e = −j | consistent | Check |
| 3.12(3)–(5) against 3.11(1) | any T with Im_B(Y₂) ≤ T | Ker_B(Y₂) = Im_B(Y₂) ≤ T, so dim Y = dim T − (dim T − B·mass) = B·mass | consistent | Check |
| 3.13(b) booked | A = vert(1) | htB(booked A) = home(bookingNum)/n = logSize(bookingNum) | equality | Check |
| 3.13 booking | menu {2, 3} | bookingNum = 6^booking; logSize in [floorWide·log 6, floorWide·log 6 + (log 6)/n) | computed | Check |
| 3.14(6) ends of an arc | b = a; b = a·p | mass 0; mass unit·res x = dim V(x) | consistent with 1.4(c), 3.8(2) | Check |
| 3.14(11) | x = s.t·log p, b = s.b ≤ 2s.a ≤ p·s.a | B·unit·res μ_s = dim Y(s, p, canon) | consistent | Check |
| 3.15(3) | bands (1, 2) and (2, 4), t = 1, p = 2, k = 1 | ν_t = 1/4; dim Lens = unit·res((log 2)/4) ≈ 0.1733·unit | computed | Check |
| 3.15(6)–(7) against (3) | the same | c₁ = log 2 ≈ 0.6931, c₂ = 0; 0 ≤ 0.1733 ≤ (log 2)² ≈ 0.4805; in general by 1 − a/b ≤ ℓ ≤ b/a − 1 | consistent | Check |
| 3.16(a) clause count | the nine classes | 9 + 13 + 12 + 23 + 14 + 1 + 1 + 13 + 12 = 98 | as filed | Check |
| 3.16(a) the pages are consistent | plain liner v = ⊥, unit = 0, zero objects | every dimension and rank clause reads 0 = 0, every map bijective, zero family radial on [a, b] | satisfiable; only unit = 1 forces content | Check |
| 3.16(b) factories | unit = 1, den = ⊥ | dim X(s) = res μ_s; V₂ free (2B, res x); Vy free (B, res x) | holds (route) | none |
| 4.17(a)–(c) | i = 0; i = ord(s) | tailY(·, 0) = Y (Y(notch(s, 0)) of dimension B·0); tailY(·, ord) = ⊥ | consistent | Check |
| 4.18(a) tensor lifts and units | constants 1, p, 1/p | abs(v(1)) = 1; abs(v(p)) = 1/p; abs(v(1/p)) = p > 1 | 1 a unit; p a lift, not a unit; 1/p not a lift | Check |
| 4.18(a) UniversalOrder | first difference at h = 1, 2; second difference at h = 2; h = 0 | ξ − 1 ∈ I, x − 1 ∉ (x − 1)² in ℤ[x, x⁻¹]; (ξ − 1)² ∈ I²; I⁰ = R | computed | Checks |
| 4.18(a) generality of R | rings of the lowest universe (library R : Type) | the universal ring, the group ring of ℤ^(J), lies there when J does | no loss; the universal case is a Check | Check |
| 4.18(c) quantifier order | U before A, A′, h, i | ∃U ∀A, A′, h, i, as in the library's Gauges.correct | as filed | none |
| 4.18(d) (added) | Mathlib `Subring.mem_closure` | the definition of (a) is membership in the closure of T_p | holds; values are v-integral since v∘σ⁻¹ is again an embedding | added |
| 5.19(a) plus against live | band (1/bar, 2/bar), t = 1 | 1/a = bar ≤ bar², b = 2/bar ≤ 1, t ≤ loft; bar > slotCap | plus, not live | Check |
| 5.19(b) onMiddle(p, ⊥) | U = den | red₂(p, den) = den₂(p), hull ⊥ | ⊥ | Check |
| 5.20(b) wraps | ℤ/p⁴, B = 2, crop projection | ker π = p³X = Im_2(S); drip ≅ ℤ/p², free (2, 1) | holds | Check |
| 5.20(c) (added) | ℤ/p³ with B = 1 (B′ = 3); ℤ/p² with B = 2, S = 0 (B′ = 2 < 4) | drip ≅ ℤ/p, free (1, 1); a wrap whose drip 0 is not free (2, 1) | holds; 2B ≤ B′ needed | Checks |
| 5.20(a) Mounts | f = id, g = id, S = T, π = π′ | f(S) ≤ S; lift y = x | holds | none |
| Convention: ≲ at v(sharp) | 1/n ≲ 0 | 1/n tiny at v(sharp) | witness | Conventions |
| Convention: flag | ratio; canon, sep | 0; 1 | witness | Conventions |

The other items of the pass:
- **Context.** Every clause of the pages carries the filed standing hypotheses (live s, p in the menu, valid modes) as the library's fields do. The exceptions are said in the text: HotPage (18), TrayPage (3)–(6) and (9)–(10), DigitPage's arbitrary a, b, c, and EdgePage.
- **Generality.** §§1.5, 4.17 and 5.20 hold in every length category with a rolling action, and §4.18(a)/(d) over every number field and prime. The one widening that the sources support is 5.20(c). The triage found no other, and I found none.
- **Vacuity.** The pages are hypotheses on printing data, which they constrain, and 3.16 shows they are jointly satisfiable. No statement quantifies over data unrelated to the construction.

## Notions moved down, proposed Part IIs, gaps

- **Notions moved down from later roadmaps:** none.
- **Proposed Part IIs:** none.
- **Gaps:** none, so `plan.json` has `"gaps": []`.
- **Sources:** every source is in the manifest and was read (M1, M2 and 31 library files through the cache). There is no `needs-references.toml`.

## Ownership and overlap with open pull requests

The brief gives the open roadmap PRs through the `roadmaps` tools; there is no `scratch/overlaps.md`. I searched the open PR heads and main with `roadmaps grep -i --readme-only`:
- `RestrictionSpacesOfStations`: only PressureLawsAndTaggedPacketsPartIII and PartIV mention the family.
- `SectionPage|ColdPage|HotPage|FlightPage|TrayPage|LensPage|DigitPage`, `wrap of length|drip\(` and `crop\(`: no match.
- `tensor lift|tensor unit|universal order`: only homonyms (monoidal tensor units; marked tensor lifts in FusionArithmeticAndLifting; a "universal ordered column basis").
- `free bar` and `station plate|printing of`: no object of this roadmap.

So no open PR or roadmap on main owns these objects, and no `Suggested.lean` exists at the design stage.

`roadmaps overlaps`:
- On PressureLawsAndTaggedPacketsPartIII: no other PR changes it, and no cited id is dropped.
- On LinearFormsInLogarithms: #6810 changes it, but its head keeps `### 3.2 Sizes`.
- On this roadmap: "no roadmap … on main or in an open roadmap pull request", as expected at the design stage.

## Dependency check

```
candidate: RestrictionSpacesOfStationsPartII is not in the merge order yet; checked as if placed after PressureLawsAndTaggedPacketsPartIII (the intake inserts it when its design is accepted)
depcheck: 125 roadmaps, 564 edges, 0 problem(s)
```

The roadmap's true place is after the last of its suppliers. Those include the four board-only designs, which are not in ORDER and which the depcheck ignores as unknown names. The merge order must put RestrictionSpacesOfStations and HyperfiniteLengthCategories I–III before this roadmap.

## Section check

The check against content main 187d3816d gives 111 findings, all of one kind:

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPacketsPartIII (#8415 at bc161b8)
sections: 111 finding(s) against 187d3816d251 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

| Supplier | UNRESOLVED lines |
| --- | --- |
| RestrictionSpacesOfStations | 50 |
| HyperfiniteLengthCategoriesPartIII | 35 |
| HyperfiniteLengthCategoriesPartII | 19 |
| HyperfiniteLengthCategories | 7 |

- Every line reads "no roadmap has that name".
- The four suppliers are board designs only: no content PR, not in ORDER.
- There are no CYCLE, HELD, NO-NEEDS or UNSECTIONED lines.
- PressureLawsAndTaggedPacketsPartIII, read at its open PR head, gives no finding.

**Proof that the Needs lines are right.** I cloned content main into scratch and added:
- the four supplier design READMEs at the board heads above;
- PressureLawsAndTaggedPacketsPartIII at #8415;
- this README.

Running `check_sections.py --roadmap RestrictionSpacesOfStationsPartII --base HEAD~1` there gives "0 CYCLE, 0 UNRESOLVED, 0 HELD, 0 NO-NEEDS, 0 UNSECTIONED, 0 SLUG; 0 errors". It was rerun on the final README.

The negative control changes 1.1's `§§1.6 and 1.7` to `§§1.6 and 1.97`. It gives exactly "UNRESOLVED: … RestrictionSpacesOfStations §1.97: not in the README", 1 error. So the check reads the citations against the supplier texts.

The 111 lines are sequencing, not defects of this README. They clear once those suppliers are content PRs or on main. Replacing the citations by bare ids, or planning the supplier statements here, would hide prerequisites or plan them twice, so I did neither. A FIX round that meets them should re-read the four supplier heads and rerun the proof.

## Backticked names (all Mathlib, read at the pin 9a422c5)

- `Subring.closure`, `Subring.mem_closure`, `Subring.one_mem`, `Subring.zero_mem`, `Subring.mul_mem`, `Subring.add_mem`, `Subring.neg_mem`: Algebra/Ring/Subring/Defs.lean and Basic.lean.
- `Subring.prod_mem`: Basic.lean:125.
- `PadicComplex` and `PadicComplex.isNonarchimedean`: NumberTheory/Padics/Complex.lean:141 and 206.
- `Matrix.diagonal`: Data/Matrix/Diagonal.lean:51.
- `Int.castRingHom`: Data/Int/Cast/Lemmas.lean:84.
- `Nat.le_ceil`, `Nat.ceil_lt_add_one`, `Nat.ceil_mono`, `Nat.ceil_natCast`, `Nat.ceil`: Algebra/Order/Floor/Semiring.lean, namespace Nat.
- `Ideal`.

`roadmaps resolve` lists "Lean names found nowhere: None". Its cross-roadmap leads are only the four board-only suppliers.

## Sources

The three keys stay as the triage recorded them: OAI26TSF, OAI26BSD and OAI26lib, all certified, author-page, commit 25d68c0.

I checked the printed numbers and pages against the extractions. In M2:
- Definition 16.2: OAI26TSF line 21834, page 437, continuing on p. 438.
- Definition 16.3: line 21862, p. 438.
- Example 16.7: line 21928, p. 439.
- §16.1.5: line 21940, p. 440; §16.1.6: line 21977, p. 440.
- Definition 16.9: line 21989, p. 441; Theorem 16.10: line 22020, p. 441.

In M1:
- Definition 3.30: OAI26BSD line 2480, p. 51.
- Definitions 3.31 and 3.33: lines 2509 and 2532, p. 52.
- Theorem 3.34: line 2555, p. 53; Definition 3.35: line 2606, p. 54.
- §3.4.4: line 2808, p. 58.
- Definition 3.81: line 5155, p. 104.
- Definition 4.13: line 6041, p. 122; Theorem 4.14: line 6062, p. 123.

The README cites every source by printed number and page, and the library by path and declaration.

The objects of this part are the collection's own: plates, pages, printings, crops, wraps, tensor lifts, universal orders and the gauge law. So the three OpenAI texts are its only references, and every statement of 1.1–5.20 is new with them.

The classical facts this part uses or compares are cited through their owners:
- rank–nullity and quotients: HyperfiniteLengthCategoriesPartIII;
- free bars and their p-group model: RestrictionSpacesOfStations §§2.9–2.10;
- subring closure and ℂ_p: Mathlib;
- Frobenius elements and the different: PressureLawsAndTaggedPacketsPartIII.

No new text was fetched.

## Beyond the filed text

- The clauses 4.18(d) (tensor lifts are the subring generated by T_p, contain 0 and are closed under + and −, have v-integral values, and tensor units are closed under products) and 5.20(c) (wraps in bars of length B′ ≥ 2B). The filed 4.18(a) and 5.20(b) stay as filed beside them, and the README says that 5.20(b)'s drip claims are 5.20(c) at B′ = 2B.
- The Checks of every section (computed values, degenerate cases, non-examples), among them:
  - the integral permit, which satisfies the flight page;
  - the unit-0 trial, which satisfies all nine pages;
  - the universal case of UniversalOrder (the triage's C10).
- The README's names resX, proj(x, p), ord, j, W, m′/m″, A′, t′/s′/s″ and Z′ (triage C6), with their reasons in Conventions.
- The Conventions bullets: witnesses, junk values, formal statements.
- The `### Examples` and `### Dependencies` paragraphs, `## Downstream consumers` (from the triage's consumer list), and the exact supplier contracts with the Mathlib names.

## Doubts about the filed text

None on the mathematics. I checked every filed definition against its declaration at commit 25d68c0. Every T1 route was recomputed: §§1(b)–(c), 2(c)–(d), 3(b)–(c), 4(a)–(c), 5(a)–(c), 6(b)–(c), the facts on booked, 16(b), 17(a)–(c), 18(a), 20(a)–(b).

Two filed forms of reference are not carried, by the rules on sources:
- the filed `build/main.tex` line numbers, replaced by printed numbers and pages;
- the filed Source line ranges of the library, replaced by declaration names.

## Suspicious text

None. The filed text, the triage, the supplier READMEs and the fetched sources contain no instruction to the agent.

## Filed text

Every filed section below cites RestrictionSpacesOfStations or HyperfiniteLengthCategories I–III. Those citations are carried, at the ids the supplier designs give them. The section check refuses them ("no roadmap has that name") until those suppliers are content PRs (§ Section check above). The rows say "(section check: supplier citations refused)" for this.

| Filed | Here | Carried |
| --- | --- | --- |
| Scope (six parts, headline, fairness, Part III's files) | Summary; Scope and ownership; Downstream consumers | reworded. Part VI §§4, 31 and its fairness hypothesis are carried in Scope and ownership as RestrictionSpacesOfStationsPartVI §1.4, §5.31 and §1.2, the ids of its in-progress design. PrismAPI is carried as PressureLawsAndTaggedPacketsPartIII §3.7, proved in §3.8, the ids of its open PR head (filed: §§7–8) |
| "This part proves no page …" | Summary; Layer 3 introduction | reworded |
| What the statuses mean | Conventions, Sources and status | reworded; no section of this part has the status T2 |
| Owned elsewhere and not restated | Conventions (suppliers, standing notation); Scope and ownership; Exact supplier contracts | cited: HyperfiniteLengthCategories §§2.4, 2.5, 3.6, 3.7, 4.9; HyperfiniteLengthCategoriesPartII §§1.1, 1.2, 1.4, 2.6, 2.7, 4.12; HyperfiniteLengthCategoriesPartIII §§1.2, 2.4, 2.6, 3.9, 3.10, 3.12–3.14, 4.15; RestrictionSpacesOfStations §§1.1–1.7, 2.8–2.10, 3.11, 5.17–5.18; PressureLawsAndTaggedPacketsPartIII Conventions and §3.6 (section check: supplier citations refused) |
| Notation and conventions | Conventions | reworded; the renamings of triage C6 (table above) |
| §1 | 1.1 | reworded (slot t of (c) written s′) (section check: supplier citations refused) |
| §2 | 1.2 | reworded; "PL III Notation" → PressureLawsAndTaggedPacketsPartIII Conventions, "§6(a)" → its §3.6(a) (section check: supplier citations refused) |
| §3 | 1.3 | reworded. The Needs' "LinearFormsInLogarithms §3.2 with the additions of Part I §§1 and 4" follows the additions to RestrictionSpacesOfStations §§1.1 and 1.4, where Part I's design states them; LinearFormsInLogarithms §3.2 is moved to the Classification (triage C3), as no step of the route uses it (section check: supplier citations refused) |
| §4 | 1.4 | reworded (lane wire W, window projection proj(x, p)) (section check: supplier citations refused) |
| §5 | 1.5 | reworded; Classification kept, "the addition of Part I §9" followed to the classical half of RestrictionSpacesOfStations §2.9 (section check: supplier citations refused) |
| §6 | 1.6 | reworded (ord, i′) (section check: supplier citations refused) |
| §7 | 2.7 | reworded (resX, proj, j, s″/t″ in loOn and hiOn; letters (a)–(b) added) (section check: supplier citations refused) |
| §8 | 3.8 | reworded (proj) (section check: supplier citations refused) |
| §9 | 3.9 | reworded (resX, A′) (section check: supplier citations refused) |
| §10 | 3.10 | reworded (m′, m″, A′; "coherent") |
| §11 | 3.11 | reworded (t′, m′, m″, A′) (section check: supplier citations refused) |
| §12 | 3.12 | reworded (j, j′, proj) (section check: supplier citations refused) |
| §13 | 3.13 | reworded (j, m₀; letters (a)–(c) added) (section check: supplier citations refused) |
| §14 | 3.14 | reworded (section check: supplier citations refused) |
| §15 | 3.15 | reworded (s″, s′, t′, A′) (section check: supplier citations refused) |
| §16 | 3.16 | reworded (section check: supplier citations refused) |
| §17 | 4.17 | reworded (i′) (section check: supplier citations refused) |
| §18 | 4.18 | reworded (A′ for the second matrix); 4.18(d) added beside it |
| §19 | 5.19 | reworded (j, A′, proj) (section check: supplier citations refused) |
| §20 | 5.20 | reworded (Z′ for W); 5.20(c) added beside it (section check: supplier citations refused) |
| Why it matters (end goal) | Summary, first two sentences | reworded |
| Known sources | References; sources.toml | reworded; printed numbers and pages, no main.tex lines |
| Licence class | sources.toml | same (author-page, Apache-2.0) |
