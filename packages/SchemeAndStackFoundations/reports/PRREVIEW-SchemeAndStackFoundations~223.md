# Review of SchemeAndStackFoundations (pull request #9941 at e1bce95)
**Verdict:** needs changes

**Summary.** A review of the change against `main`: 117 changed lines since `c622521`. I checked the four sections this pull request adds as a supplier (§§1.35, 4.27, 4.28 and 5.14) against the sections they cite, the three Stacks locators they give, and the uses AbelianDualityAndLiftingPartII makes of them. One finding is about the mathematics: §4.27(b), and the second clause of (c), use §4.6's obstruction class for every kernel killed by the maximal ideal, but §4.6 states that class only for small extensions. There are two small corrections (the description does not say that two other open pull requests add a different §4.27 and two add a different §5.14; one step of §4.28(a) needs a clause about the flat locus) and one format note. Nothing is left for a human to decide.

## R01 (P2) — §4.27(b) and the second clause of (c) use an obstruction class that §4.6 defines only for small extensions, while §4.27 allows any kernel killed by the maximal ideal

As written, for a kernel `J` of dimension at least two over `k`, (b) and (c) compare `ob(U)` with a class in `H²(Z, T_Z) ⊗ J` that the roadmap defines nowhere. An implementer of (b) would find no provider for that clause.

How I know: §4.27 (line 9409) fixes "a surjection of Artinian local rings with residue field `k` whose kernel `J` is killed by the maximal ideal of `B`". (b), at line 9417, then names "the obstruction in `H²(Z, T_Z) ⊗ J` to lifting `U` to a flat `B`-scheme (§4.6, *deformations_of_smooth_schemes*)", and (c) at line 9425 reuses it. §4.6 (line 7768) states that obstruction "for `X` smooth proper over `k` and a small extension `A' → A`". The only definition of a small extension in the README is §4.2's (line 7568): the kernel is a nonzero *principal* ideal annihilated by the maximal ideal (Stacks 06GD). So `B = k[x, y]/(x, y)² → A = k`, whose kernel has dimension 2, satisfies §4.27's hypothesis but not §4.6's. The mathematics is not in doubt: Stacks, Lemma 92.23.1 (08V5), part (1), which §4.6 itself cites, gives the class for any first-order thickening with `G = O_Z ⊗_k J`. The defect is only that the cited provider does not state it at this generality. The consumer is not affected: AbelianDualityAndLiftingPartII §2.4(a) applies (b) and (c) only with `J = (ε) ≅ k`.

Either of two smallest repairs works:
- restrict (b) and the second clause of (c) to `B → A` a small extension, which is all the consumer uses; or
- add one clause to (b): for any such `J`, the obstruction is that of Stacks, Lemma 92.23.1 (08V5), part (1), for `G = O_Z ⊗_k J`, and for a small extension it is §4.6's.

## C01 — Two other open pull requests each add a different §4.27, and two others a different §5.14; the description says nothing about it

#7915 adds a §4.27 on the connectedness of zero schemes of regular sections of ample line bundles. #9840 adds a §4.27 on Jouanolou's device. #6898 adds a §5.14 on Segre classes of cones, and #8113 one on dilatations. Each sits at the same layer end as this pull request's §4.27 and §5.14. The second to merge renumbers its addition and its citations. The generated merge-order block lists those four pull requests as revisions "whose numbering" this one cites. In fact AbelianDualityAndLiftingPartII cites this pull request's own §§4.27, 4.28 and 5.14, not theirs.

The README cannot carry this note (it would need pull-request numbers), so one paragraph after "Supplier additions" in the description would settle it. It should name the four pull requests. It should also name the places that follow a renumbering: §4.28's statement and its *Needs:* line here, and in AbelianDualityAndLiftingPartII §§2.3 and 2.4, its Dependencies, its Scope and ownership, its `### From TauCetiRoadmap.SchemeAndStackFoundations` entry and its References entry. #7915, #8268 and #8589 also each add a §4.26, which `main` already uses. So the paragraph should say that this pull request's Layer 4 sections take the first ids those leave free, rather than fixing a new number.

## C02 — §4.28(a) applies §4.27(a), which asks `Y` to be flat over `B`, while assuming flatness only at the points of `Z`

At line 9453 the lifting condition is said to hold when "`Y` is flat over `S` at the points of `Z`", "by §4.27(a)". But §4.27 assumes "`Y` a scheme flat and of finite type over `B`". The step is routine, and one clause in (a) would close it. Replace `Y_B` by its flat locus over `B`, an open set containing `|U| = |Z|`. A closed subscheme supported in `|Z|` is closed in that open set exactly when it is closed in `Y_B`.

## N01 — The new sections' consumer and cross-layer needs are not recorded in the README's own lists

