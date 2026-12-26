# Review of SchemeAndStackFoundations (pull request #9165 at 3bb30fc)
**Verdict:** needs changes

**Summary.** A review of the change against `main`: 49 changed lines since `8afd7be`. I checked §0.32's three statements, proof routes, four Checks, source locators, library interfaces and consumer; the mathematical assertions hold, but the statable supplier theorems are missing from `Suggested.lean`. Changes are needed for that one P2 finding; there are three small corrections and no format notes. No additional question requires a human decision.

## R01 (P2) — The new supplier theorems have no Lean acceptance signatures although their carriers exist at the pins

The acceptance test does not check the new tensor-image assertion or geometric-connectedness criterion that the supplier addition promises. In `TauCetiRoadmap/SchemeAndStackFoundations/README.md`, §0.32, lines 2665–2671, the three targets are named, but none occurs in `TauCetiRoadmap/SchemeAndStackFoundations/Suggested.lean`, and the module docstring gives no missing carrier for them. This supplier does carry Layer 0 signatures: for example, linear normalization at line 120, complete-local Nagata at line 445 and quasi-excellence at line 468. Its addition therefore needs signatures too.

All three statements elaborate using native `IsSeparable`, `Subalgebra`, `TensorProduct`, `IsIdempotentElem` and `GeometricallyConnected`, without a new data construction. For example, the central assertion can be stated as follows; the hypothesis determines exactly the subalgebra of separable elements, rather than assuming the conclusion:

```lean
theorem idempotent_mem_separable_tensor
    (K S T : Type*) [Field K] [CommRing S] [CommRing T]
    [Algebra K S] [Algebra K T]
    (E : Subalgebra K S)
    (hE : ∀ s : S, s ∈ E ↔ IsSeparable K s)
    (e : S ⊗[K] T) (he : IsIdempotentElem e) :
    ∃ x : E ⊗[K] T,
      Algebra.TensorProduct.map E.val (AlgHom.id K T) x = e := by
  sorry
```

Append the new targets as whole declarations in the existing namespace, with the imports they need. Existence of the subalgebra can be an existential theorem; the final theorem can use the explicit hypothesis `∀ s, IsSeparable K s → ∃ k, algebraMap K S k = s`, together with `[Nontrivial S]`. The three prototypes elaborate, and `#check @...` retains every hypothesis. The scheme statement uses `K` and `S` in the same universe, as the README's conventions already prescribe.

## C01 — Five other open pull requests assign different additions the same id 0.32

The shared id will become ambiguous unless the later addition and its citations move together. In `TauCetiRoadmap/SchemeAndStackFoundations/README.md`, line 2661 at each head, #7685 adds direct-image duality, #7690 flat monomorphisms, #7710 monomial bases and #8268 Frobenius through a thickening; #4629 adds strict-henselization G-rings at the same place. None is this addition.

The second to merge renumbers its addition and its citations. This pull request's description already acknowledges that requirement, so no description change is needed now; retain the corresponding updates to ResolutionInPositiveCharacteristicPartVI when rebasing.

## C02 — The consumer refers to clause (b), but §0.32 has no clause letters

A reader following “SchemeAndStackFoundations §0.32(b)” in `TauCetiRoadmap/ResolutionInPositiveCharacteristicPartVI/README.md`, §2.2, line 296, finds no such label. The supplier contract there, lines 2008–2012, assigns (a), (b), (c) to the statements in their actual order; the supplier's §0.32, lines 2665–2667, gives only their names. Adding those three letters before the new statements, or citing *idempotent_mem_separable_tensor* by name in the consumer, would remove the ambiguity.

## C03 — The finite-type reduction omits the justification for finiteness of the separable subalgebra

The route in `TauCetiRoadmap/SchemeAndStackFoundations/README.md`, §0.32, lines 2687–2689, uses “a finite product of finite separable field extensions” without explaining why the separable elements of a finitely generated algebra form a finite-dimensional algebra. The assertion is true, but it is the substantive bridge from arbitrary algebras to the preceding connectedness criterion.

