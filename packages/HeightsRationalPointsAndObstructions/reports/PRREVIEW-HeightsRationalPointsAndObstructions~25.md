# Review of HeightsRationalPointsAndObstructions (pull request #8224 at 0205b7e)
**Verdict:** needs changes

**Summary.** A review of the change against `main`: 10 changed lines since `aac8359`. The change is the supplier addition §2.30, twisted modules on 𝔾_m-banded gerbes over an arbitrary scheme. I recomputed its clauses and its three Checks, and they hold, with one exception: §2.30 says the tautological module of the gerbe of local splittings has weight one, but that depends on which way the morphisms of that gerbe go, and neither §2.30 nor its supplier fixes it; with morphisms V → V′ the weight is −1 (R01). Separately, the route's étale descent of quasi-coherent modules has no cited provider; one citation fixes it (R02). There are five small corrections (two of them on untouched text) and one format note, none blocking, and nothing is left for a human to decide.

## R01 (P2) — §2.30 asserts that the tautological module of the gerbe of local splittings has weight one, but its weight depends on the direction of that gerbe's morphisms, which neither §2.30 nor SchemeAndStackFoundations §2.22 fixes

An implementer who takes the morphisms of the splitting gerbe as isomorphisms V → V′ gets a module of weight −1. PurityForFlatCohomology §7.16 pulls this module back as a twisted sheaf in its route, so it would then get the wrong weight. §2.30 (line 1439) fixes the convention for modules: a morphism T → T′ carries an isomorphism from the pullback of F(T′) to F(T), and t acts "by pullback as multiplication by t^w". It then says the tautological module "is locally free of weight one and rank r". SchemeAndStackFoundations §2.22, which it cites for the gerbe, says only "the gerbe of local splittings, its band by `𝔾_m`".

Take X = Spec k and A = Mat_r(k). The objects are pairs (V, φ : A ≅ End V), and the automorphisms of an object are the scalars λ. If a morphism (V, φ) → (V′, φ′) is an isomorphism ψ : V → V′ with φ′ = ψφψ⁻¹, the module's isomorphism attached to ψ goes from V′ to V, and the only one available is ψ⁻¹. So λ acts by λ⁻¹, which is weight −1. If a morphism is an isomorphism V′ → V, λ acts by λ, which is weight one. The same choice decides the sign in the class clause. Under the weight-one convention, T ↦ (E(T), canonical) is a band-preserving map from 𝒢 to the splitting gerbe of End(E), so the class is +[𝒢]; under the other convention the band is inverted and the class is −[𝒢]. That is why the clause can only say "±".

The smallest repair is to fix the convention in the tautological-module sentence, for instance "where a morphism (V, φ) → (V′, φ′) is an isomorphism V′ → V compatible with φ and φ′, and λ ∈ 𝔾_m acts as the scalar λ". Then add a Check on Mat_r over Spec k: λ acts by λ, and by λ⁻¹ with morphisms V → V′. Once the convention is fixed, "±" in the class clause may become the sign that convention gives.

## R02 (P2) — The route of §2.30, and its weight-zero descent, rest on étale descent of quasi-coherent modules, which none of the sections on its *Needs:* line provides

Without that input, weight-zero descent and the gluing of the values F(T) have no owner the schedule can see. The route (line 1439) says the values "glue by étale descent on X, along which quasi-coherence, finite presentation and local freeness descend"; weight-zero descent is that statement in weight 0. The *Needs:* line cites:

- §2.6a, whose own *Needs:* line names "quasi-coherent descent" only in words;
- AlgebraicModuliForArithmeticGeometry §§4.1, 4.2, 4.3 and 4.20, which cover gerbes, bandings, neutralisations and classes on an abstract site, and say nothing about modules;
- SchemeAndStackFoundations §2.22, which descends quasi-coherent *algebras*, citing its §1.1 for that.

The provider on `main` is SchemeAndStackFoundations §1.1, `qcoh_fpqc_descent`: quasi-coherent modules form a stack for the fpqc topology, and étale covers are fpqc. Add "SchemeAndStackFoundations §1.1" to the *Needs:* line of §2.30. The edge is already reached through §2.22, so the merge order does not change.

## C01 — Another open pull request adds a different §2.30 to this README

The open pull request #7685 (RankGapsOnThickCrosses) adds "### 2.30 Direct images of twisted modules" at the same place, the end of Layer 2, and the two heads conflict in this README. The second to merge renumbers its addition and its citations. The merge-order paragraph of this pull request puts #7685 first. In that case this section becomes §2.31, and the citations of it in TwistedBundlesAndHermitianPencilsPartIV must follow.

## C02 — The README's lists do not record what §2.30 takes

Layer 2's `### Dependencies` paragraph (line 1457) names SchemeAndStackFoundations §§0.8–9 and 2.22 and no section of AlgebraicModuliForArithmeticGeometry. `## Exact supplier contracts` does not name AlgebraicModuliForArithmeticGeometry at all (its SchemeAndStackFoundations entry is line 108). A reader of the contracts misses the new edges. A sentence at the end of each would fix it, for instance "Section 2.30 uses AlgebraicModuliForArithmeticGeometry §§4.1, 4.2, 4.3 and 4.20 and SchemeAndStackFoundations §§1.1 and 2.22."

