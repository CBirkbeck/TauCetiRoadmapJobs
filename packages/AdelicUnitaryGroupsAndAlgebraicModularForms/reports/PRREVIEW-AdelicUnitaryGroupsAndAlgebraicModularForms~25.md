# Review of AdelicUnitaryGroupsAndAlgebraicModularForms (pull request #6490 at 4c2c0ca)
Folder: `TauCetiRoadmap/ShortGRH/AdelicUnitaryGroupsAndAlgebraicModularForms/`
**Verdict:** accepted

**Summary.** An incremental re-review of the 2 lines changed since `eef8401`: accepted. The one change removes the stray article before the source key in the *Origin* of 3.3, which repairs the only remark of the previous review; it touches no statement, locator or citation, and the sentence it leaves is true. There are no findings, no small corrections and no format notes, and nothing is left for a human to decide.

## Previous findings

The previous review (of `eef8401`) had no finding. Its one remark, at this head:

- N01 ("The [ShortProof] works over a CM field" in the *Origin* of 3.3): repaired. Lines 747–748 read "[ShortProof] works over a CM field with the 5040 condition; here (a) and (b) are stated for every CM field." The repair introduces nothing new.

## Verified sound

| Statement | Instances tried | Values computed (both sides) | Result | Change |
|---|---|---|---|---|
| 3.3 (a), every CM field (cited by the changed sentence) | `E = ℚ(i)`, `n = 1`, `J = 1`, `J′ = 2`, `a = 1 + i` | `a*Ja = (1−i)(1+i) = 2 = J′`; `ℚ(i)` has degree 2 < 12 = `φ(28)`, so no `ζ₇` | true with no root of unity, as the sentence says | none |
| *Origin* of 3.3: "[ShortProof] works over a CM field with the 5040 condition" | the README's own uses of the condition | 2.1 defines it (order-5040 root of unity); 3.2 (d), 3.3 (c), 3.4–3.6 state it; (a), (b) do not | consistent with the statement block and "What this method does not reach" | none |

The rows of the previous review for the untouched statements stand as in the previous review, of `eef8401`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 3.3 *Origin* (the changed paragraph) | HermitianFormsAndLattices §3.1 | yes, on `main` | yes: isometry of hermitian spaces over a quadratic extension of number fields is local–global, with the Gram-matrix form | no root of unity in its hypotheses |
| 3.3 *Origin* (the changed paragraph) | HermitianFormsAndLattices §3.5 (a) | yes, on `main` | yes: `U ↪ V` iff at every place, `dim U ≤ dim V` | none |

- Changed passage read in full: the *Origin* paragraph of 3.3; the diff is one line, the removal of "The" (moved across a line break). No statement, Check, locator, name or Lean line changes.
- Record against the merge base `1f77b74`: 8 layers, no heading, id or declaration removed or renamed; 34 changed lines in the folder, nothing outside it.
- Seeded sample: none of the 15 sampled targets lies in the changed text; the README flags no locator as unverified; the change adds no source locator.
- Cross-roadmap citations resolved: 2 sections of HermitianFormsAndLattices on `main` (rows above). No library declaration is named in the changed passage.
- Elaboration: `lake env lean` on `Suggested.lean` gives only `declaration uses sorry` (line 99); the file is unchanged since `eef8401`, no `set_option`, no sorried data.
- Automatic checks: all pass. Dependency check: `depcheck: 34 roadmaps, 134 edges, 0 problem(s)`, no UPWARD or CYCLE line.
- The pull request's text against the head: title and each sentence of the description still hold; the change since `eef8401` is wording only and needs no mention.
- Overlap check: read HermitianFormsAndLattices, WeilRepresentationsOnBanachSpacesOfData, SiegelWeilAndRallisFormulasOnUnitaryGroups; Landherr's theorem for hermitian spaces is owned by HermitianFormsAndLattices §3.1, its form for spaces with adelic frames by this roadmap's 3.3 (a); the change adds no object. No open pull request changes this roadmap or drops an id it cites.

Source independence: changed passages only; 1 passage compared (the *Origin* sentence of 3.3) with 1 text, HermitianFormsAndLattices §§3.1, 3.5; nothing shared. Landherr (1936) and Kneser (1969) are not held. Largest share of locators: `[ShortProof]`. Arrangement not compared: no layer is added, removed or reordered.

Research link: 3.3 (a) is Landherr's Hasse principle for hermitian forms (Landherr 1936; Kneser 1969, §5.5) for spaces standard at every finite place; it feeds the comparison of traces for unitary groups (7.10, 7.13; Labesse 2011, Harris and Labesse 2004). This rests on the README's *Origin* lines and overview.

## Not verifiable

- Landherr (1936) and Kneser (1969), §5.5: no legal copy is held; the change adds no locator into either, and the statements used are taken from HermitianFormsAndLattices §3.1 and §3.5 (a).

## Source issues

- none

## For the human reviewers

- none
