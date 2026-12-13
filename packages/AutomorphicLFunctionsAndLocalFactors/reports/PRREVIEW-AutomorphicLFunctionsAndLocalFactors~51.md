# Review of AutomorphicLFunctionsAndLocalFactors (pull request #3027 at 9b33c79)

**Verdict:** accepted

**Summary.** An incremental re-review of the 12 lines changed since `382c87f`: accepted, with no finding, one small correction and no format note; the correction does not block. The six changed `*Needs:*` lines are `main`'s own text, brought in by the merge: they prefix bare section ids with the name of the roadmap that owns them (ArithmeticLocallySymmetricSpaces, SmoothRepresentationsOfLocalGroups), and every citation in them resolves and states what is used. Left for a human: the paywalled sources, as before.

## C01 — This README conflicts with the open pull request that closes the supplier gaps of the automorphic roadmaps, both add an `AL.3.9.7`, and the description states no order

A trial merge of this head with the head of that pull request (#4856, at `7ca2867`) conflicts in `TauCetiRoadmap/AutomorphicLFunctionsAndLocalFactors/README.md` (and in six other READMEs this pull request changes). Here `AL.3.9.7` is *The local converse theorem for `GL(n)`*; there it is *The Rankin–Selberg analytic card*, so whichever merges second must renumber its section and its citations of it. The description names neither the other pull request nor an order. One sentence in the description would settle it, for example: "This pull request and the supplier-gap pull request for the automorphic roadmaps both add a section AL.3.9.7 to AutomorphicLFunctionsAndLocalFactors; the second to merge is rebased on the first and renumbers its section to AL.3.9.8, with its citations."

## Previous findings

The previous review, of `382c87f`, had no finding and no small correction; there is no R-numbered point to account for. Its one format note (the id AL.3.9.7 added by two open pull requests) still holds and is now part of C01 above, together with the conflict of the two heads.

## Verified sound

| Statement | Instances tried | Values computed | Result |
| --- | --- | --- | --- |
| Seeded sample: Check for the theta-Mellin formula (AL.3.5.1, untouched) | point mass, n=2, `|det g|=3`, θ₀=5, `|a|=2`, η=1, s=1 | `3¹·5·2^(2·1)=60`; without n: `3·5·2¹=30`. CogdellColumbia lines 264–268: `|det g|^s`, `|a|^(ns)`, ξ=0 removed, `Re(s)>1`, η unitary; §1.1.3, printed p.4 (line 195) | holds |
| AL.3.1.1 (changed citation): Whittaker functionals from SmoothRepresentationsOfLocalGroups §SR.2.3 | n=1: U trivial; n=2: one-dimensional π | n=1: `Hom_U(V,ψ)=V*`, dim 1 for a character; SR.2.3 states dim 1 for infinite-dimensional irreducible V of GL₂ and 0 for one-dimensional V | agree with the "n=2 uniqueness" clause |
| AL.3.3.5 (changed citation): derivative contracts from §SR.5.1 and §SR.5.3 | the two labelled targets | *mirabolic-derivatives* is under `### SR.5.1 Derivatives`; *highest-derivative-adapter* is under `### SR.5.3`, characteristic zero, Atobe–Kondo–Yasuda convention, as AL.3.3.5 uses it | resolve |
| AL.R.4 (changed citation): unramified Satake polynomial of an isobaric sum | n=2, `π=χ₁⊞χ₂` unramified at v | Satake parameters `{χ₁(ϖ),χ₂(ϖ)}`, polynomial `(1−χ₁(ϖ)X)(1−χ₂(ϖ)X)`: the union of the summands' parameters, from SR.4 and IntegralHeckeAndGaloisDeterminants §3a.1 | consistent |

The rows of the previous reviews for the untouched statements (AL.3.2.4, AL.3.3.2a, AL.3.3.8a, AL.3.7.1a, AL.3.9.7, AL.2.2.1, AL.3.2.1, and the EtaleCohomologyFoundations lists of AL.3.10) stand as in the previous review, of `382c87f`.

Supplier citations of the changed passages:

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| AL.R.3 | AutomorphicFormsOnReductiveGroups §§3.4–3.5, §§2.3–2.7 | yes | yes | 3.4 restricted tensor products, 3.5 spherical lines and Flath factorization; 2.3–2.7 real induction to smooth Fréchet globalization |
| AL.R.3 | ArithmeticLocallySymmetricSpaces §ALS.F.6 | yes | yes | *Automorphic forms, constant terms and cusp forms* (the rewritten citation) |
| AL.R.3 | GlobalNumberFields layers 5–6 | yes | yes | completed roadmap: full adeles; strong approximation and ideles |
| AL.R.3 | SmoothRepresentationsOfLocalGroups SR.1–SR.4 | yes | yes | Hecke algebras, induction, admissible representations, spherical representations and Satake |
| AL.R.3 | AdelicAlgebraicGroups §§0.1–0.4, 2.2–2.3 | yes | yes | local normalization to adeles and ideles; homogeneous integration, rational quotients |
| AL.R.3 | ArithmeticGaloisDuality §R02.3.2 | yes | yes | *Global function fields: class-field inputs* |
| AL.R.4 | SmoothRepresentationsOfLocalGroups Layers SR.2–SR.3, SR.4 | yes | yes | the rewritten citation; Layer SR.2 induction, SR.3 admissible complex representations, SR.4 Satake |
| AL.R.4 | IntegralHeckeAndGaloisDeterminants §3a.1 | yes | yes | *GLₙ Hecke polynomials and Frobenius conventions* |
| AL.3.1.1 | SmoothRepresentationsOfLocalGroups SR.2.3 *whittaker-functionals* | yes | yes | the labelled target stands under `### SR.2.3`; it states `Hom_U(V,ψ)`, Frobenius reciprocity and the GL₂ dimension-one theorem |
| AL.3.1.1 | SmoothRepresentationsOfLocalGroups Layer SR.3 | yes | yes | the rewritten citation; smoothness and admissibility |
| AL.3.1.1 | SmoothRepresentationsOfLocalGroups §SR.5.1 *mirabolic-derivatives*, §SR.5.3 *highest-derivative-adapter* | yes | yes | the rewritten citations; both labelled targets stand under those headings |
| AL.3.3.5 | SmoothRepresentationsOfLocalGroups §SR.5.1, §SR.5.3 | yes | yes | as for AL.3.1.1 |
| AL.3.3.5 | ClassFieldTheory layer 7 | yes | yes | *the absolute local Artin map, its normalizations, and conductors* |
| AL.3.7.3 | AutomorphicFormsOnReductiveGroups §5.7 | yes | yes | *Fields of rationality and descent* |
| AL.3.7.3 | ArithmeticLocallySymmetricSpaces §ALS.F.7, §ALS.5b.1, §ALS.5b.5 | yes | yes | the rewritten citation; algebraic weights and cohomological representations; Betti, de Rham and relative Lie algebra cohomology; cuspidal cohomology |
| AL.3.10.3 | SmoothRepresentationsOfLocalGroups Layers SR.1–SR.4 | yes | yes | the rewritten citation; four layer headings found |
| AL.3.10.3 | ArithmeticGaloisRepresentations Layer 3, §§3.1–3.3, 3.5 | yes | yes | Swan and Artin conductors, Weil–Deligne conductors, induction |
| AL.3.10.3 | ArithmeticGaloisDuality §R02.3.2 | yes | yes | as for AL.R.3 |
| AL.3.10.3 | EtaleCohomologyFoundations §§F.0.1–F.0.4, F.0.A1, F.0.A0, F.0.A2, F.1, F.2.1–F.2.7, F.3.0, F.3, F.4.0–F.4.6, F.5, F.6, F.10.1–F.10.5 | yes | yes | unchanged since the previous review, which found all 27 headings |

- The six changed lines are word for word lines of the README on `main` and at the merge base (each compared as a whole line): the merge brought them in. Against the merge base the folder still changes by 121 insertions and 6 deletions in the README only; 0 headings removed, 5 added; `Suggested.lean` unchanged by the pull request.
- Source locators checked against the text: 1 (Cogdell, Columbia lectures, §1.1.3, printed p.4).
- Cross-roadmap citations resolved at this head: 19 rows above, each opened in the cited roadmap; every supplier is on `main`.
- Dependency check: `depcheck: 35 roadmaps, 159 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean`: exit 0, 14 `sorry` warnings and nothing else.
- Automatic checks: all passed. The two issue-template files listed as differing from `main` do not differ from the merge base: `main` changed them after the merge, and the pull request does not touch them.
- The pull request's text against this head: no sentence about this folder is contradicted; the five added sections fall under "49 existing roadmaps receive 196 sections"; the 12 lines are no change of the pull request against `main`. What it leaves unstated is C01.
- Trial merge with the head of #4856 (`7ca2867`): conflicts in seven READMEs, this one among them; its `AL.3.9.7` is *The Rankin–Selberg analytic card*.

Overlap check: read AutomorphicLFunctionsAndLocalFactorsPartII, AutomorphicSpectralTheory, GL2AutomorphicRepresentationsAndTransfer, LocalFactorsOfTwistsAndTypes; nothing new shared by the changed lines; owners as in the previous review (number-field levels `K₁(N)`: AdelicAlgebraicGroups §§5.2, 5.5; the exponent bound and the local converse theorem: AL.3.3.8a and AL.3.9.7 here).

Source independence: changed passages only. 1 passage (the sampled Check) compared with 1 source (Cogdell, Columbia lectures), none shared; the changed lines are roadmap names before section ids and add no prose and no source locator; largest share of the added sections' locators Jacquet–Piatetski-Shapiro–Shalika 1983, 10 of 34, not readable (paywalled); no layer added, removed or reordered, so the arrangement was not compared.

Research link: the added AL.3 sections are the local Rankin–Selberg theorems of Jacquet–Piatetski-Shapiro–Shalika (1983), the generic unitary dual of Bernstein (1984) and Tadić (1986), and the local converse theorems of Henniart (1993) and Jacquet–Liu (2018), which Henniart (2002) uses to characterise the local Langlands correspondence for GL(n). Rests on the README's sources and Henniart 2002 §1.9, Jacquet–Liu p.3, read.

## Not verifiable

- Jacquet–Piatetski-Shapiro–Shalika, *Rankin–Selberg convolutions* (Amer. J. Math. 1983): paywalled; its locators in AL.3.2.4, AL.3.3.2a and AL.3.3.8a were not read.
- Henniart, *Caractérisation … par les facteurs ε de paires* (Invent. Math. 1993): paywalled; §3 was not read.
- Bernstein, *P-invariant distributions on GL(N)* (LNM 1041, 1984): paywalled; §8.9 was not read.
- Jacquet–Shalika, *On Euler products … I* (Amer. J. Math. 1981): paywalled; Proposition (1.5) and Corollary (2.5) were not read.

## Source issues

- none

## For the human reviewers

- Not tested: the source with the largest share of the added sections' locators, Jacquet–Piatetski-Shapiro–Shalika 1983 (10 of 34), is paywalled. Wording and arrangement were not compared against it, nor against Henniart 1993, Bernstein 1984 or Jacquet–Shalika 1981.
- The two recorded decisions of the human reviewers concern roadmaps under RiemannHypothesisForDirichletLFunctions; neither bears on this folder, which removes nothing.
