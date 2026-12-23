# FIX-DESIGN-PressureLawsAndTaggedPacketsPartX~2

This round repairs the design of PressureLawsAndTaggedPacketsPartX against the review REV-DESIGN-PressureLawsAndTaggedPacketsPartX. That review has two findings (F01, F02), three small corrections (C01–C03) and one format note (N01). Files changed: `packages/PressureLawsAndTaggedPacketsPartX/design/README.md`, `design/plan.json` and `sources.toml`.

Outcome: F02, C01, C02, C03 and N01 are applied. F01 is not actionable in this package. Its in-package part, a sentence in the Conventions, is applied.

## F01 (P1) — not actionable in this package: the signed citations resolve only once Parts III–VII, IX and XI are where the section check reads roadmaps (content main or an open roadmap pull request), and placing this roadmap after them is the intake's merge-order decision

The facts of the finding are true. The other seven parts of the family are not on content main and have no open roadmap pull request: `roadmaps list` shows #7656 (PressureLawsAndTaggedPackets) only. Their citations are bare on the `*Needs:*` lines and in the Dependencies paragraphs. The finding itself says no statement changes, and that the repair is one of order. I checked both of its steps.

**Step 1, applied.** The Conventions bullet "The other parts of the family" used to say that the other parts are cited "by their ids, whose minor id is their filed number". It now reads: "The other parts are cited by the ids their sections are expected to take: the section that the family cites as §n of a part is expected to be its section k.n of Layer k, with minor id n, as here. The sections used are …". The bullet's last sentence, "A filing's "Part V §6(a)" is …", now reads "So "Part V §6(a)" in the family is …".

**Step 2: signing cannot be done in this package.**
- **Signing gives 58 blocking lines.** On a scratch copy of the edited README with every sibling citation signed (`PressureLawsAndTaggedPacketsPartV §3.6`, and so on), the section check prints 58 lines of the form `UNRESOLVED: … PressureLawsAndTaggedPacketsPartVII §4.11: no roadmap has that name`. By part: III 10, IV 1, V 22, VI 9, VII 9, IX 6, XI 1. It ends with `sections: 58 finding(s) against 52e73cb379dd`. This brief counts an `UNRESOLVED:` line as a defect, and no planned addition is involved.
- **Signing does not change the placement.** On the same signed copy, the dependency check against this checkout's `ORDER.txt` prints the same two lines as the bare README: `checked as if placed after PressureLawsAndTaggedPackets` and `depcheck: 93 roadmaps, 389 edges, 0 problem(s)`.
- **The bare form is read once a supplier is in the merge order.** The board's main has since accepted the designs of Parts XI and IX and inserted them after PressureLawsAndTaggedPackets in its `merge-order/ORDER.txt`. This checkout's copy of the order lists neither. With the board's current order, the dependency check places the bare README `after PressureLawsAndTaggedPacketsPartIX`, with `392 edges, 0 problem(s)`. The signed copy gives the same line. So the dependency check does read the bare citations as soon as a supplier is in the order. This roadmap's placement after Parts III–VII follows when the intake inserts their designs. No edit of this README can make that happen sooner.
- **Re-signing when it becomes possible.** When the parts have open roadmap pull requests (or are on main), every citation goes back to the signed form, `PressureLawsAndTaggedPacketsPartV §§2.3, 2.5 and 3.6`, as the review proposes. That is the board's practice for a supplier that is only a board package (DimensionModulesAndDefinableSubspaces, TwistedBundlesAndHermitianPencilsPartIII, PressureLawsAndTaggedPacketsPartIII~2).

**Citations re-read where a text now exists.** The designs of Parts IX and XI are accepted on the board's main, and the review could not read Part XI's design (it had none then) or Part IV's. I read them:

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1(d)(ii) | PressureLawsAndTaggedPacketsPartXI 1.2 | yes | yes | finite interpolation over a field is its 1.2(d)(ii); the route now cites it |
| 1.1(d)(v) | PressureLawsAndTaggedPacketsPartXI 1.2 | yes | yes | the separation lemma is its 1.2(d)(iii) (T2 there), not "1.2(d)"; clause label corrected |
| 2.8, 4.11 | PressureLawsAndTaggedPacketsPartIX 2.6 | yes | yes | (a) defines reserve(C) = max(e^(10⁶), 10⁴⁰·C); (c) reserve(C) ≥ 1000 |
| 2.8, 4.11 | PressureLawsAndTaggedPacketsPartIX 3.9 | yes | yes | (c) Vocabulary; (e) the response table theorem |
| 1.5, 2.8 | PressureLawsAndTaggedPacketsPartIX 4.10 | yes | yes | (a) Supply; (b) Upshot; (e) targetWidth(special) = v_d + L·Cg if soft and not special, v_d + L·e^(−g) otherwise |
| 2.8 | PressureLawsAndTaggedPacketsPartIX 4.11 | yes | yes | (d) the lane of the perturbation gate |
| 3.10 | PressureLawsAndTaggedPacketsPartIV 4.8 | yes (design branch of Part IV) | yes | (b)–(c) tilings of x ↦ (har_σ(x))_σ and r_K; (c) the box counts with the bound Σ_σ w_σ − n_K·R_K/2 that step 2 of 3.10(f) uses |

