<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/45747#issuecomment-8078946385 -->
Review (codex) of dcdce48

Verdict: needs_changes

**Source independence:** 20 passages compared with 3 sources; no copied explanatory passage found. Largest share OAI26lib, 21 of 44 target/source citation pairs (counting each source once per Locators paragraph). Its module organization and both manuscript contents were compared: independent mathematical grouping, with matching definitions required by the interface.

**Research link:** The README connects these pages to OpenAI (2026), OAI26TSF §16.1/Theorem 16.10 and OAI26BSD §3.4.1/Theorem 3.34: local restriction data control dimensions, specialization and heights in their proposed finiteness and rank arguments. The fair-boat consumer is explicitly stated in RestrictionSpacesOfStationsPartVI §1.4.

**Scope:** in scope by a maintainers' decision — Decision 1, “Roadmaps whose headline targets and central notions are carried by” the OpenAI mathematics collection, covers the unrefereed formal-source and research-fit tests here. OAI26lib carries the station objects and crop/wrap/factory results; 4.21 and 5.20(c) derive directly from those objects. The field is algebra and number theory. Native subrings, matrices, bases and ℂₚ supply the lowest formalized rung.

**For the human reviewers:** this review raises 1 question that a human decides (the scope of the roadmap, or a licence). It is in the section of that name at the end and does not change the verdict.

1. **F01** (P2) The constant-function Check fails for fields with no embedding into ℂₚ.

   The Check in 4.21 applies a number-field test to the section's arbitrary field K, incorrectly excluding functions that its own definitions admit. In `packages/RestrictionSpacesOfStationsPartII/README.md`, line 591 allows any field, but line 610 says that the constant p is not a tensor unit and that the constant 1/p is not a tensor lift. Take K = 𝔽₃ and p = 3. There is no unital ring map K → ℂ₃: such a map would send 3 = 0 to 3 = 0 in characteristic zero. At the pin, `PadicComplex.charZero` is in `Mathlib/NumberTheory/Padics/Complex.lean`, line 248. Both constants in question equal 0 in K. The zero function belongs to every subring and its universal norm-one condition is vacuous, so it is both a tensor lift and a tensor unit under `Suggested.lean`, lines 56–63. I elaborated this counterexample using `ZMod 3`, without using either admitted theorem.

   Restrict this Check to K = ℚ, where its computed norms are correct: at p = 3, the constants 3 and 1/3 have norms 1/3 and 3. Keep the arbitrary-field theorems unchanged, and record the no-embedding case as a separate negative control for the intended meaning of “tensor unit.”

2. **F02** (P2) A negative argument need not make the empty-family rank formula negative.

   The second Check of 3.9 overstates why the width hypothesis matters. In `packages/RestrictionSpacesOfStationsPartII/README.md`, line 319, the right side for an empty index type is unit·min(res x, 0), followed by “at a negative x the right side would be negative.” Section 3.8(1) permits unit = 0, and the zero model in 3.16, line 520, explicitly uses it. For unit = 0 and x = −1, the right side is 0·min(−1, 0) = 0, not a negative number. Even with positive unit, a negative G-tiny x has res x = 0 by HyperfiniteLengthCategoriesPartII §2.6(b). OAI26lib Rect/SectionPage.lean, field unit_nonneg, imposes only nonnegativity.

   Replace the last clause by the specific negative control: “If one dropped the width hypothesis, unit = 1 and x = −1 would instead give −1 on the right.” The empty product has rank 0, so 0 ≠ −1 tests the restriction as intended; the allowed unit = 0 case continues to give 0 = 0. The scalar computations also elaborate at the pins.

3. **F03** (P2) The unsigned supplier references leave 125 section dependencies unchecked.

   An implementer needs the prerequisites attached to the supplier's actual sections, but the convention in `packages/RestrictionSpacesOfStationsPartII/README.md`, line 35, deliberately removes the section signs from five suppliers on Needs lines and in Dependencies paragraphs. For example, 1.1, line 74, writes `RestrictionSpacesOfStations 1.6`, while 4.21, line 603, writes `RestrictionSpacesOfStationsPartIV 0.23`. These are substantive prerequisites: the former supplies the slots whose size is bounded, and the latter supplies the tensor generators and closure under products. Their definitions exist at `packages/RestrictionSpacesOfStations/design/README.md`, line 178, and `packages/RestrictionSpacesOfStationsPartIV/design/README.md`, line 56. The problem is the scheduling citation, not missing mathematics.

   I tested the distinction by inserting only § before these supplier ids in a separate copy. The unaltered text reports zero section problems; the signed version resolves 125 additional section references far enough to report their board-only suppliers as absent from the content tree. Thus the zero result does not certify those prerequisites. Restore the full signed citations, for example `RestrictionSpacesOfStations §1.6` and `RestrictionSpacesOfStationsPartIV §0.23`, throughout Needs and Dependencies, and replace the exceptional convention accordingly. Keep the mathematical ownership and ids. The board-text resolutions in the table below justify setting aside the content-tree absence messages; dropping the signs does not.

**Summary.** Three findings require changes: two Checks assert false conclusions in allowed degenerate cases, and unsigned supplier references prevent section-level dependency checking. The sampled definitions and theorem routes agree with their sources, and the Lean acceptance file elaborates with only its two expected `sorry` warnings. There is one small correction to a printed-page range and no format notes.

## C01 — The gauge comparison needs printed page 60 as well as pages 58–59.

A reader following the page range in the comparison of 4.18, `packages/RestrictionSpacesOfStationsPartII/README.md`, line 580, stops before the inverse-power multiplier and binomial expansion it describes. In OAI26BSD §3.4.4, the construction of that multiplier is on printed p. 60, and the expansion follows on the same page (extraction lines 2909–2950; the printed running head is at line 2907). The section locator is correct and supports the comparison. Expand the range to pp. 58–60 there, in References, line 755, and in the OAI26BSD locator of `packages/RestrictionSpacesOfStationsPartII/sources.toml`, line 29. The manifest's historical statement of which pages were checked need not be rewritten as though the author had checked another page.

## Verified sound

The review covered all 21 numbered targets, the 20 numbered sections of the filed text, all 15 seeded targets, all 98 page clauses, and the additional price, gauge, plus and air predicates. Definitions of page classes were checked as predicates on data, not treated as assertions that arbitrary printings satisfy them. The source files have no `sorry`, `axiom` or `native_decide` occurrence; this is a textual check of the cited files, not a build of their dependency closure. No computational algorithm, route-specific prime restriction, sorry-defined data, `set_option`, private machine path or change to a supplier file occurs in the package under review. The metadata's `core = true` agrees with its algebraic and number-theoretic subject.

### Computed adversarial checks

