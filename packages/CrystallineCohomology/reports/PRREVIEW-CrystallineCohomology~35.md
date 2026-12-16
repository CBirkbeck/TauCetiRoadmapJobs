# Review of CrystallineCohomology (pull request #6292 at fe986f2)

**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of 0 changed lines since `711d69a`, in which the pull request's title and description were read in full against this head. The folder is byte for byte what the previous review accepted, and every sentence of the description about this roadmap agrees with it; the duplicated bullet the previous review reported is now stated once. There is no finding and no small correction; one format note is carried from the previous review and does not block. Nothing is left for a human to decide.

## N01 — Untouched text: one *Needs:* line names a layer of SchemeAndStackFoundations where it could name the sections

In *Proper smooth crystalline Gysin maps* (Layer CR.3:duality, lines 7548–7550), "SchemeAndStackFoundations Layer 2 (*Coherent Grothendieck duality*, …)" uses italic titles that are not headings of that roadmap; the statements are in its §§2.18–2.19 (derived categories of quasi-coherent complexes; the right adjoint of pushforward and the upper shriek functor), and citing those would let a reader find them. Carried from the previous two reviews.

## Previous findings

- none: the review of `711d69a` had no finding (R01, …). Its C01 is repaired (the description's bullet "CrystallineCohomology §§CR.6.4–CR.6.5 also state what their frames and admissible lifts use beyond F1.17–F1.18" now occurs once); its N01 is not repaired and is repeated above.

## Verified sound

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| CR.6.4, *Rigid cohomology of smooth strata* | AdicSpacesPartIV §§F1.5, F1.7, F1.8–F1.10, F1.17–F1.18 | yes: headings F1.5, F1.7, F1.8, F1.9, F1.10, F1.17, F1.18 at this head | yes, as in the review of `711d69a`; that folder is unchanged since | the citations the description's two bullets name |
| CR.6.5, *Log rigid Hyodo–Kato cohomology* | AdicSpacesPartIV §§F1.5, F1.7, F1.17–F1.18 | yes | yes: `Spwf(A)`, weak formal schemes, the dagger generic fibre of F1.18 | unchanged |
| Layer CR.6 Dependencies and the supplier contract | AdicSpacesPartIV §§F1.5, F1.7–F1.11, F1.17–F1.18 | yes: F1.11 *finiteness* too | yes | unchanged |

| statement | instances tried | values computed (one side / other side) | result |
|---|---|---|---|
| CR.6.5 Check (named in the description): flat over `Spwf(A₀)` but not over `S†` | `A₀⟨t,x⟩†/(tx)` | `π` is a nonzerodivisor modulo `(tx)`: no `π`-torsion / reduction `k[t,x]/(tx)` over `k[t]`: `t·x = 0`, `x ≠ 0`, so `t`-torsion, not flat | holds; separates the two notions, as the description says |
| CR.6.5 Check (named in the description): `N_Z ≠ O_Z ∩ j_*O^×` | `A₀⟨x,y⟩†`, `t = xy`, section `x − π` | on `xyT = 1`: `x(1 − πyT) = x − πxyT = x − π`, both factors units / at the origin: `x − π ≡ −π ≠ 0` mod `(x,y)`, and `x − π ∈ (π,x,y)` | holds: invertible off `V(t)`, not a unit times a monomial |
| `PhiNModule.N_pow_finrank_eq_zero` (Lean, unchanged) | `V = 0`; `dim V = 1` | `V = 0`: `N⁰ = 1 = 0` on the zero module / `dim 1`: `Nφ = pφN` with `φ` bijective forces eigenvalue `λ` with `λ = pσ(λ)·(unit)`, valuations `v = v + 1` unless `N = 0`, so `N¹ = 0` | holds |

Rows for the untouched statements stand as in the previous review, of `711d69a`.

- Change since `711d69a`: none in the folder (0 insertions, 0 deletions; the files of the two heads are identical). The pull request's change to the folder against its base is 52 insertions and 9 deletions in the README: no heading, layer or Lean declaration removed, added or restated.
- Pull request text: the title and the full description read at the live head (`fe986f2`). Title: 62 sections in seventeen roadmaps; the table has 17 rows whose sections sum to 62, none in this folder, which agrees with the folder gaining no heading. The two bullets on this roadmap under "Citations in other roadmaps" agree with the head: §§CR.6.4–CR.6.5 cite AdicSpacesPartIV F1.17–F1.18 in their text and *Needs:* lines; the notions they state (smooth and flat morphisms on every reduction, fibre products, differentials, blow-ups, Zariski log structures, the log structure of a normal crossings divisor from its local equations), the two Checks of §CR.6.5, and §§F1.8–F1.10 in Layer CR.6's Dependencies and in the AdicSpacesPartIV contract are all there. No change to the folder is left unstated. The description has no summary block.
- Files changed outside the folder since `711d69a`: in AbelianSchemesAndArithmeticModuli, ArakelovGeometryAndAbelianHeights, ClassicalAdicEtaleCohomology, ClassicalAdicEtaleCohomologyPartII, PELModuliPartII and ShimuraCompactifications, all the pull request's own folders. This README names the first and third only as downstream consumers (lines 721, 11932, 11938) and cites no section of any of them, so nothing here depends on those changes. Nothing changed outside the pull request's own folders.
- Cross-roadmap citations resolved: 3 rows above, at this head (8 headings of AdicSpacesPartIV opened); SchemeAndStackFoundations §§2.18–2.19 opened on main for N01.
- Overlap check: read DerivedDeRhamCohomology, PrismaticCohomologyPartIV, AInfCohomology; nothing shared (as in the review of `711d69a`; the folder is unchanged). No id this README cites is dropped by an open pull request and none is defined only by an open revision; this pull request drops no id of the roadmap. Two other open pull requests change this roadmap's README; neither conflicts with this head in this folder, and the description's shared-folder paragraph states that no order is fixed between them.
- Supplier order: `depcheck: 36 roadmaps, 142 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed on this head (the bare `import Mathlib` is a note only). Elaboration of `TauCetiRoadmap/CrystallineCohomology/Suggested.lean`: the two `sorry` warnings (lines 49 and 82) only; the three elaborated signatures keep their binders (`FiniteDimensional` over `FractionRing (WittVector p k)` present in both theorems).
- Seeded sample: no target of the sample falls in a changed passage (there is none), so no source locator was reopened this round.

Source independence: 0 passages compared with 0 sources (changed passages only: the folder has no changed passage since `711d69a`), none shared; largest share Bhatt–Lurie–Mathew, about 75 of 390 linked citations (count of an earlier review, locators unchanged); no layer added, removed or reordered, so the contents were not compared again.

Research link: the Hyodo–Kato comparison (Hyodo–Kato 1994) and log rigid Hyodo–Kato cohomology with its weight and monodromy formalism (Grosse-Klönne, arXiv:1408.3346, §§1, 3.11, 5) underlie semistable p-adic Hodge theory; the de Rham–Witt comparison follows Bhatt–Lurie–Mathew (arXiv:1805.05501). Rests on the README summary and references and on Grosse-Klönne §§1.1, 5.1.

## Not verifiable

- Meredith, *Weak formal schemes*, Nagoya Math. J. 45 (1972): not opened; the definitions of smooth and flat morphisms, fibre products and blow-ups in §§CR.6.4–CR.6.5 stand as checked by computation in the previous review, not against a source that defines them.

## Source issues

- none

## For the human reviewers

- none
