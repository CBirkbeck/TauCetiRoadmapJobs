# FIX-PKG-NoPatchRuleByDiagonalizationPartV~2

This round repairs the findings of the review REV-PKG-NoPatchRuleByDiagonalizationPartV (package round 2). The review has one finding (F01, P2), three small corrections (C01–C03) and one format note (N01). All five were checked and applied. Files changed: `packages/NoPatchRuleByDiagonalizationPartV/README.md` and `packages/NoPatchRuleByDiagonalizationPartV/Suggested.lean` (docstring only). `metadata.toml`, `sources.toml`, `design/plan.json` and `additions.json` are unchanged; there are no supplier additions (`{"additions": []}`).

## F01 (P2) — applied

Changed: the Check *Degree and size* of 0.4. Old: "the largest coefficient comes from (peak − gap/20)² in ch²". New: "the largest coefficient is 15·(peak − gap/10)², at T²·B(peak − gap/10 + 10^710), from qh² in the site check of 0.4, and (peak − gap/20)², from ch², enters with coefficient at most 10, in the cargo check of 0.2 (computed for all 48, the four with a power of two on the right in their log₂ forms)".

Evidence. I wrote a scratch script that expands all 48 left sides of 0.1–0.5 exactly, as polynomials in T and the B(i) with Python integers, with the named bounds substituted. For the four inequalities with a power of two on the right, it uses the log₂ forms of the route of Layer 0. Results:

- The largest coefficient is exactly 15·(peak − gap/10)², in the site check (0.4). It is the term qh²·2^qh·15ℓ_p of d_Q·2^qh·ℓ_p·(0 + 3ℓ_p + 13 + 2).
- The cargo check (0.2) has exactly 10·(peak − gap/20)².
- The step of the scan (0.2) has exactly 5·(peak − gap/20)².
- The certificates (0.2) and the states (0.4) have 1·(peak − gap/20)² and 1·(peak − gap/10)².
- The rest of the Check holds: the degree in T is at most 2 everywhere. The largest coefficient sum has 2002 digits (the cargo check and the site check), and every sum is below 10^2003, as the route of Layer 0 says.

The rooms quoted in the Check *The ladder* were recomputed and agree: 3.333·10^898, 4.999·10^898, 1.666·10^898, 8.333·10^897 and 4.999·10^897. The least room among the 44 polynomial inequalities is 30000 (4 ≤ B(30000)).

Pattern: the same clause appears in `packages/NoPatchRuleByDiagonalizationPartV/design/README.md`, the accepted design, which this lane may not edit. `design/plan.json` has no coefficient clause. Neither the README nor `Suggested.lean` has another occurrence.

## Small corrections and the format note

None is disputed. They are recorded here because C03 was applied now rather than at the port.

