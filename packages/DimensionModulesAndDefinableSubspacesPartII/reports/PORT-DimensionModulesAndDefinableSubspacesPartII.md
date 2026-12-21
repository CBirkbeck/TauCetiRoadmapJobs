# PORT-DimensionModulesAndDefinableSubspacesPartII

- Branch: `roadmap/dimension-modules-and-definable-subspaces-part-ii`, from main at a47988c.
- Head commit: 754ae5c `DimensionModulesAndDefinableSubspacesPartII: roadmap (README, Suggested.lean, metadata)`.
- Files: `TauCetiRoadmap/DimensionModulesAndDefinableSubspacesPartII/{README.md,Suggested.lean,metadata.toml}`. Nothing outside the folder changed, and no supplier addition was made (`additions.json` is `{"additions": []}`).

## Build

`lake build TauCetiRoadmap.DimensionModulesAndDefinableSubspacesPartII.Suggested`:

```
Build completed successfully (2888 jobs).
```

There are 7 warnings, each `declaration uses 'sorry'`, at lines 271, 321, 334, 367, 437, 457 and 520 (the seven theorems). There are no other warnings and no errors.

## Gate

```
gate DimensionModulesAndDefinableSubspacesPartII: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 gaps=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 section-needs=0 section-check=0 OK
  note: section check: citations of roadmaps not on main read against the head of the open pull request that adds each: DimensionModulesAndDefinableSubspaces (#7645 at e84eda9); ContinuousRankLatticesAndFiltrations (#6941 at 6bd1b31); RealisationOfMatrixRankFunctionals (#7014 at dda98bc)
```

**Dependency check** (`gate --depcheck … --movable`):

```
depcheck: 57 roadmaps, 198 edges, 0 problem(s)
```

There is no UPWARD, CYCLE or `moved:` line.

