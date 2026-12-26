# Review of SchemeAndStackFoundations (pull request #8268 at ee58df5)
**Verdict:** accepted

**Summary.** An incremental re-review of the 38 lines changed since `8aa181b`, all in §2.26, §3.10 and §4.26 of the README. The four corrections of the previous review that asked for a change of text (C02–C05) are applied and each repair is correct: §3.10 now holds, and is proved, over a separably closed field, with every step of its route recomputed there. There is no finding. Accepted with one small correction and one format note, none blocking, both carried over; the title and description agree with this head. Nothing is left for a human to decide.

## C01 — Five of the new ids are also added, with other subjects, by other open pull requests

Other open pull requests that extend this roadmap take the same ids: §0.32 is also taken by #4629, #7685, #7690 and #7710; §2.26 by #7673, #7685, #7710, #8015, #8224 and #8864; §2.27 by #7685 and #8864; §3.9 by #8224 and #8864; §4.26 by #7690, #7915 and #8589. The second to merge renumbers its addition and its citations. The description now says this, pull request by pull request, and names the citations of TwistedBundlesAndHermitianPencilsPartV that move with the six sections, so nothing is asked of the text at this head.

## N01 — The title of §2.26 and the name *exists_unitLocus_cover* say "unit locus", while the statement says "non-vanishing locus" for `Z_(s_i)`; one term would do.

## Previous findings

The previous review raised no finding; its small corrections and format note are accounted for here.

- C01 — not repaired (it cannot be, in this folder): the five shared ids stand; the description now records them and the renumbering; written again as C01.
- C02 — repaired: §4.26's *Needs:* line reads "§2.2, §4.1; Tau Ceti `TauCeti.AlgebraicGeometry.FiniteLocallyFreeSheaf.det`; Mathlib `Matrix.det`, `Matrix.trace`".
- C03 — repaired: both separatedness clauses of §2.26 are dropped; the statement ends "computes the cohomology of every quasi-coherent module", the route "hence affine".
- C04 — repaired: §3.10's route cites "(§3.2, Tau Ceti `…subsingleton_cohomology_one_of_smooth_of_two_mul_genus_sub_two_lt_eulerDegree`)" for the vanishing above degree `2g − 2`.
- C05 — repaired: §3.10 is stated "over a separably closed field `k`", with `k`-rational points `P₀`, `P` from `AlgebraicGeometry.Scheme.Hom.denseRange_rationalSections`, named on the *Needs:* line.
- N01 — not repaired: §2.26 keeps "unit loci" in its title and "non-vanishing loci" in its statement; written again as N01.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 3.10 nonspecial twist over separably closed `k` | `k` imperfect separably closed; `P` rational against non-rational | `deg O(−P) = −[κ(P):k] = −1` and `κ(P) = k` only for rational `P`; route takes rational `P`, so the degree drops by exactly 1 | holds | none |
| 3.10 route, descent step | `e > δ`; `ν = 0`; `g = 0`, `L = O`, `δ = −1` | `deg(L_i ⊗ A) ≥ g − 1 + (e − δ) ≥ g`, `h⁰ = deg + 1 − g ≥ 1`; `H⁰ → k` onto ⇒ `H¹(L_i ⊗ A(−P)) = 0`; `ℙ¹`: `H¹(O(−1)) = 0` | holds | none |
| 3.10 rational points infinite | smooth connected curve, dense set of closed points | a finite set of closed points is closed and proper, so not dense; dense ⇒ infinite; finitely many finite base loci leave a rational `P` | holds | none |
| 3.10 starting bundle | `A = O(eP₀)`, `P₀` rational | `deg = e`; `deg L_i + e > 2g − 2` ⇒ `H¹ = 0` by the Tau Ceti theorem, stated over any field | holds | none |
| 3.10 Check, `g = 1` | `A = O(P − Q)`, `P ≠ Q` rational; `A = O` | `h⁰(A) = 0`, `χ = 0` ⇒ `h¹ = 0`; `h¹(O) = 1` | Check true | none |
| 3.10 sharpness | `deg L_i + δ = g − 2` | `χ = (g − 2) + 1 − g = −1` ⇒ `h¹ ≥ 1` | Check true | none |
| 2.26 unit-locus cover, shortened sentences | `ℙ²`, `A = O(1)`, `δ = 2` | `Z_(x_i) ∩ Z_(x_j) = D(x_j/x_i)` in `Z_(x_i)`, affine; three loci cover, two do not (two forms have a common zero) | holds; the remaining text claims nothing about separatedness | N01 |
| 4.26 *Needs:* line | `r = 1`; `a = (3 5; 7 −3)` over `k[τ]/(τ²)` | `det E = E`, `End⁰ = 0`, `E′ = Λ′`; `det(1 + τa) = 1 − 9τ² − 35τ² = 1` | statement unchanged; carrier `det` now named | none |

