# Review of AlgebraicModuliForArithmeticGeometry (pull request #5289 at 438a971)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 19 changed lines since `e63e000`. The new §7.10.3 (statement, route, three Checks, *Needs:* line) was checked against Ekedahl–Hyland–Shepherd-Barron, Proposition 4.2 and its proof, and against every section it cites, and the three added list lines against the consumer at this head. The statement and its three Checks hold, but the route rests on three inputs that are not supplied as written: the bound on the number of relations of the hull, which the cited SchemeAndStackFoundations §4.5 explicitly leaves out of its scope (R01); a "formal Brauer functor" that, under the name's standard meaning, does not vanish on the section's own supersingular Enriques example (R02); and the ℓ-adic b₁ together with dim Pic = b₁/2, which nothing cited provides (R03). Changes are needed; there are also two small corrections and two format notes (one on untouched text), none blocking, and nothing is left for a human to decide.

## R01 (P2) — The presentation of the hull by h¹(O) variables and h²(O) relations is cited to SchemeAndStackFoundations §§4.4–4.6, and §4.5 says that bounds on relations in a hull are outside its scope

Flatness along the zero section is the core of the route, and it needs the completed local ring of Pic at 0 to be cut out of a power series ring over the base by at most h²(O) equations. Without that bound the dimension count over k proves nothing, and an implementer finds no statement to apply. The route (line 9461) says the hull "is a power series ring over the base in h¹(O) variables modulo h²(O) relations", and the *Needs:* line (9463) gives SchemeAndStackFoundations §§4.4–4.6 for it. On `main`, §4.4 has Schlessinger's theorems and no bound on relations. §4.6 gives the obstruction class in H²(X,O)⊗I for an invertible sheaf on a deformation of a smooth proper k-scheme. §4.5 defines an obstruction theory on one-dimensional kernels only, and says (its line 6937) that bounds on relations in a hull are outside its scope. The bound needs obstructions on every kernel killed by the maximal ideal: the extension that tests all the relations at once has a kernel whose dimension is the number of relations (DeformationAndDerivedPatchingAlgebra §2.4).

The smallest repair adds two citations. DeformationAndDerivedPatchingAlgebra §2.5 ("Bounding equations of a hull", on `main`) proves r ≤ dim V for a hull with a complete obstruction space V. This roadmap's §7.3 `picard_infinitesimal_lifting` gives the obstruction in H²(X₀,O)⊗I for every kernel killed by the maximal ideal, and also for algebraic spaces (SchemeAndStackFoundations §4.6 covers schemes only). Add both to the Layer 7 Dependencies sentence as well (line 9477). I added the first citation to a copy of the README, and the dependency check still reports no problem (127 edges).

## R02 (P2) — The route calls `R²f_*Ĝ_m` "the formal Brauer functor" and says the condition makes it vanish on the closed fibre; for Artin–Mazur's formal Brauer group this is false whenever h²(O) > 0, as on the section's own supersingular Enriques surface

The route says "These two formal-Brauer steps are part of this target", so an implementer has to prove them, and the name points them at the wrong object. The formal Brauer functor is Artin–Mazur's, and the repository uses the name in that sense: K3SurfacesAndSymplecticBoundedness asks CrystallineCohomology for "Artin–Mazur prorepresentability of the formal Brauer functor" (its line 1389). Take X over k and A = k[ε]. The unit sequence 1 → 1+εO_X → O*_{X_A} → O*_X → 1 splits along the projection X_A → X, and 1+εO_X ≅ O_X. So Φ²(k[ε]) = ker(H²(X_A, G_m) → H²(X, G_m)) = H²(X, O_X). For the α₂-surface of the third Check this is k, not 0. More generally it is nonzero on every fibre with h²(O) > 0, and those are exactly the fibres where the step is needed. The step in the source (Ekedahl–Hyland–Shepherd-Barron, proof of Proposition 4.2, p. 32) is about a different sheaf: the fppf higher direct image on R-schemes. In its Leray spectral sequence, the term H¹_fppf(Spec k[ε], Piĉ) = H¹_fppf(Spec k[ε], α₂) = k[ε]/{a² : a ∈ k[ε]} ≅ k can carry this class. That is how the fppf sheaf can vanish where Φ² does not.

