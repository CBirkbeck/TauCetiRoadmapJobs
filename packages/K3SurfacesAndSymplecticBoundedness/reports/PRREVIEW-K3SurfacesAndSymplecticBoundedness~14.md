# Review of K3SurfacesAndSymplecticBoundedness (pull request #5319 at 89f0f58)

**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of the 109 lines changed in the folder since `1784841`. The two new Lean headlines, Mukai's bound (§6.10) and tame M₂₃ containment (§6.11), say what the README says and what Mukai (0.3), (0.4), (0.6) and Dolgachev–Keum Theorem 4.7, Theorem 5.2 and Proposition 5.14 prove; the three new *In Tau Ceti:* lines name declarations that exist at the pin; the renamed AdicSpacesPartIII ids resolve. There are no findings, one small correction and one format note, neither blocking. Nothing is left for a human to decide.

## C01 — `Suggested.lean` keeps its own copies of `IsK3` and `differentialForms`, so the two new headlines mix the roadmap's predicate with Tau Ceti's symplectic subgroup

The module docstring now says that Tau Ceti's `IsK3` has "the five conditions of `IsK3` here", and the file imports `TauCeti.AlgebraicGeometry.K3Surface.Symplectic`, which brings Tau Ceti's `IsK3` and `differentialForms` into scope. The local definitions (the `def differentialForms` and `def IsK3` of Layer 1) have the same bodies: in a probe copy of the file, `(TauCeti.AlgebraicGeometry.isK3_iff f).symm` proves `IsK3 k f ↔ TauCeti.AlgebraicGeometry.IsK3 k f`. An implementer of `IsK3.mukaiMathieuBound` holds `hX : IsK3 k (X ↘ Spec (.of k))` in the local sense and `hG` in terms of `TauCeti.AlgebraicGeometry.symplecticAut`, whose lemmas (`IsK3.mem_symplecticAut_iff_of_ne_zero`, `IsK3.mapAut_pullback_mem_symplecticAut_iff`) take Tau Ceti's `IsK3`, so each use needs the conversion first. Stating the headlines on `TauCeti.AlgebraicGeometry.IsK3` and `TauCeti.AlgebraicGeometry.differentialForms`, and dropping the two local definitions, would remove the second copy; the statements do not change.

## N01 — Lines of a text extraction stand beside the printed locators

Not repaired from the previous report: the SporadicOrders contract (line 1434) still has "mukai (0.2), lines 59–63" and "mukai line 756", and the paragraph of §6.10 that this head extends (line 919) has "mukai lines 70, 76, 102; huybrechts lines 12268–12283". These resolve only in one extraction of each text; the printed locators beside them ((0.2), p.183; §3, p.201; Theorems (0.3), (0.6), Example (0.4), pp.184–185) suffice.

## Deferred findings

- D01 — stands

## Previous findings

