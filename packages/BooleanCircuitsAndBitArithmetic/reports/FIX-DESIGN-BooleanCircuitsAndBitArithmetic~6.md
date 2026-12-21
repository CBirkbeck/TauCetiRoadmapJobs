# FIX-DESIGN-BooleanCircuitsAndBitArithmetic~6: repair of the design review, round 6

Files changed:

- `packages/BooleanCircuitsAndBitArithmetic/design/README.md`;
- `packages/BooleanCircuitsAndBitArithmetic/design/plan.json`;
- `packages/BooleanCircuitsAndBitArithmetic/sources.toml`, OAI26lib entry only.

The review has two findings, F01 and F02, and no small corrections or format notes. Its tables call
them R01 and R02; this report uses F01 and F02. Both hold and both are applied. The section "For the
human reviewers" lists no finding, and nothing changed because of it.

## F01 (P2) — applied

I read the eleven filed OAI26lib files the design had not cited. Each is now cited beside its
target, by file and declaration, with its form:

- Wire/Deck: 1.2, 1.5. DSLRealize: 3.1. Diag/Program: 3.2.
- Wire/Int: 4.3. Stamp/Series: 4.4.
- DSLArithmetic: 5.1, 5.2, 6.3. Wire/Nat: 5.1–5.3. Wire/Arith: 6.1, 6.2.
- Wire/Bus: 7.2, 7.3. Sort/Pass: 8.4. HostCargo: 10.2.

## F02 (P2) — applied

§3.1 gains a Check. If a gate could read itself, v = ¬v has no solution (0 ≠ 1, 1 ≠ 0), and v = v
has two solutions, 0 and 1. The circuits of 1.1 exclude both. Layer 3's Examples names the Check,
and plan.json 3.1 gains a `non-example` test.

## Evidence for F01

**Reading.** Every file was read through the sources service. The files are below
lean/OAI/NumberTheory of openai/math at main.

