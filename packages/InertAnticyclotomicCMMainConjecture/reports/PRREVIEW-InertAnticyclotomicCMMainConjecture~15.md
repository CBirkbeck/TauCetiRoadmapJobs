# Review of InertAnticyclotomicCMMainConjecture (pull request #5277 at e68a414)

**Verdict:** accepted

**Summary.** Accepted: an incremental re-review in which the folder has not changed since `6dc83a9` (0 lines), together with a check of the pull request's title and description against this head. What they say about this roadmap agrees with the head: its four supplier gaps are closed by AnticyclotomicLocalUnits §4.6, IntegralIwasawaTheory §4.6, PadicMeasuresIwasawaAlgebras §4.8 and two theorems of the pinned Tau Ceti; the one commit of the pull request since `6dc83a9` changes AnticyclotomicLocalUnits §4.1 and its Lean file only, which this roadmap does not cite and which the description states. There is no finding and no small correction; three format notes carried from the previous review, none blocking. For the human reviewers: Brumer's paper is cited by locator only.

## N01 — Untouched text: README Summary, line 3, says the roadmap is "following" two papers

The sentence ending "following Burungale, Kobayashi and Ota (BKO21) and Agboola and Howard (AHII05)" presents sources as the plan, while the layers are arranged as neither paper is. "The results are those of …" would say what is meant.

## N02 — Untouched text: the route of §3.4, line 423, is one paragraph of about 1,100 words

It runs six separate arguments together. Paragraph breaks at those points would let an implementer find the step a later section cites.

## N03 — SmoothRepresentationsOfLocalGroups §SR.5.4 is added by this pull request and by #4856

This roadmap does not cite that section; for the record of the pull request: the second to merge renumbers its addition and its citations.

## Previous findings

- The previous review (at `6dc83a9`) had no finding and no small correction.
- N01, N02 (format notes on untouched text) — not repaired, carried above; the folder is unchanged.
- N03 (two adders of SmoothRepresentationsOfLocalGroups §SR.5.4) — still so at this head, carried above.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result |
|---|---|---|---|
| Description: AnticyclotomicLocalUnits §4.1's auxiliary field (2 splits, p inert, p∤h_K, every odd p) is proved at the pin | p=3, 5: ℚ(√−7); p=7: ℚ(√−15); p=2 | −7≡1 mod 8; (−7/3)=(2/3)=−1; (−7/5)=(3/5)=−1; h=1. −15≡1 mod 8; (−15/7)=(−1/7)=−1; h=2, 7∤2. p=2: split and inert incompatible, excluded by `hp2` | agree; pinned theorem has the binders `p.Prime`, `p ≠ 2` and the six clauses |
| Description: the multiplicity of the prime of a finite character in a characteristic divisor is the order of vanishing of the characteristic polynomial (README §5.5) | p=3, M=Λ/(g²)⊕Λ/(T), g=T²+3T+3, ρ of order 3 and ρ trivial | length at (g) is 2, root multiplicity of T·g² at ζ₃−1 is 2; length at (T) is 1, multiplicity at 0 is 1 (g(0)=3≠0) | agree |
| Title and description: "45" declarations in "8 consumer roadmaps", "25 … 2 … 1 … 17" | sums of the description's own breakdown | 25+2+1+17 = 45; this roadmap: 3 of the 25 and the 1 in Tau Ceti = its 4; README has 0 `gap:` tokens at this head | agree |
| Description: "35 new units in 16 supplier roadmaps" | rows of the New units table | 16 rows; 1+3+3+2+4+2+1+1+1+6+1+1+1+1+6+1 = 35 | agree |
| Description: "Fourteen existing sentences of suppliers are corrected" | its own breakdown | 6+1+1+6 = 14 | agree |
| Description: "README files (24) and eight Lean files" | files changed against the merge base | 32 files in 24 folders: 24 `README.md`, 8 `Suggested.lean`; the eight are the eight the paragraph names, AnticyclotomicLocalUnits among them | agree |
| Description, New units table: three units "for" this roadmap | headings at this head | AnticyclotomicLocalUnits `### 4.6 Wiles reciprocity …`, IntegralIwasawaTheory `### 4.6 Leopoldt for abelian extensions of imaginary quadratic fields`, PadicMeasuresIwasawaAlgebras `### 4.8 Restriction of scalars …` | agree |

