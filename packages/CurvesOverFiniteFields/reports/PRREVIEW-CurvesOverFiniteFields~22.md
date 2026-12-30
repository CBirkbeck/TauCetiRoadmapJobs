# Review of CurvesOverFiniteFields (pull request #4629 at 84b73bd)

**Verdict:** accepted

**Summary.** Accepted: the README and Lean file are unchanged since the previous accepted review, and the six citation updates against main still resolve correctly. The 89 intervening lines are generated progress and status updates inherited from main. There are no findings, small corrections or format notes; fingerprint classifications remain unverified, and no new question requires a human decision beyond final approval.

## Previous findings

The review of `5ec944d` had no findings, small corrections or format notes.

## Verified sound

No statement in the reviewed README or Lean file changed since `5ec944d`. This fresh calculation tests the recurrence cited by §2.4.

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| §2.4, citing EllipticCurves §3.5: `N₂ = q² + 1 − (a² − 2q)` | `y² = x³ + x` over `𝔽₅`; extension `𝔽₅[u]/(u² − 2)` | `Δ=1`, `N₁=4`, `a=2`; recurrence: `26 − (4 − 10)=32`; direct projective count: `32` | Equal; the wrong initial trace `t₀=0` gives `22` | none |

The rows for untouched statements stand as in the previous review, of `5ec944d`.

The six citations changed against the merge base were reopened in `TauCetiRoadmap/EllipticCurves/README.md`:

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Conventions; §4.1; §4.1 Lean docstring | EllipticCurves §3.3 | yes, lines 889–945 | yes: geometric supersingularity iff the characteristic divides the trace | three citations |
| §2.4 | EllipticCurves §3.5 | yes, lines 974–1008 | yes: `t₀=2`, `t₁=a`, `tₙ₊₂=a tₙ₊₁−q tₙ` | one citation |
| §4.2 | EllipticCurves §3.5 | yes, lines 974–1008 | yes: zeta function, point-count comparison and rational form | one citation |
| LMFDB table, `ec` `a_p` | EllipticCurves §3.2 | yes, lines 845–858 | yes: `a=q+1−pointCount` | one citation |

- Change verified: five README citations and one Lean docstring citation against `47be388`; no heading, declaration or supplier added or removed. Generated `PROGRESS.md` and `STATUS.md` equal the merge-base versions. `core = true` is present.
- PR text verified: “In the other changed READMEs only citations change, or names and numbers that belong to one” matches this folder. The stated totals of 91 READMEs and 15 Lean files match; all changed folders are declared, and the only other file is the declared fingerprint record.
- Automatic checks all passed at this head, including the targeted build and supplier-gap check; none was set aside. Independent dependency check: `depcheck: 161 roadmaps, 1107 edges, 0 problem(s)`.
- Independent section check: `sections: 0 finding(s) against 47be388ce256 (CYCLE, UNRESOLVED and HELD block)`.
- Direct elaboration passed with exactly 22 `declaration uses sorry` warnings. A scratch copy checked all 36 actual declarations with `#check @name`; their elaborated types match the supplied signatures, and the §4.1 comparison retains finite-field, ellipticity and cardinality hypotheses. No target changed, so the earlier padding review stands.
- Two pinned declarations reopened: `WeierstrassCurve.frobeniusTrace`, `TauCeti/AlgebraicGeometry/EllipticCurve/PointCount.lean:101`; `WeierstrassCurve.isSupersingular_iff_dvd_frobeniusTrace`, `TauCeti/AlgebraicGeometry/EllipticCurve/Isogeny/Frobenius/Supersingular.lean:150`, with its finite-field and ellipticity binders at lines 92–93.
- Open overlap: #6810's CurvesOverFiniteFields README equals the merge-base README. No dropped or revision-only cited id is reported; the shared addition ids in AdicSpacesPartII and ReductiveGroups are not cited here.
- Filed text: none found.

Overlap check: read the scopes of AbelianVarietiesOverFiniteFields, HyperellipticCurves and HypergeometricMotives on main; the citation-only change introduces no shared ownership. CurvesOverFiniteFields owns polynomial invariants, AbelianVarietiesOverFiniteFields their abelian-variety interpretation, HyperellipticCurves equation models and reduction, and HypergeometricMotives hypergeometric families. The competing CurvesOverFiniteFields text at #6810 was also read.

Source independence: changed passages only; 0 changed passages in the reviewed README and Lean file since `5ec944d`, so 0 passages compared with 0 sources. No layer was added, removed or reordered; arrangement was not compared again. The six citation replacements against the merge base introduce no source wording or reused material.

Research link: the headline targets are Serre's bound (Serre 1983) and Ihara's bound (Ihara 1981) for curves over finite fields, in the Weil-polynomial vocabulary of the Honda–Tate classification (Tate 1966; Honda 1968; Waterhouse 1969) that the LMFDB's `av.fq` invariants use; this rests on the README's statement of purpose and references.

Scope: mainstream mathematics — arithmetic geometry; the pull request adds no target. Headlines: Serre, C. R. Acad. Sci. Paris 296 (1983), in Serre's Collège de France publication list; Ihara, J. Fac. Sci. Univ. Tokyo 28 (1981), from citing articles; Waterhouse, Ann. Sci. ÉNS (4) 2 (1969), on Numdam; Stichtenoth, Springer 2009, unopened.

## Filed text

Filed text: none found.

## Not verifiable

- The fingerprint report could not be made; classification kinds and the description's fingerprint counts were not checked.
- The seeded source sample and uncertified locators lie in unchanged text and were not reopened in this incremental review.
- Description entries concerning other folders were checked only where they bear on this folder.

## Source issues

- none

## For the human reviewers

- none
