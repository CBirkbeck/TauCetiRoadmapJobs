# Review of EllipticCurveModularityImaginaryQuadratic (pull request #4629 at ff00df2)

**Verdict:** accepted

**Summary.** An incremental re-review of the one line changed in the folder since `7bbc75a`: `metadata.toml` gains `core = true`. The line comes from `main` through the merge (the folder's `metadata.toml` at this head equals `main`'s), and it is right for a number-theory roadmap. The pull request's own change to the folder is still the four narrowed citations of AutomorphicGaloisRepresentationsPartII, which resolve and state what is used. There are no findings, no small corrections and no format notes; the human reviewers have the same two factual points on the main source's status and licence.

## Previous findings

- none to account for: the previous report, of `7bbc75a`, had no finding, no small correction and no format note.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §0.3 `solvable_preparation`, whose *Needs:* line cites AutomorphicGaloisRepresentationsPartII §AG2.7.9 (the statement the pull request's text in this folder cites) | F=ℚ(i), p=3, q=5 (split, 5≡2 mod 3): ρ̄=1⊕ε̄; ρ̄ with Frobenius eigenvalues β, β³ in 𝔽₉, β of order 8 | 1⊕ε̄: ratio q^{±1}, never generic. Second: det β⁴=−1≡5, cyclotomic; ratio β² of order 4, not in 𝔽₃, so ≠5^{±1}≡2: generic | "decomposed generic" is needed and not vacuous at p=3; §AG2.7.9 assumes it and gives witnesses avoiding a finite set, as §0.3 uses | none |

The rows for the untouched statements stand as in the previous review, of `7bbc75a`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §0.3 `solvable_preparation` | AutomorphicGaloisRepresentationsPartII §AG2.7.9 | yes, "Infinitely many decomposed generic primes" (the branch's copy of that folder equals main's) | yes: continuous decomposed generic `r:G_F→GL_n(k)`, infinitely many witnesses avoiding any finite set; any number field, any finite field | unchanged since `7bbc75a` |
| §8.6 | AutomorphicGaloisRepresentationsPartII §AG2.0.4 | yes, the `l`-adic character of an algebraic Hecke character, its Hodge–Tate numbers and weight | yes | unchanged |
| Layer 8 Dependencies | AutomorphicGaloisRepresentationsPartII §AG2.0.4 | yes | yes | unchanged |
| supplier contract row for §8.6 | AutomorphicGaloisRepresentationsPartII §AG2.0.4 | yes | yes | unchanged |

- The changed line: `TauCetiRoadmap/EllipticCurveModularityImaginaryQuadratic/metadata.toml` reads `topic = "math.NT"`, `core = true`, identical to `main`'s file; the pull request's diff against its merge base `b25317f` does not touch it. Number theory is a core area; the key is present and is not `core = false`.
- Pull request text: the title and description still describe this folder's change (only citations change in this README; 0 headings and 0 Lean declarations added or removed; 8 changed lines against the merge base). The description's counts hold at this head: 91 READMEs and 15 `Suggested.lean` files changed against `main`.
- Source locators checked against the text: none anew; the changed line carries no locator and the seeded targets lie in untouched text.
- Cross-roadmap citations resolved: the 4 of the table, in this branch, where the cited folder equals main's.
- Library declarations opened: none; no Lean statement changed. The five names listed as found nowhere at the pins are target names of supplier roadmaps, as before.
- Elaboration: `Suggested.lean` elaborates with three `declaration uses sorry` warnings (lines 45, 73, 88) and nothing else.
- Dependency check: `depcheck: 104 roadmaps, 502 edges, 0 problem(s)`; no UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against b25317fa05fd`. Automatic checks: all passed in the worker's run; the note on `import Mathlib` is not raised.
- Another open pull request (#7226) also changes this README; the two heads merge cleanly. Filed text: none found.

Overlap check: read EllipticCurveModularityImaginaryQuadraticPartII, EllipticCurveModularityTotallyReal, PotentialModularityAndCompatibleSystems; nothing shared with the changed text, which states no object.

Source independence: changed passages only; the one changed line is a metadata key with no prose, and the four lines the pull request changes against `main` are citations of another roadmap, 0 passages shared. Largest share `openai`, about 43 of about 91 locators. Contents were not compared: no layer is added, removed or reordered.

Research link: the headline `imaginary_quadratic_modularity` is Theorem 1.1 of the OpenAI preprint (2026), which builds on Allen–Khare–Thorne, Caraiani–Newton and Allen et al. (Annals 2023), all cited by the README; the line rests on the README and on `openai` §9 and its reference list.

Scope: mainstream mathematics — the check is of what this revision of a roadmap on main adds: no section, target or source, only four narrowed citations, which passes without more. No venue was verified anew; the headline's own source is the 2026 preprint `openai` (unrefereed, read from its text), as reported to the human reviewers.

## Filed text

Filed text: none found.

## Not verifiable

- The fingerprint changes: the worker's fingerprint report could not be made, so the kinds the pull request's record under `goals/fingerprint-changes/` gives for this folder's units were not checked.
- The algebraic Hecke-character notes cited in §8.6 (second Lemma 1, pp.9–10) were not opened: the sentence that cites them is unchanged.

## Source issues

- none

## For the human reviewers

- Source status: the source with the largest share of the locators, and the source of the headline `imaginary_quadratic_modularity`, is a 2026 preprint held in a GitHub repository (first entry of the README's References), with no journal reference. This revision adds no target.
- Licence: that preprint is read from `github.com/openai/math`; the repository's licence was not read in this review.
