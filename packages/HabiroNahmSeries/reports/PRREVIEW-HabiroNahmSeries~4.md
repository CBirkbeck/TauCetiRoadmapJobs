# Review of HabiroNahmSeries (pull request #4811 at 27d4498)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 33 changed lines since `7d85c93`. It checks the new §5.8 (the plethystic exponential and logarithm over complete Adams-filtered ℚ-algebras), the replacement of the declared gap on q-series modularity by citations of QSeriesPartitionsAndMockModularForms §§3.6, 3.7 and 5.8, the new downstream-consumer line and the pull request's text. Each of §5.8's six statements and three Checks was recomputed and holds. It agrees with §5.1's coefficient family, including the sign, and with HabiroCyclotomicCompletions §1.1's PE. The three cited QSeries sections at this head state what the contracts say they state. There are no findings. There are four small corrections (layer Dependencies that list unused QSeries sections, a new supplier missing from the bookkeeping, the scope paragraph, a missing locator) and one format note, none blocking. Nothing is left for a human to decide beyond the standing source-status bullets.

## C01 — Layers 2, 4 and 7 now list QSeries sections that none of their targets uses

The gap token was expanded mechanically into all three new sections, so an implementer of the Layer 4 endpoint reads q-Lucas evaluation and the Andrews–Gordon identities as prerequisites of "modularity forces torsion". Layer 4's Dependencies (line 954) list QSeriesPartitionsAndMockModularForms §§3.6, 3.7, 5.2, 5.8. But §§4.1–4.4 use only §5.2's eta multiplier (the *Needs:* of §4.3, line 922). The Rogers–Ramanujan remarks of §4.2, §4.3 and the Layer 4 Examples are the only place §5.8 enters. Layer 2's Dependencies (line 734) add §3.6, although no Layer 2 target evaluates a Gaussian coefficient at a root of unity; §2.7 needs §3.7. Layer 7's Dependencies (line 2134) add §3.7, although the Andrews–Gordon identities appear nowhere in Layer 7; it needs §3.6 for §7.2's q-Lucas step and §5.8 for §7.5's Rogers–Ramanujan test. Would read: Layer 2 "§§1.6, 2.4, 3.3, 3.7, 5.2"; Layer 4 "§§5.2, 5.8"; Layer 7 "§§2.4, 3.3, 3.6, 5.2, 5.8".

## C02 — The new supplier SchemeKTheoryOperations is missing from Layer 5's Dependencies and from the supplier contracts

§5.8 cites SchemeKTheoryOperations §6.2.2 in its remark on special λ-structures and in its *Needs:* line. These are the only mentions of that roadmap in the README. The Layer 5 Dependencies paragraph (line 1439) and `## Exact supplier contracts` do not name it, so a reader who audits suppliers from the bookkeeping misses one this revision adds. §6.2.2 on `main` does supply what the remark needs: Adams operations of a special λ-ring are ring endomorphisms with ψ¹ = id and ψⁿψᵐ = ψ^(nm). Statements (i)–(vi) do not use it. Add "SchemeKTheoryOperations §6.2.2, for the remark of §5.8" to the Layer 5 Dependencies, with a one-line contract. Alternatively, mark the citation in §5.8's *Needs:* as used by the remark only.

## C03 — Scope and ownership does not mention the general plethystic exponential of §5.8 or its boundary with SymmetricFunctions §4.5

The scope paragraph (line 2148) claims only "Nahm-specific" constructions. §5.8 now makes this roadmap the owner of Exp and Log on every complete Adams-filtered ℚ-algebra, and two other roadmaps consume it. SymmetricFunctions on `main` keeps the plethystic exponential Ω[·] on the completion Λ̂ over any special λ-ring (its §4.5). Its scope paragraph assigns "the plethystic calculus on power series in a deformation variable" to this roadmap's §5.1 and to HabiroCyclotomicCompletions §1.1. Statement (i) of §5.8 also applies to Λ̂ over a ℚ-algebra, with ψ_r the plethysm by p_r, which multiplies degrees by r. There Exp is Ω[·], by the last identity of SymmetricFunctions §4.5. So the two statements overlap on that case and have no stated boundary. One sentence in the scope paragraph would settle it: this roadmap owns §5.8 over ℚ-algebras, the integral Ω[·] on Λ̂ remains SymmetricFunctions §4.5, and (vi) is the agreement with HabiroCyclotomicCompletions §1.1.

## C04 — §5.8 has no source locator

Every other unit of Layer 5 cites a source at the claim. §5.8 cites none, so a reader cannot compare the Möbius formula for the plethystic logarithm, or the finite-field reading in (iii), with the literature. The proof sketch in the unit is complete: M∘P = id follows from the vanishing of the sum of μ(r) over the divisors r of n for n > 1. So nothing stated is unsupported. A locator to a published statement of the plethystic exponential and logarithm over λ-rings, or a sentence saying the unit's proof is self-contained, would close this.

## N01 — A TeX-style subscript stands outside a code span in §5.8

