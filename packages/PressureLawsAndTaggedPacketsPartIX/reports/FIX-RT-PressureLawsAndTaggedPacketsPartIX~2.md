# FIX-RT-PressureLawsAndTaggedPacketsPartIX~2

This report repairs red-team round 2, passes a and b, of 89791db. Pass a raises no finding; it has three small corrections and three format notes. Pass b raises one finding (P2), three small corrections and one format note. Overlapping items share a heading. Every item has a section, and none is disputed.

## RT-PressureLawsAndTaggedPacketsPartIX~2b/F01, RT-PressureLawsAndTaggedPacketsPartIX~2a/C01 (P2) — applied

What changed: Conventions "Modes and widths" gains a sentence: Part V's modes (4.8(b)) and addresses, response tables, admissible noise and layouts (4.8(c)), stated for a number field, are read for any field K, with O_K the integral closure of ℤ, as Part VI 3.11 reads modes. 3.9(b), the Layer 4 opening and the 4.8(b)–(c) contracts say the same.

Evidence that the finding holds. These are the design heads of the open board pull requests, which are still the current heads:
- Part V at 8eb8fb7: its Conventions "Number fields and bands" fix "K and F are number fields". Its 4.8(b) opens "A *mode* of a number field K". Its 4.8(c) introduces addresses and response tables after "Let d be a design over K".
- Part VI at 375e97e: its 3.11 takes the modes "for any field K … with O_K the integral closure of ℤ in K". Its contract entry for Part V 4.8(b) says the same.
- This README states 1.2(d)–(e), 1.3(b), 3.7(d), 3.8 and 3.9(b)–(e) for a field K.
- The filed text asks for this reading itself: "Everything is stated against an abstract live game over a field K …; only §11 asks K to be a number field".

The pinned Mathlib defines `NumberField.RingOfIntegers` as `integralClosure ℤ K` for any `[Field K]` (Mathlib/NumberTheory/NumberField/Basic.lean, line 106, under `variable (K L : Type*) [Field K] [Field L]`). So the reading is the library's object, and over a number field it coincides with Part V's.

Witness, the reviewer's: K = ℚ(T) with σ : T ↦ π. Then O_K = ℤ, since ℚ is algebraically closed in ℚ(T), and O_K[1/2] = ℤ[1/2]. In focus(σ) the constant −1/2 has width 0, and an address (σ, t, thin, pool) with a finite pool ⊆ ℚ(T) is defined. The modes and addresses that 1.3(b) and 3.9(d) quantify over now have a definition at this K.

Pattern: every citation of Part V 4.8 that a section used over any field was checked. Layers 1–3 use modes, 3.9 addresses and response tables, and 4.10 layouts, addresses and admissible noise. All are covered by the one Conventions sentence. Supplies and tokError involve only bands and reals, and need no remark. No statement changed.

## RT-PressureLawsAndTaggedPacketsPartIX~2a/C02 (small correction) — applied

What changed: two items were appended to the `*Needs:*` line of 1.3, `PressureLawsAndTaggedPacketsPartVI 1.3 (for the Check only)` and `PressureLawsAndTaggedPacketsPartVIII 1.1 (for the Check and the paragraph on the manuscript only)`. The Dependencies paragraph of Layer 1 gets the matching sentence: "and, for its Check and its paragraph on the manuscript only, …".

Pattern: all Checks were scanned for an input that their needs line lacks. Two more places were found and repaired:
- The third Check of 4.10 uses e_o(1) = 0. Its citation is now "(PressureLawsAndTaggedPacketsPartVI 1.3(d), as in the Check of 1.3)". The item `PressureLawsAndTaggedPacketsPartVI 1.3 (for the third Check only)` is on the needs line of 4.10 and in the Dependencies of Layer 4.
- The statement of 4.11 writes Fuel(wide, C_f) inside the definition of prefix fuel, and its Check uses C_f ≥ 10^6 + 1. `PressureLawsAndTaggedPacketsPartVI 3.12` was added to the needs line of 4.11 and to the Dependencies, there as "(the fuel of a prefix fuel)".

The other own ids the Checks mention are forward pointers, not inputs: 3.8(a) in 2.4, 3.7 in 2.6, 3.8(a) in 3.7.

The new item on 1.3's own needs line has the same number as the section. It is read as Part VI's section, as shown under the section check below.

