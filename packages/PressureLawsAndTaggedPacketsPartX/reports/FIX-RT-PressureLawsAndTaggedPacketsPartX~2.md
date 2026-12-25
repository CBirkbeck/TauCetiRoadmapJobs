# FIX-RT-PressureLawsAndTaggedPacketsPartX~2

Repair of red-team round 2. Pass a (accepted) raised two small corrections and one format note. Pass b (needs changes) raised one finding (P2), one small correction and one format note. All six are applied. None overlaps another.

Files changed:
- `packages/PressureLawsAndTaggedPacketsPartX/README.md`
- `packages/PressureLawsAndTaggedPacketsPartX/Suggested.lean` (module docstring only)

`additions.json`, `metadata.toml`, `sources.toml` and `design/plan.json` are unchanged. No Lean statement, section id or Lean name changed.

## RT-PressureLawsAndTaggedPacketsPartX~2b/F01 (P2) — applied

The witness holds. Take α = β = ∅ and l : ∅ → ∅. No map O_K → ∅ exists, because O_K is nonempty, so the factorisation in 1.1(d)(iii) fails. The library's lemma has the hypothesis: OAI26lib, Sharp/Test/Frozen.lean, `codec (Z : Type*) [Inhabited Z]` (that file's extraction, lines 106–109). Its proof extends by `default` (line 121).

Old → new (1.1(d)(iii)): "every map l out of β has a map g out of O_K" → "every map l from β to a nonempty set Z has a map g : O_K → Z". Route: "extended arbitrarily" → "extended off the image by a point of Z, which needs Z nonempty". New Check: "Coding needs a nonempty target" (the witness above).

Pattern: the two routes that use the factorisation now name their target:
- 1.1(d)(v): "every map from β to the nonempty set A_inf".
- 1.4(d): the same words, and that Quiet quantifies over the maps into A_inf (PressureLawsAndTaggedPackets §1.5, where Quiet(f) asks QuietThrough(l ∘ f, k) for every l : X → A_inf).

2.7(a) uses only the frozen half of (iii), so it is unchanged.

## RT-PressureLawsAndTaggedPacketsPartX~2a/C01 (small correction) — applied

Read alone, the collapse sentence of the Theorem of 1.5(e) is false. Take x_i = p_i = q with q not frozen, and y = 0. The library's `Seeded.collapse` takes the relation as an argument, and its decoder `d : u.Decoder ϖ r` carries the same ϖ as `u.Seeded ϖ m ε x msg y` (OAI26lib, Sharp/Test/Seeding.lean, lines 69–73 of that file's extraction).

Old → new: "For a decoder 𝔇 at 2, if every x_i − p_i and y are frozen …" → "If Seeded(π, m, ε; x, p; y) holds with the element π of a decoder 𝔇 = (π, r) at 2, and every x_i − p_i and y are frozen …".

The suggested "If moreover" is not used, because the collapse needs none of the Theorem's Scale/Fit hypotheses, and the library asks none. The route of "Collapse" now says the decoding is that of Seeded with the multiplier π. New Check: "The collapse needs Seeded".

Pattern: 1.5(f) ("Chord … give") and 1.5(h) ("a chord as in (f)") already state their relation.

## RT-PressureLawsAndTaggedPacketsPartX~2a/C02 (small correction) — applied

The reviewer is right: both steps are true and both were left unsaid. Both were added in this roadmap's words. Citing PressureLawsAndTaggedPacketsPartV §3.7 instead would point at outlines whose proofs that roadmap leaves here.

- Route of 2.7(e), old → new. Old: "carried to the station's world, puts it under the ceiling". New, added first: the carried barrier kills proj_U(h ∘ f ∘ sym) for every h : β → A_inf. As β is finite, g = Σ_b g(b)·δ_b. Each term hear(δ_b ∘ f ∘ sym) has rec_(F,U) = 0, because its coordinates are integer multiples of a 0/1 map. So the projections of the sum and of its slices vanish (PressureLawsAndTaggedPacketsPartV §§2.3(d) and 3.7(a); PressureLawsAndTaggedPackets §1.5).
- Consoles paragraph of 2.7(g). Old: one clause. New: (1) base ∘ r = prev, since room_c(i) ⊆ {prev(i)} × ℕ; (2) a station of y is a station of z along the ground step's carry, with the same radio and the same sym (PressureLawsAndTaggedPacketsPartV §3.6(b)); (3) tune(h ∘ r ∘ sym) = tune((h ∘ r) ∘ sym) is rooted. The cost b comes from composing steps (PressureLawsAndTaggedPacketsPartV §3.6(c)).

All the cited sections were already on 2.7's Needs line.

## RT-PressureLawsAndTaggedPacketsPartX~2a/N01 (format note) — applied

Old → new (paragraph "*In `Suggested.lean`.*" of 3.9): "… `Mode.active` and `Digitizes`." → "…, the focus mode taking σ ∈ Arch K, a ring map K → ℂ (Conventions)."

