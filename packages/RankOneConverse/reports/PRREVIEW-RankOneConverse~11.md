# Review of RankOneConverse (pull request #7284 at 79dc593)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 4 changed lines since `7bd4391`. The change replaces two whole-layer citations of AutomorphicLFunctionsAndLocalFactors (in the *Needs:* line of §4.1 and in the supplier contract) by section citations; each of the six sections cited exists, on `main` and at this head, and states what is used of it, with hypotheses that cover the GL₂×GL₁ twists of §4.1. No statement, layer or Lean declaration changes, and `Suggested.lean` elaborates. Accepted, with two small corrections and no format note, none blocking; one licence question about untouched text is left for the human reviewers.

## C01 — The supplier contract and the *Needs:* line of §4.1 now name different sections of AutomorphicLFunctionsAndLocalFactors

A reader who goes from §4.1 to the contract to see what is assumed of the supplier does not find the section §4.1 relies on most. The *Needs:* line of §4.1 (line 269) cites §§AL.3.2.3, AL.3.3.2 and AL.3.9.7; the paragraph under "From TauCetiRoadmap.AutomorphicLFunctionsAndLocalFactors" (line 578) cites §§AL.1.3.2, AL.2.4.1, AL.3.2.3, AL.3.3.2 and AL.3.6.2. So §AL.3.9.7, the analytic card that packages the continuation, the functional equation `Λ(s)=W·Λ^dual(1−s)` and the root number `W=ε(1/2,π×τ)` of each twist, is absent from the contract, while §§AL.1.3.2, AL.2.4.1 and AL.3.6.2 are cited by no *Needs:* line of the README. The contract's "analytic continuations" is supplied for standard functions by §AL.2.4.1; for a Rankin–Selberg function §AL.3.6.2 states the functional equation only, the continuation being §AL.3.6.1 and §AL.3.9.7.

Adding §AL.3.9.7 to the contract sentence would make it cover what §4.1 uses; the three sections cited only there could be attached to the sections that use them, or left as they are.

## C02 — Untouched text: README.md, seven supplier requests that the README has on `main` are still written as requests

The *Needs:* lines of §§1.2, 1.3, 2.1–2.4, 3.1, 4.1 and 6.2 and the supplier contracts carry `gap:gl2-rational-kummer`, `gap:ordinary-root-number-parity`, `gap:strict-anticyclotomic-control` (SelmerIwasawaCohomology), `gap:unramified-augmentation-divisor` (PadicMeasuresIwasawaAlgebras), `gap:wan-period-dictionary` (GrossZagierAndArithmeticHeights), `gap:gl2-full-forward` (HeegnerPointEulerSystems) and `gap:gl2-analytic-products` (AutomorphicLFunctionsAndLocalFactors), each with a "must provide" paragraph, so a reader cannot cite a section for them. All seven are on `main`; this pull request adds none (the changed line of §4.1 keeps `gap:gl2-analytic-products` as it stood).

For a separate pull request: state each in its supplier as a new section at the end of the layer the request names, and cite that section. For `gap:gl2-analytic-products` the place is the end of the groups AL.3.6 and AL.3.7 and of Layer AL.5 of AutomorphicLFunctionsAndLocalFactors.

## Previous findings

