# FIX-DESIGN-SimultaneousArithmeticRealizationPartIV~2

Repair of the design of SimultaneousArithmeticRealizationPartIV after the review REV-DESIGN-SimultaneousArithmeticRealizationPartIV (head c364b37). Files changed: `packages/SimultaneousArithmeticRealizationPartIV/design/README.md` and `packages/SimultaneousArithmeticRealizationPartIV/design/plan.json`. `sources.toml` is unchanged: no source was added or dropped.

## F01 (P2) — applied

Verified. The filed paragraph "Deep terms and hypotheses" says WAPI holds (PL-III §9(d), "the composition of §9(c) and §8 there") and that exactly two hypotheses, Rolling(t) and Social(t), stay open. The design dropped both sentences. The locator still holds: PressureLawsAndTaggedPacketsPartIII at the head of its open pull request has "4.9 Branch kernels, the tag rule and WAPI", where clause (d) "WAPI holds" has the route "(c) with 3.8". That is the filed §9(d) = (§9(c) ∘ §8) at the family's ids.

Change. Conventions, "What carries depth": "…along copies (…§2.7(c)); no statement takes the prism statement." → "…along copies (…§2.7(c)); they hold (PressureLawsAndTaggedPacketsPartIII §4.9(d)), and no statement takes the prism statement. Rolling(t) and Social(t) are the two hypotheses this part leaves open, each named where it is used."

Same pattern repaired elsewhere:
- Summary, the ledger headline: "Under the world rules, if…" → "Under the world rules, which hold, if…".
- Scope and ownership: "the world rules WAPI to its §2.1" → "…§2.1, which hold by PressureLawsAndTaggedPacketsPartIII §4.9(d)".
- Supplier contracts: the PressureLawsAndTaggedPackets §2.1 line gains "they hold by PressureLawsAndTaggedPacketsPartIII §4.9(d)". A new subsection `### From TauCetiRoadmap.PressureLawsAndTaggedPacketsPartIII` lists §4.9(d) (named in Conventions and Scope) and §3.7 (the prism statement, already named in the chain but not listed before).
- `plan.json`: the PressureLawsAndTaggedPackets supplier's `what` now says the same.

Statements 3.9–3.11 keep WAPI as their instance argument, as filed.

## F02 (P2) — applied

Verified. The filed Notation reads "a block of decks is Part II §2(d)'s, the block of the grading PL-IV §3(a)'s". Under the family's numbering, PL-IV §3 is PressureLawsAndTaggedPacketsPartIV §2.3 (its Numbering table: §§2–3 → 2.2–2.3). At the head of its open pull request, §2.3(a) is the clause "the setup of every kit with traffic has Grading". Its route names "the block, from the factory of n copies (Traffic.block)", the block that 2.4(c) uses. The design had re-pointed this citation to PressureLawsAndTaggedPackets §2.3, the class Grading.

Change. "Words with other meanings": "the block of the grading that of PressureLawsAndTaggedPackets §2.3" → "…that of PressureLawsAndTaggedPacketsPartIV §2.3(a) (the block clause of Grading, PressureLawsAndTaggedPackets §2.3)".

In the contracts:
- The PressureLawsAndTaggedPackets "Named in Conventions only" line now names "the class Grading (§2.3), whose block clause the block of the grading of PressureLawsAndTaggedPacketsPartIV §2.3(a) satisfies".
- The PressureLawsAndTaggedPacketsPartIV §2.3 line gains "its block is the block of the grading named in Conventions".

Both pointers are true (PressureLawsAndTaggedPackets §2.3 "Grading" has a block clause for each ε > 0).

## Small corrections and format notes (all applied; none disputed)

