# Review of GL2AutomorphicRepresentationsAndTransfer (pull request #4856 at 05a3627)

**Verdict:** accepted

**Summary.** An incremental re-review of the 9 lines changed since `a3c0f35`, with the pull request's title and description read against this head. The change is the repair of the previous small correction: Scope and ownership and the supplier contracts now name AnalyticNumberTheoryPartI §2.3a for Hecke's completion and functional equation, as the four *Needs:* lines already did, and that section states everything the two sentences say of it. No finding and no small correction; one format note carried over, not blocking. The description already states the change. Nothing is left for a human to decide.

## N01 — The *Needs:* line of R16.6.4 repeats an id

"AlgebraicModularFormsAndSerreWeights §6.2 (§6.2, classical eigenforms of weight at least two)" (line 1078) gives the id twice; "§6.2 (classical eigenforms of weight at least two)" says the same.

## Previous findings

The previous report (of `a3c0f35`) had no finding. Its small correction and format note:

- C01 — repaired: "AnalyticNumberTheoryPartI §2.3a supplies the canonical scalar Hecke completion and functional equation for every unitary idele-class character" (line 3379); likewise line 3651; the Godement–Jacquet clause is gone from both.
- N01 — not repaired: the line is unchanged; written again above as N01.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| Scope and ownership, line 3379: AnalyticNumberTheoryPartI §2.3a supplies the scalar Hecke completion and functional equation for every unitary idele-class character | `K=ℚ`, `ω=1`; the odd character of conductor 4; `ω=|·|^(it)` | §2.3a: `A=1`, `Λ_H=Γ_ℝ(s)ζ(s)`, residues −1, +1 at 0, 1, `W=1`; `A=4`, Gauss sum `2i`, `W=2i/(i·2)=1`; `W(|·|^(it))=|D_K|^(−it)` | the section states completion, continuation and equation for every continuous unitary `ω`; my recomputation of `W(|·|^(it))` from the twist law agrees | none |
| Supplier contracts, lines 3651–3655: completion, analytic extension, reflected equation, polar divisor; quasi-characters by norm twists; Gauss-sum root number | `ω=|·|^(it)`; twist `ω|·|^u`; a non-norm character | poles simple at `−it`, `1−it`, else entire; `Λ_H(ω|·|^u,s)=A^(−u/2)Λ_H(ω,s+u)`; at `u=it`, `ω=1`: `|D_K|^(−it/2)Λ_H(1,s+it)`, as its first bullet says | each of the five things the sentence lists is a bullet of §2.3a; `W(ω)` there is the normalized Gauss sum times archimedean signs | none |
| The same sentences no longer say "rank-one case of Godement–Jacquet" | the proof route of §2.3a | Hecke's theta method on `K⊗ℝ`, Poisson summation, Mellin transform modulo units | the dropped clause described a route the supplier does not take; dropping it is right | none |

The rows of the previous reviews for untouched statements stand as in the previous review, of `a3c0f35`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Scope and ownership; supplier contracts ("From roadmaps") | AnalyticNumberTheoryPartI §2.3a | yes, "Hecke continuation and functional equation" | yes: every continuous unitary idele-class character of a number field; continuation, equation, poles, norm twists, root number | was AutomorphicLFunctionsAndLocalFactors AL.1.6.2, which that roadmap's former-numbering list maps to §2.3a |
| Scope and ownership; supplier contracts | AutomorphicSpectralTheory §1.15c | yes, "Unitary Hecke functional equation and Eisenstein comparison" | yes: `Λ_E=Λ_H` by agreement of the full products, archimedean factors and `A^(u/2)` on `Re u>1` | untouched; it names the supplied completion by its former id AL.1.6.2, which resolves to §2.3a |
| supplier contracts ("root number above") | ArithmeticGaloisRepresentations §2.7, Root-number product formula | yes | yes: Hecke's root number for every unitary idele-class character | untouched |

- Change since `a3c0f35`: 4 insertions and 5 deletions in the README, in two sentences (Scope and ownership, supplier contracts); no heading, target, Check, *Needs:* line, source line or Lean declaration changed. Against `main` the folder has 153 insertions, 16 deletions, 7 headings added, none removed; 13 layers at the merge base, none removed, retitled or added.
- Cross-roadmap citations resolved: the 3 rows above, each read in the supplier's README at this head. AnalyticNumberTheoryPartI and ArithmeticGaloisRepresentations are not changed by this pull request and read as on `main`; AnalyticNumberTheoryPartI is earlier in the merge order.
- Source locators checked against the text: 0; the changed passages carry none, and no target of the seeded sample lies in them.
- Library declarations opened: 0; the change names none.
- Pull-request text, read in its present form (the live body, 65,020 characters, head `05a3627`): the paragraph on this roadmap states the change of this round ("Scope and ownership and the supplier contracts cite the scalar Hecke completion as AnalyticNumberTheoryPartI §2.3a … in place of AutomorphicLFunctionsAndLocalFactors AL.1.6.2"), the seven new units, the Tau Ceti contract, the Hilbert-sign declaration and the three formulas in code spans; each agrees with the folder's diff against `main`. The unit table row (§§R16.2.14–R16.2.16, R16.3.10, R16.3.11, R17.3.13, R17.4.18) matches the 7 added headings. Counted at this head: 51 READMEs and 12 Lean files in 51 folders, as the description says.
- Dependency check: `depcheck: 31 roadmaps, 135 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `TauCetiRoadmap/GL2AutomorphicRepresentationsAndTransfer/Suggested.lean` gives 19 `sorry` warnings and nothing else; the file is unchanged since `a3c0f35`. Automatic checks: all passed at this head (one note about `import Mathlib`, never a finding).

Overlap check: read AutomorphicLFunctionsAndLocalFactors, EndoscopicTransferAndUnitaryTraceComparison and AutomorphicFormsOnReductiveGroups; shared objects as in the previous review: the GL₂ Kirillov model (AL.2.2 owns the construction, R16.2.15 cites it), the standard ε-factors (owner AL.2.1.5, consumed by R17.4.18), rationality fields and exact descent (owner AutomorphicFormsOnReductiveGroups §5.7, cited by R16.4.5 and R17.3.13), the global Weil group (owner this roadmap, R17.5.0, consumed by EndoscopicTransferAndUnitaryTraceComparison). One other open pull request changes this folder and merges cleanly with this one; none drops an id this README cites or adds one of this folder's new ids.

Source independence: changed passages only; the changed text names a section of another roadmap, so 0 passages were compared with 0 sources; largest share langlands80, 24 of 202 citations on Source lines; arrangement not compared, since no layer is added, removed or reordered; bh06 and ip23 not read.

Research link: the roadmap builds the local and global GL₂ theory behind Jacquet–Langlands (1970), Langlands (1980) and Rohrlich–Tunnell (1997); the new R17.3.13 states Waldspurger's (1985) rational models, which HodgeClassesForJacquetLanglands uses after Ichino–Prasanna (2023). Rests on the README overview and wal85 §§I.1–I.2, II.1.

## Not verifiable

- [bh06] §9.10, (9.10.3), p. 68, and §9.11, p. 69, cited by R16.2.14: no legal open copy of the monograph; untouched by this change.
- [ip23] §3.2, p. 19, cited by R17.3.13: not read; the citation is unchanged.
- The description's sentences about the other 50 folders were read against those folders only for the file counts and for the ids of this roadmap that they cite; each folder has its own review.

Automatic checks set aside as false positives: none.

## Source issues

- none

## For the human reviewers

- none