**Needs of the sections** (`gate --sections … --base origin/main`):

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: DimensionModulesAndDefinableSubspaces (#7645 at e84eda9); ContinuousRankLatticesAndFiltrations (#6941 at 6bd1b31); RealisationOfMatrixRankFunctionals (#7014 at dda98bc)
sections: 0 finding(s) against a47988c64e2e (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

**Citations** (`roadmaps resolve` on the ported README, index of 2026-12-21T06:59:38Z): no cross-roadmap citation and no Lean name is found nowhere. The 20 leads in the worker's list are all settled. The 19 Lean names are declarations of this roadmap's own `Suggested.lean`. The lead for `DimensionModulesAndDefinableSubspaces §8.1` resolves now that the base roadmap has an open pull request.

## Draft pull request body

Adds the roadmap DimensionModulesAndDefinableSubspacesPartII (math.RA, core), Part II of DimensionModulesAndDefinableSubspaces. The base builds submodule calculi over a commutative ring: in every finite arity, objects with modules hom(A, B) of matrices, a relative image tA + B, a relative preimage A ∩ t⁻¹B and a modular value. Its strict calculi, dimension modules, reductions along ring maps, exact maps and labelled formulas stop short of any limit construction. This part supplies the limit constructions and two ways of building new calculi:

- **Extension from dense families.** For a ring map σ : O → S, a strict calculus M over an O-algebra R and a strict calculus N over S, complete in every arity, a map on dense families of subspaces of M has exactly one extension to a reduction along σ. The map must turn relative preimages along matrices over O into relative preimages along σ(t) and keep differences of values. Over a localisation, such a reduction is fixed by its values on generators.
- **Completion.** Every submodule calculus has a completion, a strict calculus complete in every arity with a dense, operation- and value-preserving map. The completion has a universal property for maps that commute with relative preimages. For strict calculi with a least and a greatest subspace in arity one, it is identified with the completion of measured systems of ContinuousRankLatticesAndFiltrations.
- **Subquotients and change of scalars.** A family of subspaces closed under both operations, whose arity one has a smallest and a largest member of values m > 0 apart, forms a strict calculus over any ring S mapping to R/𝔞, where 𝔞 is the annihilator. The value is rescaled by 1/m. The calculus is a dimension module when the family is complete. Reduction modulo a prime of LatticeSystemsWithRealScalingAndPlaces is an instance.
- **Log volumes.** A log-volume function of labelled matrices (a generalisation of the one-sided labelled functionals of RealisationOfMatrixRankFunctionals) is realised in a strict complete calculus by subspaces U(a), increasing in the label. Its symmetries act by exact maps.

The roadmap is needed because these constructions are the tools the later roadmaps on log volumes and lattice systems at a place call on: the completion, the realisation and subquotients. The base roadmap deliberately stops before them. `Suggested.lean` states the extension theorem, the completion with its universal property, reductions from generators, the strict calculus and dimension module of a subquotient, and the realisation with the action, in existence form. The uniqueness of the action is stated only in the README: it speaks of the canonical map into the completion of the calculus of labelled formulas, a construction not statable at the pins without sorry'd data.

## Roadmaps this one depends on that are still pull requests

- DimensionModulesAndDefinableSubspaces (the base; new roadmap, draft). Its `*Needs:*` citations now carry the section sign, and the section check reads them at that head.
- ContinuousRankLatticesAndFiltrations (new roadmap): §§9.3, 10.1 and 11.6 on the needs line of 10.6; §12.3 in a Check of 12.4.
- RealisationOfMatrixRankFunctionals (new roadmap): §1.1 on the needs lines of 13.1 and 13.2; §§6.1 and 6.2 in a Check of 13.1.
- LatticeSystemsWithRealScalingAndPlaces (new roadmap): §§3.2, 4.1, 4.2, 9.1 and 9.3, in a Check of 12.4 and the Dependencies of Layer 12 only. No needs line cites it.

All four are earlier than this roadmap in the merge order. No id this roadmap cites is only defined by an open revision.

## What moved from the Lean to the README

Nothing. The package's `Suggested.lean` already had the required form, and it is unchanged:

- It states the headline theorems: 9.2, 10.2 in existence form with 10.5, 11.1, 12.3(a), 12.4, and 13.4 with 13.5 in existence form.
- Its definitions are the 12 restated base definitions (`IsLabelIncreasing`, `IsReduction`, `IsExactMap`) and the new carriers the headlines need (`IsCompletion`, `IsSubquotient`, `subquotientCalculus`, `LogVolumeFunction`). None has a `sorry` body.
- It has no padding, no `set_option` and no `variable`.
- `#min_imports` reports "Imports are minimal" for the four Mathlib imports.
- No line exceeds 100 characters, so format note N04 of the accepted review was already satisfied in the package file.

**Binder check.** I put `#check @name` for all 26 declarations at the end of a copy of the file, together with `#min_imports`, and elaborated it once with the build command. Then I restored the file. Each elaborated type matches its README statement, and the file has no section `variable`, so no binder can be lost. Nothing changed.

**Restated definitions.** The 12 restated base definitions are identical, docstrings removed, to the base's `Suggested.lean` both on the board and at its open head; the two files themselves are identical. `IsLabelIncreasing` is identical to the declaration at the open head of RealisationOfMatrixRankFunctionals. All live in `TauCetiRoadmap.DimensionModulesAndDefinableSubspacesPartII`, so no fully qualified name collides. Importing those modules is refused by the gate, so the restatements stay.

## Supplier replacements and duplication removals

None.

- **Mathlib.** All 31 Mathlib names the README cites exist at the pin (mathlib 9a422c5b43), including:
  - `UniformSpace.Completion.UniformCompletion.completeEquivSelf`, with `[CompleteSpace α] [T0Space α]`;
  - `UniformSpace.Completion.map₂_coe_coe`, for a `UniformContinuous₂` map;
  - `UniformSpace.Completion.dist_eq`.
- **Tau Ceti.** The pinned Tau Ceti has no submodule calculus, log-volume function or subquotient family; its subquotients are quotients of submodules.
- **Sweep by object.** I searched main and the 420 open roadmap pull requests (README and Lean) with `roadmaps grep` for each object of this roadmap: log-volume functions, submodule calculi and premodules, relative preimages, subquotients of a family of subspaces, rank, valued and dimension modules, and label-increasing matrices.
  - The only hits are unrelated uses of "rank module", "valued module" and "dimension module", and RealisationOfMatrixRankFunctionals, the owner of label-increasing matrices, which is cited.
  - ContinuousRankLatticesAndFiltrationsPartIII §6.2 extends value-preserving maps from a dense sublattice of one continuous rank lattice. That is another object: 9.2 extends families over all arities between calculi without ⊥ or ⊤, along a ring map.
  - The completion and sub-quotients of measured systems stay with ContinuousRankLatticesAndFiltrations §§11.6 and 12.3: 10.6 and a Check of 12.4 compare with them and do not restate them.
- **Board designs.** Of the design-stage board packages, LogVolumesOfLabelledMatricesAndTheirModels consumes §§10.2 and 13.1–13.5, citing 13.1(b), (c) and (e). No id changed in this port. LatticeSystemsAtAPlaceAndIntegralStructures cites only the base roadmap. It assigns reduction modulo π^n to a later part of itself, which matches this roadmap's "Outside this roadmap" entry.
- **Ownership.** This roadmap is the owner of its five subjects because the base roadmap's scope hands exactly them to it.
- **Overlaps.** The worker found no overlaps. The base roadmap's open head has the same headings as its board package, so no cited id is dropped.

## Review remarks applied

The accepted review (REV-PKG) had no findings, one small correction and four format notes.

- **C01, applied.** The needs line of 13.5 and its sentence in the Dependencies of Layer 13 now list 13.1 and 13.2. The hypothesis is a law of a log-volume function on surjective matrices, and the route unfolds vol(w) = vol([k; p], λ) − vol(k, λ).
- **N01, applied.** All 127 bare base citations on the needs lines and in the Dependencies paragraphs were rewritten in the signed form, for example `DimensionModulesAndDefinableSubspaces §§1.2, 4.1, 7.1 and 7.2`. The red-team repair had held this back because the base was in no pull request: a probe at the start of this port still gave 56 UNRESOLVED lines. During the port the base roadmap was opened as a pull request (index of 06:59). The same probe then gave 0 findings, and the edited README gives 0 findings, read at the base's open head.
- **N02, not applied here.** The `sources.toml` version note narrates how the files were read. `sources.toml` is not one of the files this port writes, so it is left as it is in the package.
- **N03, applied.** The Subquotients headline now reads "closed under relative images and relative preimages, whose arity one has a smallest member ⊥₁ and a largest member ⊤₁, of values m > 0 apart".
- **N04.** Already satisfied (see above).

## Fixes from the read as an upstream reviewer

- **Overview length.** The opening overview was 673 words. It is now about 455 words of prose (602 tokens counting symbols). The cut came from merging the generator clause into the Extension headline and tightening the neighbours paragraph, and it adds no claim.
  - The generator headline is stated as 11.1 with 𝒰 the set of the U_a. That is equivalent to 11.1, since 𝒰 ⊆ {U_a} only enters through density.
  - The four headlines keep their hypotheses: ring map, strictness, completeness in every arity, density, a localisation, a least subspace of arity one in N, m > 0, a nonempty preorder.
- **Labels convention.** The Conventions said "T is a preorder", while Layers 9 and 11 take T to be a set, as the base §8.1 does. The bullet now says that labels of formulas form a set (Layers 9 and 11) and a preorder where matrices carry labels (Layer 13).
- **References.** The entry for LSABC26 said one file was "located only". That narrates how the source was read, and the review read the file. The words are dropped; the file stays listed.

No statement, Check, section id or Lean name changed.

## Adversarial mathematics pass

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 9.1 isometry | normalised field calculus of K, g ≡ ⊤; identity into val = dim + 5·#ι | g ≡ ⊤: (i) holds, ⊤ ∩ t⁻¹⊤ = ⊤; (ii) fails, 0 − 0 ≠ 1 − 0; d(g0, gK) = 0 against d(0, K) = 2·1 − 0 − 1 = 1. Shift: differences equal, d unchanged | (ii) needed; only differences matter | none |
| 9.2 extension (Lean) | K², D = {A × A}; reduction mod π; empty arity | in arity one D = {0, K²}, d(ℓ, 0) = 2·½ − ½ − 0 = ½, d(ℓ, K²) = 2·1 − ½ − 1 = ½; identity and swap agree on D and differ at K·(1, 0). Mod π, A = K, t = (π), B = 0: r(A ∩ t⁻¹B) = r0 = 0, rA ∩ σ(t)⁻¹rB = k ∩ 0⁻¹0 = k. Arity ∅: 1 = 0 lies in every hom, so a strict calculus has one object there | density needed for uniqueness; (b) not automatic | none |
| 9.3 formula families | T = ∅ over O ≠ 0 | V = ∅, so [k; p] : 0 → O^(E ⊔ ι) onto forces E ⊔ ι = ∅ | no formula of nonempty arity | none |
| 10.1, 10.2 completion | val = 0; lattice calculus; dyadic sequence | val = 0: d ≡ 0, K̂ = 0̂ although 1 ∉ hom(K, 0). d(π^a·O, π^b·O) = −2·min(a, b) + a + b = abs(a − b). Dyadic: ⌊4/3⌋/4 = 1/4, ⌊16/3⌋/16 = 5/16, ⌊64/3⌋/64 = 21/64 → 1/3, not dyadic. Strictness of Ĉ: 1X + X′ = X′ gives d = v(X′) − v(X) ≥ 0 | sound | none |
| 10.4 bounds | val + c_ι (c_ι = 1 for #ι ≥ 2); empty arity | (P6) gains c_ι + c_κ on both sides; val ⊥₁ = 0, val ⊤₁ = 1, val ⊥ in arity 2 = 1 ≠ 0; not a dimension module, as 10.4(d) needs val ⊥_ι = 0 in every arity | hypothesis needed | none |
| 10.5 universal property (Lean, any completion) | identity on the dyadic calculus; d(fA, fA′) computed | d(fA, fA′) = val fA + val fA′ − 2·val f(A ∩ 1⁻¹A′) = val A + val A′ − 2·val(A ∩ 1⁻¹A′) = v(jA) + v(jA′) − 2·v(jA ⊓ jA′) = d(jA, jA′); (1).map(algebraMap) = 1 and (1).map σ = 1. Dyadic N: r would give a subspace of value 0 + 1/3 | completeness of N needed; C needs no axiom | none |
| 11.1 generators (Lean) | doubling over 𝔽₂; V_u a line; box(a) value | doubling: val₀(A × A) = dim(A × A)/2 = dim A = val₀ A. Line: ½ against 1 at v = (1), a = (u). box(a): X = U a by strictness, X ∩ 0⁻¹⊥_∅ = X, 1X + ⊥₁ = U a, so r(U a) = V a follows from the formula clause | (iii) needed; r(U a) = V a sound | none |
| 12.1 subquotients | ℤ/4 above 2·(ℤ/4)^ι; all subgroups; lattices between (π^n·O)^ι and O^ι | m = 1 − ½ = ½, 𝔞 = 2ℤ; members in arities 0, 1, 2: 1, 2, 5 among 1, 3, 15 subgroups; arity 2: val ⊤ − val ⊥ = 2 − 1 = ½·2. All subgroups: m = 1, 𝔞 = 4ℤ. Lattices: m = 0 − (−n) = n, 𝔞 = π^n·O (the lattice calculus is over O, so 𝔞 is an ideal) | sound | none |
| 12.3(a), 12.4 (Lean) | lift laws; ℤ/4 → 𝔽₂; zero ring; d of 𝒲_ℓ | ℓ(0) = 0 and ℓ(1) = 1 give lift(0), lift(1) − 1 ∈ 𝔞; (s·t).map lift − s.map lift · t.map lift has entries in 𝔞, so 12.2 gives (P2) and (P3). val_ℓ A = (length(A)/2 − #ι/2)/½ = dim_𝔽₂(A/2·(ℤ/4)^ι). d_ℓ = (2·val(1A + A′) − val A − val A′)/m, the val ⊥_ι terms cancelling. Zero ring: 𝔞 = R gives m ≤ 0, excluded by `hm` | sound | none |
| 12.5 restriction | stabiliser of a line L in GL₂(K); A ↦ π·A | length 1 − ½ = ½, 𝔞 = 0, val_ℓ A = dim A − #ι; nonzero scalars fix every subspace of (K²/L)^ι. π·(π^n·O)^ι = (π^(n+1)·O)^ι, value −n − 1 < −n | sound | none |
| 13.1 log-volume functions (Lean) | C·#κ; κ′ = ∅ without the row count; zero ring; (d) | C·#κ: equality in (V1)–(V3). κ′ = ∅: 0 ≤ −1 for C = −1, #κ = 1. Zero ring: l·v·θ is any zero matrix with #κ rows, so vol = f(#κ) with f additive, f = C·#κ. (d): vol(diag(v, v)) ≤ vol(v) ≤ vol(diag(v, v)) and (V3) gives 2x = x | sound | none |
| 13.2 vol of formulas | box(1), box(1), t = (1) over 𝔽₂, rank of the columns labelled 1; sign in w ∩ t⁻¹w′ | tw + w′: output (1 1), vol 1 − 0 = 1; w ∩ t⁻¹w′: equation (1 1) (tpx + p′x′ = 0, base §8.1), stacked rank 2, vol 2 − 1 = 1; 1 + 1 = 1 + 1. (0 \| 1) serves −t, since p′x′ = −t·px on solutions | sound | none |
| 13.4 realisation (Lean) | rank of the columns labelled 1 over 𝔽₂; C·#κ; ι = ∅ | the span of the v_i with a_i = 1 and the e_j with b_j = 1 on both sides of (d). C·#κ: one subspace per arity, both sides C·#κ. ι = ∅: 0X + Y = Y gives val Y = vol(1, b), the value in (c) | sound | none |
| 13.5 symmetries (Lean) | largest label sum of a basis, T = ℤ; d = −g; vol(w) relabelled | vol(v, a + g) = vol(v, a) + #κ·g for surjective v; val U(a) = vol((1), (a)) = a. d = −g: a + g ≠ a − g at v = (1). val ψ_g(w) = vol([k; p], λ) + (#E + #ι)·d(g) − vol(k, λ) − #E·d(g) = vol(w) + #ι·d(g), k onto since [k; p] is | sound | none |
| Summary (rewritten) | the four headlines against 9.2, 11.1, 10.2/10.5, 12.3/12.4, 13.4/13.5 | the generator clause is 11.1 with 𝒰 = {U_a}; 𝒰 ⊆ {U_a} makes definable-from-𝒰 a subset of definable-from-{U_a}, so the two density hypotheses give the same theorem | same hypotheses as the layers | reworded |

## Supplier citations of the changed lines

Only the section signs changed on the needs lines and in the Dependencies paragraphs (and 13.1, 13.2 were added to 13.5). Each cited base section was read at the base's open head, where the headings are those of the board package.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 13.5 | §§13.1 and 13.2 (own) | yes | yes | (V1)–(V3) on surjective matrices; vol(w) = vol([k; p], λ) − vol(k, λ) |
| Layers 9–13 needs lines | DimensionModulesAndDefinableSubspaces §§1.1, 1.2, 1.3, 2.1, 3.1, 3.2, 3.3, 3.4, 4.1, 4.6, 5.1, 5.2, 6.1, 7.1, 7.2, 7.3, 8.1, 8.2, 8.3, 8.4, 8.5 | yes, every heading present at the open head | yes | the same ids as before, now signed. I re-read 7.2, 7.3, 8.1 and 8.2, the sections whose content the routes of 9.2, 11.1, 13.2 and 13.3 lean on most (the 1-Lipschitz bound, exact maps, the equations (tp \| p′) of w ∩ t⁻¹w′, val₀ of a formula value) |
| 10.6 | ContinuousRankLatticesAndFiltrations §§9.3, 10.1, 11.6 | yes (head 6bd1b31) | yes | morphisms are bounded-lattice maps commuting with tA and t⁻¹B; δ complete in a strict complete system; universal property with constant c ≥ 0, used with c = 1 |
| 13.1, 13.2 | RealisationOfMatrixRankFunctionals §1.1 | yes (head dda98bc) | yes | t_ki ≠ 0 implies a_i ≤ b_k; identity and products |

## Unresolved

- **Scope, for a maintainer.** Every headline rests on one unrefereed, machine-written Lean repository (LSABC26). The accepted review raised this for the human reviewers. It also noted that the `LogVolumeFunction` field and binder names follow the source's structure `LogVolume`, under Apache-2.0.
- **N02.** The `sources.toml` version note is outside the files of this port.
- **Uniqueness of the action in 13.5.** It is stated in the README only, as the module docstring of `Suggested.lean` says. It speaks of the canonical map into the completion of the calculus of labelled formulas (13.3). That calculus's operations carry the surjectivity theorem of the base §8.1 in their data, so it cannot be defined at the pins without sorry'd proofs inside a definition.
- **Ownership against open pull requests** was checked with `roadmaps grep` over the README and Lean files at all 420 open heads, and by reading the closest neighbours. No text read during this job asked for any action outside the brief.


Pull request: #7646 (roadmap/dimension-modules-and-definable-subspaces-part-ii at 754ae5c)