- none: the previous report (of `1784841`) had no findings. Of its remarks: C01 repaired (the description's note now names #4396 and #4629, "the same rule applies to them"); C02 repaired (`IsK3.mukaiMathieuBound` and `IsK3.tameMathieuEmbedding` are stated, the two docstring bullets corrected); C03 repaired (§§1.1, 1.2, 5.1 carry *In Tau Ceti:* lines; the `sorry` restatement of `isK3_fieldExtension_iff` is gone); C04 is the deferred D01; N01 not repaired, written again above.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| `IsK3.mukaiMathieuBound` (§6.10) against mukai (0.3), (0.4), (0.6) | G trivial; orders of the eleven groups; non-closed k; orbit count convention | G=1: H=⊥, 24 orbits ≥ 5, 1 ≤ 960. Orders 168, 360, 120, 960, 384, 288, 192, 192, 72, 72, 48: max 960. Mukai counts orbits on all 24 letters; Lean on `Fin 24`. | Agrees; k non-closed reduces to k̄ by injective base change of automorphisms | none |
| `IsK3.tameMathieuEmbedding` (§6.11, first sentence) against dolgachev-keum Thm 4.7, Thm 5.2, Prop 5.14 | G trivial; p=2 (odd order); exceptional branch; meaning of tame | G=1: p∤1, H=⊥. Tame = order prime to p (dolgachev-keum line 549). Non-exceptional: ≥5 orbits (4.7); exceptional: contained in M₂₃ (5.14). No orbit count in Lean, as 4 orbits occur. | Agrees | none |
| M₂₃ carrier in both: image in `Equiv.Perm (Fin 24)` of the stabilizer of 0 in `TauCeti.Sporadic.M24` | order; choice of letter | 244823040/24 = 10200960 = 2⁷·3²·5·7·11·23; `M24` transitive at the pin, so every letter gives a conjugate; the map is `Subgroup.subtype`, injective | The stabilizer of SporadicOrders §1.3 | none |
| Docstring: Tau Ceti's `IsK3` has the five conditions of `IsK3` here; §1.2 proved at the pin | probe copy of the file | `(TauCeti.AlgebraicGeometry.isK3_iff f).symm : IsK3 k f ↔ TauCeti.AlgebraicGeometry.IsK3 k f` elaborates; `isK3_fieldExtension_iff` in `K3Surface/BaseChange.lean` has the dropped statement | True | C01 |
| *In Tau Ceti:* lines of §§1.1, 1.2, 5.1 and the `symplecticAut` contract | 20 names at pin `f98bd9c` | all 20 found: `K3Surface/Basic.lean`, `K3Surface/BaseChange.lean`, `K3Surface/Symplectic.lean`, `Modules/Differentials/Forms/Basic.lean`, `Forms/Pullback.lean`; `symplecticAut` is the kernel of `differentialFormsRepresentation R X 2`, as the contract says | Names and description correct | none |

The rows for untouched statements stand as in the previous review, of `1784841`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §2.7 | AdicSpacesPartIII F0.6, F0.8, R2.1 | yes, on main | yes: F0.6 holds the formal-scheme carrier comparison and coherent modules as inverse systems; R2.1 the flatness criterion modulo powers of an ideal | ids as renumbered on main |
| Layer 2 Dependencies | AdicSpacesPartIII F0.6, F0.8, R2.1 | yes | yes | — |
| §6.7d | AdicSpacesPartIII F0.6, F0.8 | yes | yes | — |
| Layer 6 Dependencies | AdicSpacesPartIII F0.6, R2.1; SporadicOrders §1.3 | yes | yes | — |
| Scope and ownership; From SchemeAndStackFoundations; From AdicSpacesPartIII | AdicSpacesPartIII F0.6, F0.8, R2.1 | yes | yes: the target names the contract quotes are in those sections | — |
| From Tau Ceti (`symplecticAut`) | SporadicOrders (contract below it) | yes | yes: `TauCeti.Sporadic.M24` | — |
| §1.1 | AlgebraicVectorBundles L0C | yes, on main (L0C is its Layer 3) | yes: exterior powers, the determinant and their pullback comparison, which the definition of the differential forms and the field-pullback bullet use | unchanged *Needs:* line; the section gains only its *In Tau Ceti:* line |
| §1.1 | SchemeAndStackFoundations §2.20 | yes, on main | yes: `relativeDualizingModule_smooth` (ω ≅ ∧^d Ω for smooth f) is the identification of the dualizing line with det Ω¹; `cm_serre_duality` is there too | — |
| §1.2 | SchemeAndStackFoundations §0.11 | yes, on main | yes: `field_extension_descent`; proper and smooth descend along a field extension | geometric integrality over an extension is Mathlib's definition, not this section |
| §1.2 | SchemeAndStackFoundations §1.1 | yes, on main | yes: fpqc descent of quasi-coherent modules, objects and morphisms, used for triviality of the determinant line | — |
| §1.2 | JacobianChallenge Layer C | yes, on main | yes: C.2 flat base change, whose Check is the case of a field extension K/k with X proper and F coherent | — |
| §1.2 | AlgebraicVectorBundles L0C | yes, on main | yes: pullback of exterior powers and of the determinant | — |
| §2.7 | SchemeAndStackFoundations §§4.1 and 4.10 | yes, on main | yes: §4.1 thickenings and the lifting criterion; §4.10 `grothendieck_existence` and its full faithfulness for A Noetherian adic and X proper, here A = R a complete DVR | — |
| §2.7 | AdicSpacesPartIII R2.9 | yes, on main | yes: the smooth-formal-scheme target (smooth iff flat with smooth reduction, iff every reduction is smooth) is the smoothness comparison the route uses | citation untouched by the change |
| §5.1 | JacobianChallenge Layer C | yes, on main | yes: C.2 flat base change gives H⁰(X_K, ω) = H⁰(X, ω) ⊗ K, used for invariance of the predicate under field extension | unchanged *Needs:* line |
| §5.1 | AlgebraicVectorBundles L0C | yes, on main | yes: pullback of the determinant of the differentials along an automorphism and along a field extension | — |
| §6.7d | SchemeAndStackFoundations §§4.1–4.6 and §4.10 | yes, on main | yes: §4.2–4.5 the Artinian category, deformation functors, hulls and obstruction theories; §4.6 `deformations_of_smooth_schemes` (torsor under H¹(T_X) ⊗ I) and the invertible-sheaf obstruction in H²(O) ⊗ I; §4.10 algebraization | the equivariant refinement is the contract of D01, not these sections |
| §6.7d | AdicSpacesPartIII R2.9 | yes, on main | yes, as for §2.7 | — |
| §6.7d | CrystallineCohomology CR.7.3 | yes, on main | yes: relative crystalline cohomology with its Gauss–Manin connection; the derivative of the Chern class is asked of the separate contract, as the README says | — |
| §6.7d (the Picard rank target under it) | K3Surfaces K1–K2 | yes, on main (its Layers 1 and 2) | yes: Layer 1 §1.1 has the exponential sequence and the Picard comparison that make a rational (1,1) subspace algebraic; Layer 2 §2.1 the integral cup lattice | — |
| §6.10 | SchemeAndStackFoundations §0.9 | yes, on main | yes: `spreading_out_models` and `exists_model`, used to descend X and the finite action to a finitely generated field | — |
| §6.10 | SporadicOrders §1.3 | yes, at this head | yes: the stabilizer of a letter in `M24`, of order 10200960, with its fixed-letter table | the Lean carrier is this stabilizer at x = 0 |
| §6.10 | McKaySkewGroup Layer 0 | yes, on main | yes: §0.2 `finite_subgroup_SL2_classification` and conjugacy of isomorphic finite subgroups of SL₂(ℂ) | — |
| §6.11 | SporadicOrders §1.3 | yes, at this head | yes: the same stabilizer and its order, which is the bound 10200960 | — |

- Source locators checked against the text: 6 (mukai (0.3), (0.4), (0.6), printed pp.184–185; dolgachev-keum Theorem 4.7, Theorem 5.2, Proposition 5.14). Of the seeded sample, §6.10 lies in a changed passage and was checked; §2.7 and §6.7d change only by the supplier ids above.
- Library declarations opened at the pin (Tau Ceti `f98bd9c3c208db35fc8f57a4d28b8c152fb83008`): 20 named in the README's new lines, plus `TauCeti.Sporadic.M24`.
- Cross-roadmap citations resolved: 24 rows above; AdicSpacesPartIII is unchanged by this pull request and the head's text of those citations is main's.
- Elaboration: `lake env lean` on `Suggested.lean` gives 14 `sorry` warnings and nothing else. One-tactic probe of the two new theorems (`simp`, `rfl`, `infer_instance`, `aesop`): none closes. `#check @` of both: all binders present (`[CharZero k]`, `[IsAlgClosed k]`, `[Finite ↥G]`, `hG`, `htame`).
- Dependency check output: `depcheck: 28 roadmaps, 134 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed on the folder; notes only on the bare `import Mathlib` (not raised) and the twenty inherited gaps (D01).
- Changes outside the folder: none beyond the nine folders named as the pull request's own (14 files in all: ten READMEs and four `Suggested.lean`).
- Description against the head: the note on this roadmap matches (two headlines added, one restatement dropped, *In Tau Ceti:* lines on §§1.1, 1.2, 5.1, `symplecticAut` among the Tau Ceti contracts, 20 gap declarations kept); nothing contradicted or left out.

Overlap check: read K3Surfaces, EllipticSurfacesAndUniruledness, EnriquesSurfaces (main); none states Mukai's bound, a tame M₂₃ containment or a Mathieu permutation model; the stabilizer is owned by SporadicOrders §1.3, the M₂₄ model and `symplecticAut` by Tau Ceti; nothing shared.

Source independence: changed passages only; 4 passages compared with 2 sources (the two new README sentences and the two new docstrings, with mukai and dolgachev-keum), none shared; largest share huybrechts, as on main; no layer added, removed or reordered, so the arrangement was not compared.

Research link: Layers 5–6 state the bounds on finite symplectic groups of K3 surfaces of Mukai (1988) in characteristic zero and Dolgachev–Keum (2004) in positive characteristic, with Keum (2012) on orders of automorphisms; Layers 7–8 follow the polarized moduli of Rizov (2005). Rests on the README Summary and References and on mukai (0.3), dolgachev-keum Theorem 4.7.

## Not verifiable

- none

Automatic checks set aside as false positives: a rerun of the check on changes outside the folder flags the README or Lean file of BelyiMaps, DGAInfinity, DirectSummandsAndBigCohenMacaulay, ProfiniteCohomologyPartII, QWittVectors and SporadicOrders as not being supplier additions; these folders are the pull request's own and each has its own review.

## Source issues

- none

## For the human reviewers

- none
