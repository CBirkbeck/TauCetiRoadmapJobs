# PORT-NeronModelsAndHeights

- Branch: `roadmap/neron-models-and-heights`, head `9bc99371a897f39f366665fb4ca93f48ad6c2185`
  (`NeronModelsAndHeights: roadmap (README, Suggested.lean, metadata)`), on top of the supplier-additions
  commit `e1eb937` (NeronModelsAndSemistableAbelianVarieties §§1.12, 1.13 and 2.10, ids as in
  `additions.json`). The port commit touches only `TauCetiRoadmap/NeronModelsAndHeights/`
  (`README.md`, `Suggested.lean`, `metadata.toml`). The repair amended the port commit, which had not been
  pushed; the earlier head was `f32ae4e`.
- Build: `lake build TauCetiRoadmap.NeronModelsAndHeights.Suggested` →
  `Build completed successfully (10474 jobs).` with 7 warnings, all `declaration uses 'sorry'` (lines 109,
  129, 140, 153, 166, 182, 216), no other warning, no error. I re-ran the build after the repair.
  `Suggested.lean` did not change.
- Gate (on the amended commit, `--base origin/main --supplier-gaps add`):

```
gate NeronModelsAndHeights: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 gaps=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 section-needs=0 section-check=0 OK
  note: section check: citations of roadmaps not on main read against the head of the open pull request that adds each: DivisorClassesOnSurfacesOverFiniteFieldsPartIII (#8864 at f01f9a3); DivisorClassesOnSurfacesOverFiniteFieldsPartII (#8589 at b7db0ce); DivisorClassesOnSurfacesOverFiniteFields (#8015 at a9f7fc6)
```

## Repair (section-needs=5)

The worker's checks reported five `UNRESOLVED:` lines on `*Needs:*` lines. Two were for StableReduction §2.9
(README lines 315 and 583) and three for ResolutionInPositiveCharacteristic §§8.1 and 9.2 (lines 586 and
698). The checks read main at `bdc3f50`, where StableReduction stops at §2.8 and ResolutionInPositiveCharacteristic
does not exist. The open-pull-request index no longer lists the pull request that adds both. So no
`*Needs:*` citation of either id can resolve at this base. I changed only the three `*Needs:*` paragraphs:

- **§1.1:** `StableReduction §2.9` is removed. This restores the package's accepted line word for word.
  I had added it in the port.
- **§2.2:** `StableReduction §2.9` and `ResolutionInPositiveCharacteristic §§8.1 and 9.2` are removed. The
  rest of the line is unchanged, including the clause "for clause (2) and the formal library's routes,
  AbelianSchemesAndArithmeticModuli §§A1.5 and A3.2, DivisorClassesOnSurfacesOverFiniteFields §10.6 and
  SchemeAndStackFoundations §4.13".
- **§2.3:** `ResolutionInPositiveCharacteristic §8.1` is removed, and the line is rewrapped.

No mathematics is lost. The citations stay in the README everywhere else they stood, as the package
already did with StableReduction §2.9:

- the Conventions ("Projectivity", "The resolution statement");
- the statements of §2.2(b)(2) and §2.3(c), which cite ResolutionInPositiveCharacteristic §8.1 for (R₀)_k;
- the routes: StableReduction §2.9 (a)–(c) in §1.1(d)(i) and §2.2(b)(3); ResolutionInPositiveCharacteristic
  §9.2 (c) in step (i) of the route of §2.2(b)(2);
- the Layer 1 and Layer 2 Dependencies paragraphs;
- Scope and ownership;
- the contracts `From TauCetiRoadmap.StableReduction` and `From TauCetiRoadmap.ResolutionInPositiveCharacteristic`.

For the statements nothing is missing. (R₀)_k is defined in this README's Conventions with the body of
ResolutionInPositiveCharacteristic §8.1, and as `ResolutionByProjectiveModifications` in `Suggested.lean`.
Only the scheduling edge is lost: the routes of §§1.1(d)(i) and 2.2(b)(2)–(3) depend on those two
suppliers, and that dependency is now in prose only. Once the branch sits on a main that contains
ResolutionInPositiveCharacteristic and StableReduction §2.9, which the index reports as on main
(`roadmaps show` prints "at main" for both), the three citations should go back on the `*Needs:*` lines.
That is the red team's note RT~2a/N01, which the package deferred for the same reason.

