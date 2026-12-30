# Review of SchemeAndStackFoundations (pull request #4629 at 84b73bd)
**Verdict:** needs changes

**Summary.** A review of the change against `main`: 104 changed lines since `47be388`. Changes are needed: absolute weak normalization has two planned owners, and the added G-ring and closed-point supplier statements lack their Lean acceptance signatures. One small correction and one format note remain nonblocking. The automatic checks, direct elaboration and two signature probes pass; neither previous finding is repaired, and no scope or licence question remains for a human.

## R01 (P2) — The affine absolute weak normalization construction has two planned owners

Implementers are being asked to construct the same ring predicate and reflection independently. In `TauCetiRoadmap/SchemeAndStackFoundations/README.md`, §0.38, lines 2889–2901, the new targets include “Define *IsAbsolutelyWeaklyNormalRing*” and absolute weak normalization with its universal property. Open PR #453 already specifies that predicate in `TauCetiRoadmap/CommRingFactorizationSystems/README.md`, F1, lines 710–722, and the affine reflection, its unit and universal property in F4, lines 783–792. Restricting §0.38(i) to affine schemes gives exactly that reflection; the factorization-system interpretation does not make it another object.

Settle the shared ownership explicitly. SchemeAndStackFoundations is the roadmap on `main`, so retain the foundational construction here and coordinate F1/F4 of #453 to cite §0.38 for it, keeping the factorization-system characterization and comparison there. Do not make this roadmap depend on the open one. The existing reference to DiamondsAndVStacks D6.9 already separates seminormality; the same separation is needed for absolute weak normalization.

## R02 (P2) — The new G-ring and closed-point supplier results have no acceptance signatures

The addition supplies results to DiamondsAndVStacksPartII without adding their signatures to the supplier's acceptance file. `TauCetiRoadmap/SchemeAndStackFoundations/README.md`, §§0.36–0.37, lines 2846–2871, asks for strict-henselization preservation of G-rings and the closed-point criterion for universal injectivity, but `TauCetiRoadmap/SchemeAndStackFoundations/Suggested.lean` is unchanged and contains neither statement. Both are statable on the pinned carriers, without new definitions. These probes elaborate under the defaults:

```lean
theorem strictHenselization_probe (R Ω : Type u) [CommRing R] [IsLocalRing R]
    [Field Ω] [Algebra R Ω] [Algebra (IsLocalRing.ResidueField R) Ω]
    [IsScalarTower R (IsLocalRing.ResidueField R) Ω]
    [IsSepClosure (IsLocalRing.ResidueField R) Ω] [TauCeti.Excellence.IsGRing R] :
    TauCeti.Excellence.IsGRing (TauCeti.StrictHenselization.algebra R Ω) := by
  sorry
```

```lean
theorem closedPoints_probe (k : Type u) [Field k] [IsAlgClosed k]
    {X Y : Scheme.{u}} (s : X ⟶ Spec (.of k)) (f : Y ⟶ X)
    [LocallyOfFiniteType s] [LocallyOfFiniteType (f ≫ s)]
    (h : ∀ x : X, IsClosed ({x} : Set X) → Set.Subsingleton (f ⁻¹' {x})) :
    UniversallyInjective f := by
  sorry
```

Add these supplier statements, with the roadmap's names and the required individual imports, at the end of the existing namespace. The imports used by the probes are `TauCeti.RingTheory.StrictHenselization.ResidueField`, `TauCeti.RingTheory.RegularLocalRing.GRing`, `TauCeti.AlgebraicGeometry.Morphisms.UniversalHomeomorphism` and `Mathlib.AlgebraicGeometry.AlgClosed.Basic`. The elaborated types retain the separable-closure, scalar-tower, G-ring and both local finite-type hypotheses.

## C01 — The cited ascent proof does not cover arbitrary Noetherian rings

