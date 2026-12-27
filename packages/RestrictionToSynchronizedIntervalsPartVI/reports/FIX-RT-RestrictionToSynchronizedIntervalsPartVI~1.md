# FIX-RT-RestrictionToSynchronizedIntervalsPartVI~1

Both red-team passes are "accepted" with **no finding**. Pass a (RT-RestrictionToSynchronizedIntervalsPartVI~1a) has C01, C02, N01 and N02. Pass b (RT-RestrictionToSynchronizedIntervalsPartVI~1b) has C01–C05 and N01–N04.

- Every item was checked against the suppliers at the heads they are read at, and against the filed text.
- All are true. They are applied, except two parts, disputed below: part of b/C05 and part of b/N01.
- Files changed: `packages/RestrictionToSynchronizedIntervalsPartVI/README.md` and `Suggested.lean`.
- Unchanged: `metadata.toml`, `sources.toml`, `additions.json` (`{"additions": []}`) and `design/plan.json` (its `gaps` list is empty).

## Small corrections and format notes applied

| Item | What was verified | Change (old → new) |
| --- | --- | --- |
| ~1a/C01, ~1b/C03(ii) | RestrictionSpacesOfStationsPartII at head c369113. §1.2(a) only defines load(e) = e/n. §1.6(b) states "load(0) = 0 and load is additive". The filed §11 route cites "RSS-II §6(b)". | Route of 1.11, Seat step: "(RestrictionSpacesOfStationsPartII §1.2(a))" → "§1.6(b)". 1.11's Needs line already lists §1.6. |
| ~1b/C03(i) | sepBill(s, p) = 2·ord(s)·⌈diff(p)/log p⌉ is defined in RestrictionSpacesOfStationsPartII §3.10 (head c369113). RestrictionSpacesOfStationsPartIII §1.6(d) (head cd41dea) only bounds fare(p, sepBill(s, p)) and defines the toll. | **RSS-II contract:** adds "§3.10 (sepBill(s, p) = …)". **RSS-III contract:** "sepBill and gapBill" → "the bound on fare(p, sepBill(s, p)) of 1.6(d), the toll and gapBill". **Check of 1.11:** the quoted formula now cites RestrictionSpacesOfStationsPartII §3.10. This matches the filed preamble ("RSS-II … §10 (Coherent, sepBill)"). |
| ~1a/C02, ~1b/N03 (first half) | HyperfiniteLengthCategoriesPartIII §2.22(a) (board design): an algebraic length category has no laws, no legality and no index types. So the K² example is not an instance of 1.6(b). | Check of 1.6 gains: "with ℕ in place of ℕˢ: that model has no hypernaturals and no legal families, so this tests the algebra of (b) and is not an instance of it". |
| ~1b/N03 (second half) | In 2.15(c), f maps ℝˢ → R_G. For C > 0, f(x) = (γ − C)·res x meets the linear-error variant with equality, since res is additive on G-moderate elements (HyperfiniteLengthCategoriesPartII §2.6(b)). Then f(a′) − f(a) < γ·res(a′ − a) exactly when C·res(a′ − a) > 0. | Check of 2.15(c): "(γ − C)·x" → "(γ − C)·res x" (and res on every difference); "when a < a′" → "when res(a′ − a) > 0". |
| ~1b/C04 | RestrictionSpacesOfStationsPartII §2.7: Pairing(s, t, p, k) includes "p is in the menu". Its own Check reads "With 2 in the menu, …". | Check "A pairing at 2" of 2.14 now opens "With 2 in the menu,". |
| ~1b/C01 | `exists_isUnit_add_eq_of_finite` follows from `exists_isUnit_add_eq_of_semilocal` and the library facts 1.4(a′) already names (`isArtinian_of_finite`, the instance `Finite (MaximalSpectrum R)`, and char ≠ 2 gives more than two elements). As a line of the acceptance test it asks for nothing more. No roadmap, package or board text cites the name (grep of content main and the board). | **Suggested.lean:** theorem deleted, with its docstring bullet. **README 1.4(a):** loses the backticked name. **Conventions "Formal statements":** names only `exists_isUnit_add_eq_of_semilocal` and says that 1.4(a) follows from it and is stated in the README only. The README statement of 1.4(a), the filed one, is unchanged. |
| ~1b/C02 | No section uses 1.4(a) or 1.4(a′): 1.5 uses only 1.4(c). | Module docstring, first paragraph: it states the headlines where statable, and none of the five is. It also states 1.4(a′), a general ring-theoretic statement of the README that no later section uses. |
| ~1a/N01, ~1b/C05 (last sentence) | The section check reads these against the open heads: RestrictionToSynchronizedIntervals (#9486 at 25ea784) has §4.11(b); RestrictionToSynchronizedIntervalsPartIII (#9483 at 538a9fc) has §1.2(c)–(d). | **Needs lines of 1.9 and 2.14 and both Dependencies paragraphs:** "RestrictionToSynchronizedIntervals 4.11" → "§4.11", and "RestrictionToSynchronizedIntervalsPartIII 1.2" → "§1.2". **Conventions sentence on the bare form:** now names only HyperfiniteLengthCategories I–III and RestrictionToSynchronizedIntervalsPartIV/PartV. |
| ~1a/N02 | HyperfiniteLengthCategoriesPartIII §3.9(c): for subobjects, D(U, V) = 0 iff U ≤ V. §3.14(b): D(⊤, U) = dim X − dim U. The route of 1.9(b) uses the first, at F(i₀) = 0. The route of 2.16(d) uses the second, in D(⊤, E) = dim Y − rank powY. | **1.9:** gains HyperfiniteLengthCategoriesPartIII 3.9, on its Needs line and in the Dependencies, and the route cites §3.9(c) at that step. **2.16:** gains HyperfiniteLengthCategoriesPartIII 3.14, and the route cites §3.14(b). I gave each section the one id its route uses rather than both. The §3.9 contract line now names "D = 0 exactly when ≤". |
| ~1b/N01 (first part) | RestrictionSpacesOfStationsPartII §1.1(c) (head c369113): for live s, s.t is moderate at d. §1.1 defines wide widths, and floorWide is wide. | Needs lines of 1.6 and 1.7, and their Dependencies rows, gain RestrictionSpacesOfStationsPartII §1.1. The routes cite it at the step: 1.6(c) "(s live, … §1.1(c))" and 1.7(b) "floorWide is wide (… §1.1)". No roadmap edge changes. |
| ~1b/N02 | The filed §8 Needs lists HLC-II §13 (= HyperfiniteLengthCategoriesPartII 4.13). The route of 1.8 does not use it: (c) uses §3.8(e) and §4.12. | No README change. The note goes in the `## Filed text` row for §8 below. |
| ~1b/N04 | RestrictionToSynchronizedIntervalsPartVII's design states these results again, in its §§0.27–0.28; the consumer paragraph says so. | None: the note asks for none. |

Pattern sweep:
- Every other citation of RestrictionSpacesOfStationsPartII §1.2 was checked against §1.2(c) at c369113: 1.3(b), 1.5(a)–(b), 1.6(c) twice, 1.7 twice, the Check of 1.7 and 1.10(d). Each states what is cited.
- Load additivity was the only mis-cited clause.
- No other Check of the README writes an ℝˢ-valued formula where an R_G-valued one is meant.

## RT-RestrictionToSynchronizedIntervalsPartVI~1b/C05 (small correction) — applied differently

Applied:
- the two signs that the section check can now resolve (RestrictionToSynchronizedIntervals §4.11 and RestrictionToSynchronizedIntervalsPartIII §1.2), as in the table above.

Not applied:
- **The bare form for the other five suppliers stays.** These are HyperfiniteLengthCategories I–III and RestrictionToSynchronizedIntervalsPartIV/PartV. They are neither on content main nor in an open pull request (`open-pull-requests.md`; `citations.md` lists four of them as found nowhere). The package report records 58 blocking `UNRESOLVED` lines for the signed form. The reviewer agrees this is no finding.
- **No sentence is added to the Conventions on why the bare form is used, or that "the signs return when these roadmaps are published".** The brief's timeless-text rule forbids process narrative in the README. A sentence about publication status and a later port step is such narrative.
- **Restoring the signs is the port's step, not an edit of this package.** The Conventions sentence already says which roadmaps take the bare form.

## RT-RestrictionToSynchronizedIntervalsPartVI~1b/N01 (format note) — applied differently

- **Applied:** the missing RestrictionSpacesOfStationsPartII §1.1 on 1.6 and 1.7 (table above).
- **Not applied:** marking HyperfiniteLengthCategoriesPartIII 2.22 on the Needs line of 1.6 as "used by the Check only". A `*Needs:*` paragraph holds prerequisites only, and every sentence in it is read as a need. A remark there would be read as one. The id itself stays: the Check of 1.6 uses that model, and the design review asked that ids a Check uses be listed.

## Suggested.lean

- **Elaboration.** `lake env lean packages/RestrictionToSynchronizedIntervalsPartVI/Suggested.lean`, run from the content checkout at the pins, gave exactly one message: `52:8: warning: declaration uses 'sorry'`. Nothing else.
- **Mechanical `#check`.** A scratch copy with `#check @TauCetiRoadmap.RestrictionToSynchronizedIntervalsPartVI.exists_isUnit_add_eq_of_semilocal` printed `∀ (R : Type u_1) [inst : CommRing R] [Finite (MaximalSpectrum R)], (∀ (m : MaximalSpectrum R), Nat.card (R ⧸ m.asIdeal) ≠ 2) → ∀ (a : R), ∃ u v, IsUnit u ∧ IsUnit v ∧ u + v = a`. This is README 1.4(a′) binder for binder. There are no section variables, so nothing changed.
- **Unchanged.** Imports are unchanged and still elaborate. There is no `set_option`, no `def` and no sorry'd data.
- **Names.** The README's only backticked name of this roadmap is `exists_isUnit_add_eq_of_semilocal`, and it is declared. The other backticked names are Mathlib declarations, unchanged.

## Adversarial pass (statements written or changed)

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| Lean 1.4(a′), sole declaration | zero ring; 𝔽₂; 𝔽₄; ℤ/4; ℤ/3 × ℤ/5 × ℤ/9; 𝔽₃[X] | **zero ring:** `MaximalSpectrum` is empty and 0 = 0 + 0, 0 a unit. **𝔽₂:** card 2, excluded; 1 + 1 = 0 ≠ 1. **𝔽₄:** 0 = 1 + 1, 1 = ω + ω², ω = 1 + ω². **ℤ/4:** residue field 𝔽₂, excluded; sums of units are {0, 2}. **ℤ/3 × ℤ/5 × ℤ/9:** residue cards 3, 5, 3; for a = (1, 1, 1), u = (2, 2, 2) gives a − u = (2, 4, 8), all units. **𝔽₃[X]:** the instance fails, and X is not a sum of two constants. | true as typed | none |
| README 1.4(a), now without Lean | ℤ/45, a = 1; ℤ/4 | **ℤ/45:** u = 2·0 − 1 = −1 and a − u = 2, both units. **ℤ/4:** 2 is not a unit, so excluded. Follows from (a′): ℤ/45 has residue fields 𝔽₃ and 𝔽₅, neither of card 2. | holds | Lean name removed |
| Check of 1.6 | X = K, Y = K², U = X, V = K·e₁, g(e₁) = e₂, g(e₂) = 0, k = 2 | **φ:** φ(2) = g² = 0. **Steps:** f(0) = 0 + g∘f(1) (t = 0); f(1) = f(1) + g∘0 with f(1)(U) = K·e₁ ≤ V; f(i) = 0 for i ≥ 2. **Failure:** f(0)(U) = K·e₂ ⊄ V, and g(V) = K·e₂ ⊄ V. **Without the failure:** with g(V) ≤ V, f(0)(U) = Σ g^i t_i(U) ≤ V. | the hypothesis is needed; the model is not an instance | clause added |
| Check of 2.15(c) | C > 0, f = (γ − C)·res x, a ≤ x < y ≤ a′ G-moderate | **Linear variant:** f(y) − f(x) = (γ − C)·res(y − x), which equals the linear bound γ·res(y − x) − C·res(y − x). **Conclusion fails:** f(a′) − f(a) − γ·res(a′ − a) = −C·res(a′ − a) < 0 iff res(a′ − a) > 0; at a′ − a tiny both sides are 0. **Quadratic hypothesis also fails here,** consistent with (c): it would need r ≤ r² for r = res(y − x) ∈ (0, 1). | holds as reworded | reworded |
| Check of 2.14 (pairing at 2) | bands (1, 2) and (2, 4), thickness 1, p = 2, k = 1 | **Live:** s.b = 2, 1/s.a = 1, s.t = 1, all ≤ slotCap > 1. **Bands:** t.a = 2 = 2¹·1 and t.b = 4 = 2¹·2. **Menu:** 2 is in the menu (now stated). **Ratios:** s.b/s.a = t.b/t.a = 2, so ℓ = log 2. | holds | proviso added |
| Route of 1.11, Seat | e = sepBill + gapBill | load(e) = load(sepBill) + load(gapBill), by additivity (RSS-II §1.6(b)); a sum of two d-moderate elements is d-moderate | holds | citation |
| Route of 1.9(b), F(i₀) = 0 | F(j) = D(cleared(f(j))(K₂(U)), K₂(U)), f(i₀) = g | D ≥ 0 and F ≤ 0 give F(i₀) = 0; by §3.9(c), D(A, B) = 0 iff A ≤ B, so cleared(s, p, g)(K₂(U)) ≤ K₂(U) | holds | citation |
| Route of 2.16(d) | E = range powY(s, p, m₀, e) | D(⊤, E) = dim ⊤ − dim(⊤ ⊓ E) = dim Y(s, p, m₀) − rank powY (§3.14(b)) = unit·B·res μ_s − unit·(B·res μ_s − res(fare·ν_s)) = unit·res(fare(p, e)·ν_s) (HotPage (1), 1.10(d)); at e = 0 both are 0 | holds | citation |
| Routes of 1.6(c), 1.7(b) | s live; floorWide | **1.6(c):** s.t ≤ slotCap, which is moderate at d (§1.1(c)). **1.7(b):** floorWide ≥ 0, is moderate at d and satisfies floorWide ≤ floorWide, so it is wide (§1.1(a)–(b)). | holds | citations |
| Contracts, sepBill | ℚ(i), p = 2, as RSS-II §3.10's Check | **p = 2:** diff(2) = log 2, ⌈diff/log 2⌉ = 1, sepBill = 2·ord(s). **Unramified p:** sepBill = 0. Both agree with the Check of 1.11 ("positive when diff(p) > 0 and s.t > 0"). | consistent | contract wording |

## Supplier citations added or changed

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.6 | RestrictionSpacesOfStationsPartII §1.1 | yes, open head c369113 | yes | (c): s.t is moderate at d for live s |
| 1.7 | RestrictionSpacesOfStationsPartII §1.1 | yes, open head c369113 | yes | floorWide wide (definitions and (b)) |
| 1.9 | HyperfiniteLengthCategoriesPartIII 3.9 | yes, board design | yes | (c): D = 0 iff ≤ on subobjects |
| 1.9 | RestrictionToSynchronizedIntervalsPartIII §1.2 | yes, open head 538a9fc | yes | (c)–(d): pencil inequality at inner points (now signed) |
| 1.11 | RestrictionSpacesOfStationsPartII §1.6 | yes, open head c369113 | yes | (b): load additive (route now cites the clause) |
| 1.11 | RestrictionSpacesOfStationsPartII §3.10 | yes, open head c369113 | yes | definition of sepBill (Check now cites it) |
| 2.14 | RestrictionToSynchronizedIntervals §4.11 | yes, open head 25ea784 | yes | (b): Free(U × V, B, m + n) (now signed) |
| 2.16 | HyperfiniteLengthCategoriesPartIII 3.14 | yes, board design | yes | (b): D(⊤, U) = dim X − dim U |

## Checks

**Dependency check**:

```text
depcheck: 173 roadmaps, 1011 edges, 0 problem(s)
```

There is no UPWARD, CYCLE or `moved:` line.

**Section check**:

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: RestrictionSpacesOfStations (#9131 at cbeab32); RestrictionSpacesOfStationsPartII (#9230 at c369113); RestrictionSpacesOfStationsPartIII (#9112 at cd41dea); PressureLawsAndTaggedPacketsPartIII (#8415 at 2c122f3); RestrictionToSynchronizedIntervalsPartIII (#9483 at 538a9fc); RestrictionToSynchronizedIntervals (#9486 at 25ea784)
sections: 0 finding(s) against d42a74f04bcc (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

The two signed family citations are now read against their open heads.

**Negative control.** A scratch copy with RestrictionToSynchronizedIntervals §4.97 in place of §4.11 on 2.14's Needs line gave `UNRESOLVED: … RestrictionToSynchronizedIntervals §4.97: not in the README` and 1 finding. So the 0 above is not vacuous.

## Notes for the maintainer

- **Lean name removed.** `TauCetiRoadmap.RestrictionToSynchronizedIntervalsPartVI.exists_isUnit_add_eq_of_finite` is gone from `Suggested.lean`. No roadmap on content main, no board package and no open head cites it. Both reviews' licence question for the humans was about this declaration's likeness to `two_units` of openai/math. It no longer applies to the file, though the humans decide that question, not this repair.
- **Signed citations.** This roadmap now cites RestrictionToSynchronizedIntervals and RestrictionToSynchronizedIntervalsPartIII in signed form, at ids their open heads define (§4.11, §1.2). Both are new roadmaps, not revisions, and earlier in the merge order. If either renumbers before merging, these two citations follow it.
- **Nothing else.** No new source, no supplier addition, no move-down. Ownership is unaffected: no new construction was stated.

## Beyond the filed text

Supplier ids on Needs lines, with route citations at the steps that use them:
- RestrictionSpacesOfStationsPartII §1.1 on 1.6 and 1.7;
- HyperfiniteLengthCategoriesPartIII 3.9 on 1.9;
- HyperfiniteLengthCategoriesPartIII 3.14 on 2.16.

The "not an instance" clause in the Check of 1.6.

## Filed text

| Filed section (board issue #42332) | In the roadmap | Status |
| --- | --- | --- |
| Preamble, "Owned elsewhere" | Exact supplier contracts | **sepBill:** now placed at RestrictionSpacesOfStationsPartII §3.10, as filed ("RSS-II … §10 (Coherent, sepBill)"). **RSS-III §1.6 contract:** names the fare bound, the toll and gapBill. |
| §4 | 1.4(a)–(c) | same. 1.4(a) is no longer restated in `Suggested.lean` (it follows from 1.4(a′), which is), but its README statement is unchanged. |
| §6 | 1.6 | same statement. Needs gains RestrictionSpacesOfStationsPartII §1.1. The Check says the vector-space model is not an instance. |
| §7 | 1.7 | same. Needs gains RestrictionSpacesOfStationsPartII §1.1. |
| §8 | 1.8 | same; not touched. The filed Needs lists HLC-II §13 (HyperfiniteLengthCategoriesPartII 4.13). The README's Needs line leaves it out because the route of 1.8 does not use it: (c) uses §3.8(e) and §4.12 (~1b/N02). |
| §9 | 1.9 | same statement. Needs gains HyperfiniteLengthCategoriesPartIII 3.9. The filed "Part III §2" is written RestrictionToSynchronizedIntervalsPartIII §1.2 (now signed). |
| §11 | 1.11 | same statement. The route's citation of load additivity is now RestrictionSpacesOfStationsPartII §1.6(b), as filed ("RSS-II §6(b)"). |
| §14 | 2.14 | same statement. The Check adds "with 2 in the menu". The filed "Part I §11" is written RestrictionToSynchronizedIntervals §4.11 (now signed). |
| §15 | 2.15 | same statement. The Check of (c) is reworded in R_G. |
| §16 | 2.16 | same statement. Needs gains HyperfiniteLengthCategoriesPartIII 3.14. |

No filed statement was changed; there is no `corrected:` row.

## Doubts about the filed text

None.
