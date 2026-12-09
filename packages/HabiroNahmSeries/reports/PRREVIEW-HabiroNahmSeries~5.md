# Review of HabiroNahmSeries (pull request #4811 at efa4dca)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 33 changed lines since `7d85c93`. The folder is byte-for-byte what the previous review read, so its five non-blocking remarks are not repaired and are restated below. I recomputed the new §5.8 (plethystic exponential and logarithm over complete Adams-filtered ℚ-algebras), its agreement with §5.1 and with HabiroCyclotomicCompletions §1.1, and the replacement of the q-series gap by citations of QSeriesPartitionsAndMockModularForms §§3.6, 3.7 and 5.8, and found nothing false. There are no findings; five small corrections and one format note, none blocking. Nothing is left for a human beyond the standing source-status bullets.

## C01 — Layers 2, 4 and 7 list QSeries sections that none of their targets uses

The former gap token was expanded into all three new sections in every Dependencies paragraph, so an implementer of the Layer 4 endpoint reads q-Lucas evaluation and the Andrews–Gordon identities as prerequisites of "modular implies torsion". Layer 4's Dependencies (line 954) list QSeriesPartitionsAndMockModularForms §§3.6, 3.7, 5.2, 5.8, but its targets use only §5.2 (the *Needs:* of §4.3, line 922) and its Rogers–Ramanujan Checks and Examples use §5.8. Layer 2 (line 734) adds §3.6, though q-Lucas is used only in §7.2 (line 1858); §2.7 needs §3.7. Layer 7 (line 2134) adds §3.7, though the Andrews–Gordon identities occur only in §2.7. Would read: Layer 2 "§§1.6, 2.4, 3.3, 3.7, 5.2"; Layer 4 "§§5.2, 5.8"; Layer 7 "§§2.4, 3.3, 3.6, 5.2, 5.8".

## C02 — The new supplier SchemeKTheoryOperations is absent from Layer 5's Dependencies and from the supplier contracts

§5.8 cites SchemeKTheoryOperations §6.2.2 in its remark on special λ-structures and in its *Needs:* line (lines 1418 and 1425); these are the README's only mentions of that roadmap. The Layer 5 Dependencies paragraph (line 1439) and `## Exact supplier contracts` do not name it, so a reader auditing suppliers from the bookkeeping misses the one this revision adds. §6.2.2 on `main` does give what the remark uses (ψ¹ = id, ψⁿψᵐ = ψ^(nm), binomial Adams operations are the identity); statements (i)–(vi) do not use it. Add "SchemeKTheoryOperations §6.2.2, for the remark of §5.8" to the Layer 5 Dependencies with a one-line contract, or mark the citation in the *Needs:* line as used by the remark only.

## C03 — Scope and ownership does not mention §5.8 or its boundary with SymmetricFunctions §4.5

The scope paragraph (line 2148) claims only "Nahm-specific" constructions, and the paragraph on other owners (line 2152) lists QSeries §§1.6, 2.4, 3.3 and 5.2 only. §5.8 now makes this roadmap the owner of Exp and Log on every complete Adams-filtered ℚ-algebra, consumed by two other roadmaps. SymmetricFunctions §4.5 on `main` owns the plethystic exponential Ω[·] on the completion Λ̂ over a special λ-ring, and its own scope paragraph sends "the plethystic calculus on power series in a deformation variable" to this roadmap's §5.1. The two are different objects (integral, on Λ̂; rational, on filtered algebras) that agree on Λ̂ over a ℚ-algebra, and no sentence says so. One sentence would settle it: this roadmap owns §5.8 over ℚ-algebras, the integral Ω[·] on Λ̂ stays with SymmetricFunctions §4.5, and (vi) is the agreement with HabiroCyclotomicCompletions §1.1.

## C04 — §5.8 has no source locator

Every other unit of Layer 5 cites a source at the claim; §5.8 cites none, so a reader cannot set the Möbius formula for the plethystic logarithm or the finite-field reading of (iii) beside the literature. Nothing is unsupported: the unit's own sketch (M∘P = id from the vanishing of the divisor sum of μ for n > 1) is complete, and I checked it. A locator to a published statement of the plethystic exponential and logarithm, or a sentence saying the proof given is self-contained, would close it.

## C05 — The pull request's title and description give different counts of closed gaps

The title reads "Close 49 declared supplier gaps", while the description says "This pull request closes 48 of them" and "48 gap declarations become ordinary citations: 32 of the new sections, and 16 of sections that `main` already had". One of the two is out of date. For this folder the description is otherwise accurate: it lists §5.8 as the new unit, names the new dependency on SchemeKTheoryOperations §6.2.2, and the folder's one gap (`gap:qseries-root-modularity`) is gone from the README in favour of QSeries §§3.6, 3.7 and 5.8. Make the title's number the description's, or the reverse.