In `TauCetiRoadmap/SchemeAndStackFoundations/README.md`, §0.38(v), lines 2918–2921, “AGLR, proof of Proposition 2.15” leads to an argument for excellent rings, whereas the target allows arbitrary Noetherian rings. AGLR v2, Proposition 2.15 and its proof, printed p. 12, explicitly use excellence and invoke Manaresi; Kollár's remarks after Theorem 37 identify the N-1 restriction of that earlier result.

The general statement is supported by Kollár, *Variants of normality for Noetherian schemes*, Propositions 38 and 11 (arXiv v2, printed pp. 13–14 and 5): regular ascent and faithfully flat descent. Cite these for this step and add the reference, retaining the theorem's generality. This remains the previous C01.

## N01 — The strict-henselization pointer would be clearer as §0.10

In `TauCetiRoadmap/SchemeAndStackFoundations/README.md`, §0.36, line 2847, “the strict henselization of §0.12” would more directly point to §0.10, lines 1188–1195, which introduces that carrier; §0.12 supplies the étale-neighbourhood comparison. This is the previous N01, still unrepaired.

## Previous findings

- R01: not repaired. Section 0.38 still says “Define *IsAbsolutelyWeaklyNormalRing*” and requires the universal normalization; PR #453 F1/F4 still owns the same affine predicate and reflection. Both passages were reopened; R01 above carries the finding.
- R02: not repaired. Sections 0.36–0.37 still request “*IsGRing.strictHenselization*” and “*universallyInjective_of_closedPoints*”, while `Suggested.lean` still has neither signature. The two probes were rerun; R02 above carries the finding.
- C01: not repaired. Section 0.38(v) still cites “AGLR, proof of Proposition 2.15” for the unrestricted Noetherian ascent step; the citation correction remains C01.
- N01: not repaired. Section 0.36 still says “the strict henselization of §0.12”; the more direct carrier pointer remains N01.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §0.36 G-ring preservation; R02 | `R = 𝔽₂` | `R^sh = 𝔽̄₂`; both spectra have one prime; both completion maps are identities | Both are G-rings | Add signature, R02 |
| §0.36 regular completion and normality | `R = ℤ₃` | `(R^sh)^∧ = W(𝔽̄₃)`; generic fibre `Frac W(𝔽̄₃)`; closed fibre `𝔽̄₃` | Both fibres geometrically regular; completed DVR normal | none |
| §0.37 closed-point criterion; R02 | `t ↦ t²` over `ℂ` | Fibre at `1` is `Spec(ℂ × ℂ)`; two points; off-diagonal pairs `(1,−1)`, `(−1,1)` | Hypothesis and universal injectivity both fail | Add signature, R02 |
| §0.37 finite-surjective consequence | `k[t³] ⊂ k[t]`, algebraically closed `char k = 3` | Fibre at `a³` is `k[t]/(t−a)³`; one geometric point; map degree `3` | Universal homeomorphism; not isomorphism | none |
| §0.37 diagonal route | Previous cubic map | Self-product ring `k[u,v]/(u−v)³`; diagonal quotient `k[u]`; identical prime spectra | Diagonal surjective despite nilpotents | none |
| §0.37 node Check | `k[t²−1,t³−t] ⊂ k[t]`, `char k ≠ 2` | Fibre over node is `k[t]/(t²−1) = k × k` | Two points exclude universal injectivity | none |
| §0.37 algebraic-closedness Check | `Spec ℂ → Spec ℝ` | One point before base change; `ℂ ⊗_ℝ ℂ = ℂ × ℂ`, two afterward | Algebraic-closedness is necessary | none |
| §0.37 empty boundary | `∅ → Spec k` | All fibres empty; diagonal `∅ → ∅` surjective; original map not surjective | First assertion holds; second hypothesis fails | none |
| §0.38 square–cube condition | `ℚ`; `ℤ/4` | Over `ℚ`, root `b/a` when `a ≠ 0`; in `ℤ/4`, roots `0,2` both square/cube to `0` | Field passes; nonreduced ring fails uniqueness | none |
| §0.38 absolute weak normality; R01 | `𝔽₃`; `𝔽₃[t]` | In `𝔽₃`, Frobenius is identity; in `𝔽₃[t]`, `3³t = 0³`, but no cube root of `t` | First absolutely weakly normal; second not | Single owner, R01 |
| §0.38 weak normality | `𝔽₃[t]`; `𝔽₃[t²,t³]` | First normal; in second `x=t`, `3x=0`, `x³=t³` belong, but `x` does not | Distinguishes weak from absolute normality | none |
| §0.38 localization and scheme forms | `ℚ[t²,t³]`, invert `t²` | `t=t³/t²`; localization is `ℚ[t,t⁻¹]`; cusp ring lacks `t` | Localized ring normal; cusp fails square–cube condition | none |
| §0.38(i) normalization and factorization | `A=ℚ[ε]/ε²`, target AWN ring `ℚ` | `A^awn=ℚ`; every `A → ℚ` kills `ε`; exactly one factorization | Universal property has correct direction | none |
| §0.38(i) affine reflection; R01 | `A=𝔽₃(t)` | Both proposed reflections give `⋃ₙ 𝔽₃(t^(1/3ⁿ))`; same unit `A ↪ A^perf` | Same object in §0.38 and #453 F4 | Single owner, R01 |
| §0.38(ii) birational rigidity | `A=ℚ[t]`; contrast cusp | For normal `A`, integral `B ⊂ ℚ(t)` equals `A`; cusp admits proper `B=ℚ[t]` | AWN hypothesis excludes cusp counterexample | none |
| §0.38(iii) inclusion and finiteness | `A=ℚ[t²,t³]` | `A^awn=A^ν=ℚ[t]`; generators `1,t` over `A` | Integral, finite, inside `ℚ(t)` | none |
| §0.38(iii) generic characteristic boundary | `A=𝔽₃[t]` | `A^ν=A`; `A^awn=⋃ₙ 𝔽₃[t^(1/3ⁿ)]`; `t^(1/3) ∉ 𝔽₃(t)` | Characteristic-zero hypothesis excludes failure | none |
| §0.38(iv) equivalence | `A=ℤ`; negative control `𝔽₃[t]` | For `ℤ`, `x=b/ℓ`, `x^ℓ=a`; valuations force `x ∈ ℤ`; polynomial example WN true, AWN false | Torsion-free equivalence and boundary agree | none |
| §0.38(v); C01 | `ℚ → ℚ[t]`; `𝔽₃ → 𝔽₃[t]` | First: AWN true/true; second: true/false; both maps smooth and faithfully flat | Torsion-free assumption essential | Wider proof citation, C01 |
| §0.38 finite birational corollary and completions | `A=ℤ_(3)` | Integral intermediate `B ⊂ ℚ` equals `A`; completion `ℤ₃` normal; AWN true on both | Rigidity and completion comparison agree | none |
| §0.38 characteristic-p comparison with §0.26 | Cusp-root equation, `p=2,3,5` | If `a=c²,b=c³`, then `c²=a`, `c³=b`, `c⁵=ab`; all lie in `A` | p-root closure forces square–cube root | none |
| §0.38 cusp Check | `A=k[t²,t³]`, `char k=0` | `(t²)³=(t³)²=t⁶`; unique candidate `t ∉ A`; normalization `k[t]` | Check refutes seminormality correctly | none |
| §0.38 unramified-order Check | Unramified quadratic `L/ℚ₃`; `A=ℤ₃+3O_L` | Residues `𝔽₃ ⊂ 𝔽₉`; `𝔽₉ ⊗_𝔽₃ 𝔽₉ = 𝔽₉ × 𝔽₉`; fraction field `L` | Homeomorphism, not universal; `A` weakly normal | none |
| §0.38 zero-ring boundary | `A=0` | One element solves every root equation; zero minimal primes; `Q(0)=0`; empty spectrum | All predicates and normalization give zero/empty | none |

