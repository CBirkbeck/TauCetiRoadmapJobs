# PORT-DivisorClassesOnSurfacesOverFiniteFieldsPartIII

Branch `roadmap/divisor-classes-on-surfaces-over-finite-fields-part-iii`, head commit `7eb372a`
("DivisorClassesOnSurfacesOverFiniteFieldsPartIII: roadmap (README, Suggested.lean, metadata)"), on top of
the worker's supplier-additions commit `9b3b765`. The port changes only
`TauCetiRoadmap/DivisorClassesOnSurfacesOverFiniteFieldsPartIII/{README.md,Suggested.lean,metadata.toml}`.

## Checks

**Build.** `lake build TauCetiRoadmap.DivisorClassesOnSurfacesOverFiniteFieldsPartIII.Suggested`:

    Build completed successfully (7992 jobs).

Warnings: 0. The file declares nothing, so there is not even a `declaration uses 'sorry'` warning.

**Gate.**

    gate DivisorClassesOnSurfacesOverFiniteFieldsPartIII: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 gaps=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 section-needs=0 section-check=0 OK

**Dependency direction** (rerun on the committed README):

    depcheck: 124 roadmaps, 598 edges, 0 problem(s)

There are no UPWARD, CYCLE or `moved:` lines.

**Section needs** (rerun on the committed README):

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: DivisorClassesOnSurfacesOverFiniteFields (#8015 at 6ef3960); TwistedBundlesAndHermitianPencils (#7673 at 2c3f882)
    sections: 0 finding(s) against 9b8bfb474af4 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

**Fingerprints.** `python3 .github/scripts/check_fingerprint_changes.py --base origin/main` reports
"0 sections of 0 roadmaps change fingerprint against origin/main". The supplier additions only add
sections, and this roadmap is new, so no `goals/fingerprint-changes/` file is needed. (Against the
local `main` ref, which is stale at `1b7b481`, the script lists thousands of unrelated sections. That is
an artefact of the old ref.)

**Citation resolver.** `roadmaps resolve` lists two citations as found nowhere:
NeronModelsAndSemistableAbelianVarieties §6.16 and MotivesAndAlgebraicCycles §7.28. Both are false
positives. They are this roadmap's supplier sections, present on the branch at
`TauCetiRoadmap/NeronModelsAndSemistableAbelianVarieties/README.md` line 4133 and
`TauCetiRoadmap/MotivesAndAlgebraicCycles/README.md` line 1924, and not yet on main. The resolver read main
at 8a31265. A grep of that main finds none of the seven addition ids (§§2.26–2.28 and 3.9 of
SchemeAndStackFoundations, §6.16, §2.7, §7.28) taken by another section, so the ids are still free there.

**Mechanical signature check.** `Suggested.lean` has no named declaration, so there is nothing to
`#check`. The one statable fragment (the conclusion of 5.1, without its hypothesis) was elaborated as
a temporary `example` inside the module build and then removed:
`Finite (AddCommGroup.primaryComponent (Sheaf.H.{w} (Scheme.GmEtale Y) 2) ℓ)` under
`[HasExt.{w} (Sheaf (Scheme.smallEtaleTopology Y) AddCommGrpCat.{u})]`. It builds with
`Mathlib.AlgebraicGeometry.Sites.AffineEtale` imported, and fails without that import with "failed to
synthesize instance of type class". This confirms the review's note N02.

## Draft pull request body

The results this roadmap serves are finiteness of the Tate–Shafarevich group and the Birch and
Swinnerton-Dyer formula for abelian varieties over global function fields. DivisorClassesOnSurfacesOverFiniteFields
states them given named inputs. On the formal route one of those inputs is the finiteness of a single
primary part of Ш, the joint DivisorClassesOnSurfacesOverFiniteFields §10.7(b). This roadmap proves that
input from Brauer groups of fibred surfaces, given two named hypotheses: the strong property of
TwistedBundlesAndHermitianPencils, and the Jacobian retracts of DivisorClassesOnSurfacesOverFiniteFieldsPartII.

Fix a smooth projective geometrically connected curve `B` over a finite field, with function field `K`,
and a commutative group scheme `A` of finite type over `K`. The roadmap:
- describes `Ш(A/K)`, the étale classes trivial over every completion, as the classes on `B` of the
  direct image of `A` that vanish at every closed point;
- builds the relative Picard sheaf `R¹f_*𝔾_m` of a pointed morphism on the small étale site, with the
  embedding of `H¹(B, R¹f_*𝔾_m)` in `H²(X, 𝔾_m)`;
- lifts `ℓ`-primary classes of `Ш` to that group.

Its headline theorems:
- **The `ℓ`-primary implication.** Let `X → B` be a proper flat regular fibred surface whose generic
  fibre `C` is smooth projective geometrically connected with a `K`-point, and suppose the étale sheaf
  of `A` is a retract of `R¹g_*𝔾_m` up to an integer `n ≥ 1`. Then finiteness of `H²(X, 𝔾_m)[ℓ^∞]`
  implies finiteness of `Ш(A/K)[ℓ^∞]` for every `ℓ` prime to `n`, the characteristic included.
- **Brauer groups of surfaces.** If `Y` is smooth projective of dimension at most two over a finite
  field and is strong at `ℓ ≠ p` over an algebraic closure, then `H²(Y, 𝔾_m)[ℓ^∞]` is finite.
- **The minimal finiteness statement.** Given both hypotheses, every abelian variety over `K` has a
  finite `ℓ`-primary part of `Ш` for some prime `ℓ ≠ p`.

On the way it adds seven general sections to four suppliers on main:
- SchemeAndStackFoundations §2.26: the split low-degree Leray sequence.
- SchemeAndStackFoundations §2.27: cohomology of henselian local rings with arbitrary coefficients.
- SchemeAndStackFoundations §2.28: torsion of cohomology above the non-torsion locus.
- SchemeAndStackFoundations §3.9: surjectivity of Pic along flat monomorphisms.
- NeronModelsAndSemistableAbelianVarieties §6.16: the localization description of Ш over a Dedekind
  scheme of finite type over `ℤ`.
- GaloisActionOnEtaleCohomology §2.7: the Frobenius fibre sequence and rational descent of Picard groups.
- MotivesAndAlgebraicCycles §7.28: finite `ℓ`-primary Brauer groups from arithmetic surjectivity.

## Roadmaps this one depends on that are still pull requests

- DivisorClassesOnSurfacesOverFiniteFields (§§1.2(a), 2.2, 4.2, 5.1, 5.2, 10.1, 10.4, 10.6, 10.7).
- TwistedBundlesAndHermitianPencils (§§4.2, 5.2, 5.3).

Both are earlier in the merge order. DivisorClassesOnSurfacesOverFiniteFieldsPartII and
ResolutionInPositiveCharacteristic are also open pull requests, but they are named only in prose and
appear on no *Needs* line. PartII supplies the named hypothesis JR, and it is later in the merge order.
ResolutionInPositiveCharacteristic is cited only where the README describes the formal library's own
route.

The supplier sections above are in the worker's commit `9b3b765` on this branch, and the README cites
them by those ids. The overlap list records other open pull requests and packages that add sections
numbered SchemeAndStackFoundations §§2.26, 2.27, 2.28 or 3.9 on other subjects. Whichever change merges
second renumbers its addition and its citations (review remark C01).

## What moved from the Lean to the README

Nothing. The package's `Suggested.lean` already met the Lean form: it states no theorem, and its
docstring names each headline and the carrier it lacks. I checked the claimed missing carriers at the
pin:
- Tau Ceti has `AddCommGrpCat`-valued sheaves of points on the small étale site only for `𝔾_m`, `μ_n`
  and `𝔾_a` (`AlgebraicGeometry.Scheme.GmEtale`, `muEtale`, `GaEtale`). It has none for a general
  commutative group scheme.
- Tau Ceti has no comparison `f⁻¹𝔾_m → 𝔾_m`: no file pairs `GmEtale` with `smallEtalePullback` or
  `smallEtalePushforward`.
- `TauCeti.Place.Completion` exists (`TauCeti/FieldTheory/FunctionField/Place/Completion/Basic.lean`).

So no headline is statable, and none is missing from the file.

Changes to the file:
- **Import.** Added `public import Mathlib.AlgebraicGeometry.Sites.AffineEtale`.
- **Docstring, binder note.** The docstring now names the binder and import under which `H²(X, 𝔾_m)`
  is written (review N02).
- **Docstring, statability reasons.** Two reasons were imprecise, and I corrected both:
  - The docstring said Tau Ceti has "no `AddCommGrpCat`-valued sheaf" on the small étale site. It now
    names the three sheaves that exist.
  - For the strong property, it now gives the reason the TwistedBundlesAndHermitianPencils acceptance
    test gives: the missing comparison `f⁻¹𝔾_m → 𝔾_m` needed for pullback on `H²(−, 𝔾_m)`. It no longer
    claims that "the germs" are missing.
- **Docstring, characteristic.** It now says "a finite field `k` of characteristic `p`" in the second
  headline.

## Supplier replacements and duplication removals

No target was removed, and nothing in this roadmap restates a statement that the pinned libraries or
another roadmap state.
- **5.1 kept as filed.** 5.1 and 5.2 follow, in stronger form, from TwistedBundlesAndHermitianPencils
  §5.3(a) together with DivisorClassesOnSurfacesOverFiniteFields §§1.2(a), 2.2 and 5.2. Neither supplier
  states them in this form, and the README already says so at both places. 5.1 is the filed §9(c) and is
  kept with its filed route.
- **Contract lists made to match the text:**
  - Added DivisorClassesOnSurfacesOverFiniteFields §10.1. Conventions uses it for projectivity, but it
    was not listed.
  - Removed SchemeAndStackFoundations §0.13 (`henselization_recognition`), §0.15
    (`popescu_desingularization`) and `gabber_affine_proper_base_change` from the SchemeAndStackFoundations
    contract. No sentence of the README uses them: their use moved into NeronModelsAndSemistableAbelianVarieties
    §6.16.
- **Cross-reference added.** The route of 4.2(a) now compares RelativeJacobiansAndIntegralCurveModels
  §0.2 (on main), which states that sections of a proper model over a Dedekind scheme correspond to
  points of the generic fibre. This is a "compare" in the prose, not a *Needs* edge. That section's own
  needs include StableReduction Layers 3–4 for its smooth-locus clause, which would block 4.2 behind
  unrelated work for a two-line valuative-criterion step.

**Duplication sweep.** I searched main, every open roadmap pull request and the board packages, by
object, for each of the roadmap's own objects:
- morphisms inducing isomorphisms of strict localisations;
- the relative Picard sheaf `R¹f_*𝔾_m` on the small étale site and its Leray embedding;
- the strict test;
- pointed regular fibred surfaces;
- the Jacobian witness;
- `Ш` as classes trivial at the closed points;
- the `ℓ`-primary lift;
- finite primary parts of `Ш` and of Brauer groups.

There is no second owner:
- AlgebraicModuliForArithmeticGeometry §7.6.1/7.6.1a and ComplexComparisonPartII §C3.2d.4 work on the
  fppf site or with a zero boundary. They are cited as comparisons, and neither states the embedding of
  `H¹(S, R¹f_*𝔾_m)`.
- EnriquesSurfacesAndIntegralNonexistence and K3SurfacesAndSymplecticBoundedness use a Picard Leray
  edge sequence, and FunctionFieldArithmetic, StableReductionPartII and
  DivisorClassesOnSurfacesOverFiniteFieldsPartII use the fppf relative Picard sheaf. All of these are
  uses, not ownership.
- RelativeJacobiansAndIntegralCurveModels §3.2a extends generic line bundles on a regular model over a
  strictly henselian DVR with algebraically closed residue field. That is a special case of the
  ingredient SchemeAndStackFoundations §3.9, not of a target here. 3.4(b) is a different statement
  (stalk surjectivity of `R(f) → η_*R(g)`).
- TateShafarevichFiniteness (main) is over number fields, by period bounds.

Ownership against open pull requests was checked with the tools and checkouts the brief gives. No
declaration of `Suggested.lean` takes another roadmap's name, since it declares none.

## Review remarks (REV-PKG) and how they stand

- **C01** (shared ids §§2.26–2.28 and 3.9 with other open additions): no change. The worker applied the
  units at these ids on this branch's base, the ids are free on main, and the second to merge renumbers.
- **C02** (the route of MotivesAndAlgebraicCycles §7.28 re-derives a section that the
  TwistedBundlesAndHermitianPencils pull request adds to SchemeAndStackFoundations): not applied. That
  section is not on main, and the port edits no other folder. Unresolved, listed below.
- **C03** (SchemeAndStackFoundations §2.26(a) should "recall", not "prove", Tau Ceti's five-term
  exactness): already applied in the unit as merged on this branch's base ("Recall that … this section
  takes it as given. Prove: …").
- **C04** (JacobianChallenge §D.8 on the *Needs* line of 4.2): already present in the package text,
  both on the *Needs* line and in the Dependencies of Layer 4.
- **N01** (write the supplier ids on the *Needs* lines): applied. 2.1, 2.3, 3.2, 3.4 and 5.1 now cite
  SchemeAndStackFoundations §§2.26, 2.27, 3.9, NeronModelsAndSemistableAbelianVarieties §6.16,
  GaloisActionOnEtaleCohomology §2.7 and MotivesAndAlgebraicCycles §7.28, not "Layer N (its section on
  …)".
