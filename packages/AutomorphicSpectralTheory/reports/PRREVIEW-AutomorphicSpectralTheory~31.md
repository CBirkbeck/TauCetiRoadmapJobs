# Review of AutomorphicSpectralTheory (pull request #4856 at 6844336)

**Verdict:** accepted

**Summary.** An incremental re-review of 10 changed lines since `49e29ba`: the five places that cited Curve additive analysis as AutomorphicLFunctionsAndLocalFactors AL.3.10.1 now cite it as AL.0.6.1, the id of its heading, and that section states everything the five places use. The title and the description, as far as they were quoted for this round, agree with this head. No finding and no small correction; two carried format notes, neither blocking. Nothing is left for a human to decide beyond the final approval.

## N01 — The scope paragraph says who owns Bernstein's admissibility theorem without naming the roadmap

Carried; the sentence is unchanged (Scope and ownership, line 3809). "… belongs to the unitary representation theory of `p`-adic groups, which consumes §7.0b here". SmoothRepresentationsOfLocalGroupsPartII §2.6, on `main`, states the theorem; naming it there, as an owner and not as a supplier, would let a reader of §0.52 find what discharges the finite-place hypothesis.

## N02 — The Layer 1 dependencies say that §1.12 uses §1.11, which the needs line of §1.12 does not list

Carried; both lines are unchanged and are `main`'s text. "The function-field section normalization of §1.12 uses the character torus of §1.11 …" (Layer 1 dependencies, line 1413), while the *Needs:* line of §1.12 (line 1054) lists §§4.11, 4.12, 1.10a and 1.10b only. Adding §1.11 to that line would make the two agree, here or in a later revision.

## Previous findings

- none: the review of `49e29ba` had no finding.

The other remarks of that review: C01 repaired: "AutomorphicLFunctionsAndLocalFactors AL.0.6.1 (Curve additive analysis)" at lines 987, 3369 and 3899, "§AL.0.6.1 (Curve additive analysis)" in the *Needs:* lines 999 and 3398; no "AL.3.10.1" remains. N01 and N02 not repaired; written again above.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §1.10a (prose and *Needs:* line changed): `vol(F\𝔸_F)=q^(g−1)` when `vol(𝒪_v)=1`, consumed from AL.0.6.1 | `g=0` (`ℙ¹`), `g=1`; supplier's own statement | `q^g/q`: `1/q` and `1`; formula `q^(−1)`, `q^0`; AL.0.6.1 states "quotient has volume `q^(g−1)`" | agree | none |
| §1.10a: `|a|_𝔸=q^(deg a)`, `deg(a)=−Σ deg(v)v(a_v)`, against AL.0.6.1's divisor degree | `a=ϖ_v`, `deg v=d`; `a∈F^×` | here `|ϖ_v|=q^(−d)`, `deg=−d`; AL.0.6.1's Check: uniformizer idele maps to `[v]`, supplied degree `d`; rational units degree 0 on both | opposite signs of degree, each stated; product formula agrees | none (untouched text; §1.10a states its own sign) |
| §6.24 (route and *Needs:* line changed): twisting by a degree-one line bundle gives `m_{r,d+r}=m_{r,d}` | `r=1`; `r=2`, `d=1` | `deg(E⊗L)=d+r·1`: `d+1`; `3`; slopes shift by 1, semistability kept; a degree-one class exists by the degree surjectivity AL.0.6.1 uses | true | none |
| Supplier contract (line 3899): AL.0.6.1 "including the annihilator, conductor and Poisson API" | AL.0.6.1's API sentence; its `ℙ¹` Check | API lists annihilator of a fractional ideal, conductor-degree sum, residue product formula, Poisson summation; `dt` on `ℙ¹`: divisor `−2∞`, sum `−2=2g−2` | stated there | none |
| Description: "AL.3.10.1, which that roadmap maps there" | the supplier's list of identifiers that name a target under another number, at this head and on `main` | "AL.3.10.1 → AL.0.6.1, Curve additive analysis" in both; group AL.3.10 begins at AL.3.10.2 | true | none |
| Description: "§§1.10a and 6.24 and the supplier contracts cite … AL.0.6.1" | occurrences in this README | 5: lines 987, 999 (§1.10a), 3369, 3398 (§6.24), 3899 (supplier contracts); 0 of AL.3.10.1 | true | none |
| Folder's change against `main` | diffstat, headings | 118 insertions, 12 deletions; 5 headings added (§§0.52, 2.26, 2.27, 4.21, 4.22), 0 removed; 5 of the 12 replaced lines are this round's | no layer or item removed | none |

