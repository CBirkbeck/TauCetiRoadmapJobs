# FIX-PKG-DonaldsonThomasTheoryDictionary~3

Review settled: `REV-PKG-DonaldsonThomasTheoryDictionary~2` (one finding, one small correction, no
format note). Files changed: `packages/DonaldsonThomasTheoryDictionary/README.md` (11.3 and two
contract lines) and the module docstring of `packages/DonaldsonThomasTheoryDictionary/Suggested.lean`.
`metadata.toml`, `sources.toml`, `additions.json`, the addition units and `design/plan.json` are
unchanged. The review's tables cite this finding as "R01" in two rows; it is the review's F01.

## F01 (P2) — applied

11.3: "a class in the K-theory of (𝒳^top, (𝒳∖Z)^top)" → a based map from the homotopy cofibre C of
(𝒳∖Z)^top → 𝒳^top to (BU × ℤ, O); H^*(𝒳, 𝒳∖Z) = H̃^*(C); ch^Z_k (k ≥ 1) pulls back universal
ch_k. Needs: T3 dropped; T2, C3.2, AlgebraicTopology §4.5 added. New non-compact Check (M = 𝔸¹).

Evidence that the finding is right (`TauCetiRoadmap/<Name>/README.md` on main):
TopologicalKTheory T3 item 1 (line 1340) compares relative triples with `Kred(X/Y)` "for compact
Hausdorff closed pairs"; item 3 (line 1391) is compact support, "an isomorphism off a compact
subset"; T2.1 (line 1210) compares maps to BU × ℤ with K(X) "for compact Hausdorff X".
CharacteristicClasses C6.2 builds relative ch for compact closed pairs (lines 2861–2865) and, on a
locally compact X, for a representative exact off a compact K (line 2870). In 11.3 the pair
(𝒳^an, (𝒳∖Z)^an) has an open, not closed, subspace and need not be compact (ℂ × X^an for M = 𝔸¹),
and on a stack it is a map of homotopy types; neither section applies.

The repair is the reviewer's, made precise in two places. (i) The trivialisation gives a homotopy
on (𝒳∖Z)^top, not a strict map of pairs; an open inclusion is not a cofibration (its image is not
closed), so the homotopy cannot in general be absorbed into the map. The class is therefore a map
out of the homotopy cofibre, and H^*(𝒳, 𝒳∖Z; ℚ) is the relative cohomology of the mapping-cylinder
pair, which AlgebraicTopology §4.5 compares with the mapping cone (lines 934–946; the
mapping-cylinder pair is a closed cofibration pair). For 𝒳 a scheme this is the ordinary relative
singular cohomology of (𝒳^an, (𝒳∖Z)^an), by the five lemma on the two long exact sequences. (ii)
The universal ch_k is taken from the universal Chern classes through which 4.5 already defines
c_i of a perfect complex (BLM24 §4, the paragraph after Definition 4.1: a perfect complex gives
S^t → BU × ℤ and its Chern classes are those of that class; BLM24 line 2049–2054), with C6.2's
Newton formula. T3 is dropped rather than kept with a comparison sentence: the comparison on compact
closed pairs would be a further claim with no use in the roadmap, and 11.3's pairs have open
subspaces. C6.2 stays, cited for the formula only.

Pattern: the only other use of a K-theory class of a non-compact space is 4.5 "Chern classes", a
map 𝔛^top → BU × ℤ with c_i pulled back from universal classes (CharacteristicClasses C3.2, C5.2;
TopologicalKTheory T2); it claims no relative class and no compact-only comparison, and the review
found it correct. No other section cites T3 or relative K-theory. The "Stacks" bullet (pullback of
ch^Z along the map of pairs over B_N) and the "Enlarging Z" Check hold for the new definition (the
cofibre is functorial in the pair; table below).

Ownership: `roadmaps grep` on main and the open heads for "Chern character with supports", "relative
Chern character" and their variants finds only CharacteristicClasses C6.2 (compact pairs) and
unrelated hits (MotivesAndAlgebraicCycles `cycleClassFromChern`, a reference title in
PadicHodgeRegulators). The non-compact class on realisations of stacks is special to 11.3 and stays
stated here.

## C01 (small correction) — applied

Module docstring, last "Not statable" item: after "none is at the pins" it now says that Tau Ceti has
stacks in groupoids, fppf quotient stacks and algebraic spaces (each named), but no algebraic stacks
with their smooth atlases.

Checked at the pin: `StackInGroupoids` (`AlgebraicGeometry/Stack/StackInGroupoids.lean`,
line 66), `actionQuotient` (`AlgebraicGeometry/Stack/ActionQuotient.lean`, line 27, namespace
`CategoryTheory.Over`), `IsAlgebraicSpace` (`AlgebraicGeometry/AlgebraicSpace/Basic.lean`, line 203,
inside `namespace Spaces`; the review's bare `IsAlgebraicSpace` is this declaration, confirmed by a
scratch `#check @TauCeti.AlgebraicGeometry.Spaces.IsAlgebraicSpace`). The `Stack/` folder has
`IsRepresentableBySpaces` (Stacks 02ZW) but no algebraicity predicate with a smooth atlas. Still no
headline becomes statable.

