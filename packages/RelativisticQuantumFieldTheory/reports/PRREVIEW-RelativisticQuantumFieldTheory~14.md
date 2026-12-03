# Review of RelativisticQuantumFieldTheory (pull request #3465 at af70586)

**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of the 4 lines of §7.1 changed since `e2aa8d9`. The one earlier finding is repaired: the converse positivity comparison is no longer a target, reflection positivity for the scalar reconstruction is stated on the strictly ordered positive-time tests, and §7.5 uses only that domain. No finding, no small correction, one format note; the two papers of Osterwalder and Schrader could not be read, so the new locators into them are unchecked, which is left to the human reviewers.

## N01 — The first Osterwalder–Schrader paper is cited in §7.1 but is not in the References

The changed paragraph of §7.1 (`README.md` line 4389) now cites "OS I, §§2–3, pp86–88" by a link only. The References list (line 5599) and the `*Needs:*` line of §7.1 (line 4400) name only the second paper. A References entry for K. Osterwalder and R. Schrader, *Axioms for Euclidean Green's functions*, Comm. Math. Phys. 31 (1973), with §§2–3, and "Osterwalder–Schrader I §§2–3" on the `*Needs:*` line, would let a reader find it where the other sources are.

## Questions for the author

- Does "retained in OS II, §§I and V" point at the right sections? I could not open either paper (see below). From memory, the axioms are restated near the start of the second paper and its §V is the analytic continuation; if E2 is restated in another section (§II or §IV.1), that locator would be the better one.

## Previous findings

- R01 — repaired: "The reverse implication does not follow from permutation symmetry and is not a target here"; line 4389 now reads "Identify this ordered-domain condition with E2 of [OS I …] and use it in the scalar OS II reconstruction."
- C01 (small correction) — repaired: "In the latter, tests and all their derivatives vanish unless every time is positive; equal times at distinct spatial points are allowed."

## Verified sound

| # | Statement (changed or affected text) | Instances and computed values (each side) | Result |
|---|---|---|---|
| A1 | §7.1 ¶2: positivity restricts from the all-positive-time zero-diagonal domain to the ordered domain | `n=2`: a test flat off `0<t₁<t₂` is flat on `t₁=t₂`, hence on `x₁=x₂`, and vanishes unless both times `>0`: ordered ⊂ all-positive. `n=1`: the domains coincide. `n=0`: both `ℂ`. | agrees |
| A2 | §7.1 ¶2: the reverse implication does not follow from permutation symmetry | Family of the previous review (`S₀=1`, `S₄=−(1/24)Σ_π T∘π`): ordered pairing `|f₀|²≥0`; all-positive pairing `−(1/3)∫w|g|²<0` (8 of 24 permutations). The head now asserts non-implication. | agrees |
| A3 | §7.1 ¶3: ordered tests (flat unless `0<x₁⁰<⋯<x_n⁰`), `Θf_n⊗f_m` in the zero-diagonal carrier | `Θf_n` nonzero only where `x₁⁰<⋯<x_n⁰<0`; product nonzero only where all `n+m` times are strictly ordered; a coincidence forces a time equality, where the product is flat. `n=m=1`: `x=y` forces `t=0`. Control: unreflected `f⊗f` at `(x,x)`, `t>0`, is `f(x)²≠0`. | agrees |
| A4 | §7.1 ¶3: the pairing `Σ S_(n+m)(Θf_n⊗f_m)` on the ordered domain is the positivity used in the reconstruction | §7.5 step 1 builds `B₊` from "the strictly ordered positive-time Schwartz tests above"; steps 2–5 use ordered tests only; no step uses positivity on the all-positive-time domain. | agrees |
| A5 | §7.1 last Check (cited by the changed ¶2): permuted ordered tests are not dense | `n=2`, bump at `((1,a),(1,b))`, radius `<|a−b|/2`: zero-diagonal, all times positive, value `≠0`; every permuted ordered test is `0` at `t₁=t₂`; evaluation is continuous. | agrees |

The rows for untouched statements stand as in the previous review, of `e2aa8d9`.

- Source locators: 2 added (OS I §§2–3 pp. 86–88; OS II §§I and V), neither readable (below). The seeded sample (§4.14, §5.1, §5.3, §5.12, §5.14, §5.18, §5.19, §6.3, §6.7, §6.13, §6.18, §6.25, §7.1, §7.4, §9.2) meets the change only in §7.1; of §7.1 only the two changed paragraphs were reviewed, and its untouched free-kernel statements stand as before. The README flags no locator as unverified.
- Library declarations: none cited by the changed lines; `Suggested.lean` is unchanged (its positive-time tests at line 258 are one-point tests, for which the two domains coincide).
- Record: 12 layers at the merge base, 12 at the head; no heading, item or Lean declaration removed, retitled or added; 11 insertions and 1 deletion against the base; nothing changed outside the folder.
- Cross-roadmap citations: the changed lines add none; the `*Needs:*` lines are unchanged.
- Automatic checks rerun at this head: every check 0, `OK`. Elaboration of `Suggested.lean`: 14 `declaration uses sorry` warnings, no other output; no Lean line changed, so the signatures and the one-tactic probe stand as before.
- Dependency check: `depcheck: 34 roadmaps, 268 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.
- Pull request text against the head: "adds four paragraphs and two checks", "makes the ordered test-domain convention explicit", "replaces the unsupported converse-comparison request with identification of the native OS E2 condition", "no Lean declarations change" and independence of the other open revision of this roadmap (the two heads merge cleanly) all agree with the diff.

Overlap check: read NoncompactQuantumSymmetry, QuantumFoundations, LocalVariationalFieldTheory (main) as in the previous review; nothing shared; the change adds no object and no citation, and no open pull request drops an id this roadmap cites.

Source independence: changed passages only; 2 passages compared with 6 sources (`fr19`, `by01`, `fewster16`, `bf00`, `hw01`, `eg73`), none shared (none of seven distinctive phrases of the changed text occurs in them); the two Osterwalder–Schrader papers could not be read; largest share and contents not compared (no layer added, removed or reordered).

Research link: Layer 7 is the Osterwalder–Schrader reconstruction of a Wightman theory from Euclidean Green functions under the linear-growth condition (Osterwalder–Schrader 1973, 1975), which constructive field theory uses to pass from Euclidean limits to relativistic theories; rests on the README's references and the pull request's stated purpose, not on a text read this round.

## Not verifiable

- That E2 of OS I, §§2–3, pp. 86–88, is positivity on tests flat unless `0<x₁⁰<⋯<x_n⁰`, and that OS II §§I and V retain it (line 4389): the Project Euclid pages for both papers returned a block page to the sources service and an empty page to a direct read; the DOI of `os75` is paywalled. The statement agrees with my recollection of OS I, which is not a check.
- "The ordered-domain definition and E2 condition were checked against OS I §§2–3 and OS II §§I and V" and "AI assistance: drafted and checked with OpenAI Codex" in the description: nothing to check at the head.

## Source issues

- none

## For the human reviewers

- Licence: the manifest records `os75` as certified from Project Euclid, but the cached file is a failed fetch with no text of the paper; OS I (cited at `README.md` line 4389) has no manifest entry. The Osterwalder–Schrader locators of Layer 7 are unchecked against the text.
- Scope: as in earlier reviews, two much-cited sources are course notes: `borcherds-qft` and `unsw-qft` (unpublished, waived). The change cites only the two Osterwalder–Schrader papers.
- Not tested: the arrangement was not compared this round (no layer changed).