## N01 — A TeX-style subscript stands outside a code span in §5.8

In the proof sentence of §5.8 (line 1425), `∑_{r∣n}μ(r)` is plain text, while the same formula is in a code span in the first Check. Put it in a code span.

## Questions for the author

- In §2.7 (untouched text), the modular transformation of the Andrews–Gordon theta quotient, CGZ (48), is used for every odd n = 2r+3, while QSeriesPartitionsAndMockModularForms §5.8 gives the transformation law only for n = 5. Is the general case derived here from Mathlib's `jacobiTheta₂_functional_equation` and QSeries §5.2, or expected from a supplier? The README names neither; I did not trace whether the radial comparison of §2.7 can avoid it.

## Verified sound

Previous review's remarks at this head: it had no findings. C01 (line 954 still reads "§§3.6, 3.7, 5.2, 5.8"), C02 (no mention outside §5.8), C03 (line 2148 unchanged), C04 (no locator in §5.8) and N01 (line 1425 unchanged) are not repaired; all lie in text the change wrote and are restated above.

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §5.8 (i), Exp and Log inverse | ℚ⟦t⟧, ψ_r(t)=tʳ, x=t; general M∘P | P(t)=−log(1−t), Exp(t)=(1−t)⁻¹, Exp(−t)=1−t; M(P(x))=Σ_n ψ_n(x)/n·Σ_{r∣n}μ(r)=x; at n=6: 1−1−1+1=0 | holds | none |
| §5.8 convergence and continuity | x∈F¹ | ψ_r(x)/r∈F^r; xⁿ/n!∈Fⁿ by multiplicativity; ψ_r(F^a)⊆F^(ra)⊆F^a gives continuity | holds | none |
| §5.8 second Check (scaling needed) | ℚ⟦t⟧, every ψ_r=id | partial sums mod t²: t, 3t/2, 11t/6 (harmonic numbers), divergent; identity is continuous | Check true and separating | none |
| §5.8 (iii) | R=ℚ[x]⟦t⟧, ψ_r(x)=xʳ, ev x↦q | Log((1−xt)⁻¹)=xt↦qt; right side [tⁿ]=(qⁿ/n)Σ_{r∣n}μ(r), so qt | holds | none |
| §5.8 (iv) | R₀⟦t⟧ by total degree; N=0 | ψ_r raises degree a to ≥ra; N=0 gives F¹=0, Exp(0)=1 | holds | none |
| §5.8 (v) against §5.1 | general F; (T;q)_∞ | P(Σc_n tⁿ)=Σψ_ℓ(c_n)t^(ℓn)/ℓ with c_n=L_n/(q−1): ψ_ℓ(L_n)/(ℓ(q^ℓ−1)); §5.1 has −L_n(q^ℓ)/(ℓ(1−q^ℓ)), equal | holds, sign agrees | none |
| §5.8 third Check | Exp(T/(q−1)) to order T² | [T]=1/(q−1); [T²]=1/(2(q−1)²)+1/(2(q²−1))=q/((1−q)(1−q²)), Euler's coefficient in §5.1; ψ₂((q−1)⁻¹) at q=2 is 1/3 | holds | none |
| §5.8 (v) unit hypothesis | R₀=ℚ[q] | q−1 not a unit, L_n undefined; with q−1 a unit, q^r−1=ψ_r(q−1) is a unit | hypothesis needed and present | none |
| §5.8 (vi) against HabiroCyclotomicCompletions §1.1 | PE(qⁱtʲ), PE(−t) | exp(Σ_r q^(ir)t^(jr)/r)=(1−qⁱtʲ)⁻¹; Exp(−t)=1−t; that section's ψⁿ is q↦qⁿ, t↦tⁿ | holds | none |
| QSeries §3.6 as cited (all orders, standard parameter) | G(4,2) at Q=−1 and Q=i | 1−1+2−1+1=2=C(2,1)G(0,0); 1+i−2−i+1=0=C(1,0)G(0,2) | holds at even order | none |
| QSeries §3.7 as consumed by §2.7 | r=1, i=r+1=2 | B=0, excluded classes 0,±2 mod 5: first Rogers–Ramanujan identity; §2.7's classes 0,±(r+1) mod 2r+3 are i=r+1 | matches | none |
| QSeries §5.8 as consumed by §§4.2–4.3 Checks | first normalised datum | G~q^(−1/60), so v₀=−1/60; λ=(π²/15)/(4π²)=1/60; lcm(24,2,60,60)=120 | matches | none |
| §7.5 identity (changed sentence) | F₁=−1/2−√5/10, F₅∈{0,−1} | −5F₁²−5F₁=(−3/2−√5/2)+(5/2+√5/2)=1; F₅ gives 0 | holds, as GSWZ (295) | none |

