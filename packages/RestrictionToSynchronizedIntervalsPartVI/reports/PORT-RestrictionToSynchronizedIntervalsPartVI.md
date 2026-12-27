# PORT-RestrictionToSynchronizedIntervalsPartVI

- **Branch:** `roadmap/restriction-to-synchronized-intervals-part-vi`, created from main at 0ae3147.
- **Head commit:** 4b41234, "RestrictionToSynchronizedIntervalsPartVI: roadmap (README, Suggested.lean, metadata)".
- **Folder:** `TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVI/{README.md,Suggested.lean,metadata.toml}`. Nothing outside the folder changed.

## Build

`lake build TauCetiRoadmap.RestrictionToSynchronizedIntervalsPartVI.Suggested`:

```text
⚠ [2391/2392] Built TauCetiRoadmap.RestrictionToSynchronizedIntervalsPartVI.Suggested (8.0s)
warning: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVI/Suggested.lean:52:8: declaration uses `sorry`
Build completed successfully (2392 jobs).
```

There is one warning, "declaration uses `sorry`", and nothing else.

## Gate

```text
gate RestrictionToSynchronizedIntervalsPartVI: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 gaps=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 section-needs=0 section-check=0 OK
```

## Draft pull request body

This roadmap serves three results that the source collection's formal assemblies reach from named inputs: for an elliptic curve over ℚ, every zero of its completed L-function lies on the line Re s = 1 (ZerosOfEllipticLFunctions) and its rank equals the order of vanishing of its L-function at s = 1 (RankAndOrderOfVanishing); and Tate–Shafarevich groups of abelian varieties over number fields are finite (TateShafarevichFiniteness). The first two are reached through RestrictionToSynchronizedIntervalsPartVII, which uses the results stated here, and RestrictionToSynchronizedIntervalsPartVIII, which proves the family's arrangement theorem and its closing statement; the third assembles a variant from the family's lemmas. This sixth part of eight proves that the bindings of a synchronized cut of rooted station plates are kept by the actions the later parts apply, and computes the lengths those parts need. Its first layer shows that the double-bar slot binding K₂(U) is kept by cheap branch actions that fly canonically, by every integral branch family and integral vertical matrix, and by the cleared action of every local family integral at p, with no hypothesis on the ramification of p, and that the slot bindings K_m(U) are covariant under every permitted flight. Its second layer computes the dimension of the lens binding, the leakage of a slot binding out of the range of a power, and the wind gap. On the way it proves general statements for every length category (with a rolling action where needed): winding down, interpolation trees and a maximum principle on graded trees, suffix saturation and tiling of free bars, the spread inequality and the tilt. It also proves one ring-theoretic theorem, the one headline statable at the pins, which `Suggested.lean` states: in a commutative ring with finitely many maximal ideals, none with residue field 𝔽₂, every element is a sum of two units.

## Dependencies that are still pull requests

This roadmap cites these roadmaps, all earlier in the merge order, and each is still an open pull request that adds it:
- RestrictionSpacesOfStations;
- RestrictionSpacesOfStationsPartII;
- RestrictionSpacesOfStationsPartIII;
- PressureLawsAndTaggedPacketsPartIII;
- RestrictionToSynchronizedIntervals;
- RestrictionToSynchronizedIntervalsPartIII;
- RestrictionToSynchronizedIntervalsPartIV;
- RestrictionToSynchronizedIntervalsPartV.

It also cites HyperfiniteLengthCategories, HyperfiniteLengthCategoriesPartII and HyperfiniteLengthCategoriesPartIII. These are in the merge order and exist as board packages, but they have no open pull request and are not on main.

The prose also names ZerosOfEllipticLFunctions and RankAndOrderOfVanishing (open pull requests), TateShafarevichFiniteness (on main), and RestrictionToSynchronizedIntervalsPartVII and RestrictionToSynchronizedIntervalsPartVIII (board packages, later in the order). They appear only in the Summary and under Downstream consumers. None of them is a supplier.