Repair in line 9461. Write "the fppf sheaf R²f_*Ĝ_m on R-schemes" for "the formal Brauer functor `R²f_*Ĝ_m`". Add that this sheaf differs from Artin–Mazur's formal Brauer group, whose tangent space is H²(O), when Pic is not smooth. Then say what its vanishing on the closed fibre rests on in the source: the condition read in Witt vector cohomology, namely that H²(X_k, WO) has finite length and H³(X_k, WO) has no V-torsion (Ekedahl–Hyland–Shepherd-Barron, proof of Proposition 4.2, p. 31).

## R03 (P2) — The hypothesis uses the ℓ-adic b₁ and the route needs dim Pic_{X_k} = b₁/2, and no cited section supplies either

The complete-intersection count and the characteristic-zero step both turn on "Over k the Picard scheme has dimension b₁/2" (line 9461). Proving that needs Kummer theory on X_k, the fact that Pic⁰_red is an abelian variety, and finite generation of the Néron–Severi group. The statement itself (line 9459) needs ℓ-adic cohomology of a smooth proper algebraic space. The *Needs:* line names §7.6.1, §7.9 and SchemeAndStackFoundations §§0.9 and 4.4–4.6. This README mentions ℓ-adic cohomology nowhere else. On `main`, the comparison of H¹ with the Tate module of Pic is stated only for curves (ModularCurvesPartII `jacobianTateModule_kummer`). So an implementer has no provider for the one input the count depends on.

The smallest repair states the hypothesis with this roadmap's own objects: every geometric fibre satisfies `dim Pic_{X_s̄} = h¹(X_s̄,O) − h²(X_s̄,O)`, the dimension of its neutral component (§7.9). A further sentence would say that this is the condition `b₁ = 2(h¹ − h²)` for any consumer that has b₁ = 2 dim Pic. The characteristic-zero sentence would then read: Pic_{X_k} is smooth (GroupSchemesOverABase §4.5, `smooth_of_charZero`), so its dimension is h¹(O), and the hypothesis gives h²(O) = 0. The Enriques consumer gets dim Pic = 0 from its §0.2, where Pic^τ has length two. Alternatively, keep b₁ and cite an owner of b₁ = 2 dim Pic for smooth proper spaces over an algebraically closed field; no roadmap on `main` states it beyond curves.

## C01 — The *Needs:* line cites SchemeAndStackFoundations §0.9 for "the reduction to Noetherian local bases", which this statement does not need and §0.9 does not give

S is already locally Noetherian. The reduction the route makes ("Flatness may be tested over local Artinian bases with algebraically closed residue field") goes to the Artinian quotients of the local rings of S, after a flat local extension with algebraically closed residue field. That is the local criterion of flatness. §0.9 covers limits of schemes, Noetherian approximation and spreading out (line 9463). Would you name the local flatness criterion and where it is stated in place of §0.9?

## C02 — The relative Pic^τ is defined through "a nonzero multiple", and ComplexComparisonPartII already defines it and proves the openness this section assumes

The phrase "has a nonzero multiple in the neutral component" (line 9459) can be read as asking for a multiple that is a nonzero class, which would exclude the zero class. The intended reading is that n·ξ lies in Pic⁰ for some integer n ≥ 1. ComplexComparisonPartII `picardTorsionComponent` (on `main`) defines the same subfunctor with "a positive multiple". It proves the subfunctor open and closed for families that are Zariski-locally projective and flat with geometrically integral fibres over a locally Noetherian base. Writing "positive multiple" and pointing there as a case where the openness hypothesis holds would tell a reader when the quotient clause applies.

