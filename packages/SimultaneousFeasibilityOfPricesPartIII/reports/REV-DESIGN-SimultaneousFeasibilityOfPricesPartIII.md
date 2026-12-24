<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/44463#issuecomment-8023291178 -->
Review (claude) of 1857d47

Verdict: needs_changes

**Source independence:** 9 passages compared with 3 sources (the comparison lines of 2.6, 2.7, 3.8 and 4.13 beside OAI26TSF lines 11939–11945, 11970–11983, 12017–12030, 12263–12265, 12337–12342; the Classification of 4.13 beside Tao10 lines 374–376; the definitions of 1.3, 2.4 and 3.8 beside the docstrings of OAI26lib), none shared beyond five consecutive words ("at two strictly increasing tiers"); largest share OAI26lib, 15 of about 28 locators in the layers (12 page locators of OAI26TSF, 1 of Tao10); contents compared with OAI26lib (a set of 40 modules in two folders, with no table of contents): independent, the fifteen sections regroup the modules and six modules are divided between sections.

**Research link:** the README and OAI26TSF: the roadmap states the hypotheses (readiness) and the wallet laws behind Theorem 9.9, "Simultaneous feasibility", of OpenAI (2026), which that collection's formal proofs of finiteness of Ш and of the rank statements use; 4.13(c) is a price analogue of Ruzsa's triangle inequality in entropy form (Tao, 2010).

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): the headlines and notions are carried by openai/math (lean/OAI/NumberTheory/EllipticRank, read at commit 25d68c0) and its unrefereed manuscript, which meets the tests of published and personal mathematics and of importance. Field: mathematics. No author matches the pull request's. Tao10 (Combin. Probab. Comput. 19 (2010), venue from the manifest, text read on arXiv) is compared only.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The Check "Fixed roots" of 1.1 says that a permutation moving a root of s gives π·start(s) ≠ start(s); this is false when π permutes s within itself

   A reader who trusts this Check concludes that a permutation fixing a trace must fix each of its roots, and then cannot make sense of symmetry in 3.8, of motions in 4.11(a), or of the route of 3.10, all of which use permutations that fix a trace while exchanging two of its roots.

   The Check (second bullet of the Checks of 1.1, line 86) ends: "a permutation moving a root of s changes the roots, so π·τ ≠ τ". By 1.1(a), π·start(s) = start(πs), and the roots of a trace are a finite set. Take s = {r, r′} with r, r′ of one colour and π the transposition of r and r′: πs = s, so π·start(s) = start(s) although π moves both roots of s. The library agrees: in OAI26lib LX/Relabel.lean, `perm_start` is `(start s).perm π = start (π.push s)` and `push` is the image of a finite set (lines 29 and 172 of the extraction of that file). The route of 3.10 uses exactly such a π ("a permutation fixing roots τ pointwise and exchanging their two locations … inside sites(c)") as a motion of the opened stage. The same sentence is the test "fixed roots" of target 1.1 in `design/plan.json` ("moving a root of s changes the roots").

   Smallest change: replace the last clause by "a permutation with πs ≠ s, for instance one sending a root of s outside s, changes the roots, so π·τ ≠ τ; a permutation that permutes s within itself still fixes start(s), which is how a motion (4.11) fixes a trace while exchanging tickets", and reword the plan's test the same way. Tested on the instance above: s = {r, r′}, π the transposition, πs = s, π·start(s) = start(s), and the new sentence says so.