- Source locators checked against the text in the changed passages (5): GZ (23), p. 7 (GZ line 420); GZ Theorem 3.1, pp. 5–6 (GZ line 282); CGZ (48)–(49), p. 38 (CGZ lines 1814, 1861); CGZ proof of Theorem 7.5, p. 40 (CGZ lines 1935–1958); GSWZ Example 4.5 and (294)–(295) (GSWZ lines 2865–2919). Seeded targets 2.7, 4.3, 5.1 and 7.1 were checked where the change touches or relies on them; the others lie in untouched, unaffected text. No README passage is flagged unverified.
- Library declarations opened at the pin (2): `ArithmeticFunction.moebius` in `Mathlib/NumberTheory/ArithmeticFunction/Moebius.lean`, `PowerSeries.exp` in `Mathlib/RingTheory/PowerSeries/Exp.lean`. No file of the pinned Mathlib or Tau Ceti mentions a plethystic exponential.
- Cross-roadmap citations resolved (8): SchemeKTheoryOperations §6.2.2 and HabiroCyclotomicCompletions §1.1 on `main`; QSeriesPartitionsAndMockModularForms §§3.6, 3.7, 5.2, 5.8 at this head; QuantumEnvelopingAlgebras §QEA6; CountingBundlesAndHallAlgebrasOfCurves and MotivicStructuresInModuliOfCurves cite §§5.1, 5.8 at this head, as the new consumer line says. SchemeKTheoryOperations does not cite this roadmap; HabiroCyclotomicCompletions and QSeries name it as a consumer only.
- Record: no heading, layer or item removed or renumbered; id 5.8 is new; `Suggested.lean` unchanged since the merge base, so the `#check` comparison, the padding probe and the downstream-use check were not repeated.
- Declared gaps: `gap:qseries-root-modularity` no longer occurs in the README; its three needs are QSeries §§3.6, 3.7, 5.8 at this head. The other gaps are untouched.
- Automatic checks: one form hit (N01); the note on the bare `import Mathlib` is not a remark. Elaboration of `TauCetiRoadmap/HabiroNahmSeries/Suggested.lean`: exit 0, seven `declaration uses sorry` warnings, nothing else.
- Dependency check: `depcheck: 48 roadmaps, 194 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Changes outside the folder: all in the roadmap folders the pull request owns; none elsewhere.

Overlap check: read HabiroNumberFields, HabiroCohomologyFoundationsPartII, QSeriesPartitionsAndMockModularForms, and SymmetricFunctions for the plethystic exponential; nothing shared with the first three; SymmetricFunctions §4.5 owns Ω[·] on Λ̂ over special λ-rings and this roadmap owns Exp and Log over complete Adams-filtered ℚ-algebras, with the boundary unstated (C03). No open pull request changes this roadmap and none drops an id it cites.

Source independence: changed passages only; 4 passages compared with 3 sources (GZ, CGZ, GSWZ), none shared beyond forced formulas; §5.8 cites no source and has no counterpart to compare; largest share GSWZ, 114 of 241 source mentions (count carried from the previous review of the same text); the diff adds, removes or reorders no layer, so the arrangement was not compared.

Research link: Layer 4 is the direction "modular Nahm sum implies torsion Bloch class" of Nahm's conjecture, Calegari–Garoufalidis–Zagier (2017), Theorem 7.5; Layers 5–7 build the Habiro-ring membership of Garoufalidis–Scholze–Wheeler–Zagier (2024). Rests on the README's statement of purpose and on CGZ and GSWZ, read at the locators above.

## Not verifiable

- The printed page numbers 57–58 of GSWZ Example 4.5 were not read from a running head; the example and equation numbers were.
- The untouched mathematics and its locators are carried from the earlier reviews.
- Which of the title's 49 and the description's 48 is right (C05): a count of gap slugs that disappear, README by README, gives 53 in 30 files, a different unit from either.

Automatic checks set aside as false positives: none.

## Source issues

- none

## For the human reviewers

- **Scope.** The source cited most, GSWZ, is cited as an arXiv preprint (2412.04241) with no journal reference in the README's References; GW is an arXiv preprint and Wagner an author-hosted thesis.
- **Licence.** Wagner's thesis is read from the author's page (README References); its licence status was not examined.