- **N02** (binder for `H²(X, 𝔾_m)` in the docstring): applied, and verified by elaboration as above.

## Fixes made in the final read

1. **Summary, second headline.** Added "of characteristic `p`" to the finite field, so that `ℓ ≠ p`
   refers to something. This matches 5.1.
2. **Summary, third headline.** The curve of a Jacobian witness is now "a smooth projective
   geometrically connected curve over `K` with a `K`-point", as in 5.2(a)–(b) and JR. It had read
   "a curve over `K` with a `K`-point", which is wider than what 5.2 proves.
3. **Summary length.** I tightened the paragraph on neighbours and the guide to the layers. The text
   up to `## Conventions` is now 587 words, down from about 606. It is still above the brief's "about
   500" for a long roadmap. I did not cut further, because the rest is the end goal, the setting and
   the three headlines with their hypotheses.
4. **Contract lists.** As above: added §10.1, removed three unused SchemeAndStackFoundations items, and
   reworded the §2.28 contract sentence. It had said 4.1 "uses" the section while 4.1 derives the
   bound-0 case itself.
5. **The 4.2 route** gained the RelativeJacobiansAndIntegralCurveModels §0.2 comparison.
6. **`Suggested.lean` docstring:** the corrections listed above.

## Unresolved

- **C02.** When the TwistedBundlesAndHermitianPencils section on the `ℓ`-adic Kummer sequence reaches
  SchemeAndStackFoundations on main, the first half of the route of MotivesAndAlgebraicCycles §7.28 can
  cite it. That is an edit in another folder, so it is outside this port.
