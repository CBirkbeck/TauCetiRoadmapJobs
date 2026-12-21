# Review of AutomorphicLFunctionsAndLocalFactors (pull request #7284 at 7ae4c71)
**Verdict:** accepted

**Summary.** Accepted: the six changed lines repair the previous small correction and format note without changing a mathematical statement. The two newly named Hecke declarations supply the recurrence and coefficient criterion used by the stabilization argument. There are no findings, small corrections or format notes; nothing further is referred to the human reviewers.

## Previous findings

The previous report, of `c72263e`, had no blocking findings.

- C01 — repaired: the Dependencies paragraph of AL.4, line 2471, now starts with ReductiveGroupsPartII; the internal-section clause has gone. The individual sections retain their prerequisites.
- N01 — repaired: the needs of AL.5.2.2, lines 2552–2553, name the pinned good-prime coefficient recurrence and the bad-prime `U_p` coefficient criterion, with their correct fully qualified names.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| AL.5.2.2: newly cited good-prime recurrence | Weight 2; p=3; ε(3)=1; a(1)=1; a(3)=0; m=1,3 | m=1: a(3)=0=0·1; m=3: a(9)=−3=0·0−3·1 | correct exponent and sign | none |
| AL.5.2.2: newly cited `U_p` criterion after raising level | Same recurrence data; α=i√3, β=−i√3; m=0,1,3; cuspidal a(0)=0 | a_α(0)=αa_α(0)=0; a_α(3)=αa_α(1)=i√3; a_α(9)=αa_α(3)=−3 | criterion agrees at level 3N | none |
| AL.5.2.2: root condition in that argument | Same data, but α=1, β=3 satisfy only αβ=3 | a_α(3)=0−3=−3; αa_α(1)=1 | nonroot excluded | none |

The rows for untouched statements stand as in the previous review, of `c72263e`.

The retained supplier citations in the changed AL.4 paragraph resolve on main as follows. No new cross-roadmap citation is introduced in AL.5.2.2.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| AL.4 Dependencies | ReductiveGroupsPartII RG2.5.2 | yes, README line 6771 | yes: Weil L-group and its action | Frobenius coset remains constructed in AL.4.1.1 |
| AL.4 Dependencies | SmoothRepresentationsOfLocalGroups SR.4 | yes, README line 2884 | yes: Satake theory and spherical parameters | spherical parameter statement at line 3017 |
| AL.4 Dependencies | IntegralHeckeAndGaloisDeterminants §3a.1 | yes, README line 1200 | yes: normalized Satake coefficients | normalization at line 1232 |
| AL.4 Dependencies | ArithmeticGaloisRepresentations §§2.4–2.7 | yes, README lines 1708, 1812, 1918, 1997 | yes: arithmetic WD adapter, local factors, purity, local constants | retained arithmetic comparison inputs |
| AL.4 Dependencies | ArithmeticDirichletSeries Layer 3 | yes, Completed README line 190 | yes: local factors and convergent Euler products | infinite product at line 207 |
| AL.4 Dependencies | ArithmeticGaloisRepresentations §7.1 | yes, README line 4417 | yes: tensor induction and Asai representations | construction at line 4451 |

- Library declarations opened: 2 new citations, in `TauCeti/NumberTheory/ModularForms/HeckeSlash/Nebentypus/Eigenvector.lean:174` and `TauCeti/NumberTheory/ModularForms/HeckeSlash/BadPrime/Eigenvector.lean:54`. The first requires p prime and coprime to N; the second requires p prime dividing the raised level Np. Library weight k becomes roadmap weight k+2, giving exponent k+1.
- Affected uses: AL.5.2.2 retains AL.5.1.1; AL.5.4.1 and ModularSymbolsPadicLFunctions §1.3 still consume its coefficient and L-series comparisons. Both references resolve, and no promised statement changes.
- Source locators checked: 0 new or changed. The seeded theta–Mellin Check in AL.3.5.1 lies outside this diff and retains the previous review's verification; no locator flagged unverified is introduced or changed.
- All automatic checks passed, including the targeted build, dependency check, section check and supplier-gap check. Independent reruns returned `depcheck: 65 roadmaps, 246 edges, 0 problem(s)` and `sections: 0 finding(s) against 7bd439154ab7 (CYCLE, UNRESOLVED and HELD block)`.
- Direct elaboration of `Suggested.lean` succeeded with 14 `sorry` warnings and no other diagnostics. The file and all 33 declarations are unchanged; no signature or one-tactic probe needed repeating.
- Record and scope: no layer, heading, target or Lean declaration is added, removed or renumbered; `metadata.toml` retains `core = true`. All 35 changed files belong to the pull request's authorized folders or fingerprint record.
- Pull request text: title, citation-repair description and stated order before #3027 remain accurate for this folder; the two repairs introduce no unstated supplier or theorem change.
- Filed text: none found.

Overlap check: read AutomorphicLFunctionsAndLocalFactorsPartII, AutomorphicSpectralTheory and GL2AutomorphicRepresentationsAndTransfer on main, and ModularSymbolsPadicLFunctions §1.3 at this head; no ownership changes. Scalar GL L-functions and stabilization coefficients remain here; doubling, spectral decomposition, GL₂ transfer and stabilized period symbols remain with their respective roadmaps. The open-head object search found the existing AL.5.2.2 and its consumers, not a new owner introduced by this repair.

Source independence: 2 passages examined, 0 external sources (changed passages only: a dependency-clause deletion and two library citations); no source wording or reused material introduced. Largest share remains Cogdell's Fields lectures, 21 of 138 source lines, as recorded previously; contents comparison not repeated because no layer is added, removed or reordered.

Research link: the roadmap states Tate's local and global theory, the Godement–Jacquet standard L-functions (Godement–Jacquet 1972), Rankin–Selberg convolutions and converse theorems (Jacquet–Piatetski-Shapiro–Shalika 1983; Cogdell 2004) and Lafforgue's function-field realization (2002), used by p-adic L-function and Euler-system roadmaps; from the README's purpose and references.

Scope: mainstream mathematics — the change adds no section, target or source, so the check passes without more. Headline sources as the README's references give them (venues not re-verified here): Godement–Jacquet, Springer LNM 260 (1972); Jacquet–Piatetski-Shapiro–Shalika, Amer. J. Math. 105 (1983); Lafforgue, Invent. Math. 147 (2002).

## Not verifiable

- Fingerprint report: unavailable because this head conflicts with the branch it merges into; the record's change kinds were not inferred.
- Rodrigues Jacinto–Williams, Appendix B: not among the supplied texts, as recorded in the previous review; this diff changes no locator or statement attributed to it.

## Source issues

- none

## For the human reviewers

- none
