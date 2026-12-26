<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/45747#issuecomment-8082746964 -->
Review (codex) of f539917

Verdict: needs_changes

**Source independence:** 20 passages compared with 3 sources; no copied explanatory passage found; largest share OAI26lib, 21 of 44 target/source locator pairs. Formal module organization and both manuscript contents compared: independent mathematical grouping with the dependencies stated above.

**Research link:** The README and OpenAI (2026), OAI26TSF §16.1/Theorem 16.10 and OAI26BSD §3.4.1/Theorem 3.34, connect restriction dimensions, specialization and heights to the proposed finiteness and rank arguments. RestrictionSpacesOfStationsPartVI §1.4 uses these exact page predicates in its fair-boat theorem.

**Scope:** in scope by a maintainers' decision — Decision 1, “Roadmaps whose headline targets and central notions are carried by”, covers the unrefereed OpenAI formal collection and its research fit here. OAI26lib carries the station notions and crop/wrap/factory results; 4.21 and 5.20(c) are direct extensions. The field is algebra and number theory; native subrings, bases, matrices and ℂ_p provide the starting library objects.

**For the human reviewers:** this review raises 1 question that a human decides (the scope of the roadmap, or a licence). It is in the section of that name at the end and does not change the verdict.

1. **F01** (P2) The supplier prerequisites must be attached directly to the sections that need them.

   An implementer scheduling 1.1 or 1.5 from its Needs line still loses every external prerequisite. In `packages/RestrictionSpacesOfStationsPartII/README.md`, the convention at line 35 excludes the five family suppliers from those lines; 1.1 at line 74 and 1.5 at line 184 instead say “only sections of the family's suppliers, listed for this section in the Dependencies of this layer.” The dependency paragraph at line 230 actually names RestrictionSpacesOfStations §§1.6 and 1.7 and HyperfiniteLengthCategoriesPartII §§1.1, 1.2 and 1.4 for 1.1. These are essential inputs: slots, station parameters, growth, scales and mid. They exist respectively in `packages/RestrictionSpacesOfStations/design/README.md`, lines 178 and 209, and `packages/HyperfiniteLengthCategoriesPartII/design/README.md`, lines 647, 697 and 765. The same indirect form persists in all 21 Needs lines; for example, 4.21 at line 603 omits the tensor-lift supplier that its proof uses at line 601 and its layer paragraph names at line 620.

   Re-raised: F03. The repair restores readable signed references but moves them outside the section-level prerequisite lists, leaving the substantive defect partly repaired. Its stated reason—that the content-tree lookup cannot yet find board suppliers—does not require suppressing those dependencies: the board texts resolve them, as the table below shows. Copy each section's existing signed supplier list into its own Needs line and remove the convention's exception; keep the layer paragraphs and the mathematical ownership unchanged. For 1.1, inserting just its five references makes the section check examine five previously invisible prerequisites. Their resulting “no roadmap has that name” messages are lookup limitations, not missing mathematical inputs, and should be documented as such. This is a repair to dependency recording, not a request to reorganize the README.

**Summary.** One finding remains: the supplier prerequisites have acquired section signs but are still excluded from the section-level Needs lists. The two mathematical Checks and the page-range correction from the previous review are repaired; the sampled statements agree with their sources and the Lean file elaborates with only two expected `sorry` warnings. There are no small corrections and no format notes.

## Verified sound

The review covers the 21 numbered targets, all 15 seeded targets, the four headline groups, the 98 page clauses and the 20 numbered sections of the filed text. The prior review's computed rows are retained only for untouched mathematics, marked † below; sampled targets, both corrected Checks and the changed supplier passages were examined again. Page classes remain definitions of hypotheses, not claims that arbitrary printings satisfy them. The menu includes ramified primes; the gauge statement retains all menu primes and its uniform quantifier order. No computational algorithm, sorry-defined data, `set_option`, machine path or external supplier edit occurs in the reviewed package files. `metadata.toml` correctly has `core = true`; `additions.json` records only the self-owned section 4.21.

The package was compared with main and the supplied open heads as well as the available board designs. No second copy on main, removed published id, competing addition, upstream consumer dependency or ownership cycle was found. The unrecognized board names were resolved from their actual texts rather than treated as nonexistent. ClassicalArithmeticCompletion and NashBlowups on main were read as examples of the repository's mathematical presentation; no layout requirement is raised.

### Previous remarks, checked individually

| Earlier remark | Current passage and verification | Result |
| --- | --- | --- |
| F01, constant p and 1/p over arbitrary fields | README 4.21, line 610 now says “Let K have a ring map v : K → ℂ_p”; line 611 adds “every tensor lift at p is a tensor unit at p” when no such map exists. Over ℚ at 3 the norms are 1/3 and 3; over 𝔽₃ no map exists and both constants are 0, a lift and a unit. | repaired |
| F02, negative empty-family expression | README 3.9, line 319 now specifies “x = −1 and unit = 1” and separately says “unit = 0 … gives 0 = 0 at every x.” The first instance gives rank 0 versus −1; the second gives 0 versus 0. HyperfiniteLengthCategoriesPartII §2.6(b) fixes integers, so res(−1)=−1. | repaired |
| F03, missing section dependencies | README Conventions, line 35 now says the supplier sections “are listed, section by section, in the Dependencies of its layer, to which its Needs line points.” The signed lists are present, but their individual sections still have indirect prose instead of those prerequisites. | partly repaired; R01 |
| C01, gauge comparison stops before the multiplier | README 4.18, line 580 and References, line 755, and the OAI26BSD locator in `sources.toml`, line 29, now give “pp. 58–60.” OAI26BSD §3.4.4, printed p.60, contains the inverse-power multiplier and binomial expansion (extraction lines 2909–2950). | repaired |

The repaired patterns were also checked elsewhere: 3.8 explicitly permits zero unit, 3.16's zero model remains consistent, 4.21's examples now separate fields with and without an embedding, and the layer examples at line 616 use the same distinction. No second unconditional exclusion of p or 1/p was found. The dependency indirection is the same issue throughout, reported once as R01.

### Computed adversarial checks

