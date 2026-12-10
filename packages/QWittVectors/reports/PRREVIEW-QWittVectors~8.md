# Review of QWittVectors (pull request #5319 at f451ded)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 34 changed lines since `32c9f79`. Accepted, with no finding. The new §1.10, the prime-to-p decomposition of big Witt rings, is correct: its operator laws, proof steps and four Checks all compute correctly, and it agrees with Hesselholt's Proposition 1.10. DerivedModuleAlgebra §1.10 states everything §9.5 used to request through the cohomology-completion gap. There are four small corrections and two format notes, none blocking. Two of the small corrections concern text this change does not touch: the pinned Tau Ceti now realises Layer 1, and six supplier gaps are inherited from `main`. Nothing is left for a human to decide.

## C01 — The display "In p-typical lengths" in §1.10 writes W_s for the p-typical ring of length s, but the Conventions fix W_m to mean W_Div(m)

The Conventions (line 27) say that W_m means W_Div(m) and that Mathlib length a+1 corresponds to `W_{p^a}`. So `W_{s_S(d)}(R)` in the display `W_S(R) ≅ prod_{d in S ∩ J_p} W_{s_S(d)}(R)` (§1.10, line 212) names, by the README's own notation, the big Witt ring on the divisors of s_S(d). Read that way the display is false. Take p = 2, S = {1, 2, 3, 4} and R = 𝔽₂. The left side is W_{1,2,4}(𝔽₂) × 𝔽₂ ≅ ℤ/8 × 𝔽₂. The right side would be W_Div(3)(𝔽₂) × W_Div(1)(𝔽₂) ≅ 𝔽₂³, because 3 is a unit in 𝔽₂ and §1.10 itself splits W_{1,3}(𝔽₂) into 𝔽₂ × 𝔽₂. Only the words "in p-typical lengths" signal the intended reading. That reading is also how RefinedTraceMethodsPartII, which uses its own convention, will read it.

Writing the factor as `TruncatedWittVector p s_S(d) R` (with `WittVector p R` when s_S(d) = ∞) would fix it. So would writing it as W_{Div(p^(s_S(d)−1))}(R), the notation of the preceding sentence, or adding a clause that W_s here denotes p-typical Witt vectors of length s.

## C02 — The seven Tau Ceti declarations in the *Needs* line of §1.10 do not exist at the Tau Ceti pin the supplier contract names, and the contract does not list them

The *Needs* line of §1.10 (line 222) cites `TauCeti.BigWittVector.frobenius`, `verschiebung`, `restrict`, `frobenius_restrict`, `restrict_verschiebung`, `wittVectorEquiv` and `truncatedWittVectorEquiv`. All seven exist at the repository's Tau Ceti pin `f98bd9c`, in `TauCeti/RingTheory/WittVector/Big/` (`Frobenius.lean`, `Verschiebung.lean`, `Basic.lean`, `PTypical.lean`). But "From Tau Ceti" (line 1376) still says "The dependency pin is `2fd255d…`", and at that commit the directory `TauCeti/RingTheory/WittVector/Big/` does not exist. A reader who follows the stated pin cannot find what §1.10 rests on.

The repair is to update the pin sentence to the manifest's commit and add one sentence to "From Tau Ceti" naming the seven declarations and their files. The Mathlib pin sentence (line 1363, `1b1ccf4…`) is out of date in the same way: the manifest has `9a422c5…`.

## C03 — Untouched text: README Layer 1 and `Suggested.lean`, the pinned Tau Ceti now realises the big Witt layer

This is not a remark on the change. At the pin, Tau Ceti has the following:

- `TauCeti.BigWitt.TruncationSet` and `TauCeti.BigWitt.ghostPolynomial`, for §1.1;
- `TauCeti.BigWitt.ghost_image` in `Ghost.lean`, for §1.2;
- `TauCeti.BigWittVector`, `restrict`, `frobenius`, `verschiebung` and `teichmuller`, for §§1.3–1.4;
- `TauCeti.BigWitt.truncatedPowerSeriesEquiv`, for §1.4a;
- `wittVectorEquiv` and `truncatedWittVectorEquiv`, for §1.5.