## Draft pull request body

The result this roadmap serves is the finiteness of the Tate–Shafarevich group, together with the
Birch–Swinnerton-Dyer rank and leading-coefficient formula, for every abelian variety over a global
function field, which DivisorClassesOnSurfacesOverFiniteFields states given named inputs. One of those
inputs, that the formula follows once one primary part of Ш is finite, is reached along the route of the
formal library behind that roadmap through NeronModelsAndHeightsPartII and the FunctionFieldLeadingTerms
roadmaps. Those roadmaps take from this one the Néron models, identity models and volumes that enter the
leading coefficient. Over a base (a smooth projective geometrically connected curve `X` over a finite field
with function field `K`), the roadmap builds:

- the projective line over `𝔽_p` with its torus, its two ends and their end maps into Laurent series;
- covers of the line that are étale over the torus inside any nonempty open subset of `X`, obtained from
  Kedlaya's finite projections, and places of arbitrarily large degree;
- Néron models of abelian varieties over `K`. Each is an H-projective abelian scheme over an open subset
  containing the generic point, maps its points bijectively over every discrete valuation ring of
  ramification index one, and is H-quasi-projective given the resolution statement (R₀) over the constant
  field;
- identity models, with unique extension of homomorphisms, lifting of cartesian arrows and sections of
  finite index;
- the Lie bundle, the Euler characteristic `χ` and the volumes `q^χ · ∏ #G(κ(v))/#Lie_v(G)` of a smooth
  commutative group over `X`.

It adds three general sections to NeronModelsAndSemistableAbelianVarieties: base change of Néron models along
regular maps of discrete valuation rings (§1.12), the Lie bundle of a smooth group scheme (§1.13), and the
finite index of the sections of the identity component over a connected Dedekind scheme (§2.10).

## Roadmaps this one depends on that are still pull requests

- DivisorClassesOnSurfacesOverFiniteFields (§§4.5, 10.4, 10.6)
- DivisorClassesOnSurfacesOverFiniteFieldsPartII (§1.1)
- DivisorClassesOnSurfacesOverFiniteFieldsPartIII (Conventions and §1.1)

ResolutionInPositiveCharacteristic (§§8.1, 9.2) and StableReduction §2.9, which the pull request adding
ResolutionInPositiveCharacteristic adds to StableReduction, are cited in prose and in the contracts only,
not on a `*Needs:*` line (the Repair section above). This brief's list of open pull requests and its overlap
report list that pull request as open. The tool's index now reports both ids on main. Neither is at this
branch's base `bdc3f50`. If the pull request is still open when the worker submits, the prose citations
depend on it, and it merges first. The overlap report's lead "StableReduction §2.9 … only an open revision
defines it" refers to the same pull request.

## Changes made in the port

The package README was already in the upstream order (Summary, Conventions, Layers 1–3, Downstream
consumers, Provenance, Scope and ownership, Exact supplier contracts, References). Main roadmaps
(ArithmeticStatisticsPartIII, ComplexMultiplicationAndExplicitReciprocity, DeligneWeightsAndPurity) put
Provenance in the same place, so no section moved. Edits:

- **Summary.** The first two sentences now give the end goal and the chain: the end goal and the roadmap
  that states it, then the input with NeronModelsAndHeightsPartII and FunctionFieldLeadingTerms. The package
  needed three sentences for this. I tightened the overview from 615 to 586 words. The volume formula moved
  into the paragraph on what the roadmap builds, the neighbours became one paragraph, and the layer guide
  became one sentence. Every statement in the overview is one the layers make; no claim was added. It is
  still above the guide of about 500 words for a long roadmap.
- **REV-PKG C01.** The three layer-form `*Needs:*` citations now read
  `NeronModelsAndSemistableAbelianVarieties §§1.1–1.5, 1.8–1.10, 1.12 and 2.2` (§2.2),
  `NeronModelsAndSemistableAbelianVarieties §§2.1 and 2.10` (§2.3) and
  `NeronModelsAndSemistableAbelianVarieties §§1.11 and 1.13` (§3.4). These ids are the ones the supplier
  commit gives the units: README lines 583, 623 and 998 of that roadmap.