2. **F02** (P2) The `*Needs:*` lines omit ActivationOfProjectedProducts and SimultaneousFeasibilityOfPrices, on which every route rests, so the schedule read from them puts this roadmap before its base

   The project schedules work from the `*Needs:*` lines. Here they name only PressureLawsAndTaggedPackets §1.6, PressureLawsAndTaggedPacketsPartIV §1.1, two Mathlib declarations and sections of this roadmap, while every statement is about traces, prices and the entropy at a foot (ActivationOfProjectedProducts) and, from Layer 2 on, palettes, wallets and the twelve laws (SimultaneousFeasibilityOfPrices). An implementer or a scheduler reading 1.1 ("*Needs:* PressureLawsAndTaggedPackets §1.6", line 77) would start it with no trace to relabel.

   How I know. Each layer's `### Dependencies` paragraph says so itself ("Every section of the layer also uses the letter calculus of ActivationOfProjectedProducts: 1.1 uses ActivationOfProjectedProducts §§2.5, 3.6, 3.7, 3.8, 4.9, 4.10, 4.11, 5.12(a) and 5.12(b) …", line 156, and likewise lines 287, 384, 514, 607), and `design/plan.json` lists these sections as prerequisites of every target (target 1.1 has seven ActivationOfProjectedProducts prerequisites; its README Needs line has none). The dependency check therefore reports

       candidate: SimultaneousFeasibilityOfPricesPartIII is not in the merge order yet; checked as if placed after PressureLawsAndTaggedPacketsPartIV (the intake inserts it when its design is accepted)
       depcheck: 110 roadmaps, 501 edges, 0 problem(s)

   that is, a place in the order before both roadmaps, neither of which is on main, in an open pull request or in the merge order. Both exist on the board as packages at the triage stage only; I could not open a README of either, and the ids cited here (2.3(d), 3.6(b), 4.9(b)–(d), 5.12(a)–(d), 5.13(c), §4.15; 1.1–1.7, 2.9, 3.11(a)–(c), 3.12(d)–(e)) are expectations about designs that are not submitted. Against the filed texts of the two packages the content of every cited clause is there under the number the family uses (see `## Verified sound`), so what is cited exists as a specification; what is wrong is that the Needs lines and the order hide the dependency.

   Smallest change a design can make: put the citations on the `*Needs:*` lines, section by section, exactly as the Dependencies paragraphs and the plan already list them (`ActivationOfProjectedProducts §§2.5, 3.6, 3.7, 3.8, 4.10, 4.11 and 5.12` on 1.1, and so on; `SimultaneousFeasibilityOfPrices §§…` from 2.4 on), and reduce each "Every section of the layer also uses …" sentence to the per-section list of all needs. The section check will then report these citations as unresolved until the two roadmaps have a text it can read; that report is the true state of the supply, and it is what keeps this roadmap behind its base in the order. If the citations cannot stand on the Needs lines while the two designs are unsubmitted, the design waits for them; it should not be accepted with needs it knows are incomplete. When the two designs are on the board, every id and clause letter cited here is to be resolved against them.

**Summary.** The design carries all fifteen filed sections faithfully, and every definition and statement I compared with the formal library at its locator agrees with it; the two added clauses (the reverse estimate for every working machine, the empty state of every expedition) are correct. Changes are needed on two points: a Check of 1.1 asserts that a permutation moving a root of a start trace changes the trace, which is false and contradicts the roadmap's own notion of a motion; and the `*Needs:*` lines of all fifteen sections leave out the two roadmaps every route rests on, so the order computed from them places this roadmap ahead of its base. There are five small corrections and one format note, none blocking.

## C01 — 4.13(c) is stated under "let D be ready", but the Summary and the route of 4.13(f)(iv) use it with no expedition at all

The statement block of 4.13 opens "In (a)–(e) let D be ready" (line 462). The triangle (c) mentions no object of D, its route uses the price laws only, and the library's `triangle` (IPC/Triangle.lean) has no readiness hypothesis. The Summary states it without one (line 11), and (f)(iv), which assumes only a working machine, is proved "then (c) on τ + {f}" (line 487). The text already says this for (a) ("In (f), (a) is used under Works alone", line 483). Add the matching sentence for (c): it holds for every trace of E, with no hypothesis on D. The filed clause stays as it is.

## C02 — The Check "A wire into the empty shape is 0" of 4.12 omits the hypotheses under which H of a constant is 0

