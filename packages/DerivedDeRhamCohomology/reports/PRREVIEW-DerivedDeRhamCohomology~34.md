# Review of DerivedDeRhamCohomology (pull request #9170 at 0d7bd27)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 96 changed lines since `9fa96fc`. Accepted: the Jacobian criterion, prescribed p-basis lifts and separating-transcendence-basis criterion withstand the checks below, and their three Lean signatures elaborate. There are two small corrections, one concerning the description and one concerning untouched text, and no format notes or blocking findings. One source misprint is recorded; no additional decision is requested of the human reviewers.

## C01 — The description still calls a merged supplier an open pull request

The dependency paragraph says “ResolutionInPositiveCharacteristicPartV, an open pull request that merges first”. That roadmap is already on `main`, as is its addition at `TauCetiRoadmap/DerivedDeRhamCohomology/README.md`, §0.27, line 409. The description's preceding paragraph also calls #7897 merged. Replace the quoted phrase with “ResolutionInPositiveCharacteristicPartV, on main”; otherwise the prose implies an outstanding dependency that has already been supplied.

## C02 — Untouched text: README §0.23 and Suggested.lean lines 63 and 73 still present implemented results as targets

This wording sends implementers back to results the library already proves. A separate pull request should record that implementation. `TauCeti.IsPBasis.kaehlerBasis`, `TauCeti.isPBasis_iff_linearIndependent_and_span_D`, `TauCeti.finiteDimensional_kaehlerDifferential_iff` and `TauCeti.finrank_fieldRange_frobenius_eq_pow_finrank_kaehlerDifferential` in `TauCeti/RingTheory/Kaehler/PBasis.lean`, lines 122, 241, 264 and 281, prove the results restated by `pBasis_kaehler_basis` and `kaehler_finiteDimensional_iff`. `TauCeti.isPBasis_iff_fintype` in `TauCeti/FieldTheory/Frobenius/PBasis.lean`, line 197, identifies the finite-family definition used here. Keep §0.23's mathematical statements, name their implementations on an *In Tau Ceti:* line, and replace the two admitted restatements with use of the library. This revision does not alter those statements.

## Previous findings

The preceding review had no blocking findings. Its three corrections were checked individually:

