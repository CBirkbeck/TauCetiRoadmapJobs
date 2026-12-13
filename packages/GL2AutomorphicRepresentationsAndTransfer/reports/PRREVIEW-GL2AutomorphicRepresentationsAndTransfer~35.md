# Review of GL2AutomorphicRepresentationsAndTransfer (pull request #4856 at a3c0f35)

**Verdict:** accepted

**Summary.** An incremental re-review of the 34 lines changed since `6844336`, with the pull request's title and description read against this head. The change is the tree-wide re-citation that `main` made in this README, taken in by merging `main`: 17 lines of *Needs:* and ownership text now cite suppliers by the ids their headings carry, and every new id resolves to a section that states what is used. No finding; one small correction (the supplier contracts do not yet name the roadmap four *Needs:* lines now cite for Hecke's functional equation) and one format note, neither blocking. Nothing is left for a human to decide.

## C01 — Four *Needs:* lines now cite AnalyticNumberTheoryPartI §2.3a, which the supplier contracts and the scope section do not name

A reader who goes from the *Needs:* lines of R17.4.13b, R17.4.14, R17.4.16 and R17.4.17 to the supplier contracts finds no entry for AnalyticNumberTheoryPartI. Two sentences still give the same input to another roadmap: in Scope and ownership (line 3379) "AutomorphicLFunctionsAndLocalFactors AL.1.6.2 supplies the canonical scalar Hecke completion and functional equation", and under "From roadmaps" (line 3652) "AutomorphicLFunctionsAndLocalFactors AL.1.6.2 supplies the canonical scalar completion". That roadmap's README says AL.1.6.2 is not one of its headings and that the statement is AnalyticNumberTheoryPartI §2.3a, which proves it by Hecke's theta method, not as the rank-one case of Godement–Jacquet.

The smallest change: in those two sentences write "AnalyticNumberTheoryPartI §2.3a" for "AutomorphicLFunctionsAndLocalFactors AL.1.6.2" and drop the Godement–Jacquet clause. The text is the same on `main`, so the pull request did not introduce the mismatch.

## N01 — The *Needs:* line of R16.6.4 repeats an id

"AlgebraicModularFormsAndSerreWeights §6.2 (§6.2, classical eigenforms of weight at least two)" (line 1078) gives the id twice; "§6.2 (classical eigenforms of weight at least two)" says the same.

## Previous findings

The previous report (of `6844336`) had no finding, no small correction and no format note; there is nothing to account for.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| Cubic monomial input (R17.4.17), which now takes the scalar Hecke equation from AnalyticNumberTheoryPartI §2.3a | θ=1 on K=ℚ(∛2); θ=`|·|^(it)`; a quasicharacter θ`|·|^u` | §2.3a: `Λ_H(1,s)` has simple poles at 0 and 1; `|·|^(it)` at −it and 1−it; otherwise entire; `Λ_H(ω|·|^u,s)=A^(−u/2)Λ_H(ω,s+u)` | the pole criterion "not a norm power" and the norm-twist extension are stated there; θ=1 is the excluded case, as the Check `1⊞σ₀` says | none |
| GL₃ analytic recognition (R17.4.15), which now cites AL.3.3.8 for the Satake bound | n=3 at p=2; a general unramified p | AL.3.3.8: `p^(−1/2)<|α_i|<p^(1/2)`; so `Σ_i|α_i|p^(−σ)<3p^(1/2−σ)`, summable over p for σ>3/2 | gives the right-half-plane Euler convergence the target requires; AL.2.3.2 is listed by the supplier as a former name of AL.3.3.8 | none |
| Weight-k parameter conversion (R16.6.4), which now cites AlgebraicModularFormsAndSerreWeights §6.2 | Δ, k=12, p=2 | `A+B=a_2=−24`, `AB=2^11=2048`; discriminant 576−8192<0, so `|A|=|B|=2^(11/2)` and `|α|=|β|=1` | consistent with a unitary `π_p`; §6.2 is "Classical eigenforms of weight at least two" | none |
| Old ids of AlgebraicModularFormsAndSerreWeights against the new ones | R15.1–R15.3, R15.5, R15.6; R15.5A.1, R15.5A.2, R15.5A.3 | the supplier's own identifier sentence: R15.1–R15.5 are Layers 1–5, R15.6 is Layer 7, R15.5A.1/.2/.3 are §§6.1, 6.2, 6.4 | each of the 26 replaced ids goes to the layer or section that sentence names | none |

