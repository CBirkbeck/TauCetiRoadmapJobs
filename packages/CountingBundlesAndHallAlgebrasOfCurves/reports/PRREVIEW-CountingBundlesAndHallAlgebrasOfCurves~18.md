# Review of CountingBundlesAndHallAlgebrasOfCurves (pull request #4856 at 6370523)

**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of 0 changed lines since `146eab3`, and a reading of the title and description as they now stand. The folder is identical to the one the previous review accepted, EndoscopicTransferAndUnitaryTraceComparison §3.20 (the one section its change against `main` cites) is unchanged, and every sentence of the title and description that concerns this roadmap, with the counts that could be recomputed, agrees with the head. No finding; two small corrections and one format note, all carried over on text this pull request does not touch, none blocking. Nothing is left for a human to decide.

## C01 — Untouched text: §0.2 and `bundleDegree` in `Suggested.lean` restate a definition the pinned Tau Ceti has

The pinned Tau Ceti declares `TauCeti.AlgebraicGeometry.FiniteLocallyFreeSheaf.FixedRank.vectorBundleDegree` in `TauCeti/AlgebraicGeometry/VectorBundle/Degree.lean`, with the body of `bundleDegree` (the Euler characteristic of E minus r times that of the structure sheaf; on O(1) over P¹ both give 2−1=1), and the README has no `*In Tau Ceti:*` line. §0.2 is this roadmap's own item and keeps its statement. For a separate pull request: an `*In Tau Ceti:*` line in §0.2 naming the declaration, and `absIndecCount` stated with `FixedRank.vectorBundleDegree k E` in place of the local copy.

## C02 — Five supplier contracts of this roadmap stay declared, as on `main`

The supplier contracts still carry `gap:coherent-ext-serre-duality` (SchemeAndStackFoundations), `gap:reductive-character-git` (AlgebraicModuliForArithmeticGeometry), `gap:complete-adams-series` (HabiroNahmSeries), `gap:macdonald-admissibility` (QSeriesPartitionsAndMockModularForms) and `gap:affine-bundle-compact-shift` (EtaleDualityAndPerverseSheaves). All five are on `main`, and this pull request does not claim to close them. Each is repaired as the good-lines contract was here: state it in the supplier as a new section at the end of its layer and cite that section, or state it in this roadmap if it is special to it.

## N01 — Untouched text: README lines cite sources by line numbers of a private text extraction

The README has 113 locators of the form "S16 line 2365" or "MS14 line 386" (the latter in the locator sentence of §7.1). A reader holding the paper cannot resolve them; the section, theorem and printed page stand beside each one, so the "line N" parts can be dropped in a separate pull request.

## Previous findings

The review of `146eab3` had no finding (no R-numbered point). Its small corrections and format note:

- C01 of that review — not repaired (untouched text): `bundleDegree` is still defined in `Suggested.lean`, and §0.2 names no Tau Ceti declaration; restated as C01 above.
- C02 of that review — not repaired (inherited from `main`, not blocking): the five "must provide" contracts stand in the supplier contracts; restated as C02 above.
- N01 of that review — not repaired (untouched text): restated as N01 above.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result; change |
|---|---|---|---|
| §7.1 *Needs:* cites EndoscopicTransferAndUnitaryTraceComparison §3.20; chart rank `N = d − r·deg L + r(1−g)` vs Riemann–Roch | g=1, r=2, d=3, deg L=0; P¹, r=1, V=O(d), L=O(−n) | g=1: N=3−0+0=3=χ(L⁻¹⊗V); P¹: N=d+n+1=h⁰(O(d+n)) | agree; none |
| §7.1 bound d>binom(r,2)(2g−2) vs MS14 Corollary 3.3 | r=1; r=2, g=2 | MS14: degree >binom(r,2)·l, l=2g−2; r=1: d>0; r=2, g=2: d>2 | agrees; none |
| Supplier paragraph and ownership bullet: "over finite fields whose characteristic does not divide r!" vs §3.20(d) | char 2, r=2; r=3 | r!=2, 6; §3.20 (a)–(c) carry no characteristic hypothesis, (d) alone needs k finite, char∤r! | match; none |
| Description: "95" gaps, "82 new units in 23 supplier roadmaps", "README files (48) and six Lean files" | recount | 88+7=95; new-units table: 23 rows, 82 ids; diff against `main`: 48 `README.md`, 6 `Suggested.lean`, 48 folders | agree; none |
| Description: this roadmap "names §3.20 in the *Needs:* lines of §§7.1 and 7.3, the Layer 7 dependencies, its supplier contract … and its scope and ownership list" | folder diff against `main` | 5 changed lines: §7.1 *Needs:*, §7.3 *Needs:*, Layer 7 dependencies, ownership bullet, supplier paragraph; no other line | agrees; none |

