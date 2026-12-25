# FIX-RT-PressureLawsAndTaggedPacketsPartX~1

Repair of red-team round 1 (passes a and b). Pass a raised three small corrections, two format notes and one question for the author. Pass b raised one finding (P2), two small corrections and three format notes. One finding and ten small items in all: the finding is applied, one small correction is disputed, and the rest are applied. Files changed: `packages/PressureLawsAndTaggedPacketsPartX/README.md` and `packages/PressureLawsAndTaggedPacketsPartX/Suggested.lean` (docstring only). `additions.json`, `metadata.toml`, `sources.toml` and `design/plan.json` are unchanged.

## RT-PressureLawsAndTaggedPacketsPartX~1b/F01 (P2) — applied

The witness holds. A watch watch(s, h) of the machine game reads a signal χ on Ω as tune(χ ∘ h), with h(a) in room(sym(a)). 2.7(e) controls this only when χ ∘ h is a function of sym, and the route never made it one. Instance: Ω = ℕ, one-point β, seat = id, D(n) = (n mod 3) − 1 at g = 1. A station with two points over ∗ and h = (0, 1) gives χ ∘ h = (−1, 0), not a function of the constant sym. The sizes the split clause asks for were also missing.

Old → new (route of 2.7(g)): "the two moves … are the two clauses of a live game" → four steps:
- *Restriction*: pigeonhole on the infinite rooms gives cabins c₁ with D constant, f(b), at cost 0.
- *Compact clause*: the compact move with f.
- *Split clause*: rooms divided along pr₂; u = read(j) on room₂(j, b), v = χ − u, of sizes 8g and log(e^g + e^(8g)) ≤ 32g.
- *Consoles*: unchanged.