- **5.1's route.** 5.1 follows in two lines from TwistedBundlesAndHermitianPencils §5.3(a) with
  DivisorClassesOnSurfacesOverFiniteFields §§1.2(a) and 2.2. Its *Needs* line nevertheless lists the
  filed route through GaloisActionOnEtaleCohomology §2.7 and MotivesAndAlgebraicCycles §7.28, because
  that is how the filed text and the accepted design have it. An implementer can take either route; the
  README records both.
- **Summary length** is about 590 words; see fix 3.
- **Questions for the human reviewers, carried from the review:**
  - filed §§3(a) and 9(c) are stated given Strong(p) (see the doubts below);
  - JR stays a named hypothesis, because DivisorClassesOnSurfacesOverFiniteFieldsPartII is later in the
    merge order;
  - OAI26lib and OAI26TCD are under Apache 2.0 with the copyright line unfilled.

## Supplier citations of the changed *Needs* lines

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.1 | SchemeAndStackFoundations §§2.1 and 2.27 | branch base (worker's additions on main's text) | yes: naturality of pullback; restriction to the closed point an isomorphism for every bounded-below complex over a henselian local ring | §2.27 is the unit |
| 2.1 | NeronModelsAndSemistableAbelianVarieties §6.16 | branch base | yes: for `B` integral, regular, of dimension one and of finite type over `ℤ`, `A` locally of finite presentation over `K`, injectivity and the bijection of local conditions | a base satisfies the hypotheses |
| 2.3 | SchemeAndStackFoundations §§0.14, 0.31, 1.15, 2.3, 2.11 and 2.27 | main / branch base | yes | |
| 2.3 | NeronModelsAndSemistableAbelianVarieties §6.16 | branch base | yes: applied to a window `U` | |
| 3.2 | SchemeAndStackFoundations §§2.1, 2.2, 2.11 and 2.26 | main / branch base | yes: §2.26 with `A = 𝔾_(m,X)`, `B = 𝔾_(m,S)`, the section as `s` | |
| 3.4 | SchemeAndStackFoundations §3.9 | branch base | yes: `X′` locally noetherian with factorial local rings, `Y′ → X′` a flat monomorphism from a noetherian scheme | |
| 5.1 | GaloisActionOnEtaleCohomology §2.7 | branch base | yes: (a) for `A = μ_(ℓⁿ)`, torsion stalks | |
| 5.1 | MotivesAndAlgebraicCycles §7.28 | branch base | yes: `Y` proper over a finite field, `ℓ ≠ char k` | |

