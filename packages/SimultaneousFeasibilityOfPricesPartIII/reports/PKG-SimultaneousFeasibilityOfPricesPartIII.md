# PKG-SimultaneousFeasibilityOfPricesPartIII

The package expands the accepted design (`design/README.md`, accepted with 0 findings) into `packages/SimultaneousFeasibilityOfPricesPartIII/README.md`, `Suggested.lean`, `metadata.toml` and `additions.json`, and updates `sources.toml`. `design/plan.json` is unchanged: its `gaps` list is empty, so there is no supplier addition and no entry to remove. The README keeps every section (1.1–5.15), every clause label, every Check and every worked example of the design, with the ids the family cites (§n = minor id n). Its changes are the four small corrections of the accepting review and one more needs entry found by the same scan (below).

## Headline theorems

| headline | README | Lean |
| --- | --- | --- |
| The twelve laws at a state: if D is ready, the wallet of every state satisfies Sound(extra of D); for every D the empty stage is a state with ink 0 and spent ht(y), which is 0 when D is ready | 5.15(a)–(c) | not statable at the pins: it needs palettes, wallets and the twelve laws (SimultaneousFeasibilityOfPrices §§1.6, 3.11, 3.12) and the traces, prices and entropy at a foot (ActivationOfProjectedProducts §§3.6–3.8, 4.11) that expeditions, stages and wallets are built on |
| Soundness under every supply: D ready, S a state, S opens T ⇒ T sound | 3.10 | not statable: it needs traces, steps, start traces and prices (ActivationOfProjectedProducts §§3.6–4.11), seats and permutations of roots (§5.12), the wallet catalog and its ports (SimultaneousFeasibilityOfPrices §3.11) |
| The reverse estimate for every working machine: H_τ(G; x) ≤ H_(τ+{f})(G + f; T(f, α, x)) + ψ + 6φ | 4.13(f)(ii) (ready form 4.13(b)) | not statable: it needs environments, stations, seats (ActivationOfProjectedProducts §§1.1, 1.2, 5.12), appending and liveness (§3.8), H at a foot (§4.11), the shapes of a grid (SimultaneousFeasibilityOfPrices §1.1) |
| The triangle: H_τ(G; x − x′) ≤ H_τ(G; z − x) + H_τ(G; z − x′) + p_τ(A + z@(−1)) | 4.13(c) | not statable: it needs tests with depths (PressureLawsAndTaggedPackets §1.6), traces, cold prices and feet (ActivationOfProjectedProducts §§3.6, 3.7), liveness (§3.8), H at a foot (§4.11) |

Neither pinned library has a trace, a limiting price of a test on a trace, or a palette or wallet in this sense. Searched at the pins: `trampoline`, `structure Expedition` and `thaw` have no hit in Mathlib or Tau Ceti. Stating these headlines would mean encoding the definitions of the two base roadmaps (APP Layers 1–5, SFP Layers 1–3) in the Lean file. The brief forbids that kind of long ad hoc encoding, so `Suggested.lean` states nothing. Its module docstring names the four headlines and what each lacks. It has one import, `Mathlib.Algebra.BigOperators.Expect` (`Finset.expect`, the mean in Pay), because the gate refuses a module file with no import line.

## What the README could not support; notions moved down; duplication removals

