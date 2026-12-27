# Review of ProjectiveConfigurationTheorems (pull request #9337 at 82f4fb3)
**Verdict:** accepted

Scope: POSSIBLY OUT OF SCOPE — published mathematics, for the added 1.4: it cites no source and no refereed text found states its inclusions (Hutchinson–Czédli, Algebra Universalis 8, 1978, read in an earlier review, state a different Fano identity). OpenAI's unrefereed library (`Reef/Two.lean`) proves the case of subobjects with injective doubling, not the general form for subgroup families; decision 1 names that development. Field: mathematics; not the author's own. A maintainer has decided the pull request is in scope.

**Summary.** Possibly out of scope: the added §1.4 cites no refereed source; only its consumer's case is in an unrefereed formal library. Accepted, with no finding: this is an incremental re-review of 0 changed lines in the folder since `82f4fb3`, and its subject is the pull request's title and description, which now describe the change to this folder correctly (one new section, 1.4, and its signature `fano_le_of_halving`; 53 added lines, none removed). The earlier correction about the description is repaired. One small correction and three format notes are carried from the previous review, none blocking; the correction and one note concern text this pull request did not write. The scope of the addition is recorded for the human reviewers; a maintainer has already decided it.

## C01 — Untouched text: README Summary, lines 8–10: the promise of a Check for each non-degeneracy hypothesis is not met by 4.1

The Summary says "for each, a Check gives a configuration that satisfies the others and violates the conclusion". No Check of 4.1 drops the affine independence of the triangle, so a reader cannot see that hypothesis is needed. An instance that would serve: `P₀, P₁, P₂ = (0, 0), (1, 0), (2, 0)` in `ℚ²` with `r = (1/2, 1/2, 1/2)` gives three collinear points, while `∏ rᵢ = 1/8` and `−∏ (1 − rᵢ) = −1/8`. A separate pull request would add that Check, or restrict the sentence to the sections it holds for. This pull request did not write the sentence and need not change it.

## N01 — Layer 1's Dependencies (line 256) do not say what 1.4 uses

The line names 1.1, 1.2 and 1.3 only. A sentence appended to it, "1.4 uses Mathlib only; its Checks use 1.3.", would complete it.

## N02 — The displayed inclusions of 1.4 (lines 215–216) read meets before sums without saying so

`X + A ∩ B ∩ D` means `X + (A ∩ B ∩ D)` and `X ∩ A + B ∩ D` means `(X ∩ A) + (B ∩ D)`, as the Lean statement and the route have it; read left to right the second inclusion would be another statement. A clause "∩ binds before +", or parentheses in the display, would fix the reading.

## N03 — Untouched text: README 1.1, line 97: the parenthesis on Schultz's Theorem IV.5 omits its dimension hypothesis

Theorem IV.5 is stated for a projective incidence space of dimension at least three; the parenthesis says only "(with the centre off the vertices)". A separate pull request could add "in dimension at least three".

## Previous findings

The previous review had no finding (no R item). Its other remarks, for the record:

- C01 (Summary's promise of Checks, 4.1) — not repaired: the head is unchanged; untouched text, written again as C01.
- C02 (description silent on the Lean declaration) — repaired: "one new section, §1.4, at the end of Layer 1, cited from this roadmap, with its signature `fano_le_of_halving` appended to that roadmap's `Suggested.lean`; nothing else in that folder changes".
- N01, N02, N03 — not repaired: the head is unchanged; written again under the same numbers.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.4 first inclusion (the statement the description names) | Route recomputed by hand: `x = a + b + d ∈ X` | `x − a = b + d ∈ (X+A) ∩ (B+D)`, likewise `x − b`, `x − d`; sum `3x − (a+b+d) = 2x`; right side in `𝓛`, halving gives `x` | holds | none |
| 1.4 Check "halving cannot be dropped" | `ℤ³` and `𝔽₂³`, coordinate lines, `X = ⟨(1,1,1)⟩` | `(X+A) ∩ (B+D) = ⟨(0,1,1)⟩`; det of `(0,1,1), (1,0,1), (1,1,0)` is `2`: index 2, the even-sum subgroup; `(1,1,1)` has sum 3, `(2,2,2)` sum 6 | true | none |
| Description against the change | diff of the folder from the merge base | README +38 lines (one heading, 1.4), `Suggested.lean` +15 lines (one theorem), 0 deletions, no other file | description true | none |

The rows of the previous review for the untouched statements stand as in that review, of `82f4fb3`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 4.11 (ExtractionOfGaussianFlagsPartIV) | ProjectiveConfigurationTheorems §1.4 | yes: README 1.4, `fano_le_of_halving` | yes: a set of subgroups closed under ∩, + and (by its 4.11(a)) halving; both inequalities match | the consumer's citation; 1.4 itself cites no other roadmap |

- Pull request text: title and every sentence of the description that concerns this folder read against the head (the sentence on §1.4 in the prose, the supplier-additions paragraph); none contradicted, no change of this folder unstated.
- Changed passages since `82f4fb3`: none (0 lines); no file changed outside the two folders of the pull request.
- Automatic checks: all passed. Dependency check: `depcheck: 169 roadmaps, 952 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against f2487899adc0 (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration: `Suggested.lean` gives 9 warnings, all `sorry`; no `set_option`, no sorried data.
- Fingerprints: no unit of this folder changes fingerprint; `metadata.toml` has `core = true`.
- Cross-roadmap citations: the consumer's citations of §1.3 and §1.4 resolve at this head (1.3 and 1.4 exist with those subjects).
- Filed text: none found.

Overlap check: the three closest-roadmap lists are empty; read ExtractionOfGaussianFlagsPartIV, whose 4.11 cites 1.4; nothing shared. The other open pull request that changes this roadmap (#6810) merges cleanly with this one.

Source independence: changed passages only; no passage changed since `82f4fb3`, so 0 passages compared this round (the previous review compared 6 passages of 1.4 and the docstring with 1 source, none shared). Largest share stays Schultz. No layer added, removed or reordered: contents not compared.

Research link: 1.4 is used by ExtractionOfGaussianFlagsPartIV 4.11(b), on the OpenAI collection's route to finiteness of Tate–Shafarevich groups (OAI26TSF §13.2.5, 2026, unrefereed), per the consumer README. The roadmap's own headlines are the classical configuration theorems (Schultz; Hartshorne), per its README.

## Not verifiable

- Hartshorne (cited in untouched text): no legal copy, as in the earlier reviews.
- A refereed statement of 1.4's inclusions: none found in the earlier reviews; not searched again this round.

## Source issues

- none

## Filed text

Filed text: none found.

## For the human reviewers

- **Scope.** 1.4 (README lines 209–245) cites no source. OpenAI `Reef/Two.lean` (unrefereed) proves the case of subobject lattices under injective doubling; the general form for subgroup families closed under halving is this roadmap's. Decision 1 names that development; a maintainer has decided the pull request is in scope.
