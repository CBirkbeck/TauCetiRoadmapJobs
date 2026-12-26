# FIX-RT-InterpolationAtRetainedPlacesPartII~1: repair of red-team round 1 (passes a and b)

Pass a has one finding: F01, which its summary also calls R01. It also has three small corrections (C01–C03), three format notes (N01–N03) and one question. Pass b has no finding, two small corrections (C01, C02) and one format note (N01). Both C02s describe the same Check, and that Check is repaired once. Every small correction and note was applied. None is disputed. They are listed after the finding so the record is complete.

## RT-InterpolationAtRetainedPlacesPartII~1a/F01 (P2) — not actionable in this package: SimultaneousArithmeticRealization has no accepted design and no line in the merge order, and placing it, with the hold on the port until it is placed, is a merge-order decision outside this folder

The review itself says no sentence of this README is false, that nothing used is unowned (the owner is named), and that re-planning that roadmap's objects here is excluded. What it asks for is a hold on the port. This package cannot set that hold, and the brief forbids restating another roadmap's planned objects here.

Evidence checked this round:
- `merge-order/ORDER.txt` has no `SimultaneousArithmeticRealization` line. Parts II–V are at lines 624 and 634–636, and this roadmap is at line 640. The roadmap has no open roadmap pull request (`roadmaps list`).
- Its board folder holds the filed text, the triage and two design reviews (needs_changes). Four design drafts exist on board branches:
  - `chris-x23/FIX-DESIGN-SimultaneousArithmeticRealization_r3` (67fdca5);
  - the fork branches `chris-x63/…` (0a2018a), `chris-x64/…` (d96a925) and `chris-x65/DESIGN-SimultaneousArithmeticRealization` (0ddc6b2).
- All four drafts carry headings 1.1, 1.2, 2.7, 2.8, 2.9, 3.12, 3.13, 3.14, 3.15, 4.16 and 4.17, the eleven ids cited here, with the subjects used. Examples: §2.7 in r3 states the dial clauses `10^6 ≤ d`, `d^10000, G^10000, (log 1/ε)^10000 ≤ N`, `N^10000 ≤ n ≤ H`, `H^10000 ≤ 1/s`, `s^(−1000) ≤ zmin ≤ M` and `M^(100000d) ≤ 1/ε`, with "N, n, H, M, L and G are at least 10^6"; §3.12(d) defines the marks and keys of a script.

The one thing the review asks to resolve once the design exists can be settled now: the mark's name. All four drafts write the mark of a table as table(G), following the filed §12(d). The formal library writes `Mark.gate` (OAI26lib, EllipticRank/Gate/Script.lean, `inductive Mark … | gate (G : t.stock.Table)`; Arrow/Score.lean `gate`). The Conventions bullet "Letters with two meanings" now ends with one sentence saying that gate(g) in 1.3(b) and 1.7(c) is the mark that SimultaneousArithmeticRealization §3.12(d) writes table(g).

Related state, changed this round (pass a N01): ObstructionToMixingPartIII, one of the six suppliers that had been cited only in the Dependencies paragraphs, now has an open roadmap pull request (head d047899). Its ids are now on the *Needs:* lines (below), and the section check reads it at that head. SimultaneousArithmeticRealization, InterpolationAtRetainedPlaces and HyperfiniteLengthCategories I, II and V have no head the tools can read. They stay in the named-pointer form, with their ids in the Dependencies paragraphs. If this finding is raised again, a human decides.

## Small corrections and format notes (all applied)

- **~1a/C01** (Conventions, WAPI): "every definition of Layers 3 and 4" → "every other definition of Layers 3 and 4", because Choreography(Φ) of 3.19(c) is defined under WAPI.
- **~1a/C02, ~1b/C02** (1.2, Check "ℚ"): "for primes = ∅, retain = ∅ and the bound … holds" → "For Π = ∅ in (c), there are no places and both counts are 0; the set primes of a scenery is never empty, as it contains q (a)."
- **~1a/C03** (3.16 and IARP §3.14). IARP §3.14 was checked at the accepted package head (9581f68): Denom(A, d) means d ∈ ℕ, d > 0 and every d·A(σ) integral, and twist(A, d, σ)(p₁, p₂) = d·p₂ − act(d·A(σ))(p₁). With J a point and d a positive integer, this is form(A, d, σ) and a common denominator. Added:
  - a sentence after the Locators of 3.16, in the form 4.23 and 4.26 use;
  - a sentence in the Scope bullet for InterpolationAtRetainedPlaces;
  - "Denom, the twist" in the contract entry for §3.14.
