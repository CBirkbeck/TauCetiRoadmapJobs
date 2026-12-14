# Review of InertAnticyclotomicCMMainConjecture (pull request #5277 at 6dc83a9)

**Verdict:** accepted

**Summary.** Accepted: an incremental re-review in which the folder has not changed since `f57e67f` (0 lines), together with a check of the pull request's title and description, which changed since, against this head. What they say about this roadmap agrees with the head: its four supplier gaps are closed by AnticyclotomicLocalUnits §4.6, IntegralIwasawaTheory §4.6, PadicMeasuresIwasawaAlgebras §4.8 and two theorems of the pinned Tau Ceti, and the new counts they give for the whole pull request (45 declarations in 8 consumers, 35 new units in 16 suppliers, 24 README files and eight Lean files) match the diff. There is no finding and no small correction; three format notes carried from the previous review, none blocking. For the human reviewers: Brumer's paper is cited by locator only.

## N01 — Untouched text: README Summary, line 3, says the roadmap is "following" two papers

The sentence ending "following Burungale, Kobayashi and Ota (BKO21) and Agboola and Howard (AHII05)" presents sources as the plan, while the layers are arranged as neither paper is. "The results are those of …" would say what is meant.

## N02 — Untouched text: the route of §3.4, line 423, is one paragraph of about 1,100 words

It runs six separate arguments together. Paragraph breaks at those points would let an implementer find the step a later section cites.

## N03 — SmoothRepresentationsOfLocalGroups §SR.5.4 is added by this pull request and by #4856

This roadmap does not cite that section; for the record of the pull request: the second to merge renumbers its addition and its citations.

## Previous findings

- The previous review (at `f57e67f`) had no finding and no small correction.
- N01, N02 (format notes on untouched text) — not repaired, carried above; the folder is unchanged.
- N03 (two adders of SmoothRepresentationsOfLocalGroups §SR.5.4) — still so at this head, carried above.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result |
|---|---|---|---|
| Description: the multiplicity of the prime of a finite character in a characteristic divisor is the order of vanishing of the characteristic polynomial (§5.5, line 652) | p=3, O=ℤ₃, M=Λ/(g²)⊕Λ/(T), g=T²+3T+3=Φ₃(1+T), ρ of order 3 | P_ρ=(g); length of M at (g) is 2 (T a unit there); F_M=T·g², root multiplicity at ζ₃−1 is 2 | agree |
| Same, trivial character on the same M | ρ trivial, ζ=1 | length at (T) is 1 (g(0)=3≠0, g a unit there); F_M=T·g², multiplicity at 0 is 1 | agree |
| Description: a generator of the characteristic ideal is the polynomial times a power of the uniformiser and a unit | M=Λ/(9g) over ℤ₃ | char ideal (9g); μ=2, F_M=g, ϖ^μ·F_M=9g; at ζ₃−1 the factor 9 is nonzero, order of vanishing 1 | agree; the ϖ-power adds no vanishing |
| Title and description: "45" declarations in "8 consumer roadmaps" | distinct gap tokens per README, merge base → head | 12→0, 2→0, 13→0, 1→0, 3→0, 4→0 (this roadmap), 8→0, 7→5: 12+2+13+1+3+4+8+2 = 45 in 8 READMEs | agree |
| Description: "25 of the new units, 2 of sections that `main` already had, 1 … in the pinned Tau Ceti, and 17 … consumers now state themselves" | sums from the description's own breakdown | 25+2+1+17 = 45; 17 = 3+1+2+1+10; this roadmap: 3 of the 25 and the 1 in Tau Ceti = its 4 | agree |
| Description: "35 new units in 16 supplier roadmaps" | rows of the New units table | 16 rows; 1+3+3+2+4+2+1+1+1+6+1+1+1+1+6+1 = 35 | agree |
| Description: "README files (24) and eight Lean files" | files changed against the merge base | 32 files in 24 folders: 24 `README.md`, 8 `Suggested.lean` | agree |
| Description, New units table: three units "for" this roadmap | headings at this head | AnticyclotomicLocalUnits `### 4.6 Wiles reciprocity …`, IntegralIwasawaTheory `### 4.6 Leopoldt for abelian extensions of imaginary quadratic fields`, PadicMeasuresIwasawaAlgebras `### 4.8 Restriction of scalars …`; README has 0 `gap:` tokens (4 at the merge base) | agree: 3 units + 1 Tau Ceti closure = 4 |

