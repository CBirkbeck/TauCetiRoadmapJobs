# Review of ReductiveGroupsPartII (pull request #3027 at 382c87f)

**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of the 72 lines changed since `61d121e` found no finding. Both small corrections of the previous review are repaired (the spanning lattice is now `Submodule.IsFullLattice`, and RG2.3.5a cites ReductiveGroups §9D.1 for both fibres without a characteristic restriction), and every renumbered citation of AdelicAlgebraicGroups, ChevalleyGroups, ModularCurves and LocalFieldsRamification resolves at this head to a section that states what is used. One small correction and two format notes remain, none blocking: the description does not say that four statements of the Lean file are restated. One point is left to a human: Tits's Corvallis article could not be read from a legal copy.

## C01 — The description does not say that four statements of `Suggested.lean` are restated

Against `main` this pull request changes four declarations of `TauCetiRoadmap/ReductiveGroupsPartII/Suggested.lean`: `lang_surjective` and `lang_proAlgebraic_surjective` take `[Finite F]` and `Nat.card F` in place of `[Fintype F]` and `Fintype.card F`, and `modularCharacter_eq_adjointModulus` and `modularCharacter_eq_one` take `[MeasurableSpace _] [BorelSpace _]` as instance binders in place of a `letI … := borel _`. The description names only §RG2.3.5a (b) for this roadmap, so a reader of it does not learn that the Lean file changes at all. The statements keep their meaning (`Nat.card 𝔽_q = q`; `BorelSpace` forces the σ-algebra to be the Borel one).

One sentence would do: "ReductiveGroupsPartII: Lang's theorem is stated over `[Finite F]`, and the two Haar statements take the Borel σ-algebra as instance binders; no statement changes its meaning."

## N01 — A proposed name in the split-case route of RG2.3.5a is in code font

Line 4458 writes `SmoothModel.generalLinear_isReductive` in code font, but neither `Suggested.lean` nor the pinned libraries declare it. Italicise it, as the README does for *SmoothModel.IsReductive.hasConnectedFibres*, or write "the reductivity of the standard `GL_n` model (RG2.3.1)". (Line 3491 of RG2.3.1 has the same name in the same font.)

## N02 — Other open pull requests add a ReductiveGroups §9D.1 as well

Three open revisions of ReductiveGroups add a section under the id 9D.1 that RG2.3.5a and the scope clause cite: the second to merge renumbers its addition and its citations.

## Previous findings

- The previous review (of `61d121e`) raised no finding. Its remarks:
- C01 (`Submodule.IsLattice` is not the spanning notion) — repaired: lines 4421 and 4478 read "Mathlib `Submodule.IsFullLattice`".
- C02 (§9D.1 cited as a characteristic-not-two statement) — repaired: "connected reductive in every characteristic by ReductiveGroups §9D.1, `κ′/κ` being a separable quadratic field extension"; the scope clause drops "in characteristic other than two".
- N01 (proposed name in code font) — not repaired: line 4458 still reads "(*reductive-model*, `SmoothModel.generalLinear_isReductive`)"; written again as N01.
- N02 (other adders of ReductiveGroups §9D.1) — not repaired, and not the author's to repair alone: three open revisions still add that id; written again as N02.
- The former question on the description is answered by reading it in full, and is now C01. The question on Tits 1.15 and 3.11 stands under `## Not verifiable`.

## Verified sound

| Statement | Instances tried | Values computed (roadmap / independent) | Result | Change |
|---|---|---|---|---|
| RG2.3.5a, lattice gloss (changed) | `Λ = 0`, `V ≠ 0`; `Λ = O′` | prose: `0` is no lattice; `Submodule.IsFullLattice` needs `span = ⊤`: fails for `0`, holds for `O′` | agrees | none |
| RG2.3.5a (b), generic fibre by §9D.1 (changed) | `ℚ_3(i)/ℚ_3`; `ℚ_2(ζ_3)/ℚ_2`, `n = 1` | §9D.1: any field, separable quadratic; both are; `U(1)` = norm-one torus, connected reductive | agrees | none |
| RG2.3.5a (b), special fibre by §9D.1 (changed) | `κ = 𝔽_3`, `κ′ = 𝔽_9`; `κ = 𝔽_2`, `κ′ = 𝔽_4`; ramified `ℚ_3(√−3)` as control | `U_1`: `(9−1)/(3−1) = 4` and `(4−1)/(2−1) = 3` points, tori; ramified: `κ′ = κ`, no quadratic extension, §9D.1 not applicable, as the Check says | agrees | none |
| `WeilRestriction.functor_isCorepresentable` (its *Needs* changed) | `k′ = k × k`, `A′ = k′[X]`; `k′ = 0` | `Hom_{k′}(k′[X], R × R) = R² = Hom_k(k[Y_1, Y_2], R)`; `k′ = 0`: one point `= Hom_k(k, R)` | representable in both | none |
| `Steinberg.h1_vanishes` (its *Needs* changed) | `𝔾_m`; `PGL_n` | `H¹(Gal, L^×) = 0` (Hilbert 90); `H¹(PGL_n)` injects into `Br(K)[n] = 0`, residue field algebraically closed | agrees | none |