The rows for the untouched statements stand as in the previous review, of `49e29ba`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §1.10a (prose) | AutomorphicLFunctionsAndLocalFactors AL.0.6.1 (Curve additive analysis) | yes: "#### AL.0.6.1 Curve additive analysis", at this head and on `main` | yes: completion-valued restricted-product adeles with integral local subrings, residue characters `ψ_v`, rational diagonal discrete and cocompact | re-pointed from AL.3.10.1 |
| §1.10a (*Needs:*) | AutomorphicLFunctionsAndLocalFactors §AL.0.6.1, AL.0, AL.R.3 | yes, all three | yes: as above; AL.0.1 compact-open Fourier identities; AL.R.3 restricted tensor realizations (AL.0.6.1 itself also states the compact rational unipotent quotients) | re-pointed |
| §1.10a (*Needs:*, unchanged part) | AlgebraicCurves Layers 0–5 and 9; AdelicAlgebraicGroups §§0.1–0.3; ReductiveGroups Layer 7; ReductiveGroupsPartII RG2.0, RG2.4 | yes | yes, as in the review of `49e29ba` | unchanged part of the line |
| §6.24 (route) | AutomorphicLFunctionsAndLocalFactors AL.0.6.1 | yes | yes: valuation divisor, `C_K/∏_v O_v× ≅ Pic(X)` respecting degree, and the supplied degree surjectivity | re-pointed |
| §6.24 (*Needs:*) | AutomorphicLFunctionsAndLocalFactors §AL.0.6.1 | yes | yes, the same | re-pointed |
| §6.24 (*Needs:*, unchanged part) | SchemeAndStackFoundations §3.3 | yes | yes, as on `main`: vector-bundle degree, Riemann–Roch, Serre duality | unchanged part of the line |
| Supplier contracts | AutomorphicLFunctionsAndLocalFactors AL.0.6.1 | yes | yes: adeles, residue characters, discrete and cocompact quotient, annihilator, conductor, Poisson | re-pointed |

- Change since `49e29ba`: 5 insertions, 5 deletions in `README.md`, one id on each line; `Suggested.lean` unchanged.
- Cross-roadmap citations resolved on the changed lines: 7 rows above; the supplier was read at this head and on `main`.
- Description sentences about this roadmap read against the head, in the part quoted: 4 (the AL.0.6.1 sentence; §§0.52, 2.26 and 2.27 as the sections GanGrossPrasadUnitaryGroups cites; §6.20 as the section LevelOneAutomorphicFormsForClassicalGroups cites); none contradicted. The description has no summary block. The title describes the pull request as a whole and nothing in this folder contradicts it.
- Trial merges of this README with the open heads `382c87f` (#3027), `f5fdcf5` (#4628) and `1a9bcd5` (#4629): 1 conflicting hunk each, in the Layer 4 dependencies; the second conflict with #4628 and #4629, in the *Needs:* line of §1.10a, is gone, since the line now reads as theirs.
- Changes outside roadmap folders of the pull request: none.
- Source locators checked this round: 0; the diff changes no locator and no statement, and none of the seeded targets lies in a changed passage.
- Dependency check: `depcheck: 36 roadmaps, 161 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed. `lake env lean` on `Suggested.lean`: two `sorry` warnings (lines 42 and 84), nothing else.

Overlap check: read AutomorphicSpectralTheoryPartII, AutomorphicLFunctionsAndLocalFactors and EndoscopicTransferAndUnitaryTraceComparison; nothing shared. No id this README cites is dropped or defined only by an open revision, and this pull request drops none of its ids.

Source independence: changed passages only; 5 changed lines compared, each a supplier citation with no source wording; largest share Yu22, as in the previous review; no layer added, removed or reordered, so contents were not compared.

Research link: the roadmap builds Langlands' spectral decomposition (Langlands 1966; Mœglin–Waldspurger 1989), Franke's theorem (Franke 1998) and Arthur's trace formula (Arthur 1980–1988), used in Yu's count of ℓ-adic local systems (Yu 2018); §§0.52, 2.26–2.27 are the Harish-Chandra inputs of Beuzart-Plessis's local trace formula (2015). Rests on the README and [BP15].

## Not verifiable

- The part of the description after the cut of the quoted text (among it, what it says of §§4.21–4.22 and of the order with #3027, #4628 and #4629): not quoted for this round, so not read against the head.
- The description's statements about the other folders of the pull request and its counts (113, 85, 26, 27): each folder has a review of its own; not recounted here.
- [AC89] (Chapter I, Lemma 6.5; Chapter II, Theorems A and B), cited by §7.3: no text available; the locators stand as on `main`.

Automatic checks set aside as false positives: the citation resolver reports six Lean names as found nowhere, all in untouched text: four are declared in `Suggested.lean` inside nested namespaces and two are proposed names of ArithmeticLocallySymmetricSpaces.

## Source issues

- none

## For the human reviewers

- none
