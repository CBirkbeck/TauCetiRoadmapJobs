# Review of RigidAnalyticGeometry (pull request #5304 at bcc3230)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 67 changed lines since `88b1f7a`. The change adds §8.5 (the normal locus and Cohen–Macaulay local rings) at the end of Layer 8 and one downstream-consumer line. Both are correct: the description of the non-normal locus as `Supp(𝔑)∪Supp(A_red^ν/A_red)`, the comparison of `A_𝔪` with the stalk, the gluing to rigid spaces and the three Checks were recomputed, and the consumer line matches TriangulineVarietyAndItsLocalModel §§7.5 and 8.4 at this head. There are no findings and no small corrections, two format notes on how the inputs are recorded, and one question; for the humans, only the untested BGR share carries over from the previous review.

## N01 — The needs line of §8.5 does not list noetherianity of affinoid algebras

The proof route uses it twice: the nilradical `𝔑` has closed support because it is a finite `A`-module, and `A_𝔪` must be noetherian for the Cohen–Macaulay comparison. It is §1.1 (the pinned `TauCeti.IsAffinoidAlgebra.isNoetherianRing`). Adding "§1.1 (noetherianity)" to the needs line (README line 1988) would complete it.

## N02 — Tau Ceti's Cohen–Macaulay module is not recorded in the supplier contracts or in Layer 8's Dependencies

§8.5 takes `Module.IsCohenMacaulay` and `Module.isCohenMacaulay_self_iff_of_flat_of_map_maximalIdeal_eq` from `TauCeti/RingTheory/CohenMacaulay/`. Neither the Tau Ceti row of the contracts table (line 2181) nor Layer 8's Dependencies (line 2024) names that module. A sentence at the end of either list would record it.

## Questions for the author

- TriangulineVarietyAndItsLocalModel still asks for openness of the Cohen–Macaulay locus. By (b), on `Sp A` this reduces to openness of the Cohen–Macaulay locus of `Spec A`. That holds for any quotient of a regular ring such as `Tₙ`, and for any excellent ring. Did you leave it out of §8.5 on purpose? I could not settle the locator myself, because no readable text of a source for that theorem is in the manifest.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| §8.5(a): complement of `Nor(A)` is `Supp 𝔑 ∪ Supp(A_red^ν/A_red)` | `A=0`; `A=K×K`; `A=K[ε]/(ε²)` | `Spec A=∅`; both local rings `K`, `A^ν=A`, complement `∅`; `Supp(ε)=Spec A`, `A_𝔪` not a domain, `Nor=∅` | agree | none |
| §8.5(a), embedded point | `A=K⟨X,Y⟩/(XY,Y²)` | `Ann(Y)=(X,Y)`, `Supp 𝔑`= origin; `A_red=K⟨X⟩` normal; off the origin `X` is a unit so `Y=0`, `A_𝔪` a DVR | `Nor`= complement of origin, as the formula says | none |
| Route: a reduced local ring that is integrally closed in `Q(R)` is a domain | `R` with two minimal primes; `K×K` | idempotent `(1,0)∈Q(R)` is integral, so it would lie in `R`, which is impossible for a local ring; `K×K` is closed but not local | step correct as stated (local) | none |
| Route: `Q((A_red)_𝔭)=Q(A_red)_𝔭`, closure localises | axes at `𝔭=(Y)` | `X∉𝔭` kills the factor `Frac(A/(X))`; `Q(A)_𝔭=Frac K⟨X⟩=Q(A_𝔭)` | true | none |
| §8.5(b), normal | cusp; node `y²=x²(x+1)`, char ≠ 2 | cusp: `A_𝔪` and stalk both non-normal domains; node: `A_𝔪` non-normal domain, stalk two branches, non-normal | agree with §8.1 Checks | none |
| §8.5(b), Cohen–Macaulay | two planes `K⟨X,Y,Z,W⟩/((X,Y)∩(Z,W))` at 0; cusp | planes: dim 2, depth 1 on both sides (closed fibre = residue field); cusp: 1-dim domain, CM on both | agree; lemma needs flat, local, noetherian, `𝔪𝒪=𝔪ₓ`: §4.2 gives all | none |
| §8.5(c): zero set of `Ann(𝔑)·Ann(A_red^ν/A_red)` | axes; `K⟨X,Y⟩/(Y²)`; embedded point | `A·(X,Y)`→origin; `(Y)·A`→`V(Y)`=all; `(X,Y)·A`→origin | matches the Checks and row 2 | none |
| §8.5(c), non-quasi-compact `X` | open disc `⋃{|T|ⁿ≤|ϖ|}` | each member `K⟨T,Tⁿ/ϖ⟩` regular; complement `∅` on each member | analytic subset `∅`, normal locus all | none |
| Check, axes | `K⟨X,Y⟩/(XY)` | image `{(g,h):g(0)=h(0)}`; cokernel `(g,h)↦g(0)−h(0)`, `≅K`; origin reduced, dim 1, depth 1 | true | none |
| Check, cusp | `K⟨X,Y⟩/(Y²−X³)→K⟨t⟩` | `A` free on `1,Y` over `K⟨X⟩`; image `K⟨t²⟩+t³K⟨t²⟩`; quotient `tK⟨t²⟩/t³K⟨t²⟩≅K·t` | true | none |
| Check, `K⟨X,Y⟩/(Y²)` | point `X=c` | `(Y)≅A/(Y)`, support `V(Y)=Spec A`; `A_𝔪=R[Y]/(Y²)`, `R` a DVR, `π` regular; depth 1 = dim | true; `Nor=∅`, `A_red` normal | none |
| Id 8.5 | headings 8.1–8.3; line 2157 | `§8.4` cited after a bare § in the scope table (retired Proper GAGA) | 8.5 is the next free id | none |
| Consumer line, lines 2096–2098 | TriangulineVarietyAndItsLocalModel §7.5 (line 861), §8.4 (line 955) at head | §7.5 uses normality/CM descent and openness of the loci; §8.4 uses openness of the normal locus | true | none |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §8.5 | this roadmap §4.2 | yes, line 975 | yes: the stalk is local with maximal ideal `𝔪ₓ𝒪`, noetherian, and the germ map is faithfully flat | — |
| §8.5 | this roadmap §6.2 | yes, line 1461 | yes: rigid spaces locally isomorphic to affinoids | — |
| §8.5 | this roadmap §7.3 | yes, line 1634 | yes: an analytic subset is a zero set on each member of an admissible affinoid covering | — |
| §8.5 | this roadmap §8.1 | yes, line 1686 | yes: relative analytification over `Sp A`, normality comparison at classical points | §8.1 does not use §8.5: no cycle |
| §8.5 | Tau Ceti `TauCeti.IsAffinoidAlgebra.isN1` | `TauCeti/RingTheory/Affinoid/Japanese.lean:208` | yes: reduced affinoid ⇒ `Ring.IsN1` (finite closure in `FractionRing`) | — |
| §8.5 | Tau Ceti `Module.isCohenMacaulay_self_iff_of_flat_of_map_maximalIdeal_eq` | `TauCeti/RingTheory/CohenMacaulay/Flat.lean:120` | yes | both rings in one universe |
| consumer line | TriangulineVarietyAndItsLocalModel §§7.5, 8.4 | yes, at this head | yes, through its contract line 2221, which names §8.5 | its needs lines still read §§1.2, 8.1 with the declared contract |