## RT-PressureLawsAndTaggedPacketsPartIX~2a/C03, RT-PressureLawsAndTaggedPacketsPartIX~2b/C03 (small correction) — applied

What changed:
- Conventions "The other parts": "4.11 (… the integral transaction, …)" → "4.11 (… the integral prefix code of its 4.11(c), which this part calls the integral transaction, …)".
- Contract entry 4.11(c): "the integral transaction:" → "the integral transaction (the integral prefix code of PressureLawsAndTaggedPacketsPartVII):".

At Part VII's head d3e6bb7, 4.11(c) is headed "The integral prefix code". The name "integral transaction" is kept: Layer 4 calls the codes p_j of a layout its "prefix codes" (Conventions, "Words with other meanings"), and the new name would sit too close to them. The other mentions (Layer 4 opening, route of 4.11(a), Scope, the Check of 4.11) now read through the Conventions.

## RT-PressureLawsAndTaggedPacketsPartIX~2a/N01, RT-PressureLawsAndTaggedPacketsPartIX~2b/C02 (small correction) — applied

What changed: the third Check of 1.2, "the constant signal 1 has width 0" → "the constant signal 1 on a nonempty Ω has width 0". The other Checks that say "has no width" were checked: 3.9 names Ω = ℕ, and a signal of infinite range has a nonempty domain. Neither needs a change.

## RT-PressureLawsAndTaggedPacketsPartIX~2a/N02 (format note) — applied

What changed: in the opening of Layer 4, "a, g ∈ ℝ" → "a, g, C ∈ ℝ". A new sentence says that C is the constant of the cube in the output clause of a valid layout (PressureLawsAndTaggedPacketsPartV 4.8(c)), the C for which l is valid in 4.11. It also says C is neither the fuel constant of Layers 1–3 nor C_f.

The witness is Part V 4.8(c), output clause, Cube(v_d + L·(Cg if soft holds and special does not, e^(−g) otherwise)). At L = 2 and g = 32 this gives v_d + 64C and v_d + 2e^(−32), as the Check of 4.10 says.

## RT-PressureLawsAndTaggedPacketsPartIX~2a/N03, RT-PressureLawsAndTaggedPacketsPartIX~2b/N01 (format note) — applied

What changed: the docstring of `Allocation.payment` is broken after "to a triple `s`.". No line of `Suggested.lean` now exceeds 100 characters (checked with awk).

## RT-PressureLawsAndTaggedPacketsPartIX~2b/C01 (small correction) — applied

What changed: the Status lines of 2.4 and 2.6 each gain a sentence. They say the library allocates to a share only, so its laws are (d), (b) and (e), and that the triple forms (a), (e) and (g) are stated here, proved by the route. Conventions "Reading the library" adds that such clauses are named on their Status line.

Evidence: OAI26lib's `Allocation k s` takes `s : Share`. In Gate/Tokens.lean, `(m : ∀ s, Allocation k s)` and `(good : ∀ (s : Share) (j), …` stand at OAI26lib lines 56 and 58, `let m (s : Share) : Allocation k s` at line 130, and `pay hC hA ht hk (m s) thin` at line 86. Pattern: no other section has a clause beyond the library. 2.4(e) and 2.6(g) are the two clauses added in round 1.

## Supplier citations of the changed sections

The changed sections are 1.2 (Check), 1.3 (needs), 2.4 and 2.6 (Status), 3.9 (clause (b)), 4.10 (needs, Check, layer opening) and 4.11 (needs). Every cross-roadmap item of their needs lines is listed.

Where each was read:
- Parts V–VIII: their designs at the heads of their open board pull requests (V 8eb8fb7, VI 375e97e, VII d3e6bb7, VIII 26313c8), confirmed as the current heads in this round.
- PressureLawsAndTaggedPackets: the head 4300cfd of the open pull request that adds it.