- **REV-PKG C02.** The JacobianChallenge contract now serves "the routes of §2.2(b)(2)–(3)". `JacobianChallenge §E.2` was already on the `*Needs:*` line of §2.2.
- **REV-PKG C03.** This was already applied in the package (`TauCeti.AlgebraicGeometry.Neron.Model.extend` for a smooth `H`,
  `NeronModel.extendHom` for two Néron models). I checked both at the pin: `Neron/Model.lean` lines 181 and 405.
- **REV-PKG C04.** The Scope "owns" bullet now reads: `ω_G` of a commutative group (smooth or not); for a
  smooth one, the functoriality, affine charts and dual-number clause of its Lie bundle, "which is the Lie
  bundle of NeronModelsAndSemistableAbelianVarieties §1.13, where its local freeness, rank and base change are
  stated"; `χ(G)` and the volumes. §3.4(b) now says that its `Lie G` is `Lie(G/S)` of that §1.13, so the
  object has one owner.
- **REV-PKG N01.** Conventions: "a base in the sense of the Conventions of
  DivisorClassesOnSurfacesOverFiniteFieldsPartIII, with the properties of its §1.1". I checked its
  Conventions ("A *base* is a base in the sense of DivisorClassesOnSurfacesOverFiniteFields §10.4") and its
  §1.1 ("Let `B` be a base (Conventions). Prove: …").
- **REV-PKG N02.** The §1.9 contract now says that the abelian scheme over an open subset is used by that
  roadmap's §2.10, not by the route of §2.2(b)(3), which spreads out the closure of `A` in `ℙⁿ_X`.
- **`*Needs:*` lines of §§1.1, 2.2 and 2.3 (repair).** StableReduction §2.9 and
  ResolutionInPositiveCharacteristic §§8.1 and 9.2 are not on these lines; they are cited in the
  Conventions, the statements, the routes, the Dependencies paragraphs, Scope and the contracts. On §1.1 this
  is the package's line. On §§2.2 and 2.3 it departs from the package, whose lines named
  ResolutionInPositiveCharacteristic. The Repair section above gives the reason.
- Line wrapping only in the Conventions (Projectivity) and on three `*Needs:*` lines.

`Suggested.lean` is byte-identical to the package's. `metadata.toml` is `topic = "math.AG"`, `core = true`,
the same as NeronModelsAndSemistableAbelianVarieties on main. The roadmap is arithmetic geometry, a core area.

## Lean file

- **What moved from the Lean to the README:** nothing. The file has 7 headline theorems and the 4 definitions
  they need, with no padding, no sorry'd data, no `set_option` and no `example`:
  - `exists_cover_etale_over_torus`, `exists_place_card_residueField_gt`,
    `exists_closedPoint_card_residueField_gt`;
  - `neronModel_isHQuasiProjective`, `neronModel_exists_open_abelian`,
    `neronModel_existsUnique_extend_dvr`, `exists_identityModel`;
  - `genericSpec`, `IsHProjective`, `IsHQuasiProjective`, `ResolutionByProjectiveModifications`.
- **Headlines not statable:** none. Clause (1) of §2.2(b) is not restated, because
  NeronModelsAndSemistableAbelianVarieties §1.9 states it (its `DedekindExistence`). Layer 3 has no
  headline theorem. The module docstring says both.
- **Signatures, checked mechanically.** I appended `#check @name` for all 11 declarations and `#min_imports` to
  the file, built it once, read the output and restored the file (identical to the package's file, checked
  with `diff`). Every elaborated type carries its binders in its own signature: there is no `variable` block.
  Each type matches its README statement: §§1.1(d)(i), (ii), (ii′); 2.2(b)(2)–(4); 2.3(c). Nothing changed.
- **Imports.** `#min_imports` reported "Imports are minimal, but can be normalized". It would drop the two
  Mathlib lines, which the Tau Ceti modules re-export. I kept them: they are the Mathlib modules the file
  uses, and the brief does not require a minimal list. Every module exists at the pins (the build).
- **Restated supplier definitions.** I compared `IsHProjective`, `IsHQuasiProjective` and
  `ResolutionByProjectiveModifications` with ResolutionInPositiveCharacteristic's `Suggested.lean` at main.
  The bodies are equal token for token up to bound-variable names. They live under
  `TauCetiRoadmap.NeronModelsAndHeights`, so no fully qualified name collides; they are restated because one
  roadmap file cannot import another.