- C01: repaired. The description no longer attributes a DerivedDeRhamCohomology addition to #9165. It now says “the section of ResolutionInPositiveCharacteristicPartV (#7897, merged) is §0.27”. The remaining stale dependency phrase is C01 above.
- C02: repaired for this addition. The description says “its DerivedDeRhamCohomology section is §0.28, and the one added here is §0.29”; those are the headings at #9181 and this head. #9143 still has its different §0.27 and must rebase, as the description expressly states. No published id of this roadmap is displaced.
- C03: not repaired, in untouched text. README §0.23 still says “The second states the finite p-basis theorem and the third the finiteness criterion with the rank formula in `Suggested.lean`”; the two declarations still have `sorry`. Recorded as C02, for a separate pull request.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 0.29, dual derivations and expansion | `K=𝔽₃(s,t)`, `D=s∂s+2t∂t` | `D(s)=s`, `D(t)=2t`; both formulas give `D(st)=0`; `D(s³)=0` | duality and Frobenius annihilation agree | none |
| 0.29(a), positive and negative tests | `K=k(t)`, `k` perfect, `p=2,3` | `d(t+tᵖ)=dt`, determinant `1`, p-basis; `d(tᵖ)=0`, determinant `0`, dependent p-monomials | both directions agree | none |
| 0.29(a), empty matrix | `K=𝔽ₚ`, `N=0` | empty p-monomial family has one monomial `1`; `det(0×0)=1≠0` | both predicates true | none |
| 0.29(a), chain rule | `K=𝔽₃(s,t)`, `y=(s+t,t)`, `z=(y₁,2y₂)` | `Jx(y)=1`, `Jy(z)=2`, `Jx(z)=2=1·2` | matrix direction correct | none |
| 0.29(a), permutation sign | `y=(t,s)` from `x=(s,t)` | determinant `−1`; equals `1` in characteristic 2 and `2` in characteristic 3 | nonzero in both characteristics | none |
| 0.29(b), characteristic of the target | `k⊆K`, arbitrary `k`-algebra `B` | injectivity gives `(p:k)=0`; applying `k→B` gives `(p:B)=0`, including `B=0` | no `CharP B p` needed | none |
| 0.29(b), square-zero construction | `K=𝔽ₚ(t)`, `B=K[ε]/ε²`, `b=t+ε`, `p=2,3` | `ψ(f)=f+f′ε`; `ψ(fg)=fg+(fg′+f′g)ε=ψ(f)ψ(g)` | proposed map is multiplicative | none |
| 0.29(b), inverse and power | same square-zero extension | `ψ(t⁻¹)=t⁻¹−t⁻²ε`; `(t+ε)ψ(t⁻¹)=1`; `ψ(tᵖ)=tᵖ=(t+ε)ᵖ` | ring-map and Frobenius conditions agree | none |
| 0.29(b), independence of lifts | two lifts differ by `u∈I`, `I²=0` | `(a+u)ᵖ=aᵖ+uᵖ=aᵖ`; all choices give identical coefficient p-th powers | formula well defined | none |
| 0.29(b), induction and uniqueness | `B/I^(m+1)→B/I^m`, `m≥1` | `I^(2m)⊆I^(m+1)`, so the kernel has square zero; two lifts agree modulo every `I^m`, hence differ by `0` | limit route supplies unique lift | none |
| 0.29(b), zero ideal | `I=0` | `B/I=B`; prescribed values force `bᵢ=φ(xᵢ)` and `ψ=φ` | one lift | none |
| 0.29(b), zero ring and unit ideal | `B=0`; or `I=B` with adic separatedness | `⋂I^m=B=0`; quotient and target each have one element, hence one algebra map | permitted degenerate cases hold | none |
| 0.29(b), perfect base necessary | omit perfectness, `k=K=𝔽ₚ(t)`, `b=t+ε` | every `k`-algebra map fixes `t`; prescribed image `t+ε≠t` cannot occur | hypothesis excludes this obstruction | none |
| 0.29(b), Taylor specialization | `B=K⟦T⟧`, `I=(T)`, `K=k(t)` | `τ(t)=t+T`; `τ(tᵖ)=tᵖ+Tᵖ=(τ(t))ᵖ`; constant term is identity | README Check holds; specialization elaborates | none |
| 0.29(c), separating versus inseparable | `K=k(t)`, `k` perfect | `x=t+tᵖ`: derivative `1`, separable polynomial `Uᵖ+U−x`; `x=tᵖ`: derivative `0`, inseparable degree `p` | equivalence distinguishes the two bases | none |
| 0.29(c), minimal relation argument | a nonzero least-degree relation `P(x)=0` | basis `dxᵢ` forces every `∂ᵢP(x)=0`; minimality forces `∂ᵢP=0`; `P=Qᵖ`, `deg Q=deg P/p<deg P` | perfectness supplies the coefficient roots | none |
| 0.29(c), cardinality | `K=k(s,t)` over perfect `k` | p-monomials number `p²`; `dim Ω=2`; p-basis cardinality `2=trdeg(K/k)` | rank formula agrees | none |
| 0.29(c), empty basis | `K/k` finite, `k` perfect | `K` perfect, `Ω=0`, empty p-basis; separable algebraic extension, `trdeg=0` | both conditions true | none |
| 0.29(c), imperfect-base Check | `k=𝔽ₚ(s)`, `K=𝔽ₚ(s^(1/p))` | absolute p-basis has one member; algebraic extension gives `trdeg(K/k)=0` | excluded counterexample correct | none |
| 0.29(c), finite-generation boundary | perfect closure of `𝔽ₚ(t)` over `𝔽ₚ` | p-rank `0`, transcendence degree `1`; extension is not finitely generated | finite-generation hypothesis retained | none |
| consumer entry, ResolutionInPositiveCharacteristicPartIII | §§2.4, 3.2, 4.1 | Jacobian product `2=1·2`; shift `t↦t+T`; finitely generated perfect-base case has `N=trdeg` | all three supplied clauses match uses | none |
| consumer entry, DefectOfValuedFields | §8.5 with `K=k(s,t)`, s-adic valuation | `n=2`, residue `k(t)` has p-rank `1`; `p²=p·p`; subfield `k(t)` also has transcendence degree `1` | the three counting uses have their hypotheses | none |
| untouched 0.23, C02 | `K=𝔽₂(t)`; perfect field | `dim Ω=1`, Frobenius degree `2=2¹`; perfect case `dim Ω=0`, degree `1=2⁰` | roadmap and pinned results coincide | separate correction |
| Stacks source misprint | `L=𝔽ₚ(tᵖ)`, `x=t` | `zᵖ−t` is not in `L[z]`; `L[z]/(zᵖ−tᵖ)` has degree `p` and maps `z↦t` | corrected polynomial gives the claimed extension | source issue below |