Finite cyclic p-groups below test the integer-time bar identities, not the entire nonstandard station structure. Checks of page predicates test their domain, signs and compatibility; they do not prove existence of a model. † denotes an untouched statement whose earlier review supplied the displayed computed values; its source/supplier citations were nevertheless resolved again.

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| 1.1 widths, live slots and scale conventions | x = 0, x = −1; a slot with band (1/bar, 2/bar), thickness 1 | Width(0): 0 ≥ 0 and 0 moderate; Width(−1): −1 ≥ 0 false. For the slot, 1/a = bar > slotCap, so Live is false despite b = 2/bar < slotCap. For a live slot, μ ≤ t log 2 ≤ slotCap < floorWide. | Width and live distinguish the intended domains; live does not mean plus. | none |
| 1.2† heights, prices and integer powers | One lane over ℚ, A = 0, 1, 1/2, p; p = 2, 3 | ht(0) = price(0) = ht(1) = price(1) = 0. ht(1/2) = 0 but price(1/2) = log 2/n. ht(p) = price(p) = fare(p, 1) = log p/n. p^(−1)·p = 1, so the sign in fare and the scalar product law agree. | Integral hypothesis on price ≤ ht is necessary. | none |
| 1.2† ceilings and junk values | x = log p/(2n), x = −1, m = 0 | step = 1 and fare = log p/n ≥ x in the first case; step = 0 and fare = 0 ≥ −1 in the second. logSize(0) = home(0) = 0. Floor would give fare 0 < log p/(2n). | Correct natural ceiling and total logarithm conventions. | none |
| 1.3† coordinates | ℚ(i), basis (1,i), cost 0, x = 1+i; ℚ and A = (1/2) | surcharge = 1+log 2; coordinates (1, 1); conjugate sizes √2; forward bound 2e ≈ 5.437; reverse bound 2e√2 ≈ 7.688. coeff(1/2) = 0, so act(A)(1) = 0 whereas A·1 = 1/2. | Correct coordinate direction, constants and integrality restriction. | none |
| 1.4 double bars and windows | A free double bar of length 8 and mass 1; B = 4; zero numerator and denominator | Im_2 has length 6; its quotient by Im_4 has length 4. Thus the window length is B, not 2B or B/2. For zero data, V = V₂ = Vy = 0, with all masses and dimensions 0. | Crop location and quotient denominator agree. | none |
| 1.5 crop length and injectivity | X = ℤ/p⁴, a = 1, b = 2; a = b = 0; injection p:ℤ/p → ℤ/p² | pX/p³X ≅ ℤ/p² has length 2 = b. At b = 0 the quotient is 0 and b·m = 0. For unequal lengths, reduction modulo p makes the nonzero injection into ℤ/p² the zero map ℤ/p → ℤ/p. | Equal bar lengths in the injectivity theorem are essential; the stated hypothesis excludes the counterexample. | none |
| 1.6 modes, flags and notches | canon twisted by 1 then −1; ratio; n = 4, thickness 1, notch indices 0, 2, 5 | Twists return (shape,shift) = (0, 0); flags are 1, 1, 0 for canon,sep,ratio. Notch thicknesses are 1/4, 1/2, 1; orders 1, 2, 4 = min(4,max(i, 1)). Internally μ(notch 0) ≤ log 2/n has residue 0 although order = 1. | No zero-thickness notch; no natural-subtraction error. | none |
| 2.7 printing, derived maps and Pairing | Counts; bands (1, 2) and (2, 4), p = 2, k = 1; replace high band by (3, 6) | 3+4+4+3+6+5+2 = 27 operations, 26 legal families and one internal permit. Pairing gives 2 = 2·1 and 4 = 2·2; replacement gives 3 ≠ 2·1. | Map sources and targets, operation count, and scaling direction agree. | none |
| 3.8 section page | Radix clause with m = 1; unit = 0 | logSize(1) = 0, so x ≈ 0 and dim V(x) = 0; dimensions of V(x)×V(y) and V(w) both equal unit·res y. At unit 0 the dimensions and both height requirements are 0. | Zero unit is allowed; it is not implicitly positive. | none |
| 3.9 cold page | Empty family; one slot at x = μ_s; full radial cell; negative x | Empty family: rank = 0 = unit·min(res x, 0) for widths. Singleton: rank = unit·res μ_s = dim X(s). Full cell: P(b)−P(a) = id−0 = id. At x = −1, unit 0 gives 0, while unit 1 gives −1. | The repaired Check distinguishes zero unit and the negative control. | repaired F02 |
| 3.10† flight page | Twist canon by e = 1 with A = p; ℚ(i) at 2 and 5; composition of shifts i,j,k | Corrected local matrix p^(0−1)·p = 1, of norm 1. diffLog at 2 = v₂(4)log 2/2 = log 2, so sepBill = 2 ord(s); at 5 it is 0. p^(j−k) p^(i−j) = p^(i−k). | Sign, ramification term and composition order agree. | none |
| 3.11 hot page | Positive twist; zero shift; ratio flag; a non-live slot | Write D = B·unit·res μ and c = unit·res(fare·ν). Twisted cost = −c; image in canon has dimension D−c, not D+c. At e = 0, c = 0 and image dimension = D. For ratio, flag = 0 and the slack terms are 0. At non-live s, Y = Vy(μ_s,p) independently of validity and menu membership. | Cost signs, boundary powers and the exceptional clause (18) agree. | none |
| 3.12 tray and edge pages | m = unwind(p,j,canon), p = q and p ≠ q; B = 2, mass 1, a free double bar | At q, cost = c and dim tray = 3B/2+c−c = 3; away from q, cost = c = 0 and dim tray = 3. Im_(B/2) in a length-4 bar also has length 3. For identity restriction s=t, edge = pour(tray∩0) = 0. | Distinguished-prime correction and quotient orientation agree. | none |
| 3.13† mask and price pages | A = 0 and A = 1, identical evaluations; menu {2, 3} | MM(0) consists of pairs with second evaluation 0; MM(1) is the equal-evaluation relation. If booking exponent is b, bookingNum = 6^b and htB(booked(1)) = b log 6/n, equal to the stated upper bound. Reversing the graph would constrain the wrong coordinate at A=0. | Graph orientation and single clearing multiplier agree. | none |
| 3.14 digit page | Arc endpoints b = a and b = ap; p = 2; x = s.t log p | Endpoint masses are unit·res(x log 1/log p) = 0 and unit·res(x log p/log p) = unit·res x. At the slot band, x log(s.b/s.a)/log p = μ_s, giving dimension B·unit·res μ_s, as for Y. | Endpoints, logarithm denominator and the surjectivity clause agree. | none |
| 3.15 lens page | p = 2, k = 1, bands (1, 2),(2, 4), both thicknesses 1, unit 1 | ν_t = 1/2−1/4 = 1/4; lens dimension = log 2/4 ≈ 0.173287. Source integral: 2^(−1) log 2·(1−1/2) = log 2/4. Low-kernel upper depth = 0, lower depth = log 2; high-lens thickness = 1+1/2 = 3/2. | Prime-power factor and low/high directions agree with both manuscript comparisons. | none |
| 3.16 pages and factories | Clause count; zero-unit trial; factory unit 1 | 9+13+12+23+14+1+1+13+12 = 98, excluding the two PricePage clauses. Zero trial: every dimension 0 = 0·res x. Factory: dim X(s) = res μ_s, dim V₂ = 2B res x, dim Vy = B res x. Rate 0 is tiny; standard 1/2 is not tiny. | Unit normalization and rate condition do mathematical work. | none |
| 4.17† tails | i = 0; i = ord(s); i larger than ord(s) | At 0 the target notch has mass unit·0, hence target 0 and kernel Y. At and beyond ord(s), notch = s and kernel(id) = 0. For i≤j, res_i = res_(j→i)∘res_j gives ker res_j ≤ ker res_i. | Tails decrease, with the correct endpoints. | none |
| 4.18 tensor definitions and universal order | Empty L, h=0; first and second differences; dual numbers over 𝔽₂ | Empty L gives no entries; I⁰ = R makes h=0 automatic. First difference gives ξ−1; for ξ=1+ε in 𝔽₂[ε]/ε² and I=(ε), it equals ε ≠ 0 while I²=0. Second difference gives ξ²−2ξ+1 = (ξ−1)², which is 0 in this ring. | Universal quantification, nilpotents and characteristic 2 behave correctly. | none |
| 4.18 gauge law | Zero-matrix A; unit family f=1; tail endpoint i≥ord(s) | A=0 gives composite 0 and image 0⊆tail(i+h). For f=1, spin=diag(1)=id; U remains chosen before A,A′,h,i. At i≥ord(s), tail(i)=tail(i+h)=0. The full quantified source is ∀f,label,k ∃U ∀A,A′,h,i. | Checks are consistent and the essential uniformity is preserved. | none |
| 4.21 integrality and products | K=ℚ, p=3; inverse twist of i in ℚ(i), p=2; K=𝔽₃ | At 3: norms of 2, 5, 10 are 1; of 3, 6 are 1/3; of 1/3 is 3, excluding it as a lift. At 2, both i and −i have norm 1. Over 𝔽₃ no v exists; constant p = constant 1/p = 0 is both a lift and a unit. | The theorems and repaired Checks hold, including the empty-embedding case. | repaired F01 |
| 4.21 noncommutative automorphism group | Splitting field of X³−2; α(r)=ζr, β(r)=r, β(ζ)=ζ² | αβ(r)=ζr, βα(r)=ζ²r, so the group is nonabelian. Nevertheless (fg)(σ)=f(σ)g(σ)=g(σ)f(σ), and v∘σ⁻¹ is a ring map. | The subring argument needs commutativity of K, not of its automorphism group. | none |
| 5.19 plus slots and air | Band (1/bar, 2/bar), thickness 1; onMiddle(0); strict boundary of AirPage(1) | 1/a=bar≤bar²; b=2/bar≤1<slotCap; t=1≤loft, so plus. It is not live since bar>slotCap. onDouble(0)=0 and onMiddle(0)=0. At res(y+h·s.b)=res x the required strict inequality becomes res x<res x, false. | Plus is wider than live; zero subobject and strict boundary agree with the source. | none |
| 5.20 wraps and longer bars | ℤ/p⁴, B=2, S=pX; ℤ/p³, B=1, S=pX; ℤ/p², B=2, S=0; B=0 | Drips are pX/p³X≅ℤ/p² (length 2), pX/p²X≅ℤ/p (length 1), and 0 (length 0, not 2). The third satisfies wrap conditions but 2B=4>2. At B=0, S=X and kerπ=S force Z=0, of length 0. | The extension 2B≤B′ is valid and necessary; filed case B′=2B stays a target. | none |