The README writes the Part V–VIII ids bare; the sign here only names the section.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.2 | PressureLawsAndTaggedPacketsPartV §2.3 | yes, design head 8eb8fb7 | yes | stages, ports, points, hues |
| 1.2 | PressureLawsAndTaggedPacketsPartV §2.4 | yes, design head 8eb8fb7 | yes | watches, games, Get, rules of Get (pairs, batches, chaining) |
| 1.2 | PressureLawsAndTaggedPacketsPartV §4.8 | yes, design head 8eb8fb7 | yes, read for any field (F01) | (b) modes, admissible values; the Check uses the wide mode of ℚ |
| 1.2 | PressureLawsAndTaggedPacketsPartVI §3.11 | yes, design head 375e97e | yes | widths, constants bounded by 0, integer signals |
| 1.2 | PressureLawsAndTaggedPacketsPartVI §3.12 | yes, design head 375e97e | yes | Fuel(z, C) |
| 1.2 | PressureLawsAndTaggedPacketsPartVI §3.13 | yes, design head 375e97e | yes | cut words, Reads, reading a word |
| 1.2 | PressureLawsAndTaggedPacketsPartVIII §2.3 | yes, design head 26313c8 | yes | resolutions ρ ≥ 32 |
| 1.2 | PressureLawsAndTaggedPacketsPartVIII §2.5 | yes, design head 26313c8 | yes | tiles, cut words of length 6, reads of a sound tile |
| 1.2 | PressureLawsAndTaggedPacketsPartVIII §3.6 | yes, design head 26313c8 | yes | out pairs, output words of length 2 |
| 1.2 | PressureLawsAndTaggedPacketsPartVIII §3.7 | yes, design head 26313c8 | yes | shares, children, Spare, patches, value, Replaces |
| 1.2 | PressureLawsAndTaggedPacketsPartVIII §3.8 | yes, design head 26313c8 | yes | pages, folios, Sound, Eval |
| 1.3 | PressureLawsAndTaggedPacketsPartV §2.3 | yes, design head 8eb8fb7 | yes | points and hues |
| 1.3 | PressureLawsAndTaggedPacketsPartV §2.4 | yes, design head 8eb8fb7 | yes | live games, pairs, chaining |
| 1.3 | PressureLawsAndTaggedPacketsPartV §4.8 | yes, design head 8eb8fb7 | yes, read for any field (F01) | (b) focus(σ) |
| 1.3 | PressureLawsAndTaggedPacketsPartVI §1.6 | yes, design head 375e97e | yes | Like_h, tracks |
| 1.3 | PressureLawsAndTaggedPacketsPartVI §3.11 | yes, design head 375e97e | yes | widths |
| 1.3 | PressureLawsAndTaggedPacketsPartVI §3.12 | yes, design head 375e97e | yes | Fuel(focus σ, C) |
| 1.3 | PressureLawsAndTaggedPacketsPartVIII §3.7 | yes, design head 26313c8 | yes | children, Funded |
| 1.3 | PressureLawsAndTaggedPacketsPartVIII §3.8 | yes, design head 26313c8 | yes | (b) laws of Eval; (c) reference folio of a sign |
| 1.3 | PressureLawsAndTaggedPacketsPartVI §1.3 (new, Check only) | yes, design head 375e97e | yes | (d) "s_p(1) = 0 at every point p" |
| 1.3 | PressureLawsAndTaggedPacketsPartVIII §1.1 (new, Check and comparison only) | yes, design head 26313c8 | yes | (d) positive x with x² = 1 gives tri(x, x, x) = −2·s_p(x) |
| 2.4 | PressureLawsAndTaggedPacketsPartVIII §1.1 | yes, design head 26313c8 | yes | (a) interior vectors |
| 2.4 | PressureLawsAndTaggedPacketsPartVIII §3.7 | yes, design head 26313c8 | yes | (a) shares |
| 2.6 | PressureLawsAndTaggedPacketsPartV §4.8 | yes, design head 8eb8fb7 | yes | (c) tokError(m, A, t, thin) |
| 3.9 | PressureLawsAndTaggedPacketsPartV §2.3 | yes, design head 8eb8fb7 | yes | slopes, for liveness |
| 3.9 | PressureLawsAndTaggedPacketsPartV §2.4 | yes, design head 8eb8fb7 | yes | games, live games, steps |
| 3.9 | PressureLawsAndTaggedPacketsPartV §4.8 | yes, design head 8eb8fb7 | yes, read for any field (F01) | (c) addresses (σ_A, t, thin, finite pool ⊆ K), response tables |
| 3.9 | PressureLawsAndTaggedPacketsPartVI §3.11 | yes, design head 375e97e | yes | widths, finite range |
| 3.9 | PressureLawsAndTaggedPacketsPartVI §3.12 | yes, design head 375e97e | yes | Fuel(focus σ_A, C) |
| 4.10 | PressureLawsAndTaggedPackets §2.10 | yes, open pull request head 4300cfd | yes | designs: M, I, b_i, w_i, prec_i, center_i, goal_i, pad, v |
| 4.10 | PressureLawsAndTaggedPacketsPartV §2.3 | yes, design head 8eb8fb7 | yes | stages, points, hues |
| 4.10 | PressureLawsAndTaggedPacketsPartV §2.4 | yes, design head 8eb8fb7 | yes | watches |
| 4.10 | PressureLawsAndTaggedPacketsPartV §4.8 | yes, design head 8eb8fb7 | yes, read for any field (F01) | (c) Supplies, admissible noise, layouts, addresses, response tables, output clause with C |
| 4.10 | PressureLawsAndTaggedPacketsPartVI §1.6 | yes, design head 375e97e | yes | On, Window, Like_h |
| 4.10 | PressureLawsAndTaggedPacketsPartVI §3.11 | yes, design head 375e97e | yes | bounded constants (sized outputs) |
| 4.10 | PressureLawsAndTaggedPacketsPartVII §2.5 | yes, design head d3e6bb7 | yes | (b) Pure(L, p, y) |
| 4.10 | PressureLawsAndTaggedPacketsPartVI §1.3 (new, third Check only) | yes, design head 375e97e | yes | (d) s_p(1) = 0 at every point |
| 4.11 | PressureLawsAndTaggedPackets §2.9 | yes, open pull request head 4300cfd | yes | Scale(m, L, a), Cube(w) |
| 4.11 | PressureLawsAndTaggedPackets §2.10 | yes, open pull request head 4300cfd | yes | designs, for number fields |
| 4.11 | PressureLawsAndTaggedPacketsPartV §2.4 | yes, design head 8eb8fb7 | yes | live games, Win, families of tasks |
| 4.11 | PressureLawsAndTaggedPacketsPartV §4.8 | yes, design head 8eb8fb7 | yes | (c) validity with every clause, Feed, tint, over a number field |
| 4.11 | PressureLawsAndTaggedPacketsPartVI §1.6 | yes, design head 375e97e | yes | windows, On, likeness |
| 4.11 | PressureLawsAndTaggedPacketsPartVI §3.12 (new) | yes, design head 375e97e | yes | "Fuel(z, C) means: C ≥ 1, and some D ≥ 1 with 10⁶ + D ≤ C …", used for Fuel(wide, C_f) |
| 4.11 | PressureLawsAndTaggedPacketsPartVII §2.5 | yes, design head d3e6bb7 | yes | (b) Pure |
| 4.11 | PressureLawsAndTaggedPacketsPartVII §3.8 | yes, design head d3e6bb7 | yes | (a) the prefix relation, track and specialize clauses |
| 4.11 | PressureLawsAndTaggedPacketsPartVII §4.11 | yes, design head d3e6bb7 | yes | (b) prefix fuel and B; (c) "The integral prefix code", bound exp(Lw + β(C, W)·L·(g + log L)); (d) tint |

