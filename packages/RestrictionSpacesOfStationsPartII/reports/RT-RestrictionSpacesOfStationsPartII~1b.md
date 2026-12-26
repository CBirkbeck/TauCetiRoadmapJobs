<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/45747#issuecomment-8086607526 -->
Red team round 1 pass b (claude) of fc9e974

Verdict: accepted

> [!WARNING]
> **Possibly out of scope.** Field: number theory (mathematics). Every source is an unrefereed OpenAI Math Release preprint or its Lean library (verified in the texts); the maintainers' decision 1 (formal Lean developments) covers the plates, pages, crops, wraps and factories, which openai/math carries. It does not cover 4.21, the only statement of `Suggested.lean`, nor 5.20(c): both are the package's own, in no source. No author name matches the pull request's.
>
> A maintainer decides whether this roadmap belongs in the project. This is not a finding and does not change the verdict.

**Source independence:** 9 passages compared with 3 sources (OAI26TSF §§16.1.5–16.1.6, Definition 16.9, Theorem 16.10; OAI26BSD Definitions 3.35 and 4.13, §3.4.4; OAI26lib docstrings of Plates, TensorLift, Gauges), none shared beyond five consecutive words; largest share OAI26lib, 38 of 74 locators; contents compared with OAI26lib's file list: the five layers are the roadmap's own, sections 3.8–3.15 each restate one structure of one file, as the filed text prescribes.

**Research link:** the plates and pages are the formal form of the restriction-space hypotheses of OpenAI (2026), Finiteness of Tate–Shafarevich groups, §16.1, and of OpenAI (2026), On the Birch and Swinnerton-Dyer Conjecture, §3.4.1, which those manuscripts use for their finiteness and rank results; README Summary and OAI26TSF §16.1.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** Possibly out of scope: the only two statements of `Suggested.lean` (4.21) are the package's own additions, carried neither by the formal development nor by a refereed source. No finding; three small corrections and two format notes, none blocking. Every statement, Check and worked example was recomputed (table below), every supplier citation was opened at the supplier's current text, and the filed text was compared section by section.

## C01 — `IsTensorUnitAt.mul` follows from two library lemmas, so as an acceptance test it asks an implementer for nothing

A reader of `Suggested.lean` takes its two theorems for the roadmap's deep results; the second is a two-line consequence of the definitions. Reading `IsTensorUnitAt` and `IsTensorLiftAt` in `packages/RestrictionSpacesOfStationsPartII/Suggested.lean`: the first component of the conclusion is `fun S hS => S.mul_mem (hf.1 S hS) (hg.1 S hS)` (this is, word for word, how the collection's library proves its `TensorLift.mul`, Rect/TensorLift.lean, OAI26lib file of that name, lines 21–24 of the worker's extraction), and the second is `map_mul` and `norm_mul` applied to `hf.2 σ v` and `hg.2 σ v` (1·1 = 1). The repair is to delete `IsTensorUnitAt.mul` from `Suggested.lean`; README 4.21(b) keeps the statement, and the two mentions of the name in the README (the bullet "Formal statements" of the Conventions and 4.21(b)) lose their code font. `IsTensorLiftAt.norm_le_one` is not of this kind: its proof has to build the subring of integral maps and show that it contains T_p(K).

## C02 — 4.21 says it belongs beside §0.23 of RestrictionSpacesOfStationsPartIV, and that §0.23 says it belongs in this roadmap

A porter who follows both sentences moves each text into the other roadmap. The opening sentence of 4.21 (README line 591) reads "This section belongs in RestrictionSpacesOfStationsPartIV Layer 0, beside the tensor lifts and tensor units of its §0.23"; RestrictionSpacesOfStationsPartIV §0.23, at its open head, opens with "This section belongs in RestrictionSpacesOfStationsPartII, beside its lattice modes and beside its tensor units and universal orders" (its README, line 58), and its Scope repeats it (line 860). Ownership itself is single and in the right direction (the definitions in RestrictionSpacesOfStationsPartIV §0.23, earlier in the merge order; 4.21 here), so nothing is unowned. The smallest change is in the sentence of 4.21: say that 4.21 belongs with the definitions of tensor lifts and tensor units, which RestrictionSpacesOfStationsPartIV §0.23 states, and is stated here because that roadmap cannot take an addition yet. The same wording would fit the Scope bullet on 4.21 (line 701).

## C03 — The "Junk values" bullet lists a clause of the hot page as if it were a convention