The changed section has no external roadmap prerequisite: its *Needs:* line cites §0.23 and the pinned libraries. The consumer entries were resolved separately.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.29 | §0.23 | yes | yes: p-monomials, differential-basis equivalence and finite p-rank | internal prerequisite; unchanged on main |
| downstream entry, lines 5469–5471 | ResolutionInPositiveCharacteristicPartIII §§2.1, 2.4, 3.2, 4.1 | yes, at this head | yes: coefficients, Jacobians, shifts and separating bases | consumers, not supplier edges |
| downstream entry, lines 5473–5475 | DefectOfValuedFields §8.5 | yes, at this head | yes: counts for `K/k`, the finitely generated residue-field case, and `k(ȳ)/k` | no finite-generation assumption is imposed on an arbitrary residue field |

- Change and record: 58 README lines and 38 Lean lines added; 8 existing layers and all their items retained; no outside change beyond the four named folders and the named fingerprint record; no changed fingerprint in this folder; `core = true` present.
- Sample: none of the 15 seeded targets, or a passage depending on a changed statement among them, is changed or affected. Sources checked for the addition's inputs: Stacks Tags 07P1 and 07P2, pp.118–119, and Tag 030W, pp.103–104; Bhatt12 §1.2 read for the research connection.
- Pinned inputs opened: `TauCeti/FieldTheory/Frobenius/PBasis.lean:197`, `TauCeti/RingTheory/Kaehler/PBasis.lean:122,135,241,264,281`, `Mathlib/FieldTheory/SeparablyGenerated.lean:312`, `Mathlib/RingTheory/Etale/Field.lean:157`, `Mathlib/RingTheory/AdicCompletion/Basic.lean:47,57` and `Mathlib/RingTheory/AdicCompletion/Completeness.lean:222`.
- Ownership: main, supplied open heads and board packages searched by p-basis, Jacobian, lift and separating-basis objects; 5 consumer sections resolved. The one-variable theorem in `TauCeti/FieldTheory/FunctionField/Frobenius.lean:93` is strictly narrower than §0.29(c).
- Automatic checks: every supplied check passed, including the targeted build, dependency check, section check and supplier-gap check. Independent outputs: `depcheck: 160 roadmaps, 1121 edges, 0 problem(s)`; `sections: 0 finding(s) against 9fa96fc40f19 (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration: `lake env lean` succeeds with 14 `sorry` warnings only. All 21 elaborated signatures were printed with `#check @`; the 3 added types retain their hypotheses and agree with §0.29. The power-series application below also elaborates without additional instances.
- Padding: each of the 3 added targets resisted `rfl`, `simp_all` after unfolding the finite p-basis predicate, and `infer_instance`; the opened near-matches do not prove these general statements in one application.
- Filed text: none found.

The added acceptance targets are §0.29(a)'s determinant criterion, §0.29(b)'s unique prescribed lift, and §0.29(c)'s separating-basis equivalence and cardinality. All three are stated on native carriers. The unaltered headline families in the overview are the Hodge and conjugate graded comparisons, rational/smooth comparisons, period-ring identifications and Fontaine's logarithmic period formula; this change neither replaces them nor changes the module docstring's account of their missing derived constructions.

Downstream use: Jacobian criterion and chain rule, 4 clauses: finite p-basis → §0.23; dual derivations → `TauCeti.IsPBasis.derivationEquiv`; determinant criterion → §0.29(a) and its Lean target; multiplicativity → §0.29(a)'s change-of-basis route. These are the inputs of ResolutionInPositiveCharacteristicPartIII §2.4.

