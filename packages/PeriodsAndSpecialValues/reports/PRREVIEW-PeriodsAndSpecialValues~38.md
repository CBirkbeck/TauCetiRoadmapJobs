# Review of PeriodsAndSpecialValues (pull request #7284 at 26b4db1)
**Verdict:** accepted

**Summary.** Accepted: no mathematical or dependency finding remains. The folder is unchanged since `7ae4c71`, and the revised title and description accurately describe its citation changes and added Hecke L-function supplier. There are no small corrections or format notes, and no question for human reviewers beyond final approval.

## Previous findings

The previous report had no findings, small corrections or format notes outstanding. Its repairs remain unchanged.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| PS.1.1 reciprocal Euler factors, cited by the description | q=3, s=2; Q=1, X−1, (X−1)(X−2) | P(1/9)⁻¹ = 1, 9/8, 81/56; 9^d/Q(9) = 1, 9/8, 81/56 | agree, including rank zero | none |
| PS.1.7 compatibility with AL.1.3.2 after its standard-vector correction | unramified trivial character; q=9, ν=1; s=1 and 0 | ε(1)=1/3, ε(0)=3; product=1=χ(−1). Multiplying d×x by 2 doubles both integrals and leaves their ratio unchanged. | consumed epsilon identities unchanged | none |

Untouched statements' rows stand as in the previous review, of `7ae4c71`.

Supplier passages reopened for the description and the external normalization change:

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| PS.1.1 | AnalyticNumberTheoryPartI §2.3a | yes, on main | yes: absolute convergence on Re(s)>1 and completed Hecke continuation | README lines 248 and 2542–2544; supplier line 1271 |
| PS.1.1 | AutomorphicLFunctionsAndLocalFactors §AL.4.2.1 | yes | yes: unramified determinant comparison with compatibility hypotheses | supplier line 2382 |
| PS.1.7 | AutomorphicLFunctionsAndLocalFactors §§AL.1.3.1, AL.1.3.2 and AL.1.6.1 | yes | yes: local constants, functional equation and global product | supplier lines 746, 782 and 953; standard-vector correction changes no consumed conclusion |

- Record: 0 changed folder lines since `7ae4c71`; against the merge base, 32 insertions and 28 deletions, all in README citation passages. Ten layer ids and titles retained; no Lean declarations changed; `core = true` retained.
- PR text: the title and prose describe a citation revision and name AnalyticNumberTheoryPartI §2.3a; no removed target, declaration or supplier is concealed. All files in the base diff belong to the expressly included folders or fingerprint record.
- Dependency check: `depcheck: 169 roadmaps, 987 edges, 0 problem(s)`.
- Section check: `sections: 0 finding(s) against c1c913c51960 (CYCLE, UNRESOLVED and HELD block)`.
- Automatic checks: all passed at this head, including the targeted build and supplier-gap check. Independent Lean elaboration exited 0 with only 13 `sorry` warnings.
- Source locators checked anew: 0; library declarations opened anew: 0; no changed Lean signatures required a binder or one-tactic probe.
- Filed text: none found.

Overlap check: read the scopes of KatoEulerSystems (Euler-system classes), BorelRegulators (regulator and covolume), NoncommutativeAndEquivariantIwasawa (determinant and Iwasawa algebra), and SelmerIwasawaCohomology (Selmer conditions); existing ownership is unchanged and this diff adds no object. The description specifies rebasing and preserving both edits for #4629. The copy of this folder at #6810 equals current main.

Source independence: changed passages only: 0 folder passages changed, 0 source comparisons required; no new source wording or reused material. The previous largest-share estimate, Deligne at about 26 locators, is carried forward; arrangement not compared again because no layer changed.

Research link: Deligne's conjecture on critical values (Deligne 1979), the Bloch–Kato and Burns–Flach Tamagawa number conjectures (1990, 2001) and the Beilinson–Bloch–Kato prediction for Rankin–Selberg motives (Liu–Tian–Xiao–Zhang–Zhu 2022), stated as predicates with proved cases; from the README's summary and references.

Scope: mainstream mathematics — the change adds no section, target or source, so it passes without more. Headline sources as the README's references give them, venues not re-verified here: Deligne, Proc. Sympos. Pure Math. 33 (1979); Burns–Flach, Documenta Math. 6 (2001); Liu–Tian–Xiao–Zhang–Zhu, Invent. Math. 228 (2022).

## Filed text

Filed text: none found.

## Not verifiable

- Fingerprint-change classifications: the worker could not produce a fingerprint report at this head; the record's kinds were not inferred.
- The seeded targets “Fixed-fibre projective map” and “Residue coordinates and the small prime” remain outside this incremental check: neither passage nor its source locator changed.

## Source issues

- none

## For the human reviewers

- none