- The previous report had no finding (no R item).
- C01 of the previous report (supplier requests written as requests): partly repaired on `main` since; nine requests then, seven now. The rest is C02 above.
- C02 of the previous report (§§0.1, 1.1, 1.4 did not name the Tau Ceti declarations): repaired. Lines 49, 80 and 126 now carry `*In Tau Ceti:*` lines naming `Representation.IsIrreducible.comp_subtype_of_isNilpotent_sub_one`, `TauCeti.IsRankOneLocalization` and `LinearMap.ker_eq_ker_of_finrank_map_comap_prod_eq_one` with their companions.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §4.1 twisted sign and level, against AutomorphicLFunctionsAndLocalFactors §AL.3.9.7 (cited by the changed line) | g of level 11, weight 2, ε(g)=+1; δ=5; π on GL₂, τ=χ₅ on GL₁ | pole case needs equal rank: 2≠1, so the card applies. N=\|D_ℚ\|²·11·5²=275=M₀δ². Sign ε(g)χ₅(−11)=χ₅(4)=+1=ε·sgn(5) | agrees with §4.1 "level M₀δ²" and its Check on δ=5 | none |
| §4.1 Euler factor at q\|δ, against §AL.3.2.3 (m=1 clause) | q=5, π₅ unramified, χ₅ ramified at 5 | twist has no unramified vector line for the character: L(s,π₅⊗χ₅)=1; a₅(g′)=χ₅(5)a₅(g)=0 at level 275 | the local factor and the primitive newform's coefficient agree | none |
| Contract "motivic shift L(π,s−1/2)=L(f,s)" with §AL.2.4.1's symmetry s↦1−s | weight 2 | centre 1/2 of Λ(s,π) ↦ s=1=k/2 of L(f,s) | consistent with the central point of §§3.1, 4.3 | none |
| R17.4.18 signs used by §4.2 beside §4.1, against skinner-2020 §3 | St⊗ξ ramified; St inert, two primes | −μ(q)=−(−1)=+1, so ε(f,K)=−1; (−1)(−1)(−1)=−1; hence ε(f⊗χ_D)=+1 | as the source at printed pp.350–351 (lines 876–890) | none |
| `infinite_twist_analyticRank_eq_zero`, `infinite_twist_analyticRank_eq_one` | elaboration at the pins | exit 0; `declaration uses sorry` at lines 69 and 84 only | unchanged by the diff | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 4.1 | AutomorphicLFunctionsAndLocalFactors §AL.3.2.3 | yes, heading "The Rankin–Selberg local L-factor" | yes: for m=1 the factor is the standard L-factor of the character twist; generic irreducible inputs | same on `main` |
| 4.1 | AutomorphicLFunctionsAndLocalFactors §AL.3.3.2 | yes, "The local Rankin–Selberg functional equation" | yes: γ and ε with ε a nonzero monomial at finite places | same on `main` |
| 4.1 | AutomorphicLFunctionsAndLocalFactors §AL.3.9.7 | yes, "The Rankin–Selberg analytic card" | yes: number field, unitary cuspidal π, τ outside the pole case; continuation, functional equation, root number, all finite places kept | covers GL₂×GL₁ over ℚ |
| supplier contract | AutomorphicLFunctionsAndLocalFactors §AL.1.3.2 | yes, "Rank-one local zeta integral and functional equation" | yes: local L, ε, γ of a quasi-character | — |
| supplier contract | AutomorphicLFunctionsAndLocalFactors §AL.2.4.1 | yes, "The global standard L-function" | yes: continuation, Λ(s,π)=ε(s,π)Λ(1−s,π∨), entire for n≥2 | — |
| supplier contract | AutomorphicLFunctionsAndLocalFactors §AL.3.6.2 | yes, "The global Rankin–Selberg functional equation" | yes for the functional equation; the continuation is its §AL.3.6.1 | C01 |
| 4.1 | ModularForms Layer 5 | yes, "Layer 5: cross-level strong multiplicity one", §5.1 | yes: k≥1, levels N, M, a finite exceptional set of primes; conclusion N=M, equal characters, equal forms | untouched part of the changed line; ModularForms is unchanged by this pull request |
| 4.1 | ModularForms Layer 4 | yes, "Layer 4: primitive associates" | yes: the primitive associate, with equality exactly when the good eigensystems agree | untouched part of the changed line |
| 4.1 | ModularForms Layer 9 | yes, "Layer 9: newform invariants and twists", §9.2 "Character twists and inner twists" | yes: twist by a Dirichlet character, level and nebentypus, passage to the primitive associate by Layer 4 | untouched part of the changed line |
| 4.1 | MetaplecticAutomorphicForms §§8.85–8.87 | yes: 8.85 "Genus-two coefficient and local-test export", 8.86 "BFH metaplectic kernel interface", 8.87 "Ramified quadratic-twist kernel inputs" | yes: the kernel inputs for one BFH datum, ramified local integrals included; its consumers list names §4.1 | this pull request changes only the AL citations inside 8.85 and 8.86 |
| 4.1 | GL2AutomorphicRepresentationsAndTransfer R16.1.8 | yes, "Finite Hecke characters with prescribed full local components" | yes: any number field, finite set of finite places, full local characters prescribed | section unchanged by this pull request |
| 4.1 | GL2AutomorphicRepresentationsAndTransfer R16.3.5 | yes, "Conductor, twists and additive-character change" | yes: generic irreducible π of GL₂(F), F/ℚ_p finite; conductor under twisting | section unchanged by this pull request |
| 4.1 | GL2AutomorphicRepresentationsAndTransfer R17.4 | yes, "Layer R17.4: Cyclic, solvable and cubic base change" | yes, as on `main`: a whole layer is cited for primitive twisting | untouched part of the changed line |
| 4.1 | ArithmeticStatisticsPartI §0.6 | yes, "0.6 Squarefree integer denominators", bold label "Squarefree integers in residue classes" | yes: fixed q≥1, gcd(a,q)=1, count with error C_q·√X; §4.1 applies it after fixing valuation 1 at the ramified primes | untouched part of the changed line; folder unchanged by this pull request |

