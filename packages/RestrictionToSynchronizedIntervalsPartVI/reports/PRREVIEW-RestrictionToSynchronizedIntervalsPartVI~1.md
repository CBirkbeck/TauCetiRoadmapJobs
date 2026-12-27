# Review of RestrictionToSynchronizedIntervalsPartVI (pull request #9546 at 4b41234)
**Verdict:** accepted

**Summary.** Accepted: no finding. I checked every sampled statement against its declaration in the formal library, and every route and Check I sampled; all hold, and every computed count in the Checks of 1.4, 2.12, 2.13 and 2.14 comes out the same when recomputed. All 183 supplier citations on the *Needs:* lines resolve to sections that exist. There are three small corrections, none touching a stated result: a stale sentence on how Part VII uses this part, and two sentences of the pull request's description (its dependency paragraph leaves out the three HyperfiniteLengthCategories suppliers, and it calls 1.4(a′) a headline). There is also one format note. Two questions are left for the human reviewers: the merge order against suppliers that exist only as board designs, and the licence of the library this roadmap restates.

## C01 — The Downstream consumers entry for Part VII describes sections that Part VII no longer has

Someone looking for where RestrictionToSynchronizedIntervalsPartVII restates this part will find nothing, and may think the two roadmaps own the same statements. Line 602 says Part VII "states what it uses in its own §§0.27 and 0.28, each of which says that it belongs in this part … its §0.27 defines wind₂". Part VII's README at the head of its pull request has no section 0.27 or 0.28: its sections run 1.1–5.25. Instead it cites this part directly, as RestrictionToSynchronizedIntervalsPartVI §§1.1(c)–(d), 1.2, 1.3, 1.6(c), 1.10(d), 1.11(a), (c), (d), 2.12(b), 2.13(b), 2.14(c)–(d), 2.15(a), (e), 2.16(b), (d) and 2.17(b). It also takes rel and spr_b under the family's names (its Conventions, "Rows, peers and fluency" and "The bindings").

A sentence that would be right: "It cites the sections it uses directly, under the family's names of the table of the Conventions (row, row₂, shadow, spread_b)." The list in that entry would also gain 1.3, 1.11(c), 2.14(d) and 2.15(a), which Part VII cites as well.

## C02 — The description's dependency paragraph names no supplier, and its last sentence is false for three of them

A maintainer who merges by that paragraph would not know that this pull request rests on three roadmaps that are neither on main nor in a pull request. The paragraph says: "The open pull requests that must merge first are in the merge order below. Roadmaps on main are cited by name; everything else named in the README is a consumer, not a prerequisite." HyperfiniteLengthCategories, HyperfiniteLengthCategoriesPartII and HyperfiniteLengthCategoriesPartIII are cited on 13 of the 17 *Needs:* lines (37 of the 183 supplier citations; the Conventions, line 35, and both Dependencies paragraphs). None of the three is on main, and none appears in the merge-order list, since they have no pull request.

A text that would be right: "It also rests on HyperfiniteLengthCategories, HyperfiniteLengthCategoriesPartII and HyperfiniteLengthCategoriesPartIII, cited by section on the *Needs:* lines; they have no pull request yet and must reach main first. The other roadmaps the README names without citing them on a *Needs:* line are consumers, or are compared only."

## C03 — The description calls 1.4(a′) a headline, which the Lean file and the README say it is not

The description says the roadmap "also proves one ring-theoretic theorem, the one headline statable at the pins, which `Suggested.lean` states". The module docstring of `Suggested.lean` says the opposite: "none of the five headlines is statable at the pins", and 1.4(a′) is "a general ring-theoretic statement of the README that no later section of the roadmap uses". The README's Formal statements paragraph (line 71) agrees with the docstring.

A sentence that would be right: "It also states one general ring-theoretic theorem, 1.4(a′), which `Suggested.lean` states against Mathlib: in a commutative ring with finitely many maximal ideals, none with residue field 𝔽₂, every element is a sum of two units. None of the five headlines is statable at the pins."

## N01 — The citations of the three HyperfiniteLengthCategories roadmaps carry no section sign