In the proof sentence of §5.8 (line 1425), `∑_{r∣n}μ(r)` and the neighbouring sums are plain text. The same formula is in a code span in the first Check. Put it in a code span.

## Questions for the author

- In §2.7 (untouched text), the modular transformation of the Andrews–Gordon theta quotient under τ ↦ τ/(nτ+1), CGZ (48), is called a "separate input" for every odd n = 2r+3. QSeriesPartitionsAndMockModularForms §5.8 gives the transformation only for n = 5 (Rogers–Ramanujan). Is the general case meant to be derived here from Mathlib's `jacobiTheta₂_functional_equation` and QSeries §5.2, or from a supplier? The README names neither, and I did not trace whether the radial comparison of §2.7 can avoid it.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §5.8 (i), Exp and Log inverse | ℚ⟦t⟧, ψ_r(t)=t^r, x=t | P(t)=Σtʳ/r=−log(1−t), Exp(t)=(1−t)⁻¹; [t⁶]M(P(t)) has Σ_{r∣6}μ(r)=1−1−1+1=0, [t¹] is 1, so Log((1−t)⁻¹)=t | holds | none |
| §5.8, scaling condition (second Check) | ℚ⟦t⟧ with every ψ_r = id (binomial λ-ring); and ψ_r(t)=t^r | partial sums H_n·t: t, 3t/2, 11t/6, 25t/12, unbounded coefficient; with scaling, the r-th term lies in (tʳ) | Check true; it does separate the cases | none |
| §5.8 (iii), finite-extension Möbius identity | R=ℚ[x]⟦t⟧, ψ_r(x)=xʳ, ev: x↦q∈ℚ, S=ℚ⟦t⟧ | Log((1−xt)⁻¹)=xt ↦ qt; right side [tⁿ]: (qⁿ/n)Σ_{r∣n}μ(r), giving qt | holds | none |
| §5.8 (v) against §5.1 (sign and normalisation) | (T;q)_∞ and (qT;q)_∞ over ℚ(q) | log(T;q)_∞=Σ_m T^m/(m(q^m−1)); §5.1's −L(q^ℓ)/(ℓ(1−q^ℓ)) equals L(q^ℓ)/(ℓ(q^ℓ−1)); L₁=1, others 0; (qT;q)_∞ has L₁=q, so (T;q⁻¹)_∞ has L₁=−q as §5.1's Check says | holds | none |
| §5.8, third Check | ψ₂ on (q−1)⁻¹ at q=2 | (q²−1)⁻¹=1/3; Adams acting on t only would give 1 | holds; it separates the two | none |
| §5.8 (vi) against HabiroCyclotomicCompletions §1.1 | PE(qⁱtʲ), PE(−t) | Exp(qⁱtʲ)=exp(Σ_r q^(ir)t^(jr)/r)=(1−qⁱtʲ)⁻¹; Exp(−t)=1−t; both are §1.1's required identities | holds | none |
| §5.8 (iv)–(v), degenerate cases | N=0; R₀=ℚ[q] | N=0: R₀⟦t⟧=R₀, F¹=0, Exp(0)=1, the family is empty; in ℚ[q], q−1 is not a unit and L_n is undefined, so the unit hypothesis is needed | holds with the stated hypotheses | none |
| QSeries §3.6, as cited by the QuantumEnvelopingAlgebras contract (all orders) | G(4,2) at Q=−1 and at Q=i (order 4, even) | at −1: 1−1+2−1+1=2=C(2,1)G(0,0); at i: 1+i−2−i+1=0=C(1,0)G(0,2) | holds at even order | none |
| QSeries §3.7, as consumed by §2.7 | r=1, i=2; r=2 | B^(r+1)=0; excluded classes 0,±2 mod 5 give the first Rogers–Ramanujan identity (§2.7 Check); r=2 gives A=((2,2),(2,4)), as in §2.7's Check | holds | none |
| QSeries §5.8, as consumed by the Checks of §§4.2–4.3 | first normalised Rogers–Ramanujan datum | ρ(S) entry (2/√5)sin(2π/5)≈0.851≠0 on G~q^(−1/60), so v₀=−1/60; λ=(π²/15)/(4π²)=1/60; s=lcm(24,2,60,60)=120 | holds | none |
| §7.5 Rogers–Ramanujan identity (changed sentence) | F₁=−1/2−√5/10, F₂=−1/2+√5/10, F₅∈{0,−1} | −5F₁²−5F₁=(−3/2−√5/2)+(5/2+√5/2)=1; F₂ likewise 1; F₅ gives 0 | holds; matches GSWZ (294)–(295) | none |
| §2.2 phase sentence (changed) | N=1, a=2, m=5 | ν=e(4·3·2/(24·5))=e(1/5), while χ=1 there; matches the §2.2 Check | holds | none |