For the repaired 4.21(a), the proof is genuinely at arbitrary-field generality: fix σ and v; bounded evaluation values form a subring because max(1,1)=1 and 1·1=1. A generator σ↦σ⁻¹(a) evaluates using the ring map v∘σ⁻¹, so is bounded. Every lift is in this subring. For (b), closure under products gives the lift component and 1·1=1 gives the unit component. If there are no embeddings, the norm components are empty, while the product-closure argument still supplies the lift component. No assumption that the automorphism group is abelian is used.

### Source resolutions

All three works are available in the existing legal source cache at openai/math commit 25d68c071b4859f800ddbe07a3d51f37830104d2. No additional work or manifest entry was needed, and the manifest was not changed. No locator is flagged as unverified in the package. Rect means `lean/OAI/NumberTheory/RankCircuits/Rectangle`; RB means `lean/OAI/NumberTheory/EllipticRank/Rebase`. Formal locators below are declaration names in the named `.lean` files. Manuscript pages were read from their printed running heads.

| Target | Locator read | What was verified |
| --- | --- | --- |
| 1.1 Widths and live slots | OAI26lib Rect/Guards: basic, bigger, d, Width, Wide, Live and the gap/live theorems; RB/Raw: loft, ledge; RB/Budget: ledge_gaps, loft_gaps, d_roomy, d_small | The mid scales and inequality directions agree; widths are nonnegative, live is bounded in all three variables, and roomy changes d rather than the live cap. |
| 1.4 Motors, chassis and sheets | OAI26lib Rect/Boot: Motor, Chassis; Rect/Sheets: Liner, V, V₂, film, Vy; Rect/Track: track_zero, track_neg; Rect/Film: free_V₂_dim, free_Vy_dim | Track is tied to its gauge; plain den is bottom; film starts at B/2 and its quotient uses the B-roll. |
| 1.5 Crops | OAI26lib Rect/Crop: Obj.crop, Hom.crop, Obj.Free.crop, Hom.Injective.crop, Hom.Surjective.crop | The length theorem requires a,b≥0 and a+b≤B; injectivity requires equal ambient lengths; the surjective map theorem requires no freeness. |
| 1.6 Modes and notches | OAI26lib Rect/Mode: Mode, twist, Valid, load; Rect/HotPage: flag; Rect/SlotOrder: Slot's partial order; Rect/Notch: notch and its order/full/monotonicity laws; OAI26TSF Definition 16.9, printed p.441 | The internal three-shape mode is distinguished from the manuscript's wider lattice options. The positive station n and the max(i,1) endpoint rule are retained. |
| 2.7 Printings and plates | OAI26lib Rect/Plates: Printing, Plates, Flies; Rect/Symbols: vertical, FliesB, FliesV, Sub, derived maps and Pairing; OAI26TSF Definition 16.1, p.437 and Definition 16.8, p.440; OAI26BSD Definitions 3.30–3.33, pp.51–52 | All 27 operations have sources and targets; 26 are legal families and permit is internal. Pairing scales both endpoints upward by p^k, with k>0. Manuscript comparisons do not claim identical presentations. |
| 3.8 Section page | OAI26lib Rect/SectionPage: SectionPage's nine fields; OAI26TSF Definition 16.1, p.437 | unit is nonnegative, not positive; widths, Pass and the radix condition carry their stated hypotheses. Height and dimension clauses are hypotheses. |
| 3.9 Cold page | OAI26lib Rect/ColdPage: all 13 fields; OAI26TSF §16.1.3 and Definition 16.3, p.438; OAI26BSD Definitions 3.30–3.31, pp.51–52 | Small legal families, disjoint live slots and Width x are required. The manuscript's selected branch subsets are expressly outside this page's claim. The corrected empty-family Check is an added test. |
| 3.11 Hot page | OAI26lib Rect/HotPage: flag, powY and all 23 fields; OAI26TSF §16.1.6, p.440, Definition 16.9 and Theorem 16.10, pp.441–442 | The cost twist uses signed integers and subtracts the fare term. Clause 18 has only the non-live hypothesis, with neither menu membership nor mode validity imposed. |
| 3.12 Tray and edge pages | OAI26lib Rect/TrayPage: Seat, unwind, Mounts, TrayPage, edge, EdgePage; OAI26TSF §16.1.6, p.440 | The distinguished-prime correction, quotient square, unrestricted modes in clauses 3–6 and absence of a spare exponent in clauses 9–10 agree. |
| 3.14 Digit page | OAI26lib Rect/DigitPage: all 13 fields; OAI26TSF Definition 16.4, p.439 and §16.1.6, p.440; OAI26BSD Definition 3.81, pp.104–105 | Positive arc origin, nonnegative-width conditions and b≤ap keep the logarithmic factors defined. The preimage/roll formulas and arbitrary integral rescaling exponent agree. Definition 3.81 begins on the cited p.104 and continues on p.105. |
| 3.15 Lens page | OAI26lib Rect/LensPage: all 12 fields; OAI26TSF Definition 16.6 and Example 16.7, p.439 and §16.1.5, p.440; OAI26BSD Definition 4.13, p.122 and Theorem 4.14, p.123 | The inverse prime-power factor, positive k, low/high arrows, kernel-depth bounds and Frobenius relabelling agree. Broader manuscript nodes remain a comparison. |
| 4.18 Tensor units and gauge law | OAI26lib Rect/TensorLift; Rect/Gauges: UniversalOrder, TensorUnit, HasOrder, spin, Gauges.correct, sep_surj; OAI26BSD Definition 3.35, p.54 and §3.4.4, pp.58–60 | The external predicates are cited to their owner. U is chosen after f,label,k and before A,A′,h,i; it preserves the canonical image. The dyadic manuscript comparison is not a claimed proof of the all-prime predicate. |
| 4.21 Integral tensor lifts | OAI26lib Rect/TensorLift: TensorLift.one, mul, prod; RestrictionSpacesOfStationsPartIV §0.23; pinned subring and norm declarations below | The source supplies product closure of lifts, not the newly stated norm theorem. The README labels both clauses as its own derivations; the bounded-value subring argument proves them over every field. |
| 5.19 Plus slots and air | OAI26lib RB/Raw: Extra, PlusPage, onDouble, onMiddle, Air, AirPage; OAI26TSF §16.1, p.436 and OAI26BSD §3.4.1, p.50 | All three plus fields and nine air fields agree. The first air clause keeps its strict inequality and plus-slot domain; it is not replaced by the later live-slot hypotheses. |
| 5.20 Drips, mounts and wraps | OAI26lib RB/Mount: drip, Mount, Wrap, Wrap.free_drip | The surjection, kernel identity and containment of Im_B are retained. The proved 2B statement stays a target. The B′≥2B extension is separately derived from crop and free-bar exactness, rather than attributed to a nonexistent source theorem. |
| 3.16 Factory headline | OAI26lib Rect/Pages: Pages, Trial, Factory, Factory.dim_X, free_V₂, free_Vy and the other displayed consequences; OAI26TSF Theorem 16.10, pp.441–442; OAI26BSD Theorem 3.34, p.53 | Nine pages have 98 clauses; PricePage is separate. Factory carries unit=1, plainness and a tiny rebate. The consequences use these classes, not arbitrary plate data. |

