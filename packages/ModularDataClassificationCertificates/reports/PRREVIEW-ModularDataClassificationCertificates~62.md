# Review of ModularDataClassificationCertificates (pull request #6418 at c41f2cf)
**Verdict:** accepted

**Summary.** Accepted: no findings, small corrections or format notes remain. The folder is unchanged since `158e1d9`; the description now resolves the previous integration-order correction, and the checks pass at this head. Two human-review notes carry forward.

## Previous findings

- No R findings were raised in the previous report.
- C01 — repaired: the description's “Integration order” explicitly places #6929 after this pull request and preserves BasedRingsAndFusionGradings §4.2 as supplier, with the numerical comparison retained in §3.3.5.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §3.3.5 numerical formal codegree equals δ/d_m², cited by the revised description | Rank four: S_ij=(−1)^(i·j), i,j∈𝔽₂²; dual=id; d=(1,1,1,1) | S²=SS†=4I; Σ_i χ_m(i)χ_m(i*)=4=δ/d_m² for each m | Four integral codegrees; Verlinde gives N_ij^k=1 exactly when k=i+j | none |
| §3.3.5 normalized unit equation and numerical bound | Same datum; K=ℚ, P={(2)} | x=(¼,¼,¼,¼); Σx=1; nonempty subsums=¼,½,¾,1; Σ1/√x=8; max N=1 | P-units, no vanishing subsum; 16 coefficients equal 1 and 48 equal 0; 1≤8 | none |

The rows for untouched statements stand as in the previous review, of `158e1d9`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §3.3.5 | BasedRingsAndFusionGradings §4.2 | yes, README lines 180–186 at this head | yes: scalar formal codegrees and algebraic integrality | Numerical comparison remains here; the description preserves this division when #6929 rebases |
| §3.3.5 | SubspaceTheorem §8.2 | yes, README lines 1913–1918 on main | yes: finite nondegenerate affine S-unit solutions | Coefficients 1 and positive coordinates supply the stated application |

- Source locators newly checked: 0; no source, target or passage changed in the seeded sample §§1.1–1.3, 2.1–2.2 and 3.1–3.3.
- Pinned declarations opened: 3 — `Set.unit`, `Set.unitEquivUnitsInteger`, Mathlib/RingTheory/DedekindDomain/SInteger.lean:195,211; `TauCeti.IsNondegenerateSolution`, TauCeti/NumberTheory/UnitEquation/Nondegenerate.lean:72.
- Supplier citations re-resolved: 2, as above; #6929's conflicting §3.3.5 was reopened and compared with the description's prescribed integration.
- Fingerprints: the sole editorial entry, §3.3.5, agrees with its text on the integration base and at head; the integrality result and numerical comparison remain required.
- Automatic checks: every worker check passed, including the targeted build and supplier-gap check. Independent outputs: `depcheck: 169 roadmaps, 1166 edges, 0 problem(s)`; `sections: 0 finding(s) against 6fe03b714302 (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration: Suggested.lean and a scratch copy with all 22 `#check @name` commands passed, each with nine `sorry` warnings only; signatures unchanged. `chargeMatrix` uses no distinguished zero index and needs no `NeZero r`.
- Change boundaries and PR text: 0 folder lines changed since `158e1d9`; against the merge base, 9 insertions and 3 deletions, no heading or Lean declaration removed. The title and quoted description accurately identify the supplier change. Outside diff empty after excluding the ten named folders and fingerprint record; `core = true` is appropriate.
- Filed text: none found.

Overlap check: the previous scope comparison of HopfBraidingAndDoubles, TypeAFusionReconstruction, ModularCategoryCongruenceAndGalois, BraidedFusionAndModularData, QuantumGroupModularData and BasedRingsAndFusionGradings stands. Abstract formal-codegree integrality remains owned by BasedRingsAndFusionGradings §4.2; the numerical comparison by §3.3.5 here. The #6929 overlap now has an explicit integration order; #6810 remains reported as merging cleanly.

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