## Supplier replacements and duplication removals

None was needed. The sweep, by object, used `roadmaps grep` over main and the open heads (`--readme-only`,
case-insensitive), with these patterns:

- `over-cover`;
- `étale over the torus|etale over the torus`;
- `torus inclusion|torusInclusion|torus window`;
- `end maps?`;
- `large degree`;
- `identity model`;
- `H-quasi-projective`;
- `Lie bundle`;
- `local volume|vol_v`;
- `Néron models? over (a|the) base|over base curves|over a base curve`;
- `LaurentSeries \(ZMod|𝔽_p\(\(T\)\)`.

I read every hit outside this roadmap. None plans the same object:

- AdicSpacesPartII/III: affinoids étale over a rigid torus;
- FunctionFieldArithmetic §5.2: effective divisors in large degree, and the adelic local volumes of its own
  Haar measures;
- ArakelovGeometryAndAbelianHeights: a semi-abelian "Tate elliptic identity model";
- ClassicalAdicEtaleCohomologyPartII: "identity model" meaning the identity morphism;
- AbelianSchemesAndArithmeticModuli §A1.3: the Lie algebra of an abelian scheme, already cited as a comparison;
- the rest are unrelated uses of the words.

`H-quasi-projective` has no hit outside this roadmap: its owner, StableReduction §2.9, writes it in another
form. This roadmap owns over-covers, covers étale over the torus, Néron models over a base in the form of
groups over a base, identity models with their universal clauses, and the volumes. No other roadmap on main
or at an open head states them. The general statements behind them are cited: NeronModelsAndSemistableAbelianVarieties
§§1.1–1.13, 2.1, 2.2, 2.10; GroupSchemesOverABase §0.2; StableReduction §2.9. Ownership against open pull requests
was checked with the tool, which covered 519–524 open heads. No other open pull request or board package adds
1.12, 1.13 or 2.10 to the supplier: the heads that change it add §§3.1–3.9 only.

## Dependency check

```
depcheck: 159 roadmaps, 1027 edges, 0 problem(s)
```

This is the final README, after the repair. Before the repair it read
`depcheck: 165 roadmaps, 1043 edges, 0 problem(s)`, and earlier in the port
`depcheck: 168 roadmaps, 1046 edges, 0 problem(s)`. No UPWARD, CYCLE or `moved:` line.

## Section check