- **C01 — applied.** I added one sentence to the route of 3.2(a), after "…ℓ as its limits.": BooleanCircuitsAndBitArithmetic §10.2 takes keys in a linear order, which the addresses do not have. In an ascending array the positions of one address form an interval (a_i ≤ a_j ≤ a_k together with consecutiveness), so the addresses that occur are ordered by the positions of their runs, and the array of addresses is sorted for that order. I read §10.2 at its open head (#7729 at 9cb6560): "Let κ_0 ≤ … ≤ κ_(N−1) be keys in a linear order". (b) needed nothing.
- **C02 — applied.** The Conventions bullet *Reading the library* now says that, for 2.2, 2.3(b), 3.1, 3.2(b) and 3.3, the declarations named are the instances at a scale, and that the general statements rest on the routes written here. Checked in OAI26lib at commit 25d68c0:
  - D/HostNetwork.lean declares `variable {s : Scale}` (OAI26lib HostNetwork line 42), `slot (s : Scale) (h : ℕ)` (line 85) and `variable (N : Net (s.L+h) α)` (line 165) before `check_iff` (line 194). `checkSorted_iff` (line 302) is about `sorter (s.L+h) α`.
  - D/HostCargo.lean opens with `variable (s : Scale)` and defines `span := s.B (10^610)` and `ch := (peak-gap/20) * s.T` (HostCargo lines 40–46), and `b s := s.L + ch s` (line 134). `steps_iff` (line 244) and `check_iff` (line 336) are stated there.
  - The sorter lemmas of 2.3(a) (lines 258–271, on `Block b α`) and `shift_output` (line 429) are general. Shared/Batcher.lean and Jobs.lean mention no `Scale`, so 2.3(a), 2.4, Layer 1 and Layer 6 are left out of the sentence.

  The filed text fixes a scale throughout ("Notation and conventions. Fix a scale"), so its status "proved in the collection's Lean development" is carried unchanged for the filed statements.
- **C03 — applied now.** The review assumed that NoPatchRuleByDiagonalizationPartIV was a board package only, and so put the signs off to the port. Since then it has gained an open draft pull request that adds its folder: #7992 at head c6307c4, listed by `roadmaps list`. Its README is the board package text (board commit 5d51bc76a) except for the title line (a 4-line diff), and all 14 cited ids (1.3, 1.4, 1.5, 1.8, 2.1, 2.2, 2.3, 3.3, 3.4, 3.5, 4.1, 7.3, 7.4, 8.1) are headings there.
  - What changed: the 21 lines (the *Needs:* lines of 0.1–0.5, 2.5, 3.1, 3.4, 4.1, 4.2, 4.5, 5.4, 7.1, 7.2 and 7.3, and the Dependencies paragraphs of Layers 0, 2, 3, 4, 5 and 7) now read, for example, `NoPatchRuleByDiagonalizationPartIV §8.1` and `NoPatchRuleByDiagonalizationPartIV §§1.3, 1.4, 1.5 and 1.8`. That is 26 runs of the bare form (74 ids), converted by a scratch script; no bare id is left.
  - The section check reads Part IV at that head and reports 0 findings.
  - One run caveat, under Checks below: the first all-signed probe returned UNRESOLVED lines before the head had been read.
- **N01 — applied.** Line 42 of the module docstring of `Suggested.lean` (101 characters) was rewrapped with line 43. No line of the file is now longer than 100 characters.

## Checks

- **Elaboration.** `lake env lean packages/NoPatchRuleByDiagonalizationPartV/Suggested.lean`, run from the content checkout, gives five warnings "declaration uses `sorry`" (lines 143, 171, 188, 446 and 457) and nothing else, in 3.5 s. No `TauCeti.*` import needed building.
- **Signatures.** I made a scratch copy of the file with `#check @name` for all 49 declarations and elaborated it once. All 49 elaborated types are character for character those of the worker's `signatures.md`. Only a docstring changed, so every binder is as before and the README statements are unaffected.
- **Dependency check** (`gate --depcheck … --movable`): `depcheck: 80 roadmaps, 297 edges, 0 problem(s)`. No UPWARD or CYCLE line. The README unedited also gives 297 edges against the current content checkout (693f400a3); the review's 296 came from an older checkout.
- **Section check** (`gate --sections`), after all edits:
  - `sections: citations of roadmaps not on main read against the head of the open pull request that adds each: NoPatchRuleByDiagonalization (#7807 at 665c444); NoPatchRuleByDiagonalizationPartIV (#7992 at c6307c4); BooleanCircuitsAndBitArithmetic (#7729 at 9cb6560); NoPatchRuleByDiagonalizationPartII (#7944 at 43e69c7); ArithmeticTensorPricesPartII (#6991 at 571f6d5)`
  - `sections: 0 finding(s) against 693f400a329f (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`
- **C03 probes**, run on scratch copies before the change was installed:
  - The first run with every Part IV id signed returned `sections: 39 finding(s)`, every one `UNRESOLVED: … NoPatchRuleByDiagonalizationPartIV §x.y: no roadmap has that name`, and its first line did not list #7992.
  - The next run, with a single id signed, listed #7992 and gave 0 findings. A rerun of the all-signed copy then gave 0 findings, as did the final run on the package README.
  - So the first result reflects the open-PR heads not yet having been read, not a defect of the README. If the worker's check shows that line, a rerun should clear it.

## Adversarial pass

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 0.4 Check *Degree and size* (new clause) | all 48 left sides of 0.1–0.5, exact integers, bounds substituted; log₂ forms for the four with 2^(…) on the right | max coefficient = 15·(peak − gap/10)² exactly, at T²·B(peak − gap/10 + 10^710) (site check); cargo check 10·(peak − gap/20)² at T²·B(peak − gap/20 + 10^613); scan step 5·(peak − gap/20)² at T²; max T-degree 2; max coefficient sum 2002 digits; every sum < 10^2003 | new clause true; old clause false (15·(10^1000 − 10^899)² > 10·(10^1000 − 5·10^898)²) | F01 |
| 0.4 Check *The ladder* (same objects) | rooms between indices | 3.333·10^898, 4.999·10^898, 1.666·10^898, 8.333·10^897, 4.999·10^897 = gap/200 − 10^6 | as stated | none |
| 3.2(a) route, run order of addresses (new sentence) | b = 0 (one letter: one run); one address throughout (one run, the cut at 0 alone checks the total); ((d,0),(d′,2)) of the Check; the unsorted ((d,1),(d′,1),(d,1),(d′,0)) | ascending: a_i ≤ a_j ≤ a_k with equal end addresses forces a_j's address, so each address is one interval and the run order makes the keys sorted; unsorted: d occupies {0, 2}, not an interval, so the order does not exist, matching the Check *Ascending is needed* | holds; uses exactly the hypotheses of (a) | C01 |
| Conventions, *Reading the library* (new sentence) | the 2.2, 2.3, 2.4, 3.1–3.3, Layer 1 and Layer 6 locators against OAI26lib | `Net.check_iff` over `Net (s.L+h) α`, `checkSorted_iff` over `sorter (s.L+h) α`, HostCargo `span`, `ch`, `b` from `s`; `sorter_*` on `Block b α` and `shift_output` general; Batcher and Jobs without `Scale` | sentence names exactly the scale-bound sections | C02 |
| Part IV citations (form) | the 14 ids at the head of its open pull request; section check | 14 of 14 headings present; 0 findings | edges kept, now visible to the check | C03 |

## Supplier citations of the changed sections

The sections changed in this round are those whose *Needs:* lines changed form (C03), plus 3.2, whose route changed (C01). The Part IV sections were read at #7992 head c6307c4, which matches the board package the review read except for the title line.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 0.1, 0.2, 0.3, 0.4, 0.5 | NoPatchRuleByDiagonalizationPartIV §8.1 | yes | yes | grades and their values, at a scale with B = B(1); (b) the order used by the common route |
| 2.5 | NoPatchRuleByDiagonalizationPartIV §§1.3, 1.4, 1.5 and 1.8 | yes | yes | one gate at k + 1 and connectives; ∀/∃ over I at #I·(k + 1); pullback and composition with easy maps; presented values and equality |
| 3.1 | NoPatchRuleByDiagonalizationPartIV §§2.1 and 3.5 | yes | yes | constructions; ν injective and the code order |
| 3.2 | BooleanCircuitsAndBitArithmetic §10.2 | yes | yes, with the run order of C01 | keys in a linear order, sorted; recurrence and run-end conditions |
| 3.4 | NoPatchRuleByDiagonalizationPartIV §§1.3, 1.4, 1.8, 2.2, 3.3, 3.4 and 3.5 | yes | yes | fastness of constructions, bounded results, signed integers, code order |
| 4.1 | NoPatchRuleByDiagonalizationPartIV §§2.1 and 3.5 | yes | yes | as 3.1 |
| 4.2 | NoPatchRuleByDiagonalizationPartIV §7.3 | yes | yes | words Q_i(x, y) for k ≥ 1 and n ≥ ⌈log₂((len c + k)²)⌉ + 2q |
| 4.5 | NoPatchRuleByDiagonalizationPartIV §§1.3, 2.2, 2.3, 3.3 and 7.3 | yes | yes | fastness of products/families/options; easy maps into them; bounded results; requests easy |
| 5.4 | NoPatchRuleByDiagonalizationPartIV §§1.3, 1.8, 2.2, 3.3 and 7.4 | yes | yes | extension by 0 along an easy injection with an easy inverse (7.4) |
| 7.1 | NoPatchRuleByDiagonalizationPartIV §§4.1 and 7.4 | yes | yes | emission with exactly k slots; padding |
| 7.2 | NoPatchRuleByDiagonalizationPartIV §§1.3, 1.8, 2.3, 3.3 and 7.4 | yes | yes | equality with a constant, image tests, negation |
| 7.3 | NoPatchRuleByDiagonalizationPartIV §7.3 | yes | yes | permissions at short addresses, k ≥ 1 |

## For the maintainer

- **Part IV is now a dependency read at a head.** The *Needs:* lines cite NoPatchRuleByDiagonalizationPartIV in the signed form, read against its open draft pull request #7992. Part IV is already earlier in the merge order. If #7992 renumbers a cited section before it merges, these citations follow it.
- **No names changed** that other roadmaps cite: no section id, no heading and no Lean declaration was renamed, added or removed.
- **The accepted design carries the old clause.** `design/README.md` still has the false clause of F01 (0.4, *Degree and size*). This lane may not edit the design.
- **Ownership against open pull requests:** nothing new was stated, so there was no new owner to check. The cited owners are those of the review's table, re-read at their heads for the changed citations.

## Beyond the filed text

- The run-order sentence in the route of 3.2(a). 3.2(a) itself already went beyond the filed §3(b), as the package report lists.
- The sentence in *Reading the library* saying which locators are instances at a scale. It is a precision on the status line, not a new statement.
- Nothing else was added.

## Doubts about the filed text

None.

## Filed text

| filed section | where | status |
| --- | --- | --- |
| Scope, "What the statuses mean", notation and conventions | Conventions, *Reading the library* | same: the filed status "proved in the collection's Lean development" is carried. The new sentence says that, for 2.2, 2.3(b), 3.1, 3.2(b) and 3.3, the library's declarations are the scale instances, which are exactly the filed statements (the filed conventions fix a scale), and that the README's wider generality rests on its routes |
| §2(e) | 2.5 | same statement; *Needs:* cites the filed "Part IV §1" as NoPatchRuleByDiagonalizationPartIV §§1.3, 1.4, 1.5 and 1.8, now with the sign |
| §3 (a), (b), (d) | 3.1, 3.2, 3.4 | same statements; 3.2's route gains the run-order step (C01); *Needs:* cite the filed "Part IV §§1–3" with the sign |
| §4 (a), (b), (e) | 4.1, 4.2, 4.5 | same; *Needs:* cite the filed "Part IV §§1–3, 7(c)" with the sign |
| §5(c)(i) | 5.4 | same; *Needs:* cite the filed "Part IV §§1–3, 7(d)" with the sign |
| §7 (a)–(c) | 7.1, 7.2, 7.3 | same; *Needs:* cite the filed "Part IV §§1–3, 4(a), 7(c), 7(d)" with the sign |
| §9 | Layer 0 (0.1–0.5) | same: the 48 inequalities are unchanged. The corrected clause of the 0.4 Check is not in the filed text, and the filed Check (coefficient sum below 10^2003, degree at most 2 in T) still stands. *Needs:* cite the filed "Part IV §8(a)" as NoPatchRuleByDiagonalizationPartIV §8.1, now with the sign |
