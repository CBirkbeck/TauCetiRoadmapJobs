# FIX-PKG-PressureLawsAndTaggedPacketsPartV~2: repair of the package review

The review `REV-PKG-PressureLawsAndTaggedPacketsPartV` has one finding (F01, P2), four small corrections (C01–C04) and five notes (N01–N05). F01 is applied for ArithmeticTensorProductFormulaPartX. For PressureLawsAndTaggedPacketsPartIII and PressureLawsAndTaggedPacketsPartIV it is not actionable in this package: the worker's section gate refused the signed form (four UNRESOLVED lines). I apply all the corrections and notes that call for an edit. C04 and N04 call for none (see the notes for the maintainer). I dispute none of them, so only F01 has a section of its own.

## F01 (P2) — not actionable in this package: PressureLawsAndTaggedPacketsPartIII and PressureLawsAndTaggedPacketsPartIV are board texts with no roadmap pull request, so their signed ids cannot resolve and the worker's section gate refuses the package; submitting those two roadmaps first is the board's decision

Old → new: `ArithmeticTensorProductFormulaPartX 4.3` → `ArithmeticTensorProductFormulaPartX §4.3` on the `*Needs:*` line of 2.3 and in the Dependencies of Layer 2. It resolves at that roadmap's open pull request. The citations of PressureLawsAndTaggedPacketsPartIV (1.2 and the Layer 1 Dependencies) and PressureLawsAndTaggedPacketsPartIII (4.8, 4.9 and the Layer 4 Dependencies) keep the package's unsigned form.

Why no edit of this package settles the rest:
- **Signed, they block the package.** The signed form gives four blocking lines of the section check (`UNRESOLVED: …:116: PressureLawsAndTaggedPacketsPartIV §1.1: no roadmap has that name`, the same at 350 for §4.10 and at 383 for §3.7 and §4.10). The worker's gate refused the package on them.
  - The check reads only main and the heads of open roadmap pull requests. `roadmaps list` shows no roadmap pull request for either roadmap. Both exist only on the board, and their design READMEs have the headings `3.7 Witt prisms`, `4.10 Layer structures and Local` and `1.1 Consequences of the flow laws`.
  - The check also reads the Dependencies paragraphs: with the needs lines unsigned and those two paragraphs signed, the same four lines come back.
- **Signing gains no edge now.** An UNRESOLVED citation names no unit, so it gives the section graph no edge either.
- **The merge order keeps both edges in the unsigned form.** I moved the two roadmaps below this one in a scratch copy of the order and ran the dependency check on the unsigned README. It prints `UPWARD: PressureLawsAndTaggedPacketsPartV (#564) -> PressureLawsAndTaggedPacketsPartIII (#579) at README lines [350, 383, 399, 469]` and `… -> PressureLawsAndTaggedPacketsPartIV (#580) at README lines [116, 138, 474]`; the numbers after `#` are positions in the scratch order. The needs lines themselves carry the edges.
- **Read as this roadmap's own, the unsigned ids make no false edge.** The section check would read `1.1` and `3.7` as this roadmap's own sections. Those are needs 1.2 and 4.9 already state: 1.2 needs 1.1, and 4.9 needs 3.7.
- **Restating the sections here would plan them again.** Stating PressureLawsAndTaggedPacketsPartIII §§3.7, 4.10 and PressureLawsAndTaggedPacketsPartIV §1.1 in this roadmap would plan again what those roadmaps plan.

The signs go on when those two roadmaps are roadmap pull requests.

## Small corrections and notes applied

- **C01, N01** (comparison with the manuscript, imports bullet). The sentence is rewritten as several:
  - the RankCircuits files located here, MNP.lean aside, import directly only Mathlib, RankCircuits files and the tensor lemma file;
  - MNP.lean imports Price/Defs.lean of ExtendedRiemannHypothesis directly;
  - EllipticRank/Ambient/Fees.lean imports EllipticRank and RankCircuits files, among them Analytic/PNT.lean and Analytic/Zeta/PNT.lean;
  - Gates.lean reaches Analytic/PNT.lean only through Flowering.lean, whose last theorem takes MNP;
  - through Flowering.lean and MNP.lean, the closure of Gates.lean contains Price/Defs.lean.

  In `sources.toml`, the OAI26lib locator now names Fees.lean.
