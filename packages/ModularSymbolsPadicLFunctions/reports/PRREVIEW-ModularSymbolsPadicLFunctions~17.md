# Review of ModularSymbolsPadicLFunctions (pull request #7284 at 26b4db1)
**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since `3d146e2`, so this round reads the pull request's title and description against the head. The bullet on this roadmap agrees with the README (§AL.5.2.2 for the stabilization coefficient in §1.3, §AL.5.4.1 for the interpolation factor in §§2.5 and 4.1); its second sentence does not say which roadmap it is about. Accepted, with two small corrections and one format note, none blocking; nothing is left for a human to decide.

## C01 — The description's sentence on §AL.5.1.1 does not say where that citation is made

The bullet that begins "Point `ModularSymbolsPadicLFunctions` to …" goes on: "Cite the finite Euler correction (§AL.5.1.1) and existing library APIs for stabilization." A reader takes this as a second change to ModularSymbolsPadicLFunctions, whose README cites §AL.5.1.1 nowhere (its only citations of that layer are §AL.5.2.2, in §1.3, and §AL.5.4.1, in §§2.5 and 4.1). The change the sentence describes is the new *Needs:* line of AutomorphicLFunctionsAndLocalFactors §AL.5.2.2, which lists §AL.5.1.1, Mathlib's `LSeries` and the Tau Ceti level-raising and Hecke coefficient declarations. "In `AutomorphicLFunctionsAndLocalFactors` §AL.5.2.2, cite the finite Euler correction (§AL.5.1.1) and the existing library APIs for stabilization" would say so.

## C02 — Untouched text: in §1.4 the sign decomposition is in §0.3, not §0.5

The proof of the norm relations (§1.4, line 1282) passes to signed symbols "using the Hecke equivariance and sign decomposition of §0.5". §0.5 gives the `Γ₁(N)` Hecke operators; the plus/minus decomposition is the target of §0.3. "The Hecke equivariance of §0.5 and the sign decomposition of §0.3" makes the pointer match. This pull request did not write the sentence, so a separate one can carry the change.

## N01 — Untouched text: three code spans in §1.4 close with `)` instead of a backtick

They are the `U_ℓ`-eigenvalue (line 1270), the normalized `T_ℓ` identity (line 1274) and the `η`-component (line 1294). Each leaves an odd number of backticks in its paragraph, so prose and code font are swapped to the paragraph's end. Replace each `)` by a backtick.

## Previous findings

- The previous report had no finding (R01, R02, …); its small correction and format note follow.
- C01 (the §0.5 pointer in §1.4) — not repaired; untouched text, carried as C02 above.
- N01 (three code spans in §1.4) — not repaired; untouched text, carried as N01 above.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result |
|---|---|---|---|
| §1.3 stabilised coefficients, as the description's bullet and §AL.5.2.2 give them | level 11, weight 2, `p = 3`: `a₃ = −1`, `ε(3) = 1`, roots of `X² + X + 3` | `a_α(3) = a₃ − β = −1 − β = α`; `a_α(9) = (a₃² − 3) + β = β − 2`, and `α² = −α − 3 = β − 2` | Pass |

No statement of the folder changed; the rows for its statements stand as in the previous review, of `3d146e2`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.3 | AutomorphicLFunctionsAndLocalFactors §AL.5.2.2 | yes | yes: stabilization coefficient, `U_p` relation, L-series factor relation | heading "AL.5.2.2 The complex stabilization coefficient"; supplier folder unchanged since `3d146e2` |
| 2.5 | AutomorphicLFunctionsAndLocalFactors §AL.5.4.1 | yes | yes: two-factor product and its ramified and unramified specialisations | heading "AL.5.4.1 The ordinary `GL₂` interpolation factor" |
| 4.1 | AutomorphicLFunctionsAndLocalFactors §AL.5.4.1 | yes | yes: as for 2.5 | same heading |

- Source locators read beside changed passages: none; the folder has no changed passage, so the seeded sample falls on no changed text.
- Cross-roadmap citations resolved: 2 (§§AL.5.2.2 and AL.5.4.1, at this head, where the supplier's folder is the pull request's own). Every citation of `AL.5.` in the README: four of §AL.5.2.2 in §1.3, one of §AL.5.4.1 in §2.5, two in §4.1, both in the contracts paragraph and the supplier table; §AL.5.1.1 nowhere.
- Record of the roadmap: 5 layers at the merge base and at the head; no heading, item or Lean declaration removed, added or retitled.
- Dependency check: `depcheck: 156 roadmaps, 899 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against c1c913c51960`. The head merges into `main` without a conflict.
- Automatic checks: all passed. `Suggested.lean` is unchanged and elaborates with two `sorry` warnings (lines 75 and 100) and no error.
- Files changed outside the folder since `3d146e2`: the README of LevelOneAutomorphicFormsForClassicalGroups, one of the pull request's own folders, and its fingerprint-change record; nothing else.
- The pull request's text: the title and the first sentence of the bullet on this roadmap agree with the head (0 headings and 0 Lean declarations removed or added, no supplier added or dropped: the supplier is the same, cited by section instead of by layer); the second sentence is C01.
- Filed text: none found.

Overlap check: read PadicFamilies (on main and at #3027), KatoEulerSystems and ModularForms as in the previous reviews; nothing shared changed. PadicFamilies cites this roadmap for single-form symbols, periods and measures; families belong to PadicFamilies. The other open pull request that changes this roadmap, #6810, merges cleanly with this one.

Source independence: changed passages only; 0 passages compared with 0 sources, since the folder has no changed passage; largest share [PS], as in the full review; contents not compared again (no layer added, removed or reordered).

Research link: the roadmap builds the overconvergent modular symbols and p-adic L-functions of Pollack–Stevens (2011) and the critical-slope theory of Bellaïche (2012), with Mazur–Tate elements (1987) at finite level; the changed citations concern the Euler factors of the interpolation formula. Rests on the README's summary and references.

Scope: mainstream mathematics — the change adds no section, target or source. Headline targets are stated in Pollack–Stevens, Ann. Sci. Éc. Norm. Supér. (2011), and Bellaïche, Invent. Math. 189 (2012); venues as the README's references give them, not verified again this round.

## Filed text

Filed text: none found.

## Not verifiable

- The kinds given in the pull request's fingerprint-change record: the fingerprint report could not be made, so they were not compared with the changes.

## Source issues

- none

## For the human reviewers

- none
