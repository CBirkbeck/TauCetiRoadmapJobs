<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/45747#issuecomment-8085305524 -->
Review (claude) of fc9e974

Verdict: accepted

**Source independence:** 20 passages compared with 3 sources, none shared; largest share OAI26lib, 21 of 44 locators; contents compared with OAI26lib (its module order and imports) and with the contents of OAI26TSF §16.1 and OAI26BSD §3.4: independent, the order of the layers being forced by the dependency lines named under "Verified sound".

**Research link:** The README and OpenAI (2026), OAI26TSF §16.1/Theorem 16.10 and OAI26BSD §3.4.1/Theorem 3.34, connect restriction dimensions, specialization and heights to the proposed finiteness and rank arguments. RestrictionSpacesOfStationsPartVI §1.4 uses these exact page predicates in its fair-boat theorem.

**Scope:** in scope by a maintainers' decision — Decision 1, “Roadmaps whose headline targets and central notions are carried by”, covers the unrefereed OpenAI formal collection and its research fit here. OAI26lib carries the station notions and crop/wrap/factory results; 4.21 and 5.20(c) are direct extensions. The field is algebra and number theory; native subrings, bases, matrices and ℂ_p provide the starting library objects.

**For the human reviewers:** this review raises 1 question that a human decides (the scope of the roadmap, or a licence). It is in the section of that name at the end and does not change the verdict.

**Summary.** The package is accepted: the one finding of the previous review is repaired, every section's *Needs:* line now carries the supplier sections it uses, and no statement, Check, locator or Lean declaration changed. The fifteen sampled targets agree with the formal library and the two manuscripts at their locators, the acceptance file elaborates with `sorry` as its only warning, and the dependency and section checks are clean. There are two small corrections and three format notes, none blocking.

Source independence: 20 passages compared with 3 sources, none shared; largest share OAI26lib, 21 of 44 locators; contents compared with OAI26lib (its module order and imports) and with the contents of OAI26TSF §16.1 and OAI26BSD §3.4: independent, the order of the layers being forced by the dependency lines named under "Verified sound".

Research link: The README and OpenAI (2026), OAI26TSF §16.1/Theorem 16.10 and OAI26BSD §3.4.1/Theorem 3.34, connect restriction dimensions, specialization and heights to the proposed finiteness and rank arguments. RestrictionSpacesOfStationsPartVI §1.4 uses these exact page predicates in its fair-boat theorem.

Scope: in scope by a maintainers' decision — Decision 1, “Roadmaps whose headline targets and central notions are carried by”, covers the unrefereed OpenAI formal collection and its research fit here. OAI26lib carries the station notions and crop/wrap/factory results; 4.21 and 5.20(c) are direct extensions. The field is algebra and number theory; native subrings, bases, matrices and ℂ_p provide the starting library objects.

## C01 — The product of two tensor units is a one-line consequence of the definitions, so as an acceptance statement it asks an implementer for nothing

`IsTensorUnitAt.mul` in `packages/RestrictionSpacesOfStationsPartII/Suggested.lean` (line 74) is closed, on a scratch copy elaborated at the pins, by the term

    ⟨fun S h => S.mul_mem (hf.1 S h) (hg.1 S h), fun σ v => by simp [hf.2 σ v, hg.2 σ v]⟩

that is, by `Subring.mul_mem` on each subring and the multiplicativity of the norm. The probes `rfl`, `infer_instance`, `simp` with the three definitions unfolded, `aesop` and `exact` with one lemma do not close it, so it is not padding in the strict sense, but it tests nothing that the definitions do not already say. The integrality statement `IsTensorLiftAt.norm_le_one` is different: it needs the subring of bounded maps to be built, and none of the probes or one-line terms closes it.

The repair, if the author agrees, is to delete `IsTensorUnitAt.mul` from `Suggested.lean`; README 4.21(b) keeps the statement, and the Conventions sentence on formal statements and the module docstring then name only 4.21(a). The headline "tensor lifts are integral" stays stated.

## C02 — Section 4.21 and the supplier section it rests on each say that their subject belongs in the other roadmap

A reader who follows the two sentences goes round in a circle. README 4.21 (line 591) opens "This section belongs in RestrictionSpacesOfStationsPartIV Layer 0, beside the tensor lifts and tensor units of its §0.23, and is stated here", while RestrictionSpacesOfStationsPartIV §0.23, at the head of its open pull request (`TauCetiRoadmap/RestrictionSpacesOfStationsPartIV/README.md`, line 58), opens "This section belongs in RestrictionSpacesOfStationsPartII, beside its lattice modes and beside its tensor units and universal orders, and is stated here".

No object has two owners: the definitions are stated once, in RestrictionSpacesOfStationsPartIV §0.23, and cited here (1.6(a), 4.18(a), Scope and ownership); the integrality theorem is stated once, here, and RestrictionSpacesOfStationsPartIV states it nowhere (its §0.23(a)–(c) and its acceptance file were read). So this is wording, not ownership. The sentence of 4.21 would read true as "This section continues RestrictionSpacesOfStationsPartIV §0.23, which states the tensor lifts and tensor units, and is stated here"; or the sentence can stay and the Scope paragraph say in one clause that §0.23 is the place of statement of the definitions whichever roadmap they belong with.

## N01 — On the *Needs:* lines and in the Dependencies the sections of the three HyperfiniteLengthCategories roadmaps carry the roadmap's name and no section sign

The form (`HyperfiniteLengthCategoriesPartII 1.1`, stated in Conventions, line 35) departs from the house form with `§`. It loses no edge: read by the content repository's own reader on a tree holding the seven roadmaps, the 21 *Needs:* lines give 207 edges (81 own, 57 and 3 to RestrictionSpacesOfStations and its Part IV, 8, 20 and 37 to HyperfiniteLengthCategories and its Parts II and III, 1 to PressureLawsAndTaggedPacketsPartIII), none unresolved, and an id changed to 1.99 is reported. Each id has its own name before it, so none is a listed id that could be taken for this roadmap's own (3.9 cites both its own 2.7 and HyperfiniteLengthCategoriesPartII 2.7, and both are read). When those three roadmaps can be read by the section check, write the signed form and drop the Conventions sentence on the unsigned one.