The rows for untouched statements stand as in the previous review, of `146eab3`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §7.1 | EndoscopicTransferAndUnitaryTraceComparison §3.20 | yes (new in this pull request; text unchanged since `146eab3`) | yes | (c) locally free open as the stack of canonical Higgs bundles; (d) comparison with §3.6 |
| §7.3 | EndoscopicTransferAndUnitaryTraceComparison §§3.6–3.7, 3.20 | yes | yes | (a)–(b) charts `[H_L/GL_N]` and the semistable open inside one chart |

- Changed passages: none in the folder since `146eab3` (0 lines). In EndoscopicTransferAndUnitaryTraceComparison, the nine lines changed since `146eab3` lie outside §3.20 and outside §§3.6–3.7; its downstream-consumers paragraph still names this roadmap for §3.20.
- Source locators checked in the text: 1 (MS14 Corollary 3.3, MS14 line 386). No seeded target lies in a changed passage; the 15 were not re-read.
- Library declarations opened at the pin: 1 (`FixedRank.vectorBundleDegree`, `TauCeti/AlgebraicGeometry/VectorBundle/Degree.lean`).
- Title and description: read in full at this head. Besides the rows above: the new-units table lists §3.20 under EndoscopicTransferAndUnitaryTraceComparison; the shared-folders list says this folder is also changed by #4811, with the rule for the second to merge; #4811 changes other lines of this README (the HabiroNahmSeries citations and contract), none of the five lines this pull request changes. No heading, layer or Lean declaration of the folder is removed or added, and the description claims none.
- Automatic checks: all passed on this head. Dependency check: `depcheck: 28 roadmaps, 141 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.
- Elaboration: `lake env lean` on `Suggested.lean` gives only the two `sorry` warnings (lines 89, 99).
- Changes outside the folder: all 54 files the pull request changes are a `README.md` or `Suggested.lean` of one of its own roadmap folders.
- Record: no layer or item removed or retitled against the merge base.

Overlap check: read TopologicalMirrorSymmetryForHitchinSystems and SymmetricFunctions as in the previous review; the list of roadmaps closest in results is empty; nothing shared. Two-adder note: EndoscopicTransferAndUnitaryTraceComparison §2.17 is added by several open pull requests (the second to merge renumbers its addition and its citations); this roadmap cites only §3.20, which no other open pull request adds.

Source independence: changed passages only; none changed, so no new passage was compared (the previous review compared 2 passages with 2 sources, none shared); largest share S16, as in the previous review; the diff adds, removes or reorders no layer, so the contents were not compared again.

Research link: Layers 4–6 prove Schiffmann's theorem (S16, 2016) that counts of absolutely indecomposable bundles on curves over finite fields are specializations of universal elements; Layers 7–8 give the Mozgovoy–Schiffmann Higgs count (MS14, 2014), Layer 10 Mellit's integrality and degree independence (M18, 2018; M20, 2020). Rests on the README summary and S16 §§1, 6.

## Not verifiable

- M20, FH58, SPR66, HES81: settled as uncertified and cited by locator only; no changed passage depends on their text.
- The description's count "26 consumer roadmaps" and its split "80 of the new units and 8 of sections that `main` already had" were not recounted; they concern the other folders.

Automatic checks set aside as false positives: none.

## Source issues

- **Error** in S16 at §6.2, p.337: the source says the stack of Higgs sheaves of class (r,d) has dimension 2(g−1)r²; it should be that this is its virtual dimension, the stable open having dimension 2(g−1)r²+1 (rank one: 2g−1); affects nothing.

## For the human reviewers

- none