The rows of the previous reviews for untouched statements stand as in the previous review, of `6844336`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| R16.4.4 | AlgebraicModularFormsAndSerreWeights Layer 7 | yes, "Residual modularity and the classical target" | yes: `ArisesFrom` and its witness are §§7.4–7.5 | was R15.6 |
| R16.4.5 | AutomorphicLFunctionsAndLocalFactors §AL.3.7.3 | yes, "Finite-part rationality" | yes: number field, model over it, conjugates, for regular algebraic cuspidal `GLₙ` | was AL.R.5 |
| R16.4.5 | ArithmeticLocallySymmetricSpaces ALS.5b.4–ALS.5b.5 | yes | yes: automorphic comparison; cuspidal cohomology | prefix written out |
| R16.4.5 | ModularForms §8.2 | yes, "Galois stability and rational Hecke algebras" | yes: unique conjugate newform for each embedding | was Layer 8G |
| R16.6.4, R17.6.4, R17.6.8, R17.6.14 | AlgebraicModularFormsAndSerreWeights §6.2 | yes | yes: Galois attachment of eigenforms of weight ≥ 2 | was R15.5A.2 |
| R17.6.1 | AlgebraicModularFormsAndSerreWeights §6.1 | yes, "The classical rank-two cohomological summand" | yes | was R15.5A.1 |
| R17.6.8 | AlgebraicModularFormsAndSerreWeights §6.4 | yes, "The Artin representation of a classical weight-one form" | yes | was R15.5A.3 |
| R17.6.8, R17.6.13, R17.6.14 | AlgebraicModularFormsAndSerreWeights Layer 5 (§§5.10, 5.14), Layer 7 (§§7.4–7.5, 7.7) | yes, all four sections | yes: Deligne–Serre lifting, controlled lifting and weight shifts, witness and predicates, formulations | were R15.5, R15.6 |
| R17.6.11a, R17.6.12, R17.6.14 | AlgebraicModularFormsAndSerreWeights Layers 1–3 (§§1.1, 1.2, 2.1, 2.3, 2.5, 3.1) | yes, all six sections | yes: geometric forms, cusp ideal, q-expansion principle, base change, Hecke operators, Hasse invariant | were R15.1–R15.3 |
| R17.4.13b, R17.4.14, R17.4.16, R17.4.17 | AnalyticNumberTheoryPartI §2.3a | yes, "Hecke continuation and functional equation" | yes: every unitary idele-class character, poles, norm twists | was AL.1.6.2; C01 |
| R17.4.15 | AutomorphicLFunctionsAndLocalFactors §AL.3.3.8 | yes, "The Jacquet–Shalika Satake bound" | yes: unitary generic unramified `GL_n` | was AL.2.3.2 |
| R16.4.4 | AutomorphicFormsOnReductiveGroups §§5.8, 7.3 | yes, "Residual and torsion Hecke eigenclasses", "Hecke and diamond normalization for GL₂" | yes: eigensystem data `(θ,c)`; `R_pφ_f=p^(1−k/2)φ_{T_pf}` at p∤N | citation untouched by the change |
| R16.4.4 | AutomorphicLFunctionsAndLocalFactors AL.3.7.1, AL.3.7.2 | yes | yes: strong multiplicity one for cuspidal `GL_n`, and for isobaric sums | untouched |
| R16.4.4 | ArithmeticGaloisRepresentations §§2.1–2.2, 5.3–5.4 | yes, "Decomposition groups", "Ramification and Frobenius", "Recognition on a dense subset", "Rank two" | yes: places and Frobenius; recognition by trace and determinant | untouched |
| R16.4.5 | ArithmeticLocallySymmetricSpaces ALS.F.7 | yes, "Algebraic weights and cohomological representations at infinity" | yes: cohomological representations of a connected reductive group over a number field | untouched |
| R16.4.5 | ModularForms Layer 8 | yes, "weight-one arithmetic and Galois stability" | yes: arithmetic forms over a characteristic-zero field; §8.2 is its section | untouched |
| R16.6.4 | ArithmeticGaloisRepresentations §2.4 | yes, "Arithmetic Weil–Deligne adapter" | yes: the arithmetic-Frobenius Weil–Deligne conversion | untouched |
| R17.4.13b | AutomorphicLFunctionsAndLocalFactors AL.R.2, AL.R.3, AL.3.4.1, AL.3.6.1, AL.3.6.3 | yes, all five | yes: archimedean parameters, restricted tensors, cuspidal Fourier expansion, Rankin–Selberg pole criterion, boundary nonvanishing | untouched |
| R17.4.13b, R17.4.14, R17.4.16, R17.4.17 | ArithmeticGaloisRepresentations §2.7 | yes, "Local constants", with the three named units | yes: character constants, standard-test-function evaluations, the finite-sum root-number product for every unitary idele-class character | untouched |
| R17.4.13b, R17.4.14, R17.4.17 | ArithmeticLocallySymmetricSpaces ALS.F.6 | yes, "Automorphic forms, constant terms and cusp forms" | yes: connected reductive G over a number field; names the cuspidal-representation carrier that R17.4.14 cites | untouched |
| R17.4.14 | AutomorphicLFunctionsAndLocalFactors AL.3, AL.3.9.6 | yes, "Layer AL.3: Rankin–Selberg theory and function-field factors"; "converse theorem with twists through rank n−2" | yes: for n=3 the twists are `GL₁` twists, unramified at S | untouched |
| R17.4.14, R17.4.16 | GlobalNumberFields Layer 9 | yes, "Hecke and ray class characters" | yes: the carrier of Hecke characters | untouched; completed roadmap |
| R17.4.14, R17.4.16, R17.4.17 | ClassFieldTheory Layers 9, 11 | yes, "the local Weil group", "the global class formation and global Artin reciprocity" | yes: R17.4.14 and R17.4.16 use Layer 11 (θ=χ∘N, the norm-kernel character), R17.4.17 both | untouched |
| R17.4.15 | AutomorphicLFunctionsAndLocalFactors AL.3.9.6, AL.3.6.1, AL.3.6.3, AL.3.2.2, AL.3.2.3 | yes, all five | yes: rank n−2 converse with a finite set S of finite places; pole criterion; nonvanishing on `Re(s)≥1`; local convergence; local L-factor | untouched |
| R17.4.17 | AutomorphicLFunctionsAndLocalFactors AL.R.2, AL.3.6.1, AL.3.6.2, AL.3.9.5, AL.3.7.2, AL.4.2.1 | yes, all six | yes: Rankin–Selberg functional equation; rank n−1 converse (all quasicharacters at n=2); isobaric strong multiplicity one; transport of local parameter comparisons | untouched |
| R17.4.17 | AutomorphicSpectralTheory §3.6a | yes, "Rankin–Selberg strip estimates and scalar comparison" | yes: for unitary cuspidal `GL_n`, `GL_m`, n, m>0 | untouched |
| R17.4.17 | ArithmeticGaloisRepresentations §§2.4–2.5 | yes, "Arithmetic Weil–Deligne adapter", "Local factors" | yes | untouched |
| R17.4.17 | ClassicalArithmeticCompletion §§7.12b–7.12c | yes, "Weil local constants", "Finite-image Artin functions" | yes: constants on the Grothendieck group of smooth Weil representations; Artin functions of finite Galois L/F | untouched |
| R17.6.1 | AutomorphicLFunctionsAndLocalFactors AL.2.2 | yes, "GL₂ newvectors" | yes: `K₀(Pⁿ)`, `K₁(Pⁿ)` and the newvector level | untouched |
| R17.6.4, R17.6.8 | ArithmeticGaloisRepresentations §§3.1–3.6, 1.9, 5.3 | yes, all eight sections | yes: Swan and Artin conductors, Weil–Deligne conductors, induction, reduction mod ℓ; residual representation; recognition | untouched; R17.6.8 cites §§3.1–3.6 only |
| R17.6.8, R17.6.12, R17.6.14 | ArithmeticGaloisRepresentations Layer 5 | yes, "recognition by Frobenius polynomials" | yes: a continuous semisimple representation is determined by Frobenius polynomials | untouched |
| R17.6.8, R17.6.11a, R17.6.12 | ModularForms Layers 3, 4, 6 | yes, "fixed-character old and new spaces", "primitive associates", "partial Atkin–Lehner operators" | yes: R17.6.8 uses Layers 4 and 6, the other two Layers 3–4 (oldforms) | untouched |
| R17.6.11a | ModularCurves Layers 5.2, 6.1, 0.5 | yes, "Full ordered bases and fixed pairing", "Katz–Mazur quotient problems", "Effective descent and spreading out" | yes: full-level representability for N≥3; quotient problems under a finite group; effective descent | untouched |
| R17.6.11a | SchemeAndStackFoundations §1.1 | yes, "Descent of quasi-coherent modules and of sheaves" | yes | untouched |