## N02 — The *Needs:* line of 3.16 lists two sections that only its second Check uses

RestrictionSpacesOfStations §§5.18 and 5.19 stand on the *Needs:* line of 3.16 (line 512), and the Dependencies of Layer 3 say that the second Check alone uses them; 3.9 keeps its Check-only section off its *Needs:* line. One treatment for both would be clearer.

## N03 — The manifest places Definition 16.2 of OAI26TSF on p. 437, the README on pp. 437–438

The README is right (the definition begins on p. 437 and its comparison of costs is on p. 438); the `locator` of OAI26TSF in `sources.toml` could say "Definition 16.2 (pp. 437–438)".

## Verified sound

### The finding of the previous review

| Earlier finding | Repaired passage | Result |
| --- | --- | --- |
| F01 (P2): the supplier prerequisites were not on the sections' own *Needs:* lines | 1.1 now reads "*Needs:* RestrictionSpacesOfStations §§1.6 and 1.7; and HyperfiniteLengthCategoriesPartII 1.1, HyperfiniteLengthCategoriesPartII 1.2 and HyperfiniteLengthCategoriesPartII 1.4."; 4.21 reads "*Needs:* RestrictionSpacesOfStationsPartIV §0.23; and Mathlib `PadicComplex`, `PadicComplex.isNonarchimedean`, `norm_mul`."; Conventions (line 35): "The *Needs:* line of a section names every section it uses, of this roadmap, of the family's suppliers and of PressureLawsAndTaggedPacketsPartIII, and the Mathlib declarations it uses; the Dependencies of its layer repeat that list." | repaired (the form of three suppliers is N01) |

The repair changed the 21 *Needs:* lines, the five Dependencies paragraphs and one Conventions bullet, and nothing else (the two heads were compared line by line). On the changed text: for each of the 21 sections, every supplier section cited in its statement or route is on its *Needs:* line (21 of 21, no exception); the *Needs:* line and the section's sentence in the Dependencies name the same sections, except HyperfiniteLengthCategoriesPartII 2.6 for 3.9, which the Dependencies mark as used by its Checks alone; the own ids are unchanged and no section lists itself. The repaired pattern was looked for elsewhere: no "listed in the Dependencies" pointer remains, and the prose, Scope and supplier contracts cite all five family suppliers with the section sign (26 lines outside the *Needs:* lines and Dependencies cite the HyperfiniteLengthCategories roadmaps with the sign; the only unsigned ones there are the examples of the Conventions sentence itself).

### Adversarial pass