The Check (line 456) asserts wire_S(f; u, u′) = 0 for every stage and seat, citing ActivationOfProjectedProducts §4.11(c). That clause gives H(A, f) = 0 for constant f at a foot A; foot + f is a foot of τ + {f} when S is safe and the root of f is not in roots τ (3.9(e)). The Check of 2.5 was given its "τ good for G" for the same reason. Add "at a safe stage S, for a seat f whose root is not in roots τ".

## C03 — The Check "The junk value" of 4.11 says no statement about wallets uses the value 0, and 4.12(a) states it

Line 417: "no statement about wallets uses it at such a lot". But 4.12(a) (line 430) has the clause "q(c, v, s, t) = 0 if the wallet does not have c's slot list", which is that junk value. Say instead that none of the twelve laws reads the table at a context the wallet does not have, and that 4.12(a) records the value.

## C04 — The planned Lean statement is a counting fact about arbitrary finite types, which is not a headline of this roadmap

The paragraph "Formal statements" of the Conventions (line 51) plans to state, with `sorry`, that an injection of a finite index type into a finite set of tickets preserving slots exists when every slot has enough tickets. It names none of the roadmap's objects (it is about two maps into a type of slots), so it is not one of the four headlines, and it will read as a stand-in for them. None of the four headlines is statable at the pins, their carriers being those of ActivationOfProjectedProducts and SimultaneousFeasibilityOfPrices; the acceptance file is then one that states nothing and whose docstring names the four headlines and the missing carriers. Reword the paragraph so; the counting fact stays in the route of 3.9(a).

## C05 — In the plan, target 5.15c lacks the prerequisite that defines the wallet

Target 5.15c of `design/plan.json` states that the wallet of the empty stage has ink 0 and spent ht(y), with prerequisites 2.5, 3.8 and ActivationOfProjectedProducts §4.9; the wallet of a stage is defined in 4.12. Add `target:4.12` (no cycle: 4.12 does not need 5.15c).

## N01 — Homonyms in open roadmaps that the list "Words with other meanings" does not mention

PressureLawsAndTaggedPacketsPartXII owns a "readiness", a "cut" and "masks", PressureLawsAndTaggedPacketsPartXI "stamps" and "receipts", PressureLawsAndTaggedPacketsPartV "ports", "stations" and a "machine game", all on flows and scenes, not on expeditions. One line in that list would spare a reader the search.

## Questions for the author

- "ActivationOfProjectedProducts §4.15" (Boundaries, line 642): the filed text of that roadmap has sections 1–14 only; its triage plans a final target on disjoint sums of traces. Is 4.15 the id that target is expected to take? If so, say in the sentence that it is the section that roadmap plans for disjoint sums, so the reader is not sent to a number alone.

## Verified sound

**Automatic checks.** The dependency check: the two lines quoted in R02, no UPWARD or CYCLE line. The section check: `sections: 0 finding(s)`, with PressureLawsAndTaggedPackets and PressureLawsAndTaggedPacketsPartIV read at the heads of the open pull requests that add them. Lean was not elaborated: this lane does not elaborate, and a design has no Lean file.