- Change since `6844336`: 17 insertions and 17 deletions in the README, all replacements of a citation's id inside 17 lines of *Needs:* or ownership text; no heading, statement, Check, source line or Lean declaration changed. The change is line for line the one `main` made to this README (the two diffs are identical). Against `main` the folder still has 149 insertions, 11 deletions, 7 headings added, none removed.
- Cross-roadmap citations resolved: the 34 rows above, each read in the supplier's README at this head: 11 rows for the ids the change rewrote and 23 for the other supplier citations of the 15 sections whose *Needs:* or ownership text changed. AnalyticNumberTheoryPartI, ModularForms and AlgebraicModularFormsAndSerreWeights are unchanged by this pull request, so they read as on `main`. The mechanical resolution lists one lead, an R15.2 in the untouched prose of R17.6.14: the supplier's identifier sentence defines it as Layer 2.
- Source locators checked against the text: 0; the changed passages carry none. Of the seeded sample, "Cubic monomial input" and "All-place comparison" lie in R17.4.17, whose *Needs:* line alone changed; their text and Source line are as the earlier reviews read them.
- Library declarations opened: 0; the change names none.
- Pull-request text: the title and the description in its present form. The paragraph on this roadmap, the row of the unit table (§§R16.2.14–R16.2.16, R16.3.10, R16.3.11, R17.3.13, R17.4.18) and the three other mentions agree with the folder's change, which against `main` is what it was at `6844336`. Counted at this head: 51 READMEs and 7 Lean files in 51 folders, nothing outside them.
- Record: 13 layers at the merge base, none removed, retitled or added.
- Dependency check: `depcheck: 34 roadmaps, 154 edges, 0 problem(s)`; no UPWARD or CYCLE line. AnalyticNumberTheoryPartI is on `main` and earlier in the merge order.
- Elaboration: `lake env lean` on `TauCetiRoadmap/GL2AutomorphicRepresentationsAndTransfer/Suggested.lean` gives 19 `sorry` warnings and nothing else. Automatic checks: all passed at this head (one note about `import Mathlib`, never a finding).

