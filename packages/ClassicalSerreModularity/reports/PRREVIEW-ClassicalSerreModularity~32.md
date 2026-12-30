# Review of ClassicalSerreModularity (pull request #4629 at 84b73bd)
**Verdict:** accepted

**Summary.** Accepted: no findings, small corrections or format notes. The revised supplier citations resolve, and the Skinner–Wiles route correctly allows soluble Galois closure and sufficiently divisible local residue degrees. These updates came from main; the pull request preserves its seven added headings and its previously reviewed proof-note correction. The earlier licence question remains for human reviewers.

## Previous findings

- The previous report, of `5ec944d`, had no findings, small corrections or format notes.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| I.1 ordinary lifting: the preparation field has soluble Galois closure, rather than necessarily being abelian (line 333) | Two successive abelian steps with total group S₃ | S₃′ = C₃; C₃′ = 1; S₃′ ≠ 1 | Soluble does not mean abelian; SW99 §4.6 asks for soluble closure | Correct repair inherited from main |
| I.1 abelian preparation: unramified, sufficiently divisible residue degrees (line 334) | Unramified character of order 6; residue degree 12; split coefficient prime | ζ₆¹² = 1; ramification index = 1; at the split prime, residue degree = 1 | Kills the specified unramified character without requiring inertness | Correct repair inherited from main |
| SW99 dyadic obstruction (line 664) | F = ℚ; local unramified character θ₂ of order 8; global degrees 8 and 16 | For degree 8: θ₂(16) = ζ₈⁴ = −1; for degree 16: θ₂(256) = ζ₈⁸ = 1 | Degree 8 is obstructed; degree 16 retains local degree 8 | Source correction agrees with ArithmeticGaloisDuality §R02.4.6 |
| I.0 controlled potential modularity: corrected Hilbert-moduli pointer (line 293) | Rank-one Hilbert case; odd residue characteristic; conjugation diag(1,−1) versus I₂ | Determinants −1 versus +1; Hilbert dimension = 1 | H1 and H6.2–H6.5/H6.9 provide the moduli and compatible local loci | Citation clarified; theorem unchanged |
| I.2 Hilbert integral comparison: Hecke–Galois data pointer (line 358) | Nv = 11, fixed determinant 1, s_v = 1/11 | Nv·s_v = 1; replacing s_v by 1 gives 11 | §§6.7–6.8 retain the two Frobenius coefficients and local conditions | Citation clarified; theorem unchanged |
| R33.1.1 and R33.1.2: coefficient-prime and multiplicity-one inputs (lines 613, 627) | Rank two, labels {0,1}; a sum of two characters with Frobenius eigenvalues 2,3 | Singleton sums 0 ≠ 1; characteristic polynomial X²−5X+6 on both attached and isobaric sides | Rank-two regularity suffices; multiplicity one identifies the isobaric sum, contradicting cuspidality | Correct supplier pointers; statements unchanged |
| PR description: R27.1 → 4, R33.1 → 3; unchanged Lean declarations | Head versus merge base 47be388 | Four plus three new headings = 7; removed headings = 0; changed Lean declarations = 0 | Matches description | None |

The rows for untouched statements stand as in the previous review, of `5ec944d`.