I also checked, at main or at the open head, every other section the README names. The headings
below were all found:
- SchemeAndStackFoundations §§0.9, 0.14, 0.31, 1.15, 2.1, 2.2, 2.3, 2.5, 2.11, 2.15;
  NeronModelsAndSemistableAbelianVarieties §6.4b; GaloisActionOnEtaleCohomology §§2.2, 2.5;
  MotivesAndAlgebraicCycles §7.2.
- AlgebraicModuliForArithmeticGeometry §7.2 (`universal_functions` is its second target), §7.6.1 and
  §7.6.1a (`sectionPicardSplit`); ComplexComparisonPartII §C3.2d.4; PurityForFlatCohomology §7.4;
  EtaleCohomologyFoundations §F.3; DeligneWeightsAndPurity §4.3; JacobianChallenge §§D.8, E.2;
  ReductiveGroupsPartII §RG2.3.7; RelativeJacobiansAndIntegralCurveModels §0.2.
- At their open heads:
  - TwistedBundlesAndHermitianPencils §§1.3, 4.2, 4.5, 5.2, 5.3. §4.5 defines Excl(p), and §5.2 under
    Excl(k) gives the strong property.
  - DivisorClassesOnSurfacesOverFiniteFields §§1.2, 2.2, 4.2, 5.1, 5.2, 10.1, 10.4, 10.6, 10.7, 10.8.
    §10.4 says "`Ш(A/K; R)` is `Ш(A/K)` for every choice of restriction data".
  - DivisorClassesOnSurfacesOverFiniteFieldsPartII §§3.8, 3.9. §3.8(a) has an integer `n ≠ 0` with
    `g(f(a)) = n·a` over every field and every endomorphism.
  - ResolutionInPositiveCharacteristic §§8.1, 9.2, 9.3.

