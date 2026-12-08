# PKG-WeakFactorizationOfBirationalMaps

This job expands the accepted design (`packages/WeakFactorizationOfBirationalMaps/design/`, accepted by
REV-DESIGN-WeakFactorizationOfBirationalMaps~4, head adbf69b) into the package: `README.md`, `Suggested.lean`,
`metadata.toml`, with `sources.toml` and the `gaps` list of `design/plan.json` updated. Starting point: board
d13624c82; content main ee5214c; pins Mathlib 1b1ccf4 and Tau Ceti 2fd255d (the design plan's `baseline` hashes
equal these pins); merge order line 466, right after ToricWeakFactorization.

No layer, target, Check or worked example of the design was dropped. The README keeps the design's nine layers
and section numbers (0.1–8.5). The changes are the three notes of the accepting review, one locator error found
here, the statements that the Lean form of 8.5 needs, one ownership citation (deformation to the normal cone),
and reorganization of the opening.

## Headline theorems

| headline | README | status |
|---|---|---|
| Weak factorization of proper birational maps of separated regular Noetherian quasi-excellent ℚ-schemes, respecting an open on which the map is an isomorphism, with a projectivity index | 8.5 | **stated**: `exists_weakFactorization` |
| Functorial weak factorization of blowings up with a normal crossings boundary (a section of `Fact_rs → Bl_rs` over ℚ) | 8.4 | **not statable**: the objects carry a normal crossings divisor and the centres have normal crossings with it in the étale-local sense; the arrows are regular surjective morphisms of schemes. Mathlib and Tau Ceti have neither normal crossings divisors (SchemeAndStackFoundations §4.17 plans them) nor regular morphisms of schemes (ResolutionOfSingularitiesCharacteristicZero §7.0; Tau Ceti has only the ring version `RegularAlgebraMap`). The case D₂ = ∅ was not stated in its place (it would be a weakened substitute). |
| Toroidal weak factorization of proper toroidal birational maps, and its functorial form | 7.2, 7.3 | **not statable**: toroidal schemes, their cone complexes and toroidal blow-ups need log structures, absent at the pins (ToroidalEmbeddings plans them) |
| Torification (relatively affine simple actions, free on a dense strongly equivariant open), with toroidal quotients | 4.4, 3.3 | **not statable**: actions of `D_L` (L finitely generated abelian) on schemes over a non-affine base; the quotient `X ⫽ D_L` as the relative spectrum of the degree-zero part of an L-graded quasi-coherent algebra (Tau Ceti has only ℕ-graded relative spectra, `TauCeti.AlgebraicGeometry.gradedRelativeSpec`); toroidal schemes |
| Luna's fundamental lemma for diagonalizable groups | 2.3 | **not statable**: the same quotients; stabilizer group schemes of an action (Tau Ceti `TauCeti.stabilizer` is the stabilizer of a section, not the inertia group scheme `I_X`); special orbits; `H₁` of the derived base change of the cotangent complex to a residue field |

The module docstring of `Suggested.lean` names the four unstatable headlines and what each lacks.

## Suggested.lean

Declarations: `IsProperBirational` (0.1), `IsBlowupAlongRegularCentre`, the structure `WeakFactorization` and
`WeakFactorization.IsProjectivityIndex` (0.4), and `exists_weakFactorization` (8.5). There is one `sorry`, the
theorem; every definition has a real body on Mathlib/Tau Ceti carriers. The file has no `set_option`, no
`example`, and no sorry'd data.

- A proper birational map is a Mathlib `AlgebraicGeometry.Scheme.PartialIso` whose graph closure is proper over
  both factors. The closure is the scheme-theoretic image (`Scheme.Hom.image`, `imageι`) of
  `prod.lift φ.source.ι (φ.iso.hom ≫ φ.target.ι)`. README 0.1 says why this is the reduced closure of the graph
  under the theorem's hypotheses.
- The theorem's open is the source of the partial isomorphism.
  - README 0.1 has a new item, *representatives and opens*: for reduced separated X₁, X₂, φ is an isomorphism on
    U exactly when U lies in the source of a representative, and `U ∪ U₁` is then such a source.
  - A new Check shows that separatedness of X₁ is needed here: the doubled-origin line mapping to `𝔸¹`.
  - README 0.4 explains why respecting the source loses nothing. So the README's statement for every U and the
    Lean statement for sources are equivalent.