### Headline signatures, elaboration and padding

The README's four headline groups are crops (1.5), wraps (5.20), normalized factory consequences (3.16(b)), and tensor-lift integrality/unit products (4.21). Their representation is:

| Headline | Suggested.lean | Result |
| --- | --- | --- |
| Crop freeness and injectivity | Module docstring, lines 26–29 | Names missing scale length-categories, rolling actions and free bars. These carriers are absent from both pins. |
| Wrap freeness, including B′≥2B | Same paragraph | Names the same missing carriers; no finite-cyclic substitute is offered. |
| Factory dimensions and hot-section freeness | Module docstring, lines 30–32 | Also names the missing station, gauge and plate carriers. |
| Integral tensor lifts | IsTensorLiftAt.norm_le_one, line 68 | Matches README 4.21(a), arbitrary field and prime, actual generators and ring embeddings. |
| Product of tensor units | IsTensorUnitAt.mul, line 74 | Matches README 4.21(b); both factors are units. |
| Kit coordinate comparison, additionally documented | Module docstring, lines 33–35 | Missing kit/transfer interface identified; the existing finite-basis equivalence is cited. |

`lake env lean` was run from the pinned content checkout on the original `Suggested.lean`: exit 0, only “declaration uses 'sorry'” at lines 68 and 74. Both individual Mathlib imports exist; there is no TauCeti import requiring a build. A separate elaborated copy included `#check @name` for all five declarations. Every definition and theorem retains its field instance, prime instance and universe; the two theorem types retain respectively σ,v and both unit hypotheses. No binder or README-generality discrepancy was found.

Both admitted theorems were probed separately with `rfl`, `infer_instance`, and `simp` with the three kept definitions, `map_mul` and `norm_mul` unfolded. No probe closed either goal; the probe file elaborated with just the two deliberate sorries. Exact one-lemma candidates were also compared by their statements: `Subring.mem_closure` identifies the predicate but gives no norm bound; `Subring.mul_mem` gives only the lift component, while `norm_mul` gives only the numerical component. No library theorem found states either whole conclusion. Neither declaration restates a Check or boundary case. All five package-owned identifiers in code font resolve to these three definitions and two theorems; no padding or absent statable headline was found.

### Native declarations and duplication by object

The following declarations were opened at the pins, not inferred from a name search:

| Declaration | Pinned file and line | Content and boundary relevant here |
| --- | --- | --- |
| Subring.closure, Subring.mem_closure | Mathlib/Algebra/Ring/Subring/Basic.lean:484,487 | Intersection of subrings containing a set; exactly the universal membership predicate, with no integral-value conclusion. |
| PadicComplex, PadicComplex.isNonarchimedean | Mathlib/NumberTheory/Padics/Complex.lean:206 | ℂ_p has the ultrametric inequality needed for sums in the bounded-value subring. |
| PadicComplex.charZero | Mathlib/NumberTheory/Padics/Complex.lean:248 | Excludes a unital ring map from 𝔽₃, supporting the repaired negative control. |
| norm_mul | Mathlib/Analysis/Normed/Ring/Basic.lean:774 | Multiplicativity under NormMulClass; NormedDivisionRing supplies that instance in Mathlib/Analysis/Normed/Field/Basic.lean:58. |
| Matrix.diagonal | Mathlib/Data/Matrix/Diagonal.lean:51 | Entries d(i) on the diagonal and 0 off it; does not require d to be invertible. |
| Int.castRingHom | Mathlib/Data/Int/Cast/Lemmas.lean:84 | Canonical ring map out of ℤ, valid also in positive characteristic and the zero ring used by universal-order tests. |
| Nat.le_ceil, Nat.ceil_mono | Mathlib/Algebra/Order/Floor/Semiring.lean:179,182 | The natural ceiling is an upper bound and is monotone. |
| Nat.ceil_natCast, Nat.ceil_lt_add_one | Mathlib/Algebra/Order/Floor/Semiring.lean:216,357 | Fixes naturals; the strict upper estimate explicitly requires a≥0. The README retains that qualification. |
| Module.Basis.equivFun | Mathlib/LinearAlgebra/Basis/Defs.lean:221 | A finite basis yields a coordinate linear equivalence. It does not supply the conjugate-size bounds or an internal kit. |
| Scheme.Modules.imageIdealSheaf_le_of_tensorLift | TauCeti/AlgebraicGeometry/IdealSheaf/TensorProduct.lean:350 | A tensor-product factorization of a locally free finite-type sheaf implies ideal containment. This search near-match is a different object from functions on field automorphisms. |

Object searches covered both pinned libraries, main and the open-roadmap index (including the roadmap search tools), and board packages. Generic subrings, norms, bases, matrices and ceilings are already cited instead of replanned. Scale length categories, rolling free bars and the station pages were not found in the pins. RestrictionSpacesOfStationsPartIV §0.23 owns the tensor predicates; the three native definitions in this acceptance file merely make the new arbitrary-field norm statements statable. The new result 4.21 explicitly locates its mathematical home there without requiring an edit to that unmerged supplier.

### Supplier resolution and order

