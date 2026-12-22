# Triage report: TARGET-SimultaneousArithmeticRealizationPartIV (board issue #41550)

**Verdict: `part-ii`**, name SimultaneousArithmeticRealizationPartIV, base SimultaneousArithmeticRealization.
The brief for the design is `packages/SimultaneousArithmeticRealizationPartIV/target.md`.

## What I read

- The whole filed text, `packages/SimultaneousArithmeticRealizationPartIV/filed.md`. That is
  §§1–14 with Scope, Deep terms, Statuses, Owned elsewhere, Notation, Why and Sources.
- The board issues of the sibling targets, read-only: #41546 (Part I), #41548 (Part II), #41549
  (Part III) and #41551 (Part V). They have no board files, so I read the issue text for their layer
  partitions, their definitions of `Rolling` (Part II §5(d)) and tracks (Part II §18), and their
  citations of this part.
- The triage files on the board of the suppliers and neighbours:
  - ActivationOfProjectedProducts I and II;
  - SimultaneousFeasibilityOfPrices I, III and IV;
  - PressureLawsAndTaggedPackets I, III, IV, V, XI and XII.
- The README of PressureLawsAndTaggedPackets at the head of pull request #7656, for its ids (1.6
  tests, 2.1 the world rules).
- On main: ChannelCoding (1.4 "Memoryless use and tensorization") and EntropyAndSourceCoding
  (Layer 1).
- Sources, through the sources service, at commit 25d68c0 of openai/math:
  - the manuscript (paper.pdf);
  - the library files Gate/Cash/Tensor.lean, Gate/Cash/Receipt.lean, Gate/Bridge/Link.lean,
    Gate/Lesson/DPI.lean and Gate/Lesson/Triangle.lean.

## Searches and findings

**Duplicates.**
- *Main and the open heads.* `roadmaps grep` on main and every open head finds no match for any of
  these: "near-winner", "Tensorization of optimal", `award(`, "Simultaneous arithmetic realization",
  "SimultaneousArithmeticRealization", "EllipticRank/Gate".
  - "optimal score" matches only MathematicalStatisticsAsymptotic and MathematicalStatisticsNonparametric
    (rank tests: another object).
  - "receipt" and "halving" match only unrelated uses (EtaleDualityAndPerverseSheaves,
    GolombRulersAndPlanarGapCertificates; many roadmaps for "halving").
- *Board packages* (triage files, filed texts, READMEs), searched for near-winner, Tensorization,
  award, receipt, halving, Stain, and the library paths Cash/, Gate/Lesson, Gate/Bridge, Gate/Ord and
  Gate/Tag. The only hits on this theory are mentions of this target by its suppliers' triages:
  - SFP III's G3, on §1(e);
  - PL-XI, on homonyms;
  - the id tables of AOPP I, AOPP II, SFP I, PL-IV and PL-V.
  - Everything else is a homonym: receipts in SFP III §14, stains in PL-XI §10(d), and "halving" in
    unrelated packages.
- *Tau Ceti and Mathlib.* No receipts, awards, kits, decks or traces. Mathlib's
  `Finset.le_sum_of_subadditive` has no error term and no depth, so it is not G5's statement.
  - Every Mathlib name the routes use exists at the pin: `csSup_le`, `le_csSup` and
    `exists_lt_of_lt_csSup` (Order/ConditionallyCompleteLattice/Basic.lean), `csInf_le` and
    `exists_lt_of_csInf_lt` (by `to_dual` there), and `Fintype.sum_sigma` (by `to_additive`,
    Data/Fintype/BigOperators.lean).

**Merge.** No open target or design plans this theory. Part V consumes it. Parts I–III cite it only
in the shared Scope chain (§§8(e), 10(d), 11). Part III's single "Part IV §§2, 10, 11" citation is
PressureLawsAndTaggedPacketsPartIV's, not this part's, so there is no cycle.

The only shared statements are two clauses of §1:
- *§1(e) is an instance of SFP III §13(c).* SFP III's triage (G3) found this. I re-checked the
  instantiation: τ = start(s ∪ t), A = roots(t, 0), with the signals −x, y, z. The price term is
  −H₀(s, z) by §1(b).
- *§1(d) is an instance of the general data-processing bound* that SFP IV's triage (G5a) asks its
  design to add as §4(c). Take τ = start(s ∪ t), A = roots(t, 0), G = roots(s ∪ t, 0), φ = f and −y
  for y, with the bid of §1(c), second clause, lowered by dropping tap(y, 0). I checked each
  hypothesis: the sandwich G ≤ A + x ≤ G, liveness of −y at A, the bid, and the identity
  f∘x − f∘(−y) = f∘(x + y).
  - The filed SFP IV §4(a) (φ = right only) does not cover it.
  - SFP IV's triage says that "nothing else on the board" plans a data-processing bound for trace
    prices. This target does plan one, but as an instance, so ownership stays with SFP IV.
  - G3 of the brief makes both clauses corollaries, with fallbacks.