A short justification would suffice: a finite étale subalgebra embeds into the product of the fraction fields of the finitely many minimal-prime quotients; its images lie in their finite relative algebraic closures. Their total degree bounds all these subalgebras, so their directed union is finite-dimensional. The needed field finiteness is `TauCeti.finiteDimensional_algebraicClosure`, in `TauCeti/FieldTheory/AlgebraicClosure.lean`, line 124, for essentially finite-type field extensions. Name it in the route and its *Needs:* line.

## Previous review

The previous report raised no blocking finding. Its three small corrections were checked against this head:

- C01 persists: the heading “0.32 Idempotents of tensor products over a field and geometric connectedness” still collides with five different additions. The description already records renumbering; this remains a merge-time correction. Unlike the previous review, this review could read #4629.
- C02 is not repaired: the consumer still says “SchemeAndStackFoundations §0.32(b)”, and the supplier still has no letters.
- C03 is not repaired: the route still states “separable elements form a finite product of finite separable field extensions” without the finiteness justification or declaration.

The earlier assertion that “Layer 0's sections carry no signatures in `Suggested.lean`” is contradicted by that file's lines 120, 445 and 468. R01 addresses the added section only; it asks for no revision of untouched targets.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §0.32 definition of separability | `S = K[ε]/(ε²)`, `b ≠ 0` | `minpoly(a+bε)=(X−a)²`, not separable; scalars have `X−a`; hence `S_s=K` | correct; nilpotents excluded | none |
| *separable_elements_subalgebra* | `S=ℚ(√2,√3)` | `(√2+√3)⁴−10(√2+√3)²+1=0`; four distinct roots; product `√6` has separable polynomial `X²−6` | addition and multiplication consistent | R01: signature |
| same, zero algebra | `S=0` | `minpoly(0)=1`, separable; `S_s=S={0}`; unique subalgebra | zero ring covered | R01: signature |
| subalgebra route | `K=ℚ`, `x=y=√2` | `K[x]⊗K[y]≅ℚ(√2)²`; multiplication quotient is `ℚ(√2)`; both finite étale | quotient route valid | none |
| *idempotent_mem_separable_tensor* | `S=ℚ(i)×ℚ[ε]/(ε²)`, `T=ℚ(i)` | `S⊗T≅T²×T[ε]/(ε²)`: 8 idempotents; `S_s⊗T≅T³`: the same 8 | full image assertion consistent | R01: signature |
| same, split characteristic two | `K=𝔽₂`, `S=T=𝔽₄` | `S⊗T≅𝔽₄²`; idempotents `(0,0),(1,0),(0,1),(1,1)`; `S_s=S` | no characteristic restriction | R01: signature |
| same, arbitrary product | `S=∏_ℕ K`, finite extension `T/K` | `S⊗T≅∏_ℕ T`; idempotents are binary sequences, annihilated by separable `X²−X` in `S_s` | finite-type assumption unnecessary | none |
| same, degenerate tensor | `S=0` or `T=0` | tensor algebra `0`; only idempotent `0`; image contains `0` | both zero cases covered | none |
| *geometrically_connected_of_separably_closed* | `S=K[t]`, `T=K×K` | `S_s=K`; `S⊗T=K[t]²`; four idempotents equal `1⊗(a,b)`, `a,b∈{0,1}` | scalar description consistent | R01: signature |
| geometric connectedness versus irreducibility | `S=ℝ[x,y]/(x²+y²)`, `Ω=ℂ` | `S_s=ℝ`; two complex lines meet at origin; idempotents `{0,1}`, one connected component | stronger irreducibility not claimed | none |
| finite Galois route | `S=ℝ[t]`, `L=ℂ` | `S⊗L=ℂ[t]`; idempotents `0,1`; their unital generated algebra `ℂ`, invariants `ℝ` | descent conclusion matches | none |
| finite inseparable route | `K=𝔽_p(t)`, `κ=K(a)`, `a^p=t` | `κ′=K`; `(Σs_i⊗c_i)^p=Σs_i^p⊗c_i^p∈S⊗K`; `e^p=e` | `p=2,3` included | none |
| arbitrary-extension specialization route | test `S=K×K`, `R=K[u]`, `e=(1,0)` | both open images equal `Spec R`; at `m=(u)`, `ē=(1,0)≠0,1` | specialization retains both pieces | none |
| descent of clopens | `S=K[t]`, `T=K×K` | two fibres, each `Spec K[t]`; four clopens upstairs and downstairs; pullback bijective | map direction correct | none |
| finite-type reduction | `S′=ℚ(i)[t]×ℚ[ε]/(ε²)` | `S′_s=ℚ(i)×ℚ`, dimension 3; factors have separable constants `ℚ(i)` and `ℚ` | finite decomposition consistent | C03: explain bound |
| Check 1, necessary closedness | `S=T=ℚ(i)`, `e=(1−i⊗i)/2` | `(i⊗i)²=1`; `e²=e`; splitting sends `e` to `(1,0)`, whereas `1⊗t` gives `(t,t̄)` | not scalar; hypothesis needed | none |
| Check 2, nilpotents | `S=K[ε]/(ε²)`, field `Ω/K` | `(a+bε)²=a+bε` forces `a∈{0,1}`, `b=0`; same over `Ω`; `S_s=K` | geometrically connected | none |
| Check 2, inseparability | `K=𝔽_p(t)`, `S=K(a)`, `a^p=t` | `S⊗S=S[X]/((X−a)^p)`; local with idempotents `{0,1}`; separable constants `K` | geometrically connected | none |
| Check 3, nonemptiness | `S=0`, `T=K` | tensor has one idempotent; `Spec 0=∅`; `ConnectedSpace` requires a point | nonzero hypothesis essential | none |
| Check 4, finite separable test | `S=ℝ` versus `S=ℂ`, `K=ℝ` | `ℝ⊗ℂ=ℂ`: 2 idempotents; `ℂ⊗ℂ=ℂ²`: 4; finite separable test distinguishes them | Stacks 037S matches | none |
| Check 4, bijection and pinned comparison | `K` algebraically closed, `S=K[t]`, `T=K²` | `T→S⊗T` maps four binary pairs bijectively; Tau Ceti writes them `t⊗1` after swapping factors | Stacks 037W and pin match | none |
| consumer §2.2 and C02 | `K=𝔽₂`, `S=T=𝔽₄` | primitive tensor idempotents have tensor rank 2; left slice space is `𝔽₄=S_s`, dimension 2 | supplier covers slice argument | C02: clause label |

