# Review of EllipticCurveModularityImaginaryQuadratic (pull request #4629 at 5ec944d)

**Verdict:** accepted

**Summary.** Accepted, with no findings, small corrections or format notes. The title and description agree with this folder's four citation changes, and the folder is unchanged since `ff00df2`. The earlier source-status and licence points remain for human review.

## Previous findings

- None: the review of `ff00df2` had no findings, small corrections or format notes.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §0.3 `solvable_preparation`, local genericity in the cited §AG2.7.9 | F=ℚ(i), p=5, q=13; unramified arithmetic Frobenius matrices M=[[0,2],[1,0]] and D=diag(1,3) | 5²≡−1 (mod 13); det M=det D=3; q⁻¹=2; M²=2I; ratios(M)=(4,4), ratios(D)=(2,3) in 𝔽₅ | M passes the local nonratio test; D fails. This checks the local condition, not existence of a global representation. | none |

The rows for untouched statements stand as in the previous review, of `ff00df2`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §0.3 `solvable_preparation` | AutomorphicGaloisRepresentationsPartII §AG2.7.9 | yes, README line 3675 | yes: infinitely many decomposed-generic witnesses, avoiding any finite set | supplies q>5; no irreducibility assumption added |
| §8.6 | AutomorphicGaloisRepresentationsPartII §AG2.0.4 | yes, README line 433 | yes: algebraic Hecke-character avatars, local reciprocity and labelled Hodge–Tate numbers | geometric-character converse remains in AutomorphicGaloisRepresentations §3.13 |
| Layer 8 Dependencies | AutomorphicGaloisRepresentationsPartII §AG2.0.4 | yes | yes | same character dictionary |
| Supplier contract for §8.6 | AutomorphicGaloisRepresentationsPartII §AG2.0.4 | yes | yes | branch's supplier README equals current main's |

- Change verified: 0 lines since `ff00df2`; against `b25317f`, four citation replacements, with no headings, targets, declarations or suppliers added or removed; `core = true` remains present.
- PR text: “In the other changed READMEs only citations change” describes this folder accurately; the aggregate counts remain 91 READMEs and 15 `Suggested.lean` files. Every other changed file belongs to a folder or record named as this PR's own.
- Sources: 0 new locators checked; all seeded targets and their source passages are unchanged.
- Citations: all four replacements resolved; the adjoining §3.13 character theorem was also read and is unchanged since `ff00df2`.
- Libraries and signatures: 0 new library declarations opened; the four supplied elaborated signatures retain the explicit hypotheses, and no Lean declaration changed.
- Automatic checks: every worker check passed, including the targeted build and supplier-gap check; independent elaboration passed with only three `sorry` warnings at lines 45, 73 and 88.
- Dependency check: `depcheck: 163 roadmaps, 1055 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against b25317fa05fd (CYCLE, UNRESOLVED and HELD block)`.
- Filed text: none found.

Overlap check: read EllipticCurveModularityImaginaryQuadraticPartII, EllipticCurveModularityTotallyReal and PotentialModularityAndCompatibleSystems on main; no object is introduced by these citation changes. The previous ownership conclusions stand; no layer or id is removed.

Source independence: changed passages only; 0 changed prose passages and 0 new source comparisons. No layer is added, removed or reordered, so the previous arrangement comparison stands. Largest share remains `openai` (previously approximately 43 of 91 locators).

Research link: the headline `imaginary_quadratic_modularity` is Theorem 1.1 of the OpenAI preprint (2026), which builds on Allen–Khare–Thorne, Caraiani–Newton and Allen et al. (Annals 2023), all cited by the README; the line rests on the README and on `openai` §9 and its reference list.

Scope: mainstream mathematics — the check is of what this revision of a roadmap on main adds: no section, target or source, only four narrowed citations, which passes without more. No venue was verified anew; the headline's own source is the 2026 preprint `openai` (unrefereed, read from its text), as reported to the human reviewers.

## Filed text

Filed text: none found.

## Not verifiable

- Fingerprint classifications: the report could not be made because the head conflicts with its merge target; the record's kinds were not checked or inferred.
- The algebraic Hecke-character notes cited in §8.6, second Lemma 1, pp.9–10, were not opened; that citation is unchanged.

## Source issues

- none

## For the human reviewers

- Source status: the principal source and source of `imaginary_quadratic_modularity` is the 2026 OpenAI preprint in the README's first reference, hosted on GitHub with no journal reference. This revision adds no target.
- Licence: that preprint is read from `github.com/openai/math`; the repository's licence was not read in this review.