The rows below cover every sampled target, the headlines, and every target touched by a mathematical finding; additional rows cover the remaining definitions. Finite p-group computations are integer-time illustrations of the bar formulas, not alleged models of the entire nonstandard station. When a page is a predicate, the computation tests its signs, endpoints and compatibility with neighbouring clauses; it is not an existence proof for that page.

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| 1.1 widths, live slots and scale conventions | x = 0, x = −1; a slot with band (1/bar, 2/bar), thickness 1 | Width(0): 0 ≥ 0 and 0 moderate; Width(−1): −1 ≥ 0 false. For the slot, 1/a = bar > slotCap, so Live is false despite b = 2/bar < slotCap. For a live slot, μ ≤ t log 2 ≤ slotCap < floorWide. | Width and live distinguish the intended domains; live does not mean plus. | none |
| 1.2 heights, prices and integer powers | One lane over ℚ, A = 0, 1, 1/2, p; p = 2, 3 | ht(0) = price(0) = ht(1) = price(1) = 0. ht(1/2) = 0 but price(1/2) = log 2/n. ht(p) = price(p) = fare(p, 1) = log p/n. p^(−1)·p = 1, so the sign in fare and the scalar product law agree. | Integral hypothesis on price ≤ ht is necessary. | none |
| 1.2 ceilings and junk values | x = log p/(2n), x = −1, m = 0 | step = 1 and fare = log p/n ≥ x in the first case; step = 0 and fare = 0 ≥ −1 in the second. logSize(0) = home(0) = 0. Floor would give fare 0 < log p/(2n). | Correct natural ceiling and total logarithm conventions. | none |
| 1.3 coordinates | ℚ(i), basis (1,i), cost 0, x = 1+i; ℚ and A = (1/2) | surcharge = 1+log 2; coordinates (1, 1); conjugate sizes √2; forward bound 2e ≈ 5.437; reverse bound 2e√2 ≈ 7.688. coeff(1/2) = 0, so act(A)(1) = 0 whereas A·1 = 1/2. | Correct coordinate direction, constants and integrality restriction. | none |
| 1.4 double bars and windows | A free double bar of length 8 and mass 1; B = 4; zero numerator and denominator | Im_2 has length 6; its quotient by Im_4 has length 4. Thus the window length is B, not 2B or B/2. For zero data, V = V₂ = Vy = 0, with all masses and dimensions 0. | Crop location and quotient denominator agree. | none |
| 1.5 crop length and injectivity | X = ℤ/p⁴, a = 1, b = 2; a = b = 0; injection p:ℤ/p → ℤ/p² | pX/p³X ≅ ℤ/p² has length 2 = b. At b = 0 the quotient is 0 and b·m = 0. For unequal lengths, reduction modulo p makes the nonzero injection into ℤ/p² the zero map ℤ/p → ℤ/p. | Equal bar lengths in the injectivity theorem are essential; the stated hypothesis excludes the counterexample. | none |
| 1.6 modes, flags and notches | canon twisted by 1 then −1; ratio; n = 4, thickness 1, notch indices 0, 2, 5 | Twists return (shape,shift) = (0, 0); flags are 1, 1, 0 for canon,sep,ratio. Notch thicknesses are 1/4, 1/2, 1; orders 1, 2, 4 = min(4,max(i, 1)). Internally μ(notch 0) ≤ log 2/n has residue 0 although order = 1. | No zero-thickness notch; no natural-subtraction error. | none |
| 2.7 printing, derived maps and Pairing | Counts; bands (1, 2) and (2, 4), p = 2, k = 1; replace high band by (3, 6) | 3+4+4+3+6+5+2 = 27 operations, 26 legal families and one internal permit. Pairing gives 2 = 2·1 and 4 = 2·2; replacement gives 3 ≠ 2·1. | Map sources and targets, operation count, and scaling direction agree. | none |
| 3.8 section page | Radix clause with m = 1; unit = 0 | logSize(1) = 0, so x ≈ 0 and dim V(x) = 0; dimensions of V(x)×V(y) and V(w) both equal unit·res y. At unit 0 the dimensions and both height requirements are 0. | Zero unit is allowed; it is not implicitly positive. | none |
| 3.9 cold page | Empty family; one slot at x = μ_s; full radial cell; negative x | Empty family: rank = 0 = unit·min(res x, 0) for widths. Singleton: rank = unit·res μ_s = dim X(s). Full cell: P(b)−P(a) = id−0 = id. At x = −1, unit 0 gives 0, while unit 1 gives −1. | Page matches the source; last sentence of empty-family Check is false. | R02 |
| 3.10 flight page | Twist canon by e = 1 with A = p; ℚ(i) at 2 and 5; composition of shifts i,j,k | Corrected local matrix p^(0−1)·p = 1, of norm 1. diffLog at 2 = v₂(4)log 2/2 = log 2, so sepBill = 2 ord(s); at 5 it is 0. p^(j−k) p^(i−j) = p^(i−k). | Sign, ramification term and composition order agree. | none |
| 3.11 hot page | Positive twist; zero shift; ratio flag; a non-live slot | Write D = B·unit·res μ and c = unit·res(fare·ν). Twisted cost = −c; image in canon has dimension D−c, not D+c. At e = 0, c = 0 and image dimension = D. For ratio, flag = 0 and the slack terms are 0. At non-live s, Y = Vy(μ_s,p) independently of validity and menu membership. | Cost signs, boundary powers and the exceptional clause (18) agree. | none |
| 3.12 tray and edge pages | m = unwind(p,j,canon), p = q and p ≠ q; B = 2, mass 1, a free double bar | At q, cost = c and dim tray = 3B/2+c−c = 3; away from q, cost = c = 0 and dim tray = 3. Im_(B/2) in a length-4 bar also has length 3. For identity restriction s=t, edge = pour(tray∩0) = 0. | Distinguished-prime correction and quotient orientation agree. | none |
| 3.13 mask and price pages | A = 0 and A = 1, identical evaluations; menu {2, 3} | MM(0) consists of pairs with second evaluation 0; MM(1) is the equal-evaluation relation. If booking exponent is b, bookingNum = 6^b and htB(booked(1)) = b log 6/n, equal to the stated upper bound. Reversing the graph would constrain the wrong coordinate at A=0. | Graph orientation and single clearing multiplier agree. | none |
| 3.14 digit page | Arc endpoints b = a and b = ap; p = 2; x = s.t log p | Endpoint masses are unit·res(x log 1/log p) = 0 and unit·res(x log p/log p) = unit·res x. At the slot band, x log(s.b/s.a)/log p = μ_s, giving dimension B·unit·res μ_s, as for Y. | Endpoints, logarithm denominator and the surjectivity clause agree. | none |
| 3.15 lens page | p = 2, k = 1, bands (1, 2),(2, 4), both thicknesses 1, unit 1 | ν_t = 1/2−1/4 = 1/4; lens dimension = log 2/4 ≈ 0.173287. Source integral: 2^(−1) log 2·(1−1/2) = log 2/4. Low-kernel upper depth = 0, lower depth = log 2; high-lens thickness = 1+1/2 = 3/2. | Prime-power factor and low/high directions agree with both manuscript comparisons. | none |
| 3.16 pages and factories | Clause count; zero-unit trial; factory unit 1 | 9+13+12+23+14+1+1+13+12 = 98, excluding the two PricePage clauses. Zero trial: every dimension 0 = 0·res x. Factory: dim X(s) = res μ_s, dim V₂ = 2B res x, dim Vy = B res x. Rate 0 is tiny; standard 1/2 is not tiny. | Unit normalization and rate condition do mathematical work. | none |
| 4.17 tails | i = 0; i = ord(s); i larger than ord(s) | At 0 the target notch has mass unit·0, hence target 0 and kernel Y. At and beyond ord(s), notch = s and kernel(id) = 0. For i≤j, res_i = res_(j→i)∘res_j gives ker res_j ≤ ker res_i. | Tails decrease, with the correct endpoints. | none |
| 4.18 tensor definitions and universal order | Empty L, h=0; first and second differences; dual numbers over 𝔽₂ | Empty L gives no entries; I⁰ = R makes h=0 automatic. First difference gives ξ−1; for ξ=1+ε in 𝔽₂[ε]/ε² and I=(ε), it equals ε ≠ 0 while I²=0. Second difference gives ξ²−2ξ+1 = (ξ−1)², which is 0 in this ring. | Universal quantification, nilpotents and characteristic 2 behave correctly. | none |
| 4.18 gauge law | Zero-matrix A; unit family f=1; tail endpoint i≥ord(s) | A=0 gives composite 0 and image 0⊆tail(i+h). For f=1, spin=diag(1)=id; U remains chosen before A,A′,h,i. At i≥ord(s), tail(i)=tail(i+h)=0. The full quantified source is ∀f,label,k ∃U ∀A,A′,h,i. | Checks are consistent and the essential uniformity is preserved. | none |
| 4.21 integrality and products | K=ℚ, p=3; inverse twist of i in ℚ(i), p=2; K=𝔽₃ | At 3: norms of 2, 5, 10 are 1; of 3, 6 are 1/3; of 1/3 is 3, excluding it as a lift. At 2, both i and −i have norm 1. Over 𝔽₃ no v exists; constant p = constant 1/p = 0 is both a lift and a unit. | The theorems hold, including empty-embedding cases; the Check does not. | R01 |
| 4.21 noncommutative automorphism group | Splitting field of X³−2; α(r)=ζr, β(r)=r, β(ζ)=ζ² | αβ(r)=ζr, βα(r)=ζ²r, so the group is nonabelian. Nevertheless (fg)(σ)=f(σ)g(σ)=g(σ)f(σ), and v∘σ⁻¹ is a ring map. | The subring argument needs commutativity of K, not of its automorphism group. | none |
| 5.19 plus slots and air | Band (1/bar, 2/bar), thickness 1; onMiddle(0); strict boundary of AirPage(1) | 1/a=bar≤bar²; b=2/bar≤1<slotCap; t=1≤loft, so plus. It is not live since bar>slotCap. onDouble(0)=0 and onMiddle(0)=0. At res(y+h·s.b)=res x the required strict inequality becomes res x<res x, false. | Plus is wider than live; zero subobject and strict boundary agree with the source. | none |
| 5.20 wraps and longer bars | ℤ/p⁴, B=2, S=pX; ℤ/p³, B=1, S=pX; ℤ/p², B=2, S=0; B=0 | Drips are pX/p³X≅ℤ/p² (length 2), pX/p²X≅ℤ/p (length 1), and 0 (length 0, not 2). The third satisfies wrap conditions but 2B=4>2. At B=0, S=X and kerπ=S force Z=0, of length 0. | The extension 2B≤B′ is valid and necessary; filed case B′=2B stays a target. | none |