- Ten files came as raw text. DSLRealize.lean was refused as raw text ("unrecognised file, not a
  document"), so I read it from its github.com blob page at main.
- The OAI26lib `version_note` records each file by a 12-hex-digit prefix of its SHA-256.
- The filed line numbers match the files at main to within a line.
- In the README, a source is cited by file and declaration, as its Sources convention already says,
  in plain type: none of these names is backticked.

The table gives what each declaration states (extraction line = file line + 4) and where it is now
cited.

| filed § | file (declarations, file lines) | what it states | README |
|---|---|---|---|
| 1 | HeckeWeil/Flats/Wire/Deck.lean (Op 31, Makes 38, Cost 202, Gates 206) | Steps are binary Boolean functions, or "moves" (a move is unused when the move set is empty). Constants are free. Gates f k = Cost (Deck.own α) f k derives the code bits of f from the argument's, i.e. a B₂ circuit computing f on codes | 1.5 |
| 2 | same file (Makes.input 58, Makes.weaken 71, Makes.output 74, Makes.restrict 79) | The input set may be replaced by any U with S ⊆ U ∪ constants, and the output set by any U ⊆ T ∪ constants, at the same cost | 1.2 (source substitution and output selection) |
| 3 | Transcendence/Tensor/Diagonal/DSLRealize.lean (WirePlan 40–46, Makes.realize 153) | k equations over max(4, w) arguments taken from constants, inputs and any unknown (`arg : Fin k → Fin (max 4 w) → Ref I k`). Uniqueness is the field `trace_iff`. A derivation yields such a plan | 3.1 |
| 3 | HeckeWeil/Flats/Diag/Program.lean (Eqn 17, Sat 20, program 43) | From `Gates f k` and `width α + (n + k) ≤ card V`, one binary equation per v ∈ V, with Σ_{Sat d} w(D d) = Σ_x w(f x) for `w : α → ℚ` | 3.2 |
| 4 | HeckeWeil/Flats/Stamp/Series.lean (exists_digits 22) | Some f : Fin (m+1) → SignType with Σ 2^j f j = x, when `Coeff m x`; its proof uses only that x is an integer with abs ≤ 2^m (`h.whole`, `h.bound`) | 4.4 |
| 4 | HeckeWeil/Flats/Wire/Int.lean (Signed 164, Signed.equiv 172) | x ↦ x + m, an equivalence onto Fin (2m + 1) | 4.3 |
| 5 | Transcendence/Tensor/Diagonal/DSLArithmetic.lean (Low.add_carry 116, Low.sub 144) | The n low bits of x + y + c cost 2n steps (parity and carry, `map₃`); those of x − y cost 3n | 5.1, 5.2 |
| 5 | HeckeWeil/Flats/Wire/Nat.lean (ALU.add_cost 147, ALU.sub_cost 169, Cost.ltN 209) | 16n binary gates. ALU.sub returns (x < y + b, x − (y + b)) with ℕ truncation | 5.1, 5.2, 5.3 |
| 6 | DSLArithmetic.lean (Low.mul 154) | The n low bits of x·y in 3n² steps | 6.3 |
| 6 | HeckeWeil/Flats/Wire/Arith.lean (Cost.mulNat 49, Cost.qrNat 94) | span x · shield 2048 · (1 + span x + span y); qrNat has shield 65536 and ℕ's x/0 = 0, x % 0 = x | 6.1, 6.2 |
| 7 | HeckeWeil/Flats/Wire/Bus.lean (Valid 21, Ready 30, instances 96, 168, 213) | Validity costs at most 1024·width. Ready is closed under products and Option; the Option code sends ⊥ to all zeros and puts flag 1 on elements | 7.2, 7.3 |
| 8 | HeckeWeil/Flats/Sort/Pass.lean (Pass 33, network 340, length_network 344, sorted 368) | Each layer is an XOR mask plus an index bit. `pivot h true` has the all-ones mask, i.e. the reversal, so this is the mirror form. Its length is at most h² (the true length is h(h+1)/2). It sorts for any key into a linear order | 8.4 |
| 10 | Transcendence/Tensor/Diagonal/HostCargo.lean (Step 145, steps_iff 240) | On a monotone array: the recurrence resets when Cut holds, and at a cut the previous position is tested (prev 0 is the last position). This holds iff z is the running sum and every address total is at most its limit | 10.2 |

**Same pattern elsewhere.** Two more filed locators were absent and are restored:

- Sort/Reorder.lean line 15, `reorder` (data ∘ `Tuple.sort` keys), is now cited at 9.2.
- Shared/Batcher.lean line 118, `sort_map` (monotone maps commute), is now cited at 8.4.

The other filed locators were already cited:

- DSL.lean 42–52, 63, 91, 149, 174–214: at 1.1, 1.5, 4.2, 7.2, 7.3;
- Batcher.lean 85–94, 348: at 8.3, 8.4;
- Reorder 86–100, 150: at 9.1, 9.2;
- Batch.lean 13, 117, 143: at 10.1;
- LoadTag.lean 189: at 10.4.

**Mirrored files.**

- References: the [OAI26lib] entry lists every cited file.
- plan.json: the `locator.where` of 1.2, 1.5, 3.1, 3.2, 4.3, 4.4, 5.1–5.3, 6.1–6.3, 7.2, 7.3, 8.4,
  9.2 and 10.2 names the same declarations.
- sources.toml: the OAI26lib entry's `locator` and `cited_for` are extended (now 24 sections), and
  its `version_note` lists SHA-256 prefixes of the files and says that DSLRealize was read from
  the blob page.

## Evidence for F02, and the same pattern

The filed §3 Check reads "For v_1 = ¬v_1 there is no solution and for v_1 = v_1 two". The Check now
stands under 3.1. Its route, induction on k, is where the earlier-gate condition is used.

**Same pattern: filed Checks that the design dropped.** I compared every filed Check with the
README.

- **Restored:**
  - §11's negative control, as a 2.5 Check: at n = 1 and n = 2, 2^n/(2n) = 1 = L(n), so no f
    exceeds the bound. plan.json 2.5 gains a `degenerate` test, and Layer 2 Examples names the
    Check.
  - §4's boundary, as a 4.4 Check: z = −2^m gives d_m = −1 and all lower digits 0. I added the
    mirror case z = 2^m. plan.json 4.4 gains a test, and Layer 4 Examples names the Check.
- **Already carried:**
  - §1 is carried by the 1.1 bullet (C = 0 iff every output is a source) and the 2.1 Check against
    3·2^(n−1) − 2.
  - §2's majority example is carried at 2.3.
  - §3's ∧ clauses and the Tseitin and Savage comparisons are carried at 3.3.
  - §9's case N = 1 is S(0) = 0 in 9.3.
- **Not restored:** the other filed Checks are formula values at small sizes or reports of
  exhaustive runs: §5 at n = 4; §6(b) at n = 2, 3, 4; §7 (a) and (vi); §8(a) at w ≤ 5; the §§9–10
  runs. A Check that only re-evaluates a stated count tests nothing in the README. §6(a) and §8's
  network counts are already Checks at 6.1, 8.4 and 8.5.

## Adversarial pass on the added and changed statements

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 3.1 Check: self-reference | v = ¬v at v = 0, 1; v = v at v = 0, 1 | ¬0 = 1 ≠ 0 and ¬1 = 0 ≠ 1, so 0 solutions; 0 = 0 and 1 = 1, so 2 solutions; acyclic uniqueness gives 1 | true; both directions of uniqueness fail | Check added |
| 3.1 locator: WirePlan | k = 1, `arg 0 0` = unknown 0, op = ¬ | No t satisfies t₀ = ¬t₀, so `trace_iff` cannot hold and no such WirePlan exists | consistent with "uniqueness is a field; no order on the unknowns" | wording |
| 2.5 Check: n = 1, 2 | n = 1, 2, 3 | 2/2 = 1 and 4/4 = 1, with L(1) = L(2) = 1, so no f has C > 1; at n = 3, 8/6 ≈ 1.33 and majority has C = 4 | fails at n = 1, 2 as stated; n ≥ 6 is not contradicted | Check added |
| 4.4 Check: ends of (i) | m = 0, z = ±1; m = 2, z = ±4 and z = −1 | z = ±1 gives d₀ = ±1. ⌊−4/4⌋ = −1 with r = 0 gives (0, 0, −1), value −4; z = 4 gives (0, 0, 1). z = −1 gives d₂ = −1 and r = 3, so (1, 1, −1): 1 + 2 − 4 = −1 | true; d_m = −1 is not special to the endpoint, so the Check claims only the endpoints | Check added |
| 1.2 locator: Makes.input/output | S = {a}, U = {a, b}; T = {t, a}, U′ = {t} | S ⊆ U ∪ const, so cost k is kept; U′ ⊆ T ∪ const, so cost k is kept | matches the substitution of sources and the selection of outputs | wording |
| 1.5 locator: Gates | f = ¬ on Bool (one pin); f on Fin 3 coded by two bits | Gates ¬ 1 is one gate; for Fin 3 the word 11 is no code, and the derivation fixes nothing there | "computes f on the codes" is the right reading (partial correctness) | wording |
| 3.2 locator: program | f = id on 1 bit, k = 0, width 1 | Needs card V ≥ 1 + 1 + 0 = 2; the sum over satisfying d is w(0) + w(1) = Σ_x w(f x) | form over B₂ with values in ℚ | wording |
| 4.3 locator: Signed.equiv | m = 2 | −2, …, 2 map to 0, …, 4 in Fin 5, the same as the 4.3 Check (num 0, …, 4) | same code, no length statement | wording |
| 5.1 locator | n = 1 | Low.add_carry uses 2 steps over B₃, against the README's 2n = 2 over B_r (r ≥ 3); ALU.add_cost uses 16, against 5n − 3 = 2 | constants differ, as stated | wording |
| 5.2 locator: ALU.sub | n = 2, x = 1, y = 2, c = 0 | Borrow [1 < 2] = 1, truncated difference 0; the README's difference mod 4 is 3 | forms differ; "truncated at 0" stated | wording |
| 6.2 locator: Cost.qrNat | x = 2, d = 0 | ℕ gives (0, 2), as the masked second circuit does; restoring gives (3, 2) | "a form of the second circuit" is right | wording |
| 6.3 locator: Low.mul | n = 2, x = y = −1 | (−1)(−1) = 1 has low bits (1, 0), as in the 6.3 Check | agrees | wording |
| 7.3 locator: Bus Option | w = 2 | ⊥ ↦ 000 and a ↦ (1, e(a)); the README code is (0, e(y)), with ⊥ ↦ (1, 0, 0) | the flag is complemented, as stated | wording |
| 8.4 locator: Pass network | h = 1, 2 | network 1 has 1 layer; network 2 has lift + pivot 1 true + lift(merge 1), so 3 = h(h+1)/2 ≤ 4 = h². The mask 11 pairs (0, 3) and (1, 2): the mirror first stage | mirror form; bound ≤ h² as stated | wording |
| 10.2 locator: steps_iff | keys (0, 0, 1), amounts (2, 3, 7), limits 5, 7 | Running sums (2, 5, 7). At i = 0 the cut tests position 2: 7 ≤ 7. At i = 2 the cut tests position 1: 5 ≤ 5 | agrees with the 10.2 Check; the end tests sit at the next position, cyclically | wording |

None of these statements changed: the new text only cites forms in a source. No Check or worked
example of the roadmap uses a changed object, so nothing was recomputed beyond these rows.

## Checks run

Dependency check (`gate --candidate … --only BooleanCircuitsAndBitArithmetic --order … --content …`),
exit 0:

    candidate: BooleanCircuitsAndBitArithmetic is not in the merge order yet; checked as if placed after RealizationAndSimpleMindedCollections (the intake inserts it when its design is accepted)
    depcheck: 66 roadmaps, 232 edges, 0 problem(s)

Section check (`gate --sections … --name BooleanCircuitsAndBitArithmetic --content …`), exit 0:

    sections: 0 finding(s) against c1c913c51960 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

Neither check printed an UPWARD, CYCLE, UNRESOLVED, HELD, NO-NEEDS or UNSECTIONED line.

Other checks:

- `validate_plan`: `[]`. Design summary: 10 layers, 45 targets, 65 tests (3 added this round).
  It also reports 1 gap, the bitonic record, which local §§8.3–8.4 settle and which is unchanged.
- `sources check sources.toml`: 0 problems.
- Worker check on sources.toml: it refused the OAI26lib `locator` (1205 characters) and
  `version_note` (2162 characters), because a field over 1000 characters reads as a passage.
  - Change: the locator groups the same files and declarations under shared path prefixes (961
    characters). The version_note gives 12-hex-digit SHA-256 prefixes in place of full hashes (946
    characters).
  - Nothing else changed.
  - Rerun on the repaired file, with the worker's `manifest_text_problems`: `[]`. `sources check`:
    0 problems.
- `roadmaps resolve` on the README:
  - cross-roadmap citations found nowhere: none;
  - Lean names found nowhere: none.
- New backticked names in the diff: `Tuple.sort` (Mathlib, already cited), and `BitVec.toInt_mul`,
  which moved only because a line was rewrapped. The new lines contain no machine paths, no line
  locators of an extraction, and no LaTeX.

This is the design stage, so there is no `Suggested.lean`: nothing was elaborated, and no `#check`
was run.

**Sources.** I fetched the eleven files into a scratch manifest, not the package manifest. Their
hashes went into the existing OAI26lib entry, so no new key was made. Three helper files were read
only to understand the cited declarations, and none is cited: Stamp/Lattice.lean and
Stamp/Block.lean (looking for `Coeff`), and Oom.lean (looking for `shield`). No
`needs-references.toml` was written: the one failed raw fetch was read from its blob page instead.
I found no suspicious text in any file read.

## For the maintainer

- No id, heading or Lean name of this roadmap changed, so no other roadmap's citation is affected.
- The OAI26lib manifest entry now covers 17 files of openai/math at main. They are cited only as
  forms of statements, as the README's Sources convention says.

## Filed text

| filed section | where in the roadmap | status |
|---|---|---|
| §1 (Lean: TD/DSL.lean, HF/Wire/Deck.lean) | 1.1, 1.5 | same statements. The Deck.lean attribution is restored at 1.5 by declaration (Op, Makes, Cost, Gates), with the form stated |
| §2 (Lean: HF/Wire/Deck.lean 48–80) | 1.2 | same statements. The attribution is restored at 1.2 (Makes.input, Makes.output, Makes.weaken, Makes.restrict) |
| §3 (Lean: DSLRealize, Diag/Program; Check on self-reference) | 3.1, 3.2 | same statements. The attributions are restored at 3.1 and 3.2, and the filed self-reference Check is restored under 3.1 |
| §4 (Lean: Stamp/Series, Wire/Int; Check z = −2^m) | 4.3, 4.4 | same statements. The attributions are restored, and the filed Check is restored under 4.4 |
| §5 (Lean: DSLArithmetic, Wire/Nat) | 5.1–5.3 | same statements; attributions restored |
| §6 (Lean: DSLArithmetic, Wire/Arith) | 6.1–6.3 | same statements; attributions restored |
| §7 (Lean: Wire/Bus) | 7.2, 7.3 | same statements; attributions restored |
| §8 (Lean: Shared/Batcher 118, Sort/Pass) | 8.4 | same statements; sort_map and the Sort/Pass attribution restored |
| §9 (Lean: Sort/Reorder 15) | 9.2 | same statement; reorder added beside Gates.reorder_wire |
| §10 (Lean: HostCargo) | 10.2 | same statement; attribution restored |
| §11 (Check: failure at n = 1, 2) | 2.5 | same statement; the filed Check is restored |

## Beyond the filed text

- In the 4.4 Check, the mirror case z = 2^m (d_m = 1, all other digits 0).
- Each restored attribution says how its form differs from the README's statement. Examples: the
  WirePlan uniqueness is a field; ALU.sub_cost truncates; Cost.qrNat follows ℕ's convention at
  d = 0; the Bus Option flag is complemented; Sort/Pass bounds the layers by h²; HostCargo makes its
  end-of-run tests cyclically at the next position.

## Doubts about the filed text

- §1(c): the filed gloss "Gates f k says C_(B₂)(f) ≤ k in the chosen bit codes" is slightly looser
  than the declaration. Gates f k gives a circuit with at most k binary gates that computes f on the
  codes of its arguments; on words that are not codes it is unconstrained. The README states it that
  way. The status, that the file proves a form, stays.
- §6: Wire/Arith.lean writes the constants as `shield 2048` and `shield 65536`. I did not open the
  definition of `shield`: it is in none of Oom.lean, Wire/Nat.lean or Wire/Arith.lean. The README
  says "the file writes the constant c as 2048", not that c equals 2048.
- §4: exists_digits assumes `Coeff m x`, whose definition I did not open (it is in neither
  Stamp/Lattice.lean nor Stamp/Block.lean). The README describes it by what the proof uses: x is an
  integer with |x| ≤ 2^m (`h.whole`, `h.bound`).
