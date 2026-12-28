# Review of AutomorphicFormsOnReductiveGroups (pull request #4629 at 5ec944d)
**Verdict:** accepted

**Summary.** Accepted: the folder is unchanged since the head the previous review accepted, and the pull request's title and description, read against the folder's change from the merge base and against this head, describe that change correctly. There are no findings, no small corrections and no format notes, and nothing new is left for a human to decide.

## Deferred findings

- D01 — stands

## Previous findings

The previous report (of `a634f00`) had no findings, no small corrections and no format notes, so there is nothing to account for.

## Verified sound

| Statement | Instances tried | Left-side values | Right-side values | Result / change |
|---|---|---|---|---|
| §4.1 Needs (named in the description): a unipotent group has a central normal series with quotients subgroups of `𝔾_a`; in characteristic zero each is trivial or `𝔾_a` | `U₃` (Heisenberg); `𝔾_a` itself; trivial group; characteristic `p` control | `U₃`: `1 ⊂ Z ⊂ U₃`, `Z={x=z=0}`, commutator `[(x,z),(x',z')]=xz'−x'z∈Z`; quotients `Z≅𝔾_a`, `U₃/Z≅𝔾_a²`, refined to `𝔾_a,𝔾_a,𝔾_a`. `𝔾_a`: one step. Trivial group: empty series | Char 0: additive polynomials are `aX`, so subgroups of `𝔾_a` are `0`, `𝔾_a`. Char `p`: `X^p` and `X^p−X` give `α_p`, `𝔽_p`, neither trivial nor `𝔾_a` | Agrees; the characteristic-zero restriction is needed and is stated; no change |

Untouched statements and their adversarial rows stand as in the previous review, of `a634f00`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §2.2 | LieHighestWeight §9.2 | yes, this head, `TauCetiRoadmap/RepresentationTheory/LieHighestWeight/README.md` line 2106 | yes, as the previous review read it | heading *Reductive enveloping centers and the actual invariant maps* matches the title the Needs line quotes |
| §2.2 | LieHighestWeight §9.4 | yes, this head, line 2248 | yes, as the previous review read it | *Reductive central characters and the ordinary orbit theorem* |
| §4.1 | ReductiveGroups §5.1 | yes, this head, `TauCetiRoadmap/ReductiveGroups/README.md` line 2606 | yes: central normal series with quotients subgroups of `𝔾_a` (Milne, Proposition 14.21) | the characteristic-zero refinement is cited to Milne in §4.1 itself, not to the supplier |

- Incremental scope: 0 changed lines in the folder since `a634f00` (the two files are identical at both heads); no section, target, source or Lean declaration added, so the seeded sample falls on no changed passage.
- The pull request's text: the entry for this roadmap ("the citations of `gap:reductive-enveloping-centers` name LieHighestWeight §9.2 … §4.1 cites ReductiveGroups §5.1, and Milne's Remark 14.24(a) and 14.63") matches the 25-line change from the merge base (README 21 lines, `Suggested.lean` docstring 4 lines; no heading or declaration removed or added; the Milne reference entry added). Totals recounted at this head: 91 READMEs and 15 `Suggested.lean` files changed against `main`; the classification file holds 48 strengthened sections and 85 editorial roadmap entries covering 2421 sections, 2469 in 86 roadmaps, as the description says. The title describes the pull request as a whole; for this folder it divides no layer and the description says what it changes instead.
- Cross-roadmap citations resolved at this head: 3 (table above). The 14 READMEs changed outside the folder since `a634f00` change no line of a supplier section this roadmap cites; one changed line elsewhere cites this roadmap's §7.5, with that citation unchanged.
- Automatic checks at this head: all passed, including the targeted build, the dependency check, the section check and the supplier-gap check. Independent reruns: `depcheck: 179 roadmaps, 1074 edges, 0 problem(s)`; `sections: 0 finding(s) against b25317fa05fd (CYCLE, UNRESOLVED and HELD block)`.
- Direct `lake env lean` elaboration of `Suggested.lean` passed with no output. The file declares nothing, so no signature comparison or one-tactic probe applies.
- Changes outside the folder lie in the folders the pull request owns and in its fingerprint record; the worktree was not modified.
- Filed text: none found.

Overlap check: read AutomorphicSpectralTheory, AutomorphicSpectralTheoryPartII, AutomorphicLFunctionsAndLocalFactors; nothing shared beyond what the previous review recorded (real representation inputs owned here, spectral extensions and local-factor applications theirs), and no folder text changed. Another open pull request also changes this folder and its head conflicts with this one; the description's merge-order block names it under "Also changed by" with the rule that the second to merge is rebased on the first.

Source independence: changed passages only; 0 passages changed since `a634f00`, so none compared; largest share remains Bernstein–Krötz, 22 of about 90 named locators (the earlier review's count); no layer added, removed or reordered, so the arrangement was not compared again.

Research link: Layer 2's Casselman–Wallach globalization follows Bernstein–Krötz (2014); Flath factorization (§3.5) and Clozel's rationality theorem (1990, §5.7) feed the rationality argument of Allen–Calegari–Caraiani–Gee–Helm–Le Hung–Newton–Scholze–Taylor–Thorne (2023, §7.1) that AutomorphicGaloisRepresentationsPartII §AG2.0.9 states. Rests on the README's references and §AG2.0.9 as read.

Scope: mainstream mathematics — automorphic forms and real reductive groups: Bernstein–Krötz, Israel J. Math. 199 (2014); Vogan, Ann. of Math. 120 (1984); Kostant, Ann. of Math. 74 (1961); Lapid, Israel J. Math. 112 (1999), venues verified in Crossref's records; Borel–Jacquet and Flath, Proc. Sympos. Pure Math. 33 (1979), as the README gives them. No cited author is the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- The fingerprint report could not be made (the head conflicts with the branch it merges into), so the kinds the pull request's record gives were not verified or inferred; only its totals were counted.
- Source texts unavailable to earlier reviews remain unverified; nothing in the folder changed, so no new locator depends on them.
- The description's entries for other roadmap folders were not checked here: each has its own review.

## Source issues

- none

## For the human reviewers

- none