Following Part XI's design, the clause label is corrected in four places: 1.1(d)(v) route, the status of 1.1, Scope, and the contract of Part XI ("1.2(d)" → "1.2(d)(iii)"). The finite interpolation that the route of 1.1(d)(ii) proves is now attributed to its owner, PressureLawsAndTaggedPacketsPartXI 1.2(d)(ii). The proof stays as the route. Scope no longer says this roadmap owns finite interpolation "in the route", and the contract of Part XI lists (d)(ii). No section id changes and no edge is added, since 1.1 already needed PressureLawsAndTaggedPacketsPartXI 1.2.

For the intake: insert PressureLawsAndTaggedPacketsPartX after the last of Parts III, IV, V, VI, VII, IX and XI, whatever the dependency check prints while those designs are outside the order.

## F02 (P2) — applied

Route of 2.7(f), split: "with the fee bound of the library at cost e^(−g)" → the route now does the following.
- It defines δ = e^(−32g) and price(r) = log(2⌊r⌋ + 1).
- It gives the fresh desk: Grading's first clause and its merge clause (PressureLawsAndTaggedPackets §2.3) yield the first four clauses of Step(x, ·, pr₂, −price(e^(8g))).
- It gives the two barrier costs, fee(t + δ)·price(e^(8g)) and fee(−t + δ)·price(e^g + e^(8g)).
- It says how the first barrier passes along the second carry, and how the first four clauses compose.
- It states the *split bound* `−price(e^(8g)) + fee(t + δ)·price(e^(8g)) + fee(−t + δ)·price(e^g + e^(8g)) ≤ e^(−g)` for g ≥ 1 and all real t, with its three-line proof.

Locators of 2.7: added SH/Realize/Pad.lean (Pad.split_cost and its lemmas), SH/Realize/Fee.lean (Barrier.fee, Barrier.lipschitz, Barrier.both, Barrier.buy) and SH/Realize/Debit.lean (Debit.post, Debit.fresh). 2.7's `*Needs:*`, its Dependencies and the plan add PressureLawsAndTaggedPackets §1.7, because the composition of dominance is used. A Check pins the bound at g = 1; the plan carries the same test. The status stays T1, which is now true. The review's alternative was to mark (f) as T2.

Evidence (OAI26lib at 25d68c0, read through the sources service):
- **Pad.lean.** `Pad.split_cost` states exactly this inequality (OAI26lib Sharp/Realize/Pad.lean, extraction lines 82–100). Its proof uses `Pad.grow`, price(r + s) ≤ price(s) + 4r/s for r, s ≥ 1 (lines 67–72), and `Pad.upper`, price(e^g) ≤ g + 2 for g ≥ 1 (lines 62–65).
- **Fee.lean.** It uses `Barrier.both`, fee(t + d) + fee(−t + d) ≤ 1 + 2d (Fee.lean lines 57–61), where fee(t) = (1 + t/√(t² + 1))/2 (line 28).
- **Moves.lean.** `split` composes `Debit.fresh`, two `Barrier.buy` and `Pad.split_cost` in that order (Moves.lean lines 31–42).
- **Debit.lean.** `Debit.fresh` has cost −log #γ (Debit.lean lines 68–90).

The route uses the sharper fee′ ≤ 1/2, so the sum of the two fees is at most 1 + δ. The library's Lipschitz constant 1 gives 1 + 2δ. Both close the bound.

The same pattern was searched across the README: a T1 route that leans on an unstated bound "of the library". No other occurrence was found. The ground move's costs are explicit: fee(−T) ≤ 1/T, and the costs halve from c/2. The compact move's bound belongs to PressureLawsAndTaggedPacketsPartV 3.7(b), not to this roadmap.

## Small corrections and format notes