## N01 — Another open pull request (#4856) adds a different unit under the id §7.10.3 at the end of Layer 7; the second to merge renumbers its addition and its citations. The description already says so.

## N02 — Untouched text: README.md, §7.6a, line 9333: Mathlib `AlgebraicGeometry.Scheme.Pullback` is a namespace (`Mathlib/AlgebraicGeometry/PullbackCarrier.lean`), not a declaration; "Mathlib's fibre products of schemes (`Mathlib/AlgebraicGeometry/Pullbacks.lean`)" would say what is used.

## Questions for the author

- The statement allows X to be an algebraic space. The source's proof takes its two formal-Brauer inputs from Raynaud (1979, 2.7.5.3) and Ekedahl (1985, Proposition 8.1). Do those inputs cover a closed fibre that is an algebraic space and not a scheme? If not, should the statement assume schematic fibres, which hold in the Enriques consumer? I could not read either text.

## Previous review

The previous review of this folder read another pull request's additions: a §7.10.3 on rational points of smooth charts and a §7.10.4 on decent spaces.
- C01 there (where §7.10.4 belongs) does not apply: this head has no §7.10.4.
- N01 there (line 9333) is not repaired. It is untouched and unaffected, and is carried above as N02.

## Verified sound

| Statement | Instances tried | Values computed | Result; change |
| --- | --- | --- | --- |
| §7.10.3 flatness, curves | constant genus-g curve over `k[ε]` | b₁=2g=2(g−0); hull `R[[t₁..t_g]]` with no relation; Pic smooth | Holds; none |
| §7.10.3 flatness, relative dimension 0 | `O_S≅f_*O_X` universally forces X=S | b₁=h¹=h²=0; `Pic_{S/S}=S`, flat | Holds; none |
| §7.10.3 flatness at 0, α₂-Enriques | hull `R[[t]]/(f)`, (h¹,h²)=(1,1) | closed fibre `k[t]/(t²)`, dimension 0=1−1; t² regular in `k[[t]]`, so R-flat given ≤1 relation | Needs the bound; R01 |
| Relation bound | SSF §4.5 (line 6937); DDPA §§2.4–2.5 | §4.5: one-dimensional kernels, bound excluded; test-extension kernel has dimension r; DDPA §2.5: r ≤ dim V | Not supplied as cited; R01 |
| Formal-Brauer step | α₂-Enriques, A=`k[ε]` | Artin–Mazur Φ²(k[ε])=H²(O)=k≠0; fppf `H¹(k[ε],α₂)=k[ε]/{a²}=k[ε]/k≅k` | Name picks wrong object; R02 |
| Characteristic-zero step | abelian surface over ℂ; any characteristic-0 fibre | b₁=4 vs 2(2−1)=2: excluded; Hodge b₁=2h¹, so condition ⇔ h²=0 | True; provider missing, R03 |
| dim Pic = b₁/2 | Enriques (Pic^τ length 2); genus-g curve | 0=0/2; g=2g/2 | True; unowned, R03 |
| Quotient clause | X=P¹_k; classical Enriques | ℤ/0=ℤ étale; Pic/(ℤ/2)≅ℤ¹⁰ étale; geometric fibre Pic(X)/Pic^τ(X) | Holds; none |
| Quotient: flat and unramified ⇒ étale | Pic^τ open, `Pic→Q` a Pic^τ-torsor | Q flat, lfp (fppf-local on source); fibres G/H with H open, unramified | Holds; none |
| Pic^τ definition | ξ=0; ξ of order 2 in Pic⁰ | integer reading: 1·0∈Pic⁰; "nonzero class" reading excludes 0 | Wording; C02 |
| Check 1 | genus g; g=0 | b₁=2g, h¹=g, h²=0; P¹: Pic=ℤ, Pic⁰=0, quotient ℤ | True; none |
| Check 2 | K3 over `ℂ[ε]`, L not extending | R/εR=ℂ ⇒ R∈{ℂ[ε],ℂ}; no ℂ[ε]-point ⇒ R=ℂ; `Tor₁(ℂ,ℂ)=ℂ≠0`; b₁=0≠−2 | True; none |
| Check 3 | α₂-Enriques, characteristic 2 | b₁=0=2(1−1); Pic^τ=α₂ nonreduced; flat over k, not smooth | True; none |
| Statement vs source | EHS12 Prop. 4.2, pp. 31–32 | source: smooth proper, h²=h¹−b₁/2 ⇒ Pic flat; projective ⇒ quotient locally constant; proof: open Pic^τ ⇒ étale quotient | Matches, openness assumed; none |
| §0.9 citation | SSF §0.9 on `main` | limits, Noetherian approximation, spreading out; no local flatness criterion | Mis-cited; C01 |
| Layer 7 Dependencies sentence (9477) | against the *Needs:* line | names SSF §§4.4–4.6; §0.9 already in the list | True; follows R01 |
| Downstream consumers sentence (10235) | Enriques at this head | §2.3 (lines 621, 623, 631) and §8.2 (1754, 1756) cite §7.10.3 for flatness and the quotient | True; none |
| Reference line (10455) | EHS12 text | arXiv 1210.0342v1, footer "Version: 7, Febr 25, 2018"; Prop. 4.2 on printed pp. 31–32 | True; none |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §7.10.3 | SchemeAndStackFoundations §4.4 | yes, on `main` (unchanged here) | partly: hulls, Schlessinger, prorepresentability; no bound on relations | R01 |
| §7.10.3 | SchemeAndStackFoundations §4.5 | yes, on `main` | no: one-dimensional kernels; bounds on relations declared out of scope | R01 |
| §7.10.3 | SchemeAndStackFoundations §4.6 | yes, on `main` | partly: obstruction in H²(X,O)⊗I for invertible sheaves on smooth proper k-schemes; spaces are this roadmap's §7.3 | R01 |
| §7.10.3 | SchemeAndStackFoundations §0.9 | yes, on `main` | no: limits and Noetherian approximation, not the reduction to Artinian bases | C01 |
| §7.10.3 | §7.6.1 (this roadmap) | yes | yes: relative Picard sheaf of `f:X→B` for spaces, fppf | |
| §7.10.3 | §7.9 (this roadmap) | yes | yes: neutral component of a quasi-separated group space lft over a field | |
| Layer 7 Dependencies (9477) | SchemeAndStackFoundations §§4.4–4.6 | yes | as above | R01 |