### Source verification

All three manifest works were available from the authors' repository at the recorded commit. I read 31 formal files under the existing OAI26lib key through the source service, with add-only manifest handling; the author's manifest entries were not rewritten. The following are the sampled locator resolutions; Rect and RB have the expansions given in the README. “Matches” includes the hypotheses and quantifier order, not just the declaration name. Printed pages below were read from running heads, not inferred from extraction page markers.

| Sampled target | Source opened at its locator | Verification |
| --- | --- | --- |
| 1.2 | OAI26lib Rect/Manifest, Tariff and Fare; RB/Budget through the stated declarations; OAI26TSF Definition 16.2, pp.437–438 | Internal matrices, branch/local families, all four normalized sizes, Pass, signs and ceiling bounds match. The manuscript comparison is only for integral matrices; price is correctly distinguished. |
| 1.3 | OAI26lib Rect/Lanes (coeff, act, Kit.coord), Handling (surcharge, size_fwd, size_bwd, size_act, overhead_mod); OAI26TSF after Definition 16.2 p.438; OAI26BSD proof of Theorem 3.34 p.53 | Same integral-entry convention and two coordinate conversions; finite row and column types retained. |
| 1.4 | OAI26lib Rect/Boot, Sheets, Track and Film (Motor, Liner, V, V₂, film, Vy, free_V₂_dim, free_Vy_dim) | Motor has a gauge and track, not arbitrary independent maps; plain denominator is bottom. Windows use B/2 then quotient by the B-roll. |
| 1.5 | OAI26lib Rect/Crop (Obj.crop, Hom.crop, Obj.Free.crop, Hom.Injective.crop, Hom.Surjective.crop) | Nonnegative crop lengths and a+b≤B are needed for the length claim; equal ambient bar lengths for injectivity; surjectivity has no freeness assumption. |
| 3.9 | OAI26lib Rect/ColdPage, all 13 fields; OAI26TSF §16.1.3/Definition 16.3 p.438; OAI26BSD Definitions 3.30–3.31 pp.51–52 | Small index type, legal disjoint live slots and width hypothesis retained; manuscript branch subsets are explicitly not claimed. R02 concerns an added Check. |
| 3.10 | OAI26lib Rect/FlightPage, Coherent and all 12 fields; OAI26TSF Definition 16.9 p.441 and §16.1.5 p.440 | Inertia coherence, ramification ceiling, both bill exponents and shape/shift inequalities match. No good-prime restriction. |
| 3.11 | OAI26lib Rect/HotPage, flag, powY and all 23 fields; OAI26TSF §16.1.6 p.440, Definition 16.9 and Theorem 16.10 pp.441–442 | Clause 18 asks only non-live s; integer e in cost twist is retained. Lower/upper power slack and different manuscript normalization are distinguished. |
| 3.12 | OAI26lib Rect/TrayPage, Seat, unwind, Mounts, TrayPage, edge and EdgePage; OAI26TSF §16.1.6 p.440 | Clauses 3–6 allow every mode; clauses 9–10 have no spare exponent. Distinguished-prime correction and Mounts' restriction square match. |
| 3.14 | OAI26lib Rect/DigitPage, all 13 fields; OAI26TSF Definition 16.4 p.439 and §16.1.6 p.440; OAI26BSD Definition 3.81 pp.104–105 | Width hypotheses, positive arc origin, arbitrary integral rescaling exponent and the preimage/roll formulas match. |
| 3.15 | OAI26lib Rect/LensPage, all 12 fields; OAI26TSF Example 16.7/Definition 16.6 p.439 and §16.1.5 p.440; OAI26BSD Definition 4.13 p.122 and Theorem 4.14 p.123 | Pairing includes k>0 and both scaled endpoints. Node mass, inverse prime-power factor, bridge depth and Frobenius relabelling agree; broader manuscript nodes are expressly excluded. |
| 3.16 | OAI26lib Rect/Pages (Pages, Trial, Factory, factory dimension/freeness consequences); OAI26TSF Definition 16.1 p.437, Theorem 16.10 pp.441–442; OAI26BSD Theorem 3.34 p.53 | 98 fields and separate PricePage confirmed. Unit 1, plainness and tiny rebate retained. The manuscript theorem is not attributed to these formal files. |
| 4.17 | OAI26lib Rect/Tail (tailY, legal_tailY, tailY_full, tailY_anti, fly_tailY) | Same kernel, decreasing direction, validity and live/menu hypotheses. |
| 4.18 | OAI26lib Rect/TensorLift and Gauges (UniversalOrder, TensorUnit, HasOrder, spin, Gauges.correct, sep_surj); OAI26BSD Definition 3.35 p.54 and §3.4.4 pp.58–60 | Uniform U precedes every A,A′,h,i; preservation of the canonical image is retained. Dyadic manuscript comparison is not promoted to a proof of the all-menu-primes page. C01 fixes only the page range. |
| 4.21 | OAI26lib Rect/TensorLift.one/mul/prod; Mathlib ultrametric norm and subring closure; supplier IV §0.23 | Source only gives the tensor-lift product facts. Integrality and tensor-unit products are correctly labelled local derivations; arbitrary-field proof works by intersecting bounded-value subrings. |
| 5.19 | OAI26lib RB/Raw (Extra, PlusPage, onDouble, onMiddle, Air, AirPage); the compared station hypotheses OAI26TSF §16.1 and OAI26BSD §3.4.1 | Three PlusPage fields and nine AirPage fields match. The exceptional first AirPage clause uses plus, strict residue inequality and its own bounds, not the later live-slot hypotheses. |