The diff changes no statement of this folder; the rows of untouched statements stand as in the previous review, of `6dc83a9`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| (no section changed since `6dc83a9`) | AnticyclotomicLocalUnits §4.6; IntegralIwasawaTheory §4.6; PadicMeasuresIwasawaAlgebras §4.8 | yes, all three headings present at this head | yes, as verified earlier; since `6dc83a9` only AnticyclotomicLocalUnits §4.1 changed (one sentence reworded, an *In Tau Ceti:* line added), and this README cites §§0.1, 0.5, 1.2–1.5, 2.4, 3.1, 3.2, 3.6, 4.2, 4.4, 4.6, 8.2, 8.4, 8.5 of it, not §4.1 | re-resolved because the description names them |

- Changed lines since `6dc83a9`: 0 in the folder. The pull request's one commit since then changes AnticyclotomicLocalUnits (README §4.1 and `Suggested.lean`, which drops `exists_auxiliaryQuadraticField`); this README names neither that declaration nor §4.1. The other changes come from a merge of main.
- Source locators checked: none anew; no passage changed, so the seeded sample falls in no changed text.
- Library declarations opened at the pin: `TauCeti.NumberField.exists_auxiliaryQuadraticField` (TauCeti/NumberTheory/NumberField/Quadratic/AuxiliaryField.lean), `TauCeti.Iwasawa.charDivisor_apply_eq_rootMultiplicity_sub_one` (TauCeti/RingTheory/Iwasawa/RootMultiplicity.lean), `TauCeti.Iwasawa.charIdeal_eq_span_C_pow_mul_charPoly` (TauCeti/RingTheory/Iwasawa/LambdaInvariant.lean); all three exist as the description says; `lake-manifest.json` is unchanged since `6dc83a9`.
- Cross-roadmap citations resolved at this head: 3 (table above).
- Supplier order: `depcheck: 29 roadmaps, 128 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `Suggested.lean` exits 0 with no message; the file declares nothing (its docstring says which headlines are not statable and why), so there is nothing to probe. The automatic checks passed on this head; every change of the pull request against its merge base lies in one of the 24 roadmap folders it owns.
- The pull request's text: title and description read as quoted (the quote is cut inside the paragraph after the table of declarations not closed; what follows the cut is outside this check). Each sentence about this folder agrees with the head; the folder's change against the base (44 lines of README, no heading or declaration removed or added) is the replacement of four gap declarations by citations, which the description states. The other open pull request that changes this roadmap, #5417, merges cleanly with this head.
- Overlap check: read AnticyclotomicLocalUnits, ModularIwasawaMainConjecturesPartII, NonordinaryCMSpecialValues; Wiles reciprocity in dual-exponential form is owned by AnticyclotomicLocalUnits (§§4.3, 4.6) and cited here; nothing shared.

Source independence: changed passages only: none changed since `6dc83a9`, so 0 passages compared with 0 sources; BRU67 not read. No layer added, removed or reordered, so the arrangement was not compared again; the earlier full review counted BKO21 as the largest share, 33 of 96 locators, contents independent.

Research link: The headline targets are Theorems 6.1 and 6.2 of Burungale–Kobayashi–Ota (2021), resting on Agboola–Howard (2005, 2006), Rubin (1991) and Billot (1986); Brumer's 1967 theorem (Ax–Brumer) discharges Billot's Leopoldt hypothesis. Rests on the README's References and BIL86 p.353.

## Not verifiable

- BRU67 (Brumer 1967, pp.121–124): recorded as waived, not read; untouched by this change.
- Kato93, Chapter II, Theorem 2.1.7, cited by AnticyclotomicLocalUnits §4.6: recorded there as uncertified, not read.
- The part of the description after the cut: not quoted to this review, not checked.

## Source issues

- none

## For the human reviewers

- Not tested: BRU67 is cited by locator only (waived). Leopoldt for abelian extensions of imaginary quadratic fields (README lines 503, 851) was checked against IntegralIwasawaTheory §4.6's argument, not Brumer's text.
- Licence, carried over from the earlier reviews: the cached BKO21 text, recorded as an institutional-repository copy, carries a publisher-archive download footer on each page.