The following rows resolve the supplier citations of the changed sections against main, including the unchanged inputs within those sections.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| I.0 | HilbertModularVarietiesAndShimuraCurves Layer H1 | yes | yes | Hilbert–Blumenthal moduli, polarizations and pairings; line 219 onward |
| I.0 | HilbertModularVarietiesAndShimuraCurves §§H6.2–H6.5 and H6.9 | yes | yes | Twisted torsion moduli, components and local loci; lines 1351–1508; extra local realizations remain here |
| I.1 | GL2AutomorphicRepresentationsAndTransfer Layers R17.3, R17.4 and R17.6 | yes | yes | Jacquet–Langlands, solvable towers/descent and classical local–global conductor comparison; §§R17.4.8–R17.4.11 and R17.6.4 |
| I.1 | AutomorphicGaloisRepresentations §§1.5 and 4.10–4.12 | yes | yes | Newform attachment and ordinary Hilbert attachment, with their normalization |
| I.1 | IntegralIwasawaTheory §§2.7a, 4.1, 6.0 and 6.3 | yes | yes | Pro-p rank, logarithmic defect and Deligne–Ribet congruences; lines 454, 614, 945, 1000 |
| I.1 | ArithmeticGaloisDuality §§R02.4.4, R02.4.6 and Layer R02.5 | yes | yes | Cohomological finiteness and Selmer dimension formulas; exact Grunwald–Wang obstruction and order doubling |
| I.1 | ClassFieldTheory Layer 13 | yes | yes | Class-field construction and arithmetic reciprocity; §13.1 |
| I.2 | GlobalGaloisDeformations Layers R04.3–R04.6, including §6.6 | yes | yes | Local conditions, global presentations, restriction maps and odd/dyadic Taylor–Wiles deformation data |
| I.2 | GlobalGaloisDeformations §§6.7–6.8 | yes | yes | Classifying surjection and construction from jointly injective characteristic-zero points; lines 1589–1667 |
| R33.1.1 | AutomorphicGaloisRepresentationsPartII Layers AG2.0, AG2.3 and AG2.6 | yes | yes | Good-place normalization, conjugate-self-dual existence, unconditional polarized admissibility; §§AG2.0.8, AG2.3.1, AG2.6.3 |
| R33.1.1 | AutomorphicGaloisRepresentations §3.13 | yes | yes | Geometric characters are algebraic Hecke avatars over CM fields too; lines 1853–1886 |
| R33.1.1 | AutomorphicLFunctionsAndLocalFactors §AL.3.7.2 | yes | yes | Isobaric multiplicity one retains constituent multiplicities and norm twists; lines 1799–1805 |
| R33.1.1 | ArithmeticGaloisRepresentations Layer 5 | yes | yes | Semisimple recognition by good Frobenius polynomials; §§5.1 and 5.3 |
| R33.1.2 | AutomorphicGaloisRepresentationsPartII Layers AG2.0, AG2.3 and AG2.6 | yes | yes | Same attachment/comparison interfaces; §R33.1.1 discharges the rank-two irreducibility hypothesis |
| I.0 | AlgebraicModularFormsAndSerreWeights Layer 4 | yes | yes | Local Serre-weight recipe, wild extension classes and dyadic alternatives; §§4.1–4.5. |
| I.0 | ArithmeticGaloisDuality Layer R02.4 and §§R02.4.5b–R02.4.6 | yes | yes | Global duality and Grunwald–Wang character prescription, including its exceptional class and order doubling. |
| I.0 | ArithmeticGaloisRepresentations Layer 4 | yes | yes | Oddness, finite residual-image classification and restriction of residual images. |
| I.0 | AutomorphicGaloisRepresentations §§3.10–3.14 | yes | yes | Hilbert attachments, convention dictionary, labelled Hodge–Tate degrees, determinant and absolute irreducibility. |
| I.0 | Chebotarev Layer 10 | yes | yes | Prescribed Frobenius classes have density #C/#G and remain infinite after finite exclusions; Completed/Chebotarev/README.md, line 410. |
| I.0 | ClassFieldTheory Layer 13 | yes | yes | Class fields, reciprocity and abelian characters; the additional local prescription is ArithmeticGaloisDuality §R02.4.6. |
| I.0 | GL2AutomorphicRepresentationsAndTransfer Layers R17.4 and R17.5 | yes | yes | Solvable base change/descent and dihedral/solvable Artin automorphy; field construction remains in I.0. |
| I.0 | InverseGaloisAndArithmeticFundamentalGroups §IG.2.5 | yes | yes | Lang–Weil is imported there from SieveMethodsAndPrimePatterns §5.4; its fixed-model estimate gives eventual nonemptiness. |
| I.0 | SerreWeightAndLevelOptimisation §§3.7, 4.2, 4.7 and 6.6–6.8 | yes | yes | Conditional weight optimization, odd-prime level stripping, weight-two bridge and KW minimal/parallel-weight lifts. |
| I.0 | SmallRamificationAndAbelianVarietyBaseCases §§5.0b–5.0c | yes | yes | Weight-two potential modularity with disjointness, single-representation descent and geometric eigensummands; retains the stated residual hypotheses. |
| I.1 | AlgebraicModularFormsAndSerreWeights §6.2 | yes | yes | Actual classical eigenform attachment with arithmetic Frobenius polynomial; conductor comparison also uses the cited transfer input. |
| I.1 | Chebotarev Layer 10 | yes | yes | Infinitely many primes in a prescribed Frobenius class, with finite exceptional sets discarded. |
| I.1 | DeformationAndDerivedPatchingAlgebra §§3.1–3.2, 4.3 and 5.2–5.6 | yes | yes | Depth comparisons, lifting through formally smooth maps, finite patch data and based-module patching. |
| I.1 | GlobalGaloisDeformations Layers R04.3–R04.4 | yes | yes | Global presentations, restrictions and changes of deformation problem; the nonsplit SW99 construction is retained in I.1. |
| I.1 | HilbertModularVarietiesAndShimuraCurves §§R18.3.1–R18.3.9 and R18.3.22 | yes | yes | Integral quaternionic forms, pairings, Hecke actions, Ihara inputs and characteristic-zero Jacquet–Langlands realization. |
| I.1 | IntegralHeckeAndGaloisDeterminants §0.5 | yes | yes | Trace/determinant comparison in rank two when 2 is invertible; the ordinary route assumes odd p. |
| I.1 | LocalGaloisDeformationRings §§F.2.11, 6.2–6.3 and 0.3 | yes | yes | Continuous pseudodeformations, distinguished nearly ordinary local rings, flag conditions and ordinary period endpoints. |
| I.1 | PadicHodgeTheory §6.4 | yes | yes | Rank-two ordinary, crystalline and semistable comparisons; monodromy distinguishes the weight-two conductor branches. |
| I.1 | SerreWeightAndLevelOptimisation §§3.1–3.6 and 4.7–4.8 | yes | yes | Ordinary/supersingular residual shapes, companion criteria and weight-two modular seeds, with the individual prime restrictions retained. |
| I.1 | SmallRamificationAndAbelianVarietyBaseCases §5.0e | yes | yes | Ordinary modularity and exact level at (p,k) = (3,2),(3,4),(5,6),(7,8),(13,14); I.1 treats the remaining instances. |
| I.2 | AlgebraicModularFormsAndSerreWeights §§3.1 and 5.10 | yes | yes | Hasse multiplication preserves q-expansion and raises weight by p−1; Deligne–Serre lifts the residual eigensystem. |
| I.2 | ArithmeticGaloisDuality Layer R02.6 | yes | yes | Taylor–Wiles local counts, dual-Selmer killing, relation bounds and odd/dyadic auxiliary-set numerics. |
| I.2 | AutomorphicGaloisRepresentations §§3.10–3.14, 4.4, 4.7 and 6.8–6.12 | yes | yes | Hilbert attachments, full local–global compatibility, integral Hecke representations and local-condition factorization. |
| I.2 | DeformationAndDerivedPatchingAlgebra §§1.9, 3.4–3.5, 3.14, 4.6, 5.2–5.8 and Layer 6 | yes | yes | Formal presentations, complete-intersection/flatness criteria, tensor components and component-sensitive patching; arithmetic R=T remains here. |
| I.2 | FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.4.20 | yes | yes | Crystalline weights {0,1} give Barsotti–Tate representations, including p=2; finite extension gives the potential version. |
| I.2 | GL2AutomorphicRepresentationsAndTransfer Layer R17.4 | yes | yes | Solvable base change and descent with local compatibility; I.0 supplies the fields and matching attachments. |
| I.2 | HilbertModularVarietiesAndShimuraCurves §§R18.3.12–R18.3.15, R18.3.22 and R18.3.25–R18.3.27 | yes | yes | Taylor–Wiles levels, integral diamond freeness, residual Hecke ideals, automorphic realization and dyadic norm-twist transport. |
| I.2 | LocalGaloisDeformationRings §§1.6, 1.13, 3.10, 4.9–4.15, 5.2, 5.6, 5.12–5.14, 8.2–8.19 and Layers 4–5 | yes | yes | Fontaine–Laffaille, crystalline, Barsotti–Tate, endpoint/dyadic quotients, their components and KW completed local tensor rings. |
| I.2 | PadicHodgeTheory §6.4 | yes | yes | Nonordinary crystalline endpoint reduction and its scalar local endomorphisms; retains actual lift and residual weights separately. |
| I.2 | SerreWeightAndLevelOptimisation §3.7, Layer 4 and §§6.6–6.11 | yes | yes | Conditional weight/level optimization and KW prescribed-local-type lifts, including the separate dyadic branches. |
| R33.1.2 | AutomorphicFormsOnReductiveGroups §§7.4–7.6 | yes | yes | Algebraic modular forms with actual coefficient action, finite-level/base-change comparisons and fixed central character. |
| R33.1.2 | AutomorphicGaloisRepresentations §§6.8–6.12 | yes | yes | Quaternionic dyadic Hecke representations and local conditions; §6.9 reconstructs the odd-prime unitary representation from its own determinant. |
| R33.1.2 | EndoscopicTransferAndUnitaryTraceComparison §§13.1 and 13.4 | yes | yes | Weak cohomological unitary base change to an isobaric GL₂ representation; cuspidality is deduced in R33.1.2. |
| R33.1.2 | GlobalGaloisDeformations Layers R04.5–R04.6 and G7 | yes | yes | Auxiliary finite-level deformation data and fixed-multiplier polarized problems; G7 begins with §8.1. |
| R33.1.2 | HilbertModularVarietiesAndShimuraCurves §§H6.2–H6.5, H6.9 and Layer R18.3 | yes | yes | Paired twisted moduli, compatible local loci and integral quaternionic modules; the extra local realizations remain targets here. |
| R33.1.2 | IntegralHeckeAndGaloisDeterminants Layers 0–1 | yes | yes | Degree-two determinant laws and henselian Cayley–Hamilton reconstruction under split absolutely irreducible residual data. |
| R33.1.2 | LocalGaloisDeformationRings §§3.1–3.10 | yes | yes | Hodge/inertial types, potentially semistable and crystalline quotients, coefficient transport and their characteristic-zero point criteria. |