The other six targets were read against Guards; Mode/SlotOrder/Notch; Plates/Symbols; SectionPage; MaskPage/Budget; and Mount respectively. All recorded “proved in the collection” statuses are preserved as textual declarations with terms; 4.21 and 5.20(c) are explicitly the roadmap's derivations.

### Headline signatures, pin audit and padding

`lake env lean` on the actual `packages/RestrictionSpacesOfStationsPartII/Suggested.lean`, from the pinned content checkout, exited 0. Its only diagnostics were `declaration uses sorry` at lines 68 and 74. No Tau Ceti object build was needed. A separate copy with `#check @` for all five declarations confirmed exactly the explicit prime and Field binders: no NumberField, CharZero or nonempty-embedding assumption silently enters; no section binder is lost.

| README headline | Acceptance file | Result |
| --- | --- | --- |
| 1.5(b),(c), crop freeness and preservation of injectivity | Module docstring lines 26–29 | Names the missing length-category, residue-dimension and rolling-action carriers. The integer-time p-group illustration is not substituted for the headline. |
| 5.20(b),(c), wraps in bars of length at least 2B | Same docstring paragraph | Same missing carriers; filed equality case remains alongside the generalization. |
| 3.16(b), factory dimensions and free hot sections | Module docstring lines 30–32 | Also needs station parameters, gauges, motors and pages. Those are named, not simulated by empty predicates. |
| 4.21(a), integral values of tensor lifts | `IsTensorLiftAt.norm_le_one`, line 68 | Actual generators, automorphisms and ring embeddings occur in the statement, at the README's field generality. |
| 4.21(b), products of tensor units | `IsTensorUnitAt.mul`, line 74 | Both factors must be units; no conclusion assumed as a hypothesis. |
| 1.3(b),(c), coordinate comparison (also documented) | Module docstring lines 33–35 | Missing kit/internal-transfer interface identified. The native basis coordinate isomorphism itself is cited, not replanned. |

For **both** admitted theorems I tried `simp` with the retained predicates unfolded, `rfl`, and `infer_instance` on a separate copy; neither closes. No pinned lemma found by object search states either complete conclusion in one `exact`. `Subring.mem_closure` closes the identification with the generated subring, which is appropriately absent from Suggested.lean. Neither kept theorem is a README Check, scalar calculation, boundary case or definition restatement. All five own backticked identifiers resolve to the three definitions and two theorems in this file; no foreign roadmap import or duplicate fully qualified declaration was found.

Pinned declarations opened and compared:

| Declaration | File and line at the pin | What it provides, and its limit |
| --- | --- | --- |
| `Subring.closure`, `Subring.mem_closure` | `Mathlib/Algebra/Ring/Subring/Basic.lean`:484, 487 | closure is the infimum of subrings containing the set; membership is precisely the universal-subring predicate. It says nothing by itself about norms. |
| `PadicComplex` | `Mathlib/NumberTheory/Padics/Complex.lean`:141 | Completion of the algebraic closure of ℚₚ. It does not assert that every field embeds in it. |
| `PadicComplex.isNonarchimedean`, `PadicComplex.charZero` | Same file:206, 248 | Ultrametric norm inequality; characteristic zero, used in R01. |
| `norm_mul` | `Mathlib/Analysis/Normed/Ring/Basic.lean`:774 | Multiplicativity under NormMulClass, supplied for normed fields. |
| `Matrix.diagonal` | `Mathlib/Data/Matrix/Diagonal.lean`:51 | Matrix with specified diagonal and zero off-diagonal entries. |
| `Int.castRingHom` | `Mathlib/Data/Int/Cast/Lemmas.lean`:84 | Unital integer cast into a ring, used for integer matrices. |
| `Nat.ceil` | `Mathlib/Algebra/Order/Floor/Defs.lean`:129 | Natural ceiling from FloorSemiring, with value 0 below zero. |
| `Nat.le_ceil`, `Nat.ceil_mono`, `Nat.ceil_natCast`, `Nat.ceil_lt_add_one` | `Mathlib/Algebra/Order/Floor/Semiring.lean`:179, 182, 216, 357 | Natural ceiling bounds; the strict upper bound needs nonnegative input. The roadmap carries it. |
| `Module.Basis.equivFun` | `Mathlib/LinearAlgebra/Basis/Defs.lean`:221 | Coordinate linear equivalence for a finite basis; not the kit's analytic bound. |
| `AlgEquiv` | `Mathlib/Algebra/Algebra/Equiv.lean`:41 | Ring equivalence commuting with scalar action; it does not require an Algebra ℚ K instance. Hence the arbitrary-field signatures really do admit characteristic 3. |
| `SemimoduleCat.MonoidalCategory.tensorLift` | `Mathlib/Algebra/Category/ModuleCat/Monoidal/Basic.lean`:267 | A map out of a tensor product, not a function on field automorphisms. This name match is not duplication. |

### Supplier resolution and order