- **~1a/N01**: ObstructionToMixingPartIII now has an open head (above). Its ids moved onto the *Needs:* lines:
  - 1.4: `ObstructionToMixingPartIII §6.21`;
  - 2.10 and 2.11: `ObstructionToMixingPartIII §6.20`;
  - 2.13: `ObstructionToMixingPartIII §§6.20 and 6.21`.

  The name was taken out of the pointer clauses, out of the "names without ids" sentences of the Layer 1 and Layer 2 Dependencies, and out of the Conventions bullet "Needs lines and Dependencies". §6.20 (N0, ballast, env(L), (c) Large(Ej_j) for j > 4) and §6.21 ((b) the veto, (d) the goal) were read at that head. The other five suppliers have no readable head, so the note's condition does not hold for them yet.
- **~1a/N02** (tix at n = 0, 1):
  - In the Conventions witness, these are now called values of the formula, and a sentence adds that a dial has n ≥ 10^6 (SimultaneousArithmeticRealization §2.7), where tix < 10^(−12).
  - The second Example of Layer 3 is restated at n = 10^6, with tix = (10^6 + 1)^(−2) < 10^(−12); the value 1/4 is called the tix of no flyer.
- **~1a/N03** (OAI26BSD Definition 3.29): changed to "pp. 50–51" in 5.35, in References and in the `sources.toml` locator. The definition starts on p. 50, and the cited part (K internally finite and Galois, log D, R_K, basis costs, two and the ramified primes) is on p. 51 (OAI26BSD lines 2451–2473, running head "51" at line 2459).
- **~1b/C01** (4.24(vi)). Checked at the heads:
  - PressureLawsAndTaggedPacketsPartXI §1.2(a) gives only liquid_k(t) + r ≤ liquid_x(t), "at the empty request, whose rebate is 0".
  - PressureLawsAndTaggedPackets §2.3 (kernel) has liquid_k(t) + r + rebate_a(x, f) + wt·Σ d_σ·H_x(f) ≤ liquid_x(σ ↦ t_σ + exact(d_σ, f)).

  The route of (vi) now reads: "ht_k + rebate_q(output) ≤ ht_x for every request q, the rebate taken at x: the kernel clause of PressureLawsAndTaggedPackets §2.3, satisfied by the reveal (k, r) of PressureLawsAndTaggedPacketsPartXI §1.2(a), at the ticket 0 and the depths 0, with r ≥ 0 and the monotonicity of tickets of the same section". In the contracts, PL-XI §1.2(a) now has "ht_k + r ≤ ht_x for the real r of the reveal", and PL §2.3 has "the monotonicity of tickets; the kernel clause carries the rebate of every request". §2.3 was already on the *Needs:* line of 4.24.
- **~1b/N01**:
  - 5.33's *Needs:* gains 1.1 (raw(v)).
  - 5.34's gains 1.1 and 1.8 (raw(v), showing(v)).
  - The Layer 5 Dependencies paragraph follows ("5.33 needs 1.1 and 5.29–5.32; 5.34 needs 1.1, 1.7, 1.8, …").

  Repairing the pattern: an id scan and a scan by notion over every section found three more omissions, now added to the *Needs:* lines and the Dependencies paragraphs:
  - 1.8 uses the snapshot of 1.4 (StageLimits of the snapshot), so 1.8 gains 1.4;
  - 3.18 defines Retail on programs of 1.3, so 3.18 gains 1.3;
  - the comparison 5.35 cites "5.31–5.33", so 5.35 gains 5.31.

  The other hits were the same word used for another object (the strut of a grid action in 1.9, Fit of an SKU in 4.20, "entry" of a matrix, "total weight"). Afterwards every Needs line agrees with its Dependencies paragraph (scan `depsync`, 0 differences). None of the added edges makes a cycle: 1.4 needs 1.1 and 1.2; 1.3 needs 1.2; 5.31 needs 4.27, 5.28–5.30 and 5.36, and 5.36 needs nothing of 5.35.
- **~1a, question to the author** (the sections RestrictionToSynchronizedIntervalsPartII, III and VIII use): not a finding. The bullet under Downstream consumers is unchanged. Those three roadmaps have filed texts only.

## Checks

- **Elaboration.** `lake env lean packages/InterpolationAtRetainedPlacesPartII/Suggested.lean`, run from the content checkout: exit 0, one warning (`101:8: declaration uses 'sorry'`, the theorem `finite_setOf_commonPrice_lt`). `Suggested.lean` did not change this round.
- **Signatures.** A scratch copy with `#check @…` for all six declarations elaborated once. `rowSumSize`, `logHouse`, `rowHt`, `Clears` and `commonPrice` carry `[Field K] [NumberField K]` and their `Fintype` binders. `finite_setOf_commonPrice_lt : ∀ {K} [Field K] [NumberField K] {σ ι κ} [Finite σ] [Fintype ι] [Fintype κ] (r : ℝ), {A | commonPrice A < r}.Finite`, which is 3.19(a) at the README's generality. No binder was lost; nothing changed.
- **Dependency check:**