## Adversarial pass of the changed statements

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| Conventions, Part V modes read for any field | K = ℚ(T), σ : T ↦ π | O_K = ℤ, O_K[1/2] = ℤ[1/2]; focus(σ): abs(σ(−1/2)) = 0.5 ≤ e^0, so −1/2 has width 0; wide: the constant 1 has abs(σ′(1)) = 1 ≤ e^0 at every T ↦ τ, τ transcendental, so width 0 | defined, as 1.3(b) and 3.9(d) need | F01 |
| same | K a number field | integral closure of ℤ = Mathlib `NumberField.RingOfIntegers` (same definition) | coincides with Part V | none |
| same | K = 𝔽_p(T) | Arch K = ∅; O_K = 𝔽_p; only the wide mode, no active embedding; no focus mode exists, so 1.3(b), 3.8 and 3.9(d) have no instance | consistent with "Fields and embeddings" | none |
| Conventions, validity a hypothesis only in 4.11 | every occurrence of Feed, tint, valid* | lines 285 (the C of validity, a pointer), 312 (Check, comparison), 317–336 (4.11); none is a hypothesis outside 4.11 | true | wording |
| 3.9(b), address over any field | K = ℚ(T), address (σ, t, thin, {0, 1/2}) | pool finite ⊆ K; a request with values in the pool bounded by allowance has finite range, so the width of (b) holds | holds | F01 |
| Layer 4 opening, layouts over any field | K = ℚ(T), one lane | prefix code p_0 : M → ℤ, booster r : M → ℤ, a token with an address as above, c ∈ ℚ(T): defined; 4.10's definitions use only these | holds | F01 |
| Layer 4 opening, the constant C | L = 1; L = 2, g = 32 | targetWidth = v_d + Cg or v_d + e^(−g); v_d + 64C and v_d + 2e^(−32); Part V output Cube(v_d + L·(Cg or e^(−g))) gives the same | agrees | N02 |
| 1.2 Check, nonempty Ω | Ω = ∅; Ω = {ω} | Ω = ∅: range empty, every width; Ω = {ω}: 1 ∈ ℤ with abs 1 ≤ e^0, width 0; −1/2 ∉ ℤ, no width in the wide mode; focus: −1/2 ∈ ℤ[1/2], 0.5 ≤ 1, width 0 | true with the hypothesis, false without | N01 |
| 1.3 Check inputs | x positive with x² = 1; x = 1 | tri(x, x, x) = e_o(x) − 3·e_o(x) = −2·e_o(x) (Part VIII 1.1(d)); e_o(1) = 0 (Part VI 1.3(d)), so tri(1, 1, 1) = 0 = −2·e_o(1) | consistent; both now on the needs line | C02 |
| 4.10 third Check | h = {0}, Y = 1, Z = 0 | Like_h(1, 0) iff e_o(1) = 0 at every point: true by Part VI 1.3(d); 1 ≠ 0 | true | C02 pattern |
| 4.11 prefix fuel | C_f = 10^6 + 1, W = 0 | Fuel(wide, C_f) asks D ≥ 1 with 10^6 + D ≤ C_f, so C_f ≥ 10^6 + 1; 16C_f + W + 1 = 16000017; B_f = 16000017000 | as the Check | C02 pattern |
| 2.4 Status, library share form | OAI26lib Tokens.lean | `Allocation k s` with `s : Share` (OAI26lib lines 56, 58, 130); `pay … (m s)` (line 86) | the library has share forms only | b/C01 |
| 2.4(e), 2.6(g) stated here | s = (0.5, 0.5, 0.2), k = 10, n = (5, 5, 0) | centre law: log 10 + log 0.5 = log 5, abs(log 5 − log 5) = 0 ≤ 2 + 2·10^4; gap: 2·(5 − √5/2) = 7.7639 ≤ 10 − √10/2 − √10/1000 = 8.4157 | hold (unchanged) | none |
| Part VII 4.11(c) name | its head d3e6bb7 | heading "The integral prefix code"; bound exp(Lw + β(C, W)·L·(g + log L)), β = 16C + W + 1 | matches the contract | C03 |