Two clauses in instance form do not make two designs plan the same theory, so this is not a merge.

**Part II or new.** The family is filed as five parts. This part continues it in the same
direction: suppliers I–III come before it and consumer V after it. Following the board's convention
for later parts of a family, the verdict is `part-ii` with Part I as Base.

## Checks of the mathematics that change the brief

- **`Rolling` is traffic (G4).** Part II §5(d) (issue #41548) defines `Rolling` as traffic together
  with e ≤ vol for every pile. Filed §13(a) concludes that e(x) ≤ vol(a) for every pile.
  - The library confirms this. `Pile.cap` (Gate/Bridge/Link.lean, `OAI26lib` line 100) proves
    `x.e ≤ a.vol` for every pile with no hypothesis. It uses a seat, `steady`, and `Track.cap`.
  - Receipt.lean opens its `Rolling` argument only through `C.cap`, in `score_le` and
    `score_merit` (`OAI26lib` lines 59–69). Its later lemmas (lines 159–212) only pass the argument
    on to these two.
  - Hence `Rolling(t)` holds iff the kit has traffic. This is new clause §13(g), T1.
  - Part V §14(b) proves `Rolling` from a house under WAPI, and §14(e) proves `Social` from a house
    under WAPI and the prism statement (issue #41551). Recorded in Risks.
- **Dyadic splitting (G5).** I checked that the induction of filed §8(d) (`Series.depth`,
  Cash/Tensor.lean, `OAI26lib` lines 104–137) uses only these facts:
  - the binary split with the summed fee, for nonempty families;
  - the singleton bound;
  - the empty bound.

  So it holds for any real function on subsets. I checked the abstract induction by hand, including
  the split T = S and the absence of any sign condition. New clause §8(f), T1. It is also the one
  headline `Suggested.lean` can state at the pins (G8).
- **The headline matches the library.** `Receipt.Series.tensor` (`OAI26lib` lines 149–166) has the
  hypotheses of filed §8(e): a series, `Rolling`, at most H members, and any entry. Its conclusion
  is score ≤ Σ (award + fee). The structure `Series` (lines 26–31) has the filed basic and flat
  clauses.
- **The manuscript comparison** (filed §14) agrees with Definition 9.4 and Theorem 9.6. The relevant
  text is `OAI26TSF` lines 11341–11380, on printed p. 228.
  - The score has the form −h + L·e − 2L·𝔼 e(output), and S is a mean over tiers of tier suprema.
  - The joint bound carries a charge over E_65 plus δ_8.
  - The converse half is stated, and the library does not prove it.

## Locators

- *Manuscript.* The filing cites the lines of build/main.tex. Those are replaced by printed numbers
  and pages, and every running head was checked:
  - Section 9.1 and Definitions 9.1–9.3 are on p. 227 (`OAI26TSF` lines 11290–11334);
  - Definition 9.4, Example 9.5 and Theorem 9.6 are on p. 228 (lines 11335–11380);
  - the two passages are on p. 230 (lines 11431 and 11466);
  - Lemma 9.7 is on p. 231 (line 11498);
  - the proof of Theorem 9.6 is on p. 233 (line 11621);
  - Theorem 9.27 is on p. 260 (line 12961).
- *Library.* Every filed line number I could check is four lines short at commit 25d68c0. The
  examples, as filed against actual:
  - `Series` 22 against 26, and `Series.tensor` 145 against 149;
  - `Receipt` 19 against 23, `award` 143 against 147, and `Near` 202 against 206;
  - `Player` 26 against 30, `Pile.cap` 96 against 100, and `fountain` 105 against 109;
  - `Over` 18 against 22, and `dpi` 87 against 91;
  - `Over.triangle` 16 against 20.

  The brief (G6) asks the design to cite by declaration name at a pinned commit. The declaration
  names of §§4–7 and 9–13 that I did not open (Grade, Cut, Part, Pi, Bill, Invoice, Pad,
  Competition, Batch, Play, Roster, Display, Share, Release, Rise, Screen, Stock, Line) are the
  filing's. The design re-reads them.

## Sources

- `OAI26TSF` and `OAI26lib` are fetched and certified (`author-page`, Apache-2.0, the authors' own
  repository). They are recorded in `packages/SimultaneousArithmeticRealizationPartIV/sources.toml`
  with the keys used by the SimultaneousFeasibilityOfPrices manifests.
- No text is missing, and no `needs-references.toml` was written.

## Notes for the worker

- *For SFP IV's design.* This part needs the general φ of that triage's G5a (its new clause §4(c))
  for §1(d). It is a concrete consumer of the clause.
- *For SFP III's design.* This brief adopts §1(e) as a corollary of its 4.13(c), as its triage
  proposed.
- *For Part V's design.*
  - `Rolling` reduces to traffic (§13(g)).
  - The id scheme of G1 maps its citations.
- *Untrusted text.* No fetched text, issue body or filed text contained instructions addressed to
  me. Nothing suspicious to report.