- Source locators checked against the text, in the changed passages: GZ (23), printed p. 7 (GZ line 420); GZ Theorem 3.1, pp. 5–6 (GZ lines 282–300); CGZ (48)–(49), p. 38 (CGZ lines 1814, 1861); CGZ proof of Theorem 7.5, p. 40 (CGZ lines 1935–1958); GSWZ Example 4.5, (291)–(295), pp. 57–58 (GSWZ lines 2865–2919). These cover the seeded targets 2.2, 4.3 and 7.1 where the change touches them. The other seeded targets lie in untouched, unaffected text and were not re-read. No README passage is flagged unverified.
- Library declarations opened at the pins: Mathlib `ArithmeticFunction.moebius` (NumberTheory/ArithmeticFunction/Moebius) and `PowerSeries.exp` (RingTheory/PowerSeries/Exp) exist. No plethystic exponential or Adams-operation API exists in the pinned Mathlib or Tau Ceti: the only hit is a docstring in RingTheory/Binomial.
- Cross-roadmap citations resolved: SchemeKTheoryOperations §6.2.2 on `main` (Adams operations, ψⁿψᵐ=ψ^(nm), binomial Adams operations are the identity). HabiroCyclotomicCompletions §1.1 on `main` (PE on tℚ((q))⟦t⟧). QSeriesPartitionsAndMockModularForms §§3.6, 3.7, 5.2, 5.8 at this head. QuantumEnvelopingAlgebras is on `main`. CountingBundlesAndHallAlgebrasOfCurves and MotivicStructuresInModuliOfCurves cite §5.8 at this head, as the new consumer line says. §5.8 provides each clause of the two consumer contracts it replaces. QSeries cites this roadmap only as a consumer; SchemeKTheoryOperations does not cite it. Id 5.8 did not exist in this README on `main`.
- Record: no heading, layer or item removed or renumbered; layers 1–7 keep their ids and titles; no Lean declaration added, removed or restated, and `Suggested.lean` is unchanged since the merge base.
- Declared gaps: `gap:qseries-root-modularity` no longer occurs in the README, and its three needs are QSeries §§3.6, 3.7 and 5.8 at this head. The plan's gap list still carries that slug. The slugs `etale-habiro-hodge-degree-zero` and `local-k3-regulator` were already absent from the README on `main`, which this change does not touch. The other four are unchanged.
- Automatic checks: one form hit (the TeX subscript of N01); the note on the bare `import Mathlib` is not a remark. Elaboration of `TauCetiRoadmap/HabiroNahmSeries/Suggested.lean` with `lake env lean`: exit 0, seven `declaration uses sorry` warnings and nothing else.
- Dependency check: `depcheck: 48 roadmaps, 194 edges, 0 problem(s)`; no UPWARD or CYCLE line. Merge order: SchemeKTheoryOperations 41, HabiroCyclotomicCompletions 51, QSeries 262, this roadmap 369, its new consumers 378 and 398.
- Downstream-use check and padding probe not repeated: an incremental review, with `Suggested.lean` unchanged.

Overlap check: read HabiroNumberFields, HabiroCohomologyFoundationsPartII, QSeriesPartitionsAndMockModularForms (the three closest lists), and SymmetricFunctions for the plethystic exponential. Nothing is shared with the first three. SymmetricFunctions §4.5 owns Ω[·] on Λ̂ over special λ-rings, and this roadmap's §5.8 owns Exp and Log over complete Adams-filtered ℚ-algebras. The two agree on Λ̂ over a ℚ-algebra, and the boundary is unstated (C03). No open pull request changes this roadmap, and no id it cites is dropped by one.

Source independence: changed passages only; 4 passages compared with 3 sources (GZ, CGZ, GSWZ), none shared beyond forced formulas and the standard name "modularity of the Rogers–Ramanujan functions". §5.8 cites no source and has no counterpart to compare. Largest share is GSWZ, with 114 of 241 source mentions. The diff adds, removes or reorders no layer, so the arrangement was not compared.

Research link: Layer 4 is the direction "modular Nahm sum ⇒ torsion Bloch class" of Nahm's conjecture, proved by Calegari–Garoufalidis–Zagier (2017, Theorem 7.5). Layers 5–7 build the Habiro-ring membership of Garoufalidis–Scholze–Wheeler–Zagier (2024). The new §5.8 serves the plethystic counting of CountingBundlesAndHallAlgebrasOfCurves. This rests on the README's statement of purpose and on CGZ and GSWZ, which I read.

## Not verifiable

- No source needed for the changed passages was unreadable.
- The untouched mathematics and its locators are carried from the earlier reviews; this incremental review did not repeat them.
- Automatic checks set aside as false positives: none.

## Source issues

- **Misprint** in GZ at the proof of Proposition 2.2, §4.2, p. 7: the sentence after (24) has "form" for "from"; it should read "follows from the fact"; affects nothing.
- **Misprint** in GSWZ at the opening of §5, p. 58: the generalisation is called "the Habiro H_R of a ring R" with "ring" missing after "Habiro"; it should read "the Habiro ring H_R"; affects nothing.

## For the human reviewers

- **Scope.** The source cited most, GSWZ (114 of 241 source mentions), is cited as arXiv:2412.04241v2 with no journal reference; GW is arXiv:2505.19885v1 and Wagner an author-hosted thesis.
- **Licence.** Wagner's thesis is read from the author's page (README References); its licence status was not examined in this round or the last.
