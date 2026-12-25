# PKG-RestrictionSpacesOfStationsPartIII

The accepted design (`packages/RestrictionSpacesOfStationsPartIII/design/README.md`, accepted by REV-DESIGN with 0 findings, seven small corrections C01–C07 and five notes N01–N05) is written out as `README.md`, `Suggested.lean`, `metadata.toml` and `additions.json`. No layer, section, clause, Check or worked example of the design was dropped; section ids are those of the design (0.14, 1.1–1.6, 2.7–2.13). `design/plan.json` is unchanged: its `gaps` list is empty and stays so. `sources.toml` is unchanged (every work the README cites is recorded there; no new source was needed).

## Headline theorems

| Headline | README | Lean | Status at the pins |
| --- | --- | --- | --- |
| Evaluation below and above the critical width: for a G-small internal I and a legal family of pairwise apart live slots, Π_i ev(s_i, x) is injective when res x ≤ Σ res μ_(s_i) and surjective when Σ res μ_(s_i) ≤ res x; one slot: injective for x ≲_G μ_s, surjective for μ_s ≲_G x | 1.5(e)–(g) | — | not statable: needs station plates with a printing and the section and cold pages (RestrictionSpacesOfStationsPartII), internal types and transfer (HyperfiniteLengthCategories), scales and residue fields (HyperfiniteLengthCategoriesPartII) and length categories at a scale (HyperfiniteLengthCategoriesPartIII); none is in Mathlib or Tau Ceti at the pins |
| Tolls and gap bills: toll(s, p) ≲_G s.t·(2·diff(p) + 3·log p) for p in the menu; a mode twisted by its gap bill flies into any other mode | 1.6(d)–(f) | — | not statable: needs slots, internal primes, station parameters, lattice modes and the flight page (same carriers) |
| Inertia at an embedding into ℂ_p: for K Galois, #{σ inertial at v} = e_p, and p ∤ disc K iff the identity is the only σ inertial at v | 0.14(a)(ii), (iii) | `card_isInertialAt_eq_ramificationIdxIn`, `not_dvd_discr_iff_forall_isInertialAt_eq_one` (with the definition `IsInertialAt`) | stated |
| The local differents: R_K = log rootDiscr K = log|disc K|/[K : ℚ] = Σ_(p∈s) v_p(disc K)·log p/[K : ℚ] for every finite set s of primes containing the primes of disc K | 0.14(b) | `log_rootDiscr_eq_sum` | stated |
| The contracts of rebasing (sound rolling families, rooted and watered plates, good cuts, mesh sales) | Layer 2 | — | not statable: same carriers |

The two other laws of 0.14(b) (diffLog ≥ 0, and diffLog = 0 when p ∤ disc K) are one step from Mathlib (`padicValInt` is a natural number; it vanishes off the divisors) and stay in the README only. 0.14(a)(i) needs the prime 𝔭_v as an ideal, whose construction needs a proof (that integers map into the closed unit ball of ℂ_p); it stays in the README, and the Lean states (ii) and (iii), which do not name 𝔭_v. Unram and diffLog, owned by PressureLawsAndTaggedPacketsPartIII (whose `Suggested.lean` declares them), are written out in the statements (p ∤ disc K, v_p(disc K)·log p/[K : ℚ]) rather than defined a second time.

## Elaboration

`lake env lean packages/RestrictionSpacesOfStationsPartIII/Suggested.lean`, run from the content checkout: exactly 3 warnings, each `declaration uses 'sorry'` (lines 68, 78, 87); no other message. The header was normalised from `#min_imports` (which dropped `Mathlib.FieldTheory.Galois.Basic` and `Mathlib.NumberTheory.Padics.PadicVal.Basic` as implied); after the sum formula was restated with Mathlib's `NumberField.rootDiscr` (import `Mathlib.NumberTheory.NumberField.Discriminant.Basic` in place of `…Discriminant.Defs`), `#min_imports` reports "Imports are minimal" and the file elaborates with the same 3 warnings. No `set_option`, no sorry'd data, no `TauCeti.*` import, no roadmap import; first line `module`.

