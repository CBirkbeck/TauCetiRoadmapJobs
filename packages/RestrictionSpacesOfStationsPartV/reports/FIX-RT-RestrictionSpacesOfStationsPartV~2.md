# FIX-RT-RestrictionSpacesOfStationsPartV~2

Two red-team passes of round 2. Pass ~2a raises one finding (F01, P2), two small corrections and one format note. Pass ~2b raises no finding, two small corrections and one format note. ~2a/N01 and ~2b/C01 make the same point (the "menu"); they are applied together. The sections below cover the finding and the corrections I dispute in whole or in part. Every other correction and note is applied and listed under *Small corrections applied*.

## RT-RestrictionSpacesOfStationsPartV~2a/F01 (P2) — applied

The finding is right. In 3.14 the tax of a canonical mode of a cabin X = (j, m) is e_j·m. For m = 0 the code is X_j^0 = 1, so lat(1) = F and P_X(a) = p^(shift a)·F = F (RestrictionSpacesOfStationsPartIV §§2.6(a), 4.16(b), read at its open head). Then p^(−1)·lat = F ⊆ lat, and the Check's claim "fails at x = −1" is false. Order 0 is the order of every room at an unlit chip (3.10).

Change (3.14, Check *Ratio modes pay no tax*): "For a canonical mode at y = 0 it reads p^x·P ⊆ P for x ≥ m, and fails at x = −1: p^(−1)·lat ⊄ lat." → "For a canonical mode of a cabin of order m ≥ 1, at y = 0, it reads p^x·P ⊆ P for x ≥ m, and fails at x = −1: p^(−1)·lat ⊄ lat, since p^(−1)·lat ⊆ lat would give lat ⊆ p·lat and so gap(p·lat, lat) = −len(lat, p·lat) ≤ 0, while p acts on lat with the positive step m·[K:ℚ]·p^(−j)·log p (RestrictionSpacesOfStationsPartIV §4.16(d)). At m = 0, the order of the rooms at unlit chips (3.10), the code is 1 and lat = P = F (RestrictionSpacesOfStationsPartIV §4.16(b)), so p^x·P ⊆ P holds for every x."

This is the review's repair with one difference: the reason for m ≥ 1 is spelled out using only the gap of this roadmap's Conventions and §4.16(d). Both are already on the needs line of 3.14, so the needs line does not change. (§1.4(c), the step of p^(−1), would have been a new need.) "Acts with step t" means that p·lat and lat are commensurable and gap(p·lat, lat) = t (RestrictionSpacesOfStationsPartIV §1.4, opening). Every prism has K Galois (RestrictionSpacesOfStationsPartIV §1.3(g)), so §4.16(d) applies.

Pattern: I checked every other Check that asserts a non-inclusion or a strict inclusion of power lattices. None needs a change, because each one holds at positive order:
- 3.10 *Smaller slots have larger berths*: at a lit chip the room of s has order m_s(n) > m_t(n) ≥ 0.
- 3.16 *Visas do not raise shifts for free*: at a lit chip the order is m_s(n) = ⌈n·s.t⌉ ≥ 1, since n > 0 and s.t > 0.
- 2.8 *Negative ballasts enlarge*: concerns O^L, where p is not a unit of T_c.
- 4.17, 4.18 and 4.20: these already state "positive orders", "m_s(n) > 0" or "m_s(n) ≥ 1".

## RT-RestrictionSpacesOfStationsPartV~2b/C02 (small correction) — disputed

The review's own conclusion is that "nothing in the README needs to change before" the port, and I make no change. The README states the citation form under *Citations of the family*. What the review asks to add is the reason for the form (the three suppliers are not yet on main or in an open pull request) and the fact that the form is temporary. Both describe the board's current state. The README must be timeless ("so far", "current" and process narrative are excluded), and either sentence would become false when those roadmaps are opened. The remedy the review proposes (sign the 65 citations once the three roadmaps can be read) is a task for the port. It is repeated under *For the maintainer* below.

## RT-RestrictionSpacesOfStationsPartV~2b/N01 (format note) — applied differently

Applied half: the Checks of 1.5 and 1.6 now say "below" after their forward references: "1.6(h) below" and "the twin of 2.9(d) below".

Not applied: "(Check only)" after RestrictionSpacesOfStationsPartIV §§2.9, 4.16 on the needs line of 2.7, and after §§1.2, 1.3 on that of 4.18. A *Needs:* paragraph holds prerequisites only, and remarks are ordinary prose outside it. A qualifier on a needs item is such a remark, and the tools read every item on that line as a need. In both sections the Check already names the supplier section at the point of use ("RestrictionSpacesOfStationsPartIV §4.16(d)" in the Check of 2.7, and "RestrictionSpacesOfStationsPartIV §§1.2(b) and 1.3(e)" in that of 4.18). A reader can therefore tell which part rests on it.