The five board suppliers were read at the available texts, including their standing hypotheses. Their source files are `packages/RestrictionSpacesOfStations/design/README.md`, `packages/HyperfiniteLengthCategories/design/README.md`, `packages/HyperfiniteLengthCategoriesPartII/design/README.md`, `packages/HyperfiniteLengthCategoriesPartIII/design/README.md`, and `packages/RestrictionSpacesOfStationsPartIV/design/README.md`. The remaining supplier is `TauCetiRoadmap/PressureLawsAndTaggedPacketsPartIII/README.md`, PR 8415 at 2c122f3. In the table, “design:N” is line N of the named supplier's design README; “open:N” is line N of that open README. Each row is one citation as actually written on a Needs line. The mathematical matches below do not excuse R03's missing signs.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | RestrictionSpacesOfStations 1.6 | yes, design:178 | yes | slot order, bands, mass, slope and cells |
| 1.1 | RestrictionSpacesOfStations 1.7 | yes, design:209 | yes | parameters, scale bounds, lanes and fits |
| 1.1 | HyperfiniteLengthCategoriesPartII 1.1 | yes, design:647 | yes | growth and almost-order relations |
| 1.1 | HyperfiniteLengthCategoriesPartII 1.2 | yes, design:697 | yes | scales, moderate and tiny elements |
| 1.1 | HyperfiniteLengthCategoriesPartII 1.4 | yes, design:765 | yes | mid between ordered scales |
| 1.2 | RestrictionSpacesOfStations 1.1 | yes, design:49 | yes | row height and its row-sum bound |
| 1.2 | RestrictionSpacesOfStations 1.2 | yes, design:77 | yes | common clearing price and its laws |
| 1.2 | RestrictionSpacesOfStations 1.5 | yes, design:156 | yes | internal field, embeddings and matrices |
| 1.2 | RestrictionSpacesOfStations 1.7 | yes, design:209 | yes | parameters, scale bounds, lanes and fits |
| 1.2 | HyperfiniteLengthCategories 2.5 | yes, design:204 | yes | transfer including internal finite data |
| 1.2 | HyperfiniteLengthCategories 3.7 | yes, design:301 | yes | hyper arithmetic, log and ceiling |
| 1.2 | HyperfiniteLengthCategoriesPartII 1.1 | yes, design:647 | yes | growth and almost-order relations |
| 1.2 | HyperfiniteLengthCategoriesPartII 1.2 | yes, design:697 | yes | scales, moderate and tiny elements |
| 1.2 | PressureLawsAndTaggedPacketsPartIII Conventions | yes, open:34 | yes | Frobenius at an embedding and normalized different |
| 1.2 | PressureLawsAndTaggedPacketsPartIII §3.6 | yes, open:292 | yes | existence of Frobenius for Galois fields |
| 1.3 | RestrictionSpacesOfStations 1.1 | yes, design:49 | yes | row height and its row-sum bound |
| 1.3 | RestrictionSpacesOfStations 1.4 | yes, design:132 | yes | kit and conjugate/coordinate bounds |
| 1.3 | RestrictionSpacesOfStations 1.5 | yes, design:156 | yes | internal field, embeddings and matrices |
| 1.3 | RestrictionSpacesOfStations 1.7 | yes, design:209 | yes | parameters, scale bounds, lanes and fits |
| 1.3 | RestrictionSpacesOfStations 1.20 | yes, design:235 | yes | row-sum matrix size |
| 1.3 | RestrictionSpacesOfStations 1.21 | yes, design:253 | yes | general coordinate comparison and matrix bound |
| 1.3 | HyperfiniteLengthCategories 2.5 | yes, design:204 | yes | transfer including internal finite data |
| 1.4 | RestrictionSpacesOfStations 1.7 | yes, design:209 | yes | parameters, scale bounds, lanes and fits |
| 1.4 | RestrictionSpacesOfStations 2.8 | yes, design:286 | yes | rolls, antitony and commutation with maps |
| 1.4 | RestrictionSpacesOfStations 2.9 | yes, design:316 | yes | equal-length free bars, kernels and depth |
| 1.4 | RestrictionSpacesOfStations 2.10 | yes, design:350 | yes | free quotients and exactness |
| 1.4 | RestrictionSpacesOfStations 5.17 | yes, design:577 | yes | gauge, reductions and heights |
| 1.4 | RestrictionSpacesOfStations 5.18 | yes, design:601 | yes | reduction monotonicity and zero |
| 1.4 | HyperfiniteLengthCategoriesPartII 1.2 | yes, design:697 | yes | scales, moderate and tiny elements |
| 1.4 | HyperfiniteLengthCategoriesPartII 2.6 | yes, design:883 | yes | residue field, res and val |
| 1.4 | HyperfiniteLengthCategoriesPartIII 1.2 | yes, design:115 | yes | signatures, wires and arrows |
| 1.4 | HyperfiniteLengthCategoriesPartIII 2.4 | yes, design:191 | yes | length category at a scale |
| 1.4 | HyperfiniteLengthCategoriesPartIII 3.9 | yes, design:391 | yes | objects, subobjects, hull and leakage |
| 1.4 | HyperfiniteLengthCategoriesPartIII 3.14 | yes, design:522 | yes | subobjects as objects, quotients and induced maps |
| 1.5 | RestrictionSpacesOfStations 2.8 | yes, design:286 | yes | rolls, antitony and commutation with maps |
| 1.5 | RestrictionSpacesOfStations 2.9 | yes, design:316 | yes | equal-length free bars, kernels and depth |
| 1.5 | RestrictionSpacesOfStations 2.10 | yes, design:350 | yes | free quotients and exactness |
| 1.5 | HyperfiniteLengthCategoriesPartIII 3.12 | yes, design:463 | yes | maps, kernels, images, pairs and rank-nullity |
| 1.5 | HyperfiniteLengthCategoriesPartIII 3.13 | yes, design:498 | yes | injective/surjective maps and automorphisms |
| 1.5 | HyperfiniteLengthCategoriesPartIII 3.14 | yes, design:522 | yes | subobjects as objects, quotients and induced maps |
| 1.6 | RestrictionSpacesOfStationsPartIV 0.23 | yes, design:56 | yes | lattice modes, tensor generators, lifts/units, universal orders and lift products |
| 1.6 | RestrictionSpacesOfStations 1.6 | yes, design:178 | yes | slot order, bands, mass, slope and cells |
| 1.6 | RestrictionSpacesOfStations 1.7 | yes, design:209 | yes | parameters, scale bounds, lanes and fits |
| 1.6 | HyperfiniteLengthCategories 2.5 | yes, design:204 | yes | transfer including internal finite data |
| 1.6 | HyperfiniteLengthCategoriesPartII 1.2 | yes, design:697 | yes | scales, moderate and tiny elements |
| 1.6 | HyperfiniteLengthCategoriesPartII 2.6 | yes, design:883 | yes | residue field, res and val |
| 2.7 | RestrictionSpacesOfStations 1.5 | yes, design:156 | yes | internal field, embeddings and matrices |
| 2.7 | RestrictionSpacesOfStations 1.6 | yes, design:178 | yes | slot order, bands, mass, slope and cells |
| 2.7 | RestrictionSpacesOfStations 3.11 | yes, design:399 | yes | radial projectors and slices |
| 2.7 | HyperfiniteLengthCategories 3.6 | yes, design:248 | yes | internal maps and predicates |
| 2.7 | HyperfiniteLengthCategories 4.9 | yes, design:382 | yes | legal families |
| 2.7 | HyperfiniteLengthCategoriesPartIII 3.9 | yes, design:391 | yes | objects, subobjects, hull and leakage |
| 2.7 | HyperfiniteLengthCategoriesPartIII 3.12 | yes, design:463 | yes | maps, kernels, images, pairs and rank-nullity |
| 3.8 | RestrictionSpacesOfStations 5.17 | yes, design:577 | yes | gauge, reductions and heights |
| 3.8 | HyperfiniteLengthCategoriesPartII 1.1 | yes, design:647 | yes | growth and almost-order relations |
| 3.8 | HyperfiniteLengthCategoriesPartII 2.6 | yes, design:883 | yes | residue field, res and val |
| 3.8 | HyperfiniteLengthCategoriesPartIII 3.10 | yes, design:414 | yes | descending maps and binary products |
| 3.8 | HyperfiniteLengthCategoriesPartIII 3.12 | yes, design:463 | yes | maps, kernels, images, pairs and rank-nullity |
| 3.8 | HyperfiniteLengthCategoriesPartIII 3.13 | yes, design:498 | yes | injective/surjective maps and automorphisms |
| 3.9 | RestrictionSpacesOfStations 1.6 | yes, design:178 | yes | slot order, bands, mass, slope and cells |
| 3.9 | RestrictionSpacesOfStations 3.11 | yes, design:399 | yes | radial projectors and slices |
| 3.9 | HyperfiniteLengthCategoriesPartII 2.7 | yes, design:955 | yes | legal residue families and small types |
| 3.9 | HyperfiniteLengthCategoriesPartII 4.12 | yes, design:1304 | yes | residue sums over small types |
| 3.9 | HyperfiniteLengthCategoriesPartIII 3.12 | yes, design:463 | yes | maps, kernels, images, pairs and rank-nullity |
| 3.9 | HyperfiniteLengthCategoriesPartIII 3.13 | yes, design:498 | yes | injective/surjective maps and automorphisms |
| 3.9 | HyperfiniteLengthCategoriesPartIII 4.15 | yes, design:580 | yes | hyperfinite products and tuples |
| 3.10 | RestrictionSpacesOfStations 1.6 | yes, design:178 | yes | slot order, bands, mass, slope and cells |
| 3.10 | PressureLawsAndTaggedPacketsPartIII Conventions | yes, open:34 | yes | Frobenius at an embedding and normalized different |
| 3.11 | RestrictionSpacesOfStations 1.6 | yes, design:178 | yes | slot order, bands, mass, slope and cells |
| 3.11 | RestrictionSpacesOfStations 2.8 | yes, design:286 | yes | rolls, antitony and commutation with maps |
| 3.11 | RestrictionSpacesOfStations 2.9 | yes, design:316 | yes | equal-length free bars, kernels and depth |
| 3.11 | RestrictionSpacesOfStations 3.11 | yes, design:399 | yes | radial projectors and slices |
| 3.11 | HyperfiniteLengthCategoriesPartII 1.1 | yes, design:647 | yes | growth and almost-order relations |
| 3.11 | HyperfiniteLengthCategoriesPartII 1.2 | yes, design:697 | yes | scales, moderate and tiny elements |
| 3.11 | HyperfiniteLengthCategoriesPartII 2.6 | yes, design:883 | yes | residue field, res and val |
| 3.11 | HyperfiniteLengthCategoriesPartIII 3.12 | yes, design:463 | yes | maps, kernels, images, pairs and rank-nullity |
| 3.11 | HyperfiniteLengthCategoriesPartIII 3.13 | yes, design:498 | yes | injective/surjective maps and automorphisms |
| 3.12 | RestrictionSpacesOfStations 1.6 | yes, design:178 | yes | slot order, bands, mass, slope and cells |
| 3.12 | RestrictionSpacesOfStations 2.8 | yes, design:286 | yes | rolls, antitony and commutation with maps |
| 3.12 | RestrictionSpacesOfStations 2.9 | yes, design:316 | yes | equal-length free bars, kernels and depth |
| 3.12 | RestrictionSpacesOfStations 5.17 | yes, design:577 | yes | gauge, reductions and heights |
| 3.12 | HyperfiniteLengthCategoriesPartIII 3.9 | yes, design:391 | yes | objects, subobjects, hull and leakage |
| 3.12 | HyperfiniteLengthCategoriesPartIII 3.12 | yes, design:463 | yes | maps, kernels, images, pairs and rank-nullity |
| 3.12 | HyperfiniteLengthCategoriesPartIII 3.14 | yes, design:522 | yes | subobjects as objects, quotients and induced maps |
| 3.13 | RestrictionSpacesOfStations 1.6 | yes, design:178 | yes | slot order, bands, mass, slope and cells |
| 3.13 | RestrictionSpacesOfStations 1.7 | yes, design:209 | yes | parameters, scale bounds, lanes and fits |
| 3.13 | RestrictionSpacesOfStations 5.17 | yes, design:577 | yes | gauge, reductions and heights |
| 3.13 | HyperfiniteLengthCategoriesPartIII 2.6 | yes, design:251 | yes | zones, lattice and dimension |
| 3.13 | HyperfiniteLengthCategoriesPartIII 3.9 | yes, design:391 | yes | objects, subobjects, hull and leakage |
| 3.13 | HyperfiniteLengthCategoriesPartIII 3.10 | yes, design:414 | yes | descending maps and binary products |
| 3.13 | HyperfiniteLengthCategoriesPartIII 3.12 | yes, design:463 | yes | maps, kernels, images, pairs and rank-nullity |
| 3.13 | HyperfiniteLengthCategoriesPartIII 3.14 | yes, design:522 | yes | subobjects as objects, quotients and induced maps |
| 3.14 | RestrictionSpacesOfStations 1.6 | yes, design:178 | yes | slot order, bands, mass, slope and cells |
| 3.14 | RestrictionSpacesOfStations 2.8 | yes, design:286 | yes | rolls, antitony and commutation with maps |
| 3.14 | RestrictionSpacesOfStations 2.9 | yes, design:316 | yes | equal-length free bars, kernels and depth |
| 3.14 | RestrictionSpacesOfStations 3.11 | yes, design:399 | yes | radial projectors and slices |
| 3.14 | HyperfiniteLengthCategoriesPartII 1.1 | yes, design:647 | yes | growth and almost-order relations |
| 3.14 | HyperfiniteLengthCategoriesPartII 1.2 | yes, design:697 | yes | scales, moderate and tiny elements |
| 3.14 | HyperfiniteLengthCategoriesPartIII 3.12 | yes, design:463 | yes | maps, kernels, images, pairs and rank-nullity |
| 3.15 | RestrictionSpacesOfStations 1.6 | yes, design:178 | yes | slot order, bands, mass, slope and cells |
| 3.15 | RestrictionSpacesOfStations 2.8 | yes, design:286 | yes | rolls, antitony and commutation with maps |
| 3.15 | RestrictionSpacesOfStations 2.9 | yes, design:316 | yes | equal-length free bars, kernels and depth |
| 3.15 | HyperfiniteLengthCategoriesPartIII 3.12 | yes, design:463 | yes | maps, kernels, images, pairs and rank-nullity |
| 3.15 | HyperfiniteLengthCategoriesPartIII 3.13 | yes, design:498 | yes | injective/surjective maps and automorphisms |
| 3.16 | RestrictionSpacesOfStations 5.17 | yes, design:577 | yes | gauge, reductions and heights |
| 3.16 | RestrictionSpacesOfStations 5.18 | yes, design:601 | yes | reduction monotonicity and zero |
| 3.16 | RestrictionSpacesOfStations 5.19 | yes, design:628 | yes | height of zero |
| 3.16 | HyperfiniteLengthCategoriesPartII 1.1 | yes, design:647 | yes | growth and almost-order relations |
| 3.16 | HyperfiniteLengthCategoriesPartII 2.6 | yes, design:883 | yes | residue field, res and val |
| 3.16 | HyperfiniteLengthCategoriesPartIII 3.9 | yes, design:391 | yes | objects, subobjects, hull and leakage |
| 4.17 | HyperfiniteLengthCategoriesPartIII 3.12 | yes, design:463 | yes | maps, kernels, images, pairs and rank-nullity |
| 4.18 | RestrictionSpacesOfStationsPartIV 0.23 | yes, design:56 | yes | lattice modes, tensor generators, lifts/units, universal orders and lift products |
| 4.18 | HyperfiniteLengthCategories 2.5 | yes, design:204 | yes | transfer including internal finite data |
| 4.18 | HyperfiniteLengthCategories 3.6 | yes, design:248 | yes | internal maps and predicates |
| 4.18 | HyperfiniteLengthCategoriesPartIII 3.12 | yes, design:463 | yes | maps, kernels, images, pairs and rank-nullity |
| 4.18 | HyperfiniteLengthCategoriesPartIII 3.13 | yes, design:498 | yes | injective/surjective maps and automorphisms |
| 4.21 | RestrictionSpacesOfStationsPartIV 0.23 | yes, design:56 | yes | lattice modes, tensor generators, lifts/units, universal orders and lift products; predicates extend verbatim to fields; new norm theorem is owned here |
| 5.19 | RestrictionSpacesOfStations 1.6 | yes, design:178 | yes | slot order, bands, mass, slope and cells |
| 5.19 | RestrictionSpacesOfStations 2.8 | yes, design:286 | yes | rolls, antitony and commutation with maps |
| 5.19 | RestrictionSpacesOfStations 5.17 | yes, design:577 | yes | gauge, reductions and heights |
| 5.19 | HyperfiniteLengthCategoriesPartIII 3.9 | yes, design:391 | yes | objects, subobjects, hull and leakage |
| 5.19 | HyperfiniteLengthCategoriesPartIII 3.12 | yes, design:463 | yes | maps, kernels, images, pairs and rank-nullity |
| 5.19 | HyperfiniteLengthCategoriesPartIII 3.14 | yes, design:522 | yes | subobjects as objects, quotients and induced maps |
| 5.20 | RestrictionSpacesOfStations 2.8 | yes, design:286 | yes | rolls, antitony and commutation with maps |
| 5.20 | RestrictionSpacesOfStations 2.9 | yes, design:316 | yes | equal-length free bars, kernels and depth |
| 5.20 | RestrictionSpacesOfStations 2.10 | yes, design:350 | yes | free quotients and exactness |
| 5.20 | HyperfiniteLengthCategoriesPartIII 3.12 | yes, design:463 | yes | maps, kernels, images, pairs and rank-nullity |
| 5.20 | HyperfiniteLengthCategoriesPartIII 3.14 | yes, design:522 | yes | subobjects as objects, quotients and induced maps |

