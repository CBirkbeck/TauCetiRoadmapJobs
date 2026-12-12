# Review of GL2AutomorphicRepresentationsAndTransfer (pull request #4856 at 4276caa)

**Verdict:** accepted

**Summary.** An incremental re-review of the 38 lines changed since `cd43131`. All 38 arrived with the merge of `main` into the branch: they are `main`'s own rewording of citations (AdelicAlgebraicGroups sections by number, this roadmap's sections by id, AutomorphicSpectralTheory §7.3 added to R17.2.3), and the pull request's own change to this folder is line for line the one the previous review read. Each changed citation resolves to a section that states what is used. No finding, no small correction and no format note; nothing is left for a human to decide.

## Previous findings

The previous report (of `cd43131`) had no finding, no small correction and no format note, so there is nothing to account for.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| R16.1.3 finite-level comparison (citations changed: AdelicAlgebraicGroups Layer 1, §1.5, §5.5, §5.2) | N𝒪_v = 4ℤ₂; residue size 2 | `[[1,1],[0,1]]`: c=0, d−1=0, so in K₁, entry 1∉4ℤ₂, not principal; `[[1,0],[1,1]]`: c=1∉4ℤ₂, in neither; q_v+1=3 cosets | agrees with §5.5's entry descriptions and its Checks; §1.5 gives compact open product levels; §5.5 gives ι_v for GL₂ | none |
| R16.6.7, K₁(N) of AdelicAlgebraicGroups §5.2 (citation changed to §§5.2 and 5.5) | F=ℚ, the displayed K₁(N) | README: c≡0, d≡1 (mod N) in GL₂(ℤ̂); §5.2: c∈NÔ_F, d−1∈NÔ_F in GL₂(Ô_F); §5.5: global level-one group = product of local factors | same subgroup; the product statement the contract line names is §5.5's, not §1.5's | none |
| R17.2.3 "individual Shintani identities only in the classes allowed by §7.0b, with AutomorphicSpectralTheory §7.3 for the unitary and residual classes" (sentence changed) | ν×η, ν=\|·\|, η the quadratic norm character; twist by \|det\|^(−1/2) | exponents (1,0) → (1/2,−1/2) with characters 1≠η: not tempered, not a complementary block (α=1/2 is outside 0<α<1/2, and the two characters differ), so not unitary up to twist | the pair stays outside both §7.0b's permitted classes and §7.3; the section's Check asserting no identity for it stands | none |
| R17.4.2 local-parameter bullet (changed: split places in the weak phase; every place is R17.4.3) | completely split v; inert unramified quadratic v with Satake diag(2,3) | split: E_w=F_v, restriction is the identity, component π_v; inert: Frob_w=Frob_v², diag(4,9) | agrees with the section's Checks and with R17.4.3's statement `rec(BC(π)_w) = rec(π_v)\|W_{E_w}` | none |
| *Needs:* lines of R17.4.3, R17.5.1, R17.5.6, R17.5.7 (labels replaced by section ids) | each id against its heading at this head | R17.4.4 descent, .5 cuspidality, .6 fibres, .13 adjoint lift, .14 cubic induction, .15 GL₃ recognition, .16 quadratic induction, .17 non-normal cubic; R17.5.6 tetrahedral, .7 octahedral, .15 Tunnell | every id names the section the label named; R17.5.6's and R17.5.7's needs do not include R17.4.3, so R17.4.3 → R17.5.6/7 closes no cycle | none |

The rows of the previous review for untouched statements stand as in that review, of `cd43131`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| R16.1.3 | AdelicAlgebraicGroups Layer 1 (§§1.1–1.2) | yes, on main | yes: affine points, restricted-product realization | was "AA.1" |
| R16.1.3 | AdelicAlgebraicGroups §1.5 | yes, on main | yes: compact open subgroups and product levels | was "AA.1.5" |
| R16.1.3 | AdelicAlgebraicGroups §5.5 | yes, on main | yes: ι_v for GL₂, local level comaps, entry descriptions, product formula | new in the *Needs:* line; the supplier's consumer table already lists R16.1.3 for §5.5 |
| R16.1.3 | AdelicAlgebraicGroups §5.2 | yes, on main | yes: K(N), K₀(N), K₁(N) over a number field and over ℚ | was "AA.5.2" |
| R16.1.3 | AutomorphicLFunctionsAndLocalFactors AL.2.2; ReductiveGroupsPartII RG2.0; AutomorphicSpectralTheory §§0.48–0.49; AutomorphicFormsOnReductiveGroups §0.5 | yes, each heading present | unchanged citations; as in earlier reviews | not touched by the change |
| R16.6.7 and the Layer R16.6 Dependencies | AdelicAlgebraicGroups §§5.2 and 5.5 | yes | yes: the global last-row level as product of local ones | §1.5 dropped; the text uses nothing of it |
| R16.6.7 | AutomorphicLFunctionsAndLocalFactors AL.2.2.1–AL.2.2.5, AL.3.3.5, AL.3.7.3 (=AL.R.5) | yes, headings present; AL.R.5 → AL.3.7.3 in its table | unchanged citations | ModularCurves, ModularForms, ArithmeticGaloisRepresentations citations unchanged and resolved mechanically |
| R17.2.3 | AutomorphicSpectralTheory §§7.0a–7.0b | yes, on main | yes: matching, permitted constituent identities, tempered-support hypothesis | unchanged |
| R17.2.3 | AutomorphicSpectralTheory §7.3 | yes, on main ("Unitary and residual-Speh Shintani lift") | yes: Shintani identity for every irreducible unitary π at prime-degree cyclic extensions, split algebras and ℂ/ℝ | new citation |
| R17.2.3 | SmoothRepresentationsOfLocalGroups SR.2–SR.4 | yes | unchanged | |
| R17.4.2 | AutomorphicSpectralTheory §§7.0a–7.0c, §7.1; AutomorphicLFunctionsAndLocalFactors AL.3.7.2 | yes | unchanged citations; AL.3.7.2 is isobaric strong multiplicity one | only the closing sentence of the line was removed |
| R17.4.3 | AutomorphicLFunctionsAndLocalFactors AL.3.7.2; ClassFieldTheory Layer 11 | yes | unchanged | |
| R17.5.1, R17.5.6, R17.5.7 | ArithmeticGaloisRepresentations Layer 4; ClassFieldTheory Layer 11 | yes | unchanged | |
| Supplier contracts, "From roadmaps" | AdelicAlgebraicGroups §§5.2 and 5.5 | yes | yes, as for R16.6.7 | |