`## Downstream consumers` has no entry for AbelianDualityAndLiftingPartII. That roadmap uses §1.35 in its §§1.2 and 1.6, §§4.27–4.28 in its §§2.3–2.4, and §5.14 in its §2.4(d). The Layer 4 Dependencies (lines 9488 and 9492) do not record §4.28's use of §§0.14 and 1.31. The Layer 5 Dependencies (line 10441) do not record §5.14's use of §4.1. A sentence at the end of each of these paragraphs would do.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| §1.35 torsors under smooth `G` are smooth | `μ_p` in characteristic `p`; `𝔾_m` frame torsors; `𝔾_aⁿ` over an abelian scheme (the consumer's use); empty `S` | `k[s]/(s−1)ᵖ` is nonreduced, so not smooth, and the hypothesis excludes it; `𝔾_m × U` is smooth; `P → A → K` is smooth; vacuous | holds (02VL route checked) | none |
| §4.27(a) embedded obstruction and torsor | `B = k[ε] → k`, origin in `𝔸¹`; `U = Y_A`; `J = 0` | `N = k`, `H¹ = 0`, lifts `(x − aε)` form a `k`-torsor; `N = 0`, and the lift is unique since `I′ ⊆ JO_Y`, `I′ = m_B I′ = 0`; class in `0` | holds | none |
| §4.27(b) boundary of `ob(U)` | `J = (ε)`: a line in `ℙ²`, a plane cubic; `J` of dimension 2: `k[x,y]/(x,y)² → k` | `H¹(N) = H¹(O(1)) = 0`, `H²(T) = 0`; `H¹(O(3)) = 0`, `H²(T) = 0`; §4.6 defines no class (kernel not principal) | holds for small `J`; R01 otherwise | R01 |
| §4.27(c), first clause | change of local lifts on each side; identity `Y → Y` | the defect `D` changes by the image of `ν`, and by `−h^*ν₂`; so the two cocycles differ by `δ(D_α)` | holds | none |
| §4.27(c), second clause | Čech data `θ`, `ψ`, local lifts `f̃_α`; `h = id` | `e_{αβ} = f̃_α θ_{αβ} − ψ_{αβ} f̃_β`, `δe = dh(c) − h^*c₂`; tautology | holds for small `J` | R01 |
| §4.28(a) smoothness of `H` at `h` | `S = Spec k`, a point of `ℙ¹`; a length-2 subscheme of `ℙ¹`; `Spec k[x,y,z]/m²` in `𝔸³` | `N = k`, `H = ℙ¹` smooth; `N = O(2)|_Z`, `Hilb² = ℙ²` smooth; not lci, the criterion does not apply (Hilb⁴ singular there) | holds (02HX(4) read) | C02 |
| §4.28(b) lifting over a henselian pair | `X₀ = Y_{R/I}`; `R = k[[t]]`, `Y = V(tX₁) ⊂ ℙ¹_R`, `X₀ = ℙ¹_k`; `I = 0` | `K/IK = 0` by flatness, then `K = 0` by Nakayama (`I ⊆ Jac R`), so `X = Y`; no flat lift in `Y_{k[t]/t²}`, so the hypothesis fails and nothing is claimed; `X = X₀` | holds | none |
| §5.14(a) Euler sequence | `[1 : x]` on `ℙ¹`; `|ι| = 1`; `ι = ∅`; the general chart | `(x + εs₁)/(1 + εs₀) = x + ε(s₁ − xs₀)`, kernel `(1, x)`; `T = 0`, `O_X ≅ L`; `X = ∅`; `g^*x_j = x_j + ε(s_j − x_j s_i)/X_i` | holds | none |
| §5.14(b) first-order motions | `a = 0`; `a² ≠ 0`; the consumer's `x + z_v` | `f′ = f`; `ε ↦ a` is then no ring map, and the hypothesis excludes it; `(x+z_v)^*L = x^*L` | holds | none |
| §4.6 obstruction (touched by R01) | §4.2's small extensions; 08V5 | kernel principal (06GD); 08V5 works for any first-order thickening with `G = O_X ⊗ I` | narrower than §4.27's use | R01 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.35 | SchemeAndStackFoundations §1.15 | yes | yes: `IsTorsor`, fppf-local sections | no other roadmap cited |
| 4.27 | SchemeAndStackFoundations §2.6 | yes | yes: Leray's Čech comparison through Tau Ceti `homologyCechComplexIsoCohomology` | internal |
| 4.27 | SchemeAndStackFoundations §4.1 | yes | yes: torsor of lifts into smooth `Y` | internal |
| 4.27 | SchemeAndStackFoundations §4.6 | yes | small extensions only | R01 |
| 4.28 | SchemeAndStackFoundations §§0.14, 1.31 | yes | yes: *henselian_smooth_lifting*; *Stacks.henselian_essSurj* (smooth, quasi-affine diagonal; `W` separated) | internal |
| 4.28 | SchemeAndStackFoundations §§4.2, 4.14, 4.27 | yes | yes: Noetherian `S`, projective `Y` with very ample `L` | internal |
| 5.14 | SchemeAndStackFoundations §§0.3, 4.1, 5.4 | yes | yes: chart gluing, torsor of lifts (`ℙ → Spec ℤ` smooth), `ℙ(ℤ^ι)` | internal |

- Downstream use: AbelianDualityAndLiftingPartII §2.3(c) (Hilb), 6 clauses: henselian pair `(R, ker p)` → its §2.3(a) and §0.14; `Y` projective with a very ample sheaf → §4.14; Hilbert scheme `H′` → §4.14; lifting condition at each point → §4.28(a) (small extensions, filtered); lift of the `R/I`-point → §1.31; `X′` → §4.28(b).
- Downstream use: AbelianDualityAndLiftingPartII §2.4(a)(3), 4 clauses: small extension `J = (ε)` → §4.2; tangent sequence and boundary → §4.27(b); `o` → §4.6; `ob(U) = 0` gives a lift → §4.27(a). §4.27(c) supplies step (2).
- Downstream use: AbelianDualityAndLiftingPartII §2.4(d1), 3 clauses: Euler sequence of `ℙ^ι` → §5.14(a); `x + z_v` as the `f′` of §5.14(b), with `a` the image of `ε` → §5.14(b); `(x+z_v)^*L = x^*L` → §5.14(b), last clause.
- Source locators checked against the text: 3. Stacks 02HX (More on Morphisms, Lemma 12.1, part (4): small extensions, residue field fixed); 02VL (Descent, Lemma 23.29); 0CZU (Quot and Hilbert Spaces, Remark 7.9: `F` flat over `B`, `Ext¹` class). The chapter numbers 37, 35 and 99 match the README's other citations. The seeded sample falls outside the changed and affected text, and no locator is flagged unverified.
- Library declarations opened at the pins: Tau Ceti `isRepresentable_hilbertFunctor_of_isAffine` (`TauCeti/AlgebraicGeometry/Hilbert/Affine/Representability.lean`, as §4.28 says); `Scheme.Modules.homologyCechComplexIsoCohomology` (`Cohomology/Cech/Basic.lean`; covers with affine finite intersections); `Projectivization/MFDeriv.lean` (the Euler sequence for manifolds, not for schemes). No scheme Euler sequence, smooth-torsor theorem or Hilbert smoothness criterion was found in the pinned Mathlib or Tau Ceti.
- Cross-roadmap citations: every one of the consumer's citations of §§1.35, 4.27, 4.28 and 5.14 resolves to the new sections. The new sections cite no other roadmap.
- Overlap check: I read PurityForFlatCohomology, EtaleCohomologyFoundations and VirtualFundamentalClassPartII on `main`, and searched the open heads by object. None of them shares an object with the new sections: EtaleCohomologyFoundations has lci cycle classes, and VirtualFundamentalClassPartII uses the pulled-back Euler sequence in a Check. ComplexComparisonPartII §C5.8 proves the cotangent Euler sequence on `ℙ^N_ℂ` as an input of its own route; the general statement is owned here (§5.14). Same-id adders: C01.
- Automatic checks: the dependency check gives 0 problems (170 roadmaps, 1204 edges, no UPWARD or CYCLE line). The section check gives 0 findings against `c622521`. My hand run of the gate reports nothing except three files outside this folder, all three in AbelianDualityAndLiftingPartII, which is the pull request's own new roadmap. No unit of this folder changes fingerprint.
- Elaboration: `lake env lean` of `Suggested.lean` (unchanged by the pull request) exits 0, with 66 `sorry` warnings and nothing else.
- Scope tests: the field is algebraic geometry. EGA IV₃ and IV₄ (Publ. Math. IHÉS 28, 1966, and 32, 1967) were verified on Numdam. No cited source is by the pull request's author. Fit: the foundations every arithmetic roadmap cites, starting from Mathlib's `Scheme`.
- Filed text: none found.

Source independence: changed passages only: 11 passages compared (the three Stacks locators, plus eight passages of §§1.35, 4.27(a)–(c), 4.28(a)–(b) and 5.14(a)–(b)) with 1 source (Stacks: Descent §35.23, More on Morphisms §37.12, Quot and Hilbert Spaces §99.7). Nothing is shared beyond forced phrases of at most seven words. Largest share: stacks-project, 3 of 3 locators in the diff. The arrangement was not compared, since the diff adds, removes and reorders no layer.

Research link: §§4.27–4.28 and 5.14 are the embedded-deformation, Hilbert-scheme and Euler-sequence inputs that AbelianDualityAndLiftingPartII uses to lift projectively embedded abelian schemes along henselian pairs. That lifting leads toward the function-field Birch–Swinnerton-Dyer theorem stated in DivisorClassesOnSurfacesOverFiniteFields. This rests on the README's Summary and the consumer's README.

Scope: mainstream mathematics — scheme and stack foundations resting on Grothendieck's EGA IV₃ and IV₄ (Publ. Math. IHÉS 28, 1966; 32, 1967; verified on the Numdam copies) and the Stacks project; the added sections are standard deformation theory (Stacks 02HX, 0CZU, 02VL).

## Filed text

Filed text: none found.

## Not verifiable

- none

## Source issues

- **Misprint** in stacks-project at Remark 99.7.9 (0CZU), Quot and Hilbert Spaces: the source shows its second displayed short exact sequence ending with two arrows before `0`; it should end with one; affects nothing.

## For the human reviewers

- none
