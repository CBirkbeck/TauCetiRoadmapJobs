# Review of PotentialModularityAndCompatibleSystems (pull request #4629 at 84b73bd)

**Verdict:** accepted

**Summary.** Accepted: this incremental re-review found no finding. Since the head read last, the folder changed only in its generated `PROGRESS.md` and `STATUS.md`, which the merge of main brought in; the README and `Suggested.lean` are as reviewed, and the pull request's own change remains fifteen supplier citations made exact. One small correction and one format note are carried forward, with one unanswered question; none blocks, and nothing is left for a human to decide.

## C01 — Untouched text: supplier lists in README §§2.2, 3.3, 3.5, 3.6, 4.2 and 4.12a omit section signs

The *Needs:* lists on lines 531, 922, 946, 958, 974, 1004 and 1187 of `TauCetiRoadmap/PotentialModularityAndCompatibleSystems/README.md` still write several ids after one bare supplier name, for example “HilbertModularVarietiesAndShimuraCurves H1.1, H1.8, H2.6, H6.4”, so the ids after the first are not explicitly attached to that supplier and a supplier edge can be lost. These lines are identical at the merge base and on main: in a separate pull request, write `HilbertModularVarietiesAndShimuraCurves §§H1.1, H1.8, H2.6, H6.4` and the corresponding full-name, section-sign forms for the other lists.

## N01 — The §1.3 prerequisite list has a full stop between its final suppliers

In `TauCetiRoadmap/PotentialModularityAndCompatibleSystems/README.md`, line 104, “PadicHodgeTheory Layer 3. AutomorphicGaloisRepresentationsPartII §AG2.6.1”: a semicolon would match the other separators.

## Questions for the author

- The question on §8.4 (line 1427) remains: which clause needs AutomorphicGaloisRepresentationsPartII §AG2.6.10's full coefficient-prime comparison, with its `ExtremelyRegularIrreducibility` hypothesis? §AG2.6.3 supplies the stated de Rham/crystalline conclusions and the ordinary flag cites Geraghty, Corollary 3.1.4. That source was not read, so the possible redundancy is unverified.

## Previous findings

The review of `5ec944d` had no R findings. Its nonblocking remarks:

- C01 — not repaired: lines 531, 922, 946, 958, 974, 1004 and 1187 are unchanged; they are not this pull request's text. Written again as C01.
- N01 — not repaired: line 104 still reads “PadicHodgeTheory Layer 3. AutomorphicGaloisRepresentationsPartII §AG2.6.1”. Written again as N01.
- Question on §8.4 — unanswered: line 1427 still cites both §AG2.6.3 and §AG2.6.10.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| §1.3 determinant-Hodge condition (cites §AG2.6.1, a citation this pull request made exact) | Rank two, H={0,2}, H′={1,1} | ΣH=2=ΣH′; H has distinct entries, H′ has not; the supplier's ExtremelyWeak keeps the sum, not the multiset | Matches the cited predicate | None |
| §2.5a additive strong approximation (`additiveStrongApproximationAwayFromPlace`, re-elaborated) | K=ℚ, w=2, S={3}, U₃=1+3ℤ₃, V∞=(1/5,1/3), x=1/4 | x−1=−3/4∈3ℤ₃; 1/5<1/4<1/3; norm 1 at odd primes; 2-adic norm 4>1. No integer lies in (1/5,1/3) | Witness meets every clause; excluding w is necessary | None |

