# Review of BaseChangeAndGaloisRepresentationsForUnitaryGroups (pull request #4629 at 5ec944d)
Folder: `TauCetiRoadmap/RiemannHypothesisForDirichletLFunctions/BaseChangeAndGaloisRepresentationsForUnitaryGroups/`
**Verdict:** accepted

**Summary.** Accepted: the added prerequisite supplies exactly the semisimple uniqueness used in §16.1, and introduces no mathematical change or blocking finding. Both earlier small corrections are repaired; one nonblocking format note remains. The earlier human-review observations about [FormalProof] and merge coordination remain, and fingerprint classifications could not be verified.

## N01 — Some revised citations still identify a single supplier section by its layer

In `TauCetiRoadmap/RiemannHypothesisForDirichletLFunctions/BaseChangeAndGaloisRepresentationsForUnitaryGroups/README.md`, lines 25 and 1034 still name twisting by AG2.2 (its section is §AG2.2.3), line 812 names attachment under solvable base change by AG2.2 (§AG2.2.5), and lines 1077 and 1101 name full coefficient-prime compatibility by AG2.6 (§AG2.6.10). These resolve, but the section ids would identify the intended inputs more precisely; this carries the previous N01 on passages this pull request revises.

## Previous findings

- No R-numbered finding was raised in the review of `84083f4`.
- C01 — repaired: the description now expressly acknowledges that about a hundred citations by title retain layer labels. Its “Citations” paragraph correctly covers this folder's citation-only revision.
- C02 — repaired: §16.1's *Needs:* paragraph, line 1039, now cites AutomorphicGaloisRepresentationsPartII §AG2.0.8 for uniqueness.
- N01 — not repaired: the remaining layer labels are unchanged; the nonblocking note above retains examples in the pull request's own revised passages.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result | Change |
|---|---|---|---|---|
| §16.1's cited semisimple uniqueness, AG2.0.8 | D = diag(1,3), P = [[1,1],[0,1]] | PDP⁻¹ = [[1,2],[0,3]]; both characteristic polynomials X²−4X+3; P intertwines the two actions | Same semisimple isomorphism class | Citation added |
| AG2.0.8's semisimplicity requirement | Trivial and unipotent representations of ℤ; generator matrices I₂ and [[1,1],[0,1]] | Both polynomials (X−1)²; fixed-space dimensions 2 and 1, respectively | Nonsemisimple competitor excluded | None |

The rows for untouched statements stand as in the previous review of `84083f4`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 16.1 | AutomorphicGaloisRepresentationsPartII AG2.2 | yes | yes: §§AG2.2.3–AG2.2.4 give twisting and the assembly pattern | Main; assembly used as a pattern |
| 16.1 | AutomorphicGaloisRepresentationsPartII AG2.3 | yes | yes: §AG2.3.1 supplies continuous semisimple attached representations over CM fields | Main |
| 16.1 | AutomorphicGaloisRepresentationsPartII §AG2.0.8 | yes | yes: two continuous semisimple good-place attached representations are isomorphic | Main, lines 508–520; added citation |
| 16.1 | AutomorphicGaloisRepresentationsPartII §AG2.5.1 | yes | yes: normalized spherical local parameter has the good-place polynomial | Main |
| 16.1 | AutomorphicGaloisRepresentationsPartII §AG2.6.3 | yes | yes: polarized de Rham weights, crystalline at spherical places | Main |
| 16.1 | EndoscopicTransferAndUnitaryTraceComparison §6.29 | yes | yes: weak base change with split/unramified matching and infinitesimal characters | Compact infinity meets property (*); [E⁺:ℚ] ≥ 2 retained |
| 16.1 | AutomorphicFormsOnReductiveGroups §§7.4–7.5 | yes | yes: algebraic modular forms and their automorphic realization | Definite unitary group has compact infinity and discrete rational centre |

- Increment: one prerequisite line replaced; no target, source, section, heading or Lean declaration added, removed or reordered.
- Seeded sample: §16.1's changed prerequisite checked; seven external supplier citations resolved. No new literature locator; zero library declarations changed.
- Record and description: all 29 replaced README lines against the merge base concern citations; no layer or theorem removed, no supplier added or dropped; family index and `Suggested.lean` unchanged.
- Outside-folder check: 91 READMEs, 15 Lean files and the classification record, all within the expressly authorized pull-request scope.
- Lean: direct elaboration exited 0 without output; targeted build passed, with only the existing Mathlib module-system warning. Zero declarations, so signature and one-tactic probes do not apply.
- Dependency check: `depcheck: 170 roadmaps, 1185 edges, 0 problem(s)`; no UPWARD or CYCLE.
- Automatic checks: all passed at this head, including the targeted build, dependency, section and supplier-gap checks. Independent rerun: `sections: 0 finding(s) against b25317fa05fd (CYCLE, UNRESOLVED and HELD block)`.
- Filed text: none found.

Overlap check: read the main scopes of LocalFactorsOfTwistsAndTypes, FiniteReductiveGroups and CongruenceModulesOfThetaLifts; they own local-factor theory, finite/depth-zero representation theory and theta-lift congruences respectively. The only added reference imports uniqueness from AutomorphicGaloisRepresentationsPartII §AG2.0.8, whose ownership the roadmap search also confirms at main and #6810. No object is added or replanned. The description supplies the rebase rule for the shared folder with #3027.

Source independence: changed passages only; one prerequisite line compared with its supplier, zero new source passages or locators. It adds a section title and id, not source prose. The previous largest share remains [FormalProof], 32 file-path locators; source wording and contents were not rechecked because no statement or layer arrangement changed.

Research link: Layer 10 makes the local Langlands correspondence for `GL_n` explicit at depth zero (Henniart 1992; Bushnell–Henniart 2005; Harris–Taylor 2001). Layers 14–16 give the Galois representations of polarized cuspidal representations and of definite unitary groups through weak base change (Labesse 2011; Caraiani–Scholze 2017; HLTT 2016), for the family's theta-lift congruence roadmaps. This rests on the README's Summary, Scope and References.

Scope: mainstream mathematics — The addition repairs a prerequisite citation for semisimple Galois-representation uniqueness, already stated in AutomorphicGaloisRepresentationsPartII §AG2.0.8. It introduces no target, section, source or contributor-defined mathematics; the scope test for a correction to an existing roadmap passes without reopening its settled targets.

## Not verifiable

- Fingerprint classifications: the head conflicts with the branch it merges into, so no merge-based fingerprint report could be made; the record's kinds were not inferred.
- Carried limitation: [CS] Corollary 5.5.5 was unavailable in the published numbering in the previous review; this change does not touch that citation.
- Carried limitation: [FormalProof] was previously inspected at a later commit than the one cited; its unchanged statements and source licence were not rechecked here.

## Source issues

- none

## For the human reviewers

- Scope: 10.27, 10.29a, 14.1–16.1 record the forms of [FormalProof] (README “Statements of the formal proof”, line 27; References), a Lean formalisation announced in November 2026; the change touches none of these forms.
- Licence: [FormalProof], the source with the largest share of locators (32 file paths), was read at four declarations in the previous review; its repository's licence remains unchecked.
- Order: #3027 also changes this README and conflicts with this head; the description leaves the order open (whichever merges second is rebased). The previous review recorded remaining layer-label citations there.