- **C01.** The family bullet of the Conventions now says that the same rule (minor id = number in the family's numbering) gives the ids of SimultaneousArithmeticRealizationPartIII, whose Layers 1–3 hold the numbers 1–4, 5–12 and 13–16, so that its §2.7 is its section numbered 7. The bullet says the same of SimultaneousArithmeticRealizationPartV (Layers 1–5 hold 1–7, 8–12, 13–16, 17–20, 21–24); see C03. Both layerings were checked against the layer headings of those parts' filed texts on the board.
- **C02.** The Numbering bullet now reads "The family numbers the sections of this roadmap §1–§14 in its own numbering; the table maps that numbering to the ids here". The table's column "Cited as" became "Family numbering". The sentence on how other parts cite "§n" is dropped. The design of SimultaneousArithmeticRealizationPartII does cite "SimultaneousArithmeticRealizationPartIV §3.11" and "§§3.8(e) and 3.10(d)".
- **C03.** Restored by the family rule, all in prose outside every Needs line:
  - Scope chain: SimultaneousArithmeticRealizationPartV §5.24(c), §3.15, §3.14, §3.13, §§4.18–4.19, §4.20, §§5.21–5.23 and §5.24(b), (c).
  - The translation machine and the table operator: SimultaneousArithmeticRealizationPartII §4.13 and §§5.14–5.17, replacing "Layers 4 and 5", which took in 4.10–4.12.
  - Comparison items 2 and 3: absorption is SimultaneousArithmeticRealizationPartV §§1.1–1.7.
  - The "It leaves" bullet for Part V names the same sections.
  - The Part V entry of Downstream consumers ends "(its §5.24(c))".
  - These ids agree with the chain in the design of SimultaneousArithmeticRealizationPartII and with Part V's filed sections §§13–24.
- **C04.** Four Checks reworded:
  - 1.2 "The ends of a ramp": depths between 5n and 10N·n for every N.
  - 1.2 "The pair register at every scale": 2G² ≤ G³ for G ≥ 2; at every scale G ≥ J^1024 ≥ 10^6144.
  - 2.6 "The fee arithmetic for every H ≥ 10^6": the left side decreases in H, and H ≥ G^64 at every scale.
  - 3.9 "The starter's loss": 3/(4N) ≤ 7.5·10^(−7) for every N ≥ 10^6, and N ≥ G^10000 at every dial.
  - "smallest" is gone. `plan.json` tests `fee_arithmetic` and `starter_loss` are reworded to match.
- **N01.** "Words with other meanings" adds: a *score* (2.3) is not the score of a demand in a cast, and the *award* (2.3) is a supremum, not the coupon award(j) of a cast (SimultaneousArithmeticRealization §3.13(c), checked in its design).
- **N02.** The Check "The empty root set" of 1.1 says that ActivationOfProjectedProducts §1.2 is used by that Check alone. The Check "The full-rate pile is needed" of 3.11 says that 4.13(b) is used by that Check alone and that 3.11 does not need 4.13.
- **N03.** At the head of PressureLawsAndTaggedPacketsPartV's pull request, EntropyAndSourceCoding has "1.4 Entropy of products of independent labels in groups"; main has 1.1–1.3. 1.1, 2.5 and the "Compared only" line of the scope now cite EntropyAndSourceCoding §1.4; the scope line keeps once that PressureLawsAndTaggedPacketsPartV adds it. That section has two unlabelled statements, so the old labels "(i)"/"(ii)" became "first"/"second" in the three sentences touched. I re-checked the matches: with B trivial, the second statement H(φ(Y)·φ(X)) + H(Y) ≤ H(φ(Y)) + H(Y·X) is the shape of 1.1(d). The triangle form of the first, at (X, Y, Z) = (−x, z, y), is the shape of 1.1(e).
- **N04.** In 2.6 the slack of a halving is now η: the definition, (b), (c) (now "+ η + 2L·δ(deck x)/E(r)") and the routes of (b) (ε = η·Z(r)) and (d) (η = dust^5). δ is left only for the defect. `plan.json` (2.6 statement and the `Receipt.Halving` API line) changed with it. The letter η occurs nowhere else in the README.
- **N05.** Nothing to change: a design has no `Suggested.lean`. The note is for the package stage.

## Checks

Dependency check (after the edits):

    candidate: SimultaneousArithmeticRealizationPartIV is not in the merge order yet; checked as if placed after PressureLawsAndTaggedPacketsPartV (the intake inserts it when its design is accepted)
    depcheck: 117 roadmaps, 523 edges, 0 problem(s)

No UPWARD or CYCLE line. PressureLawsAndTaggedPacketsPartIII, newly listed under the supplier contracts, is earlier in the merge order than PressureLawsAndTaggedPacketsPartIV and PartV.

Section check (after the edits): 76 lines.
- 74 are `UNRESOLVED: …: <Supplier> §<id>: no roadmap has that name` for the eight family suppliers, which are not on main, in an open roadmap pull request or in the tree the check reads: ActivationOfProjectedProducts 12, ActivationOfProjectedProductsPartII 3, SimultaneousArithmeticRealization 10, SimultaneousArithmeticRealizationPartII 33, SimultaneousArithmeticRealizationPartIII 5, SimultaneousFeasibilityOfPrices 9, SimultaneousFeasibilityOfPricesPartIII 1, SimultaneousFeasibilityOfPricesPartIV 1.
- Then: `sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPackets (#7656 at 4300cfd); PressureLawsAndTaggedPacketsPartV (#8425 at aa68aba); PressureLawsAndTaggedPacketsPartIV (#8422 at 80c867c)`.
- Last: `sections: 74 finding(s) against 6adaa2cdc102 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`.

The set of UNRESOLVED citations is the same as before this repair: no Needs line changed. No CYCLE, HELD, NO-NEEDS or UNSECTIONED line. As the review says (C01, "Not verifiable"), these lines record that the family's designs are not yet accepted. They are not a defect this repair can change.

Citation resolver (leads): the same family roadmaps as the worker's list, plus SimultaneousArithmeticRealizationPartV (first at its new §§1.1 id), for the same reason. EntropyAndSourceCoding §1.4 and PressureLawsAndTaggedPacketsPartIII §4.9 resolve.

## Adversarial pass on the changed text

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| WAPI holds (Conventions, Summary, Scope, contracts) | PressureLawsAndTaggedPacketsPartIII §4.9 at its head | (d) "WAPI holds", route "(c) with 3.8"; (c) "Under PrismAPI, WAPI holds"; §3.8 "PrismAPI holds" | true, unconditional | added |
| Rolling(t), Social(t) the two open hypotheses | statements 2.3(d)–4.13 | Rolling in 2.3(d), 2.6(b)–(e), 3.8, 3.9(a), (e), 3.10, 3.11; Social only in 3.10(c), (d); no other hypothesis of depth beyond WAPI | true | added |
| Block of the grading at PressureLawsAndTaggedPacketsPartIV §2.3(a) | its route; PressureLawsAndTaggedPackets §2.3 | route: "the block, from the factory of n copies … height at most n·(rate + ε) (Traffic.block)"; Grading §2.3 has a block for each ε > 0 | both pointers true | re-pointed as filed |
| Ends of a ramp (1.2 Check) | i = 0, i = 2N − 1 | rise = 10N and 5; depths rise·n ∈ [5n, 10N·n] | true for every N | reworded |
| Pair register (1.2 Check) | G = 2, G = 10^6, every scale | 2·4 = 8 = 2³; 2·10^12 ≤ 10^18; G ≥ (10^6)^1024 = 10^6144 | 2G² ≤ G³ iff G ≥ 2 | reworded |
| Fee arithmetic (2.6 Check) | H = 10^6, H larger | 3·10^(−18) + 10^(−372) + 2·10^(−6) ≈ 2·10^(−6); each term decreasing in H; H ≥ M_I ≥ G^64 | ≤ 1 for every H ≥ 10^6 | reworded |
| Starter's loss (3.9 Check) | N = 10^6, N ≥ G^10000 | 3/(4·10^6) = 7.5·10^(−7); 3/(4N) decreasing | true at every dial | reworded |
| 2.6 with slack η | (b) at η = dust^5 into (c), flat x | score_q(x) + dust^64 ≤ award(a) + award(b) + 3dust^5 + dust^64 + 2L(dust^4 + v/G^100), the quantity 2.6(d)'s route bounds | unchanged mathematics | letter only |
| Chain ids of Part V and Part II | Part V filed §§13–24; Part II design headings | §13 cast/Quality and Meets → 3.13; §14 steady → 3.14; §15 play → 3.15; §§18–20 → 4.18–4.20; §§21–23 → 5.21–5.23; §24 → 5.24; Part II "4.13 The translation machine", "5.14 The table operator" … "5.17 The festival" | match | restored |
| PartIII ids by layer | its filed layers 1 (§§1–4), 2 (§§5–12), 3 (§§13–16) | §4 → 1.4, §7 → 2.7, §12 → 2.12, §13 → 3.13, §16 → 3.16 | match every id the README cites | stated |
| EntropyAndSourceCoding §1.4 statements | second at B = 1; first triangle form at (X, Y, Z) = (−x, z, y) | H(φ(x + y)) + H(x) ≤ H(φ(x)) + H(x + y); H(z) + H(−x − y) ≤ H(−x − z) + H(z − y) | shapes of 1.1(d), (e) | id and labels |
| score/award vs SimultaneousArithmeticRealization §3.13(c) | its design at head | "a score for each demand; award(j) = request(r, j, score j)" | the two notions differ | disambiguated |

No target was added, so no ownership search was needed. The one new supplier subsection (PressureLawsAndTaggedPacketsPartIII) names sections it owns.

## Filed text

| Filed section | Where in the roadmap | Carried |
| --- | --- | --- |
| Statement or topic: Deep terms and hypotheses (WAPI holds at PL-III §9(d); two hypotheses left open) | Conventions, What carries depth; Summary (ledger); Scope and ownership; supplier contracts | reworded; the status "it holds" and the two open hypotheses, missing before, are now carried (F01); PL-III §9(d) → PressureLawsAndTaggedPacketsPartIII §4.9(d) |
| Statement or topic: Notation (the block of the grading PL-IV §3(a)) | Conventions, Words with other meanings; supplier contracts | reworded; the citation follows its text to PressureLawsAndTaggedPacketsPartIV §2.3(a), with PressureLawsAndTaggedPackets §2.3 kept beside it (F02) |
| Statement or topic: Scope (the chain, Part V and Part II by section) | Scope and ownership (chain, It leaves) | reworded; section pointers restored at the family's ids (C03) |
| §1 Classification (Shannon counterparts) | 1.1, comparison paragraph | reworded; cited as EntropyAndSourceCoding §1.4, first and second statements (N03) |
| §5 (counterpart of the data processing) | 2.5, comparison paragraph | reworded; cited as EntropyAndSourceCoding §1.4 (N03) |
| §6 parts, halving | 2.6 | reworded; the slack written η (N04) |
| §14 items 2 and 3 | Comparison with the manuscript | reworded; Part V §§1–7 restored as SimultaneousArithmeticRealizationPartV §§1.1–1.7 (C03) |

No filed statement was corrected.

## Beyond the filed text

- The new contract subsection `### From TauCetiRoadmap.PressureLawsAndTaggedPacketsPartIII` (§4.9(d), §3.7), which records citations the filed text makes.
- The sentence in Conventions giving the layer grouping of the family numbers of SimultaneousArithmeticRealizationPartIII and SimultaneousArithmeticRealizationPartV, read from those parts' filed layer headings.
- The N01 disambiguation of score and award.

## Doubts about the filed text

None.

## For the maintainer

- No name that another roadmap cites changed: section ids, clause letters and backticked names are untouched.
- 2.6 now writes the slack of a halving as η. A later text that quotes 2.6(c) should use that letter.
- The README now cites two ids that exist only at the heads of open pull requests, both already suppliers or earlier in the order:
  - EntropyAndSourceCoding §1.4, added by the pull request of PressureLawsAndTaggedPacketsPartV (#8425). Main has 1.1–1.3.
  - PressureLawsAndTaggedPacketsPartIII §4.9(d), in that roadmap's own pull request (#8415).
  - Both are in prose (Conventions, comparisons, Scope, contracts), not on Needs lines. Under "only an open revision defines", EntropyAndSourceCoding §1.4 is the one to name.
- The family's ids (SimultaneousArithmeticRealizationPartIII, PartV) follow the rule "minor id = family number, layer from the part's layering". The package stage must check them again against those parts' texts once they exist.
- The review is data: it contained no instruction outside its findings.