The diff since `5ec944d` changes no statement; the other adversarial rows stand as in the previous review, of `5ec944d`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.2, 1.4, 1.5 | AutomorphicGaloisRepresentationsPartII §AG2.P.4 | yes, “Arbitrary-rank compatible data and operations” | yes: defines `Weak` and `Strict`, Strict implies Weak | supplier unchanged since `5ec944d` apart from its status file |
| 1.3 | AutomorphicGaloisRepresentationsPartII §AG2.6.1 | yes, “Weak, very weak and extremely weak automorphic data” | yes: `VeryWeak`, `ExtremelyWeak`, Weak ⇒ VeryWeak ⇒ ExtremelyWeak | same |
| 1.9 | AutomorphicGaloisRepresentationsPartII §AG2.0.4 | yes, the l-adic character of an algebraic Hecke character | yes: `galoisChar`, `hodgeTate_galoisChar`, `AlgHeckeChar.wt` are named there | same |
| 1.2, 1.4, 1.9 | AutomorphicGaloisRepresentations §§7.1 and 3.13 | yes at this head, under those ids | yes: the carrier and operations; geometric characters and algebraic Hecke characters | that folder is changed by this pull request; both headings stand |

- Change since `5ec944d`: 45 lines, all in `PROGRESS.md` and `STATUS.md`; the folder differs from main only in the README's 15 citation lines, so both generated files are main's. README and `Suggested.lean`: 0 lines changed. 13 layers kept; no section, target, source, declaration or supplier added or removed.
- Source locators: 0 newly checked; none of the 15 seeded targets lies in a changed passage.
- Cross-roadmap citations resolved: 5 (table above), plus AlgebraicModularFormsAndSerreWeights R15.4 in the Conventions, which that roadmap's README maps to its Layer 4 (“The local Serre weight”).
- Elaboration: `Suggested.lean` elaborates with `sorry` on line 48 as the only warning; the elaborated type of `additiveStrongApproximationAwayFromPlace` keeps `[Field K] [NumberField K]`, the three hypotheses on w and both open-nonempty hypotheses. No declaration changed, so padding probes were not repeated.
- Automatic checks: all passed at this head (targeted build, dependency, section and supplier-gap checks). Dependency check rerun: `depcheck: 169 roadmaps, 1195 edges, 0 problem(s)`.
- Pull request text: “In the other changed READMEs only citations change, or names and numbers that belong to one” covers all 15 replacements here; the title describes the wider sectioning change. Nothing in it is contradicted by this folder.
- Outside the folder: every changed file lies in a roadmap folder that has its own review, or is the declared record `goals/fingerprint-changes/section-remaining-layers.toml`. `core = true` is present. No cited id is dropped by an open pull request; #6810's changes to this folder merge cleanly with this one.
- Filed text: none found.

Overlap check: the scope audit of the earlier review stands for ClassicalSerreModularity, GL2ModularityLifting, PotentialAutomorphyInfrastructurePartII, PotentialAutomorphyInfrastructure and LocalGaloisDeformationRings; nothing new is shared. `Weak`/`Strict` and algebraic-character weights keep their owners, AutomorphicGaloisRepresentationsPartII §§AG2.P.4 and AG2.0.4.

Source independence: changed passages only; 0 roadmap passages changed and 0 source passages newly compared. No layer was added, removed or reordered; the earlier wording, reuse and arrangement review stands.

Research link: Layers 2–7 develop Moret-Bailly's integral-point theorem (1989) and the field selection behind the potential modularity theorems of Taylor (2002, 2006), Snowden (2009) and Khare–Wintenberger (2009); Layer 1 builds the compatible systems of BLGGT (2014) and ACC+ (2023). This rests on the README's summary and References.

Scope: mainstream mathematics — number theory; the change adds no section, target or source. Headlines rest on Moret-Bailly (Ann. Sci. ENS 22, 1989), Taylor (J. Inst. Math. Jussieu 2002; Doc. Math. 2006), Khare–Wintenberger (Invent. Math. 178, 2009), BLGGT and ACC+ (Annals); venues as the README's References give them, not fetched again.

## Filed text

Filed text: none found.

## Not verifiable

- The fingerprint report could not be made (the check failed or ran out of time); the kinds given in the pull request's record were not judged.
- The section check, rerun for this review, did not finish within its time limit and checked nothing; the result relied on is the automatic run at this head, which passed.
- Geraghty, *Modularity lifting theorems for ordinary Galois representations*, Corollary 3.1.4: not read; the question on §8.4 is carried forward without a new source search.

## Source issues

- none

## For the human reviewers

- none