## Checks run

- **Elaboration.** `lake env lean packages/PressureLawsAndTaggedPacketsPartIX/Suggested.lean`, run from the content checkout: six warnings "declaration uses `sorry`" (lines 77, 84, 93, 103, 129, 138), and no error.
- **Signatures.** A scratch copy of the file with `#check @…` for all 15 declarations was elaborated once. This round changed only one docstring line break, so every elaborated type is as recorded. They match the README:
  - `Allocation`, `Allocation.center`, `Allocation.window`, `Allocation.shape_gap` and `Allocation.payment` take any `s : Fin 3 → ℝ`, as 2.4(a), 2.4(e) and 2.6(g) say.
  - `exists_allocation` keeps the three share hypotheses.
  - The file has no `variable`, so no binder can be lost.
- **Dependency check** (the brief's command): `depcheck: 96 roadmaps, 413 edges, 0 problem(s)`. No UPWARD, CYCLE or `moved:` line.
- **Section check** (the brief's command):

      sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPackets (#7656 at 4300cfd)
      sections: 0 finding(s) against 8155b43d99ca (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

- **Section check after admission.** This used a scratch clone of content main 8155b43 with the four design READMEs of Parts V–VIII committed as roadmap folders.
  - The edited README gives `sections: 0 finding(s) against 1849ec241344`, and so does the README before this round.
  - Probe: replacing the new item `PressureLawsAndTaggedPacketsPartVI 1.3 (for the Check only)` on line 96 by `… 9.9 …` gives `UNRESOLVED: … README.md:96: PressureLawsAndTaggedPacketsPartVI §9.9: not in the README`.
  - So the new item on 1.3's own needs line is read as Part VI's section, with no self-edge.
- **Worker checks, run locally** with the worker's own functions:
  - the sign check of the README, `depgraph.sign_problems`: 0 problems;
  - `additions.package_problems`: 0 (`additions.json` is `{"additions": []}`, and the plan has no `gaps` entry);
  - the report parse, `replies.parse_findings`: 7 sections;
  - `replies.coverage_problems` against both reviews: 0.

## Gate failures listed in the brief

None were listed.

## For the maintainer

- Parts V–VIII are still designs at open board pull requests (#43559, #43537, #43534, #43516, heads as above), and none is in the merge order. This roadmap cannot be ported before them. That was settled as not actionable in round 1, and both reviews of round 2 confirm the reason.
- Part V's design states modes, addresses, response tables, admissible noise and layouts for a number field. Part VI and this roadmap read them for any field. A later revision of Part V could state them for any field in 4.8 itself, which would make the reading sentences here and in Part VI unnecessary. Nothing here depends on it.
- Names other roadmaps may cite: none changed. No section, clause letter or Lean name was renumbered or renamed. Part X at head c2ecfe8 cites 2.6(a), (c), 3.9(c), (e), 4.10(b), (e) and 4.11(d), all unchanged.
- New needs edges, all to existing suppliers: 1.3 → Part VI 1.3 and Part VIII 1.1 (Check only), 4.10 → Part VI 1.3 (third Check only), 4.11 → Part VI 3.12.
- Ownership against open pull requests: unchanged by this round; no new object was introduced.

## Beyond the filed text

- The reading of Part V 4.8(b)–(c) for any field, stated in the Conventions, 3.9(b), the opening of Layer 4 and the contracts. The filed text already places everything over a field K; this round only states how the cited definitions are read.
- The constant C named in the opening of Layer 4. The filed Layer 4 preamble fixes "a, g ∈ ℝ" only.
- The needs items PressureLawsAndTaggedPacketsPartVI 1.3 and PressureLawsAndTaggedPacketsPartVIII 1.1 on 1.3, PressureLawsAndTaggedPacketsPartVI 1.3 on 4.10, and PressureLawsAndTaggedPacketsPartVI 3.12 on 4.11. The filed needs of §§3, 10 and 11 do not name them.
- The Status sentences of 2.4 and 2.6, and the Conventions sentence on clauses the library does not state.

## Doubts about the filed text

None.

## Filed text

| filed section | where in the roadmap | status |
| --- | --- | --- |
| §2 Allowances and the correction of one patch | 1.2 | reworded, as before; its third Check now says "on a nonempty Ω" (a/N01, b/C02) |
| §3 The correction theorem | 1.3 | reworded, as before; needs line adds PressureLawsAndTaggedPacketsPartVI 1.3 and PressureLawsAndTaggedPacketsPartVIII 1.1 for the Check and comparison (a/C02) |
| §4 Allocations, precisions and centres | 2.4 | reworded, as before (share forms as filed, (e) beside them); Status names (e) as this roadmap's (b/C01) |
| §6 The width potential and the reserve | 2.6 | reworded, as before ((g) beside the filed forms); Status names (g) as this roadmap's (b/C01) |
| §9 Products of games and finite vocabularies | 3.9 | reworded, as before; (b) says how Part V's addresses are read for any field (b/F01, a/C01) |
| §10 Supplies, upshots and the pieces of a lane | Layer 4 opening and 4.10 | reworded, as before; the opening reads Part V's layouts for any field (b/F01) and names C (a/N02); needs line adds PressureLawsAndTaggedPacketsPartVI 1.3 for the third Check (a/C02) |
| §11 The lane transaction | 4.11 | reworded, as before; needs line adds PressureLawsAndTaggedPacketsPartVI 3.12 (a/C02); the filed "integral transaction" is kept and identified with Part VII's integral prefix code (a/C03, b/C03) |
| Citations "Owned elsewhere" (Part V §8(b)–(c), Part VII §11(c)) | Conventions and supplier contracts | same ids; how they are read for any field (b/F01) and Part VII's name for §11(c) (a/C03) are added |