## Adversarial pass

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Conventions, primary parts | `M = ℤ/12`; `ℓ = 6, 1, 0` | `6² = 36 ≡ 0 (mod 12)`, so `M[6^∞] = M ≅ ℤ/4 ⊕ ℤ/3`; `1^k = 1` gives `M[1^∞] = 0`; `0¹ = 0` gives `M[0^∞] = M` (Mathlib `CommGroup.primaryComponent`, Torsion.lean l. 450, membership `∃ k, ℓ^k • g = 0`) | Check true; every free `ℓ` carries `ℓ ≠ 0` | none |
| Conventions, maps over a morphism | `η`, `𝔾_m`, `B = ℙ¹_k` | `Γ(B, 𝔾_m) = k^×`, while `Γ(B, η_*𝔾_m) = K^× ∋ t ∉ k^×`; both stalks at `Spec K^s` are `(K^s)^×` | Check true | none |
| Conventions, `br X` | `ℙ²_k`; `Spec k` | `Br(ℙ²_k) = Br(k) = 0` for finite `k`; `H²(k, 𝔾_m) = 0` | torsion, as stated | none |
| Conventions, JR vs DivisorClassesOnSurfacesOverFiniteFieldsPartII §3.8(a) | `n = −2` there; `A = 0` | replacing `g` by `−g` gives `(−g)∘f = 2·id`, still additive and equivariant; `A = 0`: `C = ℙ¹`, `n = 1` | JR is that conclusion with `|n|` | none |
| 1.1(a) | `ℙ¹` over `𝔽_4`; a place of degree 3; `T → B` over the generic point | `deg B = log₂ 4 = 2`; `q_v = 4³ = 64`, `deg v = 6`, `2 ∣ 6`; the base change of `η` to `T` is a surjective quasi-compact flat monomorphism, hence an isomorphism | holds | none |
| 1.1(c) | `R = 𝔽_4`, `X = ℙ¹_(𝔽_2)`; the cover `t ↦ t²` of `ℙ¹_(𝔽_2)` | `#ℙ¹(𝔽_4) = 5`, finite; degree-2 finite flat map, `k(s) ⊗_(k(s²)) k(s²) = k(s)`, square cartesian (inseparable allowed) | holds | none |
| 1.2(a) | `A = 𝔾_m`, `𝔾_a` at a place | stalks `(O^sh_v)^×`, `O^sh_v`; the wrong model by points over `κ(v)^s` gives `κ(v)^(s×)`, `κ(v)^s` and loses `1 + m` | Check true | none |
| 1.2(d)–(e) | `A = 𝔾_m`; `A = 0` | `H¹(K, 𝔾_m) = 0`, so `Ш = 0`; `0`; DivisorClassesOnSurfacesOverFiniteFields §10.4 makes `Ш(A/K; R)` independent of `R` | holds | none |
| 1.3 | `A = 0`; the joint §10.7(b) | `Ш = 0`, every `ℓ ≠ p` serves; §10.7(b) concludes "a prime `ℓ ≠ char K` with the `ℓ`-primary part of `Ш(A/K; R)` finite" | same statement | none |
| 2.1(a) | `κ(v) = 𝔽_4`, `Ô_v = 𝔽_4[[t]]` | the constants give `𝔽_4 → 𝔽_4[[t]]`, a section of reduction | holds | none |
| 2.1(b), (c) | `Y = B`, `F = 𝔾_m`, `n = 1` | `H¹(Spec Ô_v, 𝔾_m) = Pic Ô_v = 0 = H¹(Spec κ(v), i⁻¹𝔾_m)` | holds | none |
| 2.1(d) | `F = 𝔾_(m,B)` (no identification); `F = η_*𝔾_m` | `nis = Pic B = Pic ℙ¹ = ℤ ≠ 0`, while `Ш(𝔾_m) = 0`: not injective; `H¹(B, η_*𝔾_m) ↪ 0`, and the divisor sequence gives `0 → k^× → K^× → ⊕ℤ → Pic B → 0` | the hypothesis is needed; Checks true | none |
| 2.2 | `F = (i_v)_*ℤ/n` over `𝔽_q`; `F = 0` | `H¹ = Hom(Ẑ, ℤ/n) = ℤ/n`; `0` | holds | none |
| 2.3(b) | `U = B = ℙ¹_k`, `G = E₀ × B`; `U = ℙ¹ ∖ {∞}` | `H¹(B, G) ≅ Ш = 0` (the Check of DivisorClassesOnSurfacesOverFiniteFields §4.2); for `U ≠ B`, Ш is the subgroup trivial over `K_∞` only; every class is trivial at `Spec κ(v)` by Lang and Hensel | holds | none |
| 2.3(c) | `K′ = k(t^(1/p))` over `K = k(t)`, `K_w = k((t))` | `K′ ⊗_K K_w = k((t))[s]/(s^p − t) = k((s))`, a field, the completion above `w` | reduced as claimed, inseparable case included | none |
| 3.1 definition and (a) | an open `V ∋ t` of a scheme `T` strictly local at `t`; `η`; `Spec κ(v) → B`; absolute Frobenius | `V → T` is étale with a point over `t`, so it has a section and `V = T`; `η` is a quasi-compact flat monomorphism; `κ(v)^s` vs the DVR `O^sh_v`; `p`-th power on `O^sh_v` misses `ϖ` | holds; both non-examples true | none |
| 3.1(b) | `g = η`; strict localisations of a base; nodal cubic `y² = x²(x + 1)` | `dim O_(Spec K) = 0 = dim O_(B,η)`; `O^sh_v` is a DVR and `O^sh_η = K^s` a field, both noetherian valuation domains; at the node two minimal primes `y = ±x√(1 + x)`, so the pullback of the generic point is a product of two fields | holds; domain hypothesis needed | none |
| 3.1(c) | `f : ℙ¹ × S → S`; `f = id` | stalk `Pic(ℙ¹_(O^sh)) = Pic(O^sh) ⊕ ℤ = ℤ`; `R^q id_* = 0` and `H^q(Spec O^sh, F) = 0` for `q > 0` (Tau Ceti vanishing) | consistent | none |
| 3.1(d) | `A = 𝔾_m` along `η`; along a closed point | `(K^s)^×` on both sides; `κ(v)^(s×)` vs `(O^sh_v)^×` differ | hypothesis needed | none |
| 3.2(c)–(e) | `id_S`; `ℙ¹_k → Spec k`; pointless real conic | `R = 0`; `edge : ℤ → ℤ` bijective and `H¹(k, ℤ) = Hom_cont(G_k, ℤ) = 0`; `Pic X = ℤ·O(1)` of degree 2 against `Pic(ℙ¹_ℂ)^G = ℤ`, image `2ℤ` | holds; section needed | none |
| 3.3 | `f = id` | the test is `G_x̄ → F_x̄`; bijective on all stalks gives an isomorphism (Mathlib `isConservative_pointSmallEtale`) | holds | none |
| 3.4(a) | `ℙ¹_k × B`; `X = B ×_k Spec 𝔽_(q²)` (generic fibre not geometrically connected) | `Γ(ℙ¹_(O^sh), O) = O^sh`, pointed; `Γ(X′, O) = O^sh ⊗ 𝔽_(q²) = (O^sh)²`, not pointed (and no section) | geometric connectedness needed | none |
| 3.4(b) | `C₀ × B` | `Pic(C₀ ×_k O^sh_v) → Pic(C₀ ×_k Frac O^sh_v)` is onto (regular `X′`, SchemeAndStackFoundations §3.9) | holds | none |
| 3.5(a) | `f = id`; real conic (not pointed) | `Pic(Spec O^sh) = 0 =` stalk of `R(id)`; stalk at `Spec ℂ` is `Pic ℙ¹_ℂ = ℤ` | holds | none |
| 3.5(b), (c) | `(C, 0, n)`; `(C, Jac C, 1)`; `(C, A, 0)` | `a = b = 0`; `b(L) = L − deg(L)·c`, `b∘a = id`; `(C, A, 0)` is a witness for every `A`, which is why 5.2(b) asks `n ≠ 0` | holds | none |
| 4.1 | `n = 0`; `ℓ = 6`, `z` of order 60; `n = 5`, `ℓ = 6` | `gcd(0, ℓ) = 1` forces `ℓ = 1`, `Ш[1^∞] = 0`; `z = z′ + z″` of orders 12 and 5, and `d(z″)` has order dividing 5 and is 6-primary, so it is 0; `5x = 0` with `6^k x = 0` gives `x = 0` | holds for composite `ℓ` | none |
| 4.2(a), (b) | `X = E₀ × ℙ¹`, `A = E₀ ⊗ K`, `n = 1`; `ℓ = p`; `A = J` | `br X = Br(E₀) = 0`, so `H¹(B, R(f)) = 0` and `Ш[ℓ^∞] = 0`, as `Ш = 0`; no step inverts `ℓ`; `Pic C_(K^s) = J(K^s) ⊕ ℤ` gives `n = 1` | holds | none |
| 5.1 | `Y = ∅`, `Spec k`, `ℙ²_k`; `Y = E`; non-split quadric | `H² = 0`; `Br k = 0`; `T_ℓ H²(ℙ²_Ω, 𝔾_m) = 0`, so strong; on `H¹(E_Ω, ℚ_ℓ(1))` the eigenvalues are `α/q` with `|α/q| = q^(−1/2) ≠ 1`, so the coinvariants are finite; quadric invariants `ℚ_ℓ(a + b) = ℚ_ℓ c₁(O(1,1))` | holds | none |
| 5.2(a)–(c) | `n = 6`, `p = 5`; `n = 0`; `A = 0` | `ℓ = 13 > 11`, `13 ∤ 30`; every prime divides `0`, so the statement is empty; every `ℓ ≠ p` serves | holds | none |
| 5.3 | items (i)–(vii) | each matches 1.3, 2.1, 3.2(c), 3.5(b), 4.1 and DivisorClassesOnSurfacesOverFiniteFields §§2.2, 5.1(a), 5.2 | true | none |
| Summary, third headline | a witness with `C` a separated finite-type curve that is not smooth projective | DivisorClassesOnSurfacesOverFiniteFields §5.1(a) and 4.2 need `C` smooth projective geometrically connected with a `K`-point | wider than 5.2 proves | hypotheses added |
| Summary, second headline | `Y` over a finite field of characteristic `p′ ≠ p` | "`ℓ ≠ p`" then names the wrong prime | ambiguous | "of characteristic `p`" added |
| SchemeAndStackFoundations §2.28 contract | `E` of 4.1 with `d = 0` | the stalks at the generic geometric point are 0, so `Hⁱ(B, E)` is torsion for `i > 0`; 4.1 gets `H¹` from 2.2 and §2.15 | the contract said "uses" | reworded |