The rows of the previous review for untouched statements stand as in the previous review, of `61d121e`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| RG2.0 opening | AdelicAlgebraicGroups Layers 0–1 | yes, "Layer 0: restricted products of Haar measures", "Layer 1: adelic points of algebraic groups" | yes: Layer 1 uses the point topology, integral points and congruence subgroups | none |
| RG2.0a opening | AdelicAlgebraicGroups Layer 1 | yes; §1.4 "Restriction of scalars and concrete groups" | yes | none |
| RG2.0a *weil-restriction-representable* | ModularCurves layer 0.6 | yes, "0.6 Hom-schemes and closed loci"; its table maps the former 0F to 0.6 | yes: Hom-schemes along a finite locally free map | line 702 keeps "0F", which the table resolves |
| RG2.1 Steinberg vanishing; RG2.3 unramified descent; RG2.3 *Dependencies*; quasi-tame tori | LocalFieldsRamification, tame ramification under its *Exact supplier contracts* | yes: `TauCeti.IsTamelyRamified` under *Valuations and `e`, `f`*, tame files under *Ramified extensions* | yes; `TauCeti.IsTamelyRamified` is at the pin in TauCeti/NumberTheory/LocalField/RamificationIndex.lean | none |
| RG2.1 valued root datum | ChevalleyGroups §3.3 / The Weyl group | yes | yes: `N(k)/T(k) ≅ W`, `n_α ↦ s_α` | none |
| RG2.3.1 root-group products | ChevalleyGroups §3.2 / The unipotent radical and Borel subgroup | yes | yes: unique ordered product over the positive roots | none |
| RG2.5 dual group | ChevalleyGroups §2.4 / Root subgroups for every root | yes | yes: `x_α` a closed immersion `𝔾ₐ → G_D` | none |
| RG2.5 dual group | ChevalleyGroups §2.5 / The torus | yes | yes: closed immersion of `T_D`, points `Hom(Λ(D), Aˣ)` | none |
| RG2.5 dual group | ChevalleyGroups §2.6 / The pinning equation | yes | yes: `t x_α(u) t⁻¹ = x_α(α(t)u)` for every root | the head corrects the section cited (formerly "The torus") |
| RG2.5 dual group | ChevalleyGroups §4.3 / Fibres and Generality | yes; "Generality" is its Convention 8 | yes: smooth with geometrically connected fibres | none |
| RG2.3.5a | ReductiveGroups §9D.1 | yes, "9D.1 Unitary groups of Hermitian spaces" | yes: `U(V)` connected reductive for a separable quadratic field extension of any field | none |
| RG2.3.5a | AdelicAlgebraicGroups §1.1, *Reductive models outside finitely many places*, *Uniqueness of integral models up to enlarging `S`* | yes, both in "1.1 Affine points and integral models" | yes | pointer only |
| RG2.4 Iwasawa, integral form | AdelicAlgebraicGroups Layer 3 | yes; §3.1 "Rational parabolics and Iwasawa integration" | yes: cites RG2.4 for the local factorization | none |
| RG2.4 Kneser–Tits | AdelicAlgebraicGroups Layer 4 | yes; §4.2 "Strong approximation and arithmetic closures" | yes: uses "no proper subgroup of finite index" | none |
| Downstream consumers | AdelicAlgebraicGroups §2.4, §2.2 | yes: "2.4 Gauge forms and Tamagawa normalization", "2.2 Parabolic modulus and homogeneous integration" | yes: §2.4 uses *smooth-group-analytic-charts*, §2.2 `LocalIntegration.modularCharacter_eq_adjointModulus` and *parabolic-adjoint-determinant* | none |
| supplier contracts, LocalFieldsRamification | its *Finite extensions*, *Unramified extensions*, *Ramified extensions* | yes, items of "From Tau Ceti" | yes: `TauCeti.maximalUnramifiedExtension`, `TauCeti.frobeniusAlgEquiv`, tame files | lines 570, 627 and 7117 keep "layer 0/2/3", which its table of former layer numbers resolves |
| RG2.1.2 | ChevalleyGroups §3.3 / The Weyl group; §C4 / Points | yes: "3.3 The Weyl group"; "4.4 Points", the former milestone C4 being Layer 4 by its table | yes: §3.3 gives `N(k)/T(k) ≅ W` with `n_α ↦ s_α`; §4.4 gives generation of the points over a field by the root subgroups and `T_D(k)` | the same §3.3 citation as the row "RG2.1 valued root datum"; the §C4 line is unchanged |
| RG2.4.4 | ReductiveGroups layer 6, layer 7 | yes: "Layer 6: reductive and semisimple groups"; "Layer 7: structure theory", §7.3 "Parabolic subgroup schemes and Levi decompositions" | yes: §7.3 states `U_G(λ) × Z_G(λ) → P_G(λ)` and that every parabolic is some `P_G(λ)`, which is the `Q = P_v = M_v U_v` used; Layer 6 the reductive and semisimple notions | the two changed sentences of RG2.4.4 alter only the AdelicAlgebraicGroups labels; these *Needs:* items are unchanged |
| RG2.5.1 | ChevalleyGroups §2.4 / Root subgroups for every root; §2.5 / The torus; §2.6 / The pinning equation; §4.3 / Fibres and Generality | yes, all four; "Generality" is its Convention 8 | yes: closed immersions `x_α` and of `T_D`, the conjugation equation for every root, smooth with geometrically connected fibres | detailed in the four rows "RG2.5 dual group"; §2.6 corrects the section formerly cited |
| RG2.5.1 | ReductiveGroups layer 7; §§9B, 9B.1, 9B.3 | yes: "Layer 7: structure theory"; "9B. Pinned groups and their explicit carriers", "9B.1 Integral open cells", "9B.3 Pinned comparison" | yes: §9B the Chevalley–Demazure construction for each root datum, §9B.1 the open cell `U⁻×T×U⁺ → G`, §9B.3 uniqueness of the pinned isomorphism | unchanged by the diff; the changed ChevalleyGroups sentences refer to §9B's identification |