## RT-PressureLawsAndTaggedPacketsPartX~2b/C01 (small correction) — applied

3.10(f) bounds H by #Chip(wide) without naming the chip system it is formed from. The library uses its chosen chip system (OAI26lib, Sharp/Payload/Complete.lean, `high_exists`, the bound `Fintype.card (Chip (.wide (K := K))) ≤ H`, line 48 of that file's extraction).

Old → new (3.10(f)): "… H ≥ |σπ| for every σ." → "…, for a chip system 𝒞 (3.9(a)), with Chip(wide) formed from 𝒞 (3.9(b))". Route step 4: "a wide peel (3.9(c))" → "a wide peel (3.9(c)), for the chip system 𝒞 of the statement". C = 10⁶A² does not depend on 𝒞, so no constant changes.

Pattern: 3.9(b) used 𝒞 without introducing it. It now opens "For a chip system 𝒞 (any one, the same throughout (b)–(e))". 3.9(f), (f′) and 4.11(c) already name their chip system.

## RT-PressureLawsAndTaggedPacketsPartX~2b/N01 (format note) — applied

Module docstring of `Suggested.lean`: "Local (its §4.10)" → "Local (PressureLawsAndTaggedPacketsPartIII §4.10)", and "two-sided ghost sequences (its §1.4)" → "(PressureLawsAndTaggedPackets §1.4)". No other "its §" remains in either file.

## Adversarial pass on the changed text

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 1.1(d)(iii), new | α = β = ∅, Z = ∅; α = β = ∅, Z = {∗}; α = {a}, β = {b, c}, f(a) = b, Z = {0, 1}, l(b) = 1, l(c) = 0 | Z = ∅ is excluded now. Z = {∗}: g constant ∗, both sides are the empty map. Third case: enc(b) = 0 (the injection of {b}), enc(c) = 0 (the extension), g(0) = 1, so l(f(a)) = 1 = g(enc(f(a))); enc is not injective on β, only on f(α), as stated | holds | the statement |
| Check "Coding needs a nonempty target" | the instance above | #Hom(O_K, ∅) = 0, O_K ∋ 0 | true; separates the stated form from the form without the hypothesis | new Check |
| 1.1(d)(v), 1.4(d) routes | target A_inf | 0 ∈ A_inf, so A_inf is nonempty and the new hypothesis of (iii) holds | holds | wording |
| 1.5(e) collapse, new | L = 0; x_i = p_i = q not frozen, y = 0; 𝔇 = (π, r) | L = 0: no p_i, nothing to prove. Second case: x_i − p_i = 0 and y = 0 are frozen and p_i = q is not, so by the collapse Seeded fails on these data. The library's decoder carries the ϖ of Seeded | holds; the multiplier must be the decoder's π | the statement |
| Check "The collapse needs Seeded" | as above | contrapositive of the collapse | true | new Check |
| 2.7(e) route | β = ∅; β = {b} | β = ∅: Σ = ∅, g = 0, tune 0 = 0 ∈ Mark(l, t·r). β = {b}: δ_b ∘ f ∘ sym = 1, hear 1 = emb 1, and the barrier with h = 1 gives proj_U(1) = 0 beyond the wall, so rec_(F,U)(1) = 0 | complete | route |
| 2.7(g) Consoles | a < b, β = ∅; general | r(i) = seat_c(i, 0) ∈ {prev(i)} × ℕ, base(r(i)) = prev(i); cost a + (b − a) = b; β = ∅: r is the empty map, nothing at stations | complete | route |
| 3.10(f), 3.9(b) | grid with K = ℚ; grid with ℚ(i) | #Chip(wide) = 4·81 = 324 for ℚ and 4·81² = 26244 for ℚ(i); H ≥ max(1000, A, B, n_K, r_K, 324) for ℚ. C = 10⁶A² for every 𝒞 | holds for every chip system; Checks of 3.9 and 3.10 unchanged (charge(1, 324) = 1945, charge(1, 26244) = 157465, 15360 ≤ 250000) | wording |

No other Check or worked example uses a changed object. The constants of 4.11 do not change (C₀ = 324000973000649 for the grid).

## Elaboration

`lake env lean packages/PressureLawsAndTaggedPacketsPartX/Suggested.lean`, run from the content checkout: three warnings "declaration uses `sorry`" (lines 108, 117 and 128), no error. I also elaborated a scratch copy with `#check @name` for all nine declarations. The types are the ones in `signatures.md`; only the docstring changed, and no binder was lost.

## Dependency check

    depcheck: 125 roadmaps, 572 edges, 0 problem(s)

No UPWARD or CYCLE line.