- Origin of the change: `git diff` from the merge base `c62fffa` to this head, restricted to the folder, has the same added and removed lines as the diff of `cd43131` against its own merge base (141 insertions, 9 deletions); the 38 changed lines are all present in the README at `c62fffa`.
- Source locators checked against the text: 0. The change touches no source citation, and none of the 13 targets of the seeded sample lies in a changed passage (the nearest, "Ramification realization" and "Stronger variant", are in other sections).
- Library declarations: none in the changed lines. The Tau Ceti pin is still `f98bd9c`, as the supplier contract says.
- Cross-roadmap citations resolved: the rows above; the mechanical resolution leaves only AlgebraicModularFormsAndSerreWeights R15.2 and R15.3, in untouched text earlier reviews passed.
- Record: 13 layers at the merge base, none removed, retitled or added; 0 headings removed, 7 added (the pull request's units); `Suggested.lean` identical to main's.
- Dependency check: `depcheck: 37 roadmaps, 175 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `TauCetiRoadmap/GL2AutomorphicRepresentationsAndTransfer/Suggested.lean` gives 19 `sorry` warnings and nothing else.
- Automatic checks: all passed at this head (one note about `import Mathlib`, never a finding). Against main the pull request changes 51 READMEs and seven Lean files, all in its own 51 roadmap folders; nothing outside `TauCetiRoadmap/`. Pull-request text: the paragraph on this roadmap (seven new units, list entries, commit `f98bd9c`, the strong multiplicity one theorem as pinned, three code spans, no Lean change) agrees with the folder's change at this head; "README files (51) and seven Lean files" recomputed as 51 and 7.

Overlap check: read AutomorphicLFunctionsAndLocalFactors, EndoscopicTransferAndUnitaryTraceComparison and AutomorphicSpectralTheory; shared objects as in the previous review: the GL₂ Kirillov model (AL.2.2 owns the construction, R16.2.15 cites it), the standard ε-factors (owner AL.2.1.5, consumed by R17.4.18), and cyclic matching and base change (owner AutomorphicSpectralTheory §§7.0a–7.3, specialized by R17.2.3 and R17.4.2–R17.4.7).

Source independence: changed passages only; the 38 changed lines are citations of roadmap sections and compare with no source (0 passages, 0 sources); largest share langlands80, 24 of 202 citations on Source lines; arrangement not compared, since no layer is added, removed or reordered; bh06 and ip23 not read.

Research link: the roadmap builds the local and global GL₂ theory behind Jacquet–Langlands (1970), Langlands (1980) and Rohrlich–Tunnell (1997); the new R17.3.13 states Waldspurger's (1985) rational models, which HodgeClassesForJacquetLanglands uses after Ichino–Prasanna (2023). Rests on the README overview and wal85 §§I.1–I.2, II.1.

## Not verifiable

- [bh06] §9.10, (9.10.3), p. 68, and §9.11, p. 69, cited by R16.2.14: no legal open copy of the monograph; untouched by this change.
- [ip23] §3.2, p. 19, cited by R17.3.13: not read; the citation is unchanged.
- The description's totals for the whole pull request (111 declarations, 85 new units in 26 supplier roadmaps, 27 consumer roadmaps): not recomputed in this folder's review.

Automatic checks set aside as false positives: a hand run of the checks reports the pull request's other roadmap folders as changes outside this folder; they are the pull request's own folders, each with its own review, and the worker's run on this head passed.

## Source issues

- none

## For the human reviewers

- none