```text
depcheck: 157 roadmaps, 833 edges, 0 problem(s)
```

- **Section check:**

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: RestrictionSpacesOfStations (#9131 at 6d21986); PressureLawsAndTaggedPackets (#7656 at 4300cfd); PressureLawsAndTaggedPacketsPartII (#8410 at b8bf580); PressureLawsAndTaggedPacketsPartIV (#8422 at 9924448); GlobalAndLocalRegisters (#9167 at e7d3cee); SimultaneousFeasibilityOfPrices (#8975 at a3ca37f); ObstructionToMixingPartIII (#9311 at d047899); RestrictionSpacesOfStationsPartII (#9230 at c369113); RestrictionSpacesOfStationsPartIII (#9112 at cd41dea); PressureLawsAndTaggedPacketsPartIII (#8415 at 2c122f3); PressureLawsAndTaggedPacketsPartXI (#8338 at 820666f); RestrictionSpacesOfStationsPartV (#9182 at 6bc38e1)
sections: 0 finding(s) against 2959c83e5c5b (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

- **Sources.** `sources check packages/InterpolationAtRetainedPlacesPartII/sources.toml`: 0 problems. No text is missing, and no `needs-references.toml` was written.
- No gate failures were listed for this round.

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.4 | ObstructionToMixingPartIII §6.21 | yes (open head d047899) | yes | (b) the veto Veto(L, e, S) |
| 2.10 | ObstructionToMixingPartIII §6.20 | yes (open head d047899) | yes | bit = Qbits_K/2^20, n = 2^bit, N0 = n^128; (a) bit·2^20 = Qbits_K |
| 2.11 | ObstructionToMixingPartIII §6.20 | yes (open head d047899) | yes | env(L): d = ballast = N0^200, s = exp(−N0^40), zmin = exp(L), M = exp(L^20), ε = exp(−L^30); (c) Large(Ej_j), j > 4 |
| 2.13 | ObstructionToMixingPartIII §§6.20 and 6.21 | yes (open head d047899) | yes | §6.20(c) Large(Ej_20); §6.21(b) the veto, (c) Can, (d) the goal |
| 4.24 | PressureLawsAndTaggedPackets §2.3 | yes (open head 4300cfd) | yes | the kernel clause with rebate_a(x, f), and the monotonicity bullet |
| 4.24 | PressureLawsAndTaggedPacketsPartXI §1.2 | yes (open head 820666f) | yes | (a) a reveal is a kernel of (x, f) in Grading's sense; r ≥ 0 |
| 3.16 (locator sentence, comparison only) | InterpolationAtRetainedPlaces §3.14 | yes (accepted package, 9581f68) | yes | Denom(A, d), twist(A, d, σ) |
| 1.2, 1.6, 1.7, 1.8, 2.11, 2.13, 2.14, 3.17, 3.18, 4.20, 5.28, 5.31, 5.34, 5.36 (Dependencies) | SimultaneousArithmeticRealization §§1.1, 1.2, 2.7–2.9, 3.12–3.15, 4.16, 4.17 | no accepted text; four design drafts on board branches | in the drafts, yes | F01 |

## Adversarial pass on the changed text

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 1.2 Check "ℚ", Π = ∅ in (c) | K = ℚ, Π = ∅; K = ℚ, Π = {2} | 0·1 = 0 places, no group to weigh; 1·1 = 1 place of weight 1 | true; primes ∋ q, so no scenery has Π = ∅ | wording |
| tix witness and Layer 3 Example | n = 0, 1, 10^6 | 1; 1/4; 1/(10^12 + 2·10^6 + 1) < 10^(−12) | true; the n of a dial is ≥ 10^6 (SimultaneousArithmeticRealization §2.7 in all four drafts) | wording |
| 3.16 = IARP twist at one input | ℚ, one lane, A = (1/2), (x; y) = (2; 1), d = 2 and d = 1 | d = 2: form = twist = 2·1 − act((1))(2) = 0, Denom(A, 2) holds; d = 1: neither a common denominator nor Denom (1/2 not integral); d = 0 is excluded by both (d ≠ 0 against d > 0 in ℕ) | agree | sentence added |
| 4.24(vi) through PL §2.3 | t = 0, d_σ = 0, request q; the empty request | liquid_k(0) + r + rebate_q ≤ liquid_x(exact(0, output)) ≤ liquid_x(0) = ht_x, as exact(0, output) ≤ 0 + exact(0, id); r ≥ 0; at the empty request, rebate 0 gives PL-XI's bound | the route holds; price = ht_k/#I and ht_x/#I ≤ C·dutyB give (vi) | citation |
| OTM III ids on *Needs:* | 2.10 against §6.20(a); 2.11 against env(L) at L = bell = Ej_20; 2.13 against §6.21(d) | n₀ = 2^(Qbits_K/2^20) = §6.20's n, N0 = n^128; s = exp(−N0^40), zmin = exp(Ej_20), M = exp(Ej_20^20), ε = exp(−Ej_20^30); Large(Ej_20) as 20 > 4 | agree at the head | ids signed |
| Added needs 1.8 → 1.4, 3.18 → 1.3, 5.33 → 1.1, 5.34 → 1.1 and 1.8, 5.35 → 5.31 | the cycle test over the own graph | 1.4 → {1.1, 1.2}; 1.3 → {1.2}; 1.8 → {1.1, 1.4, 1.5, 1.6}; 5.31 → {4.27, 5.28–5.30, 5.36}, with 5.36 → {3.18, 4.20, 5.28–5.30} | no cycle; section check 0 | Needs and Dependencies |
| Gloss gate(g) = table(g) | Mark constructors of the library; §3.12(d) of the four drafts | `Mark.mask`, `Mark.gate (G : Table)`; "table(G) for every table G of the stock" | the same mark | Conventions sentence |

## Filed text

| Filed section | Here | Comparison |
| --- | --- | --- |
| §2 | 1.2, Checks | a Check worded again (~1a/C02, ~1b/C02). The filed statement is unchanged |
| §4 | 1.4, *Needs:* | same statement. The supplier §21(b) is now signed on the Needs line as ObstructionToMixingPartIII §6.21, as the filed "ObstructionToMixingPartIII §21(b)" maps there |
| §8 | 1.8, *Needs:* | same statement. 1.4 was added to the needs (the snapshot is used) |
| §10 | 2.10, *Needs:* | same statement. ObstructionToMixingPartIII §6.20 (the filed "§20") is signed |
| §11 | 2.11, *Needs:* | same statement. ObstructionToMixingPartIII §6.20 is signed |
| §13 | 2.13, *Needs:* | same statement. ObstructionToMixingPartIII §§6.20 and 6.21 are signed |
| §16 | 3.16, Locators | same statement. A comparison sentence with InterpolationAtRetainedPlaces §3.14 (the filed "Part I §14") was added |
| §18 | 3.18, *Needs:* | same statement. 1.3 was added to the needs (Retail is defined on programs) |
| §24 | 4.24(vi), route | same statement. The route's citation for ht_k + rebate ≤ ht_x moved to the kernel clause of PressureLawsAndTaggedPackets §2.3, with the reveal of PressureLawsAndTaggedPacketsPartXI §1.2(a) (filed "PL-XI §2(a)") |
| §33 | 5.33, *Needs:* | same statement. 1.1 was added; the filed Needs omit §1 |
| §34 | 5.34, *Needs:* | same statement. 1.1 and 1.8 were added; the filed Needs omit §§1 and 8 |
| §35 | 5.35 | same comparison. The locator of OAI26BSD Definition 3.29 is now pp. 50–51, and 5.31 was added to its Needs |
| Notation (unnumbered) | Conventions | the gloss gate(g) = SimultaneousArithmeticRealization's table(g), and the tix witness worded again |

No filed statement was changed, and none is `corrected:`.

## Beyond the filed text

The following sentences were added:
- the gloss on the name of the table mark (Conventions);
- the twist/Denom comparison with InterpolationAtRetainedPlaces §3.14 (3.16 Locators, Scope, contract);
- the statement that a dial has n ≥ 10^6, so tix < 10^(−12) (Conventions, Layer 3 Examples);
- the kernel-clause step of 4.24(vi) and the two contract entries it changes.

## Doubts about the filed text

None new.

## For the maintainer

- Merge order: SimultaneousArithmeticRealization (Part I) is still missing from `ORDER.txt` and has no accepted design. This package cites eleven of its sections, as Parts II–V of that roadmap do. It should not be ported before that roadmap is placed in the merge order above it. When its design is accepted, check the eleven ids against the accepted text. They agree with all four drafts.
- ObstructionToMixingPartIII is now an open roadmap pull request. This roadmap cites it signed on four *Needs:* lines, so the dependency label applies to it.
- No name that other roadmaps cite changed. The section ids are unchanged, `Suggested.lean` is unchanged, and `additions.json` stays empty.
