# Review of RigidAnalyticGeometry (pull request #5304 at 2c3a763)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 67 changed lines since `88b1f7a`. The change adds §8.5 (the normal locus and Cohen–Macaulay local rings of a rigid space) at the end of Layer 8 and one downstream-consumer line; the folder is unchanged since the previous review, which had no findings. I recomputed the description of the non-normal locus as `Supp(𝔑)∪Supp(A_red^ν/A_red)`, the comparison of `A_𝔪` with the stalk, the passage to rigid spaces and the three Checks, opened the cited library declarations at the pins, and read the consumer's sections: all hold. Accepted with no findings and no small corrections; two format notes and one question remain, and the humans have only the untested BGR share and one licence to read.

## N01 — The needs line of §8.5 does not list noetherianity of affinoid algebras

The route uses it twice: the nilradical `𝔑` is a finite `A`-module, so its support is closed, and `A_𝔪` must be noetherian for the Cohen–Macaulay comparison. It is §1.1 (the pinned `TauCeti.IsAffinoidAlgebra.isNoetherianRing`). Adding "§1.1 (noetherianity)" to the needs line (README line 1988) would complete it.

## N02 — The Cohen–Macaulay declarations are not recorded in Layer 8's Dependencies or in the supplier contracts

§8.5 takes `Module.IsCohenMacaulay` and `Module.isCohenMacaulay_self_iff_of_flat_of_map_maximalIdeal_eq` from `TauCeti/RingTheory/CohenMacaulay/`, and `TauCeti.IsAffinoidAlgebra.isN1`. Layer 8's Dependencies (line 2022) and the Tau Ceti part of the supplier contracts name none of the Cohen–Macaulay module. A sentence at the end of either list would record it.

## Questions for the author

- The consumer still needs openness of the Cohen–Macaulay locus, which §8.5 leaves out. By (b) it reduces on `Sp A` to openness of the Cohen–Macaulay locus of `Spec A`, true for a quotient of the regular ring `Tₙ`. Was it left out on purpose? I found no statement of that openness in the pinned libraries and no readable source for it in the manifest, so I could not settle where it would be cited from.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| §8.5(a): complement of `Nor(A)` is `Supp 𝔑 ∪ Supp(A_red^ν/A_red)` | `A=0`; `K×K`; `K[ε]/(ε²)` | `Spec=∅` both sides; both local rings `K`, quotient `0`, complement `∅`; `Supp(ε)` = the point, `A_𝔪` not a domain | agree | none |
| §8.5(a), embedded point | `K⟨X,Y⟩/(XY,Y²)` | `𝔑=(Y)`, `Ann(Y)=(X,Y)`, support = origin; `A_red=K⟨X⟩` normal; off the origin `Y=0`, local ring a DVR | `Nor` = complement of origin on both sides | none |
| Route: reduced local ring equal to its integral closure in `Q(R)` is a domain | two minimal primes; `K×K` | idempotent `(1,0)∈Q(R)` satisfies `e²=e`, would lie in the local ring `R`: impossible; `K×K` closed but not local | step correct, locality needed | none |
| Route: `Q((A_red)_𝔭)=Q(A_red)_𝔭` | axes at `𝔭=(Y)` | `X∉𝔭` vanishes in `Frac(A/(X))`, so that factor dies; left with `Frac K⟨X⟩=Q(A_𝔭)` | true | none |
| §8.5(b), normal | cusp; node `y²=x²(x+1)`, char ≠ 2 | cusp: both rings non-normal domains; node: `A_𝔪` non-normal domain, stalk has two branches, non-normal | iff holds; agrees with the §8.1 Checks | none |
| §8.5(b), Cohen–Macaulay | two planes `K⟨X,Y,Z,W⟩/((X,Y)∩(Z,W))` at 0; cusp | planes: dim 2, depth 1 on both sides; cusp: dim 1, depth 1 on both | agree; the lemma's hypotheses (flat, both noetherian local, `𝔪𝒪=𝔪ₓ`) are those of §4.2 | none |
| §8.5(c): zero set of `Ann(𝔑)·Ann(A_red^ν/A_red)` | axes; `K⟨X,Y⟩/(Y²)`; embedded point | `(X,Y)` → origin; `Ann(𝔑)=(Y)` → `V(Y)`= everything; `(X,Y)` → origin | equals the union of supports in each case | none |
| §8.5(c), not quasi-compact | open unit disc, cover by `|T|ⁿ≤|ϖ|` | each member regular: `𝔑=0`, `A^ν=A`; complement `∅` on each | analytic subset `∅` | none |
| Check, axes | `K⟨X,Y⟩/(XY)` | image `{(g,h): g(0)=h(0)}`, cokernel `≅K` via `g(0)−h(0)`; origin reduced of dim 1, `X+Y` regular, depth 1 | true | none |
| Check, cusp | `K⟨X,Y⟩/(Y²−X³)→K⟨t⟩` | image `K⟨t²⟩⊕t³K⟨t²⟩`; `K⟨t⟩=K⟨t²⟩⊕tK⟨t²⟩`; quotient `tK⟨t²⟩/t³K⟨t²⟩≅K·t` | true | none |
| Check, `K⟨X,Y⟩/(Y²)` | point over `X=c` | `Ann(Y)=(Y)`, `Supp 𝔑=V(Y)=Spec A`; `A_𝔪=R[Y]/(Y²)`, `R` a DVR, uniformizer regular, depth 1 = dim | true; `A_red=K⟨X⟩` normal, so the control bites | none |
| Id 8.5 | headings 8.1–8.3; scope table line 2157 | `§8.4` is cited there after a bare section sign (Proper GAGA, owned elsewhere) | 8.5 is the id the rule gives | none |
| Consumer line, lines 2096–2098 | TriangulineVarietyAndItsLocalModel §7.5 (line 861), §8.4 (line 955) at this head | §7.5: descent of normality and CM, openness of the loci; §8.4: openness of the normal locus | true | none |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §8.5 | this roadmap §4.2 | yes, line 975 | yes: stalk local with maximal ideal `𝔪ₓ𝒪`, noetherian; germ map `A_𝔪→𝒪` local and faithfully flat | — |
| §8.5 | this roadmap §6.2 | yes, line 1461 | yes: rigid spaces and their affinoid opens | — |
| §8.5 | this roadmap §7.3 | yes, line 1634 | yes: analytic subset = zero set of an ideal on each member of an admissible affinoid covering | — |
| §8.5 | this roadmap §8.1 | yes, line 1686 | yes: relative analytification over `Sp A`; normality of `𝒪_{X,x₀}` iff of `𝒪_{X^an,x}` | §8.1 does not use §8.5 |
| §8.5 | Tau Ceti `TauCeti.IsAffinoidAlgebra.isN1` | `TauCeti/RingTheory/Affinoid/Japanese.lean` | yes: reduced affinoid ⇒ `Ring.IsN1`, finite integral closure in `FractionRing A` (total ring of fractions, no domain hypothesis) | — |
| §8.5 | Tau Ceti `Module.isCohenMacaulay_self_iff_of_flat_of_map_maximalIdeal_eq` | `TauCeti/RingTheory/CohenMacaulay/Flat.lean` | yes: flat, noetherian local, `𝔪_R S=𝔪_S` ⇒ CM iff CM | `R S : Type u` |
| consumer line | TriangulineVarietyAndItsLocalModel §§7.5, 8.4 | yes, at this head | yes | the consumer names §8.5 in its supplier entry (line 2221); its needs lines read §§1.2, 8.1 |