- Increment since `5ec944d`: 65 changed lines, including generated progress/status updates from main; no added target, source or layer. Against merge base `47be388`, this folder still changes only README.md: 18 insertions, 4 deletions, no removed layer or item.
- Source text checked: SW99 §4.6, pp. 76–78, especially the auxiliary cyclic field on p. 76 and the soluble closure on p. 77; seeded targets affected are ordinary lifting, controlled residual potential modularity, Hilbert comparison and the unitary-tower input. Their unchanged source statements were not reviewed anew.
- Supplier pointers: 51 table rows; the relevant main and open scopes agree. No new construction or ownership claim is introduced. Core metadata remains `topic = "math.NT"`, `core = true`.
- Dependency check output: `depcheck: 161 roadmaps, 1125 edges, 0 problem(s)`; no UPWARD, CYCLE or moved line.
- Section check output: `sections: 0 finding(s) against 47be388ce256 (CYCLE, UNRESOLVED and HELD block)`.
- Automatic checks: every check passed at this head, including the targeted build and supplier-gap check. No failed check was set aside.
- Direct elaboration of `Suggested.lean`: success, with only the two `sorry` warnings at lines 81 and 120. All 9 declarations and their elaborated types are unchanged; no binder discrepancy arose. No new library declaration or one-tactic padding probe was needed for this increment.
- PR description and outside-file check: 91 READMEs + 15 Suggested.lean files + 1 classification file = 107 files, all within the brief's named scope. The folder's seven-section description and proof-note wording agree with the head.