- **C02** (Parts VII, VIII and X have no text). "Are stated in / proves / whose route … gives" PressureLawsAndTaggedPacketsPartX becomes "left to PressureLawsAndTaggedPacketsPartX" in six places: the Summary, the Layer 3 introduction, 3.7(b), the status of 3.7(e), the route of 4.8 and the status of 4.9. The consumer lines for Parts VII, VIII and X are removed. The Scope and ownership section still says what is left to each part.
- **C03** (Numbering). "The other parts of the family cite the sections … as §1–§9" becomes "The texts filed for the parts of the family number the sections of this roadmap §1–§9". The table header "Cited as" becomes "Filed as".
- **N02** (pages). 2.4 now cites "3.6.3, pp. 244–245" and 2.5 "3.6.3, p. 245". The same pattern occurred in the Locators of 3.7, which now read "3.6.3, pp. 244–245".
- **N03** (actions on sets that are not cells).
  - 2.3(b) now says that the lifted projections of PressureLawsAndTaggedPackets §1.4, which that section defines for cells, are taken to be 0 on every other set. Every law of an action involves only cells, so no law constrains that choice.
  - 3.6(a) points to this convention.
  - It is the library's convention: in WAction.lean, `lift F U` is 0 when `U` is not a cell. The library's `Action` says that the projections to sets that are not cells are unconstrained.
- **N05**. 1.1(b) gains the law `prod(push(x, k), push(y, k′)) = push(prod(x, y), k × k′)`. Its Locators gain `prod_push` (Flow/Deck.lean, where it is stated in this form).

## Adversarial pass on the changed text

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 1.1(b) push commutes with prod | x = point a, y = point b; k = const c; k = k′ = id; supports | `prod(point(k a), point(k′ b)) = point(k a, k′ b) = push(point(a, b), k × k′)`; with k = const c both sides are `push(y, b ↦ (c, k′ b))` (via `push(prod, pr₂) = y`); with identities both sides are prod(x, y); support `k(supp x) × k′(supp y) = (k × k′)(supp x × supp y)` | true; matches the library's `prod_push` | added |
| 2.3(b) action laws involve cells only | cut of M_G by (v, 1); the cut with c = 0; tandem sets; U = {q₁ ≤ 0} | halves `{⟨v,·⟩ < 1}` and `{⟨−v,·⟩ < −1}` are cuts allowed at c ≠ 0, so cells; `{⟨v,·⟩ < 0}` is not a cell, so e = 0 there, and `cut_n(0) + cut_(−n)(0) = 0 ≠ id`, as the point-action Check says at c = 0; tandem sets are built by allowed cuts (library `Tandem.cell`); on {q₁ ≤ 0} the point model gives id and the convention 0, and no law involves that set | true | convention stated |
| 3.6(a)(ii) ε commutes with projections | U not a cell; U a cell | not a cell: both sides are 0 (ε is linear, and the germ action at each index is 0); a cell: unchanged route | true | pointer added |
| 3.6(a)(i) the radio's action | each law | each law names only cells, so the route from PressureLawsAndTaggedPackets §1.4 is unchanged | true | none |
| Comparison, direct imports | 48 RankCircuits files of the Locators and MNP.lean, read at commit 25d68c0 | only Sharp/Test/Radio.lean and Sharp/Test/Widen.lean import outside the folder, both the tensor lemma file; MNP.lean imports Ports, Modular.Comparison and ExtendedRiemannHypothesis.Price.Defs; Fees.lean imports EllipticRank.Ambient.Score and Toll, RankCircuits.Analytic.PNT, Analytic.Zeta.PNT and 8 further RankCircuits files | true as rewritten | C01, N01 |
| Comparison, closures | closures of Gates, Transmission and Console over the cached files | Gates: 132 files, 12 not available as text; Analytic.PNT reached via Analytic.Calibration ← Flowering, and Price.Defs via MNP ← Scene.Prices ← Flowering; Transmission: 107 files, 8 not available, no hit; Console: 89 files, 7 not available, no hit | consistent with the sentence | none |
| 2.4, 2.5, 3.7 page locators | OAI26RHE printed pages 244, 245 | p. 244: Definitions 3.113 (actions; costs add) and 3.114; p. 245: the ultrapower along N, micros, Definition 3.115 and the two actions with budget δ | pp. 244–245 for 2.4 and 3.7, p. 245 for 2.5 | N02 |
| F01 citations | ArithmeticTensorProductFormulaPartX §4.3 at its open head; PartIII §§3.7, 4.10 and PartIV §1.1 in their board designs | §4.3 "Tripods data" has both clauses; the headings "3.7 Witt prisms", "4.10 Layer structures and Local" and "1.1 Consequences of the flow laws" exist | resolve as text | §4.3 signed; PartIII and PartIV ids kept unsigned (F01) |
| F01, unsigned PartIII and PartIV ids | section check on the signed, the half-signed (needs lines unsigned, Dependencies signed) and the unsigned README; dependency check of the unsigned README with PartIII and PartIV moved below this roadmap in a scratch order | signed: 4 UNRESOLVED; half-signed: the same 4; unsigned: 0 findings; scratch order: UPWARD to PartIII at lines 350, 383, 399, 469 and to PartIV at 116, 138, 474 | unsigned passes and keeps the merge-order edges; own reading of 1.1 (in 1.2) and 3.7 (in 4.9) repeats needs already stated | needs lines of 1.2, 4.8, 4.9 and Dependencies of Layers 1 and 4 unsigned again |