In the Conventions (line 40) the bullet ends "and the hot object Y(s, p, m) of a slot s that is not live is the window Vy(μ_s, p) (3.11(18))". The four items before it are values fixed by definitions (the natural ceiling, Mathlib's log 0, coeff, den of plain sheets); this one is a hypothesis: Y is a free operation of a printing (2.7(a)), and it equals the window off the live slots only for plates that satisfy HotPage. A reader who meets Y(s, p, m) for a slot that is not live in a section that does not assume HotPage would take the equality for granted. Add "for plates satisfying the hot page" to that clause.

## N01 — The citations of the three HyperfiniteLengthCategories roadmaps on the *Needs:* lines carry no section sign

They are written with the roadmap's full name before every id (`HyperfiniteLengthCategoriesPartII 1.1`), as the Conventions say and as the last repair settled, because those roadmaps are board designs only; each id was checked here against the designs (table below, 65 rows). When they are on main or in an open pull request the signs come back, as the package's own report says: a note for the port, nothing to repair now.

## N02 — 3.8(8) restricts vy₂ to the films, which is HyperfiniteLengthCategoriesPartIII §3.14(a), and the *Needs:* line of 3.8 does not list that section

It reaches it only through 1.4. Add `HyperfiniteLengthCategoriesPartIII 3.14` to the line and to the Dependencies of Layer 3.

## Questions for the author

- The second Check of 3.16 ("The pages alone carry no content") starts from "a chassis with a plain liner v = ⊥ and unit = 0". Every clause of the nine pages does hold in that model (recomputed below), but the conclusion that Pages(z) does not force dim V(x) = res x needs one chassis to exist, that is, one motor: a gauge at G with labels the menu and depth 2B. I did not find in the README which Check of RestrictionSpacesOfStations Layer 5 supplies such a gauge; if one does, naming it would close the Check.

## The adversarial pass

Declarations of `Suggested.lean` (no `variable` block; every binder is in the declaration's own signature; `K ≃ₐ[ℚ] K` needs only `SMul ℚ K`, which every division ring has, as `AlgEquiv` is declared at the pin in Mathlib/Algebra/Algebra/Equiv.lean, so `[Field K]` suffices and K = 𝔽₃ is admitted):

| declaration | context | instances tried | values | result |
| --- | --- | --- | --- | --- |
| `tensorLiftGenerators` | `(p : ℕ) [Fact p.Prime] (K) [Field K]` | K = ℚ, p = 3; K = 𝔽₃, p = 3 | ℚ: {a : \|a\|_3 ≤ 1} = ℤ_(3); 𝔽₃: no ring map to ℂ_3 (3 = 0 against 3 ≠ 0), so all constants and twists | agrees with 4.18(a) and RestrictionSpacesOfStationsPartIV §0.23 (`σ.symm a` is σ⁻¹(a)) |
| `IsTensorLiftAt` | same, `{K}` | ℚ at 3: 3, 1/3 | 3 = 3·1 in every subring: lift; 1/3 excluded by 4.21(a), \|1/3\|_3 = 3 | agrees |
| `IsTensorUnitAt` | same | ℚ at 3: 2, 5, 3; 𝔽₃: 0 | \|2\|_3 = \|5\|_3 = 1 units; \|3\|_3 = 1/3 not; 𝔽₃: vacuous, 0 is a unit | agrees with 4.21 Checks |
| `IsTensorLiftAt.norm_le_one` | same | ℚ at 3 (f = 6); 𝔽₃ | \|6\|_3 = 1/3 ≤ 1; vacuous. Subring of maps with \|v(f σ)\| ≤ 1: 0, 1, sums (ultrametric), products; contains σ ↦ σ⁻¹(a) as v∘σ⁻¹ is a ring map | true as typed, generality of README 4.21(a) |
| `IsTensorUnitAt.mul` | same | 2·5 = 10 at 3; 2·3 = 6 | \|10\|_3 = 1; 6 is no unit, one factor not being one | true; C01 |

README targets:

| statement | instances tried | values on each side | result | change |
| --- | --- | --- | --- | --- |
| 1.1(b), (c) and Checks | band (1, 2), t = 1; t = 2·slotCap; loft | b = 2, 1/a = 1, t = 1 ≤ slotCap; μ = log 2 = 0.6931 < floorWide; 2·slotCap > slotCap; loft moderate at bigger, not at basic | hold | none |
| 1.2(c), (d) and Checks | p·1; scalar(1/2); x = log p/(2n), x = −1; m = 0 | ht = home/n = log p/n = fare(p, 1); ht = 0, price = log 2/n (b/2 integral forces logHouse b ≥ log 2); step = 1, fare = log p/n ≥ x; step = 0; home(0) = logSize(0) = 0 with logHouse = log⁺ | hold | none |
| 1.3(b) and Checks | ℚ(i), kit (1, i), cost 0, x = 1 + i; act((1/2)) | surcharge = log 2 + 1 = 1.6931; \|σx\| = 1.414 ≤ e^1.6931 = 5.44; coordinates 1 ≤ e^2.0397 = 7.69; n_K·e^cost·2 ≤ e^surcharge as 2 ≤ e; act = 0 | hold | none |
| 1.4(c) and Checks | (ℤ/p⁴)^m, B = 2 | film (ℤ/p³)^m, window (ℤ/p²)^m of length 2m = B·m; dims 2B, 3B/2, B/2, B times dim V(x) | hold | none |
| 1.5(b), (c) and Checks | (ℤ/p³)², (a, b) = (1, 2); ℤ/p³, (2, 2); x ↦ px on ℤ/p² → ℤ/p³; b = 0; b > B; b < 0 | (ℤ/p²)², length 2 mass 2; length 1 against 2; 1 ↦ p ≡ 0 mod p; crop = 0, free of length 0; both quotients by 0, f itself; both quotients 0 | hold; (c) holds for every b | none |
| 1.6(c) and Checks | band (1, 2), t = 1, n = 4, i = 2, 0; ord(s) ≤ i | thickness 1/2, order 2; thickness 1/4, order 1; i ≥ ord(s) ≥ 1 gives n·s.t ≤ i | hold | none |
| 2.7 Checks | counts; powY at e = 0; bands (1, 2), (2, 4), (3, 6) at p = 2 | 3 + 4 + 4 + 3 + 6 + 5 + 2 = 27, 26 legality fields (read in Rect/Plates.lean); vertical(p, 1) = 1; 2 = 2·1, 4 = 2·2; 3 ≠ 2 | hold | none |
| 3.8 Checks | m = 1 in (9) | logSize(1) = 0, dim V(x) = 0, vx(y, w, 1) bijective for y ≈ w; dims add as res(x + y) = res w | hold | none |
| 3.9 Checks | I a point; I empty; x = −1 without the width hypothesis | unit·res μ_s = dim X(s); 0 = unit·min(res x, 0) as res x ≥ 0; right side −unit against rank 0 | hold | none |
| 3.10 Checks | integral permit, clauses (1)–(12); ℚ(i) at 2; p ∤ disc | exponents: (4) adds, (9) −e + e = 0, (7), (8), (10)–(12) ≥ 0 (sepBill, ratioBill ≥ 0); diff(2) = 2·log 2/2 = log 2, sepBill = 2·ord(s); sepBill = 0 | hold | none |
| 3.11 Checks | twist(canon, e), e ≥ 0; e = 0 in a ratio mode, h = 0 | cost = −unit·res(fare·ν_s); range of dimension B·unit·res μ_s − unit·res(fare·ν_s), in [0, dim Y] as fare·ν_s ≤ (fare/s.a)·μ_s < bar·μ_s; both clauses read Y ≤ Y | hold; sign of (22) as in Rect/HotPage.lean, cost_twist_mass | none |
| 3.12 Checks | p ≠ q; p = q with m = twist(canon, −j) | (3B/2)·unit·res μ_s both times, cost = c at p = q; dim Y = dim T − (dim T − B·mass) = B·mass | hold; (7) as in Rect/TrayPage.lean, tray_dim_mass | none |
| 3.13(b) and Checks | A = vert 1; menu {2, 3} | htB = logSize(bookingNum), equality; logSize = booking·log 6/n in [floorWide·log 6, floorWide·log 6 + log 6/n) | hold | none |
| 3.14 Checks | b = a; b = a·p; x = s.t·log p, b = s.b | mass 0; mass unit·res x = dim V(x); mass unit·res μ_s, dimension B·unit·res μ_s = dim Y | hold | none |
| 3.15 Checks | bands (1, 2), (2, 4), t = 1, p = 2, k = 1 | ν_t = 1/4, dim Lens = 0.1733·unit; c₂ = 0, c₁·μ_s = (log 2)² = 0.4805 ≥ 0.1733; bounds reduce to 1 − t.a/t.b ≤ ℓ ≤ t.b/t.a − 1 | hold | none |
| 3.16 | count; zero model with unit = 0; factory | 9 + 13 + 12 + 23 + 14 + 1 + 1 + 13 + 12 = 98; every clause reads 0 = 0, a map of zero objects, or a flight clause of the integral permit, with red₂(⊥) = ⊥ and ht(⊥) = 0; unit = 1 gives dim X(s) = res μ_s | hold (see the question above) | none |
| 4.17 and Check | i = 0; i ≥ ord(s); i ≤ i′ | Y(notch(s, 0)) of mass 0, so the tail is Y; notch = s, tail ⊥; kernels nest by 3.11(3) | hold | none |
| 4.18 Checks | L = {1, 2}, k = (1, 0); L = {1, 2, 3}, k = (2, 1, 0); gauge law against Rect/Gauges.lean | (1, 1) entry ξ − 1, not in (x − 1)² over ℤ[x, x⁻¹]; ξ² − 2ξ + 1 = (ξ − 1)²; order of the four factors and of the quantifiers (U before A, A′, h, i) as in the field `correct` | hold | none |
| 4.21 and Checks | ℚ at 3; 𝔽₃ at 3; constants 1, p, 1/p | as in the first table; \|v(p)\| = 1/p, \|v(1/p)\| = p | hold | none |
| 5.19 Check | band (1/bar, 2/bar), t = 1; U = ⊥ | 1/a = bar ≤ bar², b = 2/bar ≤ 1 < slotCap, 1 < loft; bar > slotCap, not live; onMiddle(⊥) = ⊥ | hold | none |
| 5.20(b), (c) and Checks | ℤ/p⁴, B = 2, S = pX; ℤ/p³, B = 1, S = pX; ℤ/p², B = 2, S = 0; (ℤ/p²)², B = 1, U = ⟨(1, 0)⟩, S = {a ≡ b mod p} | ℤ/p², length 2 mass 1; ℤ/p, length 1 mass 1; drip 0 against dimension 2; S ∩ U = ⟨(p, 0)⟩, meets ker π = ⟨(p, p)⟩ in 0 = ρ₁(S ∩ U), drip of order p, length 1 mass 1 | hold; the hypothesis 2B ≤ B′ is needed | none |
| residues of elements that are not moderate (res = 0 there) | every use of res | B = res(bar), widths, h moderate at G, live data, 0 ≤ h ≤ bar: all moderate at G | no junk value enters | none |

Headline theorems (README Summary): crops of free bars (1.5), wraps (5.20), factories (3.16(b)), integrality of tensor lifts (4.21). The first three need length categories at a scale, rolling actions and, for factories, station parameters and gauges, none of which is in the pinned Mathlib or Tau Ceti; the module docstring names each with what it lacks. 4.21 is stated. No statable headline is absent; padding: C01.

## Supplier citations of the sections

RestrictionSpacesOfStations, RestrictionSpacesOfStationsPartIV and PressureLawsAndTaggedPacketsPartIII were read at the heads of their open pull requests; the three HyperfiniteLengthCategories roadmaps, which are neither on main nor in an open pull request, in their accepted designs on the board. All are earlier in the merge order.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | RestrictionSpacesOfStations §1.6 | yes, open pull request head | yes | Stamps, slots and cells |
| 1.1 | RestrictionSpacesOfStations §1.7 | yes, open pull request head | yes | Roofs and the parameters of a station |
| 1.1 | HyperfiniteLengthCategoriesPartII 1.1 | yes, board design | yes | Laws of orders of magnitude |
| 1.1 | HyperfiniteLengthCategoriesPartII 1.2 | yes, board design | yes | The horizon and the scales |
| 1.1 | HyperfiniteLengthCategoriesPartII 1.4 | yes, board design | yes | Density of scales |
| 1.2 | RestrictionSpacesOfStations §1.1 | yes, open pull request head | yes | Sizes of numbers and matrices |
| 1.2 | RestrictionSpacesOfStations §1.2 | yes, open pull request head | yes | Clearing prices |
| 1.2 | RestrictionSpacesOfStations §1.5 | yes, open pull request head | yes | Station fields and internal primes |
| 1.2 | RestrictionSpacesOfStations §1.7 | yes, open pull request head | yes | Roofs and the parameters of a station |
| 1.2 | HyperfiniteLengthCategories 2.5 | yes, board design | yes | Transfer and the quotation |
| 1.2 | HyperfiniteLengthCategories 3.7 | yes, board design | yes | Hyper arithmetic and internal arrays |
| 1.2 | HyperfiniteLengthCategoriesPartII 1.1 | yes, board design | yes | Laws of orders of magnitude |
| 1.2 | HyperfiniteLengthCategoriesPartII 1.2 | yes, board design | yes | The horizon and the scales |
| 1.2 | PressureLawsAndTaggedPacketsPartIII Conventions | yes, open pull request head | yes | Frobenius at v, Frob_v and diffLog are defined there |
| 1.2 | PressureLawsAndTaggedPacketsPartIII §3.6 | yes, open pull request head | yes | Places |
| 1.3 | RestrictionSpacesOfStations §1.1 | yes, open pull request head | yes | Sizes of numbers and matrices |
| 1.3 | RestrictionSpacesOfStations §1.4 | yes, open pull request head | yes | Kits |
| 1.3 | RestrictionSpacesOfStations §1.5 | yes, open pull request head | yes | Station fields and internal primes |
| 1.3 | RestrictionSpacesOfStations §1.7 | yes, open pull request head | yes | Roofs and the parameters of a station |
| 1.3 | RestrictionSpacesOfStations §1.20 | yes, open pull request head | yes | The row-sum size of a matrix over a number field |
| 1.3 | RestrictionSpacesOfStations §1.21 | yes, open pull request head | yes | Coordinates in a basis against conjugates; the regular representation |
| 1.3 | HyperfiniteLengthCategories 2.5 | yes, board design | yes | Transfer and the quotation |
| 1.4 | RestrictionSpacesOfStations §1.7 | yes, open pull request head | yes | Roofs and the parameters of a station |
| 1.4 | RestrictionSpacesOfStations §2.8 | yes, open pull request head | yes | Rolls |
| 1.4 | RestrictionSpacesOfStations §2.9 | yes, open pull request head | yes | Depth and free bars |
| 1.4 | RestrictionSpacesOfStations §2.10 | yes, open pull request head | yes | Exactness of free bars |
| 1.4 | RestrictionSpacesOfStations §5.17 | yes, open pull request head | yes | Reduction data and gauges |
| 1.4 | RestrictionSpacesOfStations §5.18 | yes, open pull request head | yes | Reduction operations |
| 1.4 | HyperfiniteLengthCategoriesPartII 1.2 | yes, board design | yes | The horizon and the scales |
| 1.4 | HyperfiniteLengthCategoriesPartII 2.6 | yes, board design | yes | The residue field and the residue map |
| 1.4 | HyperfiniteLengthCategoriesPartIII 1.2 | yes, board design | yes | Signatures |
| 1.4 | HyperfiniteLengthCategoriesPartIII 2.4 | yes, board design | not compared (heading read only) | Length categories at a scale |
| 1.4 | HyperfiniteLengthCategoriesPartIII 3.9 | yes, board design | yes | Objects, elements and subobjects |
| 1.4 | HyperfiniteLengthCategoriesPartIII 3.14 | yes, board design | yes | Subobjects as objects, quotients, leakage of subobjects |
| 1.5 | RestrictionSpacesOfStations §2.8 | yes, open pull request head | yes | Rolls |
| 1.5 | RestrictionSpacesOfStations §2.9 | yes, open pull request head | yes | Depth and free bars |
| 1.5 | RestrictionSpacesOfStations §2.10 | yes, open pull request head | yes | Exactness of free bars |
| 1.5 | HyperfiniteLengthCategoriesPartIII 3.12 | yes, board design | yes | Maps, images and kernels |
| 1.5 | HyperfiniteLengthCategoriesPartIII 3.13 | yes, board design | yes | Injective and surjective maps; isomorphisms |
| 1.5 | HyperfiniteLengthCategoriesPartIII 3.14 | yes, board design | yes | Subobjects as objects, quotients, leakage of subobjects |
| 1.6 | RestrictionSpacesOfStationsPartIV §0.23 | yes, open pull request head | yes | Lattice modes, tensor lifts, tensor units and universal orders |
| 1.6 | RestrictionSpacesOfStations §1.6 | yes, open pull request head | yes | Stamps, slots and cells |
| 1.6 | RestrictionSpacesOfStations §1.7 | yes, open pull request head | yes | Roofs and the parameters of a station |
| 1.6 | HyperfiniteLengthCategories 2.5 | yes, board design | yes | Transfer and the quotation |
| 1.6 | HyperfiniteLengthCategoriesPartII 1.2 | yes, board design | yes | The horizon and the scales |
| 1.6 | HyperfiniteLengthCategoriesPartII 2.6 | yes, board design | yes | The residue field and the residue map |
| 2.7 | RestrictionSpacesOfStations §1.5 | yes, open pull request head | yes | Station fields and internal primes |
| 2.7 | RestrictionSpacesOfStations §1.6 | yes, open pull request head | yes | Stamps, slots and cells |
| 2.7 | RestrictionSpacesOfStations §3.11 | yes, open pull request head | yes | Projectors and radial views |
| 2.7 | HyperfiniteLengthCategories 3.6 | yes, board design | yes | Internal maps, predicates, finiteness, the index |
| 2.7 | HyperfiniteLengthCategories 4.9 | yes, board design | yes | Spaces, laws, plots, legal elements |
| 2.7 | HyperfiniteLengthCategoriesPartIII 3.9 | yes, board design | yes | Objects, elements and subobjects |
| 2.7 | HyperfiniteLengthCategoriesPartIII 3.12 | yes, board design | yes | Maps, images and kernels |
| 3.8 | RestrictionSpacesOfStations §5.17 | yes, open pull request head | yes | Reduction data and gauges |
| 3.8 | HyperfiniteLengthCategoriesPartII 1.1 | yes, board design | yes | Laws of orders of magnitude |
| 3.8 | HyperfiniteLengthCategoriesPartII 2.6 | yes, board design | yes | The residue field and the residue map |
| 3.8 | HyperfiniteLengthCategoriesPartIII 3.10 | yes, board design | yes | Wire maps that descend; binary products |
| 3.8 | HyperfiniteLengthCategoriesPartIII 3.12 | yes, board design | yes | Maps, images and kernels |
| 3.8 | HyperfiniteLengthCategoriesPartIII 3.13 | yes, board design | yes | Injective and surjective maps; isomorphisms |
| 3.9 | RestrictionSpacesOfStations §1.6 | yes, open pull request head | yes | Stamps, slots and cells |
| 3.9 | RestrictionSpacesOfStations §3.11 | yes, open pull request head | yes | Projectors and radial views |
| 3.9 | HyperfiniteLengthCategoriesPartII 2.7 | yes, board design | yes | Legal residue families; small types |
| 3.9 | HyperfiniteLengthCategoriesPartII 4.12 | yes, board design | yes | Residue sums and averages at a scale |
| 3.9 | HyperfiniteLengthCategoriesPartIII 3.12 | yes, board design | yes | Maps, images and kernels |
| 3.9 | HyperfiniteLengthCategoriesPartIII 3.13 | yes, board design | yes | Injective and surjective maps; isomorphisms |
| 3.9 | HyperfiniteLengthCategoriesPartIII 4.15 | yes, board design | yes | Hyperfinite products and meets |
| 3.10 | RestrictionSpacesOfStations §1.6 | yes, open pull request head | yes | Stamps, slots and cells |
| 3.10 | PressureLawsAndTaggedPacketsPartIII Conventions | yes, open pull request head | yes | Frobenius at v, Frob_v and diffLog are defined there |
| 3.11 | RestrictionSpacesOfStations §1.6 | yes, open pull request head | yes | Stamps, slots and cells |
| 3.11 | RestrictionSpacesOfStations §2.8 | yes, open pull request head | yes | Rolls |
| 3.11 | RestrictionSpacesOfStations §2.9 | yes, open pull request head | yes | Depth and free bars |
| 3.11 | RestrictionSpacesOfStations §3.11 | yes, open pull request head | yes | Projectors and radial views |
| 3.11 | HyperfiniteLengthCategoriesPartII 1.1 | yes, board design | yes | Laws of orders of magnitude |
| 3.11 | HyperfiniteLengthCategoriesPartII 1.2 | yes, board design | yes | The horizon and the scales |
| 3.11 | HyperfiniteLengthCategoriesPartII 2.6 | yes, board design | yes | The residue field and the residue map |
| 3.11 | HyperfiniteLengthCategoriesPartIII 3.12 | yes, board design | yes | Maps, images and kernels |
| 3.11 | HyperfiniteLengthCategoriesPartIII 3.13 | yes, board design | yes | Injective and surjective maps; isomorphisms |
| 3.12 | RestrictionSpacesOfStations §1.6 | yes, open pull request head | yes | Stamps, slots and cells |
| 3.12 | RestrictionSpacesOfStations §2.8 | yes, open pull request head | yes | Rolls |
| 3.12 | RestrictionSpacesOfStations §2.9 | yes, open pull request head | yes | Depth and free bars |
| 3.12 | RestrictionSpacesOfStations §5.17 | yes, open pull request head | yes | Reduction data and gauges |
| 3.12 | HyperfiniteLengthCategoriesPartIII 3.9 | yes, board design | yes | Objects, elements and subobjects |
| 3.12 | HyperfiniteLengthCategoriesPartIII 3.12 | yes, board design | yes | Maps, images and kernels |
| 3.12 | HyperfiniteLengthCategoriesPartIII 3.14 | yes, board design | yes | Subobjects as objects, quotients, leakage of subobjects |
| 3.13 | RestrictionSpacesOfStations §1.6 | yes, open pull request head | yes | Stamps, slots and cells |
| 3.13 | RestrictionSpacesOfStations §1.7 | yes, open pull request head | yes | Roofs and the parameters of a station |
| 3.13 | RestrictionSpacesOfStations §5.17 | yes, open pull request head | yes | Reduction data and gauges |
| 3.13 | HyperfiniteLengthCategoriesPartIII 2.6 | yes, board design | not compared (heading read only) | Zones and their lattice |
| 3.13 | HyperfiniteLengthCategoriesPartIII 3.9 | yes, board design | yes | Objects, elements and subobjects |
| 3.13 | HyperfiniteLengthCategoriesPartIII 3.10 | yes, board design | yes | Wire maps that descend; binary products |
| 3.13 | HyperfiniteLengthCategoriesPartIII 3.12 | yes, board design | yes | Maps, images and kernels |
| 3.13 | HyperfiniteLengthCategoriesPartIII 3.14 | yes, board design | yes | Subobjects as objects, quotients, leakage of subobjects |
| 3.14 | RestrictionSpacesOfStations §1.6 | yes, open pull request head | yes | Stamps, slots and cells |
| 3.14 | RestrictionSpacesOfStations §2.8 | yes, open pull request head | yes | Rolls |
| 3.14 | RestrictionSpacesOfStations §2.9 | yes, open pull request head | yes | Depth and free bars |
| 3.14 | RestrictionSpacesOfStations §3.11 | yes, open pull request head | yes | Projectors and radial views |
| 3.14 | HyperfiniteLengthCategoriesPartII 1.1 | yes, board design | yes | Laws of orders of magnitude |
| 3.14 | HyperfiniteLengthCategoriesPartII 1.2 | yes, board design | yes | The horizon and the scales |
| 3.14 | HyperfiniteLengthCategoriesPartIII 3.12 | yes, board design | yes | Maps, images and kernels |
| 3.15 | RestrictionSpacesOfStations §1.6 | yes, open pull request head | yes | Stamps, slots and cells |
| 3.15 | RestrictionSpacesOfStations §2.8 | yes, open pull request head | yes | Rolls |
| 3.15 | RestrictionSpacesOfStations §2.9 | yes, open pull request head | yes | Depth and free bars |
| 3.15 | HyperfiniteLengthCategoriesPartIII 3.12 | yes, board design | yes | Maps, images and kernels |
| 3.15 | HyperfiniteLengthCategoriesPartIII 3.13 | yes, board design | yes | Injective and surjective maps; isomorphisms |
| 3.16 | RestrictionSpacesOfStations §5.17 | yes, open pull request head | yes | Reduction data and gauges |
| 3.16 | RestrictionSpacesOfStations §5.18 | yes, open pull request head | yes | Reduction operations |
| 3.16 | RestrictionSpacesOfStations §5.19 | yes, open pull request head | yes | Heights of a gauge: grading on pairs and flat zones |
| 3.16 | HyperfiniteLengthCategoriesPartII 1.1 | yes, board design | yes | Laws of orders of magnitude |
| 3.16 | HyperfiniteLengthCategoriesPartII 2.6 | yes, board design | yes | The residue field and the residue map |
| 3.16 | HyperfiniteLengthCategoriesPartIII 3.9 | yes, board design | yes | Objects, elements and subobjects |
| 4.17 | HyperfiniteLengthCategoriesPartIII 3.12 | yes, board design | yes | Maps, images and kernels |
| 4.18 | RestrictionSpacesOfStationsPartIV §0.23 | yes, open pull request head | yes | Lattice modes, tensor lifts, tensor units and universal orders |
| 4.18 | HyperfiniteLengthCategories 2.5 | yes, board design | yes | Transfer and the quotation |
| 4.18 | HyperfiniteLengthCategories 3.6 | yes, board design | yes | Internal maps, predicates, finiteness, the index |
| 4.18 | HyperfiniteLengthCategoriesPartIII 3.12 | yes, board design | yes | Maps, images and kernels |
| 4.18 | HyperfiniteLengthCategoriesPartIII 3.13 | yes, board design | yes | Injective and surjective maps; isomorphisms |
| 4.21 | RestrictionSpacesOfStationsPartIV §0.23 | yes, open pull request head | yes | Lattice modes, tensor lifts, tensor units and universal orders |
| 5.19 | RestrictionSpacesOfStations §1.6 | yes, open pull request head | yes | Stamps, slots and cells |
| 5.19 | RestrictionSpacesOfStations §2.8 | yes, open pull request head | yes | Rolls |
| 5.19 | RestrictionSpacesOfStations §5.17 | yes, open pull request head | yes | Reduction data and gauges |
| 5.19 | HyperfiniteLengthCategoriesPartIII 3.9 | yes, board design | yes | Objects, elements and subobjects |
| 5.19 | HyperfiniteLengthCategoriesPartIII 3.12 | yes, board design | yes | Maps, images and kernels |
| 5.19 | HyperfiniteLengthCategoriesPartIII 3.14 | yes, board design | yes | Subobjects as objects, quotients, leakage of subobjects |
| 5.20 | RestrictionSpacesOfStations §2.8 | yes, open pull request head | yes | Rolls |
| 5.20 | RestrictionSpacesOfStations §2.9 | yes, open pull request head | yes | Depth and free bars |
| 5.20 | RestrictionSpacesOfStations §2.10 | yes, open pull request head | yes | Exactness of free bars |
| 5.20 | HyperfiniteLengthCategoriesPartIII 3.12 | yes, board design | yes | Maps, images and kernels |
| 5.20 | HyperfiniteLengthCategoriesPartIII 3.14 | yes, board design | yes | Subobjects as objects, quotients, leakage of subobjects |

## The two checks

    depcheck: 150 roadmaps, 774 edges, 0 problem(s)

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: RestrictionSpacesOfStations (#9131 at 6d21986); PressureLawsAndTaggedPacketsPartIII (#8415 at 2c122f3); RestrictionSpacesOfStationsPartIV (#9137 at e5203eb)
    sections: 0 finding(s) against bf9de10230f2 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

No UPWARD or CYCLE line. The section check reads no id of the three HyperfiniteLengthCategories roadmaps (N01); those ids were checked by hand.

## Verified sound

- Declarations read: 5 of 5 (3 definitions, 2 theorems), each against README 4.21 and against RestrictionSpacesOfStationsPartIV §0.23. No `set_option`, no `lemma`, no sorry'd data, one module docstring, two Mathlib imports and no other.
- Targets read: 21 sections (1.1–1.6, 2.7, 3.8–3.16, 4.17, 4.18, 4.21, 5.19, 5.20), every line of the README, with the Conventions, Scope and supplier contracts.
- Checks tested: 50 of 50 recomputed (table above; the second Check of 3.16 up to the existence of a chassis, asked above); none false, none vacuous.
- Locators verified: OAI26TSF 12 of 12 (§16.1, §§16.1.3, 16.1.5, 16.1.6, Definitions 16.1–16.4, 16.6, 16.8, 16.9, Example 16.7, Theorem 16.10: printed pages 436–441 as cited); OAI26BSD 9 of 9 (§3.4.1, Definitions 3.30–3.33, 3.35, Theorem 3.34, §3.4.4, Definition 3.81, Definition 4.13, Theorem 4.14: printed pages as cited; the bridge depth (t − w)·log p/(Pb) and the high lens of thickness w + t/P are there); OAI26lib 6 of 31 files opened (Plates, TensorLift, Gauges, HotPage, TrayPage, Mount) and their cited declarations found with the cited statements; in 14 cached files no `sorry`, `axiom` or `native_decide`.
- Sibling citations checked: 128 rows above, all found; the sections of RestrictionSpacesOfStationsPartVI (§§1.2, 1.4, 5.31) and of PressureLawsAndTaggedPacketsPartIII (§§3.7, 3.8) named in Scope exist. RestrictionSpacesOfStationsPartIV's `Suggested.lean` declares no tensor lift, so no object is declared twice.
- Library: `PadicComplex.isNonarchimedean`, `Subring.mem_closure`, `AlgEquiv` read at the pin; no declaration of the pinned Mathlib or Tau Ceti states 4.21.
- Policy: the pull request changes only this package's folder; the one addition (4.21) is a section of this roadmap, as its supplier is still a pull request; no gap wording, no pull-request number, no line locator of a source in the README or the Lean file.
- Filed text: 20 sections compared (with the scope, ownership, notation, end-goal and sources paragraphs of board issue 41561); departures: none. §18(a) is carried as the citation of RestrictionSpacesOfStationsPartIV §0.23 and recalled in full in 4.18(a); the need of §3 for the roadmap on linear forms in logarithms follows its additions to RestrictionSpacesOfStations §§1.20 and 1.21; the clauses of §§8–16 and 19 were compared one by one (98 + 2 + 3 + 9), with the letters renamed and no hypothesis or sign changed; statuses as filed, 4.21 and 5.20(c) marked as stated here.

## Not verifiable

- HyperfiniteLengthCategoriesPartIII 2.4 and 2.6: headings read, statements not compared clause by clause.
- OAI26lib: 25 of the 31 cited files were not opened in this pass; the declaration lists of those sections rest on the earlier rounds.
- The downstream consumers InterpolationAtRetainedPlaces, RestrictionToSynchronizedIntervals, InternalWeakCurvesPartII and RestrictionSpacesOfStationsPartV are filed targets on the board with no roadmap text yet; what the README says they prove or use was not checked.
- No Lean was run in this pass: the one-step proof of C01 was read, not elaborated.

## Source issues

- none

Source independence: 9 passages compared with 3 sources (OAI26TSF §§16.1.5–16.1.6, Definition 16.9, Theorem 16.10; OAI26BSD Definitions 3.35 and 4.13, §3.4.4; OAI26lib docstrings of Plates, TensorLift, Gauges), none shared beyond five consecutive words; largest share OAI26lib, 38 of 74 locators; contents compared with OAI26lib's file list: the five layers are the roadmap's own, sections 3.8–3.15 each restate one structure of one file, as the filed text prescribes.
Research link: the plates and pages are the formal form of the restriction-space hypotheses of OpenAI (2026), Finiteness of Tate–Shafarevich groups, §16.1, and of OpenAI (2026), On the Birch and Swinnerton-Dyer Conjecture, §3.4.1, which those manuscripts use for their finiteness and rank results; README Summary and OAI26TSF §16.1.
Scope: POSSIBLY OUT OF SCOPE — field: number theory (mathematics). Every source is an unrefereed OpenAI Math Release preprint or its Lean library (verified in the texts); the maintainers' decision 1 (formal Lean developments) covers the plates, pages, crops, wraps and factories, which openai/math carries. It does not cover 4.21, the only statement of `Suggested.lean`, nor 5.20(c): both are the package's own, in no source. No author name matches the pull request's.

## For the human reviewers

- Scope: 4.21(a), (b) (`IsTensorLiftAt.norm_le_one`, `IsTensorUnitAt.mul`) and 5.20(c) are stated by the package with written routes and are in neither openai/math (Rect/TensorLift.lean has three theorems, none of them these) nor a refereed source.
- Licence: sections 2.7 and 3.8–3.15 restate the fields of the structures of openai/math (Apache-2.0, machine-written, no copyright line in the files) one by one and in the files' order, as the filed text of board issue 41561 asks.
- Ownership: RestrictionSpacesOfStationsPartIV §0.23 and 4.21 here each say they belong in the other roadmap (C02); which roadmap finally owns tensor lifts is a maintainer's choice.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "fc9e97467e6ce3992e19c8bea31830c5dda369c3", "job": "RT-RestrictionSpacesOfStationsPartII~1b", "model": "fable", "scope": "flagged", "supplier_gaps": "add", "worker": "chris-x27"} -->