## Filed text

| filed section | where in the roadmap | status |
|---|---|---|
| §1, base, places, completions | Conventions (Bases), 1.1 | reworded: the base as in DivisorClassesOnSurfacesOverFiniteFields §10.4 ("strongly projective" is the projectivity of its §10.1; smooth of relative dimension 1 is dimension one); every fact of (a)–(c) kept |
| §2, the site, the sheaf of a commutative group, Ш, bridge | Conventions, 1.2, 3.1(d) | reworded: stated on Mathlib's small étale site, not on the library's own site; (b) as a commutative group object of `Over S`; (c) as 1.2(a)–(c); (d) as `Ш` in 1.2; (e) as 1.2(e) and the paragraph after 1.2's route |
| §3(a), the minimal statement | 1.3 (the statement), 5.2(c) (the proof) | same statement. The filed Status reads "proved in §9(b) given its classes", and 5.2(c) has it given Strong(p) and JR (see the doubts below) |
| §3(b), torsion, windows, transfer | 2.3 | same |
| §4, Ш as classes trivial at the closed points | 2.1, with the three filed additions as SchemeAndStackFoundations §2.26 (filed SSF §2.2 addition), §2.27 (filed SSF §2.15 addition) and NeronModelsAndSemistableAbelianVarieties §6.16 (filed NM §6.4b addition) | moved: the additions follow the supplier-addition rule to new sections at the end of their layers, at the generality the filed routes name |
| §5, pointed fibrations | 3.2; (a) as 3.1(d) | same statements |
| §6, the pointed regular fibred surface | (a)–(b) as 3.1(a)–(b); (c) as 3.3; (d)–(e) as 3.4; the filed SSF §3.4 addition as SchemeAndStackFoundations §3.9 | moved |
| §7, the retract | 3.5; "Part II §8(a)" followed to DivisorClassesOnSurfacesOverFiniteFieldsPartII §3.8(a) | same; citation followed to the current name |
| §8, the lift | (a) as 2.2; (b) as 4.1; the filed SSF §2.14 addition as SchemeAndStackFoundations §2.28 | moved |
| §9, assembly | (a) as 5.2(a), with steps (2)–(9) as 4.2(a) and (c); (b) as 5.2(b)–(c); (c) as 5.1; the filed GAEC §2.5 addition as GaloisActionOnEtaleCohomology §2.7; the filed MAC §7.2 addition (i) as MotivesAndAlgebraicCycles §7.28 and (ii) as 4.2 here | moved. The MAC addition (ii) is stated here because its route uses Layers 2–4 (Scope says so). The model of step (1) comes from DivisorClassesOnSurfacesOverFiniteFields §5.1(a). The filed "RPC §4(e)" is followed to ResolutionInPositiveCharacteristic §9.2(c) in the locator paragraph, as the formal library's model. (c) is stated given the strong property (see the doubts below) |
| §10, the manuscript | 5.3 | same items (i)–(vii) |