## What moved from the Lean to the README

Nothing. `Suggested.lean` is the package's file, byte for byte. It states the one headline statable at the pins: 1.4(a′), `exists_isUnit_add_eq_of_semilocal`. Its docstring names the five headlines that are not statable and the carriers each lacks:
- 1.9(d), 1.11(d), 2.15(e) and 2.16(d), which need plates, flights, lens maps, powers and leakage;
- 2.12(b), which needs length categories with a rolling action.

The file has no `def`, no sorry'd data, no `example` and no `set_option`. Its imports are three Mathlib modules (`Mathlib.RingTheory.Ideal.Quotient.Defs`, `Mathlib.RingTheory.Spectrum.Maximal.Defs`, `Mathlib.SetTheory.Cardinal.Finite`), all present at the pin.

**Mechanical `#check`.** I appended `#check @TauCetiRoadmap.RestrictionToSynchronizedIntervalsPartVI.exists_isUnit_add_eq_of_semilocal` to the file temporarily and built the module once, then restored the file (it is identical to the package's). The elaborated type is:

`∀ (R : Type u_1) [inst : CommRing R] [Finite (MaximalSpectrum R)], (∀ (m : MaximalSpectrum R), Nat.card (R ⧸ m.asIdeal) ≠ 2) → ∀ (a : R), ∃ u v, IsUnit u ∧ IsUnit v ∧ u + v = a`

It matches README 1.4(a′) binder for binder. The file has no section variable, and nothing changed.

## Changes made in the port

The package README was already in the required order: Summary; How to read the build; Conventions; Layers 1–2; Comparison with the manuscripts; Downstream consumers; Scope and ownership; Exact supplier contracts; References. I reordered nothing. The changes are these:

1. **Review N02 (applied).** In 1.4(a′), I removed the quotation marks around the two conditions attributed to Vaserstein. They were paraphrases. The sentence now reads "Vaserstein lists the absence of a factor ring with two elements and the condition that every element is a sum of two units among equivalent conditions (Vas90, Introduction, p. 158)".
2. **Review N01 (applied as far as it now can be).** RestrictionToSynchronizedIntervalsPartIV now has an open pull request whose head (2c081b8) has §3.7, with (a) the membership rule for MM and (b) the value at the zero family. So the Needs lines of 1.1 and 1.2 and both Dependencies rows now cite "RestrictionToSynchronizedIntervalsPartIV §3.7" with the sign, and the Conventions sentence on the bare form no longer names that roadmap. The section check now reads that citation against the head.
   - HyperfiniteLengthCategories, its Part II and its Part III keep the bare form. I tried signing them in a scratch copy: the section check then reports 38 `UNRESOLVED: … no roadmap has that name` lines, because these roadmaps exist only on the board. They take the sign once each has an open head.
3. **Review C01 and C02** were already applied in the package by the red-team fix round: 1.11 cites RestrictionSpacesOfStationsPartII §1.6(b), and the corollary theorem is no longer in the Lean file.
4. **Cite, do not restate (supplier).** The last sentence of 1.1(a), dim U − dim(U ⊓ ker x) = dim x(U), is rank–nullity on a subobject. HyperfiniteLengthCategoriesPartIII §3.12(c) states it, in its board design, as dim(U ⊓ ker f) + dim f(U) = dim U.
   - In 1.1(a) the sentence is now carried as that citation.
   - The route of (a) loses "The last claim is rank–nullity on U".
   - The dimension step of the route of (d) now cites "rank–nullity on T (HyperfiniteLengthCategoriesPartIII §3.12(c))" where it said "by (a)".
   - The Check "The codimension formula at its extremes" is deleted, since it tested the supplier's statement.
   - HyperfiniteLengthCategoriesPartIII 3.13, which only that Check used, leaves the Needs line and the Dependencies row of 1.1.
   - The deferral is recorded under Scope and ownership.
5. **Cite, do not restate (Mathlib).** The first claim of 1.4(b), that O_K/N·O_K is finite, is an instance of Mathlib's `Ideal.finiteQuotientOfFreeOfNeBot` (Mathlib/LinearAlgebra/FreeModule/IdealQuotient.lean, line 45: a nonzero ideal of a domain S that is free and finite over ℤ has a finite quotient).
   - 1.4(b) now says so in place.
   - The route of (b) loses its restatement.
   - The deferral is recorded under Scope and ownership.
   - The Check "The finite quotient needs a domain" stays, because it explains the hypothesis of the cited theorem that the route relies on.
6. **Summary corrections.**
   - The lens-binding bullet now says that Pairing(s, t, p, k) has k > 0, as RestrictionSpacesOfStationsPartII §2.7 defines it.
   - The sentence stating suffix saturation is reworded to the form of 2.12(b): with f(U) ≤ V for free sub-bars of length β and one mass, f(U) = V ⊓ range f. No claim was added.
   - The neighbours paragraph drops the HyperfiniteLengthCategoriesPartII clause, which leaves five neighbours. HyperfiniteLengthCategoriesPartII is still in the Conventions and the supplier contracts.
7. **Downstream consumers.** The package said that RestrictionToSynchronizedIntervalsPartVII "takes the air that Rooted(z) provides, the case α = air(z)". That roadmap's board package now states its fly₂ statements for every air ω with AirPage(ω), the one Rooted provides among them (its Conventions, "The air"). The sentence now says so.
8. **Scope and ownership.** "1.6(c) removes the bound" now reads "drops the bound", the word the Locator line of 1.6 already uses.

`metadata.toml` is the package's: `topic = "math.NT"` and `core = true`. This is number theory and algebra, a core area, as on the TateShafarevichFiniteness folder on main.

## Supplier replacements and duplication removals

- **Supplier replacement:** the codimension formula of 1.1(a) is now cited as HyperfiniteLengthCategoriesPartIII §3.12(c) (item 4 above).
- **Library replacement:** the finiteness of O_K/N·O_K in 1.4(b) is now cited as Mathlib `Ideal.finiteQuotientOfFreeOfNeBot` (item 5 above).
- **Sweep by object** (`roadmaps grep` over main and the open heads, then reading each hit):
  - Searched: sums of two units; a factor ring or residue field with two elements; suffix saturation; winding down and wind₂; graph defects; interpolation trees; the tree bound; lens bindings and glaze; power cost; crop and wind gap; count₂; the sky; spreads (spr_b).
  - Hits, none a second statement of an object here:
    - a step inside a proof in HodgeTateLatticesAndLubinTateLogarithms (main), "a sum of two units";
    - a different "graph defect" in RankGapsOnThickCrossesPartII, a codimension of band graphs;
    - the consumer notes about this part in RestrictionToSynchronizedIntervalsPartIII, PartIV and PartV;
    - unrelated "tree bound" and "residue field 𝔽₂" passages in other roadmaps.
- **Closest open roadmaps** (overlaps file: RestrictionToSynchronizedIntervalsPartV, RestrictionSpacesOfStationsPartII, PartIII, PartVI and RestrictionToSynchronizedIntervalsPartIV): I read each scope.
  - RestrictionSpacesOfStationsPartVI §3.12(e) states range⟨f, g⟩ = ker copair(a, −b) under a surjectivity and a kernel hypothesis. That is a different statement from 1.1(a): the kernel of copair(−f∘x, y) is the preimage of graph f, and the image of U × V is f(x(U)) ⊔ y(V).
  - No object has two owners.
- **Pinned libraries:**
  - Mathlib has only `Int.isUnit_add_isUnit_eq_isUnit_add_isUnit`, about ℤ.
  - Tau Ceti has stable range one for semilocal rings (`TauCeti.hasStableRangeLE_one_of_finite_maximalSpectrum`, TauCeti/RingTheory/StableRange/Commutative.lean; and IsCoprime.exists_isUnit_add_mul), which is a different statement.
  - Neither states that every element is a sum of two units, so 1.4(a′) stays this roadmap's target.
  - Loogle and LeanSearch leads (library-matches.md): none is a match.
- **Ownership against open work:** checked against main, the board packages named in the citations, and the open heads listed in open-pull-requests.md, through `roadmaps grep` and by reading the heads of the closest roadmaps. The one declaration of `Suggested.lean` shares its fully qualified name with no declaration of any roadmap.

## Dependency check

```text
depcheck: 177 roadmaps, 1056 edges, 0 problem(s)
```

There is no UPWARD, CYCLE or moved line.

## Section check

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: RestrictionSpacesOfStations (#9131 at cbeab32); RestrictionSpacesOfStationsPartII (#9230 at c369113); RestrictionSpacesOfStationsPartIII (#9112 at cd41dea); RestrictionToSynchronizedIntervalsPartIV (#9534 at 2c081b8); RestrictionToSynchronizedIntervalsPartV (#9491 at 24c3386); PressureLawsAndTaggedPacketsPartIII (#8415 at 2c122f3); RestrictionToSynchronizedIntervalsPartIII (#9483 at e69420a); RestrictionToSynchronizedIntervals (#9486 at 0bd4f27)
sections: 0 finding(s) against 0ae314757956 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

**RestrictionToSynchronizedIntervalsPartV moved.** Its head has moved from 0973ba4 (read by the last repair) to 24c3386. The change is one line (a citation inside the route of its §2.9 Preliminaries). Its section ids are unchanged, and I reread §§1.4(c), 2.9(c) and 2.9(d) there: each states what the routes here use.

**Citation leads.** `roadmaps resolve` lists three leads on line 35: HyperfiniteLengthCategories §2.5, HyperfiniteLengthCategoriesPartII §§1.1 and HyperfiniteLengthCategoriesPartIII §§2.6, each "no roadmap … on main or in an open pull request". These three roadmaps are in the merge order and on the board (HyperfiniteLengthCategoriesPartIII's design has §3.12 as cited), so the leads are false positives. Lean names found nowhere: none.

## Supplier citations changed in the port

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | RestrictionToSynchronizedIntervalsPartIV §3.7 | yes, open head 2c081b8 | yes | (a) a pin lies in MM(s, x, y, A) exactly when a₁ ∈ v(x), a₂ ∈ v(y) and br(s, A)(ev(s, x)(view a₁)) = ev(s, y)(view a₂); (b) MM(s, x, y, 0) = v(x) × (zone of ker ev(s, y)) |
| 1.2 | RestrictionToSynchronizedIntervalsPartIV §3.7 | yes, open head 2c081b8 | yes | the membership rule (a), used on pins in the first claim |
| 1.1 | HyperfiniteLengthCategoriesPartIII 3.12 | yes, board design | yes | (c) rank–nullity on every subobject, dim(U ⊓ ker f) + dim f(U) = dim U; it was already on the Needs line |

## Adversarial pass

D(A, B) = dim A − dim(A ⊓ B). "Model" means the integer-time model of 2.12, Checks: finite abelian 2-groups, with log₂ of the order as dim and multiplication by 2^t for ρ_t. I recomputed every finite count by scripts in the job's scratch directory (`scripts/units.py`, `scripts/model.py`, `scripts/identity.py`).

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 1.4(a) | ℤ/N, 1 ≤ N < 80; ℤ/4; the route in ℤ/45; zero ring | all sums of two units for exactly the 40 odd N; in ℤ/4 the sums of the units 1, 3 are {0, 2}; the route's u and a − u are units for 45 of 45 residues; ℤ/1: 0 = 0 + 0, 0 a unit | holds; IsUnit 2 needed | none |
| 1.4(a′) and the Lean theorem | 𝔽₂; 𝔽₄; ℤ/3 × ℤ/5 × ℤ/9; 𝔽₃[X]; zero ring; a field with infinitely many elements | 𝔽₂: 1 + 1 = 0, so 1 is no sum, and card = 2 excludes it; 𝔽₄: the units give all 4 elements; product ring: 135 of 135; 𝔽₃[X]: units ±1, sums in {0, ±2 = ∓1}, X not reached, infinitely many maximal ideals; zero ring: no maximal ideal, 0 = 0 + 0; infinite residue field: `Nat.card` = 0 ≠ 2 and a third element exists | holds; both hypotheses needed; the junk value of `Nat.card` is harmless | none |
| 1.4(b) | K = ℚ, kit (1) of cost 0, N = 10, class of 37; N = 1 | b = 7, log 7 ≈ 1.946 ≤ log 10 ≈ 2.303; N = 1: bound log n_K + C₀ ≥ 0, b = 0; ℤ × ℤ ⊃ ℤ × 0 has the infinite quotient ℤ (the domain hypothesis of the cited Mathlib theorem) | holds; first claim now cited | citation (item 5) |
| 1.4(c) | i = j = 0; p = 2, i = 1, j = 2, x = 13 ∈ ℤ, kit (1) | i = j = 0: a = x reduced mod 1, i.e. a = 0, b = x; p = 2: N = 8, a = 5, x − a = 8 = 2·(4·1), log 5 ≤ 3·log 2 ≈ 2.079 | holds | none |
| 1.5 | A = 0; the split of peelCost | C = F = 0 give Peels(p, e, 0, 0), as 0 ≤ peelCost; (log\|L\|ₕ + fieldCost + (n + e)·log p)/n = log\|L\|ₕ/n + fieldCost/n + log p + (e/n)·log p | holds; the four terms are ≥ 0 | none |
| 1.6(a) | V ≤ W ⊔ U | D(V, U) = dim(V ⊔ U) − dim U ≤ dim(W ⊔ U) − dim U = D(W, U) | holds | none |
| 1.6(b) | K², g(e₁) = e₂, g(e₂) = 0, V = K·e₁, k = 2 | φ(2) = g² = 0; f(0) = g∘f(1) maps 1 to e₂; f(0)(U) = K·e₂ ⊄ V, with g(V) = K·e₂ ⊄ V; with g(V) ≤ V, f(0) = Σ_(i<k) g^i∘t_i maps U into V | g(V) ≤ V needed | none |
| 1.3(c)–(d) | e = 0; e = k·n, bar³ ≤ k ≤ bar³ + 1, bar ≥ 2 | e = 0: bar² ≤ 0 fails and wind₂(0) = id ≠ 0 when dim Y₂ = 2B·unit·res μ_s > 0; fare(k·n) = k·log p ≥ bar³/2 ≥ bar² as bar ≥ 2 | holds | none |
| 1.3(b) witness | e = e′ = 0 | wind₂(0) = ver₂(1) = id; wind₂(0 + 0) = id∘id | consistent | none |
| 1.7 | i = 0, 1; i = p^(k·n) | count₂(0) = 0 from count₂(0) = count₂(0) + count₂(0); count₂(1) = id; count₂(p^(k·n)) = wind₂(k·n) = 0, with log p^(k·n) = k·n·log p above every standard power of v(G) | moderation needed in (b); no clash | none |
| 1.8(a) | two points, λ = 1, κ = 2; λ = 0; κ = 0; Card(2, 3) | root b = (x₁, x₁), m = (x₂ − x₁, x₂ − x₁), children x₁ and x₂; λ = 0: \|W\| = 1, f constant; κ = 0: only level-0 node, an empty child family; 1 + 3 + 9 = 13 ≤ 3·9 = 27; ⌊(t + κc)/κ⌋ = c and (t + κc) mod κ = t for t < κ | holds | none |
| 1.8(c) | I = {i₀, i₁}, ω = (1, 2), J = [1], f = (1, 0); the general step | step at i₀: 0·1 ≤ f(i₁) = 0, yet f(i₀) = 1 > 0 (ω(i₀) + 1 = 2 > 1 = res\|J\|ₕ); in general (ω + 1)(N − 1)f ≤ Nωf with f > 0 gives N ≤ ω + 1 | lower bound on \|J\| needed | none |
| 1.9(c) | K = ℚ, p = 3, v the inclusion, x = 1/2, e = 1 | 1/2 = 2 + 3·(−1/2), \|−1/2\|₃ = 1; the real rounding 1/2 = 1 + 3·(−1/6) has \|−1/6\|₃ = 3 > 1 | holds; Check true | none |
| 1.9(d), headline | g = 0; g with integral entries; g OkLocal | cleared(0) = fly₂(0) = 0 keeps K₂(U); integral g: the tree of 1.8 with res\|Fork\|ₕ children against the weight res\|Fork\|ₕ − 1 forces F ≤ 0; general g = a₀ + p^(k·n)·a₁ and wind₂(k·n) = 0 kills the second term | route closes from 1.3, 1.6–1.8 and the cited pencil inequality | none |
| 1.10(d) | e = 0; the sign | e = 0: dim range = unit·B·res μ_s = dim Y(s, p, m) (HotPage (1)); the formula is HotPage (23) with cost(twist(m, e)) = cost(m) − unit·res(fare·ν_s); with + it would exceed dim Y | holds | none |
| 1.11(c) | e = 0 | verY(s, p, m, m, 1) = id, and id(K_m(U)) = K_m(U) | consistent with 1.10(b) | none |
| 1.11(d), headline | m′ = m | liftBill(s, p, m, m) ≥ sepBill(s, p) = 2·ord(s)·⌈diff(p)/log p⌉ ≥ 0; the lift is a Seat, so twist(m′, e) is valid | holds | none |
| 2.12(a) | 40 homomorphisms ℤ/4⊕ℤ/2 → ℤ/4, ℤ/4 → ℤ/4⊕ℤ/2, ℤ/4⊕ℤ/2 → (ℤ/2)², ℤ/8 → ℤ/4⊕ℤ/2, t = 0, …, 3 | identity 160 of 160; on (ℤ/4)² the kernel claim holds for 526 of 526 pairs (f, c) with 2^c·Y ≤ range f | holds | none |
| 2.12(b), headline | (ℤ/4)², all 256 endomorphisms, c = 0, 1, 2, U, V ≅ (ℤ/4)^m | preimage 5156 of 5156; tiling 22196 of 22196; saturation at c < 2 (both equalities) 2340 of 2340; at c = 2 = β, f(U) ≠ V ⊓ range f in 252 of 2816; with U, V ≅ (ℤ/2)^m, m ≥ 1, c ∈ {0, 1}: 348 of 1260 fail | holds; c < β and length β needed | none |
| 2.13(a) | the 16 subspaces of 𝔽₂³; (ℤ/4)² rolled, δ = 0, 1, 2; X = K, U = R = ⊥, V = Q = X | 8641 of 8641 with V ⊓ Q ≤ R; 3214 of the other 8255 fail; the rolled form 621 of 621; the line: 1 > 0 | holds; hypothesis needed | none |
| 2.13(b) | U = ⊥; span (U, U) | mass(⊥) = 0, Sync(z, ⊥); spr_(U,U)(E) = 0 and amount = 0 | consistent with the convention witness | none |
| 2.13(d) | U = ⊥; U = V, the largest cut | 0 = mass(⊥)·k; at V, K_m(V) = ⊤ and the conclusion is the hypothesis D(⊤, E) = unit·k; the spans (⊥, U), (U, V) give ≥ and ≤ | holds | none |
| 2.14(a) | the 26 idempotents of (ℤ/4)² with every U ≅ (ℤ/4)^k; U = ⟨(1, 2)⟩, P the second projection | 112 of 112 with P(U) ≤ U and dim P(U) even; the control P(U) = ⟨(0, 2)⟩ has length 1 and 2·P(U) = 0, and P(U) ⊄ U | P(U) ≤ U needed | none |
| 2.14(b) | bands (1, 2), (2, 4), p = 2, k = 1 | t.b/t.a = s.b/s.a = 2, ℓ_s = ℓ_t = log 2; Pairing needs k > 0 | holds | Summary now says k > 0 |
| 2.15(c) | f(x) = (γ − C)·res x, C > 0 | linear slack holds; f(a′) − f(a) = (γ − C)·res(a′ − a) < γ·res(a′ − a) | quadratic error needed | none |
| 2.15(d) step | δ = s.t − s′.t | (t.t − δ)·(log p/t.b)·δ·ℓ_t = δ·log p·μ_t/t.b − δ²·ℓ_t·log p/t.b with μ_t = t.t·ℓ_t, by expansion | identity holds | none |
| 2.15(e), headline | the largest cut | glaze(V, s, t, p) = Lens(s, t, p), and dim = unit·res(s.t·ν_t·log p) is LensPage (3) | holds | none |
| 2.16(a) | (ℤ/4)², f = id, g = 2, h = 0, U = V ≅ ℤ/4 | D(V, range g) = 2 − 1 = 1, D(U, range f) = 0; 2·Y ⊄ range h = 0 | third half-bar condition needed | none |
| 2.16(d), headline | e = 0; the largest cut | e = 0: 0 = mass(U)·res 0; at V: dim Y − rank powY = unit·res(fare·ν_s), which is 1.10(d) | holds | none |
| 2.17(a)–(b) | e = 0; D(A, A′ ⊔ C) for A′ ≤ A | (b) at e = 0: both sides 0, as wind₂(0) = id has range Y₂; D(A, A′ ⊔ C) = dim(A ⊔ C) − dim(A′ ⊔ C) = D(A, C) − D(A′, C) by modularity | holds | none |
| Convention: the sign of the defect | X = Y = Z = ℤ/3, f = x = y = id | y(v) − f(x(u)) = v − u has kernel the diagonal ∋ (1, 1); v + u has the antidiagonal, ∌ (1, 1) | pinned | none |

**Context and generality.**
- The one Lean theorem carries all of its binders itself. No `variable` block is in the file.
- README 1.4(a′) and the Lean signature have the same generality: commutative ring, `Finite (MaximalSpectrum R)`, no residue field of cardinality 2.
- The five not-statable headlines are named in the docstring with the carriers they lack.

**Not recomputed.**
- The 51600 seeded cases of the 2.17(a) Check and the 194832 cases of the 2.16(a) Check. The controls of both were recomputed.
- The node-by-node check of 1.8(a) for λ ≤ 3. Its two-point instance and the node count were recomputed.

## Anything unresolved

- **Bare-form citations.** HyperfiniteLengthCategories, HyperfiniteLengthCategoriesPartII and HyperfiniteLengthCategoriesPartIII are still cited in the bare form (`HyperfiniteLengthCategoriesPartIII 2.8`) on the Needs lines and in the Dependencies. They need the sign once each gains an open head (see item 2).
- **Licence questions for the human reviewers.** The accepted review raises them, and they are unchanged: OAI26lib and both manuscripts are Apache-2.0 with the copyright placeholder unfilled. The review's second licence question concerned a Lean theorem that is no longer in the file.
- **Summary length.** It runs to about 580 words, somewhat over the roughly 500 suggested for a long roadmap. Nothing in it is redundant with what a reader needs to place the roadmap.
- **Suspicious passages:** none found in any text read.

## Beyond the filed text

- **1.4(a′)**, the semilocal form, beside the filed 1.4(a), which follows from it (from the design; kept).
- **Every air.** The form of the fly₂ clauses for every air α with AirPage(α), beside the filed case α = air(z) (from the design; kept).
- **Checks and negative controls** in every section, and the convention witnesses (from the package; kept). The port adds none, and deletes the Check on the codimension formula (item 4).
- **Comparison section.** The section "Comparison with the manuscripts" carries the filed §18, with exact printed locators.
- **In-place citations (this port).** HyperfiniteLengthCategoriesPartIII §3.12(c) in 1.1(a), and Mathlib `Ideal.finiteQuotientOfFreeOfNeBot` in 1.4(b).

## Filed text

| Filed section (board issue #42332) | In the roadmap | Status |
| --- | --- | --- |
| Preamble: scope | Summary, Scope and ownership | reworded; the family's eight parts and the three headlines are named in the Summary and in Scope |
| Preamble: statuses | Conventions, "Sources and status" | same: T1 throughout, with the filed sentence on closed proof terms |
| Preamble: owned elsewhere | Conventions ("Citations of the family's suppliers", "Names"), Exact supplier contracts | moved; the filed short references follow the cited roadmaps' section ids (e.g. RSS-II §19 → RestrictionSpacesOfStationsPartII §5.19) |
| Preamble: standing data | Conventions, "Standing data" | reworded; adds every air α with AirPage(α), the filed air(z) being its case |
| §1 | 1.1 | moved and reworded (toll → defect, row → rel, row₂ → rel₂, by the table of names); the last sentence of (a), dim U − dim(U ⊓ ker x) = dim x(U), is cited: HyperfiniteLengthCategoriesPartIII §3.12(c) (the same equation, rearranged as dim(U ⊓ ker f) + dim f(U) = dim U, for every map and subobject; no difference in content) |
| §2 | 1.2 | moved; shadow → shadow₂; same statement |
| §3 | 1.3 | moved; same |
| §4 | 1.4 | moved; (a), (b) and (c) same, with (a′) added beside (a); the first claim of (b), that O_K/N·O_K is finite, is cited: Mathlib `Ideal.finiteQuotientOfFreeOfNeBot` (stated for a domain S free and finite over ℤ and a nonzero ideal; the filed claim is its instance S = O_K, I = N·O_K) |
| §5 | 1.5 | moved; d → e for the exponent; same statement |
| §6 | 1.6 | moved; p → φ for the family of endomorphisms, n → k for the stop; same |
| §7 | 1.7 | moved; same |
| §8 | 1.8 | moved; l, r, w, table, depth, degree → λ, κ, ω, treeTable, treeDepth, fanOut; the padding of the root table by 0 is the slip corrected at the design stage, carried |
| §9 | 1.9 | moved; same |
| §10 | 1.10 | moved; same |
| §11 | 1.11 | moved; same; the route cites load additivity at RestrictionSpacesOfStationsPartII §1.6(b), as filed |
| §12 | 2.12 | moved; B → β, "free of bar B" → "free of length β"; same |
| §§13–14 | 2.13–2.14 | moved; D → E, spread_b → spr_b; same |
| §15 | 2.15 | moved; lens layers → lens strata, layer gap → stratum gap; same |
| §§16–17 | 2.16–2.17 | moved; same |
| §18 | Comparison with the manuscripts | moved; same comparisons, with printed locators |

The filed end goal (Why it matters: zeros, rank, finite Ш, through the arrangement theorem and the closing statement, and a variant from the family's lemmas) is the end goal the Summary's first two sentences name. No filed statement was corrected, so there is no `corrected:` row.

## Doubts about the filed text

None. The two citations above carry filed statements that a supplier and Mathlib state already. Neither changes what must be proved.


Pull request: #9546 (roadmap/restriction-to-synchronized-intervals-part-vi at 4b41234)
