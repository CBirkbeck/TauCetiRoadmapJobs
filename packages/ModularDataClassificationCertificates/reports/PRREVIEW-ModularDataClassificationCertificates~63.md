# Review of ModularDataClassificationCertificates (pull request #6418 at b49b31c)
**Verdict:** accepted

**Summary.** Accepted: no findings, small corrections or format notes remain. The folder is unchanged since `c41f2cf`; the title and quoted description accurately identify its supplier change and retain the integration order with #6929. The checks pass, and the two previous human-review notes carry forward.

## Previous findings

- No R findings were raised in the previous report.
- C01 — repaired: the description still places #6929 after this pull request and preserves BasedRingsAndFusionGradings §4.2 as supplier, with the numerical comparison retained in §3.3.5.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §3.3.5 numerical formal codegree equals δ/d_m², cited by the description | S=[[1,ε],[ε,−1]], ε=±1; dual=id; d=(1,ε) | S²=SS†=2I; each Σ_i χ_m(i)χ_m(i*)=2=δ/d_m²; N₀₀₀,…,N₁₁₁=(1,0,0,1,0,1,1,0) | Integral codegrees and nonnegative fusion coefficients for both dimension signs | none |
| §3.3.5 normalized unit equation and fusion bound | Same two inputs; K=ℚ, P={(2)} | x=(½,½); Σx=1; nonempty subsums=½,½,1; max N=1≤2√2=Σ1/√x; ceiling=3 | P-units and nondegeneracy hold without positive individual dimensions | none |

The rows for untouched statements stand as in the previous review, of `c41f2cf`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §3.3.5 | BasedRingsAndFusionGradings §4.2 | yes, README lines 180–186 at this head | yes: scalar formal codegrees and algebraic integrality | The numerical eigencharacter comparison remains here |
| §3.3.5 | SubspaceTheorem §8.2 | yes, README lines 1913–1918 on main | yes: finite nondegenerate affine S-unit solutions | Coefficients 1 and positive normalized coordinates give the application |

- Source locators newly checked: 0; no source, target or passage changed in the seeded sample §§1.1–1.3, 2.1–2.2 and 3.1–3.3.
- Pinned declarations opened: 3 — `Set.unit`, `Set.unitEquivUnitsInteger`, Mathlib/RingTheory/DedekindDomain/SInteger.lean:195,211; `TauCeti.IsNondegenerateSolution`, TauCeti/NumberTheory/UnitEquation/Nondegenerate.lean:72.
- Supplier citations re-resolved: 2, as above; #6929's conflicting §3.3.5 was reopened and compared with the description's prescribed integration.
- Fingerprints: the sole editorial entry, §3.3.5, agrees with main and head; the integrality requirement and numerical comparison remain.
- Automatic checks: every worker check passed, including the targeted build and supplier-gap check. Independent outputs: `depcheck: 165 roadmaps, 1141 edges, 0 problem(s)`; `sections: 0 finding(s) against c6754b48d910 (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration: Suggested.lean and a scratch copy with all 22 `#check @name` commands passed, each with nine `sorry` warnings only; signatures agree with the unchanged README. `chargeMatrix` uses no distinguished zero index and needs no `NeZero r`.
- Change boundaries and PR text: 0 folder lines changed since `c41f2cf`; against the merge base, 9 insertions and 3 deletions, no heading or Lean declaration removed. The description names the new supplier and retained numerical comparison; the outside diff is empty after the ten named folders and fingerprint record are excluded. `core = true` is appropriate.
- Filed text: none found.

Overlap check: the previous scope comparison of HopfBraidingAndDoubles, TypeAFusionReconstruction, ModularCategoryCongruenceAndGalois, BraidedFusionAndModularData, QuantumGroupModularData and BasedRingsAndFusionGradings stands. Abstract formal-codegree integrality remains owned by BasedRingsAndFusionGradings §4.2; the numerical comparison by §3.3.5 here. The #6929 overlap retains its explicit integration order; #6810 remains reported as merging cleanly.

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