- Change read: 2 lines of README.md replaced (lines 269 and 578); 7 layers at the merge base and 7 at the head; no heading, item or Lean declaration removed, added or restated.
- Supplier sections opened: 6 of AutomorphicLFunctionsAndLocalFactors, each at this head and on `main` (same headings, lines 782, 1208, 1418, 1457, 1742, 1938 of its README). This pull request changes that README elsewhere only (the hypotheses paragraphs of AL.3.9, AL.3.16.1, the AL.4 Dependencies, AL.5.2.1–AL.5.2.2).
- Source locators checked: 2 (skinner-2020 §3, printed pp.350–351, lines 848–895; its title page, Annals of Mathematics 191 (2020), 329–354, line 5).
- Dependency check: `depcheck: 52 roadmaps, 190 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line. Section check: `sections: 0 finding(s) against 7bd439154ab7 (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration of `TauCetiRoadmap/RankOneConverse/Suggested.lean`: exit 0, two `sorry` warnings. Automatic checks: all passed; the bare `import Mathlib` is a note only.
- Changes outside the folder against `main`: only README.md of the 25 other folders the pull request names as its own. `metadata.toml` has `topic = "math.NT"` and `core = true`.
- Pull request text: the title and the first bullet describe this folder's change (whole-layer citations of AL.1–AL.3 replaced by sections); no sentence is contradicted by the head, and the folder loses no section, declaration or supplier.
- The open pull request for RationalTwoTorsionTwoConverse also edits this README; its head already conflicts with `main` in this README and in SelmerIwasawaCohomology, which this pull request does not touch, so the conflict is not of this change's making and needs no order stated here.

Overlap check: read RankZeroOneBSDPartII, CMRankZeroConverse, HeegnerPointEulerSystems and RationalTwoTorsionTwoConverse (open); nothing shared. The change moves no ownership: the local and global L-factors stay with AutomorphicLFunctionsAndLocalFactors and are only cited.

Source independence: changed passages only; 2 passages compared (the two changed sentences) with 1 source (skinner-2020), none shared, both being lists of supplier section ids; largest share skinner-2020; no layer added, removed or reordered, so the arrangement was not compared; bfh-1990 could not be read.

Research link: the headline targets are Theorems A, A′, B, C and E of Skinner (2020), resting on Wan (2020), Bump–Friedberg–Hoffstein (1990) and Burungale–Skinner–Wan (2026); the changed citations supply the functional equation and root number of the quadratic twists in the nonvanishing theorem of §4.1. Rests on skinner-2020 and the README's references.

Scope: mainstream mathematics — the change adds no section, target or source. Headlines are carried by Skinner, Annals of Mathematics 191 (2020), 329–354 (verified from the article's title page) and Bump–Friedberg–Hoffstein, Inventiones Mathematicae 102 (1990), 543–618 (venue from its DOI as the README gives it; text not read).

## Not verifiable

- bfh-1990: settled as uncertified; its text was not read. The statement of §4.1 that rests on it is not changed.
- The seeded sample targets other than §4.1 lie outside the changed and affected passages and were not reopened against their sources.

## Source issues

- none

## For the human reviewers

- **Licence.** bsw-2026 (arXiv preprint, 2026) is unpublished; §1.2 of `TauCetiRoadmap/RankOneConverse/README.md` rests the eigenlogarithm nonvanishing on its Theorems 1.1 and 2.3. The change does not touch that section.
