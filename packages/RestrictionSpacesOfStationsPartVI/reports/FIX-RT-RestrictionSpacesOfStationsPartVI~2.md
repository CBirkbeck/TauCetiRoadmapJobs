# FIX-RT-RestrictionSpacesOfStationsPartVI~2: repair after red-team round 2

Both red-team passes of round 2 (RT-RestrictionSpacesOfStationsPartVI~2a and ~2b) accepted the roadmap. Neither raises a finding (no R or F item). Between them they raise two small corrections (a/C01, b/C01) and five format notes (a/N01–N04, b/N01, where a/N01 and b/N01 are the same note). I checked every item against the formal library in the sources cache, the board designs and packages of the suppliers, the pinned Tau Ceti, and the open head of RestrictionSpacesOfStationsPartIII (#9112, now at cd41dea). All of them hold, and all are applied. The two small corrections get sections below, because the first was repaired in one more place than the review names and the second was applied with one more step than the review proposes. Only `packages/RestrictionSpacesOfStationsPartVI/README.md` changed. `Suggested.lean`, `metadata.toml`, `sources.toml`, `additions.json` and `design/plan.json` are unchanged. The package makes no supplier addition, and the plan has no `gaps` entry.

## RT-RestrictionSpacesOfStationsPartVI~2a/C01 (small correction) — applied

Five clauses take no PrismAPI argument: 2.5(c), and 3.12(d) and (e) with their module forms (f) and (g). In the library, tide_cost (Rect/Vessel/Tide.lean) and paired_range (Rect/Lens/Rendezvous.lean) are stated for an arbitrary length category, before each file's line `variable [PrismAPI]` (OAI26lib extractions: Tide.lean lines 21–46 against line 51; Rendezvous.lean lines 22–38 against line 43). Boat.lean opens with `variable [PrismAPI]` before Pixel, Buoyant and Boat, and Dye.lean puts PrismAPI before its boat, so the clauses about a chassis or a boat do carry the argument.

- Summary: "Every statement is made under … PrismAPI" → "Every statement about a chassis or a boat is made under …".
- Conventions, "The class argument": "of every statement and construction of this roadmap" → "… about a chassis or a boat …; the calculus of hues along any filter (2.5(c)) and the linear facts 3.12(d)–(g) do not involve it".
- The same pattern, repaired: "Sources and status" said that every theorem carried from the collection has a declaration "under PrismAPI". 3.12(d) and (e) are carried from the collection and take no PrismAPI. It now reads "under PrismAPI when it is about a chassis or a boat". The contract of PressureLawsAndTaggedPacketsPartIII §3.7 was corrected the same way.
- The other mentions of PrismAPI are true as written: the Regatta bullet, the Numbering paragraph, the opening of Layer 1 ("the only hypothesis of the headline besides PrismAPI"), 5.31(c) with its route and locator, and Scope and ownership.

## RT-RestrictionSpacesOfStationsPartVI~2b/C01 (small correction) — applied

The statement of 5.30 is unchanged. The route of 5.30(a) and (b) gains the two missing steps, and RestrictionSpacesOfStationsPartV 3.16 joins 5.30's Needs line and its Dependencies sentence.

- (a): "(5.24(b))" → "(5.24(b), with Visa(s, canon, sep, 1) from RestrictionSpacesOfStationsPartV §3.16(c), as shift sep = shift canon = 0 and shape canon = 0 ≤ 1 = shape sep, RestrictionSpacesOfStationsPartII §1.6(a))". At the submitted package (9720dc0), RestrictionSpacesOfStationsPartV §3.16(c) gives Visa(s, a, a′, 1) when shift a′ ≤ shift a and shape a ≤ shape a′. RestrictionSpacesOfStationsPartII §1.6(a) fixes canon = (0, 0) and sep = (1, 0), and its §1.6(b) makes both valid, as 5.24(b) asks.
- (b): "(4.18)" now names each piece of the plot. The uprights come from 4.18(c), since fromInt A and fromInt A′ are OK (RestrictionSpacesOfStationsPartII §4.18(b)). trueGlass comes from 4.17(b), since trim sends berths into themselves (RestrictionSpacesOfStationsPartV §4.20). The carry comes from 4.18(a), as the review asks: the poem of atPrime(p, spin(f, ℓ, e)) is a note of that family (RestrictionSpacesOfStationsPartV §3.16(a), first clause), the family is OkLocal for tensor units (§4.20), and sep is separated, so the poem sends B_s(sep) into itself (§3.16(a), last clause). The composite comes from 2.9(a). The review asked only for the carry. The uprights and trueGlass were also left to "(4.18)", which does not cover trueGlass, so they are named too.
- The library takes the same steps: Rect/Compass/True.lean, true_canon, closes the visa by visa_one and a comparison of shapes (extraction line 78). Rect/Compass/Sword.lean, true_torque, uses note_poem, Note.stable with whirl_ok and the separated shape, and cruise_upright with ok_fromInt (extraction lines 64–70).
- The same pattern elsewhere: no other route applies 4.18(a). The other use of 5.24(b), HotPage (23) in the table of 5.25, has the visa in the page's own clause, and 5.25 already needs RestrictionSpacesOfStationsPartV 3.16. 5.28(a) applies 4.18(e) to the poem under the Visa(s, a, b, atPrime(p, A)) that its statement assumes, and 5.28 needs RestrictionSpacesOfStationsPartV 3.16. Neither needs an edit.

## The format notes (applied)

- **a/N01, b/N01** (the last sentence of the 3.12 Needs paragraph): deleted from the Needs line. It stays in the Dependencies paragraph of Layer 3 ("Its clauses (d) and (e) need only … and its clauses (f) and (g) Mathlib only"). Every item of the sentence is still on the line, so no edge changes.
- **a/N02** (the leakage): the HyperfiniteLengthCategoriesPartIII board design defines D(U, V) = dim U − dim(U ⊓ V) at the head of its §2.7, and its §2.8 states the laws (a)–(e). The Conventions table now reads "§2.7 the leakage D(U, V), detection, rank–nullity and the modular law; §2.8 the laws of the leakage". The contract reads "§2.7 (the leakage D(S, V) = dim S − dim(S ⊓ V), written leak(S, V) here; …), §2.8 (the laws of the leakage)". The witness "The leakage counts the part outside" now says that leak is the leakage that §2.7 defines and writes D(S, V).
- **a/N03** (Tau Ceti comparison): checked at the pin with `#check`. `Function.Exact.comp_eq_comp_of_prod_coprod`, `Function.Exact.bijective_restrict_ker_of_prod_coprod` and `Function.Exact.bijective_mapQ_range_of_prod_coprod` (TauCeti/LinearAlgebra/Exact.lean) all assume `Function.Exact (α₀.prod δ) (d.coprod (-α₁))`. By Mathlib `LinearMap.exact_iff` (`Function.Exact f g ↔ ker g = range f`), that is the conclusion of 3.12(f). The first theorem returns `d ∘ₗ α₀ = α₁ ∘ₗ δ`, the hypothesis a∘f = b∘g of 3.12(f). "From Tau Ceti" now names all three, and "From Mathlib" lists `LinearMap.exact_iff` for comparison only. Neither pinned library proves 3.12(f), as before.
- **a/N04** (the letter k): "Words with other meanings" gains a bullet. *k* is the station field (field (18) of 1.2, 5.30), the number K_p (3.14), and an exponent (3.15(c), an element of ℤˢ; 4.22, that of a pairing).

## Adversarial pass on the changed text

No statement, clause letter, Check or Lean signature changed. The pass covers the changed conventions, routes and contracts.

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| "every statement about a chassis or a boat is under PrismAPI" (Summary, class argument, status sentence, contract) | 2.5(c); 3.12(d), (e); 1.1; 2.5(a); 1.2 | 2.5(c): a filter on any type, no chassis; tide_cost before `variable [PrismAPI]` (Tide.lean 21–46 vs 51); paired_range likewise (Rendezvous.lean 22–38 vs 43); Pixel, Buoyant, Boat after Boat.lean line 20 `variable [PrismAPI]`; Dye.lean line 24 `variable [PrismAPI] (z : Boat)`; Fair.lean line 21 | the old sentence fails on 5 clauses, the new one holds on all of them | narrowed (a/C01 and pattern) |
| 5.30(a) route, Visa(s, canon, sep, 1) | a = canon = (0, 0), a′ = sep = (1, 0); the reverse; a′ = twist(sep, 1) | shift 0 ≤ 0 and shape 0 ≤ 1: holds. Reverse: shape 1 ≤ 0 fails, so §3.16(c) does not give Visa(s, sep, canon, 1). twist(sep, 1): shift 1 ≤ 0 fails, as in that roadmap's Check "visas do not raise shifts for free" | the visa the route uses holds; the direction matters | step added |
| 5.30(b) route, the carry as a plot | r = poem(s, atPrime(p, spin(f, ℓ, e))), a = b = sep; the variant at canon | Note(s, poem(s, M), M) by §3.16(a); OkLocal by §4.20 when every f(j) is a tensor unit (the hypothesis of 5.30(b)); shape sep = 1 ≥ sep gives r(B_s(sep)) ≤ B_s(sep); 4.18(a) then gives a plot with pen r. At canon (shape 0 < sep), without coherence, §3.16(a) gives nothing, which is why the composite is formed at sep | holds | step added |
| 5.30(b) route, uprights and trueGlass | fromInt A for A ∈ intSquare; trim at sep | fromInt(A) OK (RestrictionSpacesOfStationsPartII §4.18(b)), so 4.18(c): a plot with pen nib(fromInt A); trim sends every B_t(a) into itself (§4.20), so 4.17(b) with t = s, a = b = sep: a plot with pen trim; 2.9(a) composes plots, pen nib(A)·trim·poem·nib(A′) | holds | named |
| leakage attribution | the HyperfiniteLengthCategoriesPartIII board design §§2.7, 2.8; the witness | §2.7 head: D(U, V) = dim U − dim(U ⊓ V); §2.8(a): D(⊥, U) = 0, D(U, ⊥) = dim U. With S = ⊤, V = ⊥: leak = dim X; with S = ⊥, V = ⊤: 0 | agrees | attribution moved |
| Exact.lean comparison | 3.12(f) with f = α₀, g = δ, a = d, b = α₁; ℤ, f = g = id, a = b = 2 | exactness of (α₀.prod δ, d.coprod (−α₁)) is range = ker (`LinearMap.exact_iff`); comp_eq_comp_of_prod_coprod returns d∘α₀ = α₁∘δ, which is a∘f = b∘g; the diagonal of ℤ² = ker(2y − 2z), exact | agrees | sentence added |
| letter k | lines of field (18), 3.14, 3.15(c), 4.22, 5.30 | "embeddings of k at p"; "k = K_p"; "k ∈ ℤˢ"; "Pairing(s, t, p, k)", t.a = p^k·s.a; "k the station field" | three meanings, as listed | bullet added |
| 3.12 Needs | the items of the deleted sentence | HyperfiniteLengthCategoriesPartIII 2.4, 3.12 and 3.13 and the Mathlib items are all still on the line | no edge changes | sentence deleted |

## Supplier citations changed in this round

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 5.30 | RestrictionSpacesOfStationsPartV 3.16 | yes: submitted board package (9720dc0) | yes | (c) Visa(s, a, a′, 1) if shift a′ ≤ shift a and shape a ≤ shape a′; (a) Note(s, poem(s, M), M), and a note of an OkLocal family sends B_s(a) into itself when shape a ≥ sep |
| 5.30 | RestrictionSpacesOfStationsPartV 4.20 | yes: submitted board package (9720dc0) | yes | atPrime(p, spin(f, l, w)) OkLocal for tensor units; trim sends every berth into itself (already cited) |
| 5.30 | RestrictionSpacesOfStationsPartII 1.6 | yes: board design | yes | (a) canon = (0, 0), sep = (1, 0); (b) canon and sep valid (already cited) |
| 5.30 | RestrictionSpacesOfStationsPartII 4.18 | yes: board design | yes | (b) fromInt(A) is an OK matrix (already cited) |
| 3.15, 5.26 | RestrictionSpacesOfStationsPartIII §§1.3 and 1.5 | yes: open head #9112, now at cd41dea | yes | re-read at the new head: §1.3(a) track(A) descends with vy₂ likewise, §1.3(d) V₂ and Vy free of mass unit·res x with vy = crop(vy₂, B/2, B); §1.5(a) ev(s, x) onto for μ_s ≲ x, §1.5(d) dim X(s) = unit·res μ_s |

## Checks

- **Elaboration.** `lake env lean packages/RestrictionSpacesOfStationsPartVI/Suggested.lean`, run from the content checkout, exits 0. The only messages are `declaration uses 'sorry'` at 39:8 and 53:8. The file is unchanged.
- **Signatures.** I put `#check @range_prod_eq_ker_coprod_neg` and `#check @finrank_add_finrank_le_of_retract` in one scratch copy and elaborated it once. The types are those of round 1 and agree with 3.12(f) and 3.12(g): `… a ∘ₗ f = b ∘ₗ g → Function.Surjective ⇑f → b.ker ≤ Submodule.map g f.ker → (f.prod g).range = (a.coprod (-b)).ker` and `… [FiniteDimensional K Y] … r ∘ₗ i = LinearMap.id → r ∘ₗ b = a ∘ₗ r → g ∘ₗ i = f → Function.Surjective ⇑(g ∘ₗ b) → Module.finrank K Z + Module.finrank K X ≤ Module.finrank K Y + Module.finrank K ↥(f ∘ₗ a).range`. No binder is lost (the file has no `variable`), and nothing changed. A second scratch file with `#check` on the three Exact.lean theorems, `LinearMap.map_prodComm_ker_coprod_neg` and `LinearMap.exact_iff` elaborated with the types quoted above.
- **Dependency check** (after all edits):

      depcheck: 143 roadmaps, 717 edges, 0 problem(s)

  There is no UPWARD, CYCLE or `moved:` line. The new item cites RestrictionSpacesOfStationsPartV, which is already a supplier. The edge count went from 698 to 717 because the graph has more roadmaps (143 against 140), not because of this edit.
- **Section check** (after all edits):

      sections: citations of roadmaps not on main read against the head of the open pull request that adds each: RestrictionSpacesOfStationsPartIII (#9112 at cd41dea); PressureLawsAndTaggedPacketsPartIII (#8415 at 2c122f3)
      sections: 0 finding(s) against da117f5dc2ae (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

- No gate failures were listed for this round.

## For the maintainer

- RestrictionSpacesOfStationsPartIII's pull request moved from ada686a to cd41dea. The cited §§1.3 and 1.5 keep their ids, and the clauses used are unchanged.
- No section id, clause letter or Lean name changed, so no roadmap that cites this one is affected.
- 5.30 now also needs RestrictionSpacesOfStationsPartV 3.16. That roadmap was already a supplier in 19 sections. It is still a board package and is not yet in the job branch's merge-order file, as both reviews note for the humans.
- Ownership was not re-examined: this round adds no construction. The citations of the seven unsigned family suppliers stay as round 1 left them.

## Beyond the filed text

Bookkeeping and routes only. The added text is the two route steps of 5.30 with the Needs item RestrictionSpacesOfStationsPartV 3.16, the comparison with TauCeti/LinearAlgebra/Exact.lean and `LinearMap.exact_iff`, the attribution of the leakage to HyperfiniteLengthCategoriesPartIII §2.7, and the bullet on the letter k. No statement was added.

## Filed text

| filed section | where | status |
| --- | --- | --- |
| Statuses paragraph | Conventions, "Sources and status" (and "The class argument") | corrected: RT-RestrictionSpacesOfStationsPartVI~2a/C01. Filed: "a declaration with a closed term … (under PrismAPI and, where stated, Fair(z))". Now: "under PrismAPI when it is about a chassis or a boat and, where stated, Fair(z)", because the library's declarations of filed §12(d), (e) (tide_cost, paired_range) take no PrismAPI. Round 1's narrowing to the theorems carried from the collection stays |
| §12 | 3.12 | same statement; only the Needs paragraph lost its trailing remark, which stays in Layer 3's Dependencies |
| §30 | 5.30 | same statement; the route of (a) and (b) names the visa and the stability steps, and the Needs line adds RestrictionSpacesOfStationsPartV 3.16 (b/C01) |