`#check @name` comparison (scratch file, one elaboration): `IsInertialAt : (p : ℕ) → [Fact p.Prime] → {K : Type} → [Field K] → (K →+* ℂ_[p]) → Gal(K/ℚ) → Prop`; `card_isInertialAt_eq_ramificationIdxIn` carries `[NumberField K] [IsGalois ℚ K]` and concludes `Nat.card {σ // IsInertialAt p v σ} = (Ideal.span {↑p}).ramificationIdxIn (𝓞 K)`; `not_dvd_discr_iff_forall_isInertialAt_eq_one` carries the same binders and concludes `¬ ↑p ∣ discr K ↔ ∀ σ, IsInertialAt p v σ → σ = 1`; `log_rootDiscr_eq_sum` carries `[NumberField K]`, `s : Finset ℕ`, `∀ p ∈ s, p.Prime` and `∀ p, p.Prime → ↑p ∣ discr K → p ∈ s` and concludes `Real.log (rootDiscr K) = ∑ p ∈ s, ↑(padicValInt p (discr K)) * Real.log ↑p / ↑(finrank ℚ K)`, with `rootDiscr K = |discr K| ^ (finrank ℚ K)⁻¹` (Mathlib `NumberField.rootDiscr_def`), so its left side is R_K = log|disc K|/[K : ℚ]. Each matches its README statement (Galois exactly in (a), every number field in (b), s a set of primes); there are no section `variable`s, so nothing was dropped and nothing changed. Every Mathlib and Tau Ceti name the README cites was checked with `#check` at the pins (`Ideal.inertia`, `Ideal.mem_inertia`, `Ideal.card_inertia_eq_ramificationIdxIn`, `Ideal.ramificationIdxIn`, `PadicComplex`, `NumberField.discr`, `NumberField.discr_ne_zero`, `NumberField.rootDiscr`, `NumberField.not_dvd_discr_iff_isUnramifiedIn`, `Nat.prod_factorization_pow_eq_self`, `padicValInt`, `Real.log`, `Matrix`, `Matrix.mulVec`, `Matrix.scalar`, `Matrix.smul_eq_diagonal_mul`, `Matrix.smul_eq_mul_diagonal`, `Nat.le_ceil`, `Nat.ceil_lt_add_one`; Tau Ceti `Ideal.isUnramifiedIn_iff_forall_inertia_eq_bot` and `Ideal.isUnramifiedAt_iff_inertia_eq_bot_of_isMaximal`, TauCeti/NumberTheory/RamificationInertia/Unramified.lean lines 59 and 65): all resolve.

## Review notes applied

