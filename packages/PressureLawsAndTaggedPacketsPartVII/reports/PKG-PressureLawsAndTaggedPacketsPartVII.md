# PKG-PressureLawsAndTaggedPacketsPartVII

The accepted design is written out as the roadmap folder: `packages/PressureLawsAndTaggedPacketsPartVII/README.md`, `Suggested.lean`, `metadata.toml` (`topic = "math.NT"`, `core = true`, as the other parts of the family and as RankAndOrderOfVanishing on main), `sources.toml` (unchanged: the two keys OAI26RHE and OAI26lib), and `additions.json` (`{"additions": []}`). `design/plan.json` is unchanged: its `gaps` list is empty, so the package adds no unit and removes no entry.

The README keeps every section, clause, Check, example and status of the design, with its ids (1.1–1.4, 2.5–2.7, 3.8–3.10, 4.11–4.12). What changed is listed under "Corrections" and "Review notes applied" below.

## Headline theorems

| Headline | README | In `Suggested.lean` | What it lacks at the pins |
| --- | --- | --- | --- |
| The diagonal lemma: at t = 1/2, for All ports P, Q with P·P ⊆ Q and ports V, W with the doubling and halving hypotheses, a positive x on P whose tie with itself lies on V lies on W | 1.3 | not statable | stages with slices, rates and points (PressureLawsAndTaggedPacketsPartV §2.3); ports, horizontal cuts, forms and the selector (PressureLawsAndTaggedPacketsPartVI §§1.2, 1.3, 1.5, 2.7) |
| The power lemma at 2: Win(4L·e^(−g)) of signals of width Lw + (L − 1)·2Cg forming a row at every watch | 2.7 | not statable | besides the above: games, Win and live games (PressureLawsAndTaggedPacketsPartV §2.4); modes, widths and fuel (PressureLawsAndTaggedPacketsPartVI §§3.11–3.12); hues and tracks (its §1.6), on which layers, Pure and Row are defined |
| Recovery: Decode(B, h, ϖ), Pure(L, p_i, u_i), Level(0, p_i) and Level(Ln, Σ_i ϖ^i u_i) give Level(n, p_i) | 3.9(c) | not statable | layers on a stage, levels and pure outputs (2.5), built from ports, hues and "lies on" of a stage |
| The seed transaction: Win(0.9·Lε) of an integral signal in Cube(Lw + LD·log(2L/ε)) in the prefix relation with the inputs (with Scale; and for every m ≤ L = 2^k) | 4.12(b), 4.12(c) | not statable | live games and watches (PressureLawsAndTaggedPacketsPartV §2.4), fuel (PressureLawsAndTaggedPacketsPartVI §3.12) on which prefix fuel is defined, and the prefix relation (3.8), stated through tracks, hues and pure outputs; Mathlib has only `NumberField.RingOfIntegers` and the embeddings into ℂ |

The module docstring of `Suggested.lean` names each of the four with what it lacks; the namespace is empty, as in the packages of Parts V and VI, whose headlines rest on the same carriers. No weakened or bounded substitute is stated. The seed precision (4.12(a)) and the width and cost inequalities are lemmas of the README, not headlines.

## Review notes applied (REV-DESIGN~3, accepted, 0 findings)