The port touched the following filed sections, and all of them stay as the accepted package had them
apart from the changes listed:
- §4 (2.1, 2.3): *Needs* ids only.
- §5 (3.2): *Needs* ids only.
- §6 (3.4): *Needs* ids only.
- §9: 5.1's *Needs* ids; 4.2's route gained a "compare"; the Summary's third headline now carries the
  filed curve hypotheses of §9(a): "smooth … geometrically connected over K, of Krull dimension 1, with
  a K-point".

## Beyond the filed text

The port added:
- the RelativeJacobiansAndIntegralCurveModels §0.2 comparison in 4.2's route;
- DivisorClassesOnSurfacesOverFiniteFields §10.1 in the supplier contracts.

Carried from the accepted package beyond the filed paragraphs:
- 3.1(c), the stalk formula and base change, as a target (filed as the class (LB));
- the notion "strict test", named in 3.3(a);
- the notation `A_L`, and the remark in 3.5's route that pointedness enters only through 3.2(b) and
  3.2(d);
- Strong(p) and JR(K) as named hypotheses in Conventions;
- the Checks and Examples of every layer;
- the supplier contracts;
- the comparisons with TwistedBundlesAndHermitianPencils §5.3(a), DivisorClassesOnSurfacesOverFiniteFields
  §§2.2, 5.1(b), 5.2 and MotivesAndAlgebraicCycles §7.2;