**Sources (all fifteen sampled sections).** I opened the 40 files of OAI26lib named in the Locators lines, at commit 25d68c0, with LEX/Support.lean and RankCircuits/DeskTheory/API.lean. Every declaration name in the fifteen Locators lines is declared in the file it is attributed to (405 names, each looked up as a declaration of that file, none missing). Read in full and compared clause by clause with the README: `Trampoline`, `Bounce` (1.3); `Good.thaw`, `Good.H_start`, `Good.H_origin` (1.2); `perm`, `perm_mul`, `perm_start`, `H_perm`, `Supported.fixed` (1.1); `Machine`, `Works` (eleven fields ↔ (1)–(11)), `Forward`, `Active` (2.4); `Expedition`, `mode`, `spent`, `Fresh`, `label`, `Pay` (2.5); `Ready` (sixteen fields ↔ (1)–(16)) (2.6); `Reads`, `type`, `Quote`, `extra` (2.7); `Tag`, `Ticket`, `tray`, `sites`, `owned`, `typed`, `buy`, `Supply`, `Stage`, `base`, `foot`, `plus`, `Opens`, `shelf`, `Safe`, `Symmetric`, `slide`, `Linear`, `Absorbs`, `Sound`, `State` (3.8); `stock`, `inject_draw`, `availability`, `Opens.bridge` (3.9); `Motion`, `Switch`, `Sends`, `Symmetric.draw`, `Sends.base`, `value`, `Coherent`, `State.value` (4.11); `fuel`, `wireAt`, `channel`, `wallet`, `wallet_has`, `Model` (4.12); `Mist` and its lemmas, `Ready.trampoline`, `Ready.reverse`, `Ready.reverse_diff`, `triangle`, `Ready.triangle`, `Safe.wire_pi` (4.13); `Cut`, `keep`, `hold`, `foyer`, `tape`, `charge`, `rebate`, `post`, `Feasible`, `Sound`, `through`, `Draft`, `Deal`, `Receipt`, `blanks` (5.14); `Stage.State.sound`, `empty`, `empty_state`, `GoodWallet`, `Ready.start`, `Sound.diagonal`, `State.diag` (5.15). No disagreement. Two readings confirmed: `DeskTheory.wt K = (finrank ℚ K)⁻¹` (2.6(1)); `E.ht d = (ready height)/Z` (so the library's `E.ht (D.raw s) ≤ P.cost s` is the filed "ht(raw s)/Z ≤ cost(s)").

OAI26TSF, by printed page (the running heads agree with the page positions on pp. 238–249): Theorem 9.9, p. 238 (line 11824); Q7, p. 239 (11889); "Realizing expressions on the chosen inputs" (11939) and Definition 9.16 with the capacity sentence (11953–11959), p. 240; "Linearity and repeated translation" from p. 240 (11960) with items (1)–(3) on p. 241 (11966, 11970, 11979); the score bound, p. 241 (11984); the paragraph on Q7 with its two restrictions, p. 242 (12017–12030); Definition 9.21, p. 246 (12263); Definition 9.23 and the triangle inequality after it, p. 248 (12333, 12337); Definition 9.24, p. 249 (12391). Each supports the comparison line that cites it. Tao10 (arXiv v5): Theorem 1.10 and inequality (16) on p. 5 (lines 218–221); its rewriting as H(X − Z) ≤ H(X − Y) + H(Y − Z) − H(Y) for independent X, Y, Z in Section 2, p. 8 (lines 374–376), as the Classification of 4.13 states.

**Adversarial table** (sampled sections, headlines, and what the remarks touch).

| Statement | Instance | Values computed | Result |
| --- | --- | --- | --- |
| 1.1 Check, fixed roots | s = {r, r′} one colour, π the transposition | πs = s; π·start(s) = start(πs) = start(s); π moves r | Check false: R01 |
| 1.1 Check, direction | 3-cycle r ↦ r′ ↦ r″ | sym_r∘act_π = sym_(πr) = r′; with π⁻¹: sym_(π⁻¹r) = r″ | as stated |
| 1.2(b), strictness | τ = step of start{r} at (r@1, 0), e(r) = log 2 | r@1 is a foot of start{r}; after the step r is public and r@1 ≤ s∗(r@1) for s ≥ 1, so H_τ(0; r) ≤ 0, and ≥ 0; right side log 2 ≈ 0.6931 | 0 < 0.6931, strict |
| 1.3(b), arithmetic | u = 2, c = 1, ε = 0.1, e′ = 0.5, m = 3, e = 0.2 | 3.7 + (−1.0) = 2.7; u + c + 3ε − m·e = 2.7 | err = ℓ + 3ε |
| 1.3, depths of the stitches | general m, b | 1 ≤ 1 + 0; 2 + b ≤ (1 + b) + 1; 0 ≤ m − m; 1 ≤ (2 + b) − (1 + b) | all hold with equality |
| 2.4, zero translator | T ≡ 0 | Active: vol α ≤ 0 + c, fails for c < vol α; Forward(α, 0) holds | excluded by Active |
| 2.4, identity translator | T = id, x = z, t = 0, b = 1 on start{z, f} | bid delay·rate(fuel) + c against value vol α + delay·rate(fuel): needs c ≥ vol α; Active(α, 0): H(z + f; z) = vol α | excluded by Forward |
| 2.5, Pay at the empty list | τ good for G | L·0 − 2L·0 − 0 − 0 ≤ spent(τ) | Pay ⇔ spent(τ) ≥ 0 |
| 2.6, scale | err = 0.1, fee = 0.01; vol = 0 | 3·0.1 + 7·0.01 = 0.37 ≤ 0.77 ≤ G·0.11; fee + 6·dust = 7·dust = 7·fee at vol 0; G ≥ l^1024 ≥ 10^6144 > 7 | hold |
| 2.7, cold bound | τ = start{y}, G = 0 | p(y@(−1)) = −e(y) ≤ −e(y) + H·leak ⇔ leak ≥ 0 | as stated |
| 3.8 / 5.15(c), empty stage | (start{y}, ∅, 0), any D | foot y@0 good; stress price −e(y) ≤ −e(y) + 0·leak; spent = ht(y) − 0 | a state with no readiness (library: `empty_state` takes no `Ready`) |
| 3.9(a), availability | one ticket at a non-native t, l = two copies of key t | needs 2 > stock 1; fresh tickets sit at supplier and auxiliary slots only | no draw in any opening; iff consistent |
| 3.10, linearity of a fresh ticket | t = 1, −1, 1/2, 2 | route bound t·r + \|t\|·dust against t·r + dust: equal at ±1, slack dust/2 at 1/2, excess dust at 2 | needs \|t\| ≤ 1 |
| 4.11, coherence | w = #box, empty lot | values n and n + 1 on S.plus(∅) and S.plus({x}); a fresh x exists (a palette has a key for the empty shape) | value depends on the choice |
| 4.13(c), triangle | A = 0, z = w of rate log 2, G = w@0; (x, x′) = (0, w) and (0, 0) | first: left log 2, right log 2 + 0 − log 2 = 0, fails, and w is not live at A; second: 0 ≤ log 2 | hypothesis "live at A" needed and sufficient here |
| 4.13(f)(i)–(ii) | Forward(α, φ) at (1, b), (1, 0), (−1, −b), \|b\| ≤ 1, φ ≥ 0 | fees (1 + \|b\|)φ ≤ 2φ, φ ≤ 2φ, (1 + \|b\|)φ ≤ 2φ; err = ψ + 3·2φ; at b = 0, m = 0 | ψ + 6φ; the library's `Ready.trampoline` uses only `works`, `forward`, `active` and dust ≥ 0 |
| 4.13(f)(ii), sanity | T = 0 (φ = 0, ψ = vol α); T = id (φ = vol α, ψ = 0) | H(G; x) ≤ 0 + vol α, which is capacity (3) of 2.4; H(G; x) ≤ H(G; x) + 6·vol α | both true |
| 4.13(b) from (f) | φ = dust, ψ = fee(vol α) | fee + 6·dust ≤ 7·fee since dust ≤ fee | 7·fee(vol α), as the library has |
| 5.14, idle cut | (∅, ∅, ∅, 0) at a safe T | hold = tape = foot; charge = p(foot) = 0; gap of s∗foot = foot is 0, rebate 0; spent(post) = spent(τ) | consistent with (a) |
| 5.14(f), ink | port t without source | not native, owned, blanks(t) = 0; v.ink ≤ w.ink + blanks(l) + blanks(m) ≤ w.ink + size(l ⊔ m) | the move's ink clause holds |
| 5.15, diag | rate 1, err 0.1, fee 0.01 | 2(1.1) + (−0.9) + 0.07 = 1.37 ≤ 1.77 ≤ 1 + G·0.11; library's `Sound.diagonal` asks x ≠ z, y ≠ z only | as stated |
| 4.12 Check, empty shape | S not safe | H(A, constant) = 0 is given at a foot only | hypothesis missing: C02 |

**Duplication and ownership.** No roadmap on main or in an open pull request has a trampoline, an expedition, a stage of tickets or a relabelling of traces (searched by object in the READMEs of the open roadmaps and of main); the pinned Tau Ceti has none. The pinned Mathlib has the three declarations the README cites, opened at the pin: `Equiv.Perm.exists_extending_pair` (Mathlib/Logic/Equiv/Fintype.lean), `Finset.expect` (Mathlib/Algebra/BigOperators/Expect.lean), `Classical.epsilon` (core, Init/Classical.lean). Cross-roadmap citations resolved: PressureLawsAndTaggedPackets §1.6 (reads, tests, determination, Can, ≤, the two bullets) and PressureLawsAndTaggedPacketsPartIV §1.1(o) (the order calculus, including "exact(d, f) ≤ T if and only if T determines f at depth d" and the constant pull-back) state what is used, at the heads of their open pull requests; EntropyAndSourceCoding §1.1 is on main; the section PressureLawsAndTaggedPacketsPartV plans at the end of EntropyAndSourceCoding Layer 1 has the statement (i) quoted in 4.13, with Y for Z. The plan declares no supplier addition.

The citations of ActivationOfProjectedProducts and SimultaneousFeasibilityOfPrices were checked against the filed texts of those two packages, section n of the family being the section with minor id n: §3.7(b)–(d), §3.8(a), (c), (d), (e), §4.9(b)–(d), §4.10(b), (d) (secant bound and publication), §4.11(a)–(d), §5.12(a)–(d), §5.13(c); §1.2(c), §1.3(c), §1.5(a)–(b), §1.6(b)–(c), §1.7(c), (d), (h), §3.11(a)–(d), §3.12(d)–(e). Each clause states what the README uses of it (for instance: a port without source is not native; the supplier stamp has error dust; the diag law has the bound r + G·(ε + fee(vol t)); Move has ink′ ≤ ink + size(l)).

Overlap check: read PressureLawsAndTaggedPacketsPartIV, PressureLawsAndTaggedPacketsPartII, PressureLawsAndTaggedPacketsPartV, PressureLawsAndTaggedPacketsPartXII, PressureLawsAndTaggedPacketsPartXI; nothing shared (the same words name other objects there: N01).

**Completeness.** Every section has its hypotheses, a route, a Locators line and a status; the Checks were each recomputed (table above), all true but the one of R01, with C02 and C03 on two others. The order of the layers is the dependencies' except that Layer 2 does not need Layer 1; the roadmap does not say it follows a source.

**Headlines.** The twelve laws at a state with the empty state (5.15(a), (c)); soundness under every supply (3.10); the reverse estimate for every working machine (4.13(f)(ii)); the triangle (4.13(c)). Each Summary statement is made by its layer with the same hypotheses, except the triangle (C01).

Downstream use: the twelve laws at a state (the hypothesis "Sound for every good wallet" of the wallet bank that SimultaneousFeasibilityOfPricesPartIV builds), 5 clauses: D ready → 2.6; S a state → 3.8; the wallet of S → 4.12; the laws Sound(extra) → SimultaneousFeasibilityOfPrices §3.12(d), in the filed text of that package only (R02); the extra of D → 2.7.

Downstream use: readiness, which SimultaneousArithmeticRealizationPartV proves of the trip of a play, 6 clauses: an expedition over (E, P) → 2.5; its machine works, Forward, Active → 2.4; the palette, its scale, rates, costs and accepted coupons → SimultaneousFeasibilityOfPrices §§1.5, 1.6 (R02); stations, seats, liveness, appending, H at a start trace → ActivationOfProjectedProducts §§3.8, 4.11, 5.12 (R02); Pay → 2.5; the weight 1/[K : ℚ] → 2.6(1) with the field of E.

Downstream use: the reverse estimate and the triangle, used by 5.15 (diag) and by SimultaneousArithmeticRealizationPartII and PartIV, 5 clauses: works, Forward(α, φ), Active(α, ψ), typed → 2.4; live at G, good for G → ActivationOfProjectedProducts §§3.7, 3.8 (R02); a seat of fuel off the roots → ActivationOfProjectedProducts §5.12(c) (R02); H → ActivationOfProjectedProducts §4.11 (R02); the trampoline and the bounce → 1.3. None of the three is statable at the pins, and the Conventions say so.

Filed text: 15 sections compared; departures: none. Each of §§1–15 of the filed text (board issue 41542) is carried under the minor id of its number, reworded, with its status; §13 gains clause (f) and §15 clause (c) beside the filed clauses, which stay; the filed citation "PressureLawsAndTaggedPackets §2(a)" follows that text to §1.6 of the roadmap as it is now; the filed Needs citations of ActivationOfProjectedProducts and of Part I are carried in the routes and the Dependencies paragraphs (their absence from the Needs lines is R02). Beyond the filed text and checked here: 4.13(f), 5.15(c), the citation of PressureLawsAndTaggedPacketsPartIV §1.1(o), Tao10, and the Checks.

Source independence: 9 passages compared with 3 sources (the comparison lines of 2.6, 2.7, 3.8 and 4.13 beside OAI26TSF lines 11939–11945, 11970–11983, 12017–12030, 12263–12265, 12337–12342; the Classification of 4.13 beside Tao10 lines 374–376; the definitions of 1.3, 2.4 and 3.8 beside the docstrings of OAI26lib), none shared beyond five consecutive words ("at two strictly increasing tiers"); largest share OAI26lib, 15 of about 28 locators in the layers (12 page locators of OAI26TSF, 1 of Tao10); contents compared with OAI26lib (a set of 40 modules in two folders, with no table of contents): independent, the fifteen sections regroup the modules and six modules are divided between sections.

Research link: the README and OAI26TSF: the roadmap states the hypotheses (readiness) and the wallet laws behind Theorem 9.9, "Simultaneous feasibility", of OpenAI (2026), which that collection's formal proofs of finiteness of Ш and of the rank statements use; 4.13(c) is a price analogue of Ruzsa's triangle inequality in entropy form (Tao, 2010).

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): the headlines and notions are carried by openai/math (lean/OAI/NumberTheory/EllipticRank, read at commit 25d68c0) and its unrefereed manuscript, which meets the tests of published and personal mathematics and of importance. Field: mathematics. No author matches the pull request's. Tao10 (Combin. Probab. Comput. 19 (2010), venue from the manifest, text read on arXiv) is compared only.