`TauCeti.BigWitt.ghost_image` is the headline `BigWitt.ghost_image` of `Suggested.lean` (line 82). The binders and the congruence are the same, with `multiplicity p n` in place of `padicValNat p n`; the two are equal for n > 0. The module docstring's sentence that the big Witt results lack "its functorial ring carrier" (lines 33–34) no longer holds at the pin.

In a separate pull request, these items would each gain an *In Tau Ceti:* line naming their declarations, keeping their statements. `Suggested.lean` would drop the `sorry`'d restatement of the ghost-image criterion and its two supporting definitions, and its docstring would be updated.

## C04 — Untouched text: six supplier gaps remain from `main`

`gap:cyclotomic-contract`, `gap:ordinary-derham`, `gap:prismatic-frobenius`, `gap:pd-presentation`, `gap:dga-bockstein` and `gap:dga-quotient` (Exact supplier contracts, lines 1392–1460, and the *Needs* lines citing them) are still declared. This change neither adds nor alters any of them. Each is repaired the way this pull request repaired `gap:cohomology-completion`. One option is to state it in the supplier its contract names, as a new section at the end of that layer, and cite it. The suppliers are HabiroCyclotomicCompletions, DerivedDeRhamCohomology with CrystallineCohomology §CR.4.6, PrismaticCohomologyPartII, PrismaticCohomology, and DGAInfinity Layer 1. The other option is to state it in this roadmap where it is special to it. Not blocking.

## N01 — §1.10 has two TeX subscripts outside code spans

`P_{S/p}(d)` in the F_p and V_p bullet (line 218) and `Φ_{S′}` at the end of the proof (line 220) stand outside code spans. Write them as `P_(S/p)(d)` and `Φ_(S′)`, or put them in code spans as the rest of §1.10 does.

## N02 — The rewritten DerivedModuleAlgebra import paragraph keeps a locator only an extraction can resolve

In the paragraph "Import §1.10 for unbounded cochain completion" (line 1382), "wagner lines 3198–3227" names lines of a text extraction that no reader holds. "Wagner v5 Lemma 4.25 and proof, pp. 64–65", already given in the same parenthesis, is the locator. The same pattern recurs throughout the untouched text of the README.

## Verified sound

The previous review of this folder accepted it with no open finding, so nothing was carried over.