There are 128 Needs citations to other roadmaps: 125 to the five board suppliers and three to PressureLawsAndTaggedPacketsPartIII (including its Conventions twice). I also compared the Exact supplier contracts with those sections. The base's row-height equivalence retains r≥0, and the roll/intersection identity retains equal free-bar lengths. These are the hypotheses needed in 1.3, 1.5 and 5.20. All suppliers precede this roadmap. The 1.4→1.5 reference is acyclic; 1.5 uses the base's rolls, not 1.4. Likewise 4.18→4.21→PartIV §0.23 is acyclic. `additions.json` records 4.21 in this roadmap, and it correctly says where the result belongs; it changes no other folder and leaves no supplier gap.

The required dependency command, on the actual README, returned:

```text
depcheck: 138 roadmaps, 683 edges, 0 problem(s)
```

The required section command, on the actual README, returned:

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPacketsPartIII (#8415 at 2c122f3)
sections: 0 finding(s) against dde383d0208e (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

These are the unmodified-text outputs. The second does not validate the unsigned dependencies (R03). With only the section signs restored, its terminal count is 125, all UNRESOLVED messages for board-only suppliers, and no reported cycle. For example its exact message is `UNRESOLVED: TauCetiRoadmap/RestrictionSpacesOfStationsPartII/README.md:603: RestrictionSpacesOfStationsPartIV §0.23: no roadmap has that name`. The cited definition is at the board location above. No tooling or merge-order file was changed.

### Duplication and overlap

The roadmap is an extension of the base, not a second copy of a roadmap on main. I read the scopes in the three supplied closest-roadmap lists, searched the main/open texts by object with `roadmaps grep`, and compared the relevant board designs and pinned library definitions. No conflicting head, dropped cited id, duplicate supplier addition or same-name main folder was present. The nearest matches are vocabulary matches, not competing station constructions:

| Other roadmap and open pull request | Scope read at its head | Object distinction |
| --- | --- | --- |
| SimultaneousArithmeticRealizationPartIII, PR 8995 | `TauCetiRoadmap/SimultaneousArithmeticRealizationPartIII/README.md`:690 | Realizes signals and arithmetic labels; not the length-category station plates. |
| SimultaneousArithmeticRealizationPartII, PR 8905 | `TauCetiRoadmap/SimultaneousArithmeticRealizationPartII/README.md`:784 | Decks, piles and translator/motor operations; not motors consisting of gauge, lane wire and track. |
| ActivationOfProjectedProductsPartV, PR 8490 | `TauCetiRoadmap/ActivationOfProjectedProductsPartV/README.md`:612 | Product activation, digit residues and its trays; not the hot-slot subquotients and pages here. |
| SimultaneousFeasibilityOfPricesPartIII, PR 8736 | `TauCetiRoadmap/SimultaneousFeasibilityOfPricesPartIII/README.md`:621 | Entropy and trace-machine realization; not the station's clearing prices and length categories. |
| PressureLawsAndTaggedPacketsPartIV, PR 8422 | `TauCetiRoadmap/PressureLawsAndTaggedPacketsPartIV/README.md`:561 | Reel-pricing kits; not an integral basis and its coordinate comparison. |

The exact-object search also found “tensor lifts” in FusionArithmeticAndLifting, PR 6418, `TauCetiRoadmap/FusionArithmeticAndLifting/README.md`, §3.3, line 146: those are lifts of fusion categories and functors over Witt vectors, not functions Gal(K/ℚ)→K. Its statement was opened, not discarded on its name alone. Pinned tensor-product lifting maps likewise have different domains and universal properties.

Actual shared objects have explicit owners: raw subring closure, normed ℂₚ, matrix diagonal and basis coordinates belong to Mathlib; internal types/scales/length categories to HyperfiniteLengthCategories I–III; station parameters, gauges, rolls and kits to RestrictionSpacesOfStations; lattice modes, tensor generators and universal orders to RestrictionSpacesOfStationsPartIV §0.23; Frobenius and diffLog to PressureLawsAndTaggedPacketsPartIII. This roadmap's crop/wrap statements are for residue-valued real-time length categories, not repetitions of finite-module structure theorems. No pinned Tau Ceti declaration found realizes these new station-page objects. Their absence, rather than absence of generic matrices or categories, is the relevant limitation of the acceptance file.

Overlap check: read SimultaneousArithmeticRealizationPartIII, SimultaneousArithmeticRealizationPartII, ActivationOfProjectedProductsPartV, SimultaneousFeasibilityOfPricesPartIII and PressureLawsAndTaggedPacketsPartIV from the three closest-roadmap lists; no shared owned station construction. Shared field/matrix primitives belong to Mathlib; Frobenius/different to PressureLawsAndTaggedPacketsPartIII; the actual station suppliers and their owned objects are listed above.

### Downstream use

The statements tested are the two bar consequences in the Summary and the fair-boat interface the Summary says this part supplies. The latter was also read in `packages/RestrictionSpacesOfStationsPartVI/design/README.md`, §§1.2, 1.4 and 5.31, lines 87, 167, 1021. Part VI states the existence assertion and owns its proof; Part II defines the hypotheses and outputs. No fairness or PrismAPI proof is silently imported into a Part II theorem.

Downstream use: crop theorem, 5 clauses: length category and rolls → HyperfiniteLengthCategoriesPartIII §2.4 and RestrictionSpacesOfStations §2.8; Free(X,B,m) → base §2.9; a,b≥0 and a+b≤B →1.5(b); quotient and induced crop map →1.5(a) and HyperfiniteLengthCategoriesPartIII §3.14; free length b plus preservation of injections between equal-length bars →1.5(b),(c).

Downstream use: wrap theorem, 6 clauses: X free of length B′ → base §2.9; subobject S and surjection π → HyperfiniteLengthCategoriesPartIII §§3.9, 3.13, 3.14; Im_B(X)≤S and kerπ=Im_B(S) →5.20(b); B≥0 and 2B≤B′ →5.20(c); U≤X free of the same length and mass m →5.20(c); drip free of length B and mass m →5.20(a),(c), using base §2.9(a),(d).

Downstream use: fair-boat output interface, 7 clauses: boat and Fair →RestrictionSpacesOfStationsPartVI §§1.1–1.2; printing and hoisting →2.7 and PartVI §1.3; nine pages →3.16(a), with 3.8–3.15; Gauges with uniform U →4.18(c); legal air and AirPage →5.19(c); PrismAPI argument →PressureLawsAndTaggedPacketsPartIII §3.7; existence for every fair boat →PartVI §1.4(a), proved there in 5.31(a). The output carriers are not at the pins, as the module docstring explains; the missing components are not Lean stand-ins.

### Fidelity to the filed text

The comparison is to the filed text of board issue 41561. Its numbered statements and statuses are retained. In particular, the formal-page status is still definitional, T1 claims remain T1, and the manuscript theorem is still distinguished from the formal developments. Citations follow the same texts to their board section numbering. The coordinate additions filed for the roadmap on linear forms in logarithms now sit in the base's §§1.20–1.21; this follows the filed additions themselves, rather than substituting a different result. The citation of PartIV §0.23 carries the same lattice-mode and tensor predicates with their owner. The defects R01–R02 are in added Checks and R03 is citation syntax, not a dropped filed mathematical clause.

| Filed section (board issue 41561) | Package section | Disposition |
| --- | --- | --- |
| §1 | 1.1 | reworded; scales, widths, live and dyadic retained |
| §2 | 1.2 | reworded; all sizes, predicates and ceiling laws retained; Frobenius citation follows Conventions and §3.6 |
| §3 | 1.3 | reworded; general comparison cited at base §§1.20–1.21, where its filed additions were placed |
| §4 | 1.4 | reworded; wire W and projection proj disambiguate the same objects |
| §5 | 1.5 | reworded; equal-length injectivity and surjectivity generality retained |
| §6 | 1.6 | cited: PartIV §0.23 for the external mode pair; internal modes, twists, flags and notches retained |
| §7 | 2.7 | reworded; all 27 operations and 26 legality requirements retained |
| §8 | 3.8 | reworded; all 9 clauses retained |
| §9 | 3.9 | reworded; all 13 clauses retained |
| §10 | 3.10 | reworded; all 12 clauses retained |
| §11 | 3.11 | reworded; all 23 clauses, non-live exception and integer twist retained |
| §12 | 3.12 | reworded; 14 tray clauses, exceptional quantifiers and edge clause retained |
| §13 | 3.13 | reworded; mask, price, booking and their statements retained |
| §14 | 3.14 | reworded; all 13 digit clauses retained |
| §15 | 3.15 | reworded; all 12 lens clauses retained |
| §16 | 3.16 | reworded; Pages, Trial, Factory and consequences retained |
| §17 | 4.17 | reworded; tail and all three consequences retained |
| §18 | 4.18 | cited: PartIV §0.23 for external definitions and lift products; internal definitions and uniform gauge law retained |
| §19 | 5.19 | reworded; plus, onMiddle, air and all page clauses retained |
| §20 | 5.20(a),(b) | reworded; original 2B theorem retained as a target beside the generalization |

Filed text: 20 sections compared; departures: none.

### Source independence and scope

I compared the fifteen sampled locator passages and five further passages—1.1's scale route, 1.6's mode/notch definitions, 2.7's printing specification, 3.8's section-page description and 3.13's mask/booking description—with the formal files and the two manuscripts. No copied explanatory passage, figure, table or exercise collection was found; the common formulas, identifiers and short forced mathematical phrases express the specified objects. The five layers group definitions by the supplied interface: sheets/crops, printings, page predicates, tails/gauge, and air/wraps. Needs lines 1.4→1.5, 2.7→1.4, 3.11→3.10, 3.12→3.11, 4.17→3.11, 4.18→4.17, 5.19→3.12 and 5.20→1.5 explain the mathematical dependencies, including the allowed forward reference inside Layer 1.

OAI26lib is a formal module collection, with no chapter table of contents; I compared its 31 cited module headers/imports and declaration groupings. The README does not reproduce an ordered run of book chapters. I also opened the manuscript contents: OAI26TSF p.15 and OAI26BSD p.12; the five layers do not map to either chapter sequence. OAI26lib supplies every target's principal locator; the manuscripts provide comparisons to restriction hypotheses, not a second proposed development of their chapters.

Source independence: 20 passages compared with 3 sources; no copied explanatory passage found. Largest share OAI26lib, 21 of 44 target/source citation pairs (counting each source once per Locators paragraph). Its module organization and both manuscript contents were compared: independent mathematical grouping, with matching definitions required by the interface.

Research link: The README connects these pages to OpenAI (2026), OAI26TSF §16.1/Theorem 16.10 and OAI26BSD §3.4.1/Theorem 3.34: local restriction data control dimensions, specialization and heights in their proposed finiteness and rank arguments. The fair-boat consumer is explicitly stated in RestrictionSpacesOfStationsPartVI §1.4.

Scope: in scope by a maintainers' decision — Decision 1, “Roadmaps whose headline targets and central notions are carried by” the OpenAI mathematics collection, covers the unrefereed formal-source and research-fit tests here. OAI26lib carries the station objects and crop/wrap/factory results; 4.21 and 5.20(c) derive directly from those objects. The field is algebra and number theory. Native subrings, matrices, bases and ℂₚ supply the lowest formalized rung.

## Beyond the filed text

The added substantive results are 4.21 (integrality of tensor lifts and products of tensor units, for arbitrary fields) and 5.20(c) (wraps inside bars of length B′≥2B); both have explicit derivations. The package also adds negative controls, ownership citations, exact supplier contracts and the two Lean headline signatures. The equivalence with subring closure is cited to Mathlib rather than restated as a target. No added hypothesis weakens a filed headline.

## Not verifiable

- The external OAI formal development was read as source text, not built. Its 31 cited files contain declarations with proof terms and no local admits, but this review does not certify all transitive dependencies or the end-goal arithmetic assemblies. This is not a change to their filed status.
- Some later consumers have only filed/target records in the available board state, rather than a readable completed package. Their future implementations and the three final arithmetic assemblies are not certified here. The immediately relevant PartVI fair-boat interface was read at its available design and resolved above.
- Automatic checks set aside as false positives: the restored-sign version's 125 `UNRESOLVED` messages ending `no roadmap has that name` for RestrictionSpacesOfStations, HyperfiniteLengthCategories I–III and RestrictionSpacesOfStationsPartIV, insofar as they allege absence of the supplier text. Every reference resolves in the board designs as tabulated. The original file's omission of the signs remains R03.

## Source issues

- none

## For the human reviewers

- The three predicates in `packages/RestrictionSpacesOfStationsPartII/Suggested.lean`, lines 48–63, re-express OAI26lib Rect/TensorLift and Gauges under different names. The manifest records Apache-2.0; licence compatibility of this adaptation is for human review.

<!-- tauceti-roadmap-review {"agent": "codex", "head": "dcdce482c4f3a7cb3f12c8542867ed3ef48409ba", "job": "REV-PKG-RestrictionSpacesOfStationsPartII", "model": "gpt-6-astra", "scope": "decided", "supplier_gaps": "add", "worker": "chris-3"} -->
