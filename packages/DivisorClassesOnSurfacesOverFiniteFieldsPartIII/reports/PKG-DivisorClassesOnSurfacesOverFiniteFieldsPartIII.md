# PKG-DivisorClassesOnSurfacesOverFiniteFieldsPartIII

This job expands the accepted design of DivisorClassesOnSurfacesOverFiniteFieldsPartIII (review
REV-DESIGN~2: accepted, 0 findings, one small correction C01 and one format note N01) into a package.

Files written:
- `packages/DivisorClassesOnSurfacesOverFiniteFieldsPartIII/README.md`
- `packages/DivisorClassesOnSurfacesOverFiniteFieldsPartIII/Suggested.lean`
- `packages/DivisorClassesOnSurfacesOverFiniteFieldsPartIII/metadata.toml` (`topic = "math.NT"`, `core = true`)
- `packages/DivisorClassesOnSurfacesOverFiniteFieldsPartIII/sources.toml` (two `cited_for` lists follow the new supplier section ids)
- `packages/DivisorClassesOnSurfacesOverFiniteFieldsPartIII/additions.json` and seven units under `additions/`, plus one Lean declaration (`additions/pic-onto-flat-monomorphism.lean`)

`design/plan.json` is unchanged. Every `gaps` entry is realised as a unit, so none is removed.

The section ids of the design (1.1–5.3) are unchanged. So are the definitions, theorems, Checks and worked examples.

## Headline theorems

From the Summary (README 4.2, 5.1, 5.2). None is statable at the pins, so `Suggested.lean` states no theorem. Its module docstring names each headline and what it lacks.

| Headline | README | Status | What it lacks at the pins |
|---|---|---|---|
| The ℓ-primary implication: finite `H²(X, 𝔾_m)[ℓ^∞]` ⇒ finite `Ш(A/K)[ℓ^∞]` for a regular proper flat pointed fibred surface and a group scheme with a retract through `R¹g_*𝔾_m`, `ℓ` prime to `n` | 4.2(a), (b) | not statable | `Ш(A/K)` (1.2). It needs (i) the étale sheaf of abelian groups of a commutative group scheme, (ii) the completions `K_v` at the closed points of `B` as schemes over `Spec K`, and (iii) the restriction maps on étale `H¹`. Tau Ceti has only the group-valued sheaf of points of a group object on a subcanonical site (`CategoryTheory.GrothendieckTopology.isMulCommutative_uliftYonedaGrp_obj_obj`, TauCeti/CategoryTheory/Sites/NonabelianCohomology/GrpObj.lean), and no `AddCommGrpCat`-valued sheaf on `smallEtaleTopology`. The other carriers exist: `Sheaf.H (GmEtale X) 2`, `Functor.sheafHigherDirectImage` (TauCeti/CategoryTheory/Sites/SheafCohomology/HigherDirectImage.lean:77) and `AddCommGroup.primaryComponent`. |
| Finite ℓ-primary Brauer groups of surfaces from the strong property | 5.1 | not statable | The hypothesis "`Y ×_k k̄` strong at `ℓ`" (TwistedBundlesAndHermitianPencils §4.2) needs Frobenius germs acting on `T_ℓ H²(−, 𝔾_m)`. The pins have neither. TwistedBundlesAndHermitianPencils' own Suggested.lean records the strong property as not statable. The conclusion alone is statable. |
| The minimal finiteness statement given Strong(p) (and JR) | 5.2(a)–(c) | not statable | Strong(p): as above. The conclusion needs `Ш(A/K)`: as above. |

`Suggested.lean` imports four modules, so that the gate's `no-imports` rule passes. It holds the docstring and an empty namespace.

The `#check` comparison is moot for this file, which declares nothing. It was done for the one supplier declaration (below).

## Review notes applied

- **C01 (small correction): applied.** I read DivisorClassesOnSurfacesOverFiniteFieldsPartII at its open head. Its §3.8(a) is the Jacobian retract over an infinite field, the case of infinite `k` of its §3.9(b). Its consumer list names §3.8(a) as what this roadmap uses.
  - The three citations (the Conventions bullet on JR, 3.5(b), Scope) now read §3.8(a); Scope reads "§§3.8(a) and 3.9".
  - The sentence "… is a planned roadmap; the section id cited from it … is that of the text filed for it" is deleted.
  - JR stays a named hypothesis and stays off every *Needs* line. ORDER.txt has Part II at line 536, after this roadmap (535).