Each `board:N` below means line N of `packages/<roadmap named in cites>/design/README.md`. Each `PR 8415:N` means `TauCetiRoadmap/PressureLawsAndTaggedPacketsPartIII/README.md` at head 2c122f3. Every supplier section was opened at that location. The table resolves all 128 section/prerequisite pairs carried in the Needs or layer dependency text, plus the new Check citation. It does not treat the existing list as a reason to omit its prerequisites from the individual Needs lines.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | RestrictionSpacesOfStations §1.6 | yes, board:178 | yes | slot order, bands, mass, slope and cells |
| 1.1 | RestrictionSpacesOfStations §1.7 | yes, board:209 | yes | parameters, scale bounds, lanes and fits |
| 1.1 | HyperfiniteLengthCategoriesPartII §1.1 | yes, board:647 | yes | growth and almost-order relations |
| 1.1 | HyperfiniteLengthCategoriesPartII §1.2 | yes, board:697 | yes | scales, moderate and tiny elements |
| 1.1 | HyperfiniteLengthCategoriesPartII §1.4 | yes, board:765 | yes | mid between ordered scales |
| 1.2 | RestrictionSpacesOfStations §1.1 | yes, board:49 | yes | row height and its row-sum bound |
| 1.2 | RestrictionSpacesOfStations §1.2 | yes, board:77 | yes | common clearing price and its laws |
| 1.2 | RestrictionSpacesOfStations §1.5 | yes, board:156 | yes | internal field, embeddings and matrices |
| 1.2 | RestrictionSpacesOfStations §1.7 | yes, board:209 | yes | parameters, scale bounds, lanes and fits |
| 1.2 | HyperfiniteLengthCategories §2.5 | yes, board:204 | yes | transfer including internal finite data |
| 1.2 | HyperfiniteLengthCategories §3.7 | yes, board:301 | yes | hyper arithmetic, log and ceiling |
| 1.2 | HyperfiniteLengthCategoriesPartII §1.1 | yes, board:647 | yes | growth and almost-order relations |
| 1.2 | HyperfiniteLengthCategoriesPartII §1.2 | yes, board:697 | yes | scales, moderate and tiny elements |
| 1.2 | PressureLawsAndTaggedPacketsPartIII Conventions | yes, PR 8415:34 | yes | Frobenius at an embedding and normalized different |
| 1.2 | PressureLawsAndTaggedPacketsPartIII §3.6 | yes, PR 8415:292 | yes | existence of Frobenius for Galois fields |
| 1.3 | RestrictionSpacesOfStations §1.1 | yes, board:49 | yes | row height and its row-sum bound |
| 1.3 | RestrictionSpacesOfStations §1.4 | yes, board:132 | yes | kit and conjugate/coordinate bounds |
| 1.3 | RestrictionSpacesOfStations §1.5 | yes, board:156 | yes | internal field, embeddings and matrices |
| 1.3 | RestrictionSpacesOfStations §1.7 | yes, board:209 | yes | parameters, scale bounds, lanes and fits |
| 1.3 | RestrictionSpacesOfStations §1.20 | yes, board:235 | yes | row-sum matrix size |
| 1.3 | RestrictionSpacesOfStations §1.21 | yes, board:253 | yes | general coordinate comparison and matrix bound |
| 1.3 | HyperfiniteLengthCategories §2.5 | yes, board:204 | yes | transfer including internal finite data |
| 1.4 | RestrictionSpacesOfStations §1.7 | yes, board:209 | yes | parameters, scale bounds, lanes and fits |
| 1.4 | RestrictionSpacesOfStations §2.8 | yes, board:286 | yes | rolls, antitony and commutation with maps |
| 1.4 | RestrictionSpacesOfStations §2.9 | yes, board:316 | yes | equal-length free bars, kernels and depth |
| 1.4 | RestrictionSpacesOfStations §2.10 | yes, board:350 | yes | free quotients and exactness |
| 1.4 | RestrictionSpacesOfStations §5.17 | yes, board:577 | yes | gauge, reductions and heights |
| 1.4 | RestrictionSpacesOfStations §5.18 | yes, board:601 | yes | reduction monotonicity and zero |
| 1.4 | HyperfiniteLengthCategoriesPartII §1.2 | yes, board:697 | yes | scales, moderate and tiny elements |
| 1.4 | HyperfiniteLengthCategoriesPartII §2.6 | yes, board:883 | yes | residue field, res and val |
| 1.4 | HyperfiniteLengthCategoriesPartIII §1.2 | yes, board:115 | yes | signatures, wires and arrows |
| 1.4 | HyperfiniteLengthCategoriesPartIII §2.4 | yes, board:191 | yes | length category at a scale |
| 1.4 | HyperfiniteLengthCategoriesPartIII §3.9 | yes, board:391 | yes | objects, subobjects, hull and leakage |
| 1.4 | HyperfiniteLengthCategoriesPartIII §3.14 | yes, board:522 | yes | subobjects as objects, quotients and induced maps |
| 1.5 | RestrictionSpacesOfStations §2.8 | yes, board:286 | yes | rolls, antitony and commutation with maps |
| 1.5 | RestrictionSpacesOfStations §2.9 | yes, board:316 | yes | equal-length free bars, kernels and depth |
| 1.5 | RestrictionSpacesOfStations §2.10 | yes, board:350 | yes | free quotients and exactness |
| 1.5 | HyperfiniteLengthCategoriesPartIII §3.12 | yes, board:463 | yes | maps, kernels, images, pairs and rank-nullity |
| 1.5 | HyperfiniteLengthCategoriesPartIII §3.13 | yes, board:498 | yes | injective/surjective maps and automorphisms |
| 1.5 | HyperfiniteLengthCategoriesPartIII §3.14 | yes, board:522 | yes | subobjects as objects, quotients and induced maps |
| 1.6 | RestrictionSpacesOfStationsPartIV §0.23 | yes, board:56 | yes | lattice modes, tensor generators, lifts/units, universal orders and lift products |
| 1.6 | RestrictionSpacesOfStations §1.6 | yes, board:178 | yes | slot order, bands, mass, slope and cells |
| 1.6 | RestrictionSpacesOfStations §1.7 | yes, board:209 | yes | parameters, scale bounds, lanes and fits |
| 1.6 | HyperfiniteLengthCategories §2.5 | yes, board:204 | yes | transfer including internal finite data |
| 1.6 | HyperfiniteLengthCategoriesPartII §1.2 | yes, board:697 | yes | scales, moderate and tiny elements |
| 1.6 | HyperfiniteLengthCategoriesPartII §2.6 | yes, board:883 | yes | residue field, res and val |
| 2.7 | RestrictionSpacesOfStations §1.5 | yes, board:156 | yes | internal field, embeddings and matrices |
| 2.7 | RestrictionSpacesOfStations §1.6 | yes, board:178 | yes | slot order, bands, mass, slope and cells |
| 2.7 | RestrictionSpacesOfStations §3.11 | yes, board:399 | yes | radial projectors and slices |
| 2.7 | HyperfiniteLengthCategories §3.6 | yes, board:248 | yes | internal maps and predicates |
| 2.7 | HyperfiniteLengthCategories §4.9 | yes, board:382 | yes | legal families |
| 2.7 | HyperfiniteLengthCategoriesPartIII §3.9 | yes, board:391 | yes | objects, subobjects, hull and leakage |
| 2.7 | HyperfiniteLengthCategoriesPartIII §3.12 | yes, board:463 | yes | maps, kernels, images, pairs and rank-nullity |
| 3.8 | RestrictionSpacesOfStations §5.17 | yes, board:577 | yes | gauge, reductions and heights |
| 3.8 | HyperfiniteLengthCategoriesPartII §1.1 | yes, board:647 | yes | growth and almost-order relations |
| 3.8 | HyperfiniteLengthCategoriesPartII §2.6 | yes, board:883 | yes | residue field, res and val |
| 3.8 | HyperfiniteLengthCategoriesPartIII §3.10 | yes, board:414 | yes | descending maps and binary products |
| 3.8 | HyperfiniteLengthCategoriesPartIII §3.12 | yes, board:463 | yes | maps, kernels, images, pairs and rank-nullity |
| 3.8 | HyperfiniteLengthCategoriesPartIII §3.13 | yes, board:498 | yes | injective/surjective maps and automorphisms |
| 3.9 | RestrictionSpacesOfStations §1.6 | yes, board:178 | yes | slot order, bands, mass, slope and cells |
| 3.9 | RestrictionSpacesOfStations §3.11 | yes, board:399 | yes | radial projectors and slices |
| 3.9 | HyperfiniteLengthCategoriesPartII §2.7 | yes, board:955 | yes | legal residue families and small types |
| 3.9 | HyperfiniteLengthCategoriesPartII §4.12 | yes, board:1304 | yes | residue sums over small types |
| 3.9 | HyperfiniteLengthCategoriesPartIII §3.12 | yes, board:463 | yes | maps, kernels, images, pairs and rank-nullity |
| 3.9 | HyperfiniteLengthCategoriesPartIII §3.13 | yes, board:498 | yes | injective/surjective maps and automorphisms |
| 3.9 | HyperfiniteLengthCategoriesPartIII §4.15 | yes, board:580 | yes | hyperfinite products and tuples |
| 3.10 | RestrictionSpacesOfStations §1.6 | yes, board:178 | yes | slot order, bands, mass, slope and cells |
| 3.10 | PressureLawsAndTaggedPacketsPartIII Conventions | yes, PR 8415:34 | yes | Frobenius at an embedding and normalized different |
| 3.11 | RestrictionSpacesOfStations §1.6 | yes, board:178 | yes | slot order, bands, mass, slope and cells |
| 3.11 | RestrictionSpacesOfStations §2.8 | yes, board:286 | yes | rolls, antitony and commutation with maps |
| 3.11 | RestrictionSpacesOfStations §2.9 | yes, board:316 | yes | equal-length free bars, kernels and depth |
| 3.11 | RestrictionSpacesOfStations §3.11 | yes, board:399 | yes | radial projectors and slices |
| 3.11 | HyperfiniteLengthCategoriesPartII §1.1 | yes, board:647 | yes | growth and almost-order relations |
| 3.11 | HyperfiniteLengthCategoriesPartII §1.2 | yes, board:697 | yes | scales, moderate and tiny elements |
| 3.11 | HyperfiniteLengthCategoriesPartII §2.6 | yes, board:883 | yes | residue field, res and val |
| 3.11 | HyperfiniteLengthCategoriesPartIII §3.12 | yes, board:463 | yes | maps, kernels, images, pairs and rank-nullity |
| 3.11 | HyperfiniteLengthCategoriesPartIII §3.13 | yes, board:498 | yes | injective/surjective maps and automorphisms |
| 3.12 | RestrictionSpacesOfStations §1.6 | yes, board:178 | yes | slot order, bands, mass, slope and cells |
| 3.12 | RestrictionSpacesOfStations §2.8 | yes, board:286 | yes | rolls, antitony and commutation with maps |
| 3.12 | RestrictionSpacesOfStations §2.9 | yes, board:316 | yes | equal-length free bars, kernels and depth |
| 3.12 | RestrictionSpacesOfStations §5.17 | yes, board:577 | yes | gauge, reductions and heights |
| 3.12 | HyperfiniteLengthCategoriesPartIII §3.9 | yes, board:391 | yes | objects, subobjects, hull and leakage |
| 3.12 | HyperfiniteLengthCategoriesPartIII §3.12 | yes, board:463 | yes | maps, kernels, images, pairs and rank-nullity |
| 3.12 | HyperfiniteLengthCategoriesPartIII §3.14 | yes, board:522 | yes | subobjects as objects, quotients and induced maps |
| 3.13 | RestrictionSpacesOfStations §1.6 | yes, board:178 | yes | slot order, bands, mass, slope and cells |
| 3.13 | RestrictionSpacesOfStations §1.7 | yes, board:209 | yes | parameters, scale bounds, lanes and fits |
| 3.13 | RestrictionSpacesOfStations §5.17 | yes, board:577 | yes | gauge, reductions and heights |
| 3.13 | HyperfiniteLengthCategoriesPartIII §2.6 | yes, board:251 | yes | zones, lattice and dimension |
| 3.13 | HyperfiniteLengthCategoriesPartIII §3.9 | yes, board:391 | yes | objects, subobjects, hull and leakage |
| 3.13 | HyperfiniteLengthCategoriesPartIII §3.10 | yes, board:414 | yes | descending maps and binary products |
| 3.13 | HyperfiniteLengthCategoriesPartIII §3.12 | yes, board:463 | yes | maps, kernels, images, pairs and rank-nullity |
| 3.13 | HyperfiniteLengthCategoriesPartIII §3.14 | yes, board:522 | yes | subobjects as objects, quotients and induced maps |
| 3.14 | RestrictionSpacesOfStations §1.6 | yes, board:178 | yes | slot order, bands, mass, slope and cells |
| 3.14 | RestrictionSpacesOfStations §2.8 | yes, board:286 | yes | rolls, antitony and commutation with maps |
| 3.14 | RestrictionSpacesOfStations §2.9 | yes, board:316 | yes | equal-length free bars, kernels and depth |
| 3.14 | RestrictionSpacesOfStations §3.11 | yes, board:399 | yes | radial projectors and slices |
| 3.14 | HyperfiniteLengthCategoriesPartII §1.1 | yes, board:647 | yes | growth and almost-order relations |
| 3.14 | HyperfiniteLengthCategoriesPartII §1.2 | yes, board:697 | yes | scales, moderate and tiny elements |
| 3.14 | HyperfiniteLengthCategoriesPartIII §3.12 | yes, board:463 | yes | maps, kernels, images, pairs and rank-nullity |
| 3.15 | RestrictionSpacesOfStations §1.6 | yes, board:178 | yes | slot order, bands, mass, slope and cells |
| 3.15 | RestrictionSpacesOfStations §2.8 | yes, board:286 | yes | rolls, antitony and commutation with maps |
| 3.15 | RestrictionSpacesOfStations §2.9 | yes, board:316 | yes | equal-length free bars, kernels and depth |
| 3.15 | HyperfiniteLengthCategoriesPartIII §3.12 | yes, board:463 | yes | maps, kernels, images, pairs and rank-nullity |
| 3.15 | HyperfiniteLengthCategoriesPartIII §3.13 | yes, board:498 | yes | injective/surjective maps and automorphisms |
| 3.16 | RestrictionSpacesOfStations §5.17 | yes, board:577 | yes | gauge, reductions and heights |
| 3.16 | RestrictionSpacesOfStations §5.18 | yes, board:601 | yes | reduction monotonicity and zero |
| 3.16 | RestrictionSpacesOfStations §5.19 | yes, board:628 | yes | height of zero |
| 3.16 | HyperfiniteLengthCategoriesPartII §1.1 | yes, board:647 | yes | growth and almost-order relations |
| 3.16 | HyperfiniteLengthCategoriesPartII §2.6 | yes, board:883 | yes | residue field, res and val |
| 3.16 | HyperfiniteLengthCategoriesPartIII §3.9 | yes, board:391 | yes | objects, subobjects, hull and leakage |
| 4.17 | HyperfiniteLengthCategoriesPartIII §3.12 | yes, board:463 | yes | maps, kernels, images, pairs and rank-nullity |
| 4.18 | RestrictionSpacesOfStationsPartIV §0.23 | yes, board:56 | yes | lattice modes, tensor generators, lifts/units, universal orders and lift products |
| 4.18 | HyperfiniteLengthCategories §2.5 | yes, board:204 | yes | transfer including internal finite data |
| 4.18 | HyperfiniteLengthCategories §3.6 | yes, board:248 | yes | internal maps and predicates |
| 4.18 | HyperfiniteLengthCategoriesPartIII §3.12 | yes, board:463 | yes | maps, kernels, images, pairs and rank-nullity |
| 4.18 | HyperfiniteLengthCategoriesPartIII §3.13 | yes, board:498 | yes | injective/surjective maps and automorphisms |
| 4.21 | RestrictionSpacesOfStationsPartIV §0.23 | yes, board:56 | yes | lattice modes, tensor generators, lifts/units, universal orders and lift products; predicates extend verbatim to fields; new norm theorem is owned here |
| 5.19 | RestrictionSpacesOfStations §1.6 | yes, board:178 | yes | slot order, bands, mass, slope and cells |
| 5.19 | RestrictionSpacesOfStations §2.8 | yes, board:286 | yes | rolls, antitony and commutation with maps |
| 5.19 | RestrictionSpacesOfStations §5.17 | yes, board:577 | yes | gauge, reductions and heights |
| 5.19 | HyperfiniteLengthCategoriesPartIII §3.9 | yes, board:391 | yes | objects, subobjects, hull and leakage |
| 5.19 | HyperfiniteLengthCategoriesPartIII §3.12 | yes, board:463 | yes | maps, kernels, images, pairs and rank-nullity |
| 5.19 | HyperfiniteLengthCategoriesPartIII §3.14 | yes, board:522 | yes | subobjects as objects, quotients and induced maps |
| 5.20 | RestrictionSpacesOfStations §2.8 | yes, board:286 | yes | rolls, antitony and commutation with maps |
| 5.20 | RestrictionSpacesOfStations §2.9 | yes, board:316 | yes | equal-length free bars, kernels and depth |
| 5.20 | RestrictionSpacesOfStations §2.10 | yes, board:350 | yes | free quotients and exactness |
| 5.20 | HyperfiniteLengthCategoriesPartIII §3.12 | yes, board:463 | yes | maps, kernels, images, pairs and rank-nullity |
| 5.20 | HyperfiniteLengthCategoriesPartIII §3.14 | yes, board:522 | yes | subobjects as objects, quotients and induced maps |
| 3.9 Check | HyperfiniteLengthCategoriesPartII §2.6(b) | yes, board:883 | yes | res fixes integers; added negative control |

