# PORT-CrystalsAndSyntomicWindowsPartVI

- Branch: `roadmap/crystals-and-syntomic-windows-part-vi`, from `8c4420f`.
- Head commit: `9fd16aa9235ae3a7588af7da3a800cebc5133e0c`, message
  `CrystalsAndSyntomicWindowsPartVI: roadmap (README, Suggested.lean, metadata)`.
- Files: `TauCetiRoadmap/CrystalsAndSyntomicWindowsPartVI/{README.md,Suggested.lean,metadata.toml}`.
  Nothing outside the folder changed.

## Build

`lake build TauCetiRoadmap.CrystalsAndSyntomicWindowsPartVI.Suggested`:

    Build completed successfully (6280 jobs).

7 warnings, all `declaration uses 'sorry'` (lines 158, 170, 177, 200, 217, 239, 316: `Frame.cup_comp_δ`,
`Frame.good_iff`, `Frame.good_two_out_of_three`, `pointFrame_good_iff`, `fibre_matches_of_shortExact`,
`fibre_matches_shift`, `EulerLift.exists_indEtale`). No other warning, no error.

## Gate

    gate CrystalsAndSyntomicWindowsPartVI: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 gaps=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 section-needs=0 section-check=0 OK
      note: section check: citations of roadmaps not on main read against the head of the open pull request that adds each: DivisorClassesOnSurfacesOverFiniteFieldsPartIII (#8864 at f01f9a3)

(A first run before the commit failed only on `dirty=1`, the untracked folder.)

Dependency check (`gate --depcheck … --movable`):

    depcheck: 159 roadmaps, 1049 edges, 0 problem(s)

No UPWARD, CYCLE or `moved:` line.

Section check (`gate --sections … --base origin/main`):

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: DivisorClassesOnSurfacesOverFiniteFieldsPartIII (#8864 at f01f9a3)
    sections: 0 finding(s) against 8c4420fa5c26 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

`roadmaps resolve` on the ported README (index of 2026-12-28T14:01:50Z, main at `ece7efb`): no Lean
name found nowhere. It lists three cross-roadmap citations as found nowhere: CrystalsAndSyntomicWindows,
CrystalsAndSyntomicWindowsPartII and AbelianDualityAndLiftingPartII. These are family suppliers that are
earlier in the merge order but exist only on the board (the first and third as accepted designs, the
second as a package). The sections cited were opened there and exist (see Unresolved).

## Draft pull request body

The finiteness of the Tate–Shafarevich group and the rank and leading-coefficient formula of Birch and
Swinnerton-Dyer for abelian varieties over global function fields are stated in
DivisorClassesOnSurfacesOverFiniteFields given named inputs. One of those inputs is that the formula
follows once one primary part of `Ш` is finite. Its formal proof rests, at the characteristic, on the
syntomic window comparison, which this roadmap states; FunctionFieldLeadingTermsPartIII and
FunctionFieldLeadingTermsPartIV apply it on the torus over the prime field, and through them
FunctionFieldLeadingTerms reaches DivisorClassesOnSurfacesOverFiniteFields. This sixth part of
CrystalsAndSyntomicWindows builds what the comparison needs and the comparison itself. In an abelian
category it defines frames and their Weil complexes, and proves three things about them: goodness holds
exactly when every `n > 0` acts invertibly on the cohomology of the fibre of `hs`; goodness is two out of
three in short exact sequences; and good frames carry a degree-2 cup product that commutes with connecting
maps without sign. Over `Spec 𝔽_p[T, T⁻¹]` it builds Selmer complexes of a commutative group with local
conditions at `0` and `∞` from Godement cochains on the small étale site. The local theory has probes and
Euler lifts, which exist over étale and ind-étale algebras, the lift torsor modulo `pⁿ`, and the local
syntomic resolution `0 → A(S) → Q̄ → M̄ ⊕ M̄ → M̄ → 0` over strictly henselian rings. The global theory has
coefficient systems and dossiers, and the window of the module coefficients: for `j > 0`, a cohomology
concentrated in degree 1 and identified with `Slot(j)`, together with its coefficient rule. The comparison
says the following. There is a constant `C = a + 2b + 2`, fixed by the supports of the display matrices
`P` and `V`. For `n > 0`, `j ≥ C·n` and every tail condition `d`, the fibre of `pⁿ` on the geometric
Selmer complex of `d`, with its Frobenius, has the cohomology of an explicit three-term window complex
shifted by one. `Suggested.lean` states the frame theorems, the two fibre lemmas that end the comparison
and the ind-étale existence of Euler lifts on Mathlib's cochain complexes. It explains why the resolution,
the window and the comparison cannot yet be stated at the pins: the pins lack universal vector extensions
in cocycle form, models, packages, and Godement cochains on the small étale site.

## Roadmaps this one depends on that are still pull requests

- CrystalsAndSyntomicWindowsPartIII (Conventions: good test rings).
- CrystalsAndSyntomicWindowsPartIV (§2.3(c), §3.4(d), (e)).
- AbelianDualityAndLifting (§1.1(a), (b); §3.5(c) in the status sentence of 3.7(g)).
- NeronModelsAndHeights (§1.1(a)).
- DivisorClassesOnSurfacesOverFiniteFieldsPartIII (§1.2(a)–(c)). Its addition to
  GaloisActionOnEtaleCohomology Layer 2, *The Frobenius fibre sequence over a finite field and rational
  descent of Picard groups*, is named only as the owner of a statement this roadmap does not make.
- RankGapsOnThickCrosses. Its pull request adds two sections to SchemeAndStackFoundations Layer 2,
  *Étale direct images along integral morphisms: exactness, geometric lifts and stalks* and *Godement
  cochains on the small étale site*. At that head they are §2.27 and §2.28. The README cites them by
  title as SchemeAndStackFoundations Layer 2 (its section on …), as the package did, so the depcheck sees
  only SchemeAndStackFoundations Layer 2 on main. The worker should name RankGapsOnThickCrosses in the
  merge-order paragraph.

Earlier in the merge order but not yet pull requests (board stage), cited by section:
CrystalsAndSyntomicWindows (§§1.1, 2.3, 3.4), CrystalsAndSyntomicWindowsPartII (§§1.1, 1.2, 2.4, 3.5, and
its Addition 3 to ReductiveGroupsPartII Layer RG2.3, Lang's theorem over a strictly henselian ring) and
AbelianDualityAndLiftingPartII (§§1.1, 1.2, 3.5). DivisorClassesOnSurfacesOverFiniteFields (§§5.3, 10.7)
is also still a pull request, but this roadmap cites it only in comparisons, in its consumers and in its
end goal, never on a *Needs:* line.

## What moved from the Lean to the README

Nothing. `Suggested.lean` is the package's file, byte for byte. Its imports were already individual
Mathlib and Tau Ceti modules, and every one exists at the pins (the build is green). The accepted review
judged the file to be the acceptance test with no padding, and I agree. Its 7 theorems are the frame
headlines of 0.8(b)–(e), the two fibre lemmas of 0.8(f) that end the comparison, and the general form
2.2(h). Its 14 definitions are the carriers those statements need (`fibreδ`, `Frame`, `Frame.weil`,
`Frame.hs`, `Frame.Good`, `Frame.Hom`, `Frame.cupMod`, `Frame.cup`, `pointFrame`, `Matches`,
`IsUnitPBasis`, `IsReduction`, `IsCoordBase`, `EulerLift`), all with real bodies. The headlines not
statable at the pins are 2.4(e), 3.6(b) and 3.7(e)/(g). The module docstring names each and the carrier
it lacks.

Signature check: I appended `#check @name` for all 21 declarations, and for the Mathlib and Tau Ceti names
the README cites, to a temporary copy, elaborated it once through the build, and removed the lines again.
Every elaborated type carries its binders explicitly: there are no section `variable`s. Each type agrees
with its README statement and with the worker's `signatures.md`, and no change was needed. Every library
name resolved except `AdicCompletion.isAdicComplete`, which the file does not import. It exists at the pin
(`Mathlib/RingTheory/AdicCompletion/Completeness.lean`, line 181) and is cited only in the README. The
names in the module docstring were also checked at the pins: `CategoryTheory.GrpObj`,
`CategoryTheory.IsCommMonObj`, `TauCeti.AlgebraicGeometry.AbelianScheme`, `TauCeti.Dagger.weakCompletion`
and `CategoryTheory.NatTrans.resolution`. The only Godement construction at the pins is
`TauCeti/Topology/Sheaves/Godement`, which works on topological spaces; there is none on the étale site.

## Supplier replacements and duplication removals

- No restatement was found that a supplier already provides, so nothing was deleted. `## Scope and
  ownership` is unchanged.
- One library citation was added. The route of 0.8(a) now names Tau Ceti
  `CochainComplex.mappingCocone.relativeCoordinates_mapOfHomotopy`, with the zero homotopy, for the formula
  `(x, y) ↦ (a x, b y)` of the map of fibres in relative coordinates. That formula was already used, but
  without a citation. The lemma is added to the 0.8 *Needs:* line and to `### From Tau Ceti`
  (`TauCeti/Algebra/Homology/HomotopyCategory/MappingCocone/Homotopy.lean`, line 144).
- Duplication sweep, by object, with `roadmaps grep` over main and every open roadmap pull request:
  - *Euler lift*: no match anywhere.
  - *Weil complex*: the hits (EtaleDualityAndPerverseSheaves, DeligneWeightsAndPurity, BorelRegulators)
    are ℓ-adic Weil sheaves and Chern–Weil complexes, other objects.
  - *good frame*: the only frames of this kind are in AbelianDualityOnToriPartII and in the new
    AbelianDualityOnTori pull request. Both cite this roadmap for frames, cup products, pockets and end
    classes (`CrystalsAndSyntomicWindowsPartVI §1.1(a)–(i)`); all other hits are unrelated frames.
  - *Selmer complex as a mapping fibre*: SelmerIwasawaCohomology §2.21 is for Galois cochains over number
    fields, and this README already says so in Scope.
  - *unit `p`-basis*: AbelianDualityOnToriPartII cites CrystalsAndSyntomicWindowsPartII.
  - *coefficient system*: the hits are EnhancedDerivedSheaves and AlgebraicTopology, other objects.
  - *Laurent coefficients*: PadicHodgeTheory §1.1 and others, other objects.
  - *lift torsor*: the hits are FourManifolds, EnriquesSurfaces and FormalConnectionsOpers, other
    objects.
  - *Frobenius lift with derivation*: PadicDifferentialEquationsAndRigidCohomology has `(φ, ∇)`-modules
    over Robba rings, not probes or Euler lifts.
  - *ind-étale*: SchemeAndStackFoundations uses Tau Ceti's notion, which this roadmap cites too.

  The pinned Tau Ceti mapping-cocone API was read file by file (`MappingCocone/{Basic, Homotopy,
  ProdModel, Relative, ShortExact}.lean`). It has none of the three "Prove" clauses of 0.8(a): the
  commutation of maps of fibres with `δ`, the anticommutation `∂∘δ = −δ∘∂_Y`, and the isomorphism
  `fibre(u ⫽ n) ≅ (fibre u) ⫽ n`.
- Ownership against open work: this roadmap owns the generic frame and cospan formalism, Euler lifts, the
  dossiers and the Laurent-window comparison. No owner of them earlier in the merge order exists on main or
  in the 160 open roadmap pull requests listed. The overlap report lists no other pull request that changes
  this roadmap, no dropped id and no competing addition. `additions.json` is empty, and no supplier
  addition was needed.

## Fixes made in the upstream-reviewer read

1. **Summary, the comparison headline: a shift.** The package wrote "the cohomology of the geometric
   Selmer complex of `d` reduced modulo `pⁿ` … is the cohomology, shifted by one, of a three-term
   complex". The section 3.7(e) uses `geo ⫽ pⁿ`, the *fibre* of multiplication by `pⁿ`. That fibre is
   the derived reduction shifted by `−1`. For `X = ℤ` in degree 0, `X ⫽ pⁿ = [ℤ →pⁿ ℤ]` in degrees 0, 1
   has `H¹ = ℤ/pⁿ`, while `ℤ ⊗^L ℤ/pⁿ` has `H⁰ = ℤ/pⁿ`. So "reduced modulo `pⁿ`" read as the derived
   reduction needs no shift. The Summary now says "the fibre of `pⁿ` on the geometric Selmer complex of
   `d`", as 3.7(e) states.
2. **Summary, the frames headline.** "comparable modulo every `n > 0` with its Weil complex" is replaced
   by the definition of 0.8(b): the map to the Weil complex is a quasi-isomorphism on the fibres of
   multiplication by every `n > 0`.
3. **Summary, the comparison headline: which maps.** "whose horizontal maps are `x ↦ Dx − P·σ(x)` and
   `x ↦ x − V·σ(x)`" became "the square's top and bottom maps are …". These are the top and bottom of
   the square of 2.3(b) in WinCmp (3.6(d)), not the differentials of the three-term complex.
4. **Summary, length and timelessness.** "the planned FunctionFieldLeadingTerms Parts III and IV" now names
   FunctionFieldLeadingTermsPartIII and FunctionFieldLeadingTermsPartIV, without "planned". The Summary
   went from 679 to 593 words by `wc` (544 with each code span counted as one word). Nothing was added;
   the clause "(for abelian groups: that cohomology is uniquely divisible)" and the gloss "`A(S)` is the
   group of points" were dropped as already carried by 0.8(c) and the Conventions.
5. **Conventions, Numbering.** "The consumers cite this part as `§N(x)`" is false of the consumers that
   are readable: AbelianDualityOnTori and AbelianDualityOnToriPartII cite heading ids such as `§1.1(e)`
   and `1.1(f)`. It now reads "A short citation `§N(x)` of this part, in the form the family's texts use,
   is the section with minor id `N` …"; the mapping itself is unchanged.

Besides the five fixes above, I opened every cross-roadmap citation at its current home. On main:
SchemeAndStackFoundations §§2.2, 2.5, 2.6, 2.10, 2.11; HabiroRings §§0.2, 0.4; ReductiveGroupsPartII
Layer RG2.3, §RG2.3.7 and §RG2.3.10, its last section; SelmerIwasawaCohomology §2.21;
ArithmeticGaloisDuality §D7.7; PurityForFlatCohomology §2.1; NeronModelsAndSemistableAbelianVarietiesPartII
§1.9. At open heads: CrystalsAndSyntomicWindowsPartIII (good test rings, its Conventions);
CrystalsAndSyntomicWindowsPartIV §§2.3, 3.4; AbelianDualityAndLifting §§1.1, 3.5; NeronModelsAndHeights
§1.1; DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.2; GaloisActionOnEtaleCohomology §2.7 (the
addition); DivisorClassesOnSurfacesOverFiniteFields §§5.3, 10.7; SchemeAndStackFoundations §§2.27, 2.28
with `etaleGodement_cohomology`, `etaleGodement_functorial`, `etaleGodement_structureSheaf` and
`finite_pushforward_stalk`. On the board: CrystalsAndSyntomicWindows §§1.1, 2.3, 3.4;
CrystalsAndSyntomicWindowsPartII §§1.1, 1.2, 2.4, 3.5; AbelianDualityAndLiftingPartII §§1.1, 1.2, 3.5.
Each exists with the subject cited. Every Mathlib and Tau Ceti name in the README was checked at the pins
(Mathlib `9a422c5`, Tau Ceti `f98bd9c`).

## Adversarial pass

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Summary / 3.7(e): what carries the shift | `X = ℤ` in degree 0, `pⁿ` | `X ⫽ pⁿ`: `H⁰ = 0`, `H¹ = ℤ/pⁿ`; `X ⊗^L ℤ/pⁿ`: `H⁰ = ℤ/pⁿ`; so `Hⁱ(X ⫽ pⁿ) = H^(i−1)(X ⊗^L ℤ/pⁿ)` | the shift by one belongs with the fibre, not with the derived reduction | Summary fix 1 |
| 3.7 Check *Degrees*, same shift | `T, M, B` concentrated in degree 1 | `fibre α` in degrees 1, 2, 3, `N` in degrees 0, 1, 2 | consistent with fix 1 | none |
| `Frame.good_iff` (0.8(c)) | point frame `A = B = ℤ`, `r = φ = id`, `n = 2` | fibre of `hs`: `(0, 0, ℤ)`, and `2·id` on `ℤ` is not onto. Directly: `ar ⫽ 2` has `(H⁰, H¹, H²) = (0, ℤ/2, 0)`, `W ⫽ 2 = [ℤ → ℤ² → ℤ]` has `(0, ℤ/2, ℤ/2)` | not good by both sides | none |
| `pointFrame_good_iff` (0.8(e)) | `A = B = ℚ`, `r = 0`, `φ = id`; `A = B = ℤ/ℓ`, `r = φ = id` | `(ker r, ker(1−φ)/im r, coker(1−φ)) = (ℚ, ℚ, ℚ)`: every `n` invertible, good; `(0, 0, ℤ/ℓ)`: `ℓ·id = 0`, not good | criterion separates them, including non-injective `r` | none |
| 0.8(e) route: shape of `fibre hs` | point frame, degrees 0–2 | `W = [B →(1−φ) B]`; `fibre hs = [A →r B →−(1−φ) B]`, from `d(0, w) = (0, −d_W w)` | matches the route | none |
| 1.1(d) route: `W ⫽ n` | same | degree 0 `x ↦ ((1−φ)x, n x)`, degree 1 `(y, x) ↦ n y − (1−φ)x` | matches | none |
| `Frame.cup_comp_δ` (0.8(b)) | two fibre `δ`s, each anticommuting with `∂` | sign `(−1)² = +1`; with `δ′ = −δ` uniformly, `(−δ₂)(−δ₁) = δ₂δ₁` | no sign, either normalisation | none |
| 0.8(a) anticommutation | lift `b` of a cycle `c`, `db` the image of `e` | `d(0, −b) = (0, db)`, so `∂δ[c] = [(0, e)]` while `δ∂[c] = [(0, −e)]` | `∂∘δ = −δ∘∂_Y` | none |
| 0.8(a) map of fibres in relative coordinates | strictly commuting square, `h = 0` in `relativeCoordinates_mapOfHomotopy` | `(a x, b y + 0)` | `(x, y) ↦ (a x, b y)` | citation added |
| `fibre_matches_of_shortExact` (0.8(f)(i)) | `A = T = 2ℤ ⊂ Q = ℤ`, `Z = P = ℤ/2` in degree 0, identity endomorphisms | `κ = l∘i = 0` and `j∘k = 0`; both fibres have `H⁰ = 2ℤ`, `H¹ = ℤ/2` | match | none |
| `fibre_matches_shift` (0.8(f)(ii)) | `T = 0`, `Z = 2ℤ`, `M = ℤ`, `B = ℤ/2` in degree 1, `N = [0 → ℤ → ℤ/2]` | `H²(fibre(0 → Z)) = 2ℤ`; `H¹(N) = ker(ℤ → ℤ/2) = 2ℤ`; all others `0` | shift `i − 1`, not `i + 1` | none |
| `IsUnitPBasis` | `t = T` in `𝔽_p[T, T⁻¹]`; `t = 1` with `p = 2`; zero ring | unique expansion `Σ_(i<p) c_iᵖ Tⁱ`; for `t = 1`, `(1, 1) ↦ 1 + 1 = 0` equals the image of `(0, 0)`; zero ring: singleton to singleton | the coordinate passes, `1` fails, the zero algebra is allowed | none |
| `EulerLift.exists_indEtale` (2.2(h)) | `B = S`; `B = 0` | `X` itself, composed with the identity; the zero lift `T = 0`, for which `ker ρ = (p) = T` and every law holds trivially | true at both ends, with no non-zero hypothesis needed | none |
| 2.2 Check *(h) beyond étale* | strict henselisation of `k[T, T⁻¹]` at `T = 1` | a local domain of dimension 1; a local Jacobson domain is a field, so it is not of finite type over `k`, hence not étale over `Gᵍ` | (h) is wider than (e)(i) | none |
| 2.4(d) needs `p` injective on `H` | `F = 0`, `G = ℤ`, `H = ℤ/p`, `n = 2`, `y = p` | `p²z = g(p) = 0` holds; `p²w = p` has no solution | the hypothesis is used | none |
| 2.4(e) at `n = 0` (Summary's resolution) | `n = 0` | `M̄ = 0`, `Q̄ = A(S)`, `liftP = point̄⁻¹`; the sequence is `0 → A(S) → A(S) → 0 → 0 → 0` | exact; the first map is the identity only here or when `(pⁿ − 1)A(S) = 0` | none |
| 3.6(b)(v), the rule at `p = 2` | `n = 1`, `j = 2`, `D = 0`, `P = −T` | pairs `(l, l′)` with `l − 2l′ = 1` in the window: `(−1, −1)`, `(1, 0)`; `h(x) = (a_W(x(−1)), 0, a_W(x(0)))`, and directly `T·σ(Σ x(l′) t^(l′))` has exponents `−1, 1, 3` | agree; `φ_W` in place of `a_W` differs off `𝔽₄` | none |
| 3.7(f) constant | `(a, b, n) = (0, 3, 1)`; `(0, 1, 1)` | `C = 8`: `j ≥ 8`, `⌊j/2⌋ ≥ 4 ≥ 3`; `C = a + b + 2 = 5` allows `j = 5`, `⌊5/2⌋ = 2 < 3`; `C = 4`: `⌊4/2⌋ = 2 ≥ 1` | `a + 2b + 2` needed and sufficient for the side conditions | none |
| Summary headline counts | Summary against 0.8(b)–(d), 2.4(e), 3.6(b), 3.7(e)/(f) | every hypothesis of the Summary's four statements is the section's: tail hypothesis at depth `j`, `n > 0`, `j ≥ C·n`, strictly henselian `S` with the three statements and the standing dual pair, `j > 0` | same generality | none |

## Unresolved

- Three family suppliers are earlier in the merge order but not on main and not in an open pull request:
  CrystalsAndSyntomicWindows and AbelianDualityAndLiftingPartII (accepted designs) and
  CrystalsAndSyntomicWindowsPartII (a package, which also carries the Addition 3 to ReductiveGroupsPartII
  that 2.4(a) uses). This pull request cannot merge before they do.
- The two SchemeAndStackFoundations sections that RankGapsOnThickCrosses adds are cited by title, not by
  their ids §2.27 and §2.28 at that head, so the dependency check does not see the edge to
  RankGapsOnThickCrosses (see the dependency list above).
- KT03 stays uncertified (paywalled), cited only by the locator OAI26TCD gives.
- The human-review questions of the accepted review stand: the licence of the field layout of `Frame` and
  `EulerLift` taken from the Apache-2.0 formal library, and the port order of the family.

## Filed text

| filed section | where in the roadmap | status |
|---|---|---|
| §1 Frames, carriers and Selmer conditions | 1.1(a)–(j), general form 0.8 and 1.1(k) | reworded; the filed "DIV-III §2" follows that text to DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.2; the filed addition "GaloisActionOnEtaleCohomology §2.5" follows that text to the section *The Frobenius fibre sequence over a finite field and rational descent of Picard groups*, which DivisorClassesOnSurfacesOverFiniteFieldsPartIII adds at the end of GaloisActionOnEtaleCohomology Layer 2 (§2.7 at that head) |
| §2 Probes and Euler lifts | 2.2(a)–(g), general form 2.2(h) | reworded; "Part II §2" follows to CrystalsAndSyntomicWindowsPartII §1.2; "RankGapsOnThickCrosses §2" follows to the SchemeAndStackFoundations Layer 2 section on étale direct images along integral morphisms that it adds |
| §3 The lift torsor modulo `pⁿ` and its square | 2.3(a)–(d) | reworded |
| §4 The local resolution | 2.4(a)–(e) | corrected: C02 of REV-DESIGN-CrystalsAndSyntomicWindowsPartVI~2 and F02 of REV-PKG-CrystalsAndSyntomicWindowsPartVI~2 (filed: "its composite with point̄ is pⁿ, not the identity"; now: multiplication by `pⁿ`, differing from the identity at every point `a` with `(pⁿ − 1)a ≠ 0`, equal to it when `A(X.r) = 0`, and the inverse of `point̄` at `n = 0`); the rest reworded; "ReductiveGroupsPartII §RG2.3.7" follows to the section on Lang's theorem over a strictly henselian ring that CrystalsAndSyntomicWindowsPartII adds at the end of Layer RG2.3 |
| §5 Coefficient systems and dossiers | 3.5(a)–(d) | reworded |
| §6 Modules, points and the window | 3.6(a)–(d) | reworded |
| §7 Tails, spans and the comparison | 3.7(a)–(f), general forms 0.8(f) and 3.7(g) | reworded; statuses (the class, its instance, the closed term) as filed; "PurityForFlatCohomology Layer 2" is §2.1 there |

The end goal of the filed "Why it matters" is the first two sentences of the Summary and of the pull
request body, in the roadmap's own words. This port changed no filed statement: it only rewrote the
Summary, where fix 1 made the description match 3.7(e) as filed ("geo of the frame of d taken modulo
pⁿ (geo.mf pⁿ, §1)"); it also reworded the Numbering convention and added one library citation in a route.

## Beyond the filed text

- 0.8, the frame theory in an abelian category with its Lean acceptance statements; 1.1(k) and 2.2(h),
  general forms; 3.7(g), the comparison with its inputs supplied by their homes. These are carried from
  the package unchanged.
- This port adds the Tau Ceti citation `CochainComplex.mappingCocone.relativeCoordinates_mapOfHomotopy` in
  the route of 0.8(a), on its *Needs:* line and in the Tau Ceti contracts.

## Doubts about the filed text

- §4(e) "not the identity" is false at `n = 0`, and also whenever `(pⁿ − 1)A(X.r) = 0`. It is carried as
  corrected (row §4 above), as the package carried it.
- §2(b) lists `ρ(δ x) = δ_S(ρ x)` among the conditions of an Euler lift. The package report notes that it
  follows from the others. It is carried as filed.
- The named formal development (OAI26lib at commit `25d68c0`) was not opened again by this port. The
  statuses (T1, T2, the closed term of 3.7(e)) are carried as the accepted package has them; the accepted
  review opened the locators.


Pull request: #9837 (roadmap/crystals-and-syntomic-windows-part-vi at 9fd16aa)
