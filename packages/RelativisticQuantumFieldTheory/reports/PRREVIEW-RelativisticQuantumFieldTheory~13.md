# Review of RelativisticQuantumFieldTheory (pull request #3465 at e2aa8d9)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 10 changed lines since `418e313`. The four added paragraphs (§7.1, §7.2, §7.5) and the two added Checks of §7.1 were recomputed statement by statement, the untouched sentences of §7.1 and §7.5 they refer to were read against them, and the pull request's text was read against the head. One finding: the converse positivity comparison that the new §7.1 paragraph keeps as "a separate theorem with its hypotheses explicit" has no hypothesis stated anywhere except permutation symmetry, and it is false at that generality (a counterexample is computed below). One small correction, no format note; one licence remark is left for a human.

## R01 (P2) — The converse positivity comparison is false under permutation symmetry, the only hypothesis the text gives it

The second new paragraph of §7.1 (`README.md` line 4387) says "The converse comparison required below remains a separate theorem with its hypotheses explicit", and the sentence it points to (line 4389) reads "Prove the comparison with the positive-time formulation used by the selected OS theorem under permutation symmetry." No other hypothesis is named, so an implementer is asked to pass from positivity on strictly ordered tests to positivity on all positive-time zero-diagonal tests from permutation symmetry, and that implication fails.

Counterexample. Fix an even, bounded `w ≥ 0` on `ℝ³`, not identically zero, and for a Schwartz `F` on `(ℝ⁴)⁴` put `T(F) = ∫ w(a−b) F((−t,b),(−t,a),(s,a),(s,b)) dt ds da db`. Let `S₀ = 1`, `S₄ = −(1/24) Σ_π T(F∘π)`, and `S_n = 0` otherwise. This family is normalized, continuous, permutation symmetric and translation invariant (shift `t`, `s`, `a`, `b`); with `w` radial it is also invariant under spatial rotations and time reflection. On strictly ordered sequences every `Θf_n⊗f_m` with `n+m=4` vanishes wherever two times agree, while `T∘π` only sees configurations with two pairs of equal times, so the pairing is `|f₀|² ≥ 0`. For a two-point test `f₂`, symmetric in its arguments, supported at positive times near two far-apart spatial points, exactly 8 of the 24 permutations contribute and `S₄(Θf₂⊗f₂) = −(1/3) ∫ w(a−b) |∫ f₂((t,a),(t,b)) dt|² da db < 0`. So positivity holds on the ordered domain and fails on the all-positive-time domain.

The smallest change: name the hypotheses in the new sentence, and bring "under permutation symmetry" at line 4389 into line with them. What the family above lacks is covariance under rotations mixing time and space. Under the full E′ hypotheses the converse can be taken from §7.5 step 4: the `S_n` then agree off coincidences with real-analytic functions, a rotation-covariant remainder supported on equal-time walls must be supported on coincidences, and cutoffs near the walls converge under the integral. This route is a sketch I did not check in detail; the hypotheses are the author's to choose. The family above would serve as a negative-control Check.

## C01 — "supported where every time is positive distinct" does not say which domain is meant

In the first sentence of the second new paragraph of §7.1 (line 4387) the second domain is "the zero-diagonal domain supported where every time is positive distinct". Read as "all times positive and pairwise distinct", a test supported there splits exactly into a finite sum of permuted strictly ordered tests (the open chambers are disjoint), the comparison becomes trivial, and the test of the last Check of §7.1, which is nonzero at an equal-time configuration, is not in the space. That Check calls the space "the all-positive-time zero-diagonal space", which is the reading the paragraph needs. Would "the zero-diagonal tests vanishing unless every time is positive" do?

## Verified sound

