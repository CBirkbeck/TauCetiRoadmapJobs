# Review of ModularDataClassificationCertificates (pull request #6418 at 840b998)

**Verdict:** accepted

**Summary.** An incremental re-review of the 3 lines changed since `0ea6730`: one sentence added to "Ownership, references and credits" naming BasedRingsAndFusionGradings §4.2 as the supplier of algebraic integrality of formal codegrees for §3.3.5. The sentence is true: the cited section exists in this pull request, states that integrality for an abstract based ring, and hands the numerical eigencharacter/codegree comparison back to §3.3.5, as the sentence says. Both remarks of the previous review are repaired, there are no findings, no small corrections and no format notes; one point remains for the human reviewers.

## Previous findings

- C01 — repaired: the description now says it "adds the new BasedRingsAndFusionGradings §4.2 supplier to ModularDataClassificationCertificates §3.3.5 for algebraic integrality of formal codegrees" and that "that adapter and its new supplier must merge together".
- N01 — repaired: the closing ownership paragraph now reads "BasedRingsAndFusionGradings §4.2 supplies algebraic integrality of abstract based-ring formal codegrees for the numerical eigencharacter/codegree comparison retained in §3.3.5."

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §3.3.5, cited by the added sentence: `f_m = Σ_i χ_m(i)χ_m(i*) = δ/d_m²` is the formal codegree of BasedRingsAndFusionGradings §4.2 and is an algebraic integer | Ising data, r=3: d=(1,√2,1), S=[[1,√2,1],[√2,0,−√2],[1,−√2,1]], self-dual | δ=4; χ_0=(1,√2,1), f_0=1+2+1=4; χ_σ=(1,0,−1), f_σ=2; χ_ψ=(1,−√2,1), f_ψ=4; δ/d_m²=(4,2,4) | agree; all integers | none |
| §3.3.5: `x_m=d_m²/δ` is a P-unit with Σ_m x_m=1, resting on that integrality | Ising | x=(1/4,1/2,1/4), sum 1; x_m·f_m=1, so x_m is a unit exactly away from the primes over 2 = support of δ | holds; no proper subsum vanishes (all terms positive) | none |

The rows of the previous review for untouched statements stand as in that review, of `0ea6730`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Ownership, references and credits (the added sentence) | BasedRingsAndFusionGradings §4.2 (added by this pull request) | yes, "4.2 Formal codegrees and categorical characters" | yes: defines `z_E=Σ_i Tr_E(b_i)b_(i*)` and its scalar f_E, and lists positivity and algebraic integrality among what is proved | that roadmap's scope paragraph leaves the numerical eigencharacter/codegree and ideal-support adapters to §3.3 here and keeps abstract integrality in its §4.2: the same split as the added sentence and as the *Needs:* line of §3.3.5 |

- Source locators checked against a text this round: 0; the added sentence carries none, and the targets of the seeded sample (1.1–1.3, 2.1–2.2, 3.1–3.3) lie in no changed line.
- Library declarations opened at the pins: none; the change names no library declaration.
- Cross-roadmap citations resolved: 1 (the row above); the README of BasedRingsAndFusionGradings is unchanged since the head the previous review read.
- Record: against the merge base no heading, layer, item, Check or Lean declaration is removed, renumbered or retitled; `Suggested.lean` is unchanged (12 changed README lines in all, 9 insertions and 3 deletions).
- Dependency check: `depcheck: 36 roadmaps, 137 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed at this head; the one note of form (a bare `import Mathlib`) is not a remark.
- Elaboration of `Suggested.lean`: nine `sorry` warnings (lines 69, 96, 112, 123, 145, 155, 169, 178, 190), nothing else.
- No file is changed outside the pull request's own eight roadmap folders; the other open pull request that changes this folder (#5417) merges cleanly with this head. The title and description were read against this head: no sentence about this folder is contradicted.

Overlap check: read QuantumGroupModularData (main), HopfBraidingAndDoubles (open), BraidedFusionAndModularData (main and as revised by this pull request), and BasedRingsAndFusionGradings (this pull request); the third list is empty. Formal codegrees and their abstract integrality: BasedRingsAndFusionGradings §4.2. The numerical eigencharacter/codegree comparison and ideal-support transport: §3.3.5 here. Trace S-matrix, Verlinde formula and SL₂(ℤ) presentation: BraidedFusionAndModularData, cited here. Nothing is owned twice.

Source independence: changed passages only: 1 passage compared (the added ownership sentence) with 0 sources, since it states no source's result and adds no locator; largest share Ng–Rowell–Wen v2 (not recounted, its text not read); no layer added, removed or reordered, so the arrangement was not compared.

Research link: Layer 3 states the rank ≤ 12 lists of Ng–Rowell–Wen (2023); 2.2 the integral reductions of Alekseyev–Bruns–Palcoux–Petrov (2023); 3.3.5 reduces a fusion bound to Evertse's S-unit theorem (1984), after the rank-finiteness of Bruillard–Ng–Rowell–Wang (arXiv:1310.7050). Rests on the README.

## Not verifiable

- Ostrik's Lemmas 2.3 and 2.6, the source BasedRingsAndFusionGradings §4.2 gives for integrality of formal codegrees: not read here; that folder has its own review. The integrality used in §3.3.5 was recomputed on an instance, as in the table.
- The targets of the seeded sample lie in text unchanged from `main`; not reread.
- The description's sentences on the other seven folders and on its validation runs: each folder has its own review; the runs were not reproduced beyond the elaboration and dependency check reported above.

## Source issues

- none

## For the human reviewers

- `TauCetiRoadmap/ModularDataClassificationCertificates/README.md` §3.3.5 (on `main`) now names as a supplier BasedRingsAndFusionGradings, which is not on `main` but is added by this same pull request; the two can only merge together.
- Not tested: Ng–Rowell–Wen v2 (arXiv:2308.09670), the source with the largest share of the locators, was not read; no locator into it changed.
