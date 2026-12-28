# Review of ModularDataClassificationCertificates (pull request #6418 at 158e1d9)

**Verdict:** accepted

**Summary.** Accepted: no blocking finding remains. The 54 changed lines since `831061e` are inherited progress/status updates and the core flag; the README and Lean statements are unchanged. There is one small correction concerning integration with #6929 and no format notes. Two human-review notes carry forward.

## C01 — State the integration order with the conflicting revision #6929

The description leaves readers without an order for integrating two edits to §3.3.5. In `TauCetiRoadmap/ModularDataClassificationCertificates/README.md`, lines 1155–1170 of this head delegate abstract formal-codegree integrality to BasedRingsAndFusionGradings §4.2. At #6929, the same file's lines 1175 and 1186–1187 retain formal-codegree integrality among this section's owned adapters and rewrite its prerequisites. The description's “Integration order” paragraph names neither this overlap nor #6929.

Add that #6929 rebases on #6418 and preserves the §4.2 supplier citation and the numerical comparison owned here. This is an integration correction, not a defect in the stated theorem.

## Previous findings

- none: the review of `831061e` contained no findings, small corrections or format notes.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §3.3.5 numerical formal codegree equals δ/d_m², the input named in the description | Rank two: S=[[1,1],[1,−1]], d=(1,1), dual=id; fusion ring ℤ[C₂] | δ=2; χ₀=(1,1), χ₁=(1,−1); both sums Σχ(i)χ(i*)=2; both δ/d_m²=2 | Both codegrees are integers; z₊=1+g, z₋=1−g act by 2 on their respective characters | none |
| §3.3.5 normalized tuple satisfies the affine nondegenerate unit equation | Same datum, K=ℚ, P={(2)} | x=(1/2,1/2); Σx=1; x_m f_m=1; nonempty subsums 1/2,1/2,1; v_p(x_m)=0 for p≠2 | P-units; no nonempty subsum vanishes | none |

The rows for untouched statements stand as in the previous review, of `831061e`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §3.3.5 | BasedRingsAndFusionGradings §4.2 | yes, README lines 180–186 in this pull request | yes: scalar formal codegrees and algebraic integrality | Numerical eigencharacter comparison remains here; supplier ownership agrees at line 190 |
| §3.3.5 | SubspaceTheorem §8.2 | yes, README lines 1913–1918 on main | yes: finite nondegenerate affine S-unit solutions | Coefficients all 1 and positive coordinates give the stated application |

- Source locators newly checked: 0; no README/Lean passage or locator changed since `831061e`, including the seeded sample §§1.1–1.3, 2.1–2.2 and 3.1–3.3.
- Pinned declarations opened: 3 — `Set.unit` and `Set.unitEquivUnitsInteger`, Mathlib/RingTheory/DedekindDomain/SInteger.lean:195,211; `TauCeti.IsNondegenerateSolution`, TauCeti/NumberTheory/UnitEquation/Nondegenerate.lean:72.
- Supplier citations re-resolved: 2, as above; no new supplier target or numerical hypothesis.
- Fingerprints: 1 editorial entry, §3.3.5, compared with the integration base and head; delegating the existing integrality obligation leaves the result and numerical comparison unchanged.
- Automatic checks: every worker check passed, including the targeted build and supplier-gap check. Independently rerun: `depcheck: 166 roadmaps, 1124 edges, 0 problem(s)`; `sections: 0 finding(s) against ece7efb6978e (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration: original Suggested.lean and a copy with all 22 `#check @name` commands passed, each with nine `sorry` warnings only. The signatures match the README; `chargeMatrix` needs no `NeZero r`, since it uses no distinguished zero index.
- Change boundaries: the PR's own folder diff remains 9 insertions and 3 deletions in README, with no removed/reassigned layer or Lean declaration; outside diff empty after excluding its ten folders and record. Title/description checked; C01 is the only correction. The inherited `core = true` is appropriate.
- Filed text: none found.

Overlap check: read HopfBraidingAndDoubles (#5469), TypeAFusionReconstruction (#6695), ModularCategoryCongruenceAndGalois (#7706), BraidedFusionAndModularData (main, #6418, #6759 and #6810), QuantumGroupModularData (main), and BasedRingsAndFusionGradings (#6418); the third closest-roadmap list is empty. Generic categorical trace/Verlinde identities belong to BraidedFusionAndModularData; categorical congruence/Galois proofs to ModularCategoryCongruenceAndGalois; quantum specialization to QuantumGroupModularData; type-A categorical reconstruction to TypeAFusionReconstruction; finite-double comparison to HopfBraidingAndDoubles. Abstract formal-codegree integrality belongs to BasedRingsAndFusionGradings §4.2, numerical comparison to §3.3.5 here. The overlapping #6929 revision needs C01; #6810 introduces no conflicting ownership here.

Source independence: changed passages only: 0 README/Lean source passages compared with 0 sources, since neither reviewed file changed; largest share Ng–Rowell–Wen v2 (not recounted, its text not read). No layer was added, removed or reordered, so the arrangement was not compared again.

Research link: Layer 3 states the rank ≤ 12 lists of Ng–Rowell–Wen (2023); 2.2 the integral reductions of Alekseyev–Bruns–Palcoux–Petrov (2023); 3.3.5 reduces a fusion bound to Evertse's S-unit theorem (1984), after the rank-finiteness of Bruillard–Ng–Rowell–Wang (arXiv:1310.7050). Rests on the README.

Scope: mainstream mathematics — the change adds no target (one supplier citation). Alekseyev–Bruns–Palcoux–Petrov, J. Math. Phys. 67 (2026); Bruillard–Ng–Rowell–Wang, J. Amer. Math. Soc. 29 (2016); Ng–Wang–Wilson, Proc. Amer. Math. Soc. 151 (2023): arXiv and Crossref records. Ng–Rowell–Wen arXiv:2308.09670 is an unpublished preprint, counted with these.

## Not verifiable

- Ostrik's Lemmas 2.3 and 2.6 were not reread; BasedRingsAndFusionGradings has its own review. This round resolved its supplied statement and computed the numerical comparison.
- The description's claims about the other nine folders and their validation runs were not independently reviewed; each folder has its own review.

## Source issues

- none

## For the human reviewers

- `TauCetiRoadmap/ModularDataClassificationCertificates/README.md` §3.3.5 (on `main`) now names as a supplier BasedRingsAndFusionGradings, which is not on `main` but is added by this same pull request; the two can only merge together.
- Not tested: Ng–Rowell–Wen v2 (arXiv:2308.09670), the source with the largest share of the locators, was not read; no locator into it changed. Its arXiv record gives no journal reference.