The Conventions explain the choice (line 35): on the *Needs:* lines and in the Dependencies paragraphs these citations are written without a section sign, for example "HyperfiniteLengthCategoriesPartII 1.1" on the line of 1.5 (line 215). As a result neither automatic check records these 37 edges. They read as intended, and are not taken for this roadmap's own 1.1 or 1.2. Would sign them once those roadmaps have an open pull request.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| 1.1(a)–(d) relation maps | sign witness in ℤ/3; A = 0; hypotheses against Toll.lean `row_sync` | (1,1): 1 − 1 = 0, in kernel; opposite sign 1 + 1 = 2 ≠ 0; br(s,0) = 0 so rel = ev(s,y)(v); (d) needs wide x, y, CheapB, FliesB canon | holds; matches `Sync.row`, `row_sync`, `fly₂_branch` | none |
| 1.2 shadows | hypotheses against Shadow.lean | ColdPage, SectionPage, Live, Pass(x,x′,1), Pass(y,y′,P), CheapB; TrayPage and p in menu for the push | identical to `MM_push`, `shadow_push` | none |
| 1.3(a)–(d) winding | e = 0; witness of (d) | wind₂(0+0) = id ≠ 0 as dim Y₂ = 2B·unit·res μ_s; bar² ≤ fare(p,0) = 0 fails; witness 2k, fare(p,kn) = k log p ≥ bar³/2 ≥ bar² | holds; `exists_stop` uses k + k | none |
| 1.4(a) finite rings | ℤ/45, each residue, minimal i < j; ℤ/4; ℤ/N for N = 1…79 | route gives units u, a − u for 45 of 45; ℤ/4: unit sums {0, 2}; every element a sum ⇔ N odd, 79 of 79 | holds; = `two_units` | none |
| 1.4(a′) semilocal rings (Lean headline-file statement) | 𝔽₄; ℤ/3×ℤ/5×ℤ/9; 𝔽₃[X]; 𝔽₂; zero ring; infinite residue field | 1+1=0, ω+ω²=1, 1+ω²=ω; 135 of 135 elements sums; X ≠ sum of constants; 1 ≠ 1+1; 0 = 0+0; Nat.card = 0 ≠ 2 | holds; Lean hypotheses faithful | none |
| 1.4(b)–(c) lifts | K = ℚ, N = 10, class of 37 | b = 7; log 7 ≈ 1.95 ≤ 0 + 0 + log 10 ≈ 2.30; hypotheses N > 0, integral x as in `trunc_lift`, `trunc_entry` | holds | none |
| 1.6(a)–(c) winding down | K²: g(e₁)=e₂, g(e₂)=0, k = 2, f(1)(1) = e₁ | g² = 0; f(0)(U) = K·e₂ ⊄ V = K·e₁; g(V) = K·e₂ ⊄ V; `winddown` assumes g(V) ≤ V | negative control correct | none |
| 1.7 counting maps | i = 0, 1; i = p^(kn) | count₂(0) = 0 from count₂(1) + count₂(0) = count₂(1); count₂(p^(kn)) = wind₂(kn) = 0, not injective; log p^(kn) ≥ n/2 | holds; = Count.lean | none |
| 1.8(a)–(d) trees | two-point tree; Card(2,3); I = {i₀, i₁}, J = [1] | children constants x₁, x₂; 1+3+9 = 13 ≤ 27; step 0·1 ≤ 0 yet f(i₀) = 1, ω(i₀)+1 = 2 ≮ 1 | holds; = `grow`, `tree_zero`, `zero` | none |
| 1.9(a)–(d) cleared actions | x = 1/2, p = 3, e = 1 | 2 + 3·(−1/2) = 1/2, abs value of −1/2 at 3 is 1; 1 + 3·(−1/6) = 1/2, abs value of −1/6 at 3 is 3 | holds; = `cleared_line`, `approximate`, `cleared` | none |
| 1.10 flight calculus | e = 0; sign of (d) | powY(0) = id; dim = unit·B·res μ_s = dim Y; with + the range exceeds dim Y when res(fare·ν) > 0 | holds; `dim_powY` needs load moderate at d | none |
| 1.11 sky, covariance | e = 0; m′ = m; against Sky.lean | verY(m,m,1) = id; gapBill(m,m) = step(p, toll) ≥ 0; sepBill = 2·ord(s)·⌈diff/log p⌉ > 0 if diff > 0, s.t > 0 | holds; = `Sync.fly` hypotheses | none |
| 2.12 suffix saturation | (ℤ/4)², 256 endomorphisms, c = 0, 1, 2, 8 free sub-bars | kernel 526/526; preimage 5156, tiling 22196, saturation 2340 hold; c = 2: 252/2816 fail; (ℤ/2)^m sub-bars: 348/1260 fail | all counts reproduced | none |
| 2.13 spreads | 16 subspaces of 𝔽₂³; line with R = ⊥ | 8641 quadruples hold; 3214 of 8255 fail without V⊓Q ≤ R; line: 1 against 0 | reproduced | none |
| 2.14 joints | U = ⟨(1,2)⟩ in (ℤ/4)², P second projection; all idempotents | P(U) = ⟨(0,2)⟩ ⊄ U, length 1; 112/112 pairs with P(U) ≤ U free | reproduced; `joint` needs Pairing, x = (s.t+t.t) log p | none |
| 2.15 lens binding (headline (e)) | f = (γ−C)·res x; cut V of Rooted (3); Pairing in RSS-II §2.7 | gap C·res(a′−a) > 0 breaks linear slack; glaze(V) = Lens, dim = unit·res(s.t ν_t log p) = LensPage (3) | holds; Summary's gloss of Pairing (k > 0) exact | none |
| 2.16 tilt, power cost (headline (d)) | f = id, g = 2·id, h = 0, U = V ≅ ℤ/4; e = 0; Seat | D(V, range g) = 2 − 1 = 1 against D(U, range f) = 0; e = 0 both sides 0; Seat j ⇔ load(j) moderate at d | holds; = `tilt`, `pow_cost` | none |
| 2.17 crop gap | e = 0; against CropGap.lean | fare(p,0) = 0; range wind₂(0) = Y₂, leakage 0 | holds; = `crop_gap`, `wind_gap` | none |
| headline 1.9(d) | Summary condition against OkLocal (RSS-II §1.2(b)) and `Sync.cleared` | entrywise abs value of v(σ(a)) ≤ 1 for all v, σ = OkLocal; Live s, p in menu, Sync U | agree | none |
| headline 1.11(d) | Summary against `Sync.fly` | valid m, m′, Flies(s,p,m,m′,a), Sync U ⇒ fly(K_m) ≤ K_m′ | agree | none |
| headline 2.12(b) in the Summary | Summary sentence against `saturation` | X, Y free (β, k); Im_c(Y) ≤ range f, c < β; U, V free (β, m); f(U) ≤ V ⇒ f(U) = V ⊓ range f | agree | none |