## Adversarial pass (changed and added statements)

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| ch^Z_k(I) via the cofibre map to (BU × ℤ, O) | Z = 𝒳; Z = ∅ (so I ≅ O); k = 0 | 𝒳∖Z = ∅: C = 𝒳^top₊, H̃^*(C) = H^*(𝒳), ch^Z_k = ch_k(I); Z = ∅: C ≃ pt, H^*(𝒳, 𝒳) = 0, ch^∅ = 0, matching ch_(≥1)(O) = 0; k = 0: H⁰(BU × ℤ, O; ℚ) ⊊ H⁰(BU × ℤ; ℚ) = ∏_ℤ ℚ, so the bullet's k ≥ 1 is needed | true | none beyond the repair |
| H^(2k)(BU × ℤ; ℚ) = H^(2k)(BU × ℤ, O; ℚ) | k = 1, 2 | exact sequence H^(2k−1)(pt) → H^(2k)(B, pt) → H^(2k)(B) → H^(2k)(pt): both ends 0 for 2k ≥ 2 | true | none |
| universal ch_k = Newton polynomial / k! | k = 1, 2 | ch₁ = c₁; ch₂ = (c₁² − 2c₂)/2, as in C6.2's TCP² Check (c₁ = 3h, c₂ = 3h² give 3h²/2) | agrees with C6.2 | none |
| the trivialisation fixes the lift (not just ch_k(I)) | lower-dimensional model: 𝒳 = ℂ, Z = {0}, I = O, trivialisation off 0 by zⁿ | constant map to BU × ℤ, loop zⁿ in U(1) on ℂ∖0 ≃ S¹; C ≃ S² → BU(1) of degree n, ch^Z₁ = n·u for u generating H²(ℂ, ℂ∖0), while ch₁(O) = 0; n = 1 is T3's Check value β | the class depends on the trivialisation, as it must | none (a model, not an instance of 11.3: no README Check) |
| new Check, M = 𝔸¹, 𝒳 = 𝔸¹ × X, Z = 𝒳 | c = [𝔸¹]; k = 0, γ = D ∈ H² | H^BM_n(ℂ) ≅ H^(2−n)(ℂ): ℚ for n = 2 only, H₂(ℂ) = 0; π_M^*[𝔸¹] = [𝔸¹ × X]; pr_X^*α ∩ [𝔸¹ × X] = [𝔸¹] × (α ∩ [X]); pushforward keeps ∫_X α₆; τ₀(D)[𝔸¹] = −(∫_X ch₂(F)·D)[𝔸¹], for F = I_C: −(−D·β) = D·β | agrees with the second and fourth Checks | Check added |
| "Enlarging Z" Check | Z ⊆ Z′ | 𝒳∖Z′ ⊆ 𝒳∖Z gives C_(Z′) → C_Z; the class for Z′ is the composite, so ch^(Z′) is the image of ch^Z under H^*(𝒳, 𝒳∖Z) → H^*(𝒳, 𝒳∖Z′) | direction as stated | none |
| "Stacks" bullet | B_N → M, 𝒳_N = 𝒳 ×_M B_N | (𝒳_N ∖ Z_N) = (𝒳∖Z) ×_M B_N, so the square of realisations commutes and induces C_N → C; the pulled-back class is the class of the pulled-back pair by functoriality of the realisation | true | none |
| 4.5 B𝔾_m Check (unchanged, recomputed) | B_N = ℙ^(M−1), 𝒳_N = ℙ^(M−1) × X | same formula (−1)^(k+1)∫_X ch_(k+2)(F)·γ on each B_N | true | none |

## Supplier citations changed or added

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 11.3 | TopologicalKTheory T2 | yes | yes | BU × ℤ, the stable Grassmannian carrier (T1.6, used through T2.1) |
| 11.3 | CharacteristicClasses C3.2 | yes | yes | Chern classes, with uniqueness on the universal carriers; stabilisation compared in C3.4 |
| 11.3 | CharacteristicClasses C6.2 | yes | yes | `ch_j` as the rational Newton polynomial in the c_i normalised by j! |
| 11.3 | AlgebraicTopology §4.5 | yes | yes | mapping cylinders with HEP; pair-quotient comparison for cofibration pairs and the comparison with the mapping-cone homotopy cofiber |
| 11.3 | AlgebraicTopology Layer 6 | yes | yes | relative cohomology and cap products (unchanged) |
| 11.3 | MixedHodgeModulesAndIrregularHodgeTheory §1.2, §1.7 | yes; §1.7 added by this package | yes | unchanged |
| 11.3 (dropped) | TopologicalKTheory T3 | yes | no | compact Hausdorff closed pairs and compact supports only |

## Suggested.lean

Only the module docstring changed (C01). Elaborated `#check @…` of both declarations in one scratch
file: `sSections : (K) → {A} → [Field K] → [CommRing A] → [Algebra K A] → (I : Ideal A) →
Submodule K (A ⧸ I ^ 2)`; `sSections_map_eq_span_idempotents` keeps `[IsAlgClosed K] [CharZero K]
[Algebra.FiniteType K A]`. Both agree with README 2.1; no binder lost, no change.

## Checks run

- `lake env lean packages/DonaldsonThomasTheoryDictionary/Suggested.lean` (from the content
  checkout): one warning, `declaration uses 'sorry'` at line 70 (the theorem); no error.
- Dependency check (`gate --depcheck … --movable`): `depcheck: 38 roadmaps, 147 edges, 0 problem(s)`.
  No UPWARD or CYCLE line.
- Scratch package gate (README, Suggested.lean, metadata.toml in a scratch repository):
  `set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0
  imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0
  empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 gaps=0
  metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 OK`.
- `roadmaps resolve` on the README: one lead, "SchemeAndStackFoundations §5.14: SchemeAndStackFoundations
  has no 5.14". That is this package's own addition (`additions.json`, slug `segre-class-of-cone`,
  id 5.14; the supplier on main ends Layer 5 at 5.13). No Lean name unresolved.

## Notes for the maintainer

- No name other roadmaps cite changed. No supplier addition was added or changed. Nothing needs a
  text that is not cached: `needs-references.toml` was not written.
- Ownership against open pull requests was checked through `roadmaps grep` over main and the open
  heads.