## Small corrections applied

- **~2a/C01** (usage lists under *Exact supplier contracts*). I recomputed every list mechanically from the 22 needs lines and repaired every disagreement, not only the three the review named:
  - PressureLawsAndTaggedPackets, Conventions: "(1.3, 3.10)" → "(1.3; Conventions)". 3.10 takes its bands through RestrictionSpacesOfStations §1.6; the stamps of *Slots and their numbers* use the convention.
  - RestrictionSpacesOfStationsPartIV §1.5 was listed for 4.17, and 4.17 does use it: its route uses I(x) and the cleanness of the codes and of 1 (§1.5(b)). So the needs line of 4.17 and its entry in the Layer 4 Dependencies gain "RestrictionSpacesOfStationsPartIV §1.5". The route sentence now cites "(RestrictionSpacesOfStationsPartIV §1.5(b))" at "the code 1 forks every clean element".
  - HyperfiniteLengthCategoriesPartII §§1.1, 1.2, 1.4(b): "(1.4, 1.5, 3.13, 3.14)" → "(1.1, 1.4–1.6, 2.9, 3.10, 3.12–3.14, 4.19)".
  - Same pattern, not named by the review:
    - RestrictionSpacesOfStationsPartIV §2.8 was listed "(4.18)" only, although 4.17 cites it (its route uses lat(xy) ⊆ lat(x) ∩ lat(y), from the opening of §2.8). The entry now reads "§2.8: the relaxed lattice lat(x) ∩ lat(y), which contains lat(xy) (4.17); and (a): … (4.18)".
    - HyperfiniteLengthCategories: "(1.1–1.6, …)" included 1.3, which does not cite it → "(1.1, 1.2, 1.4–1.6, 2.7, 2.9, 3.13, 3.16)".
    - Mathlib, the bullet with `IsModularLattice`: 3.15 added, since its needs line names `IsModularLattice`.
    - Mathlib, the bullet with `Real.log`: 0.22 added, since its needs line names `Real.log`.
  - After the edits the Dependencies paragraphs of Layers 1–4 equal the 20 needs lines item for item (compared by script).
- **~2a/C02** (the letter T): (F4) now ends "…, for the hypernatural setting T ∈ ℕˢ of RestrictionSpacesOfStations §1.7(c)". *Words with other meanings* now says "Four letters have several uses" and adds "T is the hypernatural setting of a station (RestrictionSpacesOfStations §1.7(c)) in (F4) and the ring R ⊗ O_K of a prism everywhere else". §1.7(c) at its open head: "n, T ∈ ℕˢ with 1 ≺_v(sharp) T and T⁴ ≺_v(sharp) n".
- **~2a/N01, ~2b/C01** (the menu): *Standing hypotheses* now reads "the menu of internal primes (the hyperfinite set *primes* of RestrictionSpacesOfStations §1.7(c))". The contract of RestrictionSpacesOfStations §1.7 now reads "the menu (the set *primes* of that section) with log p moderate at u". §1.7(c) at its open head: "a hyperfinite set primes of internal primes, light at u, with log p moderate at u for every p ∈ primes".