| Statement | Instances tried | Values computed on each side | Result |
| --- | --- | --- | --- |
| §1.10 Φ_S bijective, S = ∅ | any R | W_∅(R) = 0; empty product = zero ring | holds |
| §1.10, Check 2 | p=5, R=𝔽₅, S={1,5,7} | P(1)={1,5}, P(7)={1}; 5³=125 = 25·5 | holds |
| §1.10 | p=3, R=𝔽₃, S=Div(6) | S∩J₃={1,2}, P(1)=P(2)={1,3}; 3⁴=81 = 9·9; factor 2 has ghosts (w₂,w₆)(x) | holds |
| §1.10, Check 2 second part | p=2, R=𝔽₂, S={1,2,3,4} | s(1)=3, s(3)=1; 2⁴=16 = \|ℤ/8 × 𝔽₂\| | holds |
| §1.10 unit hypothesis (Check 3) | p=2, S={1,3}, R=ℤ vs ℤ_(2) | Φ(x)=(x₁, x₁³+3x₃); (0,1) needs 3x₃=1, impossible in ℤ; over ℤ_(2), x₃=(c−a³)/3 | Check true |
| V_n law (Check 4) | n=3, S={1,3}, p=2 | V₃(a)=(0,a) ↦ (0,3a); d=1 component 0 since 3∤1 | Check true |
| F_n law | n=3, S={1,3} | Φ_{1}(F₃x)₁ = x₁³+3x₃ = Φ_S(x)₃ | holds |
| F_p, V_p law | p=2, S={1,2}, d=1 | P_{S/2}(1)={1}=P_S(1)/2; F₂x = x₁²+2x₂ = w₀(Fx); V₂y=(0,y)=V(y) | holds |
| Restriction law | p=2, S={1,2,3,4}, T={1,2} | Φ_T(res x) = x\|_{1,2} = restriction of Φ_S(x)₁ = x\|_{1,2,4}; factor 3 dropped | holds |
| Proof, kernel step | S={1,2,3}, p=2; n=3 (d=3), n=2 (d=1, j=1) | F₃V₃=3; restriction of F₁V₃ to {1,2} is 0; F₃V₂=V₂F₃ with F₃ into W_∅=0 | holds |
| Display "in p-typical lengths" | p=2, R=𝔽₂, S={1,2,3,4} | intended reading: ℤ/8 × 𝔽₂; with Conventions' W_m=W_Div(m): 𝔽₂³ | C01 |
| §1.10 against hesselholt Prop 1.10 (printed p. 12; hesselholt lines 475–482) | hypothesis, map | every k∈I(S) invertible; k-th component restriction∘F_k | identical; QWitt proof route (induction, five lemma) differs from the source's ghost route |
| §9.5 via DerivedModuleAlgebra §1.10, f=h, g=2 | N=ℤ[q]/(q²−1) | h-power torsion {(a,0): a even}, killed by h; N/2=𝔽₂[h]/h²; N^∧_h/2 has 4 elements | three conditions preserved, as the contract says |
| Negative control for the term hypothesis | N=ℤ[1/p]/ℤ over ℤ, f=p | N^∧_p=0 but Λ_p(N[0]) ≅ ℤ_p[1] | bounded term torsion needed; contract assumes it |
| Contract locator Wagner Lemma 4.25 (wagner lines 3198–3227) | conditions (a)–(c) | same three conditions; degreewise completion; cohomology commutes with h- and (p,h)-completion; printed p. 64 | correct |
| Headline `BigWitt.ghost_image` | elaboration, `#check @` | type unchanged; equals `TauCeti.BigWitt.ghost_image` up to identical carriers | C03 (untouched) |
| Headline `QWitt.framedGamma_existsUnique` | elaboration, `#check @` | type unchanged since the previous review | unchanged |
| Consumer line, RefinedTraceMethodsPartII §§6.2, 7.2 | main, lines 510 and 546 | both use the decomposition; §6.2 over perfect 𝔽_p-algebras, §7.2 over perfectoid (p-complete) rings, where integers prime to p are units | §1.10 hypothesis covers both |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §9.5 (construction and *Needs*) | DerivedModuleAlgebra §1.10 | yes, at this head (end of its Layer 1) | yes: degreewise, cohomology, torsion-condition and two-parameter laws, degree-dependent bounds | read with A=ℤ[q], f=h, g=p |
| Layer 9 Dependencies | DerivedModuleAlgebra §1.10 | yes | yes | as above |
| From DerivedModuleAlgebra | DerivedModuleAlgebra §1.10 | yes | yes, including the three bullets: units, mod-p reduction, no uniform bound | locator N02 |
| Scope and ownership | DerivedModuleAlgebra §1.10 | yes | yes | DGAInfinity gaps still below, as the sentence says |
| §1.10 *Needs* | Tau Ceti, seven `TauCeti.BigWittVector` names | yes at manifest pin `f98bd9c`; absent at `2fd255d` | yes: F, V, restriction, their commutation, p-typical equivalences | C02 |
| Downstream consumers | RefinedTraceMethodsPartII §§6.2, 7.2 | yes, on main | its declared gap asks for exactly §1.10, with ℤ_(p)-algebras | §1.10 is more general |

