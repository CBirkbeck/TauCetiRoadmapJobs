# Review of HilbertModularVarietiesAndShimuraCurves (pull request #5144 at 4f8d072)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since `15d8cfd`, so this round reads the pull request's title and description against this head and checks the one point left open last time. No finding: the folder stands as accepted, and the consumer's sentence that called §H2.10 restricted to unramified primes is gone (HodgeTateAndCanonicalSubgroups §5.15 is now stated at every p∤N and uses §H2.10 (ii) and (iii) as they are stated). There is one small correction, to the description: its sentence on conflicts with other open pull requests names one README, and at this head seven of the eight also conflict in a second. No format note; nothing is left for a human to decide.

## C01 — The description says the eight broad pull requests conflict with this one "in one README only"; seven of them now conflict in QuaternionArithmetic as well

A maintainer who merges one of those pull requests second is told to expect conflicts in one file and in two places, and meets a third and fourth place in another file. The description says: "Eight of those pull requests, #4172, #4186, #4189, #4349, #4355, #4396, #4628 and #4629, conflict with this one in one README only, AutomorphicGaloisRepresentationsPartII, and there in two places". A three-way merge of this head with each of their present heads gives a conflict in `TauCetiRoadmap/AutomorphicGaloisRepresentationsPartII/README.md` for all eight, and for the seven other than #4172 a conflict in `TauCetiRoadmap/QuaternionArithmetic/README.md` too, in two places: the needs line of 3.4, which this pull request extends by 0.8 and those rewrite to cite `AdelicAlgebraicGroups §5.3`, and the Dependencies item on Layers 3–5, where this pull request appends "3.4 also needs §0.8." to the line before the one they rewrite. The sentence predates the change to the needs line of 3.4, which the description's first paragraph does report.

Text that would be right: "Eight of those pull requests … conflict with this one in AutomorphicGaloisRepresentationsPartII, in two places: … . Seven of them, all but #4172, also conflict in QuaternionArithmetic, in the needs line of 3.4 and in the Dependencies line that follows the sentence added for it, both of which they rewrite to cite AdelicAlgebraicGroups by section; whichever merges second keeps their citation form and the added 0.8." The rest of the description agrees with this head: twelve new sections in six READMEs and no Lean change; §H2.10 at every p∤N with the component count from Deligne–Pappas §2.4; §5.15 at the same primes, by the Frobenius-element argument on the ordinary locus; #3925 merges cleanly.

## Deferred findings

- D01 — resolved: HodgeTateAndCanonicalSubgroups §5.15 no longer says §H2.10 is restricted; it states "These statements include `p=2` and the primes dividing disc(F)" and cites §H2.10 (ii), (iii).

## Previous findings

- The previous report (of `15d8cfd`) had no finding. Its one small correction, C01, lay in the consumer's folder and was deferred as D01; it is resolved as above.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §H2.10 (iii) as §5.15 now uses it: `j₀` over a finite field with Q≡1 mod N | N=5: Q=16 (p=2), Q=11 (p=11) | 16−1=15, 11−1=10, both divisible by 5: `μ_5` has 5 points; `j₀` defined | supports the consumer's route | none |
| §H2.10 (i), transitivity of `Γ_{j₀}` on components | `F=ℚ`, N=5 | matrices `[[1,b],[0,u]]`: det=u takes the 4 units of ℤ/5; φ(5)=4 components; one orbit | holds | none |
| §H2.10 (ii) as cited for connectedness of `X^ord⊗𝔽̄_p` | `F=ℚ`, N=5, p=2 | ordinary locus of `Y_μ(5)⊗𝔽̄_2`: irreducible curve minus finitely many points, connected | holds | none |

The rows of the previous review for the statements of §§H1.11, H2.10 and R18.2.19 stand as in the previous review, of `15d8cfd`: the diff changes no statement.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| (no section of this folder changed) | — | — | — | the seven citations of §§H1.11 and H2.10 stand as resolved at `15d8cfd` |

- Change since `15d8cfd` in this folder: 0 lines (the folder's diff against that head is empty); outside it, four READMEs of the pull request's own folders.
- Consumer citations of this folder reread at this head: HodgeTateAndCanonicalSubgroups §5.14 (needs §§H2.2, H2.2b, H2.5, H2.6), §5.15 (needs §§H2.2, H2.5, H2.6, H2.10) and its supplier entry; each names a section that exists here and states what is used (irreducibility of `X^ord`, the evaluation isomorphism on `M_N(c)`, the formula of κ).
- Description checked against the head: section count (1+3+2+3+2+1=12), six READMEs and no other file in the diff against the base, the three source lines of §§H1.11, H2.10, R18.2.19 against the description's list of sources, the ranges paragraph against §H2.10 and §5.15, the merge claims against three-way merges with the nine named heads (#3925 clean; eight conflict as in C01).
- Dependency check: `depcheck: 34 roadmaps, 186 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean` (unchanged, declares nothing): exit 0, no output. The automatic checks all passed.
- Source locators: none reread this round (no changed passage); the seeded sample falls in no changed passage.

Overlap check: read CompletedCohomologyAndLocalGlobalCompatibility, SerreWeightAndLevelOptimisation, AutomorphicGaloisRepresentations; nothing shared with §§H1.11, H2.10, R18.2.19 (as at `15d8cfd`; no change bears on it). The open pull request on general perfect-residue fields still merges cleanly with this head.

Source independence: changed passages only; none in this folder, so 0 passages compared this round; the comparison of `15d8cfd` stands (5 passages of §H2.10 against DP94, none shared; largest share in the new sections DR80, 8 of 20 locators); arrangement not compared, since no layer is added, removed or reordered.

Research link: §H2.10 is the Deligne–Ribet (1980) irreducibility theorem behind their q-expansion principle, on the Deligne–Pappas (1994) model at every prime; §R18.2.19 is Carayol's (1986) congruence relation for Shimura curves, the input to his Galois representations of Hilbert modular forms. This rests on the README's sources [DR80], [DP94], [Car86], [Car86a].

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