Downstream use: prescribed power-series shift, 4 clauses: perfect subfield and finite p-basis → §0.29(b); `(T)`-adic completeness → Mathlib's power-series instance; prescribed images and reduction → §0.29(b)'s explicit `φ`, `b`, `hb`; unique lift → `existsUnique_lift_of_isPBasis`. These give the initial lift in ResolutionInPositiveCharacteristicPartIII §3.2. The following specialization elaborates:

```lean
open TauCetiRoadmap.DerivedDeRhamCohomology.DerivedDeRham
example (p : ℕ) [Fact p.Prime] (k K : Type*) [Field k] [PerfectField k]
    [Field K] [CharP K p] [Algebra k K] {N : ℕ} {x : Fin N → K} (hx : IsPBasis p K x)
    (φ : K →ₐ[k] PowerSeries K ⧸ Ideal.span {PowerSeries.X})
    (b : Fin N → PowerSeries K)
    (hb : ∀ i, Ideal.Quotient.mk (Ideal.span {PowerSeries.X}) (b i) = φ (x i)) :
    ∃! ψ : K →ₐ[k] PowerSeries K,
      (∀ f, Ideal.Quotient.mk (Ideal.span {PowerSeries.X}) (ψ f) = φ f) ∧
      ∀ i, ψ (x i) = b i :=
  existsUnique_lift_of_isPBasis p k K (PowerSeries K) _ hx φ b hb
```

Downstream use: separating bases and their cardinality, 4 clauses: perfect base and finite generation → §0.29(c)'s explicit assumptions; p-basis → §0.23; separating transcendence basis → §0.29(c)'s conjunction of `IsTranscendenceBasis` and `Algebra.IsSeparable`; count → its cardinal equality. ResolutionInPositiveCharacteristicPartIII §§3.2 and 4.1 have finite generation, and DefectOfValuedFields §8.5 explicitly passes to `k(ȳ)` when its residue field need not be finitely generated.

Overlap check: read CrystallineCohomology (main, #10737, #6810), DerivedModuleAlgebra (main, #6810), PrismaticCohomology (main, #4629, #6810), and PrismaticCohomologyPartII (main). None owns the added p-basis targets. Shared background has named owners: cotangent/derived-module algebra in DerivedModuleAlgebra, ordinary/derived de Rham and general PD envelopes here, crystalline comparisons in CrystallineCohomology, and prismatic constructions in PrismaticCohomology and PartII. The #9181 ring-generalization explicitly identifies this roadmap's field clauses; #9143's intersections and Frobenius chains are different targets. Both additions belong to this same roadmap, and their conflicts have a stated rebase order.

Source independence: changed passages only; 8 mathematical prose/docstring passages compared with 2 Stacks chapters and the cited pinned declarations, with no copied expression or reused source material found. The lift is also checked directly by its square-zero/limit derivation. Bhatt12 has the largest explicitly keyed locator share in the inherited body, 54 of 174 citation groups. No layer was added, removed or reordered, so no arrangement comparison was required.

Research link: the README's overview and Bhatt (2012), §1.2, place the derived de Rham and period targets in the crystalline and semistable comparison programme. The addition supplies characteristic-p field coordinates, formal shifts and separating bases to the explicitly named valuation and resolution consumers; it starts from p-bases and Kähler differentials already at the pins.

Scope: mainstream mathematics — the addition is characteristic-p field theory from Matsumura, *Commutative Ring Theory* (Cambridge University Press, 1987; corrected paperback 1989), §26, and Stacks Tag 07P2. The [publisher's catalogue](https://www.cambridge.org/core/books/commutative-ring-theory/02819830750568B06C16E6199F3562C1) verifies the venue. No cited source author matches CBirkbeck; the addition develops existing p-basis theory for named consumers.

## Not verifiable

- Matsumura, *Commutative Ring Theory*, §26: the earlier review found no legal full text; only publisher information was available here. Its contents are not certified; the changed claims were checked using the available Stacks text, pinned declarations and their stated derivations.

## Source issues

- **Misprint** in StacksPBasis at Tag 07P2, Lemma 15.48.2, proof, printed p.119: the source presents `L(x)` using `zᵖ−x`, although `x` is outside `L`; it should be `L[z]/(zᵖ−xᵖ)` with `z↦x`; affects the proof. Confirmed in the [tag's displayed proof](https://stacks.math.columbia.edu/tag/07P2).

## Filed text

Filed text: none found.

## For the human reviewers

- none