Overlap check: read AutomorphicLFunctionsAndLocalFactors, EndoscopicTransferAndUnitaryTraceComparison and AutomorphicFormsOnReductiveGroups; shared objects as in the previous review: the GL₂ Kirillov model (AL.2.2 owns the construction, R16.2.15 cites it), the standard ε-factors (owner AL.2.1.5, consumed by R17.4.18), rationality fields and exact descent (owner AutomorphicFormsOnReductiveGroups §5.7, cited by R16.4.5 and R17.3.13), the global Weil group (owner this roadmap, R17.5.0, consumed by EndoscopicTransferAndUnitaryTraceComparison). One other open pull request changes this folder and merges cleanly with this one; none drops an id this README cites or adds one of this folder's new ids.

Source independence: changed passages only; the changed text is section ids of other roadmaps, so 0 passages were compared with 0 sources; largest share langlands80, 24 of 202 citations on Source lines; arrangement not compared, since no layer is added, removed or reordered; bh06 and ip23 not read.

Research link: the roadmap builds the local and global GL₂ theory behind Jacquet–Langlands (1970), Langlands (1980) and Rohrlich–Tunnell (1997); the new R17.3.13 states Waldspurger's (1985) rational models, which HodgeClassesForJacquetLanglands uses after Ichino–Prasanna (2023). Rests on the README overview and wal85 §§I.1–I.2, II.1.

## Not verifiable

- [bh06] §9.10, (9.10.3), p. 68, and §9.11, p. 69, cited by R16.2.14: no legal open copy of the monograph; untouched by this change.
- [ip23] §3.2, p. 19, cited by R17.3.13: not read; the citation is unchanged.
- The description's sentences about the other 50 folders were read against those folders only for the file counts; each folder has its own review.
- The pull request has a newer head than `a3c0f35`; this report is of `a3c0f35` and says nothing of later commits.

Automatic checks set aside as false positives: none.

## Source issues

- none

## For the human reviewers

- none