For the unramified-order row, integral elements lie in `O_L`. If `3x,x³ ∈ A`, the residue of `x` has cube in `𝔽₃`, hence lies in `𝔽₃`; thus `x ∈ A`. For primes other than `3`, multiplication by that prime is invertible in `A`. The square–cube condition follows by reduction to the residue fields and normality of `O_L`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.38 | DiamondsAndVStacks D6.9 | yes, affine predicate at lines 9025–9032 on main | yes | Comparison in prose, not a new supplier prerequisite; exchange the square–cube variables. |

The changed *Needs:* clauses cite no other roadmap. Their internal inputs §§0.12, 0.20, 0.21, 0.23, 0.26 and 0.31 were read, as was §0.10 for N01. The consumer entry at lines 10818–10820 resolves to DiamondsAndVStacksPartII D10.11, D10.13 and D11.20; the added AGLR reference supplies precisely §0.38's cited source.

- Sources: all 5 added theorem/definition locators reopened: [Stacks 07QR](https://stacks.math.columbia.edu/tag/07QR) and AGLR v2 Definition 2.12, Lemma 2.13, Propositions 2.15 and 2.18; also [Stacks 0EUS](https://stacks.math.columbia.edu/tag/0EUS), Kollár Propositions 11/38 and remarks after Theorem 37, and AGLR Proposition 2.39. The seeded §0.37 is in the change; the other 14 sampled sections are untouched and unaffected.
- Libraries: opened `TauCeti/RingTheory/StrictHenselization/Algebra.lean:75`, `ResidueField.lean:94`, `RegularLocalRing/GRing.lean:54`; Mathlib `AlgebraicGeometry/Morphisms/UniversallyInjective.lean:77`, `Immersion.lean:47` and `:196`, `FiniteType.lean:115`, `AlgClosed/Basic.lean:69`, `Topology/JacobsonSpace.lean:105`; Tau Ceti `AlgebraicGeometry/Morphisms/UniversalHomeomorphism.lean:167`.
- Record: 11,524 base README lines preserved in order; 104 insertions, no deletions; no layer or Lean declaration changed; `core = true`; no changed path outside the named PR folders and fingerprint record.
- Automatic checks: every worker check passed, including targeted build, dependency, section and supplier-gap checks; no failure set aside.
- Dependency rerun: `depcheck: 158 roadmaps, 1118 edges, 0 problem(s)`.
- Section rerun: `sections: 0 finding(s) against 47be388ce256 (CYCLE, UNRESOLVED and HELD block)`.
- Lean: direct elaboration exits 0, 66 warnings all `declaration uses sorry`; both new signature probes elaborate with only `sorry` warnings and their `#check @...` types retain every required binder. No Lean declaration changes, so no old padding issue is reopened; the two new probe types were checked explicitly.
- Filed text: none found.

Downstream use: G-ring preservation for normal completed strict henselizations, 3 clauses: strict-henselization carrier → Tau Ceti `StrictHenselization.algebra` and §0.10; G-ring preservation → §0.36; regular completion and normality → §0.21. Used in DiamondsAndVStacksPartII D10.11; missing acceptance signature is R02.

Downstream use: absolute weak normalization for formal-scheme recovery, 4 clauses: ring/scheme predicates → §0.38 definitions; normalization and unique factorization → §0.38(i); finite normalization over excellent characteristic-zero generic rings → §0.38(iii) with §0.20; completion stability → §0.38(iv)–(v) and §0.21. Used in DiamondsAndVStacksPartII D10.13; ownership is R01, proof citation C01.

Downstream use: rigidity for the connected-tube normality test, 4 clauses: finite special-fibre map over algebraically closed residue field → DiamondsAndVStacksPartII D11.20; singleton closed fibres imply universal injectivity → §0.37; integral-surjective criterion → §0.23; reduced finite birational universal homeomorphism is an isomorphism → §0.38(ii), (iv). The consumer's torsion-free Noetherian hypotheses cover this use.

The pull-request description names all three additions, their ids and their consumer, and does not claim a Lean-file change here. Its shared-folder paragraph provides the rebase order; the authorized changed-path list contains no other change to review in this folder.

Headline audit: the unchanged overview names Nagata and linear-normalization theorems, Artin bootstrap and Keel–Mori, coherent duality and the Brauer class, Picard torsors, Schlessinger, existence and algebraization, alterations, GRR, Hodge index and the Weil bound. Their old statements are outside this change review. The added supplier results and their required signatures were checked separately above; no old acceptance statement was removed.

Overlap check: read PurityForFlatCohomology (main, #6810, #7897, #8224), EtaleCohomologyFoundations (main, #8113, #8224), VirtualFundamentalClassPartII (main), DiamondsAndVStacks D6.9, DiamondsAndVStacksPartII and CommRingFactorizationSystems #453 F1/F4. The closest-roadmap scopes were reopened (the five listed open scopes equal main); they produce no second owner of the additions. DiamondsAndVStacks owns affine seminormality; SchemeAndStackFoundations owns G-ring and scheme foundations; DiamondsAndVStacksPartII consumes them. The shared absolute weak normalization predicate/reflection with #453 is R01. The package search finds DiamondsAndVStacksPartII assigning these foundations here, not a second owner. No dropped cited id was reported; the description's shared-folder rule covers the conflicting open heads.

Source independence: changed passages only; 8 passages compared with 3 sources (Stacks, AGLR, Kollár), covering §0.36, the three ring conditions, localization, normalization, finiteness and regular ascent; no copied expressive passage or reused table found. AGLR has the largest share: 4 of the 5 theorem/definition locators added. No layer was added, removed or reordered, so the arrangement comparison is inapplicable to this change.

Research link: the added commutative algebra supplies formal-scheme recovery and local-model normality in Anschütz–Gleason–Lourenço–Richarz, §2.2 and Proposition 2.39. The connection is explicit in DiamondsAndVStacksPartII D10.11, D10.13 and D11.20 and in AGLR's introduction on existence and uniqueness of local models.

Scope: mainstream mathematics — algebraic geometry; AGLR, [Annals of Mathematics 204 (2026)](https://annals.math.princeton.edu/2026/204-3/p02), and Kollár, [Pure Appl. Math. Q. 12 (2016)](https://collaborate.princeton.edu/en/publications/variants-of-normality-for-noetherian-schemes/), venues verified from publisher/institutional metadata; EGA IV, Publ. IHÉS 28 (1966), verified from its title page; Stacks 07QR and 0EUS read.

The cited authors do not match `roed-math`. The additions start on pinned scheme, strict-henselization and G-ring carriers and serve the published local-model theory; no personal mathematical notion or unrelated application was introduced.

## Filed text

Filed text: none found.

## Not verifiable

- Fingerprint classifications: the worker could not produce its fingerprint report; the kinds in `goals/fingerprint-changes/section-remaining-layers.toml` were not assessed.
- The automatic signature inventory includes two non-declaration names (`on` and `Formal.DeJong.map`); direct elaboration succeeds, and no claim of a complete rerun of all unchanged signatures is made.
- Manaresi (1980), Proposition III.3 was not read directly; the restriction relevant to C01 was verified in Kollár's remarks after Theorem 37.

## Source issues

- **Error** in aglr at v2, Proposition 2.39, printed pp. 18–19: the source says connected closed tubes imply normality over a complete DVR with perfect residue field; it should be restricted to algebraically closed residue field, as D11.20 already does (the unramified order `ℤ_p+pO_L` is a counterexample); affects a stated result.

## For the human reviewers

- none