- **Changed passages:** §7.10.3 (lines 9457–9469), the sentence appended to the Layer 7 Dependencies (9477), the sentence appended to Downstream consumers (10235), and one reference line (10455). `Suggested.lean` is unchanged since `e63e000`.
- **Seeded sample and locators:** none of the fifteen sampled targets lies in the changed or affected passages, and the README flags no locator as unverified. One source locator was checked against the text: EHS12, Proposition 4.2 and proof, printed pp. 31–32 (EHS12 lines 1369–1398). Corollary 4.3 (lines 1401–1408) was read for the consumer's use.
- **Library at the pins:** `AlgebraicGeometry.Scheme.Pullback` is a namespace (`Mathlib/AlgebraicGeometry/PullbackCarrier.lean`). There is no local flatness criterion under `Mathlib/RingTheory/Flat`. Tau Ceti `AlgebraicGeometry/PicardFunctor` has no Picard flatness and no formal Brauer group.
- **Cross-roadmap citations resolved:**
  - SchemeAndStackFoundations §§0.9, 4.4–4.6 (main = this head).
  - DeformationAndDerivedPatchingAlgebra §§2.2–2.5.
  - ComplexComparisonPartII `picardTorsionComponent`.
  - K3SurfacesAndSymplecticBoundedness, the formal Brauer contract.
  - GroupSchemesOverABase §4.5 `smooth_of_charZero`.
  - AlgebraicModuliForArithmeticGeometryPartII §§2.1–2.5.
  - EnriquesSurfacesAndIntegralNonexistence §§0.2, 2.3, 8.2 and its supplier contract at this head.