Rows marked † are statements no repair touched whose values the previous review computed; they were recomputed here for the sampled targets. Finite p-groups test the integer-time identities of free bars; checks of page predicates test consistency and conventions, not the existence of a model.

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| *Needs:* lines (changed) | all 21 lines read by the content repository's reader; one id replaced by 1.99 | 207 edges = 81 + 57 + 3 + 8 + 20 + 37 + 1, 0 unresolved; with 1.99: 1 unresolved, the other four edges of 1.1 kept | every supplier edge is read; no false own edge | none (N01) |
| 1.3 coordinates | ℚ(i), kit (1, i), cost 0, x = 1 + i; A = (1/2) over ℚ | surcharge = log 2 + 0 + 1 = 1.6931; coordinates (1, 1), |σ(x)| = 1.414 ≤ e^1.6931 = 5.44; backwards e^(1.6931 + 0.3466) = 7.69 ≥ 1; the exponent of the third bound is s + (rowHt A + (s + w)) = w + rowHt A + 2s; act((1/2))x = 0 ≠ x/2 | constants and the integrality restriction agree with Rect/Handling.lean (size_fwd, size_bwd, size_act) | none |
| 1.4 window | (ℤ/p⁴)^m, B = 2 | film = p·V₂ of length 3 = 3B/2; Im_B(film) = p³·V₂ of length 1 = B/2; Vy of length 2 = B; B/2 + B = 3B/2 ≤ 2B | the crop at (B/2, B) is inside the hypothesis of 1.5(b) | none |
| 1.5 crops | (ℤ/p³)², a = 1, b = 2; ℤ/p³, a = b = 2; a = −1, b = B + 1; x ↦ px : ℤ/p² → ℤ/p³ | pX/p³X ≅ (ℤ/p²)², length 2 = b; p²X ≅ ℤ/p, length 1 ≠ 2; with a = −1 the roll is the identity (RestrictionSpacesOfStations §2.8(a)), crop = X/Im_(B+1)(X) = X of length B ≠ B + 1; the injection is 0 modulo p | all three hypotheses 0 ≤ a, a + b ≤ B and equal lengths are needed and present | none |
| 1.6 notches and twists | n = 4, thickness 1, i = 0, 2, 5; twist(twist(sep, 3), −3) | thicknesses 1/4, 1/2, 1; orders 1, 2, 4 = min(4, max(i, 1)); notch(s, 5) = s as 4 ≤ 5; shape 1, shift 0 | agrees with Rect/Notch.lean (notch_t, notch_m, notch_full) | none |
| 3.8 section page | (9) at m = 1; unit = 0 | logSize(1) = 0, so x ≈ 0 and dim V(x) = 0; dim V(x) + dim V(y) = unit·(res x + res y) = unit·res w; at unit 0 every dimension is 0 | nine clauses, each with the hypotheses of Rect/SectionPage.lean | none |
| 3.9 cold page | I empty; I a point at x = μ_s; x = −1 without the width hypothesis | 0 = unit·min(res x, 0) as res x ≥ 0; unit·res μ_s = dim X(s); at x = −1, unit = 1: right side −1 against rank 0 | thirteen clauses as in Rect/ColdPage.lean; the width hypothesis does work | none |
| 3.10 flight page | the integral permit; ℚ(i) at 2 and at 5 | (4): (shift m′ − shift m″) + (shift m − shift m′) = shift m − shift m″; (9): −e + e = 0; diffLog(ℚ(i), 2) = 2·log 2/2 = log 2, ⌈1⌉ = 1, sepBill = 2·ord(s); at 5: 0 | twelve clauses, composition order and signs as in Rect/FlightPage.lean | none |
| 3.11 hot page | twist(canon, e), e ≥ 0; band (1, 2), t = 1; e = 0 in a ratio mode | cost = −unit·res(fare·ν); (23): B·unit·res μ − (0 − cost) = B·unit·res μ − unit·res(fare·ν); ν = 1/2 ≤ μ/a = 0.6931; (19) and (20) at e = h = 0 read 0 ≲ 0 | twenty-three clauses; (18) has no hypothesis beyond "not live", as in Rect/HotPage.lean (Y_off) | none |
| 3.13† mask and price | A = vert(1); menu {2, 3} | htB(booked A) = logSize(bookingNum) with htB(vert 1) = 0: equality in (b); bookingNum = 6^booking, logSize in [1.7918·floorWide, 1.7918·floorWide + 1.7918/n) | graph orientation, one clearing multiplier, hypotheses of both price clauses as in Rect/MaskPage.lean | none |
| 3.14 digit page | b = a and b = a·p in (6); (11) at p = 2, band (1, 2), t = 1 | masses unit·res(x·0) = 0 and unit·res x; at x = log 2, b = 2: unit·res(log 2·log 2/log 2) = unit·res μ_s | thirteen clauses with the width hypotheses of Rect/DigitPage.lean | none |
| 3.15 lens page | bands (1, 2) and (2, 4), thicknesses 1, p = 2, k = 1 | ν_t = 1/4; dim Lens = unit·res(0.1733); OAI26TSF Example 16.7: 1·1·2^(−1)·log 2·(1 − 1/2) = 0.1733; c₂ = 0 ≤ 0.1733 ≤ c₁·μ_s = (log 2)² = 0.4805 | twelve clauses; depths of (6), (7), (8) agree with OAI26BSD Definition 4.13 and Theorem 4.14 | none |
| 3.16 pages and factories (headline) | the count; unit = 0 on zero sections; unit = 1 | 9 + 13 + 12 + 23 + 14 + 1 + 1 + 13 + 12 = 98 (fields counted in the six sampled page files: 9, 13, 12, 23, 13, 12); zero model: every dimension 0 = 0·res x; factory: dim X(s) = res μ_s, masses res x | Pages, Trial, Factory as in Rect/Pages.lean; unit = 1 carries the content | none |
| 4.18(c) gauge law (headline consumer) | quantifier order in Rect/Gauges.lean | ∀ f, label, k ∃ U ∀ A, A′, h, i; U preserves range changeY(canon, sep) | "U depends on f, label and k, and not on A, A′, h or i" is the source's order | none |
| 4.21 tensor lifts (headline) | K = ℚ, p = 3; a field with no map to ℂ_p; the Lean carrier for a field of characteristic p | |2|₃ = |5|₃ = |10|₃ = 1, |3|₃ = |6|₃ = 1/3, |1/3|₃ = 3; for 𝔽₃ no ring map exists (ℂ_p has characteristic 0), every condition is empty; at the pin every ring automorphism of a field K is a term of `K ≃ₐ[ℚ] K` (scratch example elaborated), though `Algebra ℚ K` is not synthesized | README ("ring automorphisms", "every field") and Lean signature agree; (a) and (b) hold, vacuously without embeddings | none (C01) |
| 5.19 plus slots and air | band (1/bar, 2/bar), thickness 1; U = ⊥; boundary of AirPage(1) | 1/a = bar ≤ bar², b = 2/bar ≤ 1 < slotCap, 1 ≤ loft: plus; bar > slotCap: not live; onMiddle(⊥) = ⊥; res(y + h·s.b) = res x fails the strict inequality | three plus clauses and nine air clauses as in RB/Raw.lean | none |
| 5.20 wraps (headline) | ℤ/p⁴, B = 2, S = pX; ℤ/p³, B = 1, S = pX; ℤ/p², B = 2, S = 0; B = 0 | drips ℤ/p² (length 2), ℤ/p (length 1), 0 (length 0 ≠ 2); at B = 0, S = X and Z = 0, of length 0 | (c) re-derived: Ker_B = Im_(B′−B) ≤ Im_B needs B′ − B ≥ B; dim ρ_t(π D) = (B − t)·m on [0, B]; 2B ≤ B′ is needed | none |

### Sources: the seeded sample

All three works were read in the cache (openai/math at commit 25d68c0); no locator is flagged as unverified by the author, and none had to be fetched. For each sampled target the library file was read whole and set beside the README clause by clause.

