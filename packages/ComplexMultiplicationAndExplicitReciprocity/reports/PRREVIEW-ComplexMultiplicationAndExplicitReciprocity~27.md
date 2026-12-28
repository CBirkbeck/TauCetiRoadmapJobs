# Review of ComplexMultiplicationAndExplicitReciprocity (pull request #4629 at 5ec944d)
**Verdict:** accepted

**Summary.** Accepted: no blocking findings or small corrections; two existing format notes remain on text this pull request does not change. The folder has no changes since the accepted review at `5ec944d`, and the title and description accurately describe its citation-only revision. Fingerprint classifications remain unverified because the merge conflicts prevent that check; no scope or licence question remains for human reviewers.

## N01 — Untouched text: README §1.2, line 154, presents an undeclared proposed name as code

In `TauCetiRoadmap/ComplexMultiplicationAndExplicitReciprocity/README.md`, `cmSerreTensor M A` appears in code font, but `Suggested.lean` declares no such name. Writing “which we call the CM Serre tensor”, or leaving the proposed name outside code font, would distinguish it from an existing declaration. This belongs in a separate change.

## N02 — Untouched text: README §§0.2 and 1.2 use target titles as lower-case noun phrases

In `TauCetiRoadmap/ComplexMultiplicationAndExplicitReciprocity/README.md`, lines 79, 107 and 158–175, quoting or capitalising the target titles would clarify the references; for example, “serre tensoring by a CM ideal”. This belongs in a separate change.

## Previous findings

The previous report had no R findings or small corrections.

- N01 — not repaired: `cmSerreTensor M A` remains in code font at README line 154; carried as the nonblocking N01 on untouched text.
- N02 — not repaired: lower-case target-title phrases remain at README lines 79, 107 and 158–175; carried as the nonblocking N02 on untouched text.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §4.1, arithmetic Frobenius of the inverse-character avatar; the supplier citation is part of the revision described by the PR | Gaussian value `c=−1+2i` at norm five; coefficient prime different from five | Geometric value `c⁻¹=(−1−2i)/5`; arithmetic value `(c⁻¹)⁻¹=−1+2i=c`; norms `5=5`, versus wrong inverse norm `1/5` | The two inversions give the stated covariant eigenvalue | None |

The rows for untouched statements stand as in the previous review, of `5ec944d`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §4.1 | AutomorphicGaloisRepresentationsPartII §AG2.0.4 | yes, on main | yes: the algebraic character avatar, its local identity with geometric Artin, and multiplicativity | Reopened for the normalization witness; no citation changed since the previous review. |

- Incremental diff: 0 lines, no outside changes; against the merge base: 7 README lines replaced, solely citations; no target, layer, source, supplier or Lean declaration added or removed.
- PR prose checked: “In the other changed READMEs only citations change, or names and numbers that belong to one” describes this folder exactly; the stated overall counts recompute to 91 READMEs and 15 `Suggested.lean` files.
- Previous notes verified in the README and Lean file; `metadata.toml` retains `topic = "math.NT"` and `core = true`.
- Seeded sample: no statement changed; the new witness above checks §4.1's cited normalization. Source locators newly checked: 0; supplier sections reopened: 1; library declarations newly opened: 0.
- The worker's automatic checks all passed, including the targeted build and supplier-gap check. Independent Lean elaboration passed with only `sorry` warnings at lines 72 and 95; the five signatures are unchanged.
- Dependency check: `depcheck: 179 roadmaps, 1080 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Section check: `sections: 0 finding(s) against b25317fa05fd (CYCLE, UNRESOLVED and HELD block)`.
- Filed text: none found.

Overlap check: the previous review read ComplexMultiplicationAndExplicitReciprocityPartII, NonordinaryCMSpecialValues and EllipticCurveModularityPartIIGL2TypeAbelianVarieties; its ownership conclusions stand with no incremental change. The avatar is owned by AutomorphicGaloisRepresentationsPartII §AG2.0.4 and cited here; no new overlap is introduced.

Source independence: changed passages only; 0 changed source-based passages, so 0 new comparisons. The previous largest-share source was MilneCM; no layer was added, removed or reordered, so the arrangement comparison was not repeated.

Research link: Layer 4's attached character, `L(E/K)=L(ψ)L(ψ̄)` and the Tate-module splitting are inputs of Burungale–Tian's rank-zero `p`-converse (BT, arXiv 2025, Annals 2026, proof of Theorem 1.1); Layers 2–3 state explicit CM reciprocity (MilneCM §9). Rests on the README's References and on BT read at p.6.

Scope: mainstream mathematics — number theory. Verified through Crossref and Numdam: Shimura, Acta Math. 141 (1978); Gross–Zagier, Invent. Math. 84 (1986); Yang, Math. Ann. 329 (2004); Kato, Astérisque 295 (2004). Streng's reciprocity law is an arXiv preprint resting on Shimura's refereed law. No cited author matches the pull request's author.

## Not verifiable

- The fingerprint report could not be made because this head conflicts with the branch it merges into; classification kinds and the description's fingerprint counts were not verified.

## Source issues

- none

## For the human reviewers

- none