- Quasi-excellence is written out in the hypotheses: for every affine open, `TauCeti.Excellence.IsGRing` plus
  open `TauCeti.Excellence.regularLocus` for all finite type algebras. This copies SchemeAndStackFoundations
  §0.21's `IsQuasiExcellentScheme` without declaring a second definition of it.
- "ℚ-scheme" is written as "every residue field has characteristic zero". The Conventions now prove the
  equivalence with having a morphism to Spec ℚ. This form avoids the universe trap of
  `Nonempty (X ⟶ Spec (CommRingCat.of ℚ))` in `Scheme.{u}`.
- Quasi-excellence of the terms is not part of the conclusion. Every term is a blow-up of X₁ or X₂ along a
  coherent ideal (by the projectivity index), hence quasi-excellent (SchemeAndStackFoundations §0.21,
  permanence under finite type algebras). README 8.5 and the docstring say this.
- `WeakFactorization` requires every inclusion of U to have dense image (`IsDominant`). Without it the chain
  `X → X ⊔ C ← X`, blowing up a whole component C, would pass. This is a new Check in 0.4.

Imports: `Mathlib.AlgebraicGeometry.Birational.Birational`, `Mathlib.AlgebraicGeometry.IdealSheaf.Subscheme`,
`Mathlib.AlgebraicGeometry.Morphisms.Proper`, `Mathlib.AlgebraicGeometry.Noetherian`,
`TauCeti.AlgebraicGeometry.Scheme.Regular.Scheme`, `TauCeti.AlgebraicGeometry.Blowup.IdealSheaf`,
`TauCeti.RingTheory.RegularLocalRing.GRing`, `TauCeti.RingTheory.RegularLocalRing.Locus`. There is no bare
`import Mathlib`. The four Tau Ceti modules already had up-to-date object files, so no targeted build was
needed.

**Elaboration.** `lake env lean <absolute path of Suggested.lean>`, run from the content checkout, took 3.3 s.
Its output, verbatim with the path made repository-relative:

    packages/WeakFactorizationOfBirationalMaps/Suggested.lean:143:8: warning: declaration uses `sorry`

That is exactly one `sorry` warning, at `exists_weakFactorization`, and no other message.

**`#check @` pass.** A scratch copy with `#check @` for every declaration (structure, constructor, `step` field)
and `#print` for the two predicates was elaborated twice: after the first draft and after the last docstring
edit. Apart from line numbers, the two outputs are identical. Each signature carries all its binders: there is
no section `variable`, the instance hypotheses (`IsRegular`, `IsNoetherian`, `Scheme.IsSeparated`) are in the
theorem's own signature, and `IsBlowupAlongRegularCentre` unfolds to
`∃ Z e, e.hom ≫ Z.blowupToBase = f ∧ IsRegular Z.subscheme ∧ Disjoint ↑Z.support S`. I compared each type with
its README statement and changed nothing. As in other `module` files without `public section`, the definitions
print as `private def`; the gate accepts this.

## Review notes applied (REV-DESIGN~4)

- **C01 (8.3, first item): applied.**
  - The composite `W^can_{i±} → W^res_{i±} → W_{i±} → X₂` is now the blow-up of a functorial coherent ideal
    `J^X_{i±}` of the regular X₂ (0.2, composites of projective morphisms).
  - Since it factors through the proper birational `W_i → X₂` and `W^tor_{i±} → X₂`, 0.2's "blow-ups through a
    modification" gives `J̃^can_{i±} = J^X_{i±}·O_{W_i}` and `J^can_{i±} = J^X_{i±}·O_{W^tor_{i±}}`.
  - The README says the composite item of 0.2 is stated over a regular base while `W_i` is in general singular.
- **C02 (0.3): applied.** "Permissible for D" is now defined only for a strict normal crossings D (AT2019 §2.3 and
  §2.3.1, whose boundary is a simple normal crossings divisor). The first Prove item says "permissible for a
  strict normal crossings D". The principalization gap in the README and in plan.json now says "D strict normal
  crossings, by blow-up sequences permissible for D".
- **N01 (4.4 Needs): applied.** The line is now "*Needs:* 1.4, 4.3; …", matching plan.json (which already had
  `target:1.4`).

## Other corrections and changes