## Adversarial pass on the changed text

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 3.14 Check, canonical mode, m ≥ 1, y = 0 | K = ℚ, j = 0, m = 1, p = 2; j = 1, m = 2, p = 3; x = m, x = m − 1, x = −1 | tax = e_j·m, and e_j·m ≤ e_j·x iff x ≥ m (e_j > 0). Step of p on lat: 1·1·2⁰·log 2 = 0.693147 > 0; 2·1·3^(−1)·log 3 = 0.732408 > 0. If p^(−1)·lat ⊆ lat, then lat ⊆ p·lat, len(p·lat, lat) = μ·log[lat : lat]/log q = 0 and gap = −len(lat, p·lat) ≤ 0 < step | true; the proviso m ≥ 1 is needed | F01 |
| 3.14 Check, canonical mode, m = 0 | X = (j, 0), any shift, x = −1, 0, 5 | code 1, lat(1) = F (§2.6(a)), P = p^(shift)·F = F; p^x·F = F ⊆ F for each x | true for every x | F01 |
| 3.14(b) against the Check at m = 0 | tax = e_j·0 = 0; (b) at y = 0 asks 0 ≤ e_j·x | gives p^x·P ⊆ P for x ≥ 0; the Check adds that the inclusion holds for every x | consistent: (b) is sufficient, not necessary | none |
| (F4) with T identified | §1.7(c): 1 ≺_v(sharp) T and T⁴ ≺_v(sharp) n | 1 ≺ T ≤ T⁴ ≺ n gives 1 ≺_v(sharp) n, so 1/n is tiny at sharp and, as G ≤ sharp, at G | true | C02 |
| menu = primes of §1.7(c) | §1.7(c) at the open head | "log p moderate at u for every p ∈ primes" is (F2)'s first clause | same object | N01, C01 |
| 4.17 needs RestrictionSpacesOfStationsPartIV §1.5 | under a lens match, the codes at unlit chips (1, 1) and at lit chips (X_j^(m_s), X_(j+k)^(m_t)) | §1.5(b): 1, every X_j and products and powers of clean elements are clean; forking (§2.7) needs both clean; ι(1) is coprime to every element | true need; no own cycle (an earlier roadmap's section) | C01 |
| contract usage lists | each list against the users computed from the needs lines | e.g. HyperfiniteLengthCategoriesPartII §1.2 is used by 1.1, 1.4, 1.5, 1.6, 2.9, 3.10, 3.12, 3.13, 3.14; §1.1 by 1.4, 1.5, 3.14, 4.19; §1.4 by 3.13 | lists now equal those users | C01 |

## Checks

- Elaboration (`lake env lean` on `packages/RestrictionSpacesOfStationsPartV/Suggested.lean`, run from the content checkout): exit 0. The only output is three warnings "declaration uses `sorry`" (lines 61, 71 and 81). `Suggested.lean` is unchanged this round.
- `#check @name` on all five declarations (`weightedLength`, `weightedDebt`, `weightedLength_add`, `weightedLength_le_of_commensurable`, `weightedDebt_add`), in one scratch copy: every binder (`Fintype C`, the ring, group and module instances, the commensurability and order hypotheses, `0 ≤ w c`) is in each elaborated type. The types match README 0.22, 0.22(a), (c) and (f). Nothing changed.
- Dependency check:

      depcheck: 149 roadmaps, 769 edges, 0 problem(s)

  There is no UPWARD, CYCLE or moved line.
- Section check:

      sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPackets (#7656 at 4300cfd); PressureLawsAndTaggedPacketsPartIII (#8415 at 2c122f3); RestrictionSpacesOfStations (#9131 at 6d21986); RestrictionSpacesOfStationsPartIV (#9137 at e5203eb); RestrictionSpacesOfStationsPartIII (#9112 at cd41dea)
      sections: 0 finding(s) against f4e66f83ce6e (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

- No gate failures were listed for this round. Unchanged: `Suggested.lean`, `additions.json` (`{"additions": []}`), `design/plan.json`, `sources.toml` and `metadata.toml`. No source was fetched or added.

## For the maintainer

- No section id, heading or Lean name changed. The consumers (RestrictionSpacesOfStationsPartVI, the InterpolationAtRetainedPlaces packages) cite sections, so nothing they cite moved.
- The one new supplier edge at section level is 4.17 → RestrictionSpacesOfStationsPartIV §1.5. That roadmap was already a supplier, so no roadmap-level edge is added.
- From ~2b/C02, for the port: once RestrictionSpacesOfStationsPartII, HyperfiniteLengthCategories and HyperfiniteLengthCategoriesPartII can be read on main or in an open pull request, sign their 65 citations on the needs lines and in the Dependencies paragraphs (for example `RestrictionSpacesOfStationsPartII §1.2`). Then drop the sentence of *Citations of the family* that says they are written without the sign.
- Ownership against open pull requests: nothing new is owned this round, so no ownership question arose.

## Beyond the filed text

- 3.14, Check *Ratio modes pay no tax*: the proviso m ≥ 1, the reason for the non-inclusion, and the case m = 0. The Checks are beyond the filed text.
- 4.17: the need RestrictionSpacesOfStationsPartIV §1.5 and the locator §1.5(b) in its route. The filed needs line of §17 lists Part IV §§6–8 and 18.
- Conventions: the identification of T in (F4) and of the menu with the set primes of RestrictionSpacesOfStations §1.7(c).

## Filed text

| filed section | here | status |
| --- | --- | --- |
| Conventions (F4) | Conventions, *Scale facts* (F4); *Words with other meanings* | reworded: T is identified as the hypernatural setting of RestrictionSpacesOfStations §1.7(c); the fact is unchanged |
| Owned elsewhere: Part I §7 (stations, "menu of primes") | Conventions, *Standing hypotheses*; *Exact supplier contracts*, RestrictionSpacesOfStations §1.7 | reworded: the menu is identified with the set primes of §1.7(c) |
| §14 | 3.14 | same; only a Check (beyond the filed text) changed |
| §17 | 4.17 | same; *Needs:* adds RestrictionSpacesOfStationsPartIV §1.5, and the route cites §1.5(b) for the cleanness of the codes |