- Downstream use: TriangulineVarietyAndItsLocalModel §8.4 (openness of the normal locus near a point), 3 clauses: rigid space over a finite extension of `ℚ_p` → §6.2 with the Conventions' general `K`; locus where `𝒪_{X,x}` is normal → §8.5(c); Zariski open → §7.3 analytic subsets. Openness of the Cohen–Macaulay locus, which §7.5 also uses, is not claimed by §8.5 (see the question).
- Previous review: no findings to check for repair; its two format notes and its question stand, the folder being unchanged since.
- Source locators checked against the text: 3 (Conrad Theorem 2.1.2, Conrad lines 459–472; Lemma 2.1.4, line 554; Theorem A.1.3, line 1580), all consistent with §§7.3, 8.1 and with §8.5 in the reduced case. The seeded sample lies outside the changed and affected passages.
- Library declarations opened at the pins: `TauCeti/RingTheory/Affinoid/Japanese.lean` (`isN1`), `TauCeti/RingTheory/Japanese.lean` (`Ring.IsN1`), `TauCeti/RingTheory/CohenMacaulay/Flat.lean`, `TauCeti/RingTheory/CohenMacaulay/Basic.lean` (`Module.IsCohenMacaulay`). No pinned statement of openness of a normal or Cohen–Macaulay locus was found.
- Record: 67 insertions, 0 deletions; 9 layers kept; no Lean declaration added, removed or restated; no change outside the pull request's own folders; no gap wording, HTML comment or hidden character in the added text.
- Dependency check: `depcheck: 28 roadmaps, 123 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `Suggested.lean` elaborates with twelve `sorry` warnings and nothing else; the automatic checks all pass (the bare `import Mathlib` is form and not raised). Pull request text: its rows for RigidAnalyticGeometry §8.5 and for the consumer's remaining contract agree with the head.
- Overlap check: read AdicSpacesPartII, AdicSpacesPartV, RestrictedPowerSeries. AdicSpacesPartV §1.2 (on main, a consumer of this roadmap) uses, inside a proof route, that the non-normal locus of a reduced rigid space is Zariski closed; the general statement is owned by RigidAnalyticGeometry §8.5, the earlier roadmap. Nothing else shared.
- Source independence: changed passages only; 6 passages of §8.5 ((a), (b), (c), the route, two Checks) compared with 1 source (Conrad, Theorem 2.1.2 with its proof and Theorem A.1.3) and with AdicSpacesPartV §1.2, none shared; §8.5 cites no source; largest share BGR, 29 of 127 locators, uncertified and not readable; no layer added, removed or reordered, so the arrangement was not compared.
- Research link: §8.5 gives the open normal locus and the local-ring comparisons that TriangulineVarietyAndItsLocalModel §§7.5, 8.4 use for the local geometry of the trianguline variety, cited there to Breuil–Hellmann–Schraen (2019), Corollary 3.7.10 and Proposition 4.1.4; the base theory is Conrad (1999) and Kiehl (1967–69). Rests on the two READMEs.

## Not verifiable

- [BGR] and [Bosch]: uncertified in the manifest. The [Bosch] §4.1 locator of §4.2, on which §8.5 relies for the germ map, was not read; §8.5 itself cites neither.

## Source issues

- none

## For the human reviewers

- **Not tested.** BGR has the largest share of the locators (29 of 127) and is uncertified; wording and arrangement were not compared with its text.
- **Licence.** `TauCetiRoadmap/RigidAnalyticGeometry/README.md`, section "Existing Lean work", names an external repository at a fixed commit; its licence was not read (untouched by this change).