- **Locator error (0.4), corrected.** The design cited the projectivity index as "Abramovich–Karu–Matsuki–
  Włodarczyk, Theorem 0.1.1 (2) and Theorem 0.3.1 (2)". In the published text (akmw2002 lines 68–73 and
  127–136), clause (2) of both theorems is "ϕ_i are isomorphisms on U". The index is the paragraph closing
  Theorem 0.1.1 and clause (5) of Theorem 0.3.1, both with projective morphisms.
  - README 0.4 now cites those, adds the locator "Theorem 0.3.1 (1)–(3)" for the definition of a weak
    factorization, and notes that for regular X₁, X₂ projective morphisms and blow-ups give the same index
    (0.2).
  - The manifest's `cited_for` was updated to match.
- **Opening.** The overview was 621 words with the guide to the layers. The guide now stands under
  `## How to read the build`, leaving an overview of 504 words. The guide adds a sentence on which layers depend
  on which, checked against plan.json's prerequisites:
  - Layers 2–4 and 5–6 rest on Layer 1 and not on each other.
  - Layer 7 needs only 0.4 and its suppliers.
- **Conventions.**
  - The ℚ-scheme equivalence and the Lean form of quasi-excellence are stated.
  - The "Names" bullet lists the five `Suggested.lean` declarations.
  - Noetherian names Mathlib `AlgebraicGeometry.IsNoetherian`.
- **1.2.** The vague "Tau Ceti's orbit of x is the set-theoretic orbit above" now names
  `TauCeti.SchemeAction.orbit` (the image of the orbit morphism of a section, the union of the orbits of the
  points `x(s)`) and `TauCeti.stabilizer` (fibre over s = `G_{x(s)}`). The Needs line, Layer 1 Dependencies and
  the Tau Ceti contract name them instead of a folder.
- **6.2.** "removed from `B°`" was reworded "which `B°` omits".
- **Supplier contracts.**
  - The three gap paragraphs now begin exactly `What <Supplier> must provide (gap:<slug>):`, with the target
    section moved to the end of the paragraph.
  - Mathlib and Tau Ceti entries were added for every library name the new text uses.
  - SchemeAndStackFoundations gains §5.5 and the finite-type permanence of §0.21.
- **plan.json.** Only `gaps` changed: the `needs` and `detail` of `functorial-principalization-of-monoidal-triples`
  now say the boundary is strict normal crossings (C02). The slugs, suppliers and sections are unchanged. A
  `jq -S 'del(.gaps)'` diff of plan.json before and after is empty.

## Duplication sweep (by object)

Searched with `roadmaps grep` (main and the 403 open heads), by reading the closest roadmaps at their heads
(ToroidalEmbeddings, ToricWeakFactorization, WeightedBlowUps, ConeComplexesAndSubdivisions, LocalUniformization,
IntegralClosureOfIdealsAndReductionsPartII; SchemeAndStackFoundationsPartII by grep), and by grepping the pins.

| object | found elsewhere | action |
|---|---|---|
| deformation to the normal cone of a closed immersion | SchemeAndStackFoundations §5.5 on main (`Bl_{X×∞}(Y×ℙ¹)` minus the strict transform, fibres Y and `C_X Y`) | **ownership moved, nothing deleted.** 6.3 now says `B_I ∖ X₁` is §5.5's deformation with 0 and ∞ exchanged. It keeps only the compactification `B_I` with its 𝔾_m-action, projective embedding and semistable loci, which §5.5 does not state. Cited in 6.3's Needs, Layer 6 Dependencies, Scope and the SchemeAndStackFoundations contract. |
| proper birational maps (graph closure proper over both factors) | Mathlib has `PartialIso` only; no roadmap defines them (hits are uses, e.g. ResolutionOfSingularitiesCharacteristicZero's summary) | kept (0.1) |
| projective birational morphisms to a regular scheme are blow-ups | no roadmap (hits in GeometricFreyMazur, EllipticKTheory, CrystallineCohomologyPartII are other statements) | kept (0.2) |
| composites of blow-ups, U-admissible blow-ups, domination | LocalUniformization §3.2, SchemeAndStackFoundations §4.12 | already cited |
| quotients by diagonalizable groups | WeightedBlowUps §§0.2–0.3 at its head (affine base) | already cited; Layer 1 builds only the relative quotient on them |
| strongly equivariant morphisms, Luna's lemma | none (SpringerResolutionAndCharacteristicCycles' "strongly equivariant" D-modules and the Luna slice-theorem references in EquivariantIntersectionTheory and SchemeAndStackFoundations are other objects) | kept |
| semistable loci of 𝔾_m on `P(E)` | none (GeometricQuantization's semistable loci are Kähler/Kempf–Ness over ℂ; BridgelandStability's are stability conditions) | kept (5.1–5.2) |
| birational cobordisms, torific ideals | ToricWeakFactorization (fans) and ToroidalEmbeddings name this roadmap as owner of the geometric statements | kept |
| weak factorization | ToricWeakFactorization (combinatorial, cited); MixedHodgeModules, TopologicalMirrorSymmetry, WeightedResolution mention it as a consumer or a need | kept |
| orbits and stabilizers of sections | Tau Ceti `TauCeti.SchemeAction.orbit`, `TauCeti.stabilizer` | named and compared in 1.2 (no target of this roadmap restates them) |