The additional scope-only citation HyperfiniteLengthCategories §2.4 resolves at `packages/HyperfiniteLengthCategories/design/README.md`, line 159: it supplies internal types and the quotation. The exact supplier contracts and standing notation use these same sections. PressureLawsAndTaggedPacketsPartIII §§3.7–3.8 occur only as the surrounding programme's prism input, not as a need of this part. Later Parts III, V and VI are consumers, not prerequisites. All six suppliers precede this package in the permitted merge order; 1.4→1.5 and 4.18→4.21 are forward references without a return edge.

The required dependency check returned:

```text
depcheck: 140 roadmaps, 695 edges, 0 problem(s)
```

The required section check on the unmodified README returned:

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPacketsPartIII (#8415 at 2c122f3)
sections: 0 finding(s) against 9546b4a45952 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

These outputs contain no UPWARD or CYCLE. The zero section count is incomplete evidence because the indirect family lists are not followed. Repeating the prescribed section check on a copy with only 1.1's five prerequisites written directly produced these five resolutions, each ending “no roadmap has that name”: HyperfiniteLengthCategoriesPartII §§1.1, 1.2, 1.4 and RestrictionSpacesOfStations §§1.6, 1.7. Its summary was “sections: 5 finding(s) against 9546b4a45952”. The actual board sections are resolved in the first five table rows. This isolates R01 without modifying any package file or checker.

### Nearby roadmaps and ownership

The scopes read at the available open heads were RestrictionSpacesOfStationsPartIII (PR 9112, `TauCetiRoadmap/RestrictionSpacesOfStationsPartIII/README.md`, line 559), SimultaneousArithmeticRealizationPartIII (PR 8995, its README line 690), SamplingFromExpandingNetsPartII (PR 9109, its README line 663), SimultaneousArithmeticRealizationPartII (PR 8905, its README line 784), and ActivationOfProjectedProductsPartV (PR 8490, its README line 612). PartIII explicitly imports these pages and owns their consequences and rebasing, not their definitions. The realization roadmaps own different reel/motor constructions, the sampling roadmap owns sampling of maps, and Activation PartV owns station comparisons on its ready reels, not these scale length-category pages. The shared vocabulary does not identify their carriers. The package's conventions distinguish these meanings explicitly.

Overlap check: read RestrictionSpacesOfStationsPartIII, SimultaneousArithmeticRealizationPartIII, SamplingFromExpandingNetsPartII, SimultaneousArithmeticRealizationPartII and ActivationOfProjectedProductsPartV from the three closest-roadmap lists; station plates/pages belong here and are consumed by PartIII; scale length categories belong to HyperfiniteLengthCategoriesPartIII; free bars and gauges belong to RestrictionSpacesOfStations; tensor predicates belong to RestrictionSpacesOfStationsPartIV §0.23; Frobenius/different belong to PressureLawsAndTaggedPacketsPartIII. No competing ownership found.

### Downstream-use check

The Summary's crop and wrap headlines and the fair-boat conclusion it serves were tested clause by clause. The latter is a consumer theorem, not an existence theorem claimed here: `packages/RestrictionSpacesOfStationsPartVI/design/README.md`, §§1.1–1.4 (lines 66,87,146,167) defines the boat, fairness and hoist, and §5.31 (line 1021) states its theorem. The clause “for every fair boat” remains conditional on the supplied fairness class. The interfaces connect without replacing that class by arbitrary data.

Downstream use: crop freeness and injectivity, 6 clauses: length-category objects/maps → HyperfiniteLengthCategoriesPartIII §§2.4,3.9,3.12; rolling action/free bars → RestrictionSpacesOfStations §§2.8–2.9; crop quotient and induced map → 1.5(a), HyperfiniteLengthCategoriesPartIII §3.14; a,b≥0 and a+b≤B → 1.5(b); length b and mass m → 1.5(b); preservation of injectivity for equal ambient lengths → 1.5(c), RestrictionSpacesOfStations §2.9(a).

Downstream use: wraps in bars of length at least 2B, 6 clauses: X,U free of the same length B′ and mass of U → RestrictionSpacesOfStations §2.9; S≤X, Im_B(X)≤S → 5.20(a); π:S→Z surjective and kerπ=Im_B(S) → 5.20(a); B≥0, 2B≤B′ → 5.20(c); drip π(S∩U) → 5.20(a); free length B and mass m → 5.20(c), via 1.5 and RestrictionSpacesOfStations §2.10. The B′=2B target remains separately in 5.20(b).

Downstream use: every fair boat admits the required hoisted printing, 7 clauses: boat and Fair → RestrictionSpacesOfStationsPartVI §§1.1–1.2; printing and hoist → 2.7 and PartVI §1.3; nine pages → 3.8–3.16(a); gauge law → 4.18(c); air and AirPage → 5.19(b),(c); existence for every fair boat → PartVI §§1.4,5.31; prism input → PressureLawsAndTaggedPacketsPartIII §§3.7–3.8. The first two pages are inherited from Fair; this part does not claim to construct Fair.

The native tensor statement was also elaborated with its actual predicates, σ and v in the signature; no extra number-field assumption was needed. The other three groups cannot be probed against native carriers yet for the missing-carrier reasons in the module docstring; importing another roadmap's acceptance file would not be an allowed workaround.

### Fidelity to the filed text

The filed text of board issue 41561 was compared section by section. The classes remain definitions, the filed T1 routes remain T1, and the distinction between the manuscript theorem and the formal development is preserved. The coordinate additions filed under the roadmap on linear forms in logarithms follow their actual text into RestrictionSpacesOfStations §§1.20–1.21. The external mode and tensor definitions are carried as citations to RestrictionSpacesOfStationsPartIV §0.23. The corrected negative controls were additions to the filed mathematics, so their repair removes no filed statement. R01 concerns scheduling syntax, not a change to a filed hypothesis or conclusion.

| Filed section (board issue 41561) | Package section | Disposition |
| --- | --- | --- |
| §1 | 1.1 | reworded; scales, widths, live and dyadic retained |
| §2 | 1.2 | reworded; all sizes, predicates and ceiling laws retained; Frobenius citation follows Conventions and §3.6 |
| §3 | 1.3 | reworded; general comparison cited at RestrictionSpacesOfStations §§1.20–1.21, where its filed additions were placed |
| §4 | 1.4 | reworded; wire W and projection proj disambiguate the same objects |
| §5 | 1.5 | reworded; equal-length injectivity and surjectivity generality retained |
| §6 | 1.6 | cited: RestrictionSpacesOfStationsPartIV §0.23 for the external mode pair; internal modes, twists, flags and notches retained |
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
| §18 | 4.18 | cited: RestrictionSpacesOfStationsPartIV §0.23 for external definitions and lift products; internal definitions and uniform gauge law retained |
| §19 | 5.19 | reworded; plus, onMiddle, air and all page clauses retained |
| §20 | 5.20(a),(b) | reworded; original 2B theorem retained as a target beside the generalization |

Filed text: 20 sections compared; departures: none.

### Source independence and research scope

The fifteen sampled target passages were compared with their formal definitions and the manuscript comparisons in the source table. Five further passages from different sections were compared: matrix families and sizes in 1.2 with Rect/Manifest, coordinate bounds in 1.3 with Rect/Handling, the flight-page description in 3.10 with Rect/FlightPage, the mask/booking description in 3.13 with Rect/MaskPage, and tails in 4.17 with Rect/Tail. No copied explanatory passage, figure, table of examples or exercise collection was found; matching formulas and identifiers specify the intended objects.

Counting each source once per Locators paragraph gives 21 OAI26lib, 15 OAI26TSF and 8 OAI26BSD target/source pairs. OAI26lib is a module collection, not a book with a chapter contents page: its declaration groupings/imports were compared with the five mathematical layers. The manuscript contents were also read (OAI26TSF printed p.15; OAI26BSD printed p.12). There is no layer-to-chapter run copied from either manuscript. The dependency structure explains the main ordering: 2.7 needs the sheets of 1.4; hot needs flight; trays need hot; tails need hot/notches; the gauge law needs tails and integral tensor lifts; air needs the tray/mask interfaces, and wraps need crop/exactness. Common page order describes the fields of the interface rather than a new plan of either manuscript's chapters.

Source independence: 20 passages compared with 3 sources; no copied explanatory passage found; largest share OAI26lib, 21 of 44 target/source locator pairs. Formal module organization and both manuscript contents compared: independent mathematical grouping with the dependencies stated above.

Research link: The README and OpenAI (2026), OAI26TSF §16.1/Theorem 16.10 and OAI26BSD §3.4.1/Theorem 3.34, connect restriction dimensions, specialization and heights to the proposed finiteness and rank arguments. RestrictionSpacesOfStationsPartVI §1.4 uses these exact page predicates in its fair-boat theorem.

Scope: in scope by a maintainers' decision — Decision 1, “Roadmaps whose headline targets and central notions are carried by”, covers the unrefereed OpenAI formal collection and its research fit here. OAI26lib carries the station notions and crop/wrap/factory results; 4.21 and 5.20(c) are direct extensions. The field is algebra and number theory; native subrings, bases, matrices and ℂ_p provide the starting library objects.

The cached source headers identify OpenAI as author and openai/math as the repository; the manuscripts are preprints, not verified journal publications. The formal-source exception is applied only to these carried objects and direct derivations. Nothing in the supplied authorship evidence identifies these notions as the operator's own unpublished mathematics. No scope concern remains outside decision 1.

## Beyond the filed text

The substantive additions are 4.21, integrality of tensor lifts and products of tensor units for arbitrary fields, and 5.20(c), wraps in a bar of length B′≥2B. Both have visible derivations, with their boundary cases checked above. Added Checks, explicit supplier contracts and the two Lean headline statements supplement the filed text; none weakens a filed theorem. No new external supplier unit is supplied or required by this package.

## Not verifiable

- The external OAI formal development was read as cached source text and was not built. Its displayed proof terms and filed status were checked at the cited files; this report does not certify its transitive dependency closure or the three final arithmetic assemblies.
- The immediate PartVI consumer interface is readable and resolved above; future implementations of the later consumer roadmaps are not certified here.
- Remote semantic library search was unavailable. The duplication and missing-carrier conclusions use direct searches and opened declarations at both pins and the available roadmap heads instead.
- Automatic checks set aside as false positives: the five direct-citation probe messages ending “no roadmap has that name” for HyperfiniteLengthCategoriesPartII §§1.1,1.2,1.4 and RestrictionSpacesOfStations §§1.6,1.7, insofar as they allege absence of the supplier text. The board definitions are present at the table's locators. The five similarly unresolved board names in the citation inventory also resolve there. The original Needs-line indirection remains R01.

## Source issues

- none

## For the human reviewers

- The three predicates in `packages/RestrictionSpacesOfStationsPartII/Suggested.lean`, lines 48–63, adapt OAI26lib Rect/TensorLift and Gauges under different names. The manifest records Apache-2.0; licence compatibility of this adaptation remains a human decision.

<!-- tauceti-roadmap-review {"agent": "codex", "head": "f539917e6a4be3e6e04b85c55ba14c929fcddbbe", "job": "REV-PKG-RestrictionSpacesOfStationsPartII~2", "model": "gpt-6-astra", "scope": "decided", "supplier_gaps": "add", "worker": "chris-30"} -->