- **N01 (format): applied.** "it is earlier in the merge order and does not cite this roadmap" → "It does not use this roadmap."

## Supplier additions

Seven units, one for each `gaps` entry. Each is appended at the end of its layer on main, with the next free id. Applied in the order of `additions.json`:

| slug | supplier | layer | id | title |
|---|---|---|---|---|
| split-low-degree-leray | SchemeAndStackFoundations | Layer 2 | 2.26 | The split low-degree Leray sequence |
| henselian-local-cohomology-all-coefficients | SchemeAndStackFoundations | Layer 2 | 2.27 | Cohomology of henselian local rings with arbitrary coefficients |
| torsion-above-non-torsion-locus | SchemeAndStackFoundations | Layer 2 | 2.28 | Torsion of cohomology above the non-torsion locus |
| pic-onto-flat-monomorphism | SchemeAndStackFoundations | Layer 3 | 3.9 | Surjectivity of Pic along flat monomorphisms (with a Lean declaration) |
| localization-sha-dedekind-finite-type | NeronModelsAndSemistableAbelianVarieties | Layer 6 | 6.16 | The localization description over a Dedekind scheme of finite type over `ℤ` |
| frobenius-fibre-sequence-and-rational-picard-descent | GaloisActionOnEtaleCohomology | Layer 2 | 2.7 | The Frobenius fibre sequence over a finite field and rational descent of Picard groups |
| brauer-finite-from-arithmetic-surjectivity | MotivesAndAlgebraicCycles | Layer 7 | 7.28 | Finite ℓ-primary Brauer groups from arithmetic surjectivity |

How the ids were fixed:
- I checked the last units on main: SSF Layer 2 ends at `### 2.25` (no 2.24 heading or label), Layer 3 at `### 3.8`, NM Layer 6 at `### 6.15`, GAEC Layer 2 at `### 2.6`, MAC Layer 7 at `### 7.27`.
- None of the new ids is mentioned as unused, or after a bare `§`, in its supplier. The roadmap index's copy of main was re-read and has the same last units.
- No open roadmap pull request has a heading with one of these ids in these suppliers (`roadmaps grep '^### (2\.2[6-9]|3\.9|2\.7|6\.16|7\.28) '`). The citation resolver lists NM §6.16 and MAC §7.28 as found nowhere, which is expected for sections the units add. It does not list the SSF and GAEC ids.

How each unit is written:
- Each is in its supplier's form and its supplier's generality, with its own *Needs* line.
- No unit carries a record line.
- The NM unit cites SSF §2.27, which is another unit of this package, and Milne ADT at the locators that NM §6.4b already gives.
- The SSF units cite Stacks tags that this README gives: 59.55.1, 59.57.6, 59.82.6, 59.82.7. I checked each against the cached extraction (Stacks lines 3811, 4172, 7001, 7011).
- The GAEC and MAC units cite no source; they derive from the sections their *Needs* lines cite.
- I wrote the unit text in the supplier's voice; no "this roadmap adds". Each unit's Checks are self-contained, with no reference to this roadmap's sections.

