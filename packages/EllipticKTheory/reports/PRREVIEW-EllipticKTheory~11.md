# Review of EllipticKTheory (pull request #7211 at 77ffc65)
**Verdict:** accepted

**Summary.** Accepted: no blocking finding remains. The mathematical specification is unchanged since the previous review, and the fingerprint record now classifies all 21 affected units correctly. There are no small corrections and one remaining format note; no additional human decision is identified.

## N01 — Five supplier names still look like declarations but are not declared

In the KTheoryFiniteLocalFields contract of `TauCetiRoadmap/EllipticKTheory/README.md`, lines 2686–2698, `blochGabberKato`, `motivicCycles`, `motivicToK`, `geisserLevine_motivicConcentration` and `geisserLevine_fieldComparison` occur in neither supplier file at this head or on main. Cite their existing section numbers alone, or write these proposed names in prose.

## Deferred findings

- D01 — stands
- D02 — resolved: the record now classifies all 21 units as editorial, with the matching digest and a note covering weight-one and field-limit citations.

## Previous findings

- The report at `9b45194` had no R findings.
- C01 — not repaired: deferred (D01).
- C02 — repaired: `goals/fingerprint-changes/ArithmeticKTheory-84f203c4.toml`, lines 25–31, now records 21 editorial units and the matching digest, including the weight-one and field-limit citation repair.
- N01 — not repaired: the five names remain in the supplier contract, lines 2686–2698; carried as N01.

## Verified sound

Incremental re-review of 43 changed lines since `9b45194`. Both `README.md` and `Suggested.lean` are byte-for-byte unchanged. The changes in `PROGRESS.md` and `STATUS.md` equal the merge-base text and are inherited from main, not authored by this pull request. The representative computation below tests §7.4, cited by that progress update.

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §7.4 last rational place | Zero candidate; any degree-one place | Every tame value is 1; the remaining norm and value are both 1 | Boundary case holds | None |
| §7.4 normed reciprocity | k=𝔽₂(s), K=k(t), {s,t²−s} | Degree-two tame value s has norm s²; infinity contributes s⁻²; product 1. Unweighted product s⁻¹≠1 | Inseparable multiplicity retained | None |
| §7.4 degree-one hypothesis | y²=x³+1 over ℚ; {x−1,−1} | At x=1, tame=−1 in ℚ(√2), norm=1; infinity=1 and all other values=1 | Norm one does not imply tame one in degree two | None |

The rows for untouched statements stand as in the previous review, of `9b45194`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 7.4 | K2SymbolsBrauer §10.30 | yes, on main | yes | Finite-support normed reciprocity over every function field; no separability restriction |

- Sources: one locator reopened, Weibel V.6.12.1, printed pp.416–417; it supplies the normed reciprocity used in §7.4. No seeded target lies in a changed README passage.
- Library: opened `TauCeti/FieldTheory/FunctionField/Place/Residue.lean`, lines 150 and 240: `Place.normResidue` uses the field norm; a constant contributes its residue-degree power.
- Fingerprints: all 21 Layer 4–5 units retain their requirements; the base-to-head changes replace comparison requests with citations. The refreshed editorial record is read as intended for every unit, with no unclassified transition.
- Automatic gate: every check passed, including the targeted build, dependency, section and supplier-gap checks. Two supplier gaps remain inherited and deferred as D01. Independent dependency output: `depcheck: 169 roadmaps, 1184 edges, 0 problem(s)`. Independent section output: `sections: 0 finding(s) against 0e80dd520642 (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration: `lake env lean` on `TauCetiRoadmap/EllipticKTheory/Suggested.lean` succeeded with six `declaration uses sorry` warnings and no others. All 14 declarations are unchanged; no new signature or padding probe was needed.
- Pull request text: its EllipticKTheory paragraph accurately identifies the existing-roadmap revision, comparison citations, affected sections and contracts, and two unchanged requests. No section or Lean declaration was removed; no new supplier is introduced by this incremental update.
- File scope: the diff outside the named roadmap folders and own fingerprint record is empty; `core = true` is present. The README supplied by overlapping pull request #6810 equals main, so no competing revision needs ordering here.
- Filed text: none found.

Overlap check: read the main scopes of KTheoryFiniteLocalFields, K2SymbolsBrauer, ArithmeticKTheory and SchemeKTheoryOperations, and EllipticKTheory at #6810. K2SymbolsBrauer §10.30 owns general tame reciprocity; EllipticKTheory §7.4 applies it to candidates and the last rational place. The remaining ownership audit stands as in `9b45194`; no new object is planned in this update.

Source independence: changed passages only; zero README or Lean passages changed, and the two generated files are inherited from main. One representative passage, §7.4, was additionally compared with one source, weibel V.6.12.1, without copied expression. Largest share remains weibel, 64 source mentions in the previous audit. No layer was added, removed or reordered, so arrangement was not compared again.

Research link: Layer 5 is Harder's theorem (Invent. Math. 1977) and the finite-field K-groups of Weibel's K-book VI.6.4–6.7. Layers 6–7 build the integral K₂ classes of Bloch (ICM 1978) used in Dokchitser–de Jeu–Zagier's tests of Beilinson's conjecture (2006) and in Dummigan–Golyshev–de Jeu–Kerr on the 2-part of Bloch–Kato (2026). This rests on the README's references.

Scope: mainstream mathematics — the change adds no section, target or source. The headlines rest on Weibel's K-book (AMS GSM 145, 2013, as recorded), Harder, Invent. Math. 42 (1977), and Bass–Milnor–Serre, Publ. IHÉS 33 (1967); the last two were verified from their GDZ and Numdam records. No cited author is the pull request's author.

## Not verifiable

- bloch and young remain settled as waived; geisser-levine and grayson remain settled as uncertified. No new source request.

## Source issues

- none

## For the human reviewers

- none