- Sources: 3 cited locators read in [Stacks Algebra §10.48](https://stacks.math.columbia.edu/tag/05DV), Definition 10.48.3 (037T), Lemmas 10.48.2 (037S) and 10.48.6 (037W), printed pp. 115–116; supporting Varieties Lemma 33.7.17 (04PZ), printed p. 13, and Topology Definition 5.7.1 read as well.
- Pinned interfaces opened: Mathlib `FieldTheory/Separable.lean:548,569`, `RingTheory/Spectrum/Prime/Chevalley.lean:76`, `AlgebraicGeometry/Geometrically/Connected.lean:39`, `Topology/Connected/Basic.lean:702`; Tau Ceti `RingTheory/Idempotents/Connected/ScalarExtension.lean:100`, `FieldTheory/AlgebraicClosure.lean:124`, `RepresentationTheory/GaloisDescent/Span.lean:43`.
- Seeded sample: §0.32 checked in full; the other fourteen sampled sections are unchanged and unaffected, so were not reopened as review targets. No Lean declaration was added or changed; the existing headline list and missing-carrier docstring are unchanged.
- Record and scope of edits: deleting exactly the new 49-line section recovers the merge-base README byte for byte; all six old layers and their items remain; no added list lines, changed fingerprints or unauthorized outside-folder files; `metadata.toml` retains `core = true`.
- Automatic checks: the worker reports every check passed, including the targeted build and supplier-gap check. Independent dependency output: `depcheck: 164 roadmaps, 911 edges, 0 problem(s)`. Independent section output: `sections: 0 finding(s) against 8afd7be9a1db (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration: the original `Suggested.lean` succeeds with 66 `sorry` warnings and no errors. All 3 new signature prototypes succeed with only 3 `sorry` warnings; `#check @...` retains their hypotheses. No new sorried declaration exists in the PR for a padding probe; unrelated existing declarations were not re-reviewed.
- Cross-roadmap use: no external roadmap occurs in §0.32's *Needs:*; ResolutionInPositiveCharacteristicPartVI §2.2 and its supplier contract agree with the supplied generality. Its reference entry already gives all 3 Stacks locators used in the addition. The description correctly identifies this folder as an addition to an existing supplier and records the id collisions.
- Filed text: none found.

The supplier citations of the changed section are library citations, not new roadmap edges:

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.32 | Mathlib `PrimeSpectrum.isOpenMap_comap_algebraMap_tensorProduct_of_field` | yes, `RingTheory/Spectrum/Prime/Chevalley.lean:76` | yes, arbitrary commutative algebras over a field | exchange tensor factors for projection to `T` |
| 0.32 | Mathlib `IsJacobsonRing` | yes, `RingTheory/Jacobson/Ring.lean:64` | yes, the native Jacobson-ring condition | finite-type algebras over fields are the use |
| 0.32 | Mathlib `Algebra.Etale`, `IsGalois` | yes, `RingTheory/Etale/Basic.lean:205`, `FieldTheory/Galois/Basic.lean:54` | yes, native étale and Galois notions | route restricts the Galois extension to finite degree |
| 0.32 | Mathlib `TensorProduct`, `IsIdempotentElem` | yes, used in elaborated prototypes | yes | no replacement carrier |
| 0.32 | Mathlib `AlgebraicGeometry.GeometricallyConnected` | yes, `AlgebraicGeometry/Geometrically/Connected.lean:39` | yes, every field-valued base change is connected | nonemptiness included |
| 0.32 Check 4 | Tau Ceti `IsIdempotentElem.exists_isIdempotentElem_eq_tmul_one` | yes, `RingTheory/Idempotents/Connected/ScalarExtension.lean:100` | yes, algebraically closed base and preconnected spectrum | weaker assumptions in the zero-algebra case; factors reversed |

Downstream use: ResolutionInPositiveCharacteristicPartVI §2.2, 4 clauses: arbitrary characteristic-p field and commutative algebras → §0.32's unrestricted hypotheses; separable left coefficients → *idempotent_mem_separable_tensor*; closure under linear combinations → *separable_elements_subalgebra*; shortest decomposition → the consumer's finite-dimensional slice-space argument. The new supplier assertions are statable on native carriers; R01 supplies the missing acceptance signatures.

Overlap check: read PurityForFlatCohomology (main and #6810/#7897/#8224), EtaleCohomologyFoundations (main and #3027/#8224), VirtualFundamentalClassPartII (main), and GroupSchemesOverABase §4.7. None of the first three owns the new separable-element/tensor-idempotent statements. GroupSchemesOverABase owns the finite-type component scheme; §0.32 owns the arbitrary-algebra extension. Object searches in main, open heads and board packages found no second owner of that generality. The five competing §0.32 additions have different subjects; C01 covers their shared id.

Source independence: changed passages only; 6 passages compared with 1 source, the Stacks Project (definition, connectedness criterion, Galois/finite-extension route, specialization route, finite-type reduction and comparison Check). No copied exposition or reused table was found; common wording is standard mathematical terminology. Largest share in the changed text: stacks-project, 3 of 3 explicit numbered locators. Arrangement comparison is inapplicable: no layer is added, removed or reordered.

Research link: the README supplies algebraic geometry for arithmetic roadmaps, including de Jong's alterations (1996). The added separable-constant criterion is used in the proof of [Stacks Varieties Lemma 33.7.17](https://stacks.math.columbia.edu/tag/04PZ), and supplies ResolutionInPositiveCharacteristicPartVI §2.2. This line rests on the README, the consumer and the source proof.

Scope: mainstream mathematics — headlines include de Jong's alterations, Publ. Math. IHÉS 83 (1996) (venue from the README's Numdam link); the added §0.32 is commutative algebra, its parts stated in Stacks Algebra Lemmas 10.48.2, 10.48.6 and the proof of Varieties Lemma 33.7.17, read at stacks.math.columbia.edu; nothing rests on the author's own work.

## Filed text

Filed text: none found.

## Not verifiable

- none within the changed passages; the unchanged remainder was not subjected to a fresh full mathematical review.

## Source issues

- none

## For the human reviewers

- none