All four were applied. None is disputed, so none needs a section of its own; they are listed here for the reviewer.
- **C01, applied.** The 2.8 locator now cites "Encoding the initial digits" as pp. 259–260. The same change is made in References and in `sources.toml` (locator of OAI26RHE). The paragraph opens on p. 259 (OAI26RHE line 13246), and the sentence on revealing the output is on p. 260, whose running head is printed at line 13270 (sentence at line 13274).
- **C02, applied.** The 3.10 locator now reads "PL/Roster.lean (overhead), PL/Widths.lean (wpre, z, v)", and the plan's 3.10 locator matches. `overhead A H = 1 + H·(1000·H·(A·H))·(3000·A) + H` is declared in Roster.lean (extraction lines 20–22); Widths.lean declares wpre, z and v (lines 23–25).
- **C03, applied.** The `*Needs:*` line of 4.11 is now "§§1.4, 2.7, 2.8, 3.9 and 3.10; …", and the same change is made in Dependencies and in the plan's prerequisites. Step 3 of 4.11(a) concludes Localized(S, π), which is defined in 1.4. The filed text lists its §4 there too. This adds no cycle, since 1.4 needs only 1.1 and suppliers.
- **N01, applied.**
  - Numbering: "The filed text of this roadmap numbers its sections …" → "The other parts of the family cite the sections of this roadmap as §1–§11; here the minor id is that number". The table column "Filed" → "Cited as".
  - "The filed clause labels are kept. The added clauses are …" → "The clause labels follow the same numbering; … have no counterpart in it."
  - Letters: "the filings of Parts V, VII and IX and the library write it ϖ" → "the library and other parts of the family write it ϖ".
  - 3.9: "(the filings of the gate calculus call it …)" → "(elsewhere in the family written Bound(z, w, x))".
  - Status lines: "written here" is gone from 1.4 ("T1, the clauses at every prime included"), 3.9 ("T1, (a′), (a″) and (f′) included"), 3.10 ("(a)–(e), (a′), (b′), (d′) and (e′) T1") and 4.11 ("(c′) likewise").
  - Downstream consumers: the sentence "The consumers below are planned, …" is deleted.
  - Afterwards the README contains no "filed", "filing", "written here" or "planned".

## Adversarial pass on the changed text

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| Split bound (2.7(f) route) | g = 1 and t ∈ {0, ±3, ±10⁶}; g = 1.5 and 2 | g = 1: left side 0.000503 (t = 0), 0.000980 (t = −3), 0.0000258 (t = 3), 0.001006 (t = −10⁶), ≈ 0 (t = 10⁶); route bound δ(8g + 2) + 4e^(−7g) = 0.0036475; e^(−1) = 0.367879. g = 2: left side ≤ 7.9·10^(−7) against bound 3.3·10^(−6) and e^(−2) = 0.1353 | holds; the route's bound dominates every value | stated in route |
| Limits in t | t → +∞; t → −∞ | +∞: fee(t + δ) → 1 and fee(−t + δ) → 0, so the left side → −P + P = 0. −∞: the left side → price(e^g + e^(8g)) − price(e^(8g)) ≤ 4e^(−7g); at g = 1, 0.001006 ≤ 0.003648 | holds | none |
| fee laws | s = 0; general s | fee(0) = 1/2; fee(s) + fee(−s) = 1; d/ds of s(s² + 1)^(−1/2) is (s² + 1)^(−3/2), so fee′(0) = 1/2 is the maximum; \|s\|/√(s² + 1) < 1 gives 0 < fee < 1 | holds | none |
| price(r + s) ≤ price(s) + 4r/s | r = s = 1; r = 1, s = 1.5; r = 1, s = 1.9 | price(2) = log 5 = 1.609 ≤ log 3 + 4 = 5.10; price(2.5) = log 5 = 1.609 ≤ log 3 + 2.667 = 3.77; ⌊2.9⌋ − ⌊1.9⌋ = 1 ≤ 2r = 2; 2⌊1.9⌋ + 1 = 3 ≥ 1.9 | holds | none |
| price(e^(8g)) ≤ 8g + 2 | g = 1 | log 5961 = 8.693 ≤ 10; 2⌊r⌋ + 1 ≤ 3r at r = 1 (3 ≤ 3) and r = 1.99 (3 ≤ 5.97) | holds | none |
| Range of the difference | g = 1 | ⌊e⌋ + ⌊e^8⌋ = 2 + 2980 = 2982 ≤ ⌊e + e^8⌋ = 2983, so f(a) − u lies in Pad(e^g + e^(8g)) | holds | none |
| Fresh desk sign | e_y = e_p + e_x with e_p = price(e^(8g)) | loss e_x − e_y = −price(e^(8g)) ≤ cost; liquid_y(t∘pr₂) ≤ ht_p + liquid_x(t) = liquid_x(t) | negative cost, as stated | none |
| Wrong variant: no fresh credit | g = 1, t = 0 | fee(δ)·(8.69299 + 8.69400) ≈ 8.6935 > e^(−1) | the variant fails; recorded as a Check | Check added |
| Opposite slopes in the frozen clause | a = t + δ, b = −t + δ | −b = t − δ < t + δ = a, as δ > 0; 1.1(d)(iv) applies | holds | none |
| Barrier carried to the last desk | Carries(q, id; y, id) of the second purchase | Carries (PressureLawsAndTaggedPackets §1.5) sends proj(l∘id) = 0 to proj′(l∘id) = 0 on bounded cells, with l = g∘pr₁ | holds | none |
| PressureLawsAndTaggedPacketsPartXI 1.2(d)(iii) at 1.1(d)(v) | g = coord_i ∘ f | integer-valued; proj_(F,U)(g) = 0 for every frame and positive cell; distinct values of f differ in some coordinate, which separates them | the hypotheses match | clause label |
| PressureLawsAndTaggedPacketsPartXI 1.2(d)(ii) at 1.1(d)(ii) | k = K, M = still functions | M is a K-subalgebra by 1.1(d)(i); α is finite | the hypotheses match; its Check (ℤ against ℚ) agrees with 1.1's Check | citation |
| 4.11 needs 1.4 | section graph | 1.4 needs 1.1 and suppliers only; section check 0 findings | no cycle | C03 |
| overhead | A = H = 1 | 1 + 1·(1000·1·1)·3000 + 1 = 3000002 = 1 + 3·10⁶·1·1 + 1 | equals 1 + 3·10⁶A²H³ + H | C02 |