Downstream use: RefinedTraceMethodsPartII §7.2's identification `∏_u W_{s_T(u)}(R) ≅ W_{T_{r,e}}(R)`, 4 clauses: R perfectoid, so integers prime to p are units → §1.10 hypothesis; T_{r,e} a truncation set → RefinedTraceMethodsPartII §1.2; index s_T(u) → §1.10's s_S(d); p-typical W_s → §1.10 with §1.5.

- Diff since the merge base: README only, 28 insertions and 6 deletions; no layer or item of the merge-base README removed or retitled; one heading added (§1.10); `Suggested.lean` and `metadata.toml` unchanged; nothing changed outside this pull request's own ten folders.
- Gate at this head: the TeX scan's two hits are real (N01); six inherited gaps (C04); everything else 0. A local rerun that did not name the nine sibling folders reported them as outside changes; they are this pull request's own and are reviewed separately.
- Dependency check: `depcheck: 28 roadmaps, 131 edges, 0 problem(s)`; QWittVectors at position 216 of the order, RefinedTraceMethodsPartII at 362; DerivedModuleAlgebra on main.
- Elaboration of `Suggested.lean` at the pins (Mathlib `9a422c5`, Tau Ceti `f98bd9c`): exit 0, two `sorry` warnings (lines 82, 102), nothing else; `#check @` types of all four declarations unchanged.
- Library declarations opened at the pin: 7 cited by §1.10, plus `ghost_image`, `TruncationSet`, `ghostPolynomial`, `teichmuller`, `truncatedPowerSeriesEquiv` for C03; 5 of the Tau Ceti names in DerivedModuleAlgebra §1.10's *Needs* line; no prime-to-p decomposition exists in Tau Ceti or Mathlib.
- Source locators checked: hesselholt Proposition 1.10 and Example 1.11 (p. 12); Wagner Lemma 4.25 (pp. 64–65). The seeded sample (§§1.6, 2.2, 3.4, 3.5, 4.1, 4.2, 7.3–7.5, 8.1, 8.2, 8.4, 9.1, 9.7, 10.1) lies outside the changed and affected passages.
- Cross-roadmap citations resolved: DerivedModuleAlgebra §1.10 at this head; RefinedTraceMethodsPartII §§6.2, 7.2 and its declared gap on main; open pull requests searched by object for a big Witt prime-to-p decomposition: only RefinedTraceMethodsPartII (its revision) mentions it, as a consumer.
- Pull request text: the table row "QWittVectors | §1.10 | RefinedTraceMethodsPartII (token kept)", the closing of the cohomology-completion gap by DerivedModuleAlgebra §1.10, "README files only" and "Every cited roadmap is on `main`" agree with the head.

Overlap check: read HabiroCohomologyFoundations, PrismaticCohomologyPartII, HabiroRings (and RefinedTraceMethodsPartII as consumer). None states the prime-to-p decomposition of big Witt rings or the completion of unbounded complexes with bounded torsion. The first is owned here by §1.10, the second by DerivedModuleAlgebra §1.10. HabiroRings and HabiroCohomologyFoundations import QWittVectors Layer 1 only.

Source independence: 5 passages compared with 2 sources (changed passages only), none shared beyond forced mathematical wording. The passages are §1.10's statement, proof and Checks against hesselholt Proposition 1.10, its proof and Example 1.11; the DerivedModuleAlgebra import paragraph against wagner Lemma 4.25; and the §9.5 sentence against wagner §4.24. Largest share wagner (96 of about 210 source mentions in the README). No layer added, removed or reordered, so the contents were not compared again.

Research link: The roadmap formalises Wagner's q-Witt vectors and q-Hodge complexes (Wagner 2024) toward the functorial smooth de Rham comparison of its Proposition 4.2, in the line of Scholze's canonical q-deformations (2016) and Bhatt–Scholze prisms (2019). The new §1.10 is Hesselholt's decomposition (2015, Proposition 1.10), used by RefinedTraceMethodsPartII for K-theory of cusps and truncated polynomial algebras. This rests on the README's sources and on hesselholt.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