- **Automatic checks and elaboration:** every check passed; the only note is on `import Mathlib`, a matter of form. The dependency check prints `depcheck: 28 roadmaps, 126 edges, 0 problem(s)`, with no UPWARD or CYCLE line. With a citation of DeformationAndDerivedPatchingAlgebra §2.5 added to a copy of the README it prints `127 edges, 0 problem(s)`. `Suggested.lean` elaborates with five `sorry` warnings (lines 48, 73, 87, 119, 131) and nothing else.
- **Record:** against the merge base, no heading is removed and one is added (§7.10.3, after §7.10.2, the layer's last unit). All 9 layers keep their ids and titles. No old line changes except by a sentence at its end (lines 9477 and 10235). No Lean declaration is added or removed, and the new section carries no record line. §7.10.3 is not a headline and needs algebraic spaces beyond the pins, so nothing is owed in `Suggested.lean`.
- **Downstream use:** EnriquesSurfacesAndIntegralNonexistence §2.3 (Picard flatness of an Enriques family on Artinian tests, then the étale quotient Num), 6 clauses:
  - smooth proper family → its §§2.1–2.2;
  - universal functions and Pic algebraic and lfp → ComplexComparisonPartII C3.2d.2;
  - the condition → its §0.3 with WeilConjectures §7.12 for b₁; the dim Pic = b₁/2 step inside §7.10.3 has no provider (R03);
  - flatness at 0 → §7.10.3 route; relation bound not supplied (R01);
  - translation to other points → the formal-Brauer step (R02);
  - openness of Pic^τ → its own §2.3 (EHS12 Corollary 4.3).

Overlap check: read SchemeAndStackFoundations, FunctorOfPoints, FunctionFieldArithmeticPartII, ResolutionOfSingularitiesCharacteristicZero, AlgebraicModuliForArithmeticGeometryPartII, ComplexComparisonPartII and DeformationAndDerivedPatchingAlgebra on `main`. None of them states Picard flatness under the Betti condition. Two objects are shared:
- the relative Pic^τ subfunctor, owned by ComplexComparisonPartII (`picardTorsionComponent`; C02);
- the bound on the relations of a hull, owned by DeformationAndDerivedPatchingAlgebra §2.5 (R01).

The index of open heads has only these same texts for hull relation bounds, formal Brauer groups and the Betti condition, plus this pull request's own folders. Another open pull request adds a different §7.10.3 to this layer (N01). No open pull request drops an id this roadmap cites.

Source independence: changed passages only. 8 passages (the statement, five sentences of the route and the three Checks) were compared with 1 source, EHS12 Proposition 4.2 and its proof (lines 1369–1398). Nothing is shared beyond what the mathematics forces: the longest common run is "group scheme … over a field is a local complete intersection", seven words. EHS12 has the largest share of the change's locators, 1 of 1. The arrangement was not compared, since no layer is added, removed or reordered.

Research link: §7.10.3 is Proposition 4.2 of Ekedahl–Hyland–Shepherd-Barron (arXiv 1210.0342, 2012), which they apply to families of Enriques surfaces in Corollary 4.3 (flat Pic^τ of order two, locally constant Num, effective formal deformations). EnriquesSurfacesAndIntegralNonexistence §§2.3 and 8.2 use it toward the non-liftability of supersingular Enriques surfaces to W₂. This rests on the README and the EHS12 text.

## Not verifiable

- Raynaud (1979), 2.7.5.3, and Ekedahl (1985), Proposition 8.1: the two inputs of the formal-Brauer steps in EHS12's proof. The README does not cite them, they are not in the sources cache, and they were not opened (the question above).

## Source issues

- none

## For the human reviewers

- none