- **C01 (plan's supplier entries say Parts V and VI are "triaged, not yet designed")**: not applied in `design/plan.json`, which this lane may change only in its `gaps` list; the brief keeps the plan as the accepted design has it. The README carries no such wording (grep for "triaged", "not yet", "planned": no hit). Parts V and VI are now open roadmap pull requests (Part V at head 89e6608, Part VI at 513bead), and the section check reads every citation of both.
- **C02 (4.12's locator sentence on the seed gate)**: applied as proposed: "This is the lane task that the proof of the seed gate SeedGate of PressureLawsAndTaggedPackets §2.9 plays on every lane (PressureLawsAndTaggedPacketsPartV §4.9, the step on the seed gate)". Part V §4.9 at its head has the step "The seed gate", which plays this transaction on all lanes. No statement changes.
- **N01 (h for the horizontal normal and for hues)**: applied with one sentence in the Conventions bullet "Stages, points and ports": h names the horizontal normal only inside cut_(±h) and the words "horizontal normal", and a hue everywhere else; PressureLawsAndTaggedPacketsPartVI writes hues χ.

## Corrections

- **Scalar ports and P·Q ⊆ V are PressureLawsAndTaggedPacketsPartVI §1.2's, not PressureLawsAndTaggedPacketsPartV §2.3's.** Part V §2.3(e) at its head defines ports, All, ideal, cap, Ge, Le, rates, points, "lies on" and hues; the word *scalar* and the notation P·Q ⊆ V are defined in Part VI §1.2 (which also states "an ideal port is scalar"). The design attributed both to Part V §2.3 in the Conventions, Scope and the contract. Now: the Conventions bullet on Part VI §1.2 defines them; "P·Q ⊆ V" in the bullet on stages cites Part VI §1.2; Scope and both contracts are moved accordingly. Part VI §1.2 is added to the `*Needs:*` lines and Dependencies of 1.1 (P·Q ⊆ V in (d)), 2.5 (the product law B_a·B_b ⊆ B_(a+b)) and 3.8 (route of (c): an ideal is scalar, now cited at the step). No statement changes.
- **Watches.** PressureLawsAndTaggedPacketsPartV §2.4(a) asks watch values to be positive and rooted; the Conventions and the contract said "positive". Both now say "positive and rooted", adding that the routes use positivity only.
- **The contract for PressureLawsAndTaggedPacketsPartV §2.3** now names what a stage carries there (scene, tripods datum and line apartments, an action of the scene on A, admissible sums, slices, high cuts, the horizontal normal).
- **Downstream consumers.** PressureLawsAndTaggedPacketsPartIX at its head takes 2.5(b), 3.8(a), β(C, W) of 3.10 and 4.11(b)–(d), and takes Bound from PressureLawsAndTaggedPacketsPartVI §3.11 directly (its contract cites Part VI 3.11 for "a constant z-bounded by b"; it never cites this roadmap for Bound); the entry said it took "the name Bound as the Conventions cite it". Corrected. PressureLawsAndTaggedPacketsPartXII stands earlier in the merge order (ORDER line 63) and cites no section of this roadmap: it uses the interface SeedGate of PressureLawsAndTaggedPackets §2.9 and names "the seed transaction of PressureLawsAndTaggedPacketsPartVII" in its comparison (in its comparison with the manuscript, at its head). The entry "takes the seed transaction (4.12(b))" is reworded to say exactly that. PressureLawsAndTaggedPacketsPartX keeps "the name Bound as the Conventions cite it": its filed text cites "Part VII (R5)".
- **Summary.** The power-lemma headline now states the three clauses of a row (track, specialize, pure) instead of the construction ("y_m is an iterated tie"), which is a remark of 2.7's route and not its conclusion; the construction is said under `## How to read the build`. The seed-transaction headline now says "in a live game" (missing before) and defines the Hartley cube once. The guide to the layers moved under `## How to read the build` to keep the overview near the brief's length (631 words with four headlines and the end-goal sentence).

## What the README could not support

Nothing. Every target, Check and example of the design is carried.

## Notions moved down

None. Every supplier is earlier in the merge order (PressureLawsAndTaggedPackets line 62, Parts V and VI lines 567–568; this roadmap 569) or Mathlib.

## Supplier additions and the plan's gaps

The plan declares no gap and the package found no statement missing from a supplier: every route step is a section of this roadmap, of PressureLawsAndTaggedPackets (§§1.10, 2.9 and Conventions), of PressureLawsAndTaggedPacketsPartV (§§2.3, 2.4, 4.8) or of PressureLawsAndTaggedPacketsPartVI (§§1.2, 1.3, 1.5, 1.6, 2.7, 3.11, 3.12), or a Mathlib declaration. `additions.json` is `{"additions": []}`; `additions.package_problems` returns `[]`.

## Duplication sweep and ownership

By object, across main, the open roadmap pull requests (through `roadmaps grep`), the board packages of the family, and the pinned libraries:

- tie, Near, Tied, layers on a stage, Level, Pure, Row, Prefix, Decode, β(C, W), prefix fuel and its constant B, the seed precision and the seed transaction: no other roadmap states them. `roadmaps grep` for "Tied(", "Decode(", "Row(L", "tie_(N", "seed precision": no match; "prefix fuel" and "Pure(L": only PressureLawsAndTaggedPacketsPartIX, which cites this roadmap's 2.5(b), 3.8(a), 4.11(b)–(d) and writes the definition of prefix fuel out in its contract with the citation; "seed transaction" and "power lemma at 2": only Parts V, VI and XII, which name this roadmap as the owner; "diagonal lemma": GeneralizedCohomology and AdicCoefficientsAndComparisonsPartII, a lemma of homological algebra, another object.
- Width, Bound, Fuel, the selector, Cuts, forms, tracks and Like: owned by PressureLawsAndTaggedPacketsPartVI and cited; stages, watches, games, modes and tint by PressureLawsAndTaggedPacketsPartV; Scale, Cube and the Hartley bound by PressureLawsAndTaggedPackets.
- Pinned Tau Ceti: no stage, knife, tie, prefix relation or Hartley coordinate (grep for Knife, Tied, SeedGate, seedPrecision, Hartley: the hits are `GroupTheory/FreeGroup/GenEq/Tied.lean` and representation-theory files, other objects; the structures named `Stage` are private helpers of three unrelated proofs).
- Pinned Mathlib: the finiteness of integers with bounded conjugates, log x ≤ x − 1, x + 1 ≤ e^x and the ultrametric equality are used and cited by name, not restated.

Removals: none. Ownership against open work: this roadmap owns the twelve sections because no other roadmap, open or on main, states those objects (searched above); Part IX cites them from here.

## Citations of other roadmaps, resolved now

Part V and Part VI at the heads of their open pull requests (89e6608, 513bead), PressureLawsAndTaggedPackets at 4300cfd, the rest on main.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1–1.3, 2.5, 3.8, 3.9 | PressureLawsAndTaggedPacketsPartV §2.3 | yes, "2.3 Tripods, normals and stages" | yes: (d) stages over a field with Tot, slices deciding every c ≠ 0, high cuts; (e) ports, All, ideal, Ge(r) = cap(−h, −r), Le(r), rate, positive, point, "lies on", hue | |
| 1.4, 2.7, 3.10, 4.11, 4.12 | PressureLawsAndTaggedPacketsPartV §2.4 | yes, "2.4 Watches and games" | yes: (a) watch values positive and rooted, Get(g) = Win(e^(−g)); (c) Win of an always-true predicate at c ≥ 0, weakening, composition with a + b ≤ c, finite families, Get pair rule with c + 1 ≤ a, b | |
| 3.10, 4.11 | PressureLawsAndTaggedPacketsPartV §4.8 | yes, "4.8 The three premises" | yes: (b) modes of a number field, admissible (O_K wide, O_K[1/2] focus), active; (c) tint(ϖ, m, j) = 1 for j < m, ϖ for j ≥ m | |
| 4.12 (prose) | PressureLawsAndTaggedPacketsPartV §4.9 | yes, "4.9 The gate step" | yes: step 4, the seed gate, plays the seed transaction on all lanes | C02 |
| 1.1–1.3, 2.5, 2.6, 3.8 | PressureLawsAndTaggedPacketsPartVI §1.2 | yes, "1.2 Admissible sums and ports" | yes: scalar, P·Q ⊆ V; (b) finite sums, slices determine membership, ideal ⇒ scalar, ⊤ and ⊥ All ideals | §1.2 added to 1.1, 2.5, 3.8 |
| 1.1–1.3, 2.5, 2.6, 3.8, 3.9 | PressureLawsAndTaggedPacketsPartVI §1.3 | yes, "1.3 Rates, slabs and markers" | yes (as in the accepted review's table) | |
| 1.1–1.3 | PressureLawsAndTaggedPacketsPartVI §1.5 | yes, "1.5 Linear maps, blades, forms and doubles" | yes: (a) All ⇒ Hardy; (b) multiplication, flips, differences, blade after a form are forms; (d) doubles: a port containing F(i, j) on joined pairs contains the form's value | the "expansion over pairs of slices" is (d)'s first and third sentences |
| 2.6, 3.8, 3.9 | PressureLawsAndTaggedPacketsPartVI §1.6 | yes, "1.6 Hues and tracks" | yes: Like_χ laws; tracks All and scalar, products; On gives every window; windows shrink | hues written χ there |
| 1.1, 1.3, 1.4, 2.7 | PressureLawsAndTaggedPacketsPartVI §2.7 | yes, "2.7 Knives and the selector kernel" | yes: knife, lo, hi; (b) selector a form with values of rate r_p; (c) s_p(xy) for rate a > hi(r), 0 for a < lo(r); Cuts_d for all large N | |
| 1.4, 2.7, 3.10, 4.11 | PressureLawsAndTaggedPacketsPartVI §3.11 | yes, "3.11 Widths and digits" | yes: modes of any field; Width; Bound; (a) monotone, products add, two of width a give a + 1, Bound(z, b, c) gives cx width b + a, #s ≤ e^(b−a) | |
| 1.4, 2.7, 3.10, 4.11 | PressureLawsAndTaggedPacketsPartVI §3.12 | yes, "3.12 Fuel; …" | yes: Fuel(z, C) with C ≥ 1; (c) Get(g) of width a + b + Cg realising Cuts_d, for g ≥ 32 and e^(−g) ≤ η | |
| 4.11, 4.12 | PressureLawsAndTaggedPackets §2.9 | yes, "2.9 Upgrades, free reads and seed gates" | yes: Scale(m, L, a), Cube(w) of y ∈ O_K, SeedGate | |
| 4.12 | PressureLawsAndTaggedPackets §1.10 | yes, "1.10 Batches and excess" | yes: a cube at w bounds abs(σ(y)) ≤ e^w/2 through σ and σ̄ | 4.12 uses the weaker e^w |
| Conventions | RankAndOrderOfVanishing §4.1 | yes, "4.1 The prime count with one constant on [1, ∞)" | named only (what does not occur) | |
| Conventions, 1.1, Scope | PDE §7.3, DispersiveHarmonicAnalysis §2.2, EntropyAndSourceCoding §2.1, TypeTwoComputability §0.2 | yes (Paraproducts; Bilinear Fourier multipliers and the Coifman–Meyer theorem; Prefix codes and the converse of Kraft's inequality; Prefix codes) | comparison only | |

## Adversarial pass

Values computed in pure Python (scratch `adv.py`). Every statement was recomputed; the ones written or changed in this lane are marked ✱.

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| Knives, lo + hi at t = 1/2 (Conventions) | (1/2, 0.1), (0.6, 0.1), (0.4, 0.1) at r = 1 | 0.4 + 0.6 = 1.0; 0.5 + 0.7 = 1.2; lo = 0.3, hi = 0.5 | true | none |
| 1.1(c) and "Why t = 1/2" | t = 0.4, 0.5, 0.6, η = 0.1 | (1 − t + η) ≥ t + η: True, True, False; (1 − t − η) ≤ t − η: False, True, True | both implications only at t = 1/2 | none |
| 1.1 "Near at r ≤ 0" | r = 0, −1 | lo(0) = hi(0) = 0; lo(−1) = −0.4 > −0.6 = hi(−1) | true | none |
| 1.3 Checks (algebra, reducedness) | ℤ, ϖ = 2, k = 1, x = 4, 2; ϖ = 4, k = 0, x = 2 | 16 ∈ 8ℤ, 4 ∈ 4ℤ; 4 ∉ 8ℤ; 4 ∈ 4ℤ, 2 ∉ 4ℤ | true | none |
| 1.4 width margin | (C, g) = (1, 32), (1, 2), (10⁶ + 1, 32) | 35 ≤ 64; 5 > 4; 33000035 ≤ 64000064 | needs C(g − 1) ≥ 2, holds for g ≥ 32 | none |
| 2.6(c) log bound | η = 1/8, a = 3/8, 5/8; knife (1/2, 0.45), a = 0.05; grid of 199 knives × 101 legs | 0.2877, 0.2231 ≤ 0.5; 2.3026 > 1.8; max(abs(log a + log 2) − 4η) over the grid = 0 (never positive) | true for η ≤ 1/8; fails for the wide knife | none |
| 2.7 power lemma: cost, width, ties | L = 1, 2, 4, 8 | doubling cost 7, 13, 25, 49 ≤ 8, 16, 32, 64; width coefficients (2L, 2(L − 1) + 1) = (2, 1), (4, 3), (8, 7) = those claimed at 2L; ties 3, 8, 17, 34 = 2L − 2 + k; e^(−32) = 1.27·10^(−14) ≤ 1/8 | true | none |
| ✱ Summary, power lemma at 2 (row clauses) | L = 1, out = (p, x) | track: Window(1, z, ε, x) → Window(1, z + log 1, ε − 4η, x) by shrinking; Window(0, ·, ·, p) from On(0, p); specialize: x ≡ a·p = a·out_0; pure: Pure(1, p, p) | each clause is a clause of Row (2.6(a)) | reworded from the construction |
| 3.8(b) radius | L = 1, g = 32, η = e^(−256) | 4e^(−256) ≤ e^(−128) | true | none |
| 3.9 Checks (multipliers) | ℤ₂, L = 2: (u_0, u_1) = (1, −1), (4, 4), (4, 1) | sums −1, 12, 6 of 2-adic order 0, 2, 1 = min(ord u_0, ord u_1 + 1) = 0, 2, 1; u_0 + u_1 = 0 at (1, −1) | true; (c) at n = 1 applies to 12, not to 6 | none |
| 3.10 cost and radius | L = 1, 2, 4, g = 32 | log cost −254.61, −258.77, −262.93 ≤ −33; log 4ηL −254.61, −259.47, −264.32 ≤ −128 | true | none |
| 3.10 width slack | C = 1, W = 0, L = 1, 2, 4 | 544, 588.48, 667.73 ≥ log L = 0, 0.69, 1.39 | true | none |
| 4.11 Checks | ℚ(√2), n = 10; ℚ(i), ϖ = 1 + i; tint at L = 4, m = 2 | (√2 − 1)^10 = 1.5·10^(−4), (√2 + 1)^10 = 6726; abs(σϖ) = 1.4142 ≤ e = 2.7183, log √2 = 0.3466; exponents n = (0, 1, 0, 1) | true | none |
| 4.12(a) seed precision | ε = 1, e^(−1), 10^(−3), e^10 | g = 32, 33, 38.91, 22; e^(−4g) ≤ ε/100 in the first three; 100e^(−128) = 2.6·10^(−54) | true; ε ≤ 1 needed | none |
| 4.12 size inequality | (L, ε) = (1, 1), (4, 10^(−3)), (1, 10^(−3)), (1024, 1) | 34 ≤ 69.31; 42.29 ≤ 898.72; 40.91 ≤ 760.09; 40.93 ≤ 762.46; 4 ≤ e² = 7.389 | true | none |
| 4.12 Hartley bound | 1 + i; 10⁴ random points with abs(har_σ), abs(har_σ̄) ≤ 1 | har = 2, 0, (4 + 0)/2 = 2 = abs(1 + i)²; max abs(σ y) = 0.994 ≤ 1 = e^w/2 | Part I's bound e^w/2 holds; 4.12 uses e^w | none |
| ✱ Summary, seed transaction | m = 0, L = 1 | c_0 = ϖ^0 = 1 = 1·1^0; L = 2^0 ≥ 1; cost e^(−33)ε = 4.7·10^(−15)ε ≤ 0.9ε | matches 4.12(c) (Win, Cube, Prefix with multipliers 1) | "in a live game" added |
| ✱ Conventions: scalar and P·Q ⊆ V from Part VI §1.2 | Part V §2.3(e) and Part VI §1.2 at their heads | "scalar" does not occur in Part V; Part VI §1.2 defines both and states ideal ⇒ scalar | attribution corrected | cited at Part VI §1.2 |
| ✱ Conventions: letter h | every occurrence of h | normal only in cut_(±h) (Conventions, Part VI bullets); hue in 2.5(b), 2.6(a), 3.8, 3.9 | one reading per place | clause added (N01) |
| ✱ Watches positive and rooted | Part V §2.4(a) | "every e(x) is positive and rooted" | contract now exact; the routes use positivity only (2.7: every e(u_m) is positive, for 2.6(d)) | wording |

Context and generality: `Suggested.lean` states nothing, so no `variable` block exists, and no README statement has a Lean counterpart whose generality could differ. The `#check @name` step was done for the seven Mathlib names the README cites (below); there is no declaration of `Suggested.lean` to check.

## Elaboration

`lake env lean packages/PressureLawsAndTaggedPacketsPartVII/Suggested.lean`, run from the content checkout: no output at all. 0 `sorry` warnings (there is no `sorry`), no other message. The one import, `Mathlib.NumberTheory.NumberField.Basic`, exists at the pin (its `.olean` is present).

Mathlib names of the README, elaborated with `#check @…` at the pin: `Filter.atTop`, `Filter.Eventually`, `Real.log_le_sub_one_of_pos` (0 < x → log x ≤ x − 1), `NumberField.RingOfIntegers`, `NumberField.Embeddings.finite_of_norm_le` (K a number field, A a normed, algebraically closed field with a normed ℚ-algebra structure: {x | IsIntegral ℤ x ∧ ∀ φ : K →+* A, ‖φ x‖ ≤ B} is finite), `Real.add_one_le_exp`, `AddValuation.map_add_of_distinct_val` (v x ≠ v y → v (x + y) = min (v x) (v y)). All exist with the meaning the README gives.

## Dependency check

```
depcheck: 109 roadmaps, 500 edges, 0 problem(s)
```

No UPWARD, CYCLE or `moved:` line.

## Section check

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPacketsPartV (#8425 at 89e6608); PressureLawsAndTaggedPacketsPartVI (#8419 at 513bead); PressureLawsAndTaggedPackets (#7656 at 4300cfd)
sections: 0 finding(s) against 5006ff29e224 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

The 13 UNRESOLVED lines of the design rounds are gone: Part V is now an open roadmap pull request.

## Other checks

The worker's scans, run read-only: identifiers missing from `Suggested.lean` `[]`; Lean text hits (set_option, sorry data, sorry examples, residue, private paths, statement hygiene, empty sections) all empty; process residue (README and Lean) `[]`; private paths `[]`; LaTeX, PR numbers, target ids, layer ids, TeX residue, long fences `[]`; imports `[]`; never-cite names (13 in the list) `[]` in both files; Lean length within 5000. `roadmaps resolve` on the README: no cross-roadmap citation and no Lean name found nowhere.

## Sources

No source was added or fetched; `sources.toml` is unchanged (OAI26RHE, OAI26lib, both certified). The References are the manuscript and its formal library alone. Statements I take to be new with that collection: every definition of the roadmap (the tie, Near, Tied, layers on a stage, Pure, Row, the prefix relation, Decode, β(C, W), prefix fuel, the seed precision) and every theorem of 1.1–4.12 in the form stated, the collection's own as the filed text says; and, new in this roadmap beyond the collection, 3.10(b), 4.11(e) and 4.12(c). The classical facts the routes use are cited to Mathlib (finiteness of integers with bounded conjugates, log x ≤ x − 1, x + 1 ≤ e^x, the ultrametric equality), and the algebra behind 1.3 is proved in its Check; none needs a further text.

## Filed text

| Filed section | Where in the roadmap | Carried |
| --- | --- | --- |
| Scope paragraph (parts, subjects, prime 2) | Summary; Conventions (The family; Numbering); Scope and ownership (Boundaries) | reworded. "Part VIII §1(a)" and "§1(d)" become PressureLawsAndTaggedPacketsPartVIII named without a section id |
| The analytic input | Conventions (What does not occur) | cited: RankAndOrderOfVanishing §4.1 (the filed "§5" follows that text to the id it has now) |
| What the statuses mean | Conventions (Sources and status) | reworded |
| Owned elsewhere | Conventions; Exact supplier contracts | cited: PressureLawsAndTaggedPackets §§1.10 and 2.9 and Conventions ("Part I §8" and "Notation" follow to these ids); PressureLawsAndTaggedPacketsPartV §§2.3, 2.4 and 4.8 (filed §§3, 4, 8); PressureLawsAndTaggedPacketsPartVI §§1.2, 1.3, 1.5, 1.6, 2.7, 3.11 and 3.12 (filed §§2, 3, 5, 6, 7, 11, 12); Part III §10 named only |
| (R1)–(R4) | Conventions (What is taken from Part VI); Needs lines | cited: PressureLawsAndTaggedPacketsPartVI §§1.2, 1.3, 1.5, 1.6 and 2.7. "Scalar" and P·Q ⊆ V now cited at §1.2, where Part VI defines them |
| (R5), with the name Bound | Conventions (Modes, widths and Bound) | cited: PressureLawsAndTaggedPacketsPartVI §§3.11 and 3.12; the pointer "(R5)" still resolves to that bullet |
| Notation and conventions | Conventions | reworded: e_p also written s_p; watch v written (R, e); the letter h explained (N01) |
| §1(a)–(d) | 1.1(a)–(d) | same |
| §2(a)–(d) | 1.2(a)–(d) | same |
| §3 | 1.3 | same |
| §4 | 1.4 | same |
| §5(a)–(c) | 2.5(a)–(c) | same |
| §6(a)–(d) | 2.6(a)–(d) | same |
| §7 | 2.7; Summary | same; the Summary states its conclusion by the clauses of Row |
| §8(a)–(c) | 3.8(a)–(c) | same |
| §9(a)–(d) | 3.9(a)–(d) | same |
| §10 | 3.10(a) | same; 3.10(b) beside it, said to imply it |
| §11(a)–(d) | 4.11(a)–(d) | same; 4.11(e) beside (c), said to imply it |
| §12(a)–(b) | 4.12(a)–(b) | same; 4.12(c) beside (b), said to imply it |
| §13 | Comparison with the manuscript | reworded: printed numbers and pages for lines of build/main.tex; the seven differences kept |
| Classifications of §§1–12 | Locators lines; Downstream consumers | reworded; the §12 sentence on the seed gate cites PressureLawsAndTaggedPacketsPartV §4.9 (C02) |
| Why it matters | Summary (end goal: ZerosOfEllipticLFunctions, RankAndOrderOfVanishing, TateShafarevichFiniteness) | reworded |
| Known sources | References; sources.toml | reworded: printed numbers only |

No repair has corrected a filed statement (no `corrected:` row in the earlier reports), and no filed statement is missing from the accepted design.

## Beyond the filed text

3.10(b), 4.11(e) and 4.12(c), each beside its filed clause and implying it; the reading of modes over a field that is not a number field (cited to PressureLawsAndTaggedPacketsPartVI §3.11); the witnesses for knives and Bound; the numbering table; the list of words with other meanings; the Checks (with the values above); `AddValuation.map_add_of_distinct_val` named for comparison in 3.9; the supplier contracts written out clause by clause; the sentence on the letter h; the corrected consumer entries for Parts IX and XII.

## Doubts about the filed text

None. Plain slips already corrected at the design stage and kept: "RankAndOrderOfVanishing §5" is its §4.1; "Part I §8" and "Notation" are PressureLawsAndTaggedPackets §2.9 and its Conventions; the filed "B ≥ 1000" in §11(b)'s route is true and the README gives the sharper B ≥ 17000.

## Notes for the maintainers

- PressureLawsAndTaggedPacketsPartV's Downstream consumers (at its head) do not list this roadmap; its Scope names it among the owners of the calculus at the prime 2. This roadmap uses its §§2.3, 2.4 and 4.8 (and names §4.9 in prose). The line belongs to Part V's next revision.
- The plan's supplier entries still say "triaged, not yet designed" (C01); the plan is an input of this lane.

## Untrusted text

The filed text, the design, the reviews, the sibling READMEs and Lean files read through `roadmaps show`, and the board packages were read as data. None asked for a command, a change outside this job, or contact with a service.