| Target | Read | Verified |
| --- | --- | --- |
| 1.3 | OAI26lib Rect/Lanes.lean, Rect/Handling.lean; OAI26TSF p. 438 (line 21846); OAI26BSD p. 53 (line 2569) | coeff, act, coord, coords; surcharge = log[K : ℚ] + cost + 1; the three bounds with their exponents; overhead ≥ 0 and moderate at u; both manuscripts compare through B = (τ(ω_i)) |
| 1.4 | Rect/Boot.lean, Sheets.lean, Track.lean, Film.lean | motor fields (gauge of depth 2B, track laws on OK matrices only, unit ∈ R); liner with den = ⊥ by default; V, X, V₂, film at B/2, Vy; B_pos; free_V₂_dim and free_Vy_dim need p in the menu |
| 1.5 | Rect/Crop.lean | Free.crop needs 0 ≤ a, 0 ≤ b, a + b ≤ B; Injective.crop and quo_prefix need one length B for X and Y; Surjective.crop needs no freeness |
| 1.6 | Rect/Mode.lean, Notch.lean, HotPage.lean (flag); OAI26TSF Definition 16.9, p. 441 | three shapes and integer shifts; Valid; notch thickness min(s.t, max(i, 1)/n) and its four laws; the manuscript's splitting by Galois subfields and ratio option |
| 3.8 | Rect/SectionPage.lean; OAI26TSF §16.1.3, p. 438 | nine fields; unit ≥ 0 only; (9) for two summands |
| 3.9 | Rect/ColdPage.lean; OAI26TSF Definition 16.3, p. 438; OAI26BSD Definitions 3.30–3.31, pp. 51–52 | thirteen fields; (2) for a small index type of the lowest universe, a legal family, live and pairwise apart |
| 3.10 | Rect/FlightPage.lean; the library's IsInertia; OAI26TSF Definition 16.9, p. 441 and §16.1.5, p. 440 | Coherent, sepBill, ratioBill; twelve fields; depths 2tR_p/a and tℓ/a in the manuscript |
| 3.11 | Rect/HotPage.lean; OAI26TSF §16.1.6, p. 440, Definition 16.9 and Theorem 16.10, p. 441 | twenty-three fields; slack tℓ/b below and tℓ/a above; "loss of index zν" is on p. 441 |
| 3.13 | Rect/MaskPage.lean; RB/Budget.lean; OAI26TSF p. 438 (line 21884) | MM, emit, escape; MaskPage; booking, bookingNum, booked; OkB.booked, booking_ht, logSize_nn; both price clauses; the manuscript's deg S[w] = wν + Δ |
| 3.14 | Rect/DigitPage.lean; OAI26TSF Definition 16.4, p. 439 and §16.1.6, p. 440; OAI26BSD Definition 3.81, p. 104 | thirteen fields with their width hypotheses; b a width in (10), (12), (13) |
| 3.15 | Rect/LensPage.lean; OAI26TSF Definition 16.6 and Example 16.7, p. 439; OAI26BSD Definition 4.13, p. 122, Theorem 4.14, p. 123 | twelve fields under Pairing; bridge depth (t − w)·log p/(Pb) and high lens thickness w + t/P |
| 3.16 | Rect/Pages.lean; OAI26TSF Definition 16.1, p. 437, Theorem 16.10, p. 441; OAI26BSD Theorem 3.34, p. 53 | nine classes; Factory = plain trial, unit = 1, val(rate) ≺ 1 at v(h), PricePage; dim_X, dim_v, dim_v_bound, free_V₂, free_Vy |
| 4.21 | Rect/TensorLift.lean | the library has TensorLift, one, mul, prod and no norm bound: (a) and (b) are the roadmap's own, as the README says |
| 5.19 | RB/Raw.lean; OAI26TSF §16.1, p. 436; OAI26BSD §3.4.1, p. 50 | Extra; PlusPage (three fields, plain plates); onDouble, onMiddle; Air; AirPage (nine fields) |
| 5.20 | RB/Mount.lean | drip, Mounts.moves, lift, of_lift, drip_le; Wrap; ker_slice and free_drip at length 2B; wrap_crop for B ≥ 0; (c) is not in the library, as the README says |

Printed pages were read from the running heads: OAI26TSF Definitions 16.1–16.2 on p. 437, 16.3 on p. 438, 16.4, 16.6 and Example 16.7 on p. 439, 16.8 on p. 440, 16.9 and Theorem 16.10 on p. 441; OAI26BSD §3.4.1 on p. 50, Definition 3.30 on p. 51, 3.31–3.33 on p. 52, Theorem 3.34 on p. 53, Definition 3.35 on p. 54, §3.4.4 from p. 58, Definition 3.81 on p. 104, Definition 4.13 on p. 122, Theorem 4.14 on p. 123. The unsampled sections 1.1, 1.2, 2.7, 3.12, 4.17 and 4.18 were compared with the filed text clause by clause this round and with their sources by the previous review.

### Lean file, headline theorems and padding

`lake env lean` on `packages/RestrictionSpacesOfStationsPartII/Suggested.lean`, from the pinned content checkout: exit 0, the only diagnostics "declaration uses `sorry`" at lines 68 and 74. Both imports are Mathlib modules at the pin; no Tau Ceti module is imported. `#check @name` for the five declarations: each keeps `[Fact (Nat.Prime p)]` and `[Field K]`; `IsTensorLiftAt.norm_le_one` carries σ and v : K →+* ℂ_[p]; `IsTensorUnitAt.mul` both unit hypotheses. No `set_option`, no sorry'd data, `theorem` throughout, one module docstring, a docstring on each declaration.

Headline theorems of the README's Summary: crops of free bars (1.5), wraps (5.20), factories (3.16(b)), tensor lifts are integral (4.21). The last is stated (`IsTensorLiftAt.norm_le_one`, `IsTensorUnitAt.mul`); the first three are named in the module docstring as not statable, with the missing carriers (length categories at a scale, rolling actions, free bars, station parameters, gauges). A search of the pinned Mathlib and Tau Ceti for roll images, length categories and free bars found nothing, so the docstring's reasons hold. One-tactic probe on both sorried theorems (`rfl`, `infer_instance`, `simp` with the three definitions, `aesop`, `exact` with one lemma): none closes either; the one-line term that closes the second is C01. The five backticked names the README gives as its own are the five declarations of the file.

Library declarations opened at the pin: `Subring.closure` and `Subring.mem_closure` (Mathlib/Algebra/Ring/Subring/Basic.lean, 484 and 487); `PadicComplex` and `PadicComplex.isNonarchimedean` (Mathlib/NumberTheory/Padics/Complex.lean, 141 and 206), with `CharZero ℂ_[p]` at 248; `norm_mul` (Mathlib/Analysis/Normed/Ring/Basic.lean, 774); `Nat.le_ceil`, `Nat.ceil_mono`, `Nat.ceil_natCast`, `Nat.ceil_lt_add_one` (Mathlib/Algebra/Order/Floor/Semiring.lean, 179, 182, 216, 357, the last with its hypothesis 0 ≤ a, which the README keeps); `Module.Basis.equivFun` (Mathlib/LinearAlgebra/Basis/Defs.lean); `Matrix.diagonal` (Mathlib/Data/Matrix/Diagonal.lean, 51); `Int.castRingHom` (Mathlib/Data/Int/Cast/Lemmas.lean, 84); `AlgEquiv` (Mathlib/Algebra/Algebra/Equiv.lean, 41), which at the pin asks only for a scalar action, so `K ≃ₐ[ℚ] K` is defined for every field.

### Duplication and overlap