The rows of the previous review for the statements this change does not touch (§0.32, §2.27, §3.9 and the rest of §2.26 and §4.26) stand as in the previous review, of `8aa181b`.

Supplier citations of the changed sections (none cites another roadmap; internal and library citations):

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.26 | §2.2, §2.6; Tau Ceti `LineBundleClass.IsAmple`, `homologyCechComplexIsoCohomology` | yes | yes | *Needs:* line unchanged |
| 3.10 | §3.2 | yes | yes: records the vanishing of `H¹` above degree `2g − 2` as the Tau Ceti declaration now cited | |
| 3.10 | §3.3 | yes | yes: degree as `eulerDegree`, Riemann–Roch | |
| 3.10 | Tau Ceti `InvertibleSheaf.eulerDegree`, `subsingleton_cohomology_one_of_smooth_of_two_mul_genus_sub_two_lt_eulerDegree` | yes (`Curves/HighDegree.lean`) | yes: any field, smooth proper geometrically connected curve | |
| 3.10 | Tau Ceti `AlgebraicGeometry.Scheme.Hom.denseRange_rationalSections` | yes (`Morphisms/Smooth/RationalPoint.lean`) | yes: `[IsSepClosed k]`, `f : X ⟶ Spec k` smooth, sections have dense range | namespace has no `TauCeti` prefix, as written |
| 3.10 | Tau Ceti `exists_groundField_twist_step`, `exists_groundField_nonspecial_twist` (comparison) | yes (`Curves/NonspecialTwist.lean`) | yes: section variables carry `[IsSepClosed k]`; one bundle, `h⁰` drops by one, ends at `h⁰ = 1`, `H¹ = 0` | |
| 4.26 | §2.2, §4.1; Mathlib `Matrix.det`, `Matrix.trace` | yes | yes | |
| 4.26 | Tau Ceti `TauCeti.AlgebraicGeometry.FiniteLocallyFreeSheaf.det` | yes (`VectorBundle/Determinant/LocallyConstantRank.lean`) | yes: `det E = ⋀^(rank E) E` as an invertible sheaf | |

- Changed passages: 38 lines in three sections; no section, target, source, heading or Lean declaration added or removed; nothing changed outside the folder but the pull request's own TwistedBundlesAndHermitianPencilsPartV.
- Library declarations opened at the pin: 5 in 4 Tau Ceti files (listed in the table); each exists with the stated hypotheses.
- Consumer: TwistedBundlesAndHermitianPencilsPartV §10.1 uses §3.10 over an algebraically closed field, a case of the new statement; its use of §2.26 and §4.26 is unaffected.
- Automatic checks: all passed. `depcheck: 142 roadmaps, 735 edges, 0 problem(s)`. `sections: 0 finding(s) against 64174d6fef27 (CYCLE, UNRESOLVED and HELD block)`. No gap introduced; no fingerprint change (the six sections are new to main).
- Elaboration: `lake env lean` on `TauCetiRoadmap/SchemeAndStackFoundations/Suggested.lean`: 66 diagnostics, all `declaration uses sorry`, no error; the file is unchanged since `8aa181b`.
- Seeded sample: none of the fifteen sampled targets lies in a changed passage or is cited by one.
- Pull request's text: the description's sentence on the six new sections, its list of ids shared with other open pull requests and its statement of which merge first were each compared with this head, the overlap data and its own merge-order block: no sentence is contradicted and no change of this folder is left unstated.
- Filed text: none found.

Overlap check: read the scope of PurityForFlatCohomology, VirtualFundamentalClassPartII and EtaleCohomologyFoundations as in the previous review; nothing shared. The change adds no object; Tau Ceti has only the one-bundle step of §3.10, which the section names.

Source independence: changed passages only. The changed passages carry no source locator, so 0 passages were compared with 0 sources; the arrangement was not compared, as no layer is added, removed or reordered.

Research link: the additions are general inputs to TwistedBundlesAndHermitianPencilsPartV's jet, cover and kernel-bundle steps; §4.26 is the fixed-determinant deformation theory of Lieblich 2007 (Duke Math. J. 138), §2.2.4. The roadmap's own headlines include de Jong's alterations, as its Summary gives them. The line rests on the README and on the consumer's README.

Scope: mainstream mathematics — six general facts on schemes, curves and deformations, each derived in its route from cited sections and declarations; §4.26 is the trace-kernel Čech form of Lieblich, Duke Math. J. 138 (2007), Prop. 2.2.4.9 (read on arXiv; venue from its journal reference); no cited author is the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- #4629 also changes this roadmap and is listed as taking §0.32; its head is not among the checkouts I could read, so what it puts there was not compared.

## Source issues

- none

## For the human reviewers

- none