## Section check

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPackets (#7656 at 4300cfd); PressureLawsAndTaggedPacketsPartV (#8425 at aa68aba); PressureLawsAndTaggedPacketsPartVI (#8419 at 513bead); PressureLawsAndTaggedPacketsPartXI (#8338 at 820666f); PressureLawsAndTaggedPacketsPartIII (#8415 at bc161b8); PressureLawsAndTaggedPacketsPartVII (#8434 at 5d7b690); PressureLawsAndTaggedPacketsPartIX (#8339 at 43f7e75); PressureLawsAndTaggedPacketsPartIV (#8422 at 80c867c)
    sections: 0 finding(s) against 0c72659032e3 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

## Supplier citations of the changed sections

No Needs line changed. These are the citations of the changed passages, each read at the head the section check names.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | PressureLawsAndTaggedPacketsPartXI §1.2 | yes | yes | (d)(iii) separation of values, unchanged use in the route of (d)(v) |
| 1.4 | PressureLawsAndTaggedPackets §1.5 | yes | yes | Quiet(f) for f : α → X quantifies over l : X → A_inf |
| 1.5 | PressureLawsAndTaggedPacketsPartVII §3.9 | yes | yes | (d) decoding a prefix relation under Decode(B, h, ϖ) with the ϖ of the prefix relation |
| 1.5 | PressureLawsAndTaggedPacketsPartVII §3.8 | yes | yes | (a) the prefix relation (definition of Seeded, unchanged) |
| 2.7 | PressureLawsAndTaggedPackets §1.5 | yes | yes | Carries transports proj_(F,U)(l ∘ f) = 0 on horizontally bounded cells |
| 2.7 | PressureLawsAndTaggedPacketsPartV §3.7 | yes | yes | (a) Barrier on horizontally bounded cells of the frame of a_l beyond the wall; (c) machine game, seen watches, restriction |
| 2.7 | PressureLawsAndTaggedPacketsPartV §2.3 | yes | yes | (d) slices commute with e_(G,U) for every cell; (e) Slope |
| 2.7 | PressureLawsAndTaggedPacketsPartV §3.6 | yes | yes | (b) a station of y along Carries(x, id; y, prev) is a station of x with map prev ∘ sym; (c) steps compose with costs added |
| 2.7 | PressureLawsAndTaggedPacketsPartVI §1.3 | yes | yes | (e) the marker law under the ceiling (tilt_l(t), 0) |
| 3.10 | PressureLawsAndTaggedPacketsPartV §4.8 | yes | yes | (c) Layouts, unchanged use |

## Filed text

| Filed section | Where | Row |
| --- | --- | --- |
| §1 | 1.1 | same. The changed clause (d)(iii) and the route of (d)(v) are additions with no counterpart in the filed text (Conventions, Numbering); the filed (a)–(c) are unchanged. |
| §4 | 1.4 | same: only the route of (d) changed (it names the target A_inf); the statement is as filed. |
| §5 | 1.5(e) | reworded (C01 of pass a). Filed: "For a decoder d at 2, if every x_i − p_i and y are frozen for hue(d), then every p_i and x_i is." Now: "If Seeded(π, m, ε; x, p; y) holds with the element π of a decoder 𝔇 = (π, r) at 2, and every x_i − p_i and y are frozen for hue(𝔇), then every p_i and every x_i is frozen for hue(𝔇)." The filed sentence follows "Seeded gives Routed" in the same theorem, and the library's statement takes Seeded; the new wording names that hypothesis and the shared π. No hypothesis beyond the filed theorem's relation is added. |
| §7 | 2.7 | same: the routes of (e) and (g) changed; (e) and (g) are additions beside the filed (a)–(c). |
| §9 | 3.9(b) | reworded: the clause "For a chip system 𝒞 (any one, the same throughout (b)–(e))" introduces the 𝒞 the filed (b) uses. |
| §10 | 3.10(f) | reworded: the chip system from which #Chip(wide) is formed is named. The filed "H … chosen by the library" stays carried as "every real H …", of which the library's H is one (as in the package report). |

No row reads `corrected:`.

## Beyond the filed text

- Two Checks: "Coding needs a nonempty target" (1.1) and "The collapse needs Seeded" (1.5).
- The hypothesis "Z nonempty" in 1.1(d)(iii), which is this roadmap's addition, taken from the library's `codec`.

## Doubts about the filed text

- none

## For the maintainer

- No name that other roadmaps cite changed. No section id was added, removed or renumbered, and no Lean statement changed.
- 1.1(d)(iii) now asks for a nonempty target. Its only users are 1.1(d)(v), 1.4(d) and 2.7(a) here, and their targets are A_inf and O_K. PressureLawsAndTaggedPacketsPartV §3.6(a)(vii), whose route is an outline, sketches the same coding with "every map out of β". Its uses are into A_inf, so nothing there is false, but its wording has the same gap. That roadmap is an open pull request, and this package does not edit it.
- Ownership against open work: no new object was introduced. The objects touched (coding, seeds, barriers, consoles, chip systems) are owned as before, by PressureLawsAndTaggedPacketsPartV and by this roadmap.