- Seeded sample: of the 15 sampled targets only "Weil restriction is adjoint to base change" lies in a changed passage, and there only the label of its ModularCurves citation changed; its statement and locator are unchanged and were not re-read.
- Source locators checked against the text: none; the change adds or alters no locator.
- Library declarations opened at the pin: `Submodule.IsFullLattice` (Mathlib/Algebra/Module/Lattice/Full.lean), `TauCeti.IsTamelyRamified` (TauCeti/NumberTheory/LocalField/RamificationIndex.lean).
- Cross-roadmap citations resolved: 21 rows above, against AdelicAlgebraicGroups, ReductiveGroups, ChevalleyGroups and ModularCurves at this head and LocalFieldsRamification under `Completed/`. One consumer read: HermitianFormsAndLattices still cites RG2.3.5a.
- The record: the change since `61d121e` removes, adds and renumbers no heading and touches no Lean declaration; against the merge base the folder has one heading added (RG2.3.5a) and none removed.
- Automatic checks: all passed, none set aside. Dependency check: `depcheck: 36 roadmaps, 149 edges, 0 problem(s)`, no UPWARD or CYCLE line.
- Elaboration of `TauCetiRoadmap/ReductiveGroupsPartII/Suggested.lean` with `lake env lean`: 11 `sorry` warnings and nothing else. The file is unchanged since `61d121e`, so no `#check` comparison or one-tactic probe was run again.
- Changes outside the folder: every path the pull request changes against `main` lies in a roadmap folder that is the pull request's own.

Overlap check: read AdelicAlgebraicGroups, ReductiveGroups and ReductiveGroupsPartIII (main and open heads); one object shared, the unitary group `U(V)` over a field, owned by ReductiveGroups §9D.1 and cited; the reductive models at almost all places stay with AdelicAlgebraicGroups §1.1, cited.

Source independence: changed passages only; 3 passages (the two §9D.1 sentences of the route of RG2.3.5a, the LocalFieldsRamification paragraph of the supplier contracts) compared with 1 source (BruhatTits1987, in French), none shared; largest share of the locators of RG2.3.5a [Tits], 5 of 7, which could not be read; contents not compared, since the change adds, removes and reorders no layer.

Research link: RG2.3.5a gives the reductive models at unimodular Hermitian lattices, the unitary case of the lattice schemes of Bruhat–Tits (1987); the layer's models at points of the building are those Kisin–Pappas (2018) use for integral models of Shimura varieties with parahoric level. Rests on README RG2.3 and its references, and on Bruhat–Tits 1987 §§3 and 5, read.

## Not verifiable

- [Tits] 1.15 (pp. 40–42), 3.8.1 (p. 55), 3.9 (p. 55), 3.10 (p. 56), 3.11 (pp. 56–58): no legal copy was found by the earlier reviews; the passage citing them is unchanged and I looked nowhere else.

## Source issues

- none

## For the human reviewers

- Not tested: [Tits] (Corvallis 1979), the source of 5 of the 7 locators of §RG2.3.5a (README, source parenthesis of RG2.3.5a), could not be read legally; wording and locators were compared with Bruhat–Tits 1987 only.
- The two recorded decisions concern other folders and were not needed here: this folder loses no section, and RG2.3.5a states in full the clauses (a) and (b) that HermitianFormsAndLattices cites.