No declaration of the pinned libraries states 4.21(a) or (b). Among the roadmaps on main and the open roadmap pull requests, no other acceptance file declares tensor lifts or tensor units at a prime; RestrictionSpacesOfStationsPartIV states the definitions in its §0.23 and no integrality theorem (C02). The overlap report lists no other pull request changing this roadmap, no dropped id and no competing addition; main has no folder of this name, so this is no second copy. RestrictionSpacesOfStationsPartIII and RestrictionSpacesOfStationsPartVI, at their open heads, cite this roadmap's sections 1.1–1.6, 2.7, 3.8–3.16, 4.17, 4.18, 5.19 and 5.20, all of which exist here with those subjects. Every roadmap the README names as a consumer or for a different meaning of a word exists on main, in an open pull request or as a board package.

Overlap check: read RestrictionSpacesOfStationsPartIII, RestrictionSpacesOfStationsPartVI, RestrictionSpacesOfStations, RestrictionSpacesOfStationsPartIV and GlobalAndLocalRegisters (whose motor is a different notion, as the README's Conventions say); plates, pages, tails, the gauge law, air and wraps are owned here and consumed by Parts III and VI; station parameters, free bars, radial views and gauges by RestrictionSpacesOfStations; lattice modes, tensor lifts and units and universal orders are stated in RestrictionSpacesOfStationsPartIV §0.23 and cited here; nothing has two owners.

### Suppliers and order

All six suppliers precede this roadmap in the merge order. RestrictionSpacesOfStations, RestrictionSpacesOfStationsPartIV and PressureLawsAndTaggedPacketsPartIII were read at the heads of their open pull requests (6d21986, e5203eb, 2c122f3), the three HyperfiniteLengthCategories roadmaps in their accepted designs on the board (`packages/<name>/design/README.md`). The clauses the routes lean on were read in full: RestrictionSpacesOfStations §1.4(a) (the factor 2 in the last bound), §2.8(a)–(d), §2.9(a) and (d), §2.10(d) and (f), §5.17(a)–(b), §5.18(a), §5.19(a); RestrictionSpacesOfStationsPartIV §0.23 with (a)–(c); PressureLawsAndTaggedPacketsPartIII Conventions (Frobenius at v, Frob_v, diffLog = v_p(disc K)·log p/n_K) and §3.6(a); HyperfiniteLengthCategoriesPartII §1.2(d), §1.4(b), §2.6(a)–(b); HyperfiniteLengthCategoriesPartIII §3.9(c), §3.12(c), §3.14(a). For the other cited sections the heading and subject were confirmed at the line given; the designs stand at the lines the previous review read them at.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | RestrictionSpacesOfStations §§1.6 and 1.7 | yes, open head 6d21986: 1.6 at line 180, 1.7 at line 211 | yes | stamps, slots, order, μ, ν, cells; station parameters, settings (c), fit (d) |
| 1.1 | HyperfiniteLengthCategoriesPartII 1.1, HyperfiniteLengthCategoriesPartII 1.2 and HyperfiniteLengthCategoriesPartII 1.4 | yes, board design: 1.1 at line 647, 1.2 at line 697, 1.4 at line 765 | yes | ≼, ≺, ≤ₐ, =ₐ; scales, moderate, tiny; (b) mid with its two gaps |
| 1.2 | RestrictionSpacesOfStations §§1.1, 1.2, 1.5 and 1.7 | yes, open head 6d21986: 1.1 at line 49, 1.2 at line 77, 1.5 at line 158, 1.7 at line 211 | yes | rowHt, logHouse and their laws; clearing scalars, commonPrice, rowPrice; station fields, embeddings, internal primes; station parameters, settings (c), fit (d) |
| 1.2 | HyperfiniteLengthCategories 2.5 and HyperfiniteLengthCategories 3.7 | yes, board design: 2.5 at line 204, 3.7 at line 301 | yes | transfer; hyper arithmetic, hlog, ceiling |
| 1.2 | HyperfiniteLengthCategoriesPartII 1.1 and HyperfiniteLengthCategoriesPartII 1.2 | yes, board design: 1.1 at line 647, 1.2 at line 697 | yes | ≼, ≺, ≤ₐ, =ₐ; scales, moderate, tiny |
| 1.2 | PressureLawsAndTaggedPacketsPartIII Conventions | yes, open head 2c122f3: Conventions at line 17 | yes | Frobenius at v, Frob_v, diffLog |
| 1.2 | PressureLawsAndTaggedPacketsPartIII §3.6 | yes, open head 2c122f3: 3.6 at line 292 | yes | (a) a Frobenius at v exists for Galois K |
| 1.3 | RestrictionSpacesOfStations §§1.1, 1.4, 1.5, 1.7, 1.20 and 1.21 | yes, open head 6d21986: 1.1 at line 49, 1.4 at line 134, 1.5 at line 158, 1.7 at line 211, 1.20 at line 237, 1.21 at line 255 | yes | rowHt, logHouse and their laws; kits; bounds (a) with the factor 2; station fields, embeddings, internal primes; station parameters, settings (c), fit (d); row-sum size N(A); coordinates against conjugates |
| 1.3 | HyperfiniteLengthCategories 2.5 | yes, board design: 2.5 at line 204 | yes | transfer |
| 1.4 | RestrictionSpacesOfStations §§1.7, 2.8, 2.9, 2.10, 5.17 and 5.18 | yes, open head 6d21986: 1.7 at line 211, 2.8 at line 288, 2.9 at line 318, 2.10 at line 352, 5.17 at line 579, 5.18 at line 603 | yes | station parameters, settings (c), fit (d); rolls; ρ_t = id for t ≤ 0; (c)–(e); free bars; (a) Ker_t = Im_(B−t); criterion (d); (d) quotient by a free sub-bar; (f) X/Im_t free (t, m); reduction data (a); gauge with δ ≥ 0 (b); red_p(0) = 0, monotone |
| 1.4 | HyperfiniteLengthCategoriesPartII 1.2 and HyperfiniteLengthCategoriesPartII 2.6 | yes, board design: 1.2 at line 697, 2.6 at line 883 | yes | scales, moderate, tiny; R_G, val, res |
| 1.4 | HyperfiniteLengthCategoriesPartIII 1.2, HyperfiniteLengthCategoriesPartIII 2.4, HyperfiniteLengthCategoriesPartIII 3.9 and HyperfiniteLengthCategoriesPartIII 3.14 | yes, board design: 1.2 at line 115, 2.4 at line 191, 3.9 at line 391, 3.14 at line 522 | yes | signatures; length categories at a scale; objects, subobjects, hull, leakage; subobjects as objects, quotients |
| 1.5 | RestrictionSpacesOfStations §§2.8, 2.9 and 2.10 | yes, open head 6d21986: 2.8 at line 288, 2.9 at line 318, 2.10 at line 352 | yes | rolls; ρ_t = id for t ≤ 0; (c)–(e); free bars; (a) Ker_t = Im_(B−t); criterion (d); (d) quotient by a free sub-bar; (f) X/Im_t free (t, m) |
| 1.5 | HyperfiniteLengthCategoriesPartIII 3.12, HyperfiniteLengthCategoriesPartIII 3.13 and HyperfiniteLengthCategoriesPartIII 3.14 | yes, board design: 3.12 at line 463, 3.13 at line 498, 3.14 at line 522 | yes | maps, kernels, images, rank–nullity; injective, surjective, bijective maps; subobjects as objects, quotients |
| 1.6 | RestrictionSpacesOfStationsPartIV §0.23 | yes, open head e5203eb: 0.23 at line 56 | yes | lattice modes, T_p(K), tensor lifts and units, universal orders, (a) subring |
| 1.6 | RestrictionSpacesOfStations §§1.6 and 1.7 | yes, open head 6d21986: 1.6 at line 180, 1.7 at line 211 | yes | stamps, slots, order, μ, ν, cells; station parameters, settings (c), fit (d) |
| 1.6 | HyperfiniteLengthCategories 2.5 | yes, board design: 2.5 at line 204 | yes | transfer |
| 1.6 | HyperfiniteLengthCategoriesPartII 1.2 and HyperfiniteLengthCategoriesPartII 2.6 | yes, board design: 1.2 at line 697, 2.6 at line 883 | yes | scales, moderate, tiny; R_G, val, res |
| 2.7 | RestrictionSpacesOfStations §§1.5, 1.6 and 3.11 | yes, open head 6d21986: 1.5 at line 158, 1.6 at line 180, 3.11 at line 401 | yes | station fields, embeddings, internal primes; stamps, slots, order, μ, ν, cells; projectors, radial views, slices |
| 2.7 | HyperfiniteLengthCategories 3.6 and HyperfiniteLengthCategories 4.9 | yes, board design: 3.6 at line 248, 4.9 at line 382 | yes | internal maps and predicates; legal families |
| 2.7 | HyperfiniteLengthCategoriesPartIII 3.9 and HyperfiniteLengthCategoriesPartIII 3.12 | yes, board design: 3.9 at line 391, 3.12 at line 463 | yes | objects, subobjects, hull, leakage; maps, kernels, images, rank–nullity |
| 3.8 | RestrictionSpacesOfStations §5.17 | yes, open head 6d21986: 5.17 at line 579 | yes | reduction data (a); gauge with δ ≥ 0 (b) |
| 3.8 | HyperfiniteLengthCategoriesPartII 1.1 and HyperfiniteLengthCategoriesPartII 2.6 | yes, board design: 1.1 at line 647, 2.6 at line 883 | yes | ≼, ≺, ≤ₐ, =ₐ; R_G, val, res |
| 3.8 | HyperfiniteLengthCategoriesPartIII 3.10, HyperfiniteLengthCategoriesPartIII 3.12 and HyperfiniteLengthCategoriesPartIII 3.13 | yes, board design: 3.10 at line 414, 3.12 at line 463, 3.13 at line 498 | yes | descending wire maps, products; maps, kernels, images, rank–nullity; injective, surjective, bijective maps |
| 3.9 | RestrictionSpacesOfStations §§1.6 and 3.11 | yes, open head 6d21986: 1.6 at line 180, 3.11 at line 401 | yes | stamps, slots, order, μ, ν, cells; projectors, radial views, slices |
| 3.9 | HyperfiniteLengthCategoriesPartII 2.7 and HyperfiniteLengthCategoriesPartII 4.12 | yes, board design: 2.7 at line 955, 4.12 at line 1304 | yes | small types; residue sums |
| 3.9 | HyperfiniteLengthCategoriesPartIII 3.12, HyperfiniteLengthCategoriesPartIII 3.13 and HyperfiniteLengthCategoriesPartIII 4.15 | yes, board design: 3.12 at line 463, 3.13 at line 498, 4.15 at line 580 | yes | maps, kernels, images, rank–nullity; injective, surjective, bijective maps; hyperfinite products, tuples |
| 3.10 | RestrictionSpacesOfStations §1.6 | yes, open head 6d21986: 1.6 at line 180 | yes | stamps, slots, order, μ, ν, cells |
| 3.10 | PressureLawsAndTaggedPacketsPartIII Conventions | yes, open head 2c122f3: Conventions at line 17 | yes | Frobenius at v, Frob_v, diffLog |
| 3.11 | RestrictionSpacesOfStations §§1.6, 2.8, 2.9 and 3.11 | yes, open head 6d21986: 1.6 at line 180, 2.8 at line 288, 2.9 at line 318, 3.11 at line 401 | yes | stamps, slots, order, μ, ν, cells; rolls; ρ_t = id for t ≤ 0; (c)–(e); free bars; (a) Ker_t = Im_(B−t); criterion (d); projectors, radial views, slices |
| 3.11 | HyperfiniteLengthCategoriesPartII 1.1, HyperfiniteLengthCategoriesPartII 1.2 and HyperfiniteLengthCategoriesPartII 2.6 | yes, board design: 1.1 at line 647, 1.2 at line 697, 2.6 at line 883 | yes | ≼, ≺, ≤ₐ, =ₐ; scales, moderate, tiny; R_G, val, res |
| 3.11 | HyperfiniteLengthCategoriesPartIII 3.12 and HyperfiniteLengthCategoriesPartIII 3.13 | yes, board design: 3.12 at line 463, 3.13 at line 498 | yes | maps, kernels, images, rank–nullity; injective, surjective, bijective maps |
| 3.12 | RestrictionSpacesOfStations §§1.6, 2.8, 2.9 and 5.17 | yes, open head 6d21986: 1.6 at line 180, 2.8 at line 288, 2.9 at line 318, 5.17 at line 579 | yes | stamps, slots, order, μ, ν, cells; rolls; ρ_t = id for t ≤ 0; (c)–(e); free bars; (a) Ker_t = Im_(B−t); criterion (d); reduction data (a); gauge with δ ≥ 0 (b) |
| 3.12 | HyperfiniteLengthCategoriesPartIII 3.9, HyperfiniteLengthCategoriesPartIII 3.12 and HyperfiniteLengthCategoriesPartIII 3.14 | yes, board design: 3.9 at line 391, 3.12 at line 463, 3.14 at line 522 | yes | objects, subobjects, hull, leakage; maps, kernels, images, rank–nullity; subobjects as objects, quotients |
| 3.13 | RestrictionSpacesOfStations §§1.6, 1.7 and 5.17 | yes, open head 6d21986: 1.6 at line 180, 1.7 at line 211, 5.17 at line 579 | yes | stamps, slots, order, μ, ν, cells; station parameters, settings (c), fit (d); reduction data (a); gauge with δ ≥ 0 (b) |
| 3.13 | HyperfiniteLengthCategoriesPartIII 2.6, HyperfiniteLengthCategoriesPartIII 3.9, HyperfiniteLengthCategoriesPartIII 3.10, HyperfiniteLengthCategoriesPartIII 3.12 and HyperfiniteLengthCategoriesPartIII 3.14 | yes, board design: 2.6 at line 251, 3.9 at line 391, 3.10 at line 414, 3.12 at line 463, 3.14 at line 522 | yes | zones, dim; objects, subobjects, hull, leakage; descending wire maps, products; maps, kernels, images, rank–nullity; subobjects as objects, quotients |
| 3.14 | RestrictionSpacesOfStations §§1.6, 2.8, 2.9 and 3.11 | yes, open head 6d21986: 1.6 at line 180, 2.8 at line 288, 2.9 at line 318, 3.11 at line 401 | yes | stamps, slots, order, μ, ν, cells; rolls; ρ_t = id for t ≤ 0; (c)–(e); free bars; (a) Ker_t = Im_(B−t); criterion (d); projectors, radial views, slices |
| 3.14 | HyperfiniteLengthCategoriesPartII 1.1 and HyperfiniteLengthCategoriesPartII 1.2 | yes, board design: 1.1 at line 647, 1.2 at line 697 | yes | ≼, ≺, ≤ₐ, =ₐ; scales, moderate, tiny |
| 3.14 | HyperfiniteLengthCategoriesPartIII 3.12 | yes, board design: 3.12 at line 463 | yes | maps, kernels, images, rank–nullity |
| 3.15 | RestrictionSpacesOfStations §§1.6, 2.8 and 2.9 | yes, open head 6d21986: 1.6 at line 180, 2.8 at line 288, 2.9 at line 318 | yes | stamps, slots, order, μ, ν, cells; rolls; ρ_t = id for t ≤ 0; (c)–(e); free bars; (a) Ker_t = Im_(B−t); criterion (d) |
| 3.15 | HyperfiniteLengthCategoriesPartIII 3.12 and HyperfiniteLengthCategoriesPartIII 3.13 | yes, board design: 3.12 at line 463, 3.13 at line 498 | yes | maps, kernels, images, rank–nullity; injective, surjective, bijective maps |
| 3.16 | RestrictionSpacesOfStations §§5.17, 5.18 and 5.19 | yes, open head 6d21986: 5.17 at line 579, 5.18 at line 603, 5.19 at line 630 | yes | reduction data (a); gauge with δ ≥ 0 (b); red_p(0) = 0, monotone; ht(0) = 0 |
| 3.16 | HyperfiniteLengthCategoriesPartII 1.1 and HyperfiniteLengthCategoriesPartII 2.6 | yes, board design: 1.1 at line 647, 2.6 at line 883 | yes | ≼, ≺, ≤ₐ, =ₐ; R_G, val, res |
| 3.16 | HyperfiniteLengthCategoriesPartIII 3.9 | yes, board design: 3.9 at line 391 | yes | objects, subobjects, hull, leakage |
| 4.17 | HyperfiniteLengthCategoriesPartIII 3.12 | yes, board design: 3.12 at line 463 | yes | maps, kernels, images, rank–nullity |
| 4.18 | RestrictionSpacesOfStationsPartIV §0.23 | yes, open head e5203eb: 0.23 at line 56 | yes | lattice modes, T_p(K), tensor lifts and units, universal orders, (a) subring |
| 4.18 | HyperfiniteLengthCategories 2.5 and HyperfiniteLengthCategories 3.6 | yes, board design: 2.5 at line 204, 3.6 at line 248 | yes | transfer; internal maps and predicates |
| 4.18 | HyperfiniteLengthCategoriesPartIII 3.12 and HyperfiniteLengthCategoriesPartIII 3.13 | yes, board design: 3.12 at line 463, 3.13 at line 498 | yes | maps, kernels, images, rank–nullity; injective, surjective, bijective maps |
| 4.21 | RestrictionSpacesOfStationsPartIV §0.23 | yes, open head e5203eb: 0.23 at line 56 | yes | lattice modes, T_p(K), tensor lifts and units, universal orders, (a) subring |
| 5.19 | RestrictionSpacesOfStations §§1.6, 2.8 and 5.17 | yes, open head 6d21986: 1.6 at line 180, 2.8 at line 288, 5.17 at line 579 | yes | stamps, slots, order, μ, ν, cells; rolls; ρ_t = id for t ≤ 0; (c)–(e); reduction data (a); gauge with δ ≥ 0 (b) |
| 5.19 | HyperfiniteLengthCategoriesPartIII 3.9, HyperfiniteLengthCategoriesPartIII 3.12 and HyperfiniteLengthCategoriesPartIII 3.14 | yes, board design: 3.9 at line 391, 3.12 at line 463, 3.14 at line 522 | yes | objects, subobjects, hull, leakage; maps, kernels, images, rank–nullity; subobjects as objects, quotients |
| 5.20 | RestrictionSpacesOfStations §§2.8, 2.9 and 2.10 | yes, open head 6d21986: 2.8 at line 288, 2.9 at line 318, 2.10 at line 352 | yes | rolls; ρ_t = id for t ≤ 0; (c)–(e); free bars; (a) Ker_t = Im_(B−t); criterion (d); (d) quotient by a free sub-bar; (f) X/Im_t free (t, m) |
| 5.20 | HyperfiniteLengthCategoriesPartIII 3.12 and HyperfiniteLengthCategoriesPartIII 3.14 | yes, board design: 3.12 at line 463, 3.14 at line 522 | yes | maps, kernels, images, rank–nullity; subobjects as objects, quotients |

The dependency check:

    depcheck: 148 roadmaps, 760 edges, 0 problem(s)

The section check:

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: RestrictionSpacesOfStations (#9131 at 6d21986); PressureLawsAndTaggedPacketsPartIII (#8415 at 2c122f3); RestrictionSpacesOfStationsPartIV (#9137 at e5203eb)
    sections: 0 finding(s) against f4e66f83ce6e (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

No UPWARD, CYCLE or moved line. RestrictionSpacesOfStationsPartIV names this roadmap as a consumer in prose and cites none of its sections, so the two do not form a cycle. The order of the layers is forced: 2.7 needs 1.4; 3.11 needs 3.10, 3.12 needs 3.11 and 3.13 needs 3.12; 4.17 needs 3.11 and 4.18 needs 4.17; 5.19 needs 3.12 and 3.13, and 5.20 needs 1.5 and 3.12. The package states no gap; `additions.json` records one section, 4.21, of this roadmap itself, and nothing outside the folder changes. `metadata.toml` has `core = true` under a number-theory topic.

### Downstream use

The statements taken: the family's headline, from the Summary and the filed "Why it matters for the library", as RestrictionSpacesOfStationsPartVI §1.4(a) states it at its open head; and the crop and wrap theorems of the Summary.

Downstream use: every fair boat has a printing whose hoisted plates satisfy the pages, the gauge law and carry an air with the air page, 6 clauses: boat, Fair and hoist → RestrictionSpacesOfStationsPartVI §§1.1–1.3; printing → 2.7(a); Pages → 3.16(a) with 3.8–3.15; Gauges → 4.18(c) with 4.17 and RestrictionSpacesOfStationsPartIV §0.23; air and AirPage → 5.19(c); the prism statement → PressureLawsAndTaggedPacketsPartIII §3.7.

Downstream use: crops of free bars, 4 clauses: length category with a rolling action → HyperfiniteLengthCategoriesPartIII §2.4, RestrictionSpacesOfStations §2.8; free bar of length B and mass m → RestrictionSpacesOfStations §2.9; crop and crop(f) → 1.5(a) with HyperfiniteLengthCategoriesPartIII §3.14; conclusions → 1.5(b), (c).

Downstream use: wraps in bars of length at least 2B, 4 clauses: wrap (π surjective, Im_B(X) ≤ S, ker π = Im_B(S)) → 5.20(b); X and U free of one length B′ ≥ 2B → RestrictionSpacesOfStations §2.9; drip → 5.20(a); free of length B and mass m → 5.20(c), with (b) its case B′ = 2B.

In Lean, the statement of 4.21 was written on a scratch copy against the actual predicates; it needs no hypothesis the README lacks.

### Filed text

The filed text of board issue 41561 has twenty numbered sections in five layers; each was set beside its section here.

| Filed section (board issue 41561) | Here | Disposition |
| --- | --- | --- |
| §1 | 1.1 | reworded; (a)–(c) with the same scales and inequalities |
| §2 | 1.2 | reworded; (a)–(d) |
| §3 | 1.3 | reworded; the comparison filed as an addition to the roadmap on linear forms in logarithms follows that text to RestrictionSpacesOfStations §§1.20–1.21, where the board placed it |
| §4 | 1.4 | reworded |
| §5 | 1.5 | reworded |
| §6 | 1.6 | cited: RestrictionSpacesOfStationsPartIV §0.23 for the lattice mode; modes, twists, flags, validity and notches stated here |
| §7 | 2.7 | reworded; 27 operations, 26 legality fields, the derived operations and Pairing |
| §§8–15 | 3.8–3.15 | reworded; 9, 13, 12, 23, 14 + 1, 1 + 2, 13 and 12 clauses, the spare exponent written j |
| §16 | 3.16 | reworded |
| §17 | 4.17 | reworded |
| §18 | 4.18 | (a) cited: RestrictionSpacesOfStationsPartIV §0.23(a), which states the filed definitions and the closure of tensor lifts under products; (b), (c) reworded, the quantifier order of the gauge law as filed |
| §19 | 5.19 | reworded |
| §20 | 5.20(a), (b) | reworded; the filed statement at length 2B stays a target beside 5.20(c) |

Statuses are as filed (definitions, or T1 at the clauses the filed text gives). The end goal of the filed "Why it matters for the library" opens the Summary in the README's own words, with the three roadmaps that state it.

Filed text: 20 sections compared; departures: none

## Beyond the filed text

Section 4.21 (tensor lifts are integral; products of tensor units), clause 5.20(c) (wraps in bars of length at least 2B), the Checks, the supplier contracts and the two Lean statements. Each was checked above and is true and derived in the text.

## Not verifiable

- The formal library OAI26lib was read as text and not built; that its files contain no `sorry` or axiom, as the README says, was not checked beyond the files read.
- The clause-level content of the supplier sections not listed under "Suppliers and order" was confirmed by heading and subject this round; the previous review read each.
- Automatic checks set aside as false positives: the three citations reported as found nowhere (HyperfiniteLengthCategoriesPartII §1.4, HyperfiniteLengthCategoriesPartIII §3.14, HyperfiniteLengthCategories §2.5): the three roadmaps are accepted designs on the board, earlier in the merge order, and the sections exist there at the lines of the table.

## Source issues

- none

## For the human reviewers

- The three definitions of `packages/RestrictionSpacesOfStationsPartII/Suggested.lean` (lines 48–63) follow OAI26lib Rect/TensorLift.lean and Rect/Gauges.lean under other names; the manifest records Apache-2.0 for that repository. Whether that adaptation needs a notice is a licence question.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "fc9e97467e6ce3992e19c8bea31830c5dda369c3", "job": "REV-PKG-RestrictionSpacesOfStationsPartII~3", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x29"} -->