| # | Statement (changed or affected text) | Instances and computed values (each side) | Result |
|---|---|---|---|
| A1 | §7.1 new ¶1: correlation data are continuous functionals on the zero-diagonal spaces, with induced translation, rotation, permutation, reflected-conjugation operations | Coincidence locus `x_i=x_j` is preserved by the diagonal Euclidean action, by permutations and by `θ` with reversal; flatness is preserved. `n=0`: `S₀` on `ℂ`, normalization `S₀(1)=1`. | agrees |
| A2 | §7.1 new ¶2: restriction of positivity from the all-positive-time domain to the ordered one | Ordered test vanishes on the open set `t_i>t_j` (`i<j`), whose closure contains `x_i=x_j`; so all derivatives vanish there: ordered ⊂ zero-diagonal, all times positive. | agrees |
| A3 | §7.1 new ¶2: general tensor concatenation is not closed; new Check 1 | `n=m=1`: carrier is all of `𝒮(ℝ⁴)`; `(f⊗f)(0,0)=f(0)²≠0` at the coincidence `x₁=x₂=0`. | agrees |
| A4 | §7.1 new ¶2: reflected tensor product on positive-time domains is admissible and continuous | `Θf_n` vanishes for times `>0`, `f_m` for times `<0`; a cross coincidence forces both times `=0`, where each factor is flat; within-group coincidences flat by hypothesis. Tensor product is continuous bilinear on Schwartz spaces. | agrees |
| A5 | §7.1 new Check 2: sums of permuted ordered tests are not dense | `n=2`, bump at `((1,a),(1,b))`, radius `<|a−b|/2`: zero-diagonal, value `≠0` there; each permuted ordered test has value `0` at `t₁=t₂`; evaluation is Schwartz-continuous. `n=1`: no wall, no obstruction. | agrees |
| A6 | §7.1 new ¶2 with line 4389: converse comparison "under permutation symmetry" | Family of R01: ordered pairing `|f₀|²≥0`; all-positive pairing `−(1/3)∫w|g|²<0` (8 of 24 permutations, each `∫w|g|²`). | fails: R01 |
| A7 | §7.2 new ¶: growth predicate plus normalization and the separate laws is exactly E′ | E0′ at lines 4422–4428 is `S₀=1`, continuity, `σ_n≤A(n!)^B`, `|S_n(f)|≤σ_n N_(n,ns)(f)`; with covariance, positivity, symmetry, cluster this is the input of line 4431. Nothing dropped. | agrees |
| A8 | §7.5 new ¶: exported outputs | Each named output is constructed in step 4 (analytic functions, recovery of `S_n`, boundary values `W_n`) or step 5 (isometry `H_OS→H_W` and inverse); none is new mathematics. Last sentence consistent with step 5's contact-term remark. | agrees |
| A9 | §7.5 step 1 (affected): `B₊` on strictly ordered tests | Uses only the ordered domain, which the change keeps; the non-density of A5 concerns the other domain and does not touch step 1's density claim. | agrees |

- Source locators: the change adds none and alters none. The seeded sample (§0.4, §1.1, §1.2, §3.2, §3.10, §4.2, §4.14, §5.2, §5.5, §5.19, §6.5, §6.10, §6.11, §6.14, §6.24) falls outside the changed and affected passages. The README flags no locator as unverified.
- Library declarations: no file of the pinned Mathlib or Tau Ceti states Schwinger functions, Osterwalder–Schrader axioms or this reflection positivity (the only "reflection positivity" at the pin is that of graph parameters under `TauCeti/Combinatorics/DenseGraphLimits/Representability/`); nothing to cite instead.
- Record: 12 layers at the merge base, 12 at the head; no heading, item or Lean declaration removed, retitled or added; 10 insertions, 0 deletions; nothing changed outside the folder.
- Cross-roadmap citations: the changed lines add none; the `*Needs:*` lines of §7.1, §7.2 and §7.5 are unchanged.
- Earlier review: it read another pull request of this roadmap and had no finding; nothing to repair.
- Automatic checks rerun at this head: every check 0, `OK`. Elaboration of `Suggested.lean`: 14 `declaration uses sorry` warnings, no other output. No Lean line changed, so the elaborated signatures (no lost binder among the 44 declarations) and the one-tactic probe stand as before.
- Dependency check: `depcheck: 35 roadmaps, 271 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.
- Pull request text against the head: "adds four paragraphs and two checks", "preserves every existing theorem hypothesis", "No Lean declarations change" and "independent of the mixed-vacuum amendment" (the two heads merge cleanly) all agree with the diff.

Overlap check: read NoncompactQuantumSymmetry, QuantumFoundations, LocalVariationalFieldTheory (main) and ConstructiveFieldTheoryPhi4 (open); nothing shared: ConstructiveFieldTheoryPhi4 hands Osterwalder–Schrader reconstruction and the Euclidean Schwinger distributions to this roadmap (its README line 730), and none of the four states correlation data on zero-diagonal tests or a positivity-domain comparison.

Source independence: changed passages only; 6 passages compared with 5 sources (`fr19`, `by01`, `fewster16`, `bf00`, `hw01`), none shared (none of eight distinctive phrases of the added text occurs in them); `os75` could not be read; largest share and contents not compared (no layer added, removed or reordered).

Research link: Layer 7 is the Osterwalder–Schrader reconstruction of a Wightman theory from Euclidean Green functions under the linear-growth condition (Osterwalder–Schrader 1975), which constructive field theory uses to pass from Euclidean limits to relativistic theories; rests on the README's references and the pull request's stated purpose, not on a text read this round.

## Not verifiable

- Which positive-time domain OS II uses in its positivity axiom ("the positive-time formulation used by the selected OS theorem", line 4389): the copy of `os75` in the sources cache holds no text of the paper (the fetch returned a block page), and the DOI resolves only to a paywalled page. R01 does not depend on it.
- "AI assistance: drafted and checked with OpenAI Codex" in the description: nothing to check at the head.

## Source issues

- none

## For the human reviewers

- Licence: the manifest records `os75` as certified from Project Euclid, but the cached file is a failed fetch with no text of the paper; the DOI is paywalled. The OS II locators of Layer 7 are therefore unchecked against the text.
- Scope: as in earlier reviews, two much-cited sources are course notes: `borcherds-qft` and `unsw-qft` (unpublished, waived). The change itself cites no source.
- Not tested: the arrangement was not compared this round (no layer changed).