Overlap check: read SerreModularityByCompatibleSystems, GL2ModularityLifting, PotentialModularityAndCompatibleSystems and OrdinaryAutomorphicFormsAndModularityLifting, including their matching open scopes; ClassicalSerreModularity owns the ordinary lifting and abelian-tower inputs, the others consume them. Isobaric multiplicity one belongs to AutomorphicLFunctionsAndLocalFactors. No new overlap; #6810 merges cleanly in this folder. The addition-id collisions in AdicSpacesPartII and ReductiveGroups concern their separate reviews and are already acknowledged in the description.

Filed text: none found.

Source independence: changed passages only; three changed prose passages compared with SW99 §4.6 and the cited Grunwald–Wang supplier, with no copied expression found. Largest source-key share before References: KW-II, 19 of 91 citations. No layer was added, removed or reordered in this increment; the earlier arrangement assessment stands.

Research link: R27.1 states Khare–Wintenberger's good-dihedral primes and Lemmas 6.1–6.3 and 8.2 (2009), used in their proof of Serre's conjecture and by Dieulefait–Pacetti (2022); R33.1 supplies the twist-two vanishing used by Pan (2022) and the unitary-tower input of Tung. Rests on the README's summary and the sources read.

Scope: mainstream mathematics — number theory; the pull request adds no target here, only section headings. Headlines: Khare–Wintenberger, Invent. Math. 178 (2009) and Ann. of Math. 169 (2009); Skinner–Wiles, Publ. Math. IHÉS 89 (1999); Clozel–Harris–Taylor, Publ. Math. IHÉS 108 (2008). Venues read on the DOI record, the journal's page, Numdam and the article. No cited author is the pull request's.

## Not verifiable

- The fingerprint report could not be made; the classifications in the pull request's record and the description's fingerprint totals were not verified.
- The unchanged citation [Ri], proof of Proposition 2.2, remains unverified: the earlier review found no copy on a host in a configured licence class.
- Description entries about the mathematics of other folders and the total of thirty-nine divided layers belong to their separate reviews.

## Source issues

- **Error** in SW99 at proof of Theorem A, §4.6, printed p. 76: the source says the auxiliary real cyclic field can have sufficiently divisible degree with all specified non-p primes inert; it should allow larger global degree while prescribing sufficiently divisible unramified local residue degrees, retaining complete splitting at p; affects the proof.

## For the human reviewers

- Licence: the README links [KW-I] to a preprint on a co-author's UCLA web page and [Ri] to the publisher's site `msp.org` (References). The sources service gives `msp.org` no licence class, so [Ri] was not read.