The final README, after the repair, against this worktree's base:

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: DivisorClassesOnSurfacesOverFiniteFieldsPartIII (#8864 at f01f9a3); DivisorClassesOnSurfacesOverFiniteFieldsPartII (#8589 at b7db0ce); DivisorClassesOnSurfacesOverFiniteFields (#8015 at a9f7fc6)
sections: 0 finding(s) against bdc3f5060f12 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Before the repair the same check gave the five `UNRESOLVED:` lines the worker reported: StableReduction §2.9
at README lines 315 and 583, ResolutionInPositiveCharacteristic §8.1 at 586 and 698, and
ResolutionInPositiveCharacteristic §9.2 at 586. The output ended
`sections: 5 finding(s) against bdc3f5060f12`.

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | StableReduction §2.9 | not at base `bdc3f50` (StableReduction stops at §2.8); yes in the index's main (`roadmaps show StableReduction`, "at main", `### 2.9 H-projective and H-quasi-projective morphisms`) | yes: (a) H-projective ⇒ `IsProjective`, the identification of the projective bundle of a free module with `ℙⁿ`; (b) composites | cited in the route and the Dependencies paragraph only; taken off `*Needs:*` in the repair (the package's line) |
| 2.2 | StableReduction §2.9 | as for 1.1 | yes: (a) and (c), projective over a ring ⇔ H-projective | cited in the route of (3) and the Dependencies paragraph only; taken off `*Needs:*` in the repair |
| 2.2 | ResolutionInPositiveCharacteristic §§8.1 and 9.2 | not at base `bdc3f50`; yes in the index's main (`roadmaps show ResolutionInPositiveCharacteristic`, "at main", `### 8.1 The statement (R₀)_k and (R)_k ⇒ (R₀)_k`, `### 9.2 Relative forms`) | yes: §8.1 states (R₀)_k, the hypothesis of (b)(2); §9.2 (c) gives the smooth projective model of step (i) of the route of (2) | cited in clause (2), the route of (2), the Dependencies paragraph and the contract; taken off `*Needs:*` in the repair |
| 2.3 | ResolutionInPositiveCharacteristic §8.1 | as for the row above | yes: (R₀)_k, the hypothesis of the "in particular" clause of (c) | cited in (c), the Dependencies paragraph and the contract; taken off `*Needs:*` in the repair |
| 2.2 | NeronModelsAndSemistableAbelianVarieties §1.12 | yes (this branch's supplier commit) | yes: for a connected Dedekind `S`, closed `s`, regular local `O_(S,s) → R`, `M ×_S Spec R` is the Néron model of `A_F` | id form (C01) |
| 2.3 | NeronModelsAndSemistableAbelianVarieties §2.10 | yes (this branch) | yes: `M(S)/M⁰(S) ↪ ∏_(t∈T) Φ_t(κ(t))` with `T` finite | id form (C01) |
| 3.4 | NeronModelsAndSemistableAbelianVarieties §1.13 | yes (this branch) | yes: `ω_G`, `Lie(G/S)` finite locally free of the relative dimension, base change, finite cohomology over a proper base | id form (C01) |

The section check (`0 finding(s)`, above) and the resolver confirm the other citations. I re-read the targets on main and at the open heads: GroupSchemesOverABase §0.2;
SchemeAndStackFoundations §§0.8, 0.9, 0.15, 0.21, 2.5, 2.6, 3.8 and 4.13; StableReduction §0.1;
AlgebraicCurves §§5.6 and 12G; FunctorOfPoints §5.1 (its "LRS comparison: sheaf of differentials" holds for
every ring `A`, which covers the "every ring `R`" of §3.4(b)); JacobianChallenge §E.2; AbelianSchemesAndArithmeticModuli
§§A1.3, A1.5 and A3.2; DerivedDeRhamCohomology §0.23; PadicDifferentialEquationsAndRigidCohomology §RD.5.6;
FunctionFieldArithmetic §5.1; DivisorClassesOnSurfacesOverFiniteFields §§4.5, 10.4 and 10.6;
DivisorClassesOnSurfacesOverFiniteFieldsPartII and PartIII §1.1; ResolutionInPositiveCharacteristic §§8.1
and 9.2. Every Tau Ceti name the README cites exists at the pin. I opened each file:

- `Neron/Model.lean`: `Model` 89, `NeronModel` 107, `Model.hom_ext` 161, `Model.extend` 181,
  `NeronModel.extendHom` 405, `existsUnique_iso` 471;
- `Neron/GroupLaw.lean`: `grpObj` 79, `existsUnique_grpObj_isMonHom` 135, `isCommMonObj` 141, `homMulEquiv` 162;
- `Neron/BaseChange.lean`: `baseChange` 86, `restrict` 158;
- `Neron/MappingProperty.lean`: `NeronMappingProperty` 91;
- `ArithmeticZeta.lean`: `AlgebraicGeometry.Scheme.Hom.finite_setOf_natCard_residueField_eq` 99;
- `Cohomology/EulerCharacteristic.lean`: `AlgebraicGeometry.Scheme.Modules.eulerCharBelow` 114;
- `Algebra/AlgebraicGroup/Tangent/Lie/BaseChange.lean`: `Derivation.cotangentDualBaseChangeEquiv` 347;
- `Geometrically/Connected.lean`: `TauCeti.geometricallyConnected_of_section` 130;
- `RingTheory/RegularLocalRing/RegularAlgebraMap/Basic.lean`: `TauCeti.Excellence.RegularAlgebraMap` 63;
- `Modules/Differentials/Rational.lean`: `TauCeti.AlgebraicGeometry.relativeDifferentialsGenericStalkEquiv` 61;
- `Fibers/SchematicDensity.lean`: `TauCeti.ext_of_genericFiberι_eq` 62;
- `ProjectiveSpectrum/ProjectiveLine/Basic.lean`: `projectiveLine.infinity` 640.

## Adversarial pass (the ported statements, recomputed)

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| §1.1(a) end map `ι_∞` | `a = T + T⁻²` | coefficient of `T^i` in `ι_∞(a)` is that of `T^(−i)` in `a`; coefficients at `1, −2` go to `−1, 2`: `T⁻¹ + T²` | Check true; `sgn(sgn·i) = i` gives injectivity | none |
| §1.1(b) places of `Line_2` | `p = 2`, degree ≤ 2 | degree one: `0, 1, ∞`; `T² + T + 1` irreducible over `𝔽_2` (no root), `#κ = 4` | Check true | none |
| §1.1(c) over-cover not étale | Frobenius `T ↦ T^p` | derivative `p·T^(p−1) = 0` in characteristic `p`; preimage of the torus is the torus | Check true | none |
| §1.1(d) lemma | `p = 3`, `n = 1`, `x = T`; `a ∈ 𝔽_3`; `α ∈ 𝔽_9 ∖ 𝔽_3`; `n = 0` | `a³ − a = 0`, the end `0`; `α³ − α ≠ 0`, in the torus, `deg = 2 ∤ 1`; `AS_0 = x − x = 0`, not étale | divisibility and `n > 0` both needed | none |
| §1.1(d)(i) naive coordinate | `y² = x³ − x` over `𝔽_3` | roots `0, 1, 2` (`2³ − 2 = 6 ≡ 0`); `1, 2` in the torus, where `x` ramifies | Check true | none |
| §1.1(d)(ii′) | `Y = Spec 𝔽_q`; `n = 0`; `#F > pⁿ` | no non-closed point and the conclusion fails for `pⁿ ≥ q`; `p⁰ = 1 < #κ` for every closed point; every residue field ⊇ `F` | the non-closed point is needed; `Nat.card` is never the junk `0` (residue fields at closed points are finite) | none |
| §2.2(a) `c_v` | nonsplit `I₅`; `(ℤ/2)_X`; `𝔾_a` | Frobenius `−1` on `ℤ/5`: orbits `{0}, {1,4}, {2,3}`, so `c_v = 1`, 3 components over `κ(v)`, 5 over the closure; `2`; `1` | Checks true | none |
| §2.2(a) `𝔾_m` not Néron | `T = X`, nonconstant `t ∈ K^×` | `Γ(X, O_X) = k` (proper, geometrically connected and reduced), `t ∉ k^×` | Check true | none |
| §2.2(b)(4) regularity | `φ(ϖ) = 0`; `F ⊗_K K(ϖ^(1/p^m))` | `m_R = φ(m_v)R = 0`, impossible for a DVR; `F[x]/(x^(p^m) − ϖ)` Eisenstein at the uniformiser `φ(ϖ)` of `R`, a field | `φ` injective, flat, regular; §1.12 applies | none |
| §2.2 "index one matters" | split `I₁`, `R` in `K_v(√ϖ)`, `p` odd | `v_R(q) = 2`, `v_R(√ϖ) = 1`, odd, so non-identity component of the `I₂` model over `R`; `N_R` has connected special fibre | bijectivity fails without `φ(m_v)R = m_R` | none |
| §2.2(b)(3) | `A = Spec K`; constant `E₀ × X` | `N = X`, `U = X`; `E₀ × X ⊂ ℙ²_X` | holds | none |
| §2.3 lifting | `H ≅ N_T` with geometrically connected fibres | `N_(j(t)) ⊗ κ(t)` connected ⇒ `N_(j(t))` connected ⇒ `(N⁰)_T → N_T` is a surjective open immersion | iso; clause true | none |
| §2.3 / §2.10 finite index | split `I_n` Tate curve over a complete DVR | `K^×/(R^× q^ℤ) ≅ ℤ/n = Φ(κ)`; all bad fibres `I₁` or nonsplit `I₅`: each `c_v = 1`, cokernel trivial | Checks true | none |
| §3.4(b) `Lie`, not `ω` | vector group of `O(1)` on `ℙ¹_(𝔽_q)` | `Lie = O(1)`, `ω = O(−1)`; `χ(O(1)) = 2`, `χ(O(−1)) = 0`; `vol_v = q_v/q_v = 1`; volume `q²` against `1` | Check true | §3.4(b) names §1.13 as owner |
| §3.4(b) dual numbers, every ring `R` | non-affine `G`, arbitrary `R` | FunctorOfPoints §5.1 "LRS comparison: sheaf of differentials" for every `A`: `Hom_A(Γ(x^*Ω), A)` | holds for every `R` | none |
| §3.4(c) volumes | `𝔾_m` on genus `g`; `E₀ : y² = x³ − x` over `𝔽_3`; `μ_p`; `(ℤ/2)_X`; trivial group, `E = ∅` | `χ = 1 − g`, `vol_v = (q_v − 1)/q_v`; `#E₀(𝔽_3) = 4` (`(0,0), (1,0), (2,0), ∞`), `3·(4/3)² = 16/3`; `(1 + bε)^p = 1`, `vol_v = 1/q_v`, rank of `ω` is `1` against relative dimension `0`; `0`, `2` against `1` for `G⁰`; `1` | all Checks true | none |
| Conventions: H-projective against `IsProjective` | affine base, `M` on `n + 1` generators | `A^(n+1) ↠ M` gives `ℙ(M) ⊂ ℙⁿ_A` closed; StableReduction §2.9 Check: disjoint union of `ℙⁿ` over infinitely many points is projective, not H-projective | "agree over an affine base" true, the affine hypothesis needed | none |
| `ResolutionByProjectiveModifications` | body against ResolutionInPositiveCharacteristic at main | equal up to the names `X`/`Y` of bound schemes | README, Lean and owner agree | none |
| Summary headlines against the layers | each of the three bullets | same hypotheses as §§1.1(d)(i)–(ii), 2.2(b)(1)–(4), 2.3(c) | consistent | reworded only |

## Anything unresolved

- The `*Needs:*` lines of §§1.1, 2.2 and 2.3 do not name StableReduction §2.9 or
  ResolutionInPositiveCharacteristic §§8.1 and 9.2, although the routes of §§1.1(d)(i) and 2.2(b)(2)–(3) use
  them (the Repair section). They should go back on those lines once the branch sits on a main that has
  both ids. At this base the section check refuses them.
- The overview has 586 words, against a guide of about 500 for a long roadmap.
- The prose mentions AbelianDualityAndLifting, a roadmap of the same family that is on the board at the
  design stage. It is not on main and has no open pull request. The mentions are descriptive: the class of
  the dual in §2.2(c), the cartesian arrows in the Conventions, and the naturality of the dual-number
  identification in the comparisons of §3.4, "its Addition 8 at SchemeAndStackFoundations §3.8", carried
  as filed. They are on no `*Needs:*` line and in no contract. The notions filed under it (groups over a
  base, cartesian arrows) are stated in this README's Conventions.
- The Summary and Downstream consumers name the consumers NeronModelsAndHeightsPartII, FunctionFieldLeadingTerms
  (and its Parts), TransferToTheTorus, CrystalsAndSyntomicWindows (Parts VI and VII) and AbelianDualityOnTori.
  They are later in the merge order or still on the board, and none is a supplier.

## Filed text

| Filed section | Where in the roadmap | Status |
| --- | --- | --- |
| Statement, "Scope" paragraph | Summary, layer guide, Scope and ownership | reworded |
| "What the statuses mean" | Conventions, "Statuses" | reworded |
| "Conventions and notation" | Conventions | reworded: DIV-III §1 → DivisorClassesOnSurfacesOverFiniteFieldsPartIII (Conventions and §1.1), DIV-II §1(a) → DivisorClassesOnSurfacesOverFiniteFieldsPartII §1.1, ADL §1(a) in prose |
| "Owned elsewhere" | Scope and ownership; contracts | reworded; "the top §3(e)" → DivisorClassesOnSurfacesOverFiniteFields §10.4, "§5" → §10.6, "RPC §3" → ResolutionInPositiveCharacteristic §8.1, "RPC §4(d)" → §9.2 (c), the names those texts have now; carried in Scope and the contract |
| §1 (a) | §1.1(a) | reworded |
| §1 (b) | §1.1(b) | reworded |
| §1 (c) | §1.1(c) | same |
| §1 (d), routes, lemma | §1.1(d) | reworded; (ii) carried, (ii′) beside it; status T1 and "proved in the formal library" as filed |
| §1 Needs | §1.1 `*Needs:*` | same |
| §1 addition (A1) | NeronModelsAndSemistableAbelianVarieties §1.12 (supplier commit of this branch) | moved: end of supplier Layer 1 instead of "after §1.10"; statement as filed; cited as §1.12 |
| §1 addition (A2) | NeronModelsAndSemistableAbelianVarieties §2.10 | moved: end of supplier Layer 2 instead of "after §2.2"; statement as filed; cited as §2.10 |
| §1 addition (A3) | NeronModelsAndSemistableAbelianVarieties §1.13 | moved: §1.13 since §1.12 is (A1); statement as filed; §3.4(b) now names it as the owner of `Lie G` |
| §2 (a) | §2.2(a) | reworded |
| §2 (b) | §2.2(b) | corrected: F01 (REV-DESIGN-NeronModelsAndHeights), as in the package: (1), (3), (4) unconditional, (2) given (R₀)_k, the filed form said to follow for a base of universe `0` |
| §2 (c) | §2.2(c) | corrected: F01 (REV-DESIGN-NeronModelsAndHeights); statuses T1/T2 and "proved in the formal library" as filed |
| §2 (d) | §2.2(d) | reworded |
| §2 Needs | §2.2 `*Needs:*`; Layer 2 Dependencies | reworded: the supplier ids as they are now (§1.12 for (A1)). The filed "RPC §§3, 4(d)" (ResolutionInPositiveCharacteristic §§8.1 and 9.2) is refused by the section check at this branch's base ("no roadmap has that name"), so it is not on the `*Needs:*` line. It is carried in clause (2), the route of (2), the Layer 2 Dependencies paragraph and the contract. "ADL §§1(a), 4" is in prose, as before. |
| §3 (a)–(b) | §2.3(a)–(b) | reworded |
| §3 (c) | §2.3(c) | corrected: F01 (REV-DESIGN-NeronModelsAndHeights), as in the package |
| §3 comparisons | §2.3 Comparisons | reworded |
| §3 Needs | §2.3 `*Needs:*` | reworded: (A2) cited as NeronModelsAndSemistableAbelianVarieties §2.10 |
| §4 (a)–(c), route, comparisons | §3.4 | reworded; statuses as filed; (A3) cited as §1.13 |
| "Not in this entry" | Scope; Downstream consumers | reworded |
| Why it matters (end goal) | Summary, first two sentences | reworded: the end goal, the roadmap that states it, and the chain |
| Known sources | References; `sources.toml` | same keys |

## Beyond the filed text

- The port adds the sentence in §3.4(b) that its `Lie G` is `Lie(G/S)` of NeronModelsAndSemistableAbelianVarieties §1.13. In
  the §1.9 contract it adds the clause on which section uses the abelian scheme over an open subset.
- Everything else beyond the filed text is the package's, unchanged:
  - `Suggested.lean`;
  - §1.1(d)(ii′);
  - the complete routes of §2.2(b)(1), (3) and (4);
  - the Checks, API bullets, comparisons and provenance section;
  - the Conventions on the Lean base, on H-projectivity and on (R₀)_k.

## Doubts about the filed text

- I opened the named development's assembly file at the recorded commit (OAI26lib,
  `lean/OAI/AlgebraicGeometry/FunctionFieldBSD/Assembly/BirchSwinnertonDyer.lean`). `BaseTools.functionBSD`
  is a theorem with the term `@instBaseTools` and no class argument. `Neron.functionBSD` applies
  `Neron.existence` to `DualTheory.functionBSD` and `Resolution.Available.functionBSD`.
  `NeronIdentity.functionBSD` applies `instNeronIdentityOfNeron` to `Neron.functionBSD`. This bears out the
  filed statuses of §§1(d), 2(c) and 3(c). `Resolution.Available.functionBSD` is defined outside that file.
  I did not open the files below the assembly, so I have not checked myself that they are free of `sorry`.
  The statuses stay as filed.
- These doubts are carried from the package and unchanged:
  - §2(b)(2) has no complete route through the tree, because steps (ii)–(iv) of the library's construction
    are an outline (status T2, as filed);
  - the passage from (R₀) of DivisorClassesOnSurfacesOverFiniteFields §10.6 to (R₀)_k is stated for bases
    of universe `0` only;
  - the filed homes "after §1.10" and "after §2.2" of (A1) and (A2) are not the ends of their layers, so
    the units stand at §1.12 and §2.10.
- No plain slip was found to correct.


Pull request: #9780 (roadmap/neron-models-and-heights at 9bc9937)