## C03 — The endomorphism-algebra clause of §2.30 is stated for constant rank only, narrower than §2.6a and than the proof gives

§2.6a states the corresponding clause for a weight-one bundle whose rank is positive at every point. On X = Spec k ⊔ Spec k with the trivial gerbe, a weight-one module of rank 1 on one point and rank 2 on the other has End = k × Mat₂(k), an Azumaya algebra of degree (1, 2), and §2.30 says nothing about it. The route is unchanged in the general case. The clause would read: "of positive rank at every point descends to an Azumaya algebra whose degree is the rank (degree r when the rank is a constant r)". The consumers use only the constant case.

## C04 — Untouched text: the Lieblich entry of `## References` (line 3100) has the wrong title

The entry reads "Moduli of twisted sheaves" but links arXiv math/0511244. That paper is *Twisted sheaves and the period-index problem*, Compositio Math. 144 (2008), 1–31, and the locators of §2.6a (Lemmas 3.1.1.5–9, 3.1.3.1, 3.1.3.5) are its locators. A reader who searches for the title finds another paper. Correct the title and add the journal.

## C05 — Untouched text: the *Needs:* line of §2.6a (line 1020) cites a supplier by a shorthand

"AM Layer 4's gerbes" cannot be resolved to AlgebraicModuliForArithmeticGeometry by the tools, so that supplier edge is lost. "scheme fppf Kummer, quasi-coherent descent and Azumaya splitting gerbes" names further suppliers only in words. It would read "AlgebraicModuliForArithmeticGeometry Layer 4; SchemeAndStackFoundations §§1.1, 2.11 and 2.22", or the sections of Layer 4 actually used.

## N01 — §2.30 reuses §2.6a's proposed names

§2.30 writes `weightZero_descent` and `endomorphismAzumaya` (in parentheses, line 1439), the same names §2.6a gives in backticks to its μ_n statements. One name for two statements; distinct proposed names, or none, would avoid that.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 2.30 weight-w module (definition) | B𝔾_m over Spec k, w = 1 and 0 | w = 1: vector space, t acts by t; push-forward convention would give t⁻¹ | pullback convention fixed in the text | none |
| 2.30 tensor adds weights | weights 1 and 2 on B𝔾_m | t·t² = t³ on F⊗E | holds | none |
| 2.30 dual negates weight | weight w, rank 2 | inverse transpose of t^w·id is t^(−w)·id | holds | none |
| 2.30 Hom has weight w − v, quasi-coherent for F finitely presented | v = w = 1; v = 1, w = 0 | t^w∘φ∘t^(−v) = t^(w−v)φ: End weight 0, Hom(F, O) weight −1 = dual | holds | none |
| 2.30 Check 2 (Hom not quasi-coherent) | X = Spec k[t], F = ⊕_(i≥0) O | Γ(D(t)) = ∏k[t,t⁻¹] contains (t^(−i)); (∏k[t])[1/t] has bounded denominators | Check true, tests finite presentation | none |
| 2.30 weight-zero descent | B𝔾_m; gerbe of ℍ over Spec ℝ | weight 0 ↔ QCoh(X); local objects differ by units acting trivially in weight 0 | holds; descent input uncited | R02 |
| 2.30 End of weight-one, constant rank r, is Azumaya of degree r | gerbe of ℍ, r = 2; r = 1; X = ∅ | End ≅ ℍ, class 1/2 = −1/2; r = 1 forces [𝒢] = 0; empty case vacuous | holds | C03: ranks (1, 2) give k × Mat₂(k) |
| 2.30 tautological module has weight one | Spec k, A = Mat_r(k), object (k^r, id), scalar λ | morphisms V → V′: attached iso ψ⁻¹, λ acts by λ⁻¹ (weight −1); V′ → V: λ (weight 1) | depends on unfixed convention | R01 |
| 2.30 class of End(E) is ±[𝒢] | E weight one, T ↦ (E(T), can) | weight-one convention: band-preserving, +[𝒢]; other: band inverted, −[𝒢] | ± true; sign fixable | R01 |
| 2.30 pullback along maps of gerbes | band map t ↦ t^m | weight w pulls back to weight mw; text claims no weight | holds as stated | none |
| 2.30 Check 1 | ℙ¹, E = O ⊕ O(2) | End = O² ⊕ O(2) ⊕ O(−2): h⁰ = 1+1+3+0 = 5; Mat₂(O): 4 | true; tests local versus global | none |
| 2.30 Check 3 | rank 0 | module 0, End = 0, no positive degree | true | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §2.30 | §2.6a (own) | yes | yes | μ_n analogue whose route §2.30 follows |
| §2.30 | AlgebraicModuliForArithmeticGeometry §4.1 | yes, main | yes | `IsGerbe` on a site |
| §2.30 | AlgebraicModuliForArithmeticGeometry §4.2 | yes, main | yes | `AbelianBanding`, here 𝔾_m on X_ét |
| §2.30 | AlgebraicModuliForArithmeticGeometry §4.3 | yes, main | yes | neutralisation gives a band-preserving 𝒢|_U ≃ B𝔾_m |
| §2.30 | AlgebraicModuliForArithmeticGeometry §4.20 | yes, main | yes | `gerbeClass`, classification on arbitrary sites |
| §2.30 | SchemeAndStackFoundations §2.22 | yes, main | partly | splitting gerbe, 𝔾_m band, `toH2`; morphism direction unfixed (R01) |
| §2.30 route | étale descent of quasi-coherent modules (prose) | SchemeAndStackFoundations §1.1 exists, not cited | no cited provider | R02 |