No declaration of `Suggested.lean` shares a fully qualified name with a declaration of a roadmap I can read.

- **Removals:** none.
- **Notions moved down from later roadmaps:** none (every supplier is on main or earlier in the merge order).
- **What the README could not support:** nothing; every design target is kept with its route.

Ownership against open pull requests was checked as the brief describes, from their heads, for the open
roadmaps of the given list that share objects with this one. The overlaps file lists no pull request that
changes this roadmap and no dropped id.

## Adversarial pass

One row per statement written or changed in this job (the unchanged design statements were checked by the four
design reviews).

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| `IsProperBirational` / 0.1 | identity of a separated X; `𝔸¹ ⊂ ℙ¹`; identity of the doubled-origin line; Cremona of `ℙ²_ℚ`; X = Y = ∅ | Δ closed, image Δ(X) ≅ X, both projections iso: proper. Graph closure ≅ 𝔸¹, projection to ℙ¹ is the open immersion, not universally closed: fails. Closure of the diagonal has 4 points over the two origins, projection not separated: fails. Γ = blow-up of the 3 coordinate points, proper over both: holds. `∅ → ∅ × ∅` proper | agrees with the 0.1 and 0.4 Checks | — |
| scheme-theoretic image = reduced graph closure (0.1) | `U₁` open in Noetherian X₁, X₁ × X₂ separated | source qc and target qs, so the morphism is qc: support = closure of the image; reduced source gives a reduced image | holds; needs X₁ Noetherian (qc source) | sentence added |
| representatives and opens (0.1, new) | φ₀ = id on `𝔾_m ⊂ ℙ¹`, U = 𝔸¹; doubled-origin line → 𝔸¹ | `U ∪ U₁ = 𝔸¹`, φ = id there, a representative; the two copies map isomorphically but their union maps both origins to 0 | holds for separated X₁, fails without it | Check added |
| `IsBlowupAlongRegularCentre` (0.4) | Z = ⊤; Z = (x, y) on 𝔸²; Z = (x²) on 𝔸¹; Z = (y² − x³); Z = ideal of a component C of `X ⊔ C` | Z = ⊤: subscheme ∅ (regular), Bl = Proj O[t] = X, an iso (empty centre). (x, y): centre Spec k regular, blow-up of the origin. (x²): `k[x]/(x²)` not reduced, so excluded (its blow-up is an iso, x² being Cartier). Cusp: not regular, excluded. Component C: Rees algebra `O_C` in degree 0, Proj ∅, so `Bl(X ⊔ C) = X` | as 0.2 and 0.4 intend | density Check added |
| `WeakFactorization` (0.4) | φ₀ extending to an iso (l = 0); Cremona (l = 2); `X → X ⊔ C ← X` | l = 0: V₀ = X₁, `last` the extension, `ι_last = φ₀`. Cremona: V₁ = blow-up of 3 points, step 0 runs V₁ → V₀, step 1 V₁ → V₂, centres the coordinate points, regular, off the torus. Third chain: every field holds except `isDominant` (X not dense in `X ⊔ C`) | Lean = README first definition with U = U₁ | README paragraph, Check |
| `WeakFactorization.IsProjectivityIndex` (0.4) | Cremona, i₀ = 1 and i₀ = 0 | i₀ = 1: V₀ = Bl_O X₁, V₁ = Bl_{3 pts} X₁ = Bl_{3 pts} X₂, V₂ = Bl_O X₂, ideals unit off the 3 points. i₀ = 0 would make V₀ = ℙ² a blow-up of X₂ compatible with φ₀, i.e. the Cremona map a morphism, false at the 3 points | holds; the index has content | — |
| projectivity-index locator (0.4) | akmw2002 text | Theorem 0.1.1 (2) and 0.3.1 (2) = "isomorphisms on U"; the index is the closing paragraph of 0.1.1 and 0.3.1 (5) | design wrong | README, Lean docstring, manifest fixed |
| `exists_weakFactorization` / 8.5 | X₁ = X₂ = ∅; `Spec ℚ[t]_(t)` (dimension 1); Cremona over ℚ; `hℚ₂`; quasi-excellence of the terms | ∅: l = 0, everything vacuous. Dimension 1: proper birational ⇒ iso (0.1 Check), l = 0. Cremona: l = 2, i₀ = 1. `Γ → X₂` is proper with dense image, hence surjective, and residue fields of X₂ embed in those of the ℚ-scheme Γ, so `hℚ₂` follows from `hℚ₁` (kept, as in the README: an unused hypothesis, not a finding). Terms are of finite type over X₁ or X₂, hence quasi-excellent | holds; README ⇔ Lean by the 0.1 item | README 8.5 paragraph |
| context of `exists_weakFactorization` | `#check @` | all instance and explicit hypotheses in its own signature; no section variable | holds | — |
| ℚ-scheme equivalence (Conventions) | Spec ℚ; Spec ℤ[1/2]; Spec 𝔽_p; ∅ | ℚ: yes / yes. ℤ[1/2]: 3 not invertible, no map to Spec ℚ / residue field 𝔽₃: no / no. 𝔽_p: no / no. ∅: yes / vacuously yes | agree | — |
| inline quasi-excellence vs SchemeAndStackFoundations §0.21 | Spec R, R Noetherian quasi-excellent; an affine open Spec A of it | A is a finite type R-algebra (qc open immersion), and G-ring and J-2 pass to finite type algebras (§0.21), so "every affine open" equals "a cover by affine opens" | agree | — |
| permissible sequences (0.3, C02) | nodal cubic D, the empty sequence | `D₀ = D` not strict, and simple normal crossings is undefined for it; permissibility is now defined only for strict D | consistent | C02 |
| 8.3 first item (C01) | a wall with weights `(1, 1, −1, −1)` | `W_i` contains the cone `uv = st`, not factorial (V(u, s) not Cartier), so 0.2's factoriality route fails on `W_i`; through X₂ the ideal `J^X·O_{W_i}` exists by "blow-ups through a modification" | repaired route holds | C01 |
| 6.3 vs SchemeAndStackFoundations §5.5 | I = O; I = (x, y) on 𝔸² | I = O: `B_I = ℙ¹_{X₂}`, X₁ = {0} × X₂, complement `𝔸¹ × X₂` = §5.5's M for ∅ with 0 ↔ ∞. I = (x, y): X₁ = Bl₀𝔸², and the fibre of `B_I ∖ X₁` over 0 is the exceptional ℙ² minus a line, `𝔸² = C_{V(I)}𝔸²`, as 6.3's Check says | consistent | citation added |
| 1.2 Tau Ceti orbit and stabilizer | 𝔾_m on `𝔸¹_k`, sections 0 and 1; `𝔸¹_ℤ`, section 1 | section 0: orbit {0}, stabilizer 𝔾_m. Section 1: orbit 𝔸¹ ∖ {0} (generic point included), stabilizer trivial. Over ℤ: image `𝔾_{m,ℤ}` = union of the orbits of the points `1 ∈ 𝔸¹_{𝔽_p}` and the generic one | consistent | bullet rewritten |
| principalization gap (plan.json, README) | AT2019 §2.3 | its boundary is "a simple normal crossings divisor" (abramovich-temkin2019 lines 456–467) | sharpened | gaps only |
| "How to read the build" dependency claims | plan.json prerequisites | 5.x and 6.x ⊆ {0.x, 1.x, 5.x, 6.x}; 2.x–4.x ⊆ {1.x–4.x}; 7.x ⊆ {0.4, 7.x}; 8.x uses all | holds | new section |
| 0.4 Lean paragraph: steps are proper birational | V Noetherian | ideals FG, so `isProper_blowupToBase` applies; iso off the centre; graph closure = graph of the blow-up morphism ≅ source, proper over both | holds | — |