**Lean (SSF §3.9).** SSF's Layer 3 sections carry signatures (§3.4 has `Picard.lineBundleClass_spec_equiv_pic`), so §3.9 gets one declaration, `TauCetiRoadmap.SchemeAndStackFoundations.Picard.lineBundleClass_pullback_surjective_of_flat_mono`. It is written at the end of the file with a fully qualified name, and imports `Mathlib.AlgebraicGeometry.Morphisms.Flat`, `Mathlib.AlgebraicGeometry.Noetherian` and `TauCeti.AlgebraicGeometry.LineBundle.Functoriality`, none of which SSF imports already.
- Merged into a scratch copy of SSF's Suggested.lean (imports in the header, the declaration at the end): `lake env lean` gives 67 `declaration uses 'sorry'` warnings against 66 for SSF's file alone. The new one is at the appended declaration; there is no other message.
- `#check @…` in a scratch file elaborates to `∀ {X Y : Scheme} [IsLocallyNoetherian X] [∀ x, IsDomain ↑(X.presheaf.stalk x)] [∀ x, UniqueFactorizationMonoid ↑(X.presheaf.stalk x)] [IsNoetherian Y] (j : Y ⟶ X) [Flat j] [Mono j], Function.Surjective (LineBundleClass.pullback j)`. That is the README statement: factorial local ring = domain + UFD.
- Not given Lean declarations: §2.26, §2.27 and §2.28 (SSF's Layer 2 carries signatures for some sections only), and the NM, GAEC and MAC units (not statable: `Ш`-type local conditions, derived fibre sequences and the Kummer class are absent at the pins).
  - I tried a Lean form of §2.28 and dropped it. Stalks at geometric points need `Point.sheafFiber` for `AddCommGrpCat` sheaves (a type mismatch), and `Sheaf.H` on the small étale site timed out at instance search without SSF's header. I chose not to state it in a form I could not check.

**Package check.** `additions.package_problems` (worker venv, `content/TauCetiRoadmap` as active) reports `0 problem(s)`. Every record applies at the end of its layer under the id its unit carries, and the README cites each `<Supplier> §<id>`.

**Needs-line form.** On *Needs* lines the new sections are cited as "<Supplier> Layer k (its section on <title>)". Exact ids are used in routes, Dependencies paragraphs, Scope and the supplier contracts.

Evidence: a scratch copy of the README with exact ids on the eight *Needs* clauses (SSF §§2.26, 2.27, 3.9, NM §6.16, GAEC §2.7, MAC §7.28) gives the result shown under "Mechanical checks". The section check applies no supplier unit, so a citation of a section that only a unit adds is unresolved there.

## What the README could not support

- Jacobian retracts stay a hypothesis (JR, 5.2(c)). Their owner, DivisorClassesOnSurfacesOverFiniteFieldsPartII, is later in the merge order (536 against 535). JR is cited in prose only.
- Nothing else. No notion moves down from a later roadmap.

## Duplication sweep and ownership

No removal. Searched by object over main and the 495 open roadmap pull requests (`roadmaps grep`), and in the pins:

| Object | Search | Result |
|---|---|---|
| henselian comparison with arbitrary coefficients | `henselian local ring … (arbitrary\|all\|every) (coefficient\|sheaves)`, `henselian … (restriction\|comparison) … residue field` | no match; SSF §2.15 has torsion sheaves only (Gabber); Tau Ceti has the strictly henselian vanishing only |
| morphisms inducing isomorphisms of strict localisations | `isomorphisms? of strict locali[sz]ations` | no match |
| Frobenius fibre sequence | `Frobenius … fibre sequence\|1 − φ … RΓ\|fibre of 1 −` | only CrystallineCohomology (`N^≥i LWΩ` fibre sequences) and GeneralAlgebraicKTheory (Frobenius pairs), different objects |
| Pic along flat monomorphisms | `Pic … flat monomorphism` | no match; SSF §3.4 has the excision case only |
| torsion above the non-torsion locus | `torsion … (non-torsion\|not torsion) (locus\|stalks)` | no match |
| `H¹(S, R¹f_*𝔾_m) ↪ H²` | `R¹f_*𝔾_m … (H²\|br)`, `H¹(… R¹ … 𝔾_m … (embed\|inject)` | no match; AlgebraicModuliForArithmeticGeometry §7.6.1a and ComplexComparisonPartII §C3.2d.4 compared in 3.2 |
| `Ш` as classes trivial at the closed points | `classes? (trivial\|vanishing) at (every\|the) closed points?` | no match; NM §6.4b over number rings through Néron models (compared in 2.1) |
| arithmetic surjectivity ⇒ finite ℓ-primary Br | `arithmetic surjectivity\|lim_n H²(Y, μ` | DivisorClassesOnSurfacesOverFiniteFields §2.2: the same argument appears inside its route as a step under divisor Tate, not as a statement with this hypothesis. The unit stays. |
| Jacobian witness / retract | `Jacobian witness\|Jacobian retract` | DivisorClassesOnSurfacesOverFiniteFieldsPartII §§3.8, 3.9 own the existence (later in the order); this roadmap owns the witness notion (3.5(b)) and the passage to sheaves (3.5(c)) |

The closest roadmaps of the overlap report were compared by scope: DivisorClassesOnSurfacesOverFiniteFields, TwistedBundlesAndHermitianPencils (Parts II, III), DivisorClassesOnSurfacesOverFiniteFieldsPartII, PurityForFlatCohomology, SchemeAndStackFoundations and TateShafarevichFiniteness. No object has two owners.

Not checked: board packages that are not open pull requests. The worker's index lists none.

## Adversarial pass

On every statement written or changed by this package: the seven units, the Lean declaration, and the README passages changed by C01 and the id rewrite. The unchanged design statements were passed in two review rounds; their tables are in the review reports.

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| SSF §2.26(b) | `f = id` | `R¹id_* = 0`: (b) reads `H¹(D, A) ↠ 0`, `0 ↪ H²(D, A)` | holds | Check |
| SSF §2.26(b) | `ℙ¹_k → Spec k`, rational point | `Pic ℙ¹_k = ℤ → H⁰(k, R¹f_*𝔾_m) = Pic(ℙ¹_(k^s))^(G_k) = ℤ`, onto | holds | Check |
| SSF §2.26(b) | real conic `x² + y² + z² = 0`, no section | `Pic X = ℤ·O(1)`, degree 2; target `ℤ` with generator of degree 1; image `2ℤ` | section needed | Check |
| SSF §2.26(b) | `Spec k ⊔ Spec k → Spec k`, one component as section | `f_*𝔾_m = 𝔾_m²`; a retraction `B → s⁻¹A → B` with identity composite would factor `𝔾_m²` through `𝔾_m`; impossible | hypothesis excludes it, statement not vacuous elsewhere | none |
| SSF §2.26 spectral bookkeeping | differentials from `(0,1)`, `(1,1)` | `d_2 : E^(0,1) → E^(2,0)`, `E^(1,1) → E^(3,0)` land in row 0 and vanish; `F²H² = E^(2,0)` splits, `F¹H²/F²H² = E^(1,1)` | embedding of `E_2^(1,1)` | none |
| SSF §2.27 | `R = κ` | `i = id` | identity | Check |
| SSF §2.27 | `R = ℤ_p`, `𝔾_m`, `q = 0, 1, 2` | `ℤ_p^×` both sides (invariants of `(ℤ_p^ur)^×`); `Pic ℤ_p = 0 = H¹(Ẑ, (ℤ_p^ur)^×)`; `Br ℤ_p = 0 = H²(Ẑ, (ℤ_p^ur)^×)` | holds | Check (degrees 0, 1) |
| SSF §2.27 | `R = ℤ_p`, `K = ℤ`, `q = 2` | `H²(Spec ℤ_p, ℤ) = H¹(Spec ℤ_p, ℚ/ℤ) = Hom(Ẑ, ℚ/ℤ) = ℚ/ℤ = H²(𝔽_p, ℤ)` | holds without torsion hypothesis | none |
| SSF §2.27 | `R = ℤ_(p)` (not henselian), `ℤ/2`, `q = 1` | quadratic fields unramified at `p` give classes beyond `H¹(𝔽_p, ℤ/2) = ℤ/2` | henselian needed | none |
| SSF §2.28 | `Spec` of a field, `d = 0`, `ℚ` | `Hⁱ = 0` for `i > 0` (Stacks 59.57.6(2)) | holds | Check |
| SSF §2.28 | `Spec 𝔽_q`, `ℤ`, `d = 0` | `H⁰ = ℤ` (bound sharp), `H² = ℚ/ℤ` (nonzero torsion) | holds | Checks |
| SSF §2.28 | curve `B`, `ℤ`, `d = 1` | hypothesis vacuous (every closure has dimension `≤ 1`); `H²(B, ℤ) = H¹(B, ℚ/ℤ)` torsion, `Hⁱ(B, ℚ) = 0` for `i > 0` | holds | none |
| SSF §3.9 | `Spec Frac O → Spec O`, `O` a DVR | `0 → 0` | holds | Check |
| SSF §3.9 | quadric cone minus vertex | `Pic X = 0`, `Pic U = ℤ/2` | factoriality needed | Check |
| SSF §3.9 | `Spec O_(X,x) → X`; `Y = ∅` | `Pic` of a local ring `0`; trivial group | holds | none |
| SSF §3.9 route | two points `y ≠ y′` of `Y` over `x` | a common field extension gives two maps with one composite; mono forces equality | injective on points | none |
| SSF §3.9 Lean | binders by `#check` | as above | matches README | none |
| NM §6.16 | `A = 0`; `A = 𝔾_m` | all groups `0`; `H¹(B, η_*𝔾_m) ↪ H¹(K, 𝔾_m) = 0` | holds | Checks |
| NM §6.16 | `B` curve over `𝔽_q`, `q` odd, `A = ℤ/2`, constant quadratic class | pullback to `κ(v)` nonzero iff `[κ(v) : k]` odd; same for `K_v` (unramified quadratic) | local conditions agree | Check |
| NM §6.16 | `B = Spec ℤ`, `A = ℤ/2` | `H¹(Spec ℤ, ℤ/2) = 0`; `d ∈ ℚ^×/ℚ^×²` square in every `ℚ_p` forces `d` a square | `0 ↔ 0` | none |
| NM §6.16 stalk clause | `O_v` a DVR | `m_v O^sh_v` maximal, `ϖ` uniformises, `O^sh_v ⊗ K = O^sh_v[1/ϖ]` | holds | none |
| GAEC §2.7(a) | `Spec k`, `ℤ/m` | middle map `0`, `H¹(k, ℤ/m) = ℤ/m = Hom(Ẑ, ℤ/m)` | holds | Check |
| GAEC §2.7(a) | `A = ℤ` | `H¹(k, ℤ) = 0` but `coker(1 − φ on ℤ) = ℤ` | torsion stalks needed | Check |
| GAEC §2.7(a) | direction of `φ` | `1 − φ⁻¹ = −φ⁻¹(1 − φ)` | same kernel and cokernel | Check |
| GAEC §2.7(b) | real conic; `ℙ¹_k`; `Spec k′` | `×2` with cokernel `ℤ/2`; `ℤ ≅ ℤ`; `0 → 0` | holds | Check |
| MAC §7.28 | `Spec k`; `ℙ¹_k` | hypothesis `0 → 0`, `Br k = 0`; `ℤ_ℓ·c₁(O(1))`, `Br ℙ¹ = 0` | holds | Checks |
| MAC §7.28 | `E × E`, `E` ordinary | `dim H²(Y_k̄, ℚ_ℓ(1)) = 6`, `ρ(Y_k̄) = 4`; eigenvalues `1` (×4), `α²/q`, `ᾱ²/q ≠ 1`; `ℚ_ℓ ⊗ H²(Y, ℤ_ℓ(1))` has dimension `4` | arithmetic hypothesis differs from geometric | Check added |
| Conventions JR, 3.5(b) (C01) | compare with DivisorClassesOnSurfacesOverFiniteFieldsPartII §3.8(a) | curve projective, smooth, geometrically connected of dimension 1 with rational point, `n ≠ 0`, maps for every field and every endomorphism fixing the base, composite `n` | same statement | citation |
| 2.1(d), 2.3(b) (NM §6.16 for a base and a window) | `B` a base: integral, regular, dimension one, of finite type over `ℤ`; `A` of finite type, hence locally of finite presentation | hypotheses of §6.16 met | holds | id |
| 3.4(b) (SSF §3.9) | `X′ = X ×_B Spec O^sh`, `Y′ = X′ ×_(S′) Spec Frac O^sh` | `X′` of finite type over the noetherian `O^sh`, regular (3.1(b)), hence factorial; `Y′ → X′` flat mono, `Y′` noetherian | hypotheses of §3.9 met | id |
| 5.1 (GAEC §2.7(a)) | `A = μ_(ℓⁿ)` on `Y` | torsion stalks; the long exact sequence gives `0 → H¹(Y_Ω)_φ → H²(Y) → H²(Y_Ω)^φ → 0` | hypotheses met | id |
| 4.1 (SSF §2.28 compared) | `E` with zero stalks over the generic point, `d = 0` | `H¹(B, E) = ⊕_v H¹(κ(v), i_v⁻¹E)` torsion | the route's own argument and §2.28 agree | id |

## Elaboration

- `Suggested.lean`: `lake env lean` (from the content checkout) exits 0 with no message: 0 `sorry` warnings and nothing else. The file states no theorem.
  - First run: "object file … TauCeti/CategoryTheory/Sites/SheafCohomology/HigherDirectImage.olean … does not exist". I built that module with `lake build TauCeti.CategoryTheory.Sites.SheafCohomology.HigherDirectImage` ("Build completed successfully (4210 jobs)"), then reran.
- SSF Suggested.lean with the §3.9 declaration merged: 67 `sorry` warnings (66 before), no other message.
- Folder scans (`gates.scan_folder` with the pinned sources): every count 0, including `readme-ids-missing`, `imports`, `no-imports`, `tex`, `latex`, `residue`, `sorry-data`.

## Mechanical checks

Dependency check:

```
depcheck: 121 roadmaps, 559 edges, 0 problem(s)
```

No UPWARD, CYCLE or `moved:` line.

Section check:

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: DivisorClassesOnSurfacesOverFiniteFields (#8015 at 6ef3960); TwistedBundlesAndHermitianPencils (#7673 at 2c3f882)
sections: 0 finding(s) against 1eaf83df7f8b (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Scratch variant with exact ids of the new sections on the *Needs* lines (evidence for the Needs-line form; not the submitted README):

```
UNRESOLVED: TauCetiRoadmap/DivisorClassesOnSurfacesOverFiniteFieldsPartIII/README.md:299: NeronModelsAndSemistableAbelianVarieties §6.16: not in the README
UNRESOLVED: TauCetiRoadmap/DivisorClassesOnSurfacesOverFiniteFieldsPartIII/README.md:299: SchemeAndStackFoundations §2.27: not in the README
UNRESOLVED: TauCetiRoadmap/DivisorClassesOnSurfacesOverFiniteFieldsPartIII/README.md:371: NeronModelsAndSemistableAbelianVarieties §6.16: not in the README
UNRESOLVED: TauCetiRoadmap/DivisorClassesOnSurfacesOverFiniteFieldsPartIII/README.md:371: SchemeAndStackFoundations §2.27: not in the README
UNRESOLVED: TauCetiRoadmap/DivisorClassesOnSurfacesOverFiniteFieldsPartIII/README.md:511: SchemeAndStackFoundations §2.26: not in the README
UNRESOLVED: TauCetiRoadmap/DivisorClassesOnSurfacesOverFiniteFieldsPartIII/README.md:575: SchemeAndStackFoundations §3.9: mentioned in the README, never defined
UNRESOLVED: TauCetiRoadmap/DivisorClassesOnSurfacesOverFiniteFieldsPartIII/README.md:771: GaloisActionOnEtaleCohomology §2.7: mentioned in the README, never defined
UNRESOLVED: TauCetiRoadmap/DivisorClassesOnSurfacesOverFiniteFieldsPartIII/README.md:771: MotivesAndAlgebraicCycles §7.28: not in the README
sections: 8 finding(s) against 1eaf83df7f8b (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Other checks:
- `additions.package_problems`: `0 problem(s)`.
- `sources check` on `sources.toml`: `0 problem(s)`.
- `roadmaps resolve` on the README lists only NM §6.16 and MAC §7.28, which are sections the units add. No Lean name is found nowhere.

## Supplier citations of the new sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.1 | SchemeAndStackFoundations §2.27 | unit of this package (`additions/henselian-local-cohomology-all-coefficients.md`) | yes: restriction to the residue field is an isomorphism for every complex, used for `Spec Ô_v` (complete, hence henselian) | Needs line cites by title |
| 2.1 | NeronModelsAndSemistableAbelianVarieties §6.16 | unit of this package | yes: injective, and bijective on the local conditions, for `B` integral regular of dimension one of finite type over `ℤ`, `A` locally of finite presentation | Needs line cites by title |
| 2.3 | SchemeAndStackFoundations §2.27 | unit | yes: classes on `Spec O^h_v` | as above |
| 2.3 | NeronModelsAndSemistableAbelianVarieties §6.16 | unit | yes: applied to a window `U` | as above |
| 3.2 | SchemeAndStackFoundations §2.26 | unit | yes: (a) for (d), (b) for (c) with `A = 𝔾_(m,X)`, `B = 𝔾_(m,S)` and the units along the section | Needs line cites by title |
| 3.4 | SchemeAndStackFoundations §3.9 | unit | yes: `X′` locally noetherian factorial, `Y′` noetherian, `Y′ → X′` flat mono | Needs line cites by title |
| 4.1 | SchemeAndStackFoundations §2.28 | unit | compared only (bound `0`); the route uses 2.2 and SchemeAndStackFoundations §2.15 | not on the Needs line |
| 5.1 | GaloisActionOnEtaleCohomology §2.7 | unit | yes: (a) for `μ_(ℓⁿ)`; (b) recorded as the library's descent | Needs line cites by title |
| 5.1 | MotivesAndAlgebraicCycles §7.28 | unit | yes: `Y` proper over a finite field, rational arithmetic surjectivity | Needs line cites by title |
| 5.2 (locator) | SchemeAndStackFoundations §2.28 | unit | names the library's torsion class | prose |
| 2.1 (comparison) | NeronModelsAndSemistableAbelianVarieties §6.4b | main | yes: connected Néron localization over number rings | prose |
| 4.2 (comparison) | MotivesAndAlgebraicCycles §7.2 | main | yes: records the equivalence Br finite ⇔ Ш(J) finite for fibred surfaces | prose |
| Conventions, 3.5(b), Scope | DivisorClassesOnSurfacesOverFiniteFieldsPartII §3.8(a) | open head | yes: the Jacobian retract over an infinite field | prose only; later in the order |

## Filed text

Board issue #41545. The table carries the design's table, with the package's changes.

| Filed section | Where in the roadmap | Status |
|---|---|---|
| Scope paragraph, statuses, Notation, classes (LB), (EB), (CT), (RE), (R₀) | Conventions; 3.1(c) for (LB); Scope and 5.2's locator paragraph for the class list | reworded (as in the design): the classes enter as cited theorems; the strong statement becomes Strong(p) and Jacobian retracts become JR |
| Scope: "seven additions: to SSF §§2.2, 2.15, 3.4, 2.14, NM §6.4b, GAEC §2.5, MAC §7.2" | SSF §§2.26, 2.27, 3.9, 2.28; NM §6.16; GAEC §2.7; MAC §7.28 | moved: each written as a new section at the end of the layer that holds the filed section (SSF §§2.2, 2.14, 2.15 → end of Layer 2; §3.4 → end of Layer 3; NM §6.4b → end of Layer 6; GAEC §2.5 → end of Layer 2; MAC §7.2 → end of Layer 7). MAC addition (ii) is 4.2 here (below). |
| Scope: "this part uses only its §8(a) (Jacobian retracts)" of Part II | Conventions (JR), 3.5(b), Scope: DivisorClassesOnSurfacesOverFiniteFieldsPartII §3.8(a) | reworded: the filed citation follows the text to the number it has now (Part II's §8(a) is its §3.8(a)) |
| §1(a) | 1.1(a) | reworded (definitions cited: DivisorClassesOnSurfacesOverFiniteFields §10.4) |
| §1(b) | 1.1(b) | same |
| §1(c) | 1.1(c) | same |
| §2(a) the library's site | 1.2, paragraph on the library's site; Conventions | reworded: stated on Mathlib's site; the library's site recorded |
| §2(b) | Conventions (group schemes, abelian varieties) | reworded (Mathlib `GrpObj`/`IsCommMonObj`, Tau Ceti `AbelianVariety`) |
| §2(c) | 1.2(a)–(c); the pull-arrow clause 3.1(d) | moved (the clause needs 3.1) |
| §2(d) | 1.2 | same |
| §2(e) | 1.2(e) and the paragraph on the library's site | reworded |
| §3(a) | 1.3; 5.2(c) | reworded; status carried (proved given its classes; the library's closing term recorded in 1.3 and 5.2) |
| §3(a) Check | 1.3 Checks, 5.2 Checks | same |
| §3(b) | 2.3(a)–(c) | moved (needs 2.1) |
| §4(a)–(d) | 2.1(a)–(d) | same; (d) through NeronModelsAndSemistableAbelianVarieties §6.16 |
| §4 SSF §2.2 addition | SchemeAndStackFoundations §2.26 | same statement, at the end of SSF Layer 2 |
| §4 SSF §2.15 addition | SchemeAndStackFoundations §2.27 | same statement, at the end of SSF Layer 2 |
| §4 NM §6.4b addition | NeronModelsAndSemistableAbelianVarieties §6.16; the filed case (a curve over a finite field) is 2.1(d) here | same: stated at the generality the filed route names (integral regular one-dimensional schemes of finite type over `ℤ`, `A` locally of finite presentation); the filed special case is 2.1(d) |
| §4 the Lean's own route | 2.1, paragraph on the library's routes (RPC §4(h) → ResolutionInPositiveCharacteristic §9.3(b)) | same (as repaired at the design stage) |
| §5 | 3.2 with 3.1(d) | moved/reworded (filed (a) is 3.1(d)) |
| §6(a), (b) | 3.1(a), 3.1(b) | moved (before 3.2); (b)'s last clause carried |
| §6(c) | 3.3 | reworded |
| §6(d), (e) | 3.4(a), 3.4(b) | same |
| §6 SSF §3.4 addition | SchemeAndStackFoundations §3.9 | same statement, at the end of SSF Layer 3; with a Lean declaration |
| §7(a)–(c) | 3.5(a)–(c) | same ("Witness" named Jacobian witness); the citation of Part II §8(a) follows to §3.8(a) |
| §8(a) | 2.2 | moved |
| §8(b) | 4.1 | same |
| §8 SSF §2.14 addition | SchemeAndStackFoundations §2.28 | same statement, at the end of SSF Layer 2 |
| §8 the Lean's route of (a) | 2.2, locator sentence | same |
| §9(a) | 5.2(a) | reworded (given Strong(p); model from DivisorClassesOnSurfacesOverFiniteFields §5.1(a), the filed RPC §4(e) recorded as ResolutionInPositiveCharacteristic §9.2(c)) |
| §9(b) | 5.2(b), (c) | reworded: Jacobian retracts enter as JR(K); Part II is later in the merge order |
| §9(c) | 5.1 | reworded: given the strong property, the first class input the filed Source line names (both design reviews judged this the filed status) |
| §9 Check | 5.1, 5.2 Checks | same |
| §9 "Resolution on this route", the eleven inputs | 5.2, locator paragraph | reworded |
| §9 GAEC §2.5 addition | GaloisActionOnEtaleCohomology §2.7 | same statement (both clauses), at the end of GAEC Layer 2 |
| §9 MAC §7.2 addition (i) | MotivesAndAlgebraicCycles §7.28 | same statement (proper `Y`, as the filed route allows), at the end of MAC Layer 7 |
| §9 MAC §7.2 addition (ii) | 4.2(a), (b) | moved (its route is Layers 2–4 of this roadmap); every integer `ℓ` prime to `n` added, prime `ℓ` kept as 4.2(b) |
| §10 | 5.3 | reworded (items (v), (vi)) |
| Why it matters: end goal | Summary, first paragraph | carried |

## Beyond the filed text

- 4.2(a) for every integer `ℓ ≥ 1` prime to `n` (filed: primes), 3.1(c) as a target, 1.2(d), and the routes of 2.3(b), (c). These are unchanged from the design.
- Two comparison sentences:
  - 2.1 names NeronModelsAndSemistableAbelianVarieties §6.4b as the number-ring case through Néron models.
  - 4.2 names MotivesAndAlgebraicCycles §7.2's recorded equivalence.
- In the units:
  - The Checks are restated so that they are self-contained: the real conic in SSF §2.26 and GAEC §2.7; a new MAC §7.28 Check (`E × E`, ordinary `E`) separating the arithmetic hypothesis from the geometric one.
  - The GAEC unit's torsion of profinite cohomology is derived (colimit over finite quotients) instead of cited.
  - The Lean declaration for SSF §3.9.
- No new source.

## Doubts about the filed text

None of my own. The two readings the design reviews put to the human reviewers stand as accepted:
- §§3(a) and 9(c) are carried given Strong(p).
- The headline sources are machine-written.

## For the maintainer

- **JR stays a hypothesis.** DivisorClassesOnSurfacesOverFiniteFieldsPartII's consumer list says it supplies §3.8(a) to this roadmap. The merge order has Part II after this roadmap (536 against 535), so JR stays a named hypothesis here and Part II stays off every *Needs* line.
- **Discharging JR.** If the order is changed to put Part II first, JR can be discharged by a one-line revision citing DivisorClassesOnSurfacesOverFiniteFieldsPartII §3.8(a).
- **Ownership of the Jacobian witness.** This roadmap owns the Jacobian witness notion (3.5(b)), and Part II states its existence without naming the notion.
- **Overlapping additions to SSF.** DivisorClassesOnSurfacesOverFiniteFieldsPartII's pull request also adds to SchemeAndStackFoundations (§4.26) and NeronModelsAndSemistableAbelianVarieties (§3.15). Neither is in a layer this package adds to, so no id is shared with it.