The status stays T1, which the route now bears out (the review's first option). Mathlib `Finite.exists_infinite_fiber` and `Nat.nth` are added to the Needs line of 2.7 and under `### From Mathlib`.

Pattern: the other routes that read a signal at a watch are 2.8(a) and (b). They lift X and R along base, so the signal at watch(s, r ∘ sym) is X ∘ base ∘ r ∘ sym = X ∘ prev ∘ sym, already a function of sym. No change is needed there. PressureLawsAndTaggedPacketsPartV §3.7(e), step 1, outlines the same restriction, and the route here now agrees with it.

## RT-PressureLawsAndTaggedPacketsPartX~1a/C01 (small correction) — applied

Old → new (Conventions, "The analytic input"): after "Dirichlet's unit theorem enters only 3.10(a)." one sentence carries the filed §11 remark. The import closures of TS/Transmission.lean (125 files) and PL/Complete.lean (54) contain no zeta-zero file and not RC/Analytic/PNT.lean. SH/Gates.lean reaches that file only through SH/Flowering.lean, where GateStep is defined.

The counts are the filer's. The cache holds only TS/Transmission.lean of OAI26lib (its import lines are SeedGate and Perturbation, OAI26lib lines 7–8), so the closures were not recounted (see Doubts).

## RT-PressureLawsAndTaggedPacketsPartX~1a/C02, RT-PressureLawsAndTaggedPacketsPartX~1b/N03 (small correction) — applied

First part (pass a only). Old → new (route of 1.1(d)(ii)): the route cited PressureLawsAndTaggedPacketsPartXI §1.2(d)(ii) and then proved finite interpolation again through indicators (e_(a,b), χ_a, E_c). That second proof is dropped. The route keeps the one-sentence statement and adds "it is applied to the subalgebra of still functions of (i)". PressureLawsAndTaggedPacketsPartXI §1.2(d)(ii) states the lemma for a field, a finite set and a subalgebra, and gives a T1 route by induction.

Second part (both passes). Old → new (2.7, Check "The split bound at g = 1 and t = 0"): the Check now says its numbers are those of the Check "The fresh desk pays for the split" of PressureLawsAndTaggedPacketsPartV §3.7 (cost ≈ 0.000503). It keeps only what this section adds: the bound δ(8g + 2) + 4e^(−7g) ≈ 0.003648 proved in the route of (f), which lies between that cost and e^(−1). The sentence on the barriers alone (≈ 8.6935), which is PressureLawsAndTaggedPacketsPartV's, is dropped.

## RT-PressureLawsAndTaggedPacketsPartX~1a/C03 (small correction) — disputed

The cited clause states the sum, so the route needs no additivity of matching. PressureLawsAndTaggedPacketsPartVI §1.4(d) (head of the open pull request that adds it) has, after the two matching clauses the review quotes, the bullet *Separation of slopes*: "If Slope(l, a, x), Slope(−l, b, y) and −b < t < a, then Matches(high(l, t), x + y, x)". Its route there reads "The separation by linearity of high(l, t) and (b)". The route of 1.1(d)(iv) cites exactly "The separation of slopes (PressureLawsAndTaggedPacketsPartVI §1.4(d))" and uses that conclusion with X = tune(x) and Y = tune(y). The review's own supplier table reads only "(d) the two matching clauses" and so missed the bullet. No change.

## RT-PressureLawsAndTaggedPacketsPartX~1a/N01 (format note) — applied

Old → new (`Suggested.lean`, docstring of `digitSupply`): it now ends "As in DigitSupply, the number fields range over `K : Type`; every number field has a model there." The statement is unchanged, so no elaborated type changed.

## RT-PressureLawsAndTaggedPacketsPartX~1a/N02 (format note) — applied

Old → new (2.7): "**Statement.**" → "**Statement.** Throughout, x is a desk of P on a finite set α; in (a) and (b), f is a map from α to a set β." (e) and (f) still fix their own f with a finite or Pad range.

## RT-PressureLawsAndTaggedPacketsPartX~1b/C01 (small correction) — applied

Verified at the head of PressureLawsAndTaggedPacketsPartXII. It names this roadmap only as where the gate step is proved, and once in a comparison ("the encoding itself being the digit layouts of PressureLawsAndTaggedPacketsPartX"). It cites no section of this roadmap and takes Engines(P, C) as a hypothesis. Old → new (Downstream consumers): "is to take the gate step with its constant (4.11) … through Gates and Engines, and to compare its plans with the layouts of 3.10(f)" → "takes Engines(P, C), which asks Gates(κ, C, D) for every κ (PressureLawsAndTaggedPackets §2.10), as a hypothesis of its packet estimates; 4.11 proves it for every setup with the pressure laws". Gates stays in the entry, as the filed "Why it matters" names it.

## RT-PressureLawsAndTaggedPacketsPartX~1b/C02 (small correction) — applied

Old → new (Summary, first headline bullet): "…N the number of chips of the mode; the grid of 81 buckets is a chip system. So DigitSupply holds." → "…N the number of chips of the mode. So DigitSupply holds; the grid of 81 buckets, a chip system, makes its constants explicit." The grid is now an instance, not a headline, as the docstring of `Suggested.lean` lists it.

## RT-PressureLawsAndTaggedPacketsPartX~1b/N01 (format note) — applied

Old → new: "U-most", "U-large" and "U being proper" for the ultrafilter become "𝒰-most", "𝒰-large" and "𝒰 being proper". 1.1(b) adds "𝒰 being the ultrafilter of the germ stage (PressureLawsAndTaggedPacketsPartV §2.5(c))". Other places changed: the route of 1.1(b), the definition of port_n in 1.4 and the route of 1.4(b). A search for "U-most", "U-large" and "U being" now finds nothing. U is only a cell.

## RT-PressureLawsAndTaggedPacketsPartX~1b/N02 (format note) — applied

Old → new: 1.4's Needs line adds "PressureLawsAndTaggedPacketsPartVI §1.3 (for the third Check only)". The Layer 1 Dependencies paragraph adds "and, for its third Check only, PressureLawsAndTaggedPacketsPartVI §1.3". PressureLawsAndTaggedPacketsPartVI §1.3(d) holds "s_p(1) = 0 at every point", which is what the Check uses. Pattern: a scan of every section for supplier ids that the body names and the Needs line lacks finds only PressureLawsAndTaggedPacketsPartIV §§2.2–2.3 in the prose of 4.11. They are named there as the library's instance of Laws, not used, and the supplier contracts already say "named in 4.11's prose only".

## The question for the author (pass a, Neukirch99 (7.3))

This is not a finding. The locator (7.3) is cited, in the route of 3.10(a) and in References, for the statement that the logarithms of the units form a full lattice in the trace-zero hyperplane, which is what 3.10(a) uses. The References entry no longer calls (7.3) "Dirichlet's unit theorem". It reads "Chapter I, (7.3): the logarithms of the units form a full lattice in the trace-zero hyperplane, the lattice statement within Dirichlet's unit theorem". Neukirch99 is recorded as uncertified and was not read.

## Adversarial pass on the changed text

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 2.7(g) restriction | Ω = ℕ, β = {∗}, seat = id, g = 1, D(n) = (n mod 3) − 1 | Pad(e) = {−2, …, 2}; D takes −1, 0, 1 each infinitely often; f(∗) = −1, k(n) = 3n, seat₁(∗, n) = 3n; D = −1 on room₁(∗) | restricted cabins injective, restrict along id, D constant on rooms | added |
| 2.7(g) without restriction | same, station with Σ = {a₁, a₂} → ∗, h = (0, 1) | χ ∘ h = (−1, 0), sym constant | χ ∘ h not a function of sym: the old route's gap | witness of F01 |
| 2.7(g) compact cost | from (β, y, c) | restriction step 0, compact move e^(−g); total e^(−g) = budget of Get(g) | Get(g, …) holds | added |
| 2.7(g) split sizes, g = 1 | u values in Pad(e^8): at most ⌊e^8⌋ = 2980; v on rooms: at most e + e^8 = 2983.68 | log 2983.68 = 8.0011 ≤ 8 + log 2 = 8.6931 ≤ 32; e^(32) ≈ 7.9·10^13 | both integer of size 32 | added |
| 2.7(g) split sizes, general g ≥ 1 | log(e^g + e^(8g)) | = 8g + log(1 + e^(−7g)) ≤ 8g + log 2 ≤ 32g since 24g ≥ 24 > 0.6931; off the rooms v = χ of size g ≤ 32g | holds | added |
| 2.7(g) split at a watch | h(a) ∈ room₂(j, b) with (j, b) = sym(a) | u(h(a)) = read(j) = read(pr₁ sym a); v(h(a)) = read(f(b) − j) = read(d(sym a)) | (e) applies to pr₁ and d (finite ranges Pad(e^(8g)), Pad(e^g + e^(8g))) | added |
| 2.7 Check, split bound | g = 1, t = 0 | log 5961 = 8.692994, log 5967 = 8.694000; −8.692994 + 17.386994/2 = 0.000503; δ·10 + 4e^(−7) = 1.27·10^(−13) + 0.003648; e^(−1) = 0.367879 | 0.000503 ≤ 0.003648 ≤ 0.367879 | shortened |
| 1.1(d)(ii) route | α = {a, b}, still functions = constants | interpolation needs a separating member for f(a) ≠ f(b): none, so only constants are still; frozen = constant, as (a, b) is blind | agrees with the cited lemma | proof dropped, citation kept |
| 1.1(d)(iv) route (disputed C03) | Slope(l, a, X), Slope(−l, b, Y), −b < t < a | PressureLawsAndTaggedPacketsPartVI §1.4(d) gives Matches(high(l, t), X + Y, X) directly | route complete as written | none |
| 1.4, third Check | K = ℚ at 2 | PressureLawsAndTaggedPacketsPartVI §1.3(d): s_p(1) = 0 at every point, so 1 lies on hue(𝔇); 1 ∉ L_1 | Check as before; need now listed | needs line |
| Summary bullet | statement of 3.9(e)–(f) | charge(H, N) = 1 + (H + 1)N(H + 2) with N = 4·81 = 324 for the grid in focus modes | unchanged content | wording |
| Downstream entry | PressureLawsAndTaggedPacketsPartXII head | Engines(P, C) = for all Galois totally complex K and κ, some D ≥ 1 with Gates(κ, C, D) (PressureLawsAndTaggedPackets §2.10) | true | rewritten |
| `digitSupply` docstring | K = ℚ, ℚ(i) | both in `Type` | docstring agrees with the binder | docstring |

## Elaboration

`lake env lean packages/PressureLawsAndTaggedPacketsPartX/Suggested.lean`, run from the content checkout: exit 0. The only messages are three `declaration uses 'sorry'` warnings, at `digitizes_focus` (line 106), `digitizes_wide` (115) and `digitSupply` (126).

Mechanical binder check: a scratch copy of the file with `#check @name` for all nine declarations elaborated with exit 0. The types are unchanged from the record in `signatures.md`. `digitizes_focus` and `digitizes_wide` carry `[Fintype 𝒞]`, `IsChipSystem bucket`, `[Field K]`, `[NumberField K]` and `0 < H`. `digitSupply` quantifies over `K : Type` with `[Field K] [NumberField K]`. No declaration lost a binder, since the file has no section variables.

## Dependency check

    depcheck: 125 roadmaps, 572 edges, 0 problem(s)

No UPWARD or CYCLE line.

## Section check

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPackets (#7656 at 4300cfd); PressureLawsAndTaggedPacketsPartV (#8425 at aa68aba); PressureLawsAndTaggedPacketsPartVI (#8419 at 513bead); PressureLawsAndTaggedPacketsPartXI (#8338 at 820666f); PressureLawsAndTaggedPacketsPartIII (#8415 at bc161b8); PressureLawsAndTaggedPacketsPartVII (#8434 at 5d7b690); PressureLawsAndTaggedPacketsPartIX (#8339 at 43f7e75); PressureLawsAndTaggedPacketsPartIV (#8422 at 80c867c)
    sections: 0 finding(s) against 04c2a5ba2b7d (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

## Supplier citations of the changed sections

Each section was opened at the head of the open pull request that adds the cited roadmap.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | PressureLawsAndTaggedPackets §§1.1, 1.3, 1.4 and 1.5 | yes | yes | cells, signal models, two-sided ghost sequences and signal, worlds with Carries |
| 1.1 | PressureLawsAndTaggedPacketsPartV §§2.3, 2.5 and 3.6 | yes | yes | (f)(ii) equal cuts; 2.5(a) defines 𝒰 and (c) gives ports of preserved subgroups; 3.6(a) radios, still and frozen maps |
| 1.1 | PressureLawsAndTaggedPacketsPartVI §§1.3, 1.4 and 1.5 | yes | yes | 1.3(d) slabs, 0 and 1 on every port; 1.4(d) separation of slopes (sum form); 1.5(e) products on a hue |
| 1.1 | PressureLawsAndTaggedPacketsPartXI §1.2 | yes | yes | (d)(ii) finite interpolation over a field (T1); (d)(iii) separation of values (T2) |
| 1.4 | PressureLawsAndTaggedPackets §1.5 | yes | yes | Quiet |
| 1.4 | PressureLawsAndTaggedPacketsPartIII §4.10 | yes | yes | layer structures at 2 and at every prime: strictness, silence, padding, decoding |
| 1.4 | PressureLawsAndTaggedPacketsPartV §§2.5 and 3.6 | yes | yes | germ stage, radios, ι injective |
| 1.4 | PressureLawsAndTaggedPacketsPartVII §§2.5 and 3.9 | yes | yes | 2.5(a) layers; 3.9(a) Decode(B, h, ϖ) in membership form |
| 1.4 | PressureLawsAndTaggedPacketsPartVI §1.3 | yes | yes | (d) s_p(1) = 0 at every point, for the third Check only |
| 2.7 | PressureLawsAndTaggedPackets §§1.5, 1.7, 1.9, 2.2, 2.3, 2.4 and 2.9 | yes | yes | Carries reflexive and transitive; Dom; Vanish; Probing with its quiet law; Grading with merge; Angular; Upgrade |
| 2.7 | PressureLawsAndTaggedPacketsPartV §§2.3, 2.4, 3.6 and 3.7 | yes | yes | 2.4(a) integer signals, Win, Get; 2.4(b) live games; 3.6(b) stations and watches; 3.7(b) compact and split moves, (c) cabins and the machine game, (d) consoles |
| 2.7 | PressureLawsAndTaggedPacketsPartVI §1.3 | yes | yes | (e) under the ceiling (tilt_l(t), 0) at rate r gives Mark(l, t·r) |

## Filed text

| Filed section | Where | Row |
| --- | --- | --- |
| §1 | 1.1 | reworded: 𝒰 for the ultrafilter; the route of (d)(ii) cites finite interpolation without reproving it. The statements are unchanged. |
| §4 | 1.4 | reworded: 𝒰 for the ultrafilter; the Needs line lists PressureLawsAndTaggedPacketsPartVI §1.3 for the third Check. The statements are unchanged. |
| §7 | 2.7(a)–(c) | reworded: one clause at the head names x, α and f. (a)–(c) are unchanged. The repair of the route of (g) and the Check concern clauses beyond the filed (a)–(c). |
| §11 | Conventions, "The analytic input" | the filed remark on the import closures, earlier not carried, is now carried in the README's own words. 4.11 itself is unchanged. |

No row reads `corrected:`: no filed statement was found false.

## Beyond the filed text

- In 2.7(g), the restriction of the cabins along the identity and their division along pr₂, with the sizes 8g and log(e^g + e^(8g)) ≤ 32g. They make the route of the liveness claim complete. The liveness claim is this roadmap's, beyond the filed §7.
- Mathlib `Finite.exists_infinite_fiber` (Mathlib/Data/Fintype/Pigeonhole.lean) and `Nat.nth` with `Nat.nth_injective` (Mathlib/Data/Nat/Nth.lean), checked at the pin, on 2.7's Needs line and under `### From Mathlib`.
- A check-only need of 1.4 on PressureLawsAndTaggedPacketsPartVI §1.3.

## Doubts about the filed text

- The counts in the filed §11 remark (125 and 54 files in two import closures, and the single path from SH/Gates.lean to RC/Analytic/PNT.lean through SH/Flowering.lean) are carried as filed and were not recounted. The sources cache holds only TS/Transmission.lean of OAI26lib. Pass a checked the three import lines of SH/Gates.lean.

## For the maintainer

- No name other roadmaps cite changed. No section id was added, removed or renumbered, and no Lean statement changed.
- PressureLawsAndTaggedPacketsPartV §3.7(e), step 1, outlines the liveness of the machine game, and its Scope leaves the proof to this roadmap. The route of 2.7(g) now gives that proof in full, in agreement with the outline.
- Ownership against open work was checked against the 127 sibling checkouts listed for this job, for the objects touched here (machine game, cabins, live games, finite interpolation). The owners are PressureLawsAndTaggedPacketsPartV and PressureLawsAndTaggedPacketsPartXI, both cited. No second owner was found.