- Downstream use: TriangulineVarietyAndItsLocalModel §8.4 (openness of the normal locus near `x`), 3 clauses: rigid space over a finite extension `E` of `ℚ_p` → §6.2, with the Conventions' general `K`; normal locus at classical points → §8.5(c) with §4.2 stalks; Zariski open → §7.3. The Cohen–Macaulay-locus openness that §7.5 also uses is not claimed by §8.5 and stays the consumer's declared contract.
- Previous review: it raised no findings, so there is nothing to check for repair. The sampled sections are all outside the changed passages; §4.2 and §7.3, which §8.5 cites, were read for what §8.5 uses.
- Source locators checked against the text: 4 (Conrad Theorem 2.1.2, p. 10, Conrad lines 459–472; Lemma 2.1.4, p. 12, line 554; Lemma 2.1.5, pp. 12–13, line 570; Theorem A.1.3, p. 33, line 1580).
- Library declarations opened at the pins: `TauCeti/RingTheory/Affinoid/Japanese.lean:208`, `TauCeti/RingTheory/Japanese.lean:131`, `TauCeti/RingTheory/CohenMacaulay/Flat.lean:120`, `TauCeti/RingTheory/CohenMacaulay/Basic.lean:69`, `TauCeti/RingTheory/Affinoid/FiniteQuotient.lean:43`, Mathlib `RingTheory/Support.lean:48, 216`, `RingTheory/IntegralClosure/Algebra/Basic.lean:223`, `RingTheory/IntegralClosure/IntegrallyClosed.lean:74`. No pinned statement of normal-locus openness.
- Record: 0 lines removed; 9 layers kept with their titles; no Lean declaration added, removed or restated; nothing outside the pull request's own folders; no gap, HTML comment or hidden character in the added text.
- Dependency check: `depcheck: 30 roadmaps, 140 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `Suggested.lean` is unchanged since the merge base and elaborates with twelve `sorry` warnings and nothing else. The gate passes; its one note (a bare `import Mathlib`) is form and not raised.
- Pull request text: the rows for RigidAnalyticGeometry §8.5 and for the contract `rigid-normal-cm-openness` agree with the head.
- Overlap check: read AdicSpacesPartII, AdicSpacesPartV, RestrictedPowerSeries and AdicSpacesPartIII. AdicSpacesPartV §1.2 (on main, a consumer of this roadmap) contains the reduced case of §8.5(c) as a clause of Conrad's Theorem 2.1.2. The general statement belongs to RigidAnalyticGeometry §8.5, which is earlier in supply. Nothing else is shared.
- Source independence: changed passages only; 6 passages of §8.5 ((a), (b), (c), the route, two Checks) were compared with Conrad (Theorem 2.1.2, §1.1 line 365, Theorem A.1.3) and with AdicSpacesPartV §§1.1–1.2; none is shared. §8.5 cites no source. The largest share is BGR, 29 of 127 locators, uncertified and not readable. No layer is added, removed or reordered, so the arrangement was not compared.
- Research link: §8.5 supplies the openness of the normal locus and the local-ring comparisons that TriangulineVarietyAndItsLocalModel §§7.5 and 8.4 use. That roadmap uses them for the local geometry of the trianguline variety in Breuil–Hellmann–Schraen (2019), Corollary 3.7.10 and Proposition 4.1.4, as its README cites them. The base is Conrad (1999) and Kiehl (1967–69). This rests on the README.

## Not verifiable

- [BGR] and [Bosch] locators: the manifest records both as uncertified. The [Bosch] §4.1 locator of §4.2, which §8.5 relies on, was not re-read; §8.5 itself cites neither source.
- [Matsumura]: no readable text; it is not cited in the changed passages.

## Source issues

- none

## For the human reviewers

- **Not tested.** BGR has the largest share of the locators (29 of 127) and is uncertified; wording and arrangement were not compared with its text (unchanged since the previous review).
- **Licence.** `TauCetiRoadmap/RigidAnalyticGeometry/README.md`, last section, names the repository WilliamCoram/PhD at a fixed commit; its licence was not read (unchanged since the previous review).
