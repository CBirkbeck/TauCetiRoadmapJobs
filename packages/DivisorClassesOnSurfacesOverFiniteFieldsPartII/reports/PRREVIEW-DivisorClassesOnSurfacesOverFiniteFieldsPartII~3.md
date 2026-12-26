# Review of DivisorClassesOnSurfacesOverFiniteFieldsPartII (pull request #8589 at b7db0ce)
**Verdict:** accepted

**Summary.** Accepted: no blocking finding remains in this unchanged folder. The revised title and description agree with its scope and account for the supplier edits and fingerprint record. There are no new small corrections or format notes; the previous licence question remains for human review.

## Deferred findings

- D01 — stands

## Previous findings

- R01 — repaired: the previously repaired scalar Check in §1.1 remains unchanged, excluding characteristics 2 and 3 for its example with scalar 2.
- C01 — repaired: the description explicitly records the competing GroupSchemesOverABase §4.10 and SchemeAndStackFoundations §4.26 additions and requires the second merger to renumber its addition and citations.
- C02 — repaired: the description now lists the additional supplier-contract, Dependencies and downstream-consumer entries and names the fingerprint-change record.
- N01 — not repaired: deferred (D01).

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §3.6(b), splitting up to an integer, cited by the description | μ₃ → 1 over 𝔽₃, evaluated on 𝔽₃[ε]/(ε²) | For z = 1+ε: (r∘f)(z) = 1; [3](z) = (1+ε)³ = 1; [1](z) = 1+ε ≠ 1. | n = 3 works; n = 1 fails | none |

The other adversarial rows stand as in the previous review of `6b03e1e`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §2.3 | AlgebraicModuliForArithmeticGeometryPartII §2.13 | yes | yes | Proper identity component and one-family criterion retained; the expanded route does not change the supplied conclusions. |
| §3.6 | GroupSchemesOverABase §4.10 | yes | yes | Finite flat universally injective abelian quotient retained. |
| §§3.7, 3.9 | NeronModelsAndSemistableAbelianVarieties §3.15 | yes | yes | Infinite-field and arbitrary-field pointed curve clauses retained; added lists describe these inputs. |
| §3.9 | SchemeAndStackFoundations §4.26 | yes | yes | Pointed finite-field Bertini clause retained; the added dimension-zero convention concerns the general density theorem. |

- Delta: 0 changed lines in this folder since `6b03e1e`; no new target, source, layer, signature or fingerprint here; `core = true`.
- PR text: title, summary block and prose checked against the head and base diff; the folder is new, with no removed sections or declarations; four supplier folders and the record account for every other changed path.
- Automatic checks: all worker checks passed, including the targeted build, dependency, section and supplier-gap checks; no false positives set aside.
- Dependency check rerun: `depcheck: 145 roadmaps, 741 edges, 0 problem(s)`.
- Section check rerun: `sections: 0 finding(s) against ee1648fd958d (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`; Part I resolved at #8015, head `a9f7fc6`.
- Elaboration rerun: `Suggested.lean` succeeds with exactly 10 `sorry` warnings and no errors; the 23 declarations are unchanged, so the previous binder comparison and one-tactic probes stand.
- Source sample: no changed source locator or sampled target in this folder; no new locator verification required.
- Filed text: 0 changed sections compared; departures: none introduced; the previous comparison of 9 sections and Additions 1–3 of board issue 41544 stands.

Overlap check: unchanged ownership audit from `6b03e1e` read DivisorClassesOnSurfacesOverFiniteFields, TwistedBundlesAndHermitianPencils, TwistedBundlesAndHermitianPencilsPartII, JacobianChallenge, JacobianChallengePartII and AbelianSchemesAndArithmeticModuli. Part I §10.4 owns the statement-file dual form; §1.2 here owns the general predicate; JacobianChallengePartII §4.1 owns the chain form; JacobianChallenge §E.3 owns abelian duality. No dropped supplier id is reported at this head; the description accounts for the two shared addition ids.

Source independence: changed passages only; 0 changed passages in this folder, 0 new source comparisons. The prior comparison stands: largest share KLE05, 5 of 15 README locators; arrangement unchanged, so the contents comparison is not repeated.

Research link: §§2.3–3.9 supply the Picard-variety and Jacobian-quotient inputs behind the passage from the Tate conjecture for divisors to finiteness of `Ш` over global function fields (OAI26TCD, Proposition 13.2, unrefereed); the theorems themselves are Kleiman 2005, Brion 2017, Milne 1986 and Poonen 2004 (README References; texts read).

Scope: mainstream mathematics — Kleiman, The Picard scheme (FGA Explained, AMS 2005), Brion (Proc. Sympos. Pure Math. 94, 2017), Milne, Jacobian varieties (Arithmetic Geometry, Springer 1986; printed chapter read), Poonen (Ann. of Math. 160, 2004); Kleiman, Brion and Poonen read as arXiv texts, venues as the README gives them.

## Not verifiable

- GAB01 remains uncertified; no request reopened. Published pagination and OAI26lib provenance files were not rechecked in this incremental round.

## Source issues

- **Gap** in BRI16 at Lemma 2.9.1 (2), p. 26: the source picks the exponent from the nilpotency index over `k`, then appeals to compatibility with field extension; it should be the nilpotency index after base change to a perfect field, as for `Y^p = tX^p` with `t ∉ k^p`; affects the proof.

## For the human reviewers

- Licence: `exists_picVar`, `exists_jacobianRetract` and `exists_picProjector` follow the shapes of the classes PicVar, JacobianRetract and PicProjector of OAI26lib (openai/math, PicardSchemes/ProjectSpec.lean), with other names, binders and carriers; the filed text gives that library's licence as Apache 2.0.