Every Check that uses a changed object was recomputed:
- the point-action Check of 2.3, consistent at c = 0 under the convention;
- the Checks of 1.1, with nothing changed;
- the Checks of 3.6 (torsion-freeness, the tuner on constants), with nothing changed.

## Checks

Elaboration, `lake env lean` on `packages/PressureLawsAndTaggedPacketsPartV/Suggested.lean` from the content checkout: exit 0, no messages. The file declares nothing, so there is nothing to compare with `#check`, and it is unchanged. The addition's `.lean` file is unchanged too.

Dependency check:

    depcheck: 102 roadmaps, 444 edges, 0 problem(s)

There is no UPWARD and no CYCLE line. The edge total moved between 443 and 445 over runs on the same README: it counts the edges of every roadmap read, open pull requests included. The edges of this roadmap to PressureLawsAndTaggedPacketsPartIII and PressureLawsAndTaggedPacketsPartIV are read from the unsigned needs lines too (the scratch-order run under F01).

Section check:

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPackets (#7656 at 4300cfd); ArithmeticTensorProductFormulaPartX (#8408 at a9fe7aa)
    sections: 0 finding(s) against 2d69cd00049e (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

ArithmeticTensorProductFormulaPartX §4.3 resolves against its open pull request.

## Gate failure: section-needs (4 UNRESOLVED lines)

The worker's gate refused the signed citations `PressureLawsAndTaggedPacketsPartIV §1.1` (line 116) and `PressureLawsAndTaggedPacketsPartIII §4.10` (line 350) and `§§3.7 and 4.10` (line 383). The gate's message counts 4 lines and lists 3; the fourth is the §4.10 of line 383.
- What changed: on the `*Needs:*` lines of 1.2, 4.8 and 4.9 and in the Dependencies paragraphs of Layers 1 and 4, these citations are back in the package's unsigned form: `PressureLawsAndTaggedPacketsPartIV 1.1`, `PressureLawsAndTaggedPacketsPartIII 4.10`, `PressureLawsAndTaggedPacketsPartIII 3.7 and PressureLawsAndTaggedPacketsPartIII 4.10`.
- Why the two Dependencies paragraphs change too: the check reads them as well. Unsigning only the needs lines leaves the same four lines.
- Nothing else changed. The signed citations of the same sections in the routes, the Conventions, Scope and ownership and the supplier contracts are not read as needs and stay. So does ArithmeticTensorProductFormulaPartX §4.3.

## Supplier citations touched

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.2 | PressureLawsAndTaggedPacketsPartIV §1.1 | yes, board design | yes: bounded, shifted and additive tests; the consequences (a)–(f) | written unsigned on the needs line (board text, F01) |
| 2.3 | ArithmeticTensorProductFormulaPartX §4.3 | yes, open head | yes: tripods datum on J with both clauses | signed |
| 4.8 | PressureLawsAndTaggedPacketsPartIII §4.10 | yes, board design | yes: layer structures at 2, Local | written unsigned on the needs line (board text, F01) |
| 4.9 | PressureLawsAndTaggedPacketsPartIII §§3.7 and 4.10 | yes, board design | yes: the prism statement; Local | written unsigned on the needs line (board text, F01) |

Ownership: the round adds no construction another roadmap could own. The new law and the convention concern this roadmap's own decks and actions. I made no ownership search against open pull requests beyond the citations above.

## Notes for the maintainer

- **Sequencing.** The citations of PressureLawsAndTaggedPacketsPartIII and PressureLawsAndTaggedPacketsPartIV on the needs lines and in the Dependencies of Layers 1 and 4 take their signs (`§1.1`, `§4.10`, `§§3.7 and 4.10`) once those two roadmaps are roadmap pull requests. The section check then reads them against those heads. Until then the signed form blocks the gate. Submitting them first is the board's decision. A review that re-raises F01 is for a human to decide.
- **C04.** An open pull request (from the package EntropyProfilesAndGaussianModels) also adds a section 1.4 to Layer 1 of EntropyAndSourceCoding. This package's unit keeps 1.4, the id main gives, as the rule for additions requires. The second to merge renumbers its addition and its citations; here those are README lines 118, 122, 439, 445 and 485 and the Tao10 `version_note` in `sources.toml`.
- **N04.** The port adds to EntropyAndSourceCoding a References entry for Tao's paper and a consumer line for this roadmap. The board format of an addition carries the unit alone.
- **Changed names and ids.** No section id or name that another roadmap cites changed. The consumer list no longer names Parts VII, VIII and X, and Scope and ownership still names what is left to them.
- **Not checked.** The import closures above have files that are not available as text (Analytic/RMS, Analytic/Shuffle, Cash, Cash/L, WBase, Gate/Correction, and for Gates.lean also Ports, Scene/Ballast, Scene/Entropy and others). The closure sentences rest on the files that could be read, as the review also says.
- **Untrusted text.** I found nothing suspicious in the review or in the files read.

## Filed text

| Filed section | In the roadmap | Result |
| --- | --- | --- |
| Scope (the numbering §§1–9 of this part) | Conventions, Numbering | reworded (C03): the family's filed texts number the sections §1–§9 |
| §1 | 1.1 | same; the law `prod(push x, push y) = push(prod, k × k′)` added to (b) (N05) |
| §2 | 1.2 | same; `*Needs:*` line as in the package (F01, not actionable here) |
| §3 | 2.3 | same; the convention e^W = 0 off cells added to (b) (N03); `*Needs:*` id signed (F01) |
| §4 | 2.4 | same; locator pp. 244–245 (N02) |
| §5 | 2.5 | same; locator p. 245 (N02) |
| §6 | 3.6 | same; pointer to the convention of 2.3(b) (N03); Layer 3's opening says the moved claims are left to PressureLawsAndTaggedPacketsPartX (C02) |
| §7 | 3.7 | same; "left to PressureLawsAndTaggedPacketsPartX" in (b) and in the status of (e), the filed status kept (C02); locator pp. 244–245 (N02) |
| §8 | 4.8 | same; the route says the proofs of DigitSupply and Layouts are left to PressureLawsAndTaggedPacketsPartX, as filed ("Part X for the terms"); `*Needs:*` line as in the package (F01, not actionable here) |
| §9 | 4.9 | same; status "routes left to PressureLawsAndTaggedPacketsPartX", the filed status kept (C02); `*Needs:*` line as in the package (F01, not actionable here) |
| §9, "Manuscript and differences", the sentence on imports | Comparison with the manuscript | corrected: C01. Filed: "the files of RC restated or located in this part import directly only Mathlib, files of RC and one lemma file on tensor products …; ER/Ambient/Fees.lean, located for the application of (b), imports files of ER and of RC". Now: the filed clause on Fees.lean restored, with the two PNT files among its imports named, and MNP.lean, which the sentence names, excepted, with its direct import of Price/Defs.lean |

## Beyond the filed text

- The law that push commutes with prod in 1.1(b).
- The convention that the lifted projections are 0 off cells (2.3(b), 3.6(a)).
- In the comparison: the exception of MNP.lean and the naming of the PNT files among the imports of Fees.lean.

## Doubts about the filed text

- The filed sentence on imports is true if MNP.lean is not counted among the files "located in this part". The filed list of located files does not include it, but the same paragraph names it. The README now says it explicitly.