## Not verifiable

- The section ids and clause letters of ActivationOfProjectedProducts and SimultaneousFeasibilityOfPrices: neither has a README on main, in an open pull request or on the board. I checked content against their filed texts; whether their designs will carry the ids 1.1–5.13, 4.15 and 1.1–3.12 used here cannot be checked now.
- The routes were read for their inputs and their arithmetic, not re-proved; the library's proofs were read for 1.2, 1.3 (statements), 4.11, 4.13 and the diag law, and were not built.
- The venue of Tao10 was not read on the publisher's page.

Automatic checks set aside as false positives: the two citations listed as found nowhere (ActivationOfProjectedProducts §§1.1, SimultaneousFeasibilityOfPrices §1.5) are not false positives but the subject of R02; none set aside.

## Source issues

- none

## For the human reviewers

- Order of the family: ActivationOfProjectedProducts and SimultaneousFeasibilityOfPrices (Part I), cited in every section, are board packages at the triage stage with no design; this design was written against unsubmitted drafts of both (its report says so).
- Licence: openai/math is Apache-2.0 with the copyright placeholder unfilled; the README restates its definitions in prose and cites declaration names; the planned Lean statement (C04) is the library's `inject_draw` of IPC/Stock.lean in other words.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "1857d47bbb16d35741133ebee759feb1e9f92f42", "job": "REV-DESIGN-SimultaneousFeasibilityOfPricesPartIII", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x27"} -->