- **C01 (citation signs and ids).** Every citation of the five family suppliers now carries the id its heading carries, in the routes, the Conventions and the contracts: RestrictionSpacesOfStations by the ids of its submitted design (board PR #45063, head 0f1cd90: §§1.1–1.7, 5.18, 5.19), RestrictionSpacesOfStationsPartII by the ids its triage plans (1.1–1.6, 2.7, 3.8–3.16, 4.17–4.18, 5.19–5.20; it has no design yet), HyperfiniteLengthCategories I–III by the ids of their submitted designs (#45021 at b8bf133, #45038 at c84f4eb, #45041 at 67ae22b; every cited id and clause was read there). The rule "k the layer that holds section n" is replaced by a table from the family's short references to these ids (Conventions, "Citations of the family"). These five roadmaps are neither on main, nor in an open roadmap pull request, nor in the merge order; a signed citation of them on a *Needs:* line is `UNRESOLVED … no roadmap has that name` (scratch test on the design README: one signed Needs line gave 31 UNRESOLVED, also turning the other bare items of those names into findings), and the bare form is what C01 rejects. So they are kept off the *Needs:* lines and listed, signed and section by section, in each layer's `### Dependencies` (the form of the accepted packages SimultaneousFeasibilityOfPricesPartIV and SimultaneousArithmeticRealizationPartIII); a Conventions bullet ("Needs lines and Dependencies") says where they are. `depgraph.supplier_edges` reads all five as suppliers of this roadmap (Dependencies lines and contract headings), and no consumer. When these roadmaps reach a content pull request, their citations can go back onto the *Needs:* lines.
- **C02 (companion file).** The "Formal statements" bullet now says what `Suggested.lean` states (0.14(a)(ii), (iii), the sum formula of 0.14(b), with `IsInertialAt`) and that Layers 1–2 are named in its docstring as not statable; the real-number core of the toll bound is not stated.
- **C03 (order sentence).** "How to read the build" now states the order the *Needs:* lines give: 1.2 uses 0.14 and 1.1, 1.4 uses 1.1, 1.5 uses 1.3 and 1.4, 1.6 uses 1.2; Layer 2 uses no section of Layers 0–1, and inside it 2.9 uses 2.8, 2.10 uses 2.7, 2.11–2.13 the sections before them.
- **C04 (the Check on the coefficients).** Retitled "The bound s.t·(diff(p) + log p) is too small", body kept, and a sentence added on where 2 and 3 come from (⌈diff/log p⌉ ≤ diff/log p + 1, close to equality just above an integer). No claim that the coefficient 3 is attained.
- **C05 (missing needs).** RestrictionSpacesOfStationsPartII §2.7 (the printing) added for 1.3, 1.5 and 1.6, and HyperfiniteLengthCategoriesPartIII §4.15 for 1.5, in the Dependencies lists. Going through the routes I also added what they cite or use and the design's lines omitted: RestrictionSpacesOfStationsPartII §1.1 (widths, live slots) for 1.3, 1.4, 1.5, 1.6, 2.7, 2.9–2.13; HyperfiniteLengthCategoriesPartII §1.1 (≲_G) for 1.3, 1.5, 2.7; HyperfiniteLengthCategoriesPartIII §2.6 (where) for 1.3; HyperfiniteLengthCategories §4.9 (legal families) for 1.5; RestrictionSpacesOfStations §1.6 (apart, μ) for 1.5; RestrictionSpacesOfStations §5.19 for 2.10 (N01); RestrictionSpacesOfStations §1.5 (num) for 2.12; RestrictionSpacesOfStationsPartII §§1.2 and 2.7, HyperfiniteLengthCategoriesPartII §§2.6 and 2.7 where 2.9–2.13 use CheapB, plates, res/val and G-small.
- **C06 (Tau Ceti).** `Ideal.isUnramifiedIn_iff_forall_inertia_eq_bot` and `Ideal.isUnramifiedAt_iff_inertia_eq_bot_of_isMaximal` are named in the route of 0.14(a)(iii) (with Mathlib `NumberField.not_dvd_discr_iff_isUnramifiedIn`: the ideal-theoretic form of (iii)), in "Already in the library", and under a new `### From Tau Ceti`. 0.14 stays: its statements are at an embedding into ℂ_p, which the library does not state.
- **C07 (0.14 recorded).** The plan cannot gain an entry at this stage (the package changes `gaps` only by removal). The equivalent record is made: `additions.json` has one own-section record (slug `inertia-at-an-embedding-and-local-differents`, supplier RestrictionSpacesOfStationsPartIII, Layer 0, id 0.14), no unit file, and 0.14 carries the sentence that it belongs at the end of PressureLawsAndTaggedPacketsPartIII Layer 3 (places and Witt prisms), a roadmap still in a pull request. `additions.package_problems` returns `[]`.
- **N01.** The Check "The zero cut" now says that height(⊥) = 0 (the motor's height is a gauge height, 0 at the zero zone, RestrictionSpacesOfStations §5.19(a)), so the zero cut of plain plates is always synchronised.
- **N02.** Three homonyms added to "Words with other meanings elsewhere": the toll of an inner datum (PressureLawsAndTaggedPacketsPartII §3.10, read at the head of #8410), the flights, bills and quotes of reels (PressureLawsAndTaggedPacketsPartIV §2.2, #8422), the rebasing, minting and upgrades of reels (SimultaneousArithmeticRealizationPartIII §§0.19 and 2.12, #8995).
- **N03.** The précis of Definition 16.12 in 2.10 reworded; the longest run it now shares with OAI26TSF (line 22089 onward of the extraction) is "of the fine length" (4 words).
- **N04.** "ht, price, htB and priceB are the sizes of RestrictionSpacesOfStationsPartII §1.2(b): the row heights and clearing prices of RestrictionSpacesOfStations §1.5, there already divided by n."
- **N05.** "With both pages" added to the Check "Both sides of the critical width".
- **Questions of the review.** Whether RestrictionToSynchronizedIntervalsPartII will cite 0.14(a)(iii) is for its design; the Downstream consumers entry records the use. The coefficient question is answered by the retitled Check only (see C04).

Other changes: in-section and Scope mentions of consumers (LocalDifferentsThroughEmbeddings §8(b), RestrictionSpacesOfStationsPartVI §§4 and 31, RestrictionToSynchronizedIntervalsPartII §12(b), RestrictionToSynchronizedIntervalsPartVIII §19, …) no longer carry section ids of roadmaps that have no accepted text, and point to Downstream consumers instead; "its §§13, 16" and "its §16.4" shorthands are written out; the citations "§1.5(a)" of RestrictionSpacesOfStations that cite definitions of the preamble of that section are "§1.5".

## What the README could not support

- The *Needs:* lines cannot name the five family suppliers (see C01); 1.3 and 2.8, whose prerequisites are all family sections, have the needs line "only sections of the family's suppliers, listed in the Dependencies of this layer".
- RestrictionSpacesOfStationsPartII has only a triage: its ids (3.8 for the section page, 3.9 the cold page, 3.10 the flight page, 3.13 the mask and price pages, 3.16 Pages, 5.19 plus slots and air) are those its triage recommends ("minor id = filed number"); if its design numbers differently, the citations follow it.
- The designs of RestrictionSpacesOfStations and HyperfiniteLengthCategories I–III are submitted, not accepted (their reviews ask for changes); the ids cited are those at the heads read.

## Notions moved down

None. Every supplier named is earlier than this roadmap or not yet ordered (the family's own Parts I–II and HyperfiniteLengthCategories I–III, which the intake will place); no notion of a later roadmap is used.

## Duplication sweep

Searched by object in the roadmaps on main, at the heads of the open roadmap pull requests (`roadmaps grep --readme-only`) and in the pinned libraries:
- "inertial at": only SelmerBoundsForAnticyclotomicTwists (on main and #9045–#9047), elements of an absolute Galois group in the inertia group of a place, another notion; no statement of 0.14(a).
- diffLog: only PressureLawsAndTaggedPacketsPartIII (#8415), which defines it and states Unram ⟺ e_p = 1 (§3.6(a)) and the lower bound at ramified primes (§3.6(e)), not diffLog ≥ 0, its vanishing, or the sum formula: 0.14(b) duplicates nothing there.
- gap bill, synchronised (synchronized) cut, rolling family, critical width: no match outside this roadmap. Grid action: homonyms only.
- Pinned libraries: Mathlib has the inertia group and its order (`Ideal.card_inertia_eq_ramificationIdxIn`) and the discriminant criterion; Tau Ceti has the inertia criterion for maximal ideals (C06). Neither states anything at an embedding into ℂ_p or the sum of local differents.

**Removals: none.** The Tau Ceti criterion is cited (C06) and 0.14 is kept, because its statements are at an embedding (0.14(a)(i) is the added content).

Ownership against open pull requests was checked through these searches; the closest open roadmaps of `scratch/overlaps.md` (SimultaneousArithmeticRealizationPartIII, PressureLawsAndTaggedPacketsPartII, PressureLawsAndTaggedPacketsPartIV, SimultaneousArithmeticRealizationPartII, SimultaneousFeasibilityOfPricesPartII) share only homonyms (N02).

## Citations checked

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 0.14 | IdelicReciprocityCountsAndCyclotomicClassGroups §1.2 | main, ShortGRH | yes: (e) the integers with ‖σ(x)‖ < 1 form a prime above p and the valuation of σ is that prime's | |
| 0.14 | PressureLawsAndTaggedPacketsPartIII §3.6 | #8415 at 2c122f3 | yes: (a) Unram(K, p) ⟺ e_p = 1 for K Galois; Conventions define Unram and diffLog | |
| 0.14 | PressureLawsAndTaggedPackets (Conventions) | #7656 | yes: R_K = log|d_K|/n_K | |
| 1.2 | PressureLawsAndTaggedPacketsPartIII §3.6; PressureLawsAndTaggedPackets (Conventions) | as above | yes, through 0.14 | |
| 1.1–2.13 (Dependencies) | RestrictionSpacesOfStations §§1.1–1.7, 5.18, 5.19 | board PR #45063 at 0f1cd90 | yes: 1.2(c) strict clearing, 1.5 home/rd/Ram/dg, 1.5(b) log p ≥ 1/2, 1.6(b) nt ≤ m(n) < nt + 1, 1.7(c) settings and lightness, 1.7(d) fits, 5.18(a) red monotone and below where, 5.19(a) ht(0) = 0, 5.19(c) red of where for height-0 zones | design, not accepted |
| 1.1–2.13 (Dependencies) | RestrictionSpacesOfStationsPartII §§1.1–1.6, 2.7, 3.8–3.10, 3.13, 3.16, 5.19 | triage only | checked against the filed text of that roadmap (motors, height = ht of the gauge, the pages' clause numbers) | ids planned by its triage |
| Layers 1–2 (Dependencies) | HyperfiniteLengthCategories §§2.4, 2.5, 3.6, 3.7, 4.9 | board PR #45021 at b8bf133 | yes | design, not accepted |
| Layers 1–2 (Dependencies) | HyperfiniteLengthCategoriesPartII §§1.1, 1.2, 1.4, 2.6, 2.7, 4.10, 4.12, 5.14 | board PR #45038 at c84f4eb | yes: 1.1(b) x ≺ y gives |x| < |y|; 1.2(b)–(d); 1.4(b) mid; 2.6(b) res monotone; 2.7(b), (d); 4.10(b) hsum; 4.12(a)–(b) small types, Σ_s(res ∘ g) = res hsum; 5.14(d)–(e) Slack, Ej | design, not accepted |
| Layers 1–2 (Dependencies) | HyperfiniteLengthCategoriesPartIII §§2.4, 2.6, 2.7, 3.9, 3.10, 3.12–3.14, 4.15–4.17 | board PR #45041 at 67ae22b | yes: 2.7(b) equality by dimension; 3.9(a), (c), (d) views, dim of subobjects, hull; 3.10(a), (b); 3.12(a), (c) rank–nullity; 3.13(a) injectivity criteria; 3.14(a) zone objects; 4.16(c) Σ of maps; 4.17(d) dim of a product | design, not accepted |

## Adversarial pass

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| `IsInertialAt` / "inertial at v" | K = ℚ; ℚ(i), conjugation c, p = 2, 3, 5 | ℚ: only σ = id, ‖v(x) − v(x)‖ = 0 < 1; p = 2: x = a + bi with ‖v(x)‖ ≤ 1 has a, b ∈ ℤ_(2), ‖v(cx − x)‖ = ‖2b‖ ≤ 1/2; p = 3: c(i) − i = −2i, ‖v(−2i)‖ = 1; p = 5, 𝔭_v = (2 + i): c(2 + i) − (2 + i) = −2i, norm 1 | c inertial at 2 only | none |
| 0.14(a)(i) | σ in the inertia group, x = a/b, b ∉ 𝔭_v | σx − x = ((σa − a)b − a(σb − b))/(b·σb), numerator in 𝔭_v, ‖v(b·σb)‖ = 1 | both directions hold | none |
| `card_isInertialAt_eq_ramificationIdxIn` (0.14(a)(ii)) | ℚ at every p; ℚ(i) at 2, 3, 5; ℚ(√−3) at 3 | ℚ: 1 = e = 1; ℚ(i): 2 = e_2, 1 = e_3, 1 = e_5; ℚ(√−3): 2 = e_3 | holds | none |
| `not_dvd_discr_iff_forall_isInertialAt_eq_one` (0.14(a)(iii)) | ℚ; ℚ(i) at 2, 3, 5; ℚ(√−3) at 3; cubic α³ = α + 1 at 23 | ℚ: disc 1, 1 ∤ … true, Gal trivial, RHS true; ℚ(i): 2 | −4 and c inertial (both sides false), 3 ∤ −4 and only id (both true), 5 ∤ −4 and only id; ℚ(√−3): 3 | −3, c inertial; cubic: 23 | −23 but only id (Aut trivial), iff fails | holds for Galois K; fails without IsGalois, which the Lean carries | none |
| `log_rootDiscr_eq_sum` (0.14(b)) | ℚ, s = ∅; ℚ(i), s = {2}, {2, 3}, {3, 5}; ℚ(√−6), s = {2, 3}; s ∋ 4 | ℚ: 0 = 0; ℚ(i): log 4/2 = 0.693147 = 2·log 2/2, the extra 3 adds 0; s = {3, 5}: 0 ≠ 0.693147 (hypothesis hdvd fails); ℚ(√−6): disc −24, log 24/2 = 1.589027 = 3·log 2/2 + log 3/2 = 1.039721 + 0.549306; s = {2, 4} for ℚ(i): padicValInt 4 (−4) = 1 adds log 4/2, total 1.386294 ≠ 0.693147 | holds; both hypotheses needed (hs excludes non-primes) | none |
| diffLog ≥ 0 and = 0 at Unram | ℚ(i) at 3; ℚ(√−2) at 2 | v_3(−4) = 0, diffLog 0; v_2(−8) = 3, diffLog = 3·log 2/2 = 1.039721 ≥ 0 | holds | none |
| 1.1(a) | x = 1/2, x = 0 in ℚ(i) | rows of scalar(1/2) have ℓ¹ norm 1/2, log⁺ = 0 = home(1/2); scalar(0) = 0 not Full (L nonempty), excluded by x ≠ 0 | holds | none |
| 1.1(b), (b′) | x = 1/2; A = 0 with r > 0 | clearers of 1/2: 2ℤ[i] ∖ {0}, least house log 2, price (log 2)/n; b = 2: home(2)/n = (log 2)/n ≤ price + 1/n, home(1)/n = 0; A = 0: b = 1, 0 ≤ r | holds; (b) is r = price + 1/n > price | none |
| 1.2(a)–(c′) | A = 1 at id, 0 at c, ℚ(i), p = 2 and 5 | p = 2: A(v, c·1) = 0 ≠ 1 = A(v, 1), Ram(2); p = 5: only id inertial, A coherent | holds | none |
| 1.2(d) | ℚ(i) with menu ∋ 2; ℚ(√−6) with menu ⊇ {2, 3} | ℚ(i): Σ diff = log 2 = rd, diff(2) = rd (≤ attained); ℚ(√−6): 1.039721 + 0.549306 = 1.589027 = rd, each ≤ rd | holds | none |
| 1.3(c), (e) | x ≤ y; y < x with x ≲_G y; m = 1 | Pass(x, y, 1) for x ≤ y; for y < x: v(y) ≤ v(x) and dim equal (unit·res x = unit·res y), so v(x) = v(y); m = 1: natMat(1) = 1, logSize(1) = 0, (e) is the injectivity of (c) | holds | none |
| 1.4(a), (b) | A = 0; b = 0; b = 2 | br(s, 0) = 2·br(s, 0) gives 0; ver(s, scalar 0) = 0 not bijective, excluded by b ≠ 0; price(scalar 2) ≤ (log 2)/n, cheap | holds | none |
| 1.5(a)–(c) | x = μ_s; t = s; t′ ≤ t ≤ s; t = s in (c) | ev(s, μ_s) = vx(μ_s, μ_s, 1) = id; resX(s, s) = ev(s, μ_s) = id; t = s: rank unit·min(res x, res μ) = unit·1 at res μ = 1, res x = 3, against the formula's 2·unit | apartness needed in (c) | none (Check kept) |
| 1.5(e)–(g) | one-point I; empty I; res μ_s = res μ_t = 1 with res x = 3, 2 | one point: (e) reads res x ≤ res μ_s, i.e. (g); empty I: target of dim 0, surjective, injective only if unit·res x = 0 (res x ≤ 0 = empty sum); pair: rank 2·unit, dim V(x) 3·unit (surjective, not injective for unit > 0), at res x = 2 bijective | holds | N05 applied |
| 1.6(d) | n = 10, s.t = 1/4, ℚ(i), p = 2; n·s.t integral; ℚ(√−2), p = 2 | ord ⌈2.5⌉ = 3; fares 0.207944 + 0.415888 = 0.623832 ≤ 0.35·5·0.693147 = 1.213008; integral case ℚ(i): toll 3·s.t·log 2 = 2.079442·s.t against (1, 1): 1.386294·s.t (too small), (2, 3): 3.465736·s.t; ℚ(√−2): diff = 1.5·log 2 = 1.039721, ⌈1.5⌉ = 2, toll = 5·s.t·log 2 = 3.465736·s.t ≤ (2·1.5 + 3)·log 2·s.t = 4.158883·s.t, and (2, 2) gives exactly 3.465736·s.t | bound holds; (1, 1) fails | C04 applied |
| 1.6(e), (f) | X ≤ 0; X = (1/2)·log p/n; m = m′ | step 0, fare 0 ≥ X; step ⌈1/2⌉ = 1, fare log p/n ∈ [X, X + log p/n]; m = m′: X = toll > 0, gap bill ≥ 1 | holds | none |
| 2.7 | M = 1; M = 0; κ < 0 | weight of a row of 1 is 1 ≤ e^κ iff κ ≥ 0; rows of 0 weigh 0 ≤ e^κ; strut(0) = 2·strut(0) = 0 | Checks true | none |
| 2.8 | I empty; I a point | copi over ∅ is 0, mask of ⊥ = (zero object) × ker ev(s, y); one column A: kernel {(u, v) : ev(s, y)v = br(s, A)ev(s, x)u}, the relation of MM | Checks true | none |
| 2.9 | slot band (1, 2), t = 1; A = 0 | μ = log 2 = 0.693147 ≥ 1/quoteMesh; floorWide < ledge; htB(0) = 0 ≤ c.y, OkB(0) | clients exist; (e) holds | none |
| 2.10 | U = ⊥ on plain plates; x = 1 | restrict(⊥, x) = ⊥, mass 0 = 0·res x; height(⊥) = ht(0) = 0 (gauge); x = 1: res 1 = 1, clause (3) is the definition of mass | ⊥ always synchronised | N01 applied |
| 2.11 | unit = 0; good cut on plain plates | height/0 = 0 ≤ₐ limit(c) > 0 (ν, self > 0, K0 ≥ 1, c.y wide); clauses (2), (3), (5), (6), (7) give Sync (1)–(4), (6) | Checks true | none |
| 2.12 | span (U, U); x < 0 and x > ledge; G = EjS_17 | amount 0, mints nothing; v′ constant outside [0, ledge], ≥ U₀; Ej_14 ≤ Ej_17 moderate at of(Ej_17), so Quota small (f); Ej_12 ≥ 2 not tiny, res(Ej_12) > 0 | (f) holds; Checks true | none |
| 2.13 | trivial span; clause (3) of the mesh law; roomy and not | gain = 0; cashBound − floor = μν + (K0/10⁸)·self = μν + target/10⁶, so (3) ⟺ μν ≤ 99·target/10⁶; (5), (6) from 2.9(e), vacuous when not roomy | (f) holds; Checks true | none |
| Conventions: ≲ against ≲_G | G < sharp, x = 1/v(sharp) | x tiny at G (v(sharp) above every standard power of v(G)), not tiny at sharp: x ≲_G 0 true, x ≲ 0 false | ≲ ⟹ ≲_G only | none |
| Constants of Layer 2 | each row against the library's Rebase/Offer, Result, Contract (as read in the design review at 25d68c0) | Quota = [2^(Ejbits_14)], quoteMesh Slack_590000000, sheet bound Slack_580000000, accuracies Slack_600000000 and Ej_12, factors 1/100, 1/10⁸, 1, 50, 1/10⁴, scales EjS_17, EjS_54 | unchanged from the accepted design | none |

Context: the Lean file has no section `variable`s; each declaration carries its binders (`[Fact p.Prime]`, `[NumberField K]`, `[IsGalois ℚ K]` where (a) needs it). Generality: (a) for Galois K and every prime p and every ring map v, (b) for every number field; README and Lean agree.

## Dependency check

```
depcheck: 138 roadmaps, 679 edges, 0 problem(s)
```

No UPWARD, CYCLE or `moved:` line. The family suppliers are not in the merge order, so the check sees their edges only once the intake places them.

## Section check

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPacketsPartIII (#8415 at 2c122f3)
sections: 0 finding(s) against 9502198e6dca (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Full gate on a scratch clone of the content checkout with the folder added (`gate <clone> RestrictionSpacesOfStationsPartIII --base 9502198`): every count 0, `OK`. `depgraph.sign_problems` on the README: `[]`. `additions.package_problems`: `[]`. `roadmaps resolve`: the only leads are the five family suppliers ("no roadmap … on main or in an open pull request"), as expected; no Lean name found nowhere.

## Filed text

| Filed section | In the roadmap | Status |
| --- | --- | --- |
| Scope (parts of the family, the headline, what this part proves and assumes, PlaceAPI) | Summary; Conventions ("Pages and classes are hypotheses", "Statuses and the formal library"); Scope and ownership | reworded; the headline and its fairness hypothesis are named, not restated |
| What the statuses mean (T1, T2) | Conventions, "Statuses and the formal library" | reworded; no section of this part has status T2 in the filed text, so only T1 and "definitions" occur |
| Owned elsewhere and not restated | Scope and ownership; Exact supplier contracts | reworded; filed short references followed to the ids those roadmaps now carry (HLC I §§4–7, 9–11 → §§2.4, 2.5, 3.6, 3.7, 4.9–4.11; HLC II §§1, 2, 4(b), 6, 7, 10(b), 12, 14 → §§1.1, 1.2, 1.4(b), 2.6, 2.7, 4.10(b), 4.12, 5.14; HLC III §§6–7, 9, 10, 12–17 → §§2.6–2.7, 3.9, 3.10, 3.12–3.14, 4.15–4.17; Part I §n and Part II §n → the ids of the Conventions table; PL III §6 → PressureLawsAndTaggedPacketsPartIII §3.6, where the board placed it) |
| Notation and conventions | Conventions | reworded; letters changed where they clash (A′ for B, m′, m″ for n, o, κ for u, U₀, U₁ for L, U, Φ for r, Ψ for q, resX for res) |
| §1 Scalars and clearing | 1.1(a), (b) | same, reworded; 1.1(b′) added beside it |
| §2 Integrality at a prime, coherence, local differents | 1.2(a)–(d) | (a), (b), (d) same; (c) reworded: the instance of PlaceAPI is written as the one clause the filed route uses (every instance gives it), so the filed statement follows; status "T1 given its hypothesis" as filed; (c′) added |
| §3 Section maps under the section page | 1.3(a)–(f) | same, reworded (letters) |
| §4 Branch actions under the cold page | 1.4(a), (b) | same, reworded (letters) |
| §5 Evaluation below and above the critical width | 1.5(a)–(g) | same, reworded (letters) |
| §6 Flights, tolls and gap bills | 1.6(a)–(f) | same, reworded (letters) |
| §7 Grids and grid actions | 2.7(a)–(c) | same, reworded (κ) |
| §8 Column masks and bills | 2.8 | same |
| §9 Quotes, clients, carts and the raw sale | 2.9(a)–(e) | same, reworded (Ψ, A′) |
| §10 Synchronised cuts | 2.10 | same |
| §11 Good cuts, totality, boundedness and mesh sales | 2.11(a)–(d) | same |
| §12 Rooted and watered plates, spans, rebased sheets | 2.12(a)–(e) | same, reworded (U₀, U₁); (f) added |
| §13 Rolling families and the laws of rebasing | 2.13(a)–(e) | same, reworded (Φ); (f) added; status "definitions" as filed |
| Why it matters (end goal) | Summary, first two sentences | reworded: the rank identity of RankAndOrderOfVanishing, with ZerosOfEllipticLFunctions and TateShafarevichFiniteness, reached through RestrictionSpacesOfStationsPartVI, InterpolationAtRetainedPlaces and RestrictionToSynchronizedIntervals; RankAndOrderOfVanishing §§5.3, 5.4, 6.3, cited in the purpose only, are not restated |
| Known sources | References; sources.toml | same keys (OAI26TSF, OAI26BSD, OAI26lib), cited by printed number and page, the library by path and declaration name (no line numbers); Mil20 added by the design for the classical facts of 0.14 |

## Beyond the filed text

Section 0.14 (inertia at an embedding and the local differents for every number field, with Milne's locators and the Tau Ceti citation); 1.1(b′), 1.2(c′), 2.12(f) and 2.13(f); the table of constants; every Check; the Lean statements of 0.14; the homonym list. All were in the accepted design except the Tau Ceti citation (C06), the homonyms of N02 and the per-section supplier lists added under C05.

## Doubts about the filed text

None. The named development (openai/math at 25d68c0) was not reopened in this lane; the design review opened its 21 files and found every filed status borne out.