- Filed text: none found.
- Record: merge base against head, 0 layers removed or retitled, 0 items removed; 10 lines added, none changed.
- Automatic checks: all passed at this head. Dependency check rerun: `depcheck: 93 roadmaps, 406 edges, 0 problem(s)`. Section check rerun: `sections: 0 finding(s) against aac8359da2ed (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration: `Suggested.lean` (unchanged by the change) elaborates with 7 `sorry` warnings only.
- Source: Lieblich, arXiv math/0511244v4, read at Definitions 3.1.1.1 and 3.1.1.6, Proposition 3.1.1.4, Lemmas 3.1.1.7, 3.1.1.8 and 3.1.1.11, Proposition 3.1.2.1 (pp. 5–8); venue from its arXiv record.
- Library and suppliers opened: Mathlib `RingTheory/Finiteness/Descent.lean`, Tau Ceti `AlgebraicGeometry/Descent/FiniteLocallyFree.lean`; SchemeAndStackFoundations §§1.1, 1.22 (fppf quasi-coherent modules on stacks, another site), 2.22 and 2.23a on main.
- Seeded sample: none of the 15 sampled targets falls in the changed or affected passages.
- Duplication: twisted modules on 𝔾_m-gerbes searched by object on main and the 459 open heads; stated nowhere else (PurityForFlatCohomology §7.10 mentions them in a route only).

Downstream use: twisted sheaves of constant rank on a 𝔾_m-gerbe on X_ét (PurityForFlatCohomology §7.16, TwistedBundlesAndHermitianPencilsPartIV §0.5(ii)), 7 clauses: gerbe → AlgebraicModuliForArithmeticGeometry §4.1; 𝔾_m band → §4.2 there; weight one → §2.30; locally free of constant rank → §2.30; End Azumaya of degree r → §2.30 and SchemeAndStackFoundations §2.22; tautological module of weight one → §2.30, convention unfixed (R01); class → AlgebraicModuliForArithmeticGeometry §4.20 and SchemeAndStackFoundations §2.22.

Overlap check: read HeightsRationalPointsAndObstructionsPartII, ArakelovGeometryAndAbelianHeightsPartII, ArithmeticDynamics and ArakelovGeometryAndAbelianHeights on main, and searched the open heads (HeightsRationalPointsAndObstructionsPartII, ArakelovGeometryAndAbelianHeights); nothing shared with §2.30. The open RankGapsOnThickCrosses pull request adds another §2.30 here (C01).

Source independence: changed passages only; 7 passages of §2.30 (definition, module data, Hom clause, descent route, Azumaya clause, tautological clause, Checks) compared with 1 source (Lieblich 2008, §§3.1.1–3.1.2), none shared; the change adds no locator; arrangement not compared (no layer added, removed or reordered).

Research link: §§2.6a–2.6d and 2.30 are the twisted-sheaf method behind Gabber's theorem Br = Br′ (Lieblich 2008, §3.1; de Jong, A result of Gabber), which the roadmap uses for Brauer–Manin evaluation; its headlines are Mordell–Weil, Faltings and the Brauer–Manin and descent comparisons. Rests on the README and on Lieblich §3.1, read.

Scope: mainstream mathematics — §2.30's twisted modules on 𝔾_m-gerbes, tensor and Hom weights and Azumaya endomorphism algebras are in Lieblich, Twisted sheaves and the period-index problem, Compositio Math. 144 (2008) 1–31, §3.1 (venue read from its arXiv journal reference), which the README cites; no source is the author's own.

## Filed text

Filed text: none found.

## Not verifiable

- de Jong, *A result of Gabber* (cited by §2.6a, not by the change): not opened, as no changed passage rests on it.
- Lieblich's published pagination: the arXiv version v4 was read; its section and theorem numbers match the locators of §2.6a.

## Source issues

- **Misprint** in Lieblich 2008 (arXiv math/0511244v4) at Proposition 3.1.2.1, sketch of proof, p. 8: the source says the patched sheaves give a locally free twisted sheaf of rank n; it should be rank r, the degree of the Azumaya algebra in that sentence; affects nothing.

## For the human reviewers

- none