## Checks

Dependency check (`gate --candidate … --order board/merge-order/ORDER.txt`), on the edited README:

    candidate: PressureLawsAndTaggedPacketsPartX is not in the merge order yet; checked as if placed after PressureLawsAndTaggedPackets (the intake inserts it when its design is accepted)
    depcheck: 93 roadmaps, 389 edges, 0 problem(s)

There is no UPWARD and no CYCLE line. The review's run had 91 roadmaps and 374 edges, and the index has grown since. On this checkout the count was 389 before my edits and 389 after.

Section check (`gate --sections …`), on the edited README:

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPackets (#7656 at 4300cfd)
    sections: 0 finding(s) against 52e73cb379dd (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

For F01 only, scratch runs that are not the official check:
- signed copy, section check: 58 UNRESOLVED;
- signed copy, depcheck on this checkout's order: placed after PressureLawsAndTaggedPackets, 389 edges;
- bare README and signed copy, depcheck on the board's current order: placed after PressureLawsAndTaggedPacketsPartIX, 392 edges, 0 problems.

`roadmaps resolve` on the edited README: no cross-roadmap citation and no Lean name found nowhere.

A design has no `Suggested.lean`, so nothing was elaborated.

## For the maintainer

- **Merge order.** PressureLawsAndTaggedPacketsPartX must follow Parts III, IV, V, VI, VII, IX and XI. The board's main already places XI and IX after PressureLawsAndTaggedPackets. Parts III–VII are still under design review.
- **Sources.** Seven library files were read through the sources service into scratch manifests: Sharp/Realize/{Pad, Fee, Debit, Moves, Barrier}.lean and Sharp/Payload/{Roster, Widths}.lean. They are the same work as OAI26lib, so no new key was made: only the OAI26lib locator in `sources.toml` gained Pad, Fee and Debit. No `needs-references.toml` was written.
- **Ownership against open work.** Finite interpolation over a field is owned by PressureLawsAndTaggedPacketsPartXI 1.2(d)(ii) and is now cited. No other ownership changed.
- **Names other roadmaps cite.** No section id and no clause label of this roadmap changed.

## Beyond the filed text

- The route of the split move now carries the split bound and its proof (2.7(f), an added clause).
- A Check pins the split bound at g = 1, and the Examples of Layer 2 name it.
- The route of 1.1(d)(ii) now cites PressureLawsAndTaggedPacketsPartXI 1.2(d)(ii) for finite interpolation (1.1(d) is an added clause).

## Doubts about the filed text

None.

## Filed text

| Filed section | Where | Row |
| --- | --- | --- |
| §1 | 1.1 | same. Changed only in the added clause 1.1(d): the Part XI clause labels and the status line |
| §4 | 1.4 | same. The status line is reworded (N01) |
| §7 | 2.7 | same. The route of the added clause (f), the locators and `*Needs:*` (PressureLawsAndTaggedPackets §1.7) changed (F02) |
| §8 | 2.8 | same. The page locator is now pp. 259–260 (C01) |
| §9 | 3.9 | same. The status line and the Bound parenthetical are reworded (N01) |
| §10 | 3.10 | same. Locator of overhead (C02) and status line (N01) |
| §11 | 4.11 | same. `*Needs:*` now lists 1.4, as the filed Needs list its §4 (C03); status line (N01) |
