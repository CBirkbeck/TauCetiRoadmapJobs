# Review of AutomorphicFormsOnReductiveGroups (pull request #4629 at 84b73bd)
**Verdict:** accepted

**Summary.** Accepted: since the head the previous review accepted, the folder's `README.md` and `Suggested.lean` are unchanged; the 78 changed lines are the generated progress and status files that a merge of `main` brought in, identical to `main`'s and not the pull request's text. The pull request's own 25-line change to this folder still resolves against its suppliers at this head, and the title and description describe it correctly. There are no findings, no small corrections and no format notes, and nothing new is left for a human to decide.

## Deferred findings

- D01 — stands

## Previous findings

The previous report (of `5ec944d`) had no findings, no small corrections and no format notes, so there is nothing to account for.

## Verified sound

| Statement | Instances tried | Left-side values | Right-side values | Result / change |
|---|---|---|---|---|
| §0.3 Check (cited by the added progress text): on `ℝ_{>0}` with `dt/t` and `H(t)=max(t,t⁻¹)`, `∫H^{−r}dt/t=2/r` for `r>0`, divergent at `r=0` | `r=1`, `r=2`, general `r>0`, `r=0` | `∫₀¹t^r dt/t + ∫₁^∞t^{−r}dt/t = 1/r + 1/r`; `r=1`: 2; `r=2`: 1; `r=0`: `∫dt/t` diverges at both ends | `2/r`: 2 at `r=1`, 1 at `r=2`; no finite value at `r=0` | Agrees; threshold `r₀=0` as stated; no change |
| §4.1 Needs (the pull request's own change): a unipotent group has a central normal series with quotients subgroups of `𝔾_a`; in characteristic zero each is trivial or `𝔾_a` | `U₃`; `𝔾_a`; characteristic `p` control | `U₃`: `1⊂Z⊂U₃`, commutator `xz'−x'z∈Z`, quotients `𝔾_a`, `𝔾_a²` refined to three copies of `𝔾_a`; `𝔾_a`: one step | Char 0: additive polynomials are `aX`, so subgroups of `𝔾_a` are `0`, `𝔾_a`. Char `p`: `X^p`, `X^p−X` give `α_p`, `𝔽_p` | Agrees; the characteristic-zero restriction is needed and stated; no change |

Untouched statements and their adversarial rows stand as in the previous review, of `5ec944d`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §2.2 | LieHighestWeight §9.2 | yes, this head, `TauCetiRoadmap/RepresentationTheory/LieHighestWeight/README.md` line 2104 | yes | heading *Reductive enveloping centers and the actual invariant maps* matches the title the Needs line quotes; the supplier's four lines changed since `5ec944d` lie in its Layers before 9 |
| §2.2 | LieHighestWeight §9.4 | yes, this head, line 2246 | yes | *Reductive central characters and the ordinary orbit theorem* |
| §4.1 | ReductiveGroups §5.1 | yes, this head, `TauCetiRoadmap/ReductiveGroups/README.md` line 2606 | yes: central normal series with quotients subgroups of `𝔾_a` (Milne, Proposition 14.21) | none of the supplier's hunks since `5ec944d` touches §5.1; the characteristic-zero refinement is cited to Milne in §4.1 itself |

- Incremental scope: `README.md` and `Suggested.lean` are byte-identical at `5ec944d` and this head; the 78 changed lines are in `PROGRESS.md` (34) and `STATUS.md` (44), both equal to `main`'s copies. No section, target, source or Lean declaration added, so the seeded sample falls on no changed passage.
- The pull request's text: the entry for this roadmap ("the citations of `gap:reductive-enveloping-centers` name LieHighestWeight §9.2 … §4.1 cites ReductiveGroups §5.1, and Milne's Remark 14.24(a) and 14.63") matches the 25-line change from the merge base `47be388` (README 21 lines, `Suggested.lean` docstring 4 lines; no heading or declaration removed or added). Totals recounted at this head: 91 READMEs and 15 `Suggested.lean` files changed against `main`; the classification file holds 48 strengthened sections and 85 editorial roadmap entries covering 2422 sections, 2470 in 86 roadmaps, as the description says.
- Cross-roadmap citations resolved at this head: 3 (table above).
- Automatic checks at this head: all passed, including the targeted build, the dependency check, the section check and the supplier-gap check. Independent reruns: `depcheck: 169 roadmaps, 1174 edges, 0 problem(s)`; `sections: 0 finding(s) against 47be388ce256 (CYCLE, UNRESOLVED and HELD block)`.
- Direct `lake env lean` elaboration of `Suggested.lean` passed with no output. The file declares nothing, so no signature comparison or one-tactic probe applies.
- `metadata.toml` has `topic = "math.NT"` and `core = true`. Changes outside the folder lie in the folders the pull request owns and in its fingerprint record; the worktree was not modified.
- Filed text: none found.

Overlap check: read AutomorphicSpectralTheory, AutomorphicSpectralTheoryPartII, AutomorphicLFunctionsAndLocalFactors; nothing shared beyond what the earlier reviews recorded (real representation inputs owned here, spectral extensions and local-factor applications theirs), and no README text of this folder changed. Another open pull request also changes this folder and its head conflicts with this one; the description's merge-order block names it under "Also changed by". A second open pull request that touches the folder merges cleanly with this one.

Source independence: changed passages only; 0 passages of `README.md` or `Suggested.lean` changed since `5ec944d`, so none compared; largest share remains Bernstein–Krötz, 22 of about 90 named locators (the earlier review's count); no layer added, removed or reordered, so the arrangement was not compared again.

Research link: Layer 2's Casselman–Wallach globalization follows Bernstein–Krötz (2014); Flath factorization (§3.5) and Clozel's rationality theorem (1990, §5.7) feed the rationality argument of Allen–Calegari–Caraiani–Gee–Helm–Le Hung–Newton–Scholze–Taylor–Thorne (2023, §7.1) that AutomorphicGaloisRepresentationsPartII §AG2.0.9 states. Rests on the README's references and §AG2.0.9 as read.

Scope: mainstream mathematics — automorphic forms and real reductive groups: Bernstein–Krötz, Israel J. Math. 199 (2014); Vogan, Ann. of Math. 120 (1984); Kostant, Ann. of Math. 74 (1961); Lapid, Israel J. Math. 112 (1999), venues verified in Crossref's records; Borel–Jacquet and Flath, Proc. Sympos. Pure Math. 33 (1979), as the README gives them. No cited author is the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- The fingerprint report could not be made, so the kinds the pull request's record gives were not verified or inferred; only its totals were counted.
- Source texts unavailable to earlier reviews remain unverified; no reviewed file changed, so no new locator depends on them.
- The description's entries for other roadmap folders were not checked here: each has its own review.

## Source issues

- none

## For the human reviewers

- none