The diff changes no statement; the rows of untouched statements stand as in the previous review, of `f57e67f`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| (no section changed since `f57e67f`) | AnticyclotomicLocalUnits §4.6; IntegralIwasawaTheory §4.6; PadicMeasuresIwasawaAlgebras §4.8 | yes, all three headings present at this head | yes, as verified earlier; no commit of the pull request since `f57e67f` touches those three folders (their only changes come from the merge of main) | re-resolved because the description names them |

- Changed lines since `f57e67f`: 0 in the folder. The pull request's own commits since then change ArithmeticKTheoryPartII, CompletedCohomologyAndLocalGlobalCompatibility, DeformationAndDerivedPatchingAlgebra and GL2ModularityLifting; this README cites none of the four. The other changes since then come from a merge of main.
- Source locators checked: none anew; no passage changed, so the seeded sample falls in no changed text.
- Library declarations opened at the pin: `TauCeti.Iwasawa.charDivisor_apply_eq_rootMultiplicity_sub_one` (TauCeti/RingTheory/Iwasawa/RootMultiplicity.lean) and `TauCeti.Iwasawa.charIdeal_eq_span_C_pow_mul_charPoly` (TauCeti/RingTheory/Iwasawa/LambdaInvariant.lean); both exist with the statements the description gives; `lake-manifest.json` is unchanged since `f57e67f`.
- Cross-roadmap citations resolved at this head: 3 (table above); each of the three suppliers lists this roadmap among its consumers.
- Supplier order: `depcheck: 29 roadmaps, 131 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `Suggested.lean` exits 0 with no message; the file declares nothing (its docstring says which headlines are not statable and why), so there is nothing to probe. The automatic checks passed on this head; every change of the pull request against its merge base lies in one of the 24 roadmap folders it owns.
- The pull request's text: title and description read as quoted (the quote is cut inside "Notes for review"; what follows the cut is outside this check). Each sentence about this folder agrees with the head; the folder's change against the base (44 lines of README, no heading or declaration removed or added) is the replacement of four gap declarations by citations, which the description states. The description's further counts are consistent: 16 corrected sentences = 6+3+1+6; 13 rows in the table of declarations not closed; 8 = 4+2+1+1 declarations with a statement and a kept token or a closure on main. The other open pull request that changes this roadmap, #5417, merges cleanly with this head.
- Overlap check: read AnticyclotomicLocalUnits, ModularIwasawaMainConjecturesPartII, NonordinaryCMSpecialValues; Wiles reciprocity in dual-exponential form is owned by AnticyclotomicLocalUnits (§§4.3, 4.6) and cited here; nothing shared.

Source independence: changed passages only: none changed since `f57e67f`, so 0 passages compared with 0 sources; BRU67 not read. No layer added, removed or reordered, so the arrangement was not compared again; the earlier full review counted BKO21 as the largest share, 33 of 96 locators, contents independent.

Research link: The headline targets are Theorems 6.1 and 6.2 of Burungale–Kobayashi–Ota (2021), resting on Agboola–Howard (2005, 2006), Rubin (1991) and Billot (1986); Brumer's 1967 theorem (Ax–Brumer) discharges Billot's Leopoldt hypothesis. Rests on the README's References and BIL86 p.353.

## Not verifiable

- BRU67 (Brumer 1967, pp.121–124): recorded as waived, not read; untouched by this change.
- Kato93, Chapter II, Theorem 2.1.7, cited by AnticyclotomicLocalUnits §4.6: recorded there as uncertified, not read.
- The part of the description after the cut in "Notes for review": not quoted to this review, not checked.

## Source issues

- none

## For the human reviewers

- Not tested: BRU67 is cited by locator only (waived). Leopoldt for abelian extensions of imaginary quadratic fields (README lines 503, 851) was checked against IntegralIwasawaTheory §4.6's argument, not Brumer's text.
- Licence, carried over from the earlier reviews: the cached BKO21 text, recorded as an institutional-repository copy, carries a publisher-archive download footer on each page.
