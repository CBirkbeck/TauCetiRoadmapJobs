# Review of CurvesOverFiniteFields (pull request #4629 at 5ec944d)

**Verdict:** accepted

**Summary.** Accepted: the folder is unchanged since the accepted review of `ff00df2`, and the current title and description accurately cover its six citation changes against `main`. There are no findings, small corrections or format notes. Fingerprint classifications remain unverified because the head conflicts with its merge target; no new question requires a human decision beyond final approval.

## Previous findings

The review of `ff00df2` had no findings, small corrections or format notes.

## Verified sound

The incremental diff changes no statement. This fresh computation tests the trace recurrence cited by the pull request's change in §2.4.

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| §2.4, citing EllipticCurves §3.5: `N₂ = q² + 1 − (a² − 2q)` | `y² = x³ + x + 1` over `𝔽₇`; extension `𝔽₇[u]/(u² − 3)` | `Δ=1`, `N₁=5`, `a=3`; recurrence: `50 − (9 − 14) = 55`; direct projective count: `55` | Equal; four affine points over `𝔽₇`, fifty-four over `𝔽₄₉` | none |

The rows for untouched statements stand as in the previous review, of `ff00df2`.

The six citations changed against the merge base were reopened in `TauCetiRoadmap/EllipticCurves/README.md`:

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Conventions; §4.1; §4.1 Lean docstring | EllipticCurves §3.3 | yes, lines 889–945 | yes: geometric supersingularity iff the characteristic divides the trace | three citations |
| §2.4 | EllipticCurves §3.5 | yes, lines 974–1008 | yes: `t₀ = 2`, `t₁ = a`, `tₙ₊₂ = a tₙ₊₁ − q tₙ` | one citation |
| §4.2 | EllipticCurves §3.5 | yes, lines 974–1008 | yes: the zeta function, point-count comparison and rational form | one citation |
| LMFDB table, `ec` `a_p` | EllipticCurves §3.2 | yes, lines 845–855 | yes: `a = q + 1 − pointCount` | one citation |

- Change verified: 0 folder lines since `ff00df2`; against the merge base, five README citations and one Lean docstring citation, with no changed heading, declaration or supplier. The pins and EllipticCurves are also unchanged since `ff00df2`; `core = true` remains present.
- PR text verified: “In the other changed READMEs only citations change, or names and numbers that belong to one” matches this folder. “EllipticCurves: 3 → 6” matches §§3.1–3.6. Remaining Layer 3 citations consume several sections. The stated totals of 91 READMEs and 15 Lean files match the diff; outside the roadmap tree only the declared fingerprint record changes.
- Automatic checks at this head all passed, including the targeted build and supplier-gap check; none was set aside. Independently rerun dependency check: `depcheck: 178 roadmaps, 1059 edges, 0 problem(s)`.
- Independently rerun section check: `sections: 0 finding(s) against b25317fa05fd (CYCLE, UNRESOLVED and HELD block)`.
- Direct elaboration of `Suggested.lean` passed with exactly 22 `declaration uses sorry` warnings. No statement or pin changed, so the earlier signature and one-tactic checks stand; no new library declarations or source locators required inspection.
- Open overlap: #6810's CurvesOverFiniteFields README equals the merge-base README; it introduces no competing version of these citations. No dropped or revision-only cited id is reported. Shared addition ids in AdicSpacesPartII, ReductiveGroups and SchemeAndStackFoundations are not cited by this folder.
- Filed text: none found.

Overlap check: read the scopes of AbelianVarietiesOverFiniteFields, HyperellipticCurves and HypergeometricMotives on main; the citation-only change introduces no shared ownership. CurvesOverFiniteFields owns polynomial invariants, AbelianVarietiesOverFiniteFields their abelian-variety interpretation, HyperellipticCurves equation models and reduction, and HypergeometricMotives hypergeometric families.

Source independence: changed passages only; 0 changed passages since `ff00df2`, so 0 passages compared with 0 sources. No layer was added, removed or reordered; arrangement was not compared again. The six citation replacements against the merge base introduce no source wording or reused material.

Research link: the headline targets are Serre's bound (Serre 1983) and Ihara's bound (Ihara 1981) for curves over finite fields, in the Weil-polynomial vocabulary of the Honda–Tate classification (Tate 1966; Honda 1968; Waterhouse 1969) that the LMFDB's `av.fq` invariants use; this rests on the README's statement of purpose and references.

Scope: mainstream mathematics — arithmetic geometry; the pull request adds no target. Headlines: Serre, C. R. Acad. Sci. Paris 296 (1983), in Serre's Collège de France publication list; Ihara, J. Fac. Sci. Univ. Tokyo 28 (1981), from citing articles; Waterhouse, Ann. Sci. ÉNS (4) 2 (1969), on Numdam; Stichtenoth, Springer 2009, unopened.

## Filed text

Filed text: none found.

## Not verifiable

- Fingerprint classifications: the head conflicts with its merge target, so no merged fingerprint report is available; classification kinds and the description's fingerprint counts were not checked.
- The seeded source sample and uncertified locators lie in unchanged text and were not reopened in this incremental review.
- Description entries concerning other folders were checked only where they bear on this folder.

## Source issues

- none

## For the human reviewers

- none