- Source locators checked against the text: 15 sampled sections against 21 library files at commit 25d68c0 (every named declaration found, hypotheses compared; no `sorry` or `axiom` in any of the 21 files); OAI26TSF Theorem 16.13 p. 443, §16.4 p. 451, §§16.4.2–16.4.5 pp. 451–455, unramified lifts p. 453, §17.3.2 and Theorem 17.15 p. 467, pp. 468–469, §18 p. 476; OAI26BSD §3.7 p. 86, Theorem 3.80 p. 102, §3.7.5 p. 103; Vas90 Introduction p. 158 (semilocal: no factor ring of two elements ⇔ every element a sum of two units). All agree.
- Library declarations opened at the pins: Mathlib `Finite.exists_ne_map_eq_of_infinite` (Data/Fintype/Pigeonhole.lean), `exists_max_ideal_of_mem_nonunits` (RingTheory/Ideal/Nonunits.lean), `isArtinian_of_finite` and the `Finite (MaximalSpectrum R)` instance (RingTheory/Artinian/Module.lean), `Ideal.IsMaximal.coprime_of_ne` (Ideal/Maximal.lean), `Ideal.isCoprime_iff_sup_eq` (Ideal/Operations.lean), `Ideal.quotientInfToPiQuotient_surj` (Ideal/Quotient/Operations.lean), `Ideal.finiteQuotientOfFreeOfNeBot` (LinearAlgebra/FreeModule/IdealQuotient.lean), `NumberField.Embeddings.card`, `NumberField.house`. Neither Mathlib nor Tau Ceti at the pins states 1.4(a′); neither has length categories, rolls or plates.
- Cross-roadmap citations: 183 *Needs:* items, all found, at the open heads of RestrictionSpacesOfStations (#9131), its Parts II (#9230) and III (#9112), PressureLawsAndTaggedPacketsPartIII (#8415), RestrictionToSynchronizedIntervals (#9486) and its Parts III (#9483), IV (#9534) and V (#9491), and for the three HyperfiniteLengthCategories roadmaps in their accepted board designs; 118 rows read clause by clause (table below).
- Automatic checks: all passed at this head. My own runs: `depcheck: 179 roadmaps, 1073 edges, 0 problem(s)`; `sections: 0 finding(s)` with the eight open suppliers read at their heads. Adding "HyperfiniteLengthCategoriesPartII 1.6" to the line of 1.1 in a copy gave no cycle, while "§1.6" did, so the unsigned items are not read as this roadmap's own ids. No change outside the folder; `core = true` with topic math.NT is right.
- Elaboration: `Suggested.lean` elaborates with `sorry` as the only warning; `#check` type of `exists_isUnit_add_eq_of_semilocal` is the README's 1.4(a′) with all binders explicit; `simp` and `aesop` leave the goal open, and `exact?` finds nothing in the library.
- Filed text: 18 sections compared (board issue 42332, §§1–18 against 1.1–2.17 and the comparison section; statuses T1 kept; citations kept; 1.4(a) kept beside the added 1.4(a′); the clauses on fly₂ generalised to every air with AirPage, the filed form stated as the case α = air(z)); departures: none.
- Overlap check: read RestrictionToSynchronizedIntervalsPartVII, RestrictionToSynchronizedIntervalsPartV, RestrictionSpacesOfStationsPartII, RestrictionSpacesOfStationsPartIII, RestrictionSpacesOfStationsPartVI; shared: rel, rel₂, shadow₂, wind₂, spr_b, glaze and the results of 1.1–2.17, owned here and cited by Part VII; the bindings knot₂, knot (owner RestrictionToSynchronizedIntervalsPartV, cited here); pages, air, Sync and Rooted (owners RestrictionSpacesOfStationsPartII and Part III, cited here). No other roadmap, open or on main, states the two-units lemma, suffix saturation, the tilt, winding down or the tree bound.
- Downstream-use statements below: every clause has a provider; none is statable at the pins, as the module docstring says.

Downstream use: 1.11(d) local covariance (used by RestrictionToSynchronizedIntervalsPartVII 1.3, 1.5, 2.12), 7 clauses: rooted plain plates → RestrictionSpacesOfStationsPartIII §2.12(b); s live, p in the menu → RestrictionSpacesOfStationsPartII §1.1, RestrictionSpacesOfStations §1.7; Sync(z, U) → RestrictionSpacesOfStationsPartIII §2.10; valid m, m′ → RestrictionSpacesOfStationsPartII §1.6; Flies and fly → RestrictionSpacesOfStationsPartII §2.7; K_m(U) → RestrictionToSynchronizedIntervalsPartV §2.9; the air α → RestrictionSpacesOfStationsPartII §5.19(c).

Downstream use: 2.16(d) power cost (used by Part VII 2.9), 7 clauses: standing data → as above; Seat e → RestrictionSpacesOfStationsPartII §3.12; powY → RestrictionSpacesOfStationsPartII §2.7; D → HyperfiniteLengthCategoriesPartIII §§2.8 and 3.14(b); mass → RestrictionSpacesOfStationsPartIII §2.10; fare → RestrictionSpacesOfStationsPartII §1.2; ν_s and res → RestrictionSpacesOfStations §1.6, HyperfiniteLengthCategoriesPartII §2.6.

Downstream use: 2.15(e) lens binding (used by Part VII 1.1, 2.14), 6 clauses: Pairing → RestrictionSpacesOfStationsPartII §2.7; lo, hi, Lens → RestrictionSpacesOfStationsPartII §§2.7 and 3.15; glaze → 2.15; K_s(U), K_t(U) → RestrictionToSynchronizedIntervalsPartV §2.9; dim → HyperfiniteLengthCategoriesPartIII §3.9; ν_t, log p → RestrictionSpacesOfStations §§1.5 and 1.6.

Source independence: 9 passages compared with 4 sources (1.4(a) route and 1.4(a′) against SQ/Units.lean and Vas90 p. 158; 1.8(a) against Arbor.lean; 2.12 Classification against BarSaturation.lean; comparison items 1 and 5 against OAI26TSF pp. 453 and 468; the Lean docstring against Vas90), none shared beyond forced terms (longest run four words, "modulo the digit precision"); largest share OAI26lib, 19 of 34 locators; contents compared with OAI26lib's files: one section per file or pair of files, in an order the *Needs:* lines force (1.6 on 1.1, 1.3, 1.5; 1.9 on 1.3, 1.6–1.8; 1.11 on 1.9–1.10; 2.15 on 2.13–2.14; 2.16 on 1.10–1.11, 2.12–2.13; 2.17 on 2.16), and not the order of M2 §§16.4.2–16.4.5: independent.

Research link: the four binding headlines are the steps of the proof of Theorem 16.13 "Slicing" in OAI26TSF (OpenAI, 2026, §16.4), formalised in openai/math, which that manuscript uses towards finiteness of Tate–Shafarevich groups; 1.4(a′) is the commutative case of Vaserstein's criterion (Compositio Math. 74, 1990, p. 158). Rests on the README and the sources read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by … the OpenAI mathematics collection") meets the tests of published, personal mathematics and fit: every headline is a declaration of openai/math (EllipticRank/Rebase, RankCircuits). Field: algebra and number theory. 1.4(a′) rests on Vaserstein, Compositio Math. 74 (1990), read at Numdam. No source author matches CBirkbeck.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | RestrictionSpacesOfStations §5.17 | yes (open head) | yes | clause read: (a) red_p(U) free of length D, mass dim U; arrows carried |
| 1.1 | RestrictionSpacesOfStations §5.18 | yes (open head) | yes | clause read: (c) red_p(U × V) = red_p U × red_p V |
| 1.1 | RestrictionSpacesOfStationsPartII §1.1 | yes (open head) | yes, by subject | section: Widths and live slots |
| 1.1 | RestrictionSpacesOfStationsPartII §3.13 | yes (open head) | yes, by subject | section: The mask page and the price page |
| 1.1 | RestrictionSpacesOfStationsPartII §5.19 | yes (open head) | yes | clause read: (c) air and AirPage (1)–(9) as cited |
| 1.1 | RestrictionSpacesOfStationsPartIII §1.4 | yes (open head) | yes | clause read: (a) br(s,0)=0, ver(s,1)=id |
| 1.1 | RestrictionSpacesOfStationsPartIII §2.10 | yes (open head) | yes | clause read: restrict, mass, Sync clauses |
| 1.1 | RestrictionSpacesOfStationsPartIII §2.12 | yes (open head) | yes | clause read: (b)(2) an air with AirPage; (b)(3) largest synchronised cut; (d) spans |
| 1.1 | HyperfiniteLengthCategoriesPartIII §2.6 | yes (board design) | yes, by subject | section: Zones and their lattice |
| 1.1 | HyperfiniteLengthCategoriesPartIII §2.7 | yes (board design) | yes, by subject | section: Detection, length, rank–nullity and modularity for zones |
| 1.1 | HyperfiniteLengthCategoriesPartIII §2.8 | yes (board design) | yes | clause read: (a)–(c) leakage rules |
| 1.1 | HyperfiniteLengthCategoriesPartIII §3.9 | yes (board design) | yes | clause read: (c) D = 0 iff ≤; equality from dimension; (d) hulls |
| 1.1 | HyperfiniteLengthCategoriesPartIII §3.12 | yes (board design) | yes | clause read: (b) images, preimages; (c) rank–nullity on subobjects; (d) |
| 1.1 | RestrictionToSynchronizedIntervalsPartIV §3.7 | yes (open head) | yes | clause read: (a) pins in MM; (b) MM at the zero family |
| 1.1 | RestrictionToSynchronizedIntervalsPartV §2.7 | yes (open head) | yes, by subject | section: Bindings and their freeness |
| 1.1 | RestrictionToSynchronizedIntervalsPartV §2.9 | yes (open head) | yes | clause read: knot₂, knot; (c) freeness and equalities; (d) restriction, ver₂ for OK of moderate height |
| 1.2 | RestrictionSpacesOfStations §5.17 | yes (open head) | yes | clause read: (a) red_p(U) free of length D, mass dim U; arrows carried |
| 1.2 | RestrictionSpacesOfStationsPartII §1.2 | yes (open head) | yes | clause read: (b) OK, OkB, OkLocal, CheapB, Pass as used |
| 1.2 | RestrictionSpacesOfStationsPartII §3.8 | yes (open head) | yes, by subject | section: The section page |
| 1.2 | RestrictionSpacesOfStationsPartII §3.9 | yes (open head) | yes, by subject | section: The cold page |
| 1.2 | RestrictionSpacesOfStationsPartII §3.12 | yes (open head) | yes | clause read: Seat j ⇔ load(j) moderate at d; Mounts; TrayPage clauses |
| 1.2 | RestrictionSpacesOfStationsPartII §3.13 | yes (open head) | yes, by subject | section: The mask page and the price page |
| 1.2 | RestrictionSpacesOfStationsPartIII §1.3 | yes (open head) | yes | clause read: (a) vx as track; (e) injectivity for natMat |
| 1.2 | RestrictionSpacesOfStationsPartIII §1.4 | yes (open head) | yes | clause read: (a) br(s,0)=0, ver(s,1)=id |
| 1.2 | HyperfiniteLengthCategoriesPartIII §3.9 | yes (board design) | yes | clause read: (c) D = 0 iff ≤; equality from dimension; (d) hulls |
| 1.2 | RestrictionToSynchronizedIntervalsPartIV §3.7 | yes (open head) | yes | clause read: (a) pins in MM; (b) MM at the zero family |
| 1.3 | RestrictionSpacesOfStations §1.5 | yes (open head) | yes, by subject | section: Station fields and internal primes |
| 1.3 | RestrictionSpacesOfStations §1.7 | yes (open head) | yes, by subject | section: Roofs and the parameters of a station |
| 1.3 | RestrictionSpacesOfStations §2.8 | yes (open head) | yes, by subject | section: Rolls |
| 1.3 | RestrictionSpacesOfStations §2.9 | yes (open head) | yes | clause read: (a) free bars, Ker_t = Im_(B−t), U ⊓ Im_t = ρ_t U; (c) Nakayama |
| 1.3 | RestrictionSpacesOfStationsPartII §1.1 | yes (open head) | yes, by subject | section: Widths and live slots |
| 1.3 | RestrictionSpacesOfStationsPartII §1.2 | yes (open head) | yes | clause read: (b) OK, OkB, OkLocal, CheapB, Pass as used |
| 1.3 | RestrictionSpacesOfStationsPartII §1.4 | yes (open head) | yes | clause read: bar moderate at r, hence at G |
| 1.3 | RestrictionSpacesOfStationsPartII §3.10 | yes (open head) | yes, by subject | section: The flight page |
| 1.3 | RestrictionSpacesOfStationsPartII §3.11 | yes (open head) | yes, by subject | section: The hot page |
| 1.3 | RestrictionSpacesOfStationsPartII §3.12 | yes (open head) | yes | clause read: Seat j ⇔ load(j) moderate at d; Mounts; TrayPage clauses |
| 1.3 | RestrictionSpacesOfStationsPartII §5.19 | yes (open head) | yes | clause read: (c) air and AirPage (1)–(9) as cited |
| 1.3 | RestrictionSpacesOfStationsPartIII §1.2 | yes (open head) | yes | clause read: (a) OkB ⇒ OkLocal(atPrime); vertical(powMat) central; (d) diff(p) ≤ rd, moderate at u |
| 1.3 | RestrictionSpacesOfStationsPartIII §1.6 | yes (open head) | yes | clause read: (a)–(f); (d) fare(p, sepBill) ≤ 2(s.t+1/n)(diff(p)+log p) |
| 1.3 | RestrictionSpacesOfStationsPartIII §2.12 | yes (open head) | yes | clause read: (b)(2) an air with AirPage; (b)(3) largest synchronised cut; (d) spans |
| 1.3 | RestrictionToSynchronizedIntervalsPartV §1.4 | yes (open head) | yes | clause read: (c) crop form of drips under mounts |
| 1.3 | RestrictionToSynchronizedIntervalsPartV §2.9 | yes (open head) | yes | clause read: knot₂, knot; (c) freeness and equalities; (d) restriction, ver₂ for OK of moderate height |
| 1.4 | RestrictionSpacesOfStations §1.1 | yes (open head) | yes, by subject | section: Sizes of numbers and matrices |
| 1.4 | RestrictionSpacesOfStations §1.4 | yes (open head) | yes, by subject | section: Kits |
| 1.5 | RestrictionSpacesOfStations §1.1 | yes (open head) | yes, by subject | section: Sizes of numbers and matrices |
| 1.5 | RestrictionSpacesOfStations §1.5 | yes (open head) | yes, by subject | section: Station fields and internal primes |
| 1.5 | RestrictionSpacesOfStations §1.7 | yes (open head) | yes, by subject | section: Roofs and the parameters of a station |
| 1.5 | RestrictionSpacesOfStationsPartII §1.1 | yes (open head) | yes, by subject | section: Widths and live slots |
| 1.5 | RestrictionSpacesOfStationsPartII §1.2 | yes (open head) | yes | clause read: (b) OK, OkB, OkLocal, CheapB, Pass as used |
| 1.5 | RestrictionSpacesOfStationsPartIII §2.12 | yes (open head) | yes | clause read: (b)(2) an air with AirPage; (b)(3) largest synchronised cut; (d) spans |
| 1.5 | HyperfiniteLengthCategories §2.5 | yes (board design) | yes, by subject | section: Transfer and the quotation |
| 1.5 | HyperfiniteLengthCategoriesPartII §1.1 | yes (board design) | yes | clause read: laws of ≼, ≺ (read heading and (a)–(b) of 1.2) |
| 1.6 | RestrictionSpacesOfStations §1.5 | yes (open head) | yes, by subject | section: Station fields and internal primes |
| 1.6 | RestrictionSpacesOfStationsPartII §1.1 | yes (open head) | yes, by subject | section: Widths and live slots |
| 1.6 | RestrictionSpacesOfStationsPartII §1.2 | yes (open head) | yes | clause read: (b) OK, OkB, OkLocal, CheapB, Pass as used |
| 1.6 | RestrictionSpacesOfStationsPartII §3.10 | yes (open head) | yes, by subject | section: The flight page |
| 1.6 | RestrictionSpacesOfStationsPartII §5.19 | yes (open head) | yes | clause read: (c) air and AirPage (1)–(9) as cited |
| 1.6 | RestrictionSpacesOfStationsPartIII §1.2 | yes (open head) | yes | clause read: (a) OkB ⇒ OkLocal(atPrime); vertical(powMat) central; (d) diff(p) ≤ rd, moderate at u |
| 1.6 | RestrictionSpacesOfStationsPartIII §1.6 | yes (open head) | yes | clause read: (a)–(f); (d) fare(p, sepBill) ≤ 2(s.t+1/n)(diff(p)+log p) |
| 1.6 | RestrictionSpacesOfStationsPartIII §2.10 | yes (open head) | yes | clause read: restrict, mass, Sync clauses |
| 1.6 | RestrictionSpacesOfStationsPartIII §2.12 | yes (open head) | yes | clause read: (b)(2) an air with AirPage; (b)(3) largest synchronised cut; (d) spans |
| 1.6 | HyperfiniteLengthCategoriesPartII §4.13 | yes (board design) | yes | clause read: (e) monotone legal f on [0, n], n moderate |
| 1.6 | HyperfiniteLengthCategoriesPartIII §2.8 | yes (board design) | yes | clause read: (a)–(c) leakage rules |
| 1.6 | HyperfiniteLengthCategoriesPartIII §2.22 | yes (board design) | yes | clause read: (c) finite-dimensional vector spaces (Check only) |
| 1.6 | HyperfiniteLengthCategoriesPartIII §3.14 | yes (board design) | yes | clause read: (a) subobjects as objects; (b) D(⊤, U) = dim X − dim U |
| 1.6 | RestrictionToSynchronizedIntervalsPartV §2.9 | yes (open head) | yes | clause read: knot₂, knot; (c) freeness and equalities; (d) restriction, ver₂ for OK of moderate height |
| 1.7 | RestrictionSpacesOfStationsPartII §1.1 | yes (open head) | yes, by subject | section: Widths and live slots |
| 1.7 | RestrictionSpacesOfStationsPartII §1.2 | yes (open head) | yes | clause read: (b) OK, OkB, OkLocal, CheapB, Pass as used |
| 1.7 | RestrictionSpacesOfStationsPartII §3.10 | yes (open head) | yes, by subject | section: The flight page |
| 1.7 | RestrictionSpacesOfStationsPartII §3.12 | yes (open head) | yes | clause read: Seat j ⇔ load(j) moderate at d; Mounts; TrayPage clauses |
| 1.7 | RestrictionSpacesOfStationsPartII §5.19 | yes (open head) | yes | clause read: (c) air and AirPage (1)–(9) as cited |
| 1.7 | RestrictionSpacesOfStationsPartIII §1.3 | yes (open head) | yes | clause read: (a) vx as track; (e) injectivity for natMat |
| 1.7 | RestrictionSpacesOfStationsPartIII §1.6 | yes (open head) | yes | clause read: (a)–(f); (d) fare(p, sepBill) ≤ 2(s.t+1/n)(diff(p)+log p) |
| 1.7 | RestrictionSpacesOfStationsPartIII §2.12 | yes (open head) | yes | clause read: (b)(2) an air with AirPage; (b)(3) largest synchronised cut; (d) spans |
| 1.7 | HyperfiniteLengthCategoriesPartII §4.13 | yes (board design) | yes | clause read: (e) monotone legal f on [0, n], n moderate |
| 1.7 | HyperfiniteLengthCategoriesPartIII §3.13 | yes (board design) | yes | clause read: (a) injective/surjective criteria; (c) isomorphisms |
| 1.8 | RestrictionSpacesOfStations §1.5 | yes (open head) | yes, by subject | section: Station fields and internal primes |
| 1.8 | RestrictionSpacesOfStations §1.7 | yes (open head) | yes, by subject | section: Roofs and the parameters of a station |
| 1.8 | RestrictionSpacesOfStationsPartII §1.2 | yes (open head) | yes | clause read: (b) OK, OkB, OkLocal, CheapB, Pass as used |
| 1.8 | RestrictionSpacesOfStationsPartIII §2.12 | yes (open head) | yes | clause read: (b)(2) an air with AirPage; (b)(3) largest synchronised cut; (d) spans |
| 1.8 | HyperfiniteLengthCategories §2.5 | yes (board design) | yes, by subject | section: Transfer and the quotation |
| 1.8 | HyperfiniteLengthCategoriesPartII §1.1 | yes (board design) | yes | clause read: laws of ≼, ≺ (read heading and (a)–(b) of 1.2) |
| 1.8 | HyperfiniteLengthCategoriesPartII §1.2 | yes (board design) | yes | clause read: (a) horizon, (b) scales, (e) testability |
| 1.8 | HyperfiniteLengthCategoriesPartII §2.6 | yes (board design) | yes, by subject | section: The residue field and the residue map |
| 1.8 | HyperfiniteLengthCategoriesPartII §2.7 | yes (board design) | yes, by subject | section: Legal residue families; small types |
| 1.8 | HyperfiniteLengthCategoriesPartII §3.8 | yes (board design) | yes | clause read: (e) legal f on nonempty testable I attains max |
| 1.8 | HyperfiniteLengthCategoriesPartII §4.12 | yes (board design) | yes, by subject | section: Residue sums and averages at a scale |
| 1.8 | HyperfiniteLengthCategoriesPartII §5.14 | yes (board design) | yes | clause read: (a) exponential gaps, (d) Slack_i, (e) Ej_j |
| 1.9 | RestrictionSpacesOfStationsPartII §3.10 | yes (open head) | yes, by subject | section: The flight page |
| 1.9 | RestrictionSpacesOfStationsPartII §5.19 | yes (open head) | yes | clause read: (c) air and AirPage (1)–(9) as cited |
| 1.9 | RestrictionSpacesOfStationsPartIII §1.2 | yes (open head) | yes | clause read: (a) OkB ⇒ OkLocal(atPrime); vertical(powMat) central; (d) diff(p) ≤ rd, moderate at u |
| 1.9 | RestrictionSpacesOfStationsPartIII §1.6 | yes (open head) | yes | clause read: (a)–(f); (d) fare(p, sepBill) ≤ 2(s.t+1/n)(diff(p)+log p) |
| 1.9 | RestrictionSpacesOfStationsPartIII §2.10 | yes (open head) | yes | clause read: restrict, mass, Sync clauses |
| 1.9 | RestrictionSpacesOfStationsPartIII §2.12 | yes (open head) | yes | clause read: (b)(2) an air with AirPage; (b)(3) largest synchronised cut; (d) spans |
| 1.9 | PressureLawsAndTaggedPacketsPartIII §3.6 | yes (open head) | yes | clause read: (c) second sentence: integral approximation at v |
| 1.9 | HyperfiniteLengthCategories §2.5 | yes (board design) | yes, by subject | section: Transfer and the quotation |
| 1.9 | HyperfiniteLengthCategoriesPartIII §3.9 | yes (board design) | yes | clause read: (c) D = 0 iff ≤; equality from dimension; (d) hulls |
| 1.9 | RestrictionToSynchronizedIntervalsPartIII §1.2 | yes (open head) | yes | clause read: (c)–(d) pencil inequality at an inner point |
| 1.10 | RestrictionSpacesOfStationsPartII §1.2 | yes (open head) | yes | clause read: (b) OK, OkB, OkLocal, CheapB, Pass as used |
| 1.10 | RestrictionSpacesOfStationsPartII §1.6 | yes (open head) | yes, by subject | section: Lattice modes and notches |
| 1.10 | RestrictionSpacesOfStationsPartII §2.7 | yes (open head) | yes | clause read: (b) Flies, FliesB, FliesV, Sub, brY, verY, changeY, powY, mask, Pairing (k > 0) |
| 1.10 | RestrictionSpacesOfStationsPartII §3.10 | yes (open head) | yes, by subject | section: The flight page |
| 1.10 | RestrictionSpacesOfStationsPartII §3.11 | yes (open head) | yes, by subject | section: The hot page |
| 1.10 | RestrictionSpacesOfStationsPartIII §1.2 | yes (open head) | yes | clause read: (a) OkB ⇒ OkLocal(atPrime); vertical(powMat) central; (d) diff(p) ≤ rd, moderate at u |
| 1.10 | RestrictionSpacesOfStationsPartIII §1.6 | yes (open head) | yes | clause read: (a)–(f); (d) fare(p, sepBill) ≤ 2(s.t+1/n)(diff(p)+log p) |
| 1.11 | RestrictionSpacesOfStationsPartII §1.2 | yes (open head) | yes | clause read: (b) OK, OkB, OkLocal, CheapB, Pass as used |
| 1.11 | RestrictionSpacesOfStationsPartII §1.6 | yes (open head) | yes, by subject | section: Lattice modes and notches |
| 1.11 | RestrictionSpacesOfStationsPartII §3.10 | yes (open head) | yes, by subject | section: The flight page |
| 1.11 | RestrictionSpacesOfStationsPartII §3.11 | yes (open head) | yes, by subject | section: The hot page |
| 1.11 | RestrictionSpacesOfStationsPartII §5.19 | yes (open head) | yes | clause read: (c) air and AirPage (1)–(9) as cited |
| 1.11 | RestrictionSpacesOfStationsPartII §5.20 | yes (open head) | yes | clause read: (a) drips; mounts carry elements and drips |
| 1.11 | RestrictionSpacesOfStationsPartIII §1.6 | yes (open head) | yes | clause read: (a)–(f); (d) fare(p, sepBill) ≤ 2(s.t+1/n)(diff(p)+log p) |
| 1.11 | RestrictionSpacesOfStationsPartIII §2.10 | yes (open head) | yes | clause read: restrict, mass, Sync clauses |
| 1.11 | RestrictionSpacesOfStationsPartIII §2.12 | yes (open head) | yes | clause read: (b)(2) an air with AirPage; (b)(3) largest synchronised cut; (d) spans |
| 1.11 | HyperfiniteLengthCategoriesPartIII §3.9 | yes (board design) | yes | clause read: (c) D = 0 iff ≤; equality from dimension; (d) hulls |
| 1.11 | HyperfiniteLengthCategoriesPartIII §3.13 | yes (board design) | yes | clause read: (a) injective/surjective criteria; (c) isomorphisms |
| 1.11 | RestrictionToSynchronizedIntervalsPartV §2.9 | yes (open head) | yes | clause read: knot₂, knot; (c) freeness and equalities; (d) restriction, ver₂ for OK of moderate height |
| 2.12 | RestrictionSpacesOfStations §2.8 | yes (open head) | yes, by subject | section: Rolls |
| 2.12 | RestrictionSpacesOfStations §2.9 | yes (open head) | yes | clause read: (a) free bars, Ker_t = Im_(B−t), U ⊓ Im_t = ρ_t U; (c) Nakayama |
| 2.12 | RestrictionSpacesOfStations §2.10 | yes (open head) | yes, by subject | section: Exactness of free bars |
| 2.12 | HyperfiniteLengthCategoriesPartIII §2.8 | yes (board design) | yes | clause read: (a)–(c) leakage rules |
| 2.12 | HyperfiniteLengthCategoriesPartIII §3.12 | yes (board design) | yes | clause read: (b) images, preimages; (c) rank–nullity on subobjects; (d) |
| 2.12 | HyperfiniteLengthCategoriesPartIII §3.14 | yes (board design) | yes | clause read: (a) subobjects as objects; (b) D(⊤, U) = dim X − dim U |
| 2.13 | RestrictionSpacesOfStations §2.9 | yes (open head) | yes | clause read: (a) free bars, Ker_t = Im_(B−t), U ⊓ Im_t = ρ_t U; (c) Nakayama |
| 2.13 | RestrictionSpacesOfStationsPartII §3.8 | yes (open head) | yes, by subject | section: The section page |
| 2.13 | RestrictionSpacesOfStationsPartII §3.11 | yes (open head) | yes, by subject | section: The hot page |
| 2.13 | RestrictionSpacesOfStationsPartIII §2.10 | yes (open head) | yes | clause read: restrict, mass, Sync clauses |
| 2.13 | RestrictionSpacesOfStationsPartIII §2.12 | yes (open head) | yes | clause read: (b)(2) an air with AirPage; (b)(3) largest synchronised cut; (d) spans |
| 2.13 | HyperfiniteLengthCategoriesPartIII §2.8 | yes (board design) | yes | clause read: (a)–(c) leakage rules |
| 2.13 | HyperfiniteLengthCategoriesPartIII §3.12 | yes (board design) | yes | clause read: (b) images, preimages; (c) rank–nullity on subobjects; (d) |
| 2.13 | RestrictionToSynchronizedIntervalsPartV §2.7 | yes (open head) | yes, by subject | section: Bindings and their freeness |
| 2.13 | RestrictionToSynchronizedIntervalsPartV §2.9 | yes (open head) | yes | clause read: knot₂, knot; (c) freeness and equalities; (d) restriction, ver₂ for OK of moderate height |
| 2.13 | RestrictionToSynchronizedIntervalsPartV §2.10 | yes (open head) | yes | clause read: (a) tight intervals; (b) tightening; (c)–(d) pair onto product, resY(knot) = knot |
| 2.14 | RestrictionSpacesOfStations §1.6 | yes (open head) | yes, by subject | section: Stamps, slots and cells |
| 2.14 | RestrictionSpacesOfStations §2.8 | yes (open head) | yes, by subject | section: Rolls |
| 2.14 | RestrictionSpacesOfStations §2.9 | yes (open head) | yes | clause read: (a) free bars, Ker_t = Im_(B−t), U ⊓ Im_t = ρ_t U; (c) Nakayama |
| 2.14 | RestrictionSpacesOfStations §2.10 | yes (open head) | yes, by subject | section: Exactness of free bars |
| 2.14 | RestrictionSpacesOfStations §3.11 | yes (open head) | yes | clause read: (a) projectors, (c) radial views give projectors |
| 2.14 | RestrictionSpacesOfStationsPartII §1.1 | yes (open head) | yes, by subject | section: Widths and live slots |
| 2.14 | RestrictionSpacesOfStationsPartII §2.7 | yes (open head) | yes | clause read: (b) Flies, FliesB, FliesV, Sub, brY, verY, changeY, powY, mask, Pairing (k > 0) |
| 2.14 | RestrictionSpacesOfStationsPartII §3.11 | yes (open head) | yes, by subject | section: The hot page |
| 2.14 | RestrictionSpacesOfStationsPartII §3.14 | yes (open head) | yes, by subject | section: The digit page |
| 2.14 | RestrictionSpacesOfStationsPartII §3.15 | yes (open head) | yes | clause read: LensPage under Pairing; clause (11) focus law |
| 2.14 | RestrictionSpacesOfStationsPartIII §2.10 | yes (open head) | yes | clause read: restrict, mass, Sync clauses |
| 2.14 | RestrictionSpacesOfStationsPartIII §2.12 | yes (open head) | yes | clause read: (b)(2) an air with AirPage; (b)(3) largest synchronised cut; (d) spans |
| 2.14 | RestrictionToSynchronizedIntervals §4.11 | yes (open head) | yes | clause read: (b) products of free bars, masses add |
| 2.14 | RestrictionToSynchronizedIntervalsPartV §2.6 | yes (open head) | yes, by subject | section: Shares of arcs; recentring; guards of the rebased sheets |
| 2.14 | RestrictionToSynchronizedIntervalsPartV §2.7 | yes (open head) | yes, by subject | section: Bindings and their freeness |
| 2.14 | RestrictionToSynchronizedIntervalsPartV §2.8 | yes (open head) | yes, by subject | section: Heat: the exact balance of a binding on arcs |
| 2.14 | RestrictionToSynchronizedIntervalsPartV §2.9 | yes (open head) | yes | clause read: knot₂, knot; (c) freeness and equalities; (d) restriction, ver₂ for OK of moderate height |
| 2.15 | RestrictionSpacesOfStations §1.6 | yes (open head) | yes, by subject | section: Stamps, slots and cells |
| 2.15 | RestrictionSpacesOfStations §2.8 | yes (open head) | yes, by subject | section: Rolls |
| 2.15 | RestrictionSpacesOfStations §2.9 | yes (open head) | yes | clause read: (a) free bars, Ker_t = Im_(B−t), U ⊓ Im_t = ρ_t U; (c) Nakayama |
| 2.15 | RestrictionSpacesOfStations §2.10 | yes (open head) | yes, by subject | section: Exactness of free bars |
| 2.15 | RestrictionSpacesOfStationsPartII §1.1 | yes (open head) | yes, by subject | section: Widths and live slots |
| 2.15 | RestrictionSpacesOfStationsPartII §3.11 | yes (open head) | yes, by subject | section: The hot page |
| 2.15 | RestrictionSpacesOfStationsPartII §3.15 | yes (open head) | yes | clause read: LensPage under Pairing; clause (11) focus law |
| 2.15 | RestrictionSpacesOfStationsPartIII §2.10 | yes (open head) | yes | clause read: restrict, mass, Sync clauses |
| 2.15 | RestrictionSpacesOfStationsPartIII §2.12 | yes (open head) | yes | clause read: (b)(2) an air with AirPage; (b)(3) largest synchronised cut; (d) spans |
| 2.15 | HyperfiniteLengthCategoriesPartIII §2.8 | yes (board design) | yes | clause read: (a)–(c) leakage rules |
| 2.15 | HyperfiniteLengthCategoriesPartIII §3.12 | yes (board design) | yes | clause read: (b) images, preimages; (c) rank–nullity on subobjects; (d) |
| 2.15 | RestrictionToSynchronizedIntervalsPartV §2.9 | yes (open head) | yes | clause read: knot₂, knot; (c) freeness and equalities; (d) restriction, ver₂ for OK of moderate height |
| 2.15 | RestrictionToSynchronizedIntervalsPartV §2.10 | yes (open head) | yes | clause read: (a) tight intervals; (b) tightening; (c)–(d) pair onto product, resY(knot) = knot |
| 2.16 | RestrictionSpacesOfStationsPartII §1.1 | yes (open head) | yes, by subject | section: Widths and live slots |
| 2.16 | RestrictionSpacesOfStationsPartII §1.6 | yes (open head) | yes, by subject | section: Lattice modes and notches |
| 2.16 | RestrictionSpacesOfStationsPartII §3.10 | yes (open head) | yes, by subject | section: The flight page |
| 2.16 | RestrictionSpacesOfStationsPartII §3.11 | yes (open head) | yes, by subject | section: The hot page |
| 2.16 | RestrictionSpacesOfStationsPartIII §1.6 | yes (open head) | yes | clause read: (a)–(f); (d) fare(p, sepBill) ≤ 2(s.t+1/n)(diff(p)+log p) |
| 2.16 | RestrictionSpacesOfStationsPartIII §2.10 | yes (open head) | yes | clause read: restrict, mass, Sync clauses |
| 2.16 | RestrictionSpacesOfStationsPartIII §2.12 | yes (open head) | yes | clause read: (b)(2) an air with AirPage; (b)(3) largest synchronised cut; (d) spans |
| 2.16 | HyperfiniteLengthCategoriesPartIII §3.14 | yes (board design) | yes | clause read: (a) subobjects as objects; (b) D(⊤, U) = dim X − dim U |
| 2.16 | RestrictionToSynchronizedIntervalsPartV §2.9 | yes (open head) | yes | clause read: knot₂, knot; (c) freeness and equalities; (d) restriction, ver₂ for OK of moderate height |
| 2.16 | RestrictionToSynchronizedIntervalsPartV §2.10 | yes (open head) | yes | clause read: (a) tight intervals; (b) tightening; (c)–(d) pair onto product, resY(knot) = knot |
| 2.17 | RestrictionSpacesOfStations §2.8 | yes (open head) | yes, by subject | section: Rolls |
| 2.17 | RestrictionSpacesOfStations §2.9 | yes (open head) | yes | clause read: (a) free bars, Ker_t = Im_(B−t), U ⊓ Im_t = ρ_t U; (c) Nakayama |
| 2.17 | RestrictionSpacesOfStationsPartII §3.12 | yes (open head) | yes | clause read: Seat j ⇔ load(j) moderate at d; Mounts; TrayPage clauses |
| 2.17 | RestrictionSpacesOfStationsPartII §5.20 | yes (open head) | yes | clause read: (a) drips; mounts carry elements and drips |
| 2.17 | RestrictionSpacesOfStationsPartIII §2.10 | yes (open head) | yes | clause read: restrict, mass, Sync clauses |
| 2.17 | RestrictionSpacesOfStationsPartIII §2.12 | yes (open head) | yes | clause read: (b)(2) an air with AirPage; (b)(3) largest synchronised cut; (d) spans |
| 2.17 | HyperfiniteLengthCategoriesPartIII §2.7 | yes (board design) | yes, by subject | section: Detection, length, rank–nullity and modularity for zones |
| 2.17 | HyperfiniteLengthCategoriesPartIII §3.9 | yes (board design) | yes | clause read: (c) D = 0 iff ≤; equality from dimension; (d) hulls |
| 2.17 | HyperfiniteLengthCategoriesPartIII §3.14 | yes (board design) | yes | clause read: (a) subobjects as objects; (b) D(⊤, U) = dim X − dim U |
| 2.17 | RestrictionToSynchronizedIntervalsPartV §2.9 | yes (open head) | yes | clause read: knot₂, knot; (c) freeness and equalities; (d) restriction, ver₂ for OK of moderate height |

## Not verifiable

- The 194832 cases of the tilt Check (2.16), the 300 seeded endomorphisms and 51600 cases of the crop-gap Check (2.17), and the 160 cases of the identity of 2.12(a) were not recomputed; the seed is not given, and the other 2.12–2.14 counts I recomputed all agree.
- The 37 citations of HyperfiniteLengthCategories, its Part II and its Part III were resolved against their accepted board designs; these roadmaps are not in the repository, on main or in a pull request.
- The 65 table rows marked "by subject" were matched by section and supplier-contract subject, not clause by clause.

## Source issues

- none

## For the human reviewers

- Merge order: HyperfiniteLengthCategories and its Parts II and III precede this roadmap in the merge order but are neither on main nor pull requests; 37 of 183 *Needs:* items cite them, unsigned (README line 35), so no check reads them. Should this pull request wait for them?
- Licence: the 21 library files named as locators are in openai/math at commit 25d68c0; the filed text reports the repository's licence as Apache-2.0 (I did not open its LICENSE file). Each section of the README restates the declarations of one or two of these files in its own words.