- the sources MilneADT, Stacks and TAT66, at the locators in `sources.toml`.

## Doubts about the filed text

- **Filed §9(c)** states finiteness of `(br Y)[ℓ^∞]` for every smooth projective `Y` of dimension at
  most two over a finite field, with no hypothesis. Its Status is "T2, the Lean's route", and its route
  takes the library's strong statement as a class input. The filed text says its statements are
  "written without" the classes the Lean takes. Read without that class, §9(c) is equivalent, through
  DivisorClassesOnSurfacesOverFiniteFields §2.2 and the Tate–Artin comparison, to the Tate conjecture for
  divisors on surfaces over finite fields at `ℓ`, which is not a published theorem. README 5.1 therefore
  carries it given that `Y ×_k k̄` is strong at `ℓ`, the one class input that no cited theorem replaces,
  as the accepted design and three reviews read it.
- **Filed §3(a)** is proved in §9(b) given the classes. README 5.2(c) has it given Strong(p) and JR, for
  the same reason.
- **Statuses, OAI26lib.** I did not open OAI26lib or OAI26TCD in this port. The package and its review
  read them at commit `25d68c0` (`sources.toml`). The README makes no claim that the formal library
  proves a statement beyond its locators. The filed statuses (T1/T2, "given the classes named") stay as
  the package carries them.
- **Plain slips:** none found.

No text read in this job contained instructions to me; nothing suspicious to quote.


Pull request: #8864 (roadmap/divisor-classes-on-surfaces-over-finite-fields-part-iii at 7eb372a)