## Checks run

- **Full gate on a scratch copy** (`<scratch>/gatewt/TauCetiRoadmap/WeakFactorizationOfBirationalMaps/` with the
  three package files):

      gate WeakFactorizationOfBirationalMaps: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 metadata=0 stray-files=0 git=1 source-material=0 FAIL
        git: git status --short: fatal: not a git repository (or any of the parent directories): .git

  The only failure is `git`, an artefact of the scratch copy, which is not a repository.
- **Dependency check** (the brief's command on the package README):

      depcheck: 49 roadmaps, 198 edges, 0 problem(s)

  No UPWARD, CYCLE or `moved:` line. The same command on the design README at HEAD gives the same counts, so
  no supplier edge was added or lost; SchemeAndStackFoundations, newly cited for §5.5, was already a supplier.
- **Citations** (`roadmaps resolve` on the package README): no cross-roadmap citation and no Lean name found
  nowhere. The tool does not check library names on this host, so every backticked library name was grepped at
  the pins by hand, and all exist:
  - Mathlib `Scheme.PartialIso`, `.trans`, `Scheme.Hom.image`, `Scheme.Hom.normalization`, `IsProper`,
    `IsSeparated`, `Scheme.IsSeparated`, `IsNoetherian`, `IsOpenImmersion`, `IsDominant`,
    `IsFinite.of_isProper_of_locallyQuasiFinite`, `IdealSheafData.subscheme`, `IdealSheafData.support`,
    `Algebra.H1Cotangent`;
  - Tau Ceti blow-up declarations, `IsModification`, `IsModification.isIso_of_isFinite`, `IsRegular`,
    `Excellence.IsGRing`, `Excellence.regularLocus`, `SchemeAction.orbit`, `stabilizer`,
    `AffineInvariantQuotient.quotient`.
  - The remaining backticked identifiers are mathematical notation or SchemeAndStackFoundations' names
    (`IsQuasiExcellentScheme`, `IsGeometricQuotient`, `IsStrictNormalCrossings`, `IsNormalCrossings`,
    `modification_domination`, and §4.17's name for the passage from normal crossings to strict normal
    crossings), which the resolver finds in that README.
- **Cross-roadmap sections** re-read at their current heads or on main:
  - ToroidalEmbeddings §§1.3, 2.1–2.3 (example (a)), 3.1, 3.4, 3.5, 4.1, 4.4, 4.5 (Cremona Check), 5.1–5.4,
    6.1–6.4, 7.1, 9.1–9.3;
  - ToricWeakFactorization §§2.2 (orientation Check), 5.2, 7.1, 7.3, 7.4;
  - WeightedBlowUps §§0.2, 0.3, 0.5, 4.7; ConeComplexesAndSubdivisions §§1.1, 2.1, 4.2, 6.1;
    LocalUniformization §3.2 (composite, Tag 080B); IntegralClosureOfIdealsAndReductionsPartII §6.5;
  - SchemeAndStackFoundations §§0.3, 0.21, 1.13, 1.17, 4.12, 4.13, 4.17, 5.5;
    ResolutionOfSingularitiesCharacteristicZero §§1.3, 1.5, 7.0, 7.5, 7.6, 7.7; StableReduction §§2.5, 4.1;
    PurityForFlatCohomology §7.4; GroupSchemesOverABase §1.1; EquivariantIntersectionTheory Conventions item 2;
    AdicCoefficientsAndComparisonsPartII §§4.2, 4.3; WeilConjectures §6.2; ArithmeticGaloisRepresentations
    §1.11; LanglandsParameterStacks §2.2.
  - The two RoS gaps still ask for what §§7.6–7.7 do not state: §7.6 has no boundary; §7.7 is not functorial
    and has no regular centres.
- **plan.json gaps:** the README's three `gap:` slugs equal plan.json's three slugs.
- **Sources:** no new work cited and no text missing, so there is no `needs-references.toml`. The manifest
  changed only in `cited_for` and `locator` text (AKMW Theorem 0.3.1 (5); AT2019 §§2.3, 2.3.1; the Lean names).
  `sources check` reports `0 problem(s)`.

## Maintainer notes

- No suspicious instruction was met in any text read.
- 67 GB were free on the state disk at the end. The Tau Ceti imports had object files, so no build ran.