- Could not support: nothing. Every statement of the design is carried.
- Notions moved down from later roadmaps: none. No section cites a roadmap later in the merge order. SimultaneousFeasibilityOfPricesPartII/IV and SimultaneousArithmeticRealizationPartII/IV/V appear only as consumers and in Boundaries.
- Duplication removals: none. The sweep checked, by object:
  - `roadmaps grep` over main and the open heads: "trampoline" and "relabelled trace" have no match. "expedition" appears only in SimultaneousFeasibilityOfPricesPartII (#8496 head 2c424ca). Its Scope leaves "the expeditions, their stages and laws, and readiness of an expedition" to this roadmap. Its own "readiness" (its 2.5, d-ready states) is a different object. "reverse estimate" and "translator" occur only as unrelated homonyms (HabiroCohomologyFoundations, NoncommutativeIntegration, MeanCurvatureFlowDictionary and others).
  - Mathlib at the pin: `Equiv.Perm.exists_extending_pair` (Mathlib/Logic/Equiv/Fintype.lean:156) and `Finset.expect` (Mathlib/Algebra/BigOperators/Expect.lean) are cited, not restated. Mathlib's Ruzsa triangle inequality for finsets (`ruzsa_triangle_inequality_div_div_div`, Mathlib/Combinatorics/Additive/PluenneckeRuzsa.lean:54) is about cardinalities of sets, not prices. 4.13(c) is compared only with the entropy form.
  - Ownership against open pull requests was checked through the tools for the 123 listed roadmaps and the closest ones in `scratch/overlaps.md`: SimultaneousFeasibilityOfPricesPartII, ActivationOfProjectedProductsPartV, PressureLawsAndTaggedPacketsPartIV, PartII and PartV. Nothing is owned twice.

## Supplier additions

None. The plan declares no `gaps`. No statement was found missing at this stage. `additions.json` is `{"additions": []}`.

## The accepting review's notes

- **C01, applied in the README.** `SimultaneousFeasibilityOfPrices 1.21` was added to the Needs line of 5.15 and to its Dependencies sentence. The local-core step of the 5.15 route now says that the stitching hypothesis of LocalCore is that of SimultaneousFeasibilityOfPrices §1.21, and that it pulls back along the read of a draw (its clause (b)) to stitching of films. That class is ActivationOfProjectedProducts §2.3(d), with the same generators and closure rules (both designs read). The letter-calculus convention, the scope list and the contract list gained §1.21 too. The plan was not edited (the brief keeps it as an input), so the plan's prerequisites of 5.15 lack this one entry.
- **C02, applied.** The Classification of 4.13, the scope sentence and the "Compared only" entry now cite the first statement of the section *Entropy of products of independent labels in groups*, which PressureLawsAndTaggedPacketsPartV adds at the end of EntropyAndSourceCoding Layer 1. The citation names its particular case, written multiplicatively with Y for Z. The section is cited by title, not by the id §1.4 it has at that head (#8425 aa68aba), because the EntropyProfilesAndGaussianModels pull request also adds a 1.4 there, so the id can still move.
- **C03, applied by adding to the Needs lines.** A scan of every section's body against its Needs line confirmed the five Check citations of the review and found two more. Each section's Needs line and Dependencies sentence now carries what it uses:
  - 1.2 gains ActivationOfProjectedProducts 4.10;
  - 2.4, 2.7 and 3.8 gain ActivationOfProjectedProducts 4.9;
  - 5.14 gains ActivationOfProjectedProducts 3.7;
  - 4.11 gains SimultaneousFeasibilityOfPrices 2.9 and 3.11 (the two found by the scan, used by its junk-value Check).
  After the edits the scan reports no citation outside a Needs line that is missing from it, for both bases and for this roadmap's own ids.
- **C04, applied.** §2.8 was dropped from the scope's list of SimultaneousFeasibilityOfPrices sections; nothing cites it.
- **N01, kept as the review says.** Both bases are still board designs: ActivationOfProjectedProducts at #44388 (head 103f10e), SimultaneousFeasibilityOfPrices at #44417 (head ccc271d). Neither has a content pull request (`roadmaps list`, rerun). So their citations on Needs lines and in Dependencies paragraphs stay in the unsigned form `ActivationOfProjectedProducts 3.8`. The signed form gives UNRESOLVED lines that block the package.

## Supplier citations resolved

Every id and clause letter cited from the two bases was matched mechanically against their design READMEs at the heads named above. All exist:
- ActivationOfProjectedProducts §§1.1, 1.2(a), 2.3(d), 2.5, 3.6(b), 3.7(b)–(d), 3.8(a), (c)–(e), 4.9(b)–(d), 4.10(b), (d), 4.11(a)–(d), 4.15, 5.12(a)–(d), 5.13(c);
- SimultaneousFeasibilityOfPrices §§1.1(a), (d), 1.2(c), 1.21, 1.3(c), 1.4(a), (b), 1.5(b), 1.6(b), (c), 1.7(c), (d), (h), 2.9(a), 3.11(a)–(d), 3.12(d), (e).

Read for content:
- SFP §1.21 is stitching, with (b) the pull-backs;
- SFP §3.11(a)–(d) covers stamps, supplier ports with error dust, needs, Has, Move with ink′ ≤ ink + size(l), and the statement that a port without source is not native;
- SFP §3.12(d) lists the twelve laws, with diag ≤ r + G·(ε + fee(vol t)), core at available contexts, and cash with ink ≤ H;
- SFP §3.12(e) is the wallet bank;
- APP §2.3(d) is the same stitched class.

PressureLawsAndTaggedPackets §1.6 was read at #7656 (4300cfd) and PressureLawsAndTaggedPacketsPartIV §1.1(o) at #8422 (80c867c). §1.1(o) states transitivity of ≤, 0 ≤ T, T ≤ S + T, the sum rule, shifts, and exact(d, f) ≤ T iff T determines f at depth d, as the contract says.

`roadmaps resolve` lists, as expected, one id per board-only base: `33: ActivationOfProjectedProducts §§1.1` and `33: SimultaneousFeasibilityOfPrices §1.21`. Both exist in those designs. No Lean name is listed.

## Adversarial pass

The table covers every section and Check of the README. The changes of this package are citations and needs, and no statement changed. Each row is recomputed.

| statement | instances | values computed | result | change |
| --- | --- | --- | --- | --- |
| Conventions: action of permutations | 3-cycle π: r ↦ r′ ↦ r″ ↦ r | π·start{r} = start{r′}; π*(r@0) = r′@0; r∘π = r′, r∘π⁻¹ = r″ | consistent with 1.1(b) and the 1.1 Check | none |
| Conventions: entropy of a root symbol | start{r}, e(r) = log 2 | H(r@0; r) = value of r@0 + r@1 = e(r) ≈ 0.693147 | true | none |
| Conventions: stress at depth −1 | start{y} | p(y@(−1)) = −e(y) (fresh seat at depth −1) | true | none |
| 1.1(a)–(d) | π = id; s = {r, r′} one colour, π = (r r′); s = {r}, π = (r r″) | 1·τ = τ; π·start(s) = start(s), with π moving r, r′; start{r″} ≠ start{r} | the repaired "fixed roots" Check holds; (d) needs rows based on roots | none |
| 1.2(b), strict | τ = step of start{r} at (r@1, 0), e(r) = log 2 | left: r@1 appended to 0 at fee 0 gives ≤ 0; monotonicity gives ≥ 0; so 0. Right: log 2 | 0 < 0.693147; the reverse inequality is false | none |
| 1.2(a), no rows | τ = start(roots τ) | X ≤ ρ + X, so a bid for ρ + X bounds p(X) | consistent | none |
| 1.3(b), bounce | u = 2, c = 1, ε = 0.1, e′ = 0.5, m = 3, e = 0.2 | (2 + 1 + 0.1 + 0.5 + 0.1) + (−0.6 − 0.5 + 0.1) = 3.7 − 1.0 = 2.7 = 2 + 1 + 0.3 − 0.6; with H ≥ c − ℓ, err = ℓ + 3ε | true | none |
| 1.3, second stitch | general m, b | 1 ≤ 1 + 0; 0 ≤ 1 − 1; 0 ≤ m − m; 1 ≤ (2 + b) − (1 + b) | all equalities | none |
| 2.4, T ≡ 0 | Active(α, c) | H(z + f; constant) = 0, so vol α ≤ c | fails for c < vol α | none |
| 2.4, T = id | Forward at t = 0, b = 1, x = z on start{z, f} | bid delay·rate(fuel) + c; value vol α + delay·rate(fuel) | fails for c < vol α; at vol α = 1 readiness asks dust, fee(1) < 1 | none |
| 2.4, capacity at s = t | fee (t − s)·vol α = 0 | x@t ≤ x@t, appended at fee 0 | true for every x | none |
| 2.5, Pay at the empty product | x constant, no noise, S = 0, c = 0 | L·0 − 2L·0 − 0 − 0 ≤ spent(τ) | equivalent to spent(τ) ≥ 0; checked against OAI26lib IPC/Expedition.lean `Pay` (OAI26lib line 62) | none |
| 2.5, spent of start{y} | earnings 0 | spent = ht(y) | 0 iff clause (5) | none |
| 2.6, the sixteen clauses | the fields of `Ready` (OAI26lib lines 72–106) | weights, works, forward(dust), active(fee vol), y_ht, leak_nn, cost, rate, issue_typed, issue_perm (π fixing y), issue_raw, issue_live, issue_price (\|t\|·dust), issue_leak, absorb (four distinct roots, ≤ rate + dust), cash (size ≤ H, earnings ≥ 0, y a root, good y + side) | (1)–(16) match one to one | none |
| 2.6, scale Check | err = 0.1, fee = 0.01; vol 0 | 0.37 ≤ 0.77 ≤ G·0.11 (G > 7); fee(0) + 6·dust = 7·dust = 7·fee(0) | true | none |
| 2.6, clause (13) at t = 0 | t = 0 | fee \|0\|·dust = 0, already given by (12) | Check true | none |
| 2.7, cold bound | τ = start{y}, G = 0 | −e(y) ≤ −e(y) + H·leak ⇔ leak ≥ 0 | true under (6) | none |
| 3.8, pairs of draws | l = (s), l′ = (s′), disjoint boxes | 2 indices, 2 distinct tickets, a bijection onto the union | true; overlapping boxes give no draw | none |
| 3.8 / 5.15(c), empty stage | (start{y}, ∅, 0), any D | foot y@0 good; −e(y) ≤ −e(y) + 0·leak; spent ht(y) | a state without readiness | none |
| 3.9(a), availability | one ticket at a non-native t, lot of 2 copies | needs 2 > stock 1; fresh tickets sit at native supplier ports | no draw in any opening | none |
| 3.9(c), spectator | S = (start{y}, ∅, 0), a = {buy(s, x)} | p(y + issue_s(x)) = p(y@0) = 0 | true although rate(s) > 0 | none |
| 3.10, fresh linearity | t = ±1, 1/2, 2, rate r | t·r + \|t\|·dust vs t·r + dust: equal; slack dust/2; excess dust | needs \|t\| ≤ 1 | none |
| 4.11(c), coherence | w = #T.box on the empty lot | openings S.plus(∅), S.plus({x}) give n and n + 1 | w is not coherent and the value is not determined | none |
| 4.11, junk value | unavailable c; reindexing of one bag; the variant "number of reads" on r + r and r | 0 ≤ 0; 0 = 0; 2 ≠ 1 although each test is ≤ the other | invariant holds for the constant 0 | none |
| 4.12, noop block | starts 0, test 0 | film = tray(box x); watch = foot; q(foot at depth 0) = 0 | table 0 at noop | none |
| 4.12, empty-shape wire | S safe, f off roots τ | labels(I) has one point; H(constant) = 0 | wire 0 (wire_nil) | none |
| 4.13(c), triangle | w of rate log 2, τ = start{root w}, A = 0, z = w; (x, x′) = (0, w), then (0, 0) | first: left log 2, right log 2 + 0 − log 2 = 0, x′ not live at A; second: 0 ≤ log 2 | "live at A" is needed; no D in the route | none |
| 4.13(f)(i) | Forward(α, φ) at (1, b), (1, 0), (−1, −b), \|b\| ≤ 1, φ ≥ 0 | fees (1 + \|b\|)φ ≤ 2φ, φ ≤ 2φ, (1 + \|b\|)φ ≤ 2φ; copy (1 − 0)·vol α; down depth delay·(−b) = −m | a trampoline with ε = 2φ | none |
| 4.13(f)(ii) | b = 0, m = 0 | err = ψ + 3·2φ = ψ + 6φ; x@0 free at G; G + f a foot of τ + {f} | as stated | none |
| 4.13(b), (d) from (f) | φ = dust, ψ = fee(vol α); vol α = 0 | fee + 6·dust ≤ 7·fee since dust ≤ fee; at vol 0, 7·dust = 7·dust | true | none |
| 4.13(e), empty product | empty index set | left: wire into the empty shape = 0; right: empty sum 0 | equality | none |
| 5.14, idle cut | (∅, ∅, ∅, 0) at a safe T | hold = tape = foot; charge 0; rebate 0; spent(post) = spent(τ) | consistent with (a) | none |
| 5.14(f), ink | port without source: not native, so owned, blanks 0 | v.ink ≤ w.ink + blanks(l) + blanks(m) = w.ink + blanks(l ⊔ m) | the move's ink clause | none |
| 5.15, diag | rate 1, err 0.1, fee 0.01; A = base({x₂}), z = x₂ | G = A + z = foot; p(A + z@(−1)) = p(slide(x₂, −1)) ≤ −1 + 0.1; 2.2 − 0.9 + 0.07 = 1.37 ≤ 1.77 ≤ 1 + G·0.11 | matches SFP §3.12(d) diag | none |
| 5.15, local core (C01) | LocalCore's stitched hypothesis on Ω_c pulled back along read(x) | SFP §1.21(b) pull-back; generators (d + e, ℓ, f) with Can and exact(e, f) ≤ Y are the same in APP §2.3(d) | the step is supported | route sentence added |
| 5.15, spent | empty coupon list on the state's trace (earnings ≥ 0, y a root, foot good) | Pay gives 0 ≤ spent | true | none |

## Elaboration

`lake env lean packages/SimultaneousFeasibilityOfPricesPartIII/Suggested.lean`, run from the content checkout: exit 0, **0 `sorry` warnings, no other message**. The file declares nothing, so the `#check @name` comparison had nothing to compare. No `TauCeti.*` import, so nothing was built.

## Dependency check

    depcheck: 121 roadmaps, 552 edges, 0 problem(s)

No UPWARD, CYCLE or `moved:` line. The roadmap is in the merge order after PressureLawsAndTaggedPacketsPartIV. ActivationOfProjectedProducts and SimultaneousFeasibilityOfPrices are not in the merge order, as the accepting review noted for the human reviewers.

## Section check

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPackets (#7656 at 4300cfd); PressureLawsAndTaggedPacketsPartIV (#8422 at 80c867c)
    sections: 0 finding(s) against 9d5b5317c671 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

## Sources

The manifest keeps its three keys. The locator of OAI26TSF now also names "Realizing expressions on the chosen inputs" (p. 240) and the paragraph on Q7 (p. 242), both cited in 2.6 and 2.7. Printed page 242 was read on the page itself (OAI26TSF line 12016, running head "242"). No source was fetched and nothing is missing; there is no `needs-references.toml`. OAI26lib IPC/Expedition.lean, the cached file, was reread against 2.5–2.7 (OAI26lib lines 22–142). The classical fact the README quotes, Ruzsa's triangle inequality in entropy form, is cited to Tao10. The machines, expeditions, stages, wallets, cuts and their laws are the collection's own objects (OAI26TSF and OAI26lib), and every statement about them originates there.

## Filed text

| filed section | here | status |
| --- | --- | --- |
| §1 Relabelling of traces | 1.1 | reworded. Needs carries the filed ActivationOfProjectedProducts Part I §§6–8, 10–11, 12(a)–(b) as ActivationOfProjectedProducts 3.6–3.8, 4.10, 4.11, 5.12, plus 2.5 and 4.9 |
| §2 Thawing | 1.2 | reworded. Needs carries the filed §§6–8, 9(c)–(d), 11(d), and gains ActivationOfProjectedProducts 4.10 (its Check) |
| §3 Trampolines and the bounce | 1.3 | reworded. The filed PressureLawsAndTaggedPackets §2(a) follows that text to §1.6, where the board placed it |
| §4 Machines | 2.4 | reworded. Needs carries Part I §1 and the filed APP §2(a), §§6–8, 11, 12(c); gains ActivationOfProjectedProducts 4.9 (Check) |
| §5 Expeditions | 2.5 | reworded. Needs carries Part I §§1, 4–6 |
| §6 Readiness: the sixteen hypotheses | 2.6 | same clauses (1)–(16); comparison lines reworded |
| §7 Reads and quotes | 2.7 | reworded. Needs carries Part I §§1–2, 5, 7 and gains ActivationOfProjectedProducts 4.9 (Check) |
| §8 Tickets, stages and states | 3.8 | reworded. Needs carries Part I §§1, 6, 11 and gains ActivationOfProjectedProducts 4.9 (Check) |
| §9 Supplies and spectators | 3.9 | reworded |
| §10 Soundness under every supply | 3.10 | same theorem |
| §11 Exchangeability and values | 4.11 | same statement. Needs gains SimultaneousFeasibilityOfPrices 2.9 and 3.11 (its Check) |
| §12 The wallet of a stage | 4.12 | same statement |
| §13 The translator calculus, the reverse estimate and the triangle | 4.13 | same (a)–(e), "let D be ready" kept. Clause (f) and the sentence that (c) uses nothing of D were added at design. The filed "statement (i) of the addition to EntropyAndSourceCoding Layer 1 written in PressureLawsAndTaggedPacketsPartV §2" follows that text to the place it has now: the particular case of the first statement of the section *Entropy of products of independent labels in groups*, which PressureLawsAndTaggedPacketsPartV adds at the end of EntropyAndSourceCoding Layer 1 (unlabelled there) |
| §14 Cuts, drafts and deals | 5.14 | same statement. Needs gains ActivationOfProjectedProducts 3.7 (Check) |
| §15 The twelve laws at a state | 5.15 | same (a), (b) and the definition of a good wallet. Clause (c) was added at design. Needs gains SimultaneousFeasibilityOfPrices 1.21 (stitching of LocalCore) |

The filed end goal (ZerosOfEllipticLFunctions, RankAndOrderOfVanishing, TateShafarevichFiniteness through the inventory theorem and the realization theorem) opens the Summary. Every filed status is carried: T1, and "proved in the collection's Lean development" on the Locators lines. 4.13(f) and 5.15(c) are new with this roadmap and are proved by the routes written here.

## Beyond the filed text

- Needs entries beyond the filed Needs lines: those listed in the design's fix report. In this package also ActivationOfProjectedProducts 4.10 on 1.2; ActivationOfProjectedProducts 4.9 on 2.4, 2.7 and 3.8; SimultaneousFeasibilityOfPrices 2.9 and 3.11 on 4.11; ActivationOfProjectedProducts 3.7 on 5.14; SimultaneousFeasibilityOfPrices 1.21 on 5.15.
- The sentence in the 5.15 route identifying the stitching of SimultaneousFeasibilityOfPrices §1.21 with that of ActivationOfProjectedProducts §2.3(d), and the matching clause in the letter-calculus convention.
- `Suggested.lean`, which states nothing and has one import, and `metadata.toml` (math.NT, core).
- Unchanged from the design: clauses 4.13(f) and 5.15(c), the Checks, the Conventions and the comparisons.

## Doubts about the filed text

None about the mathematics. This lane opened only the cached formal-library file (IPC/Expedition.lean). For the other 39 files named in the Locators lines it relies on the accepting review, which fetched them at commit 25d68c0 and found all 405 names in the files named.

## For the maintainer

- When ActivationOfProjectedProducts or SimultaneousFeasibilityOfPrices gets a content pull request, put the section sign back on their unsigned citations on the Needs lines and in the Dependencies paragraphs. Prose citations already carry it.
- The merge order lists neither base. This roadmap belongs after both of them (and after PressureLawsAndTaggedPacketsPartIV).
- SimultaneousFeasibilityOfPricesPartII (#8496) restates the sections of SimultaneousFeasibilityOfPrices as its own Layer 0 (0.1–0.20). This roadmap is earlier in the merge order, so it cites the base roadmap's own ids. If the board's later decision moves the base's text, these citations follow it.
