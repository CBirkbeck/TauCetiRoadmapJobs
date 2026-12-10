# Review of QWittVectors (pull request #5319 at f451ded)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 34 changed lines since `32c9f79`. Accepted, with no finding: the new §1.10 (the prime-to-p decomposition of big Witt rings) was recomputed law by law, proof step by proof step and Check by Check and is correct, and it agrees with Hesselholt's Proposition 1.10; DerivedModuleAlgebra §1.10, as this pull request adds it, states everything §9.5 formerly asked for through the cohomology-completion gap. There are four small corrections and two format notes, none blocking; two of the small corrections concern text the change does not touch. Nothing is left for a human to decide.

## C01 — The display "In p-typical lengths" of §1.10 writes W_s for the p-typical ring of length s, while the Conventions fix W_m to mean W_Div(m)

A reader who applies the README's own notation to `W_S(R) ≅ prod_{d in S ∩ J_p} W_{s_S(d)}(R)` (§1.10, line 212) gets a different, false statement; only the words "in p-typical lengths" signal the intended one. The Conventions (line 27) say "W_m means W_Div(m), whereas Mathlib length a+1 corresponds to `W_{p^a}`". With p = 2, S = {1, 2, 3, 4}, R = 𝔽₂ the left side is W_{1,2,4}(𝔽₂) × 𝔽₂ ≅ ℤ/8 × 𝔽₂, while the literal right side is W_Div(3)(𝔽₂) × W_Div(1)(𝔽₂) ≅ 𝔽₂³ (3 is a unit, so W_{1,3}(𝔽₂) splits by §1.10 itself).

Write the factor as `TruncatedWittVector p s_S(d) R` (and `WittVector p R` when s_S(d) = ∞), as the sentence before does, or add a clause that W_s here denotes the p-typical Witt vectors of length s.

## C02 — The seven Tau Ceti declarations in the *Needs* line of §1.10 do not exist at the Tau Ceti commit the supplier contract names

The *Needs* line of §1.10 (line 222) cites `TauCeti.BigWittVector.frobenius`, `verschiebung`, `restrict`, `frobenius_restrict`, `restrict_verschiebung`, `wittVectorEquiv` and `truncatedWittVectorEquiv`. All seven are at the repository's Tau Ceti pin `f98bd9c`, in `TauCeti/RingTheory/WittVector/Big/` (`Frobenius.lean`, `Verschiebung.lean`, `Basic.lean`, `PTypical.lean`). "From Tau Ceti" (line 1376) still says "The dependency pin is `2fd255d…`", and the tree of that commit has no `TauCeti/RingTheory/WittVector/Big/` at all, so a reader who follows the stated pin does not find what §1.10 rests on; nor does the contract list the seven names.

Update the pin sentence to the manifest's commit and add one sentence to "From Tau Ceti" naming the seven declarations with their files. (The Mathlib pin sentence, line 1363, is out of date in the same way: the manifest has `9a422c5…`.)

## C03 — Untouched text: README Layer 1 and `Suggested.lean`, the pinned Tau Ceti now realises the big Witt layer

Not a remark on this change. At the pin, `TauCeti.BigWitt.TruncationSet` and `ghostPolynomial` realise §1.1; `TauCeti.BigWitt.ghost_image` (in `TauCeti/RingTheory/WittVector/Big/Ghost.lean`) realises §1.2; `TauCeti.BigWittVector` with `restrict`, `frobenius`, `verschiebung`, `frobenius_frobenius` and the Teichmüller file realise parts of §§1.3–1.4; `wittVectorEquiv` and `truncatedWittVectorEquiv` realise §1.5. The library's `ghost_image` has the binders and the congruence of the headline `BigWitt.ghost_image` of `Suggested.lean` (line 82), with `multiplicity p n` for `padicValNat p n`. The module docstring's sentence that the big Witt results "need its functorial ring carrier" (lines 33–34) no longer holds at the pin.

In a separate pull request: give these items an *In Tau Ceti:* line each, keeping their statements; drop the `sorry`'d restatement of the ghost-image criterion and its two supporting definitions from `Suggested.lean`; correct the docstring.

## C04 — Untouched text: six supplier gaps remain from `main`

`gap:cyclotomic-contract`, `gap:ordinary-derham`, `gap:prismatic-frobenius`, `gap:pd-presentation`, `gap:dga-bockstein` and `gap:dga-quotient` are still declared (Exact supplier contracts, and the *Needs* and Dependencies lines that name them). This change adds and alters none of them. Each is repaired as this pull request repaired the cohomology-completion one: state it in the supplier its contract names, as a new section at the end of the layer it extends, and cite that section; or state it in this roadmap where it is special to it.

## N01 — §1.10 has two TeX subscripts outside code spans

`P_{S/p}(d)` in the F_p and V_p bullet (line 218) and `Φ_{S′}` at the end of the proof (line 220). Put them in code spans, as the rest of §1.10 does, or write P_(S/p)(d) and Φ_(S′).

## N02 — The rewritten DerivedModuleAlgebra import paragraph keeps a locator no reader can resolve

In "Import §1.10 for unbounded cochain completion …" (line 1382), "wagner lines 3198–3227" names lines of a private text extraction. "Wagner v5 Lemma 4.25 and proof, pp. 64–65", in the same parenthesis, is the locator; drop the line numbers. (The same pattern stands in untouched text throughout the README.)

## Verified sound

The previous review read this same head and had no finding (four small corrections, two format notes); nothing was to be repaired, and the head is unchanged since. Its remarks were rechecked independently and stand as C01–C04, N01, N02.

| Statement | Instances tried | Values computed on each side | Result |
| --- | --- | --- | --- |
| §1.10: P_S(d) a truncation set, s_S(d) ≥ 1, unique n = dp^j | S={1,2,3,4}, p=2; S=∅ | P(1)={1,2,4}, P(3)={1}; 4 = 3+1; ∅: empty index set | holds |
| §1.10 Φ_S bijective, S=∅ | any R | W_∅(R)=0; empty product is the zero ring | holds |
| §1.10 Check 2 | p=5, R=𝔽₅, S={1,5,7} | P(1)={1,5}, P(7)={1}; 5³ = 25·5 = 125 | true |
| §1.10 Check 3 (unit hypothesis) | p=2, S={1,3}, R=ℤ and ℤ_(2) | Φ(x)=(x₁, x₁³+3x₃); (0,1) needs 3x₃=1: no in ℤ, yes in ℤ_(2) | true |
| §1.10 Check 4 (factor n) | p=2, n=3, S={1,3} | V₃(a)=(0,a) ↦ (0, w₃)=(0,3a); component d=1 is 0 since 3∤1 | true |
| Prime-to-p F_n law | n∈J_p, e∈(S/n)∩J_p | F_eF_n=F_(ne); P_(S/n)(e)={p^j: nep^j∈S}=P_S(ne) | holds |
| Prime-to-p V_n law | n∣d; n∤d, c=gcd(d,n) | F_dV_n = nF_(d/n); else cV_(n/c)F_(d/c), n/c>1 prime to p, support misses p-powers | holds |
| F_p, V_p law | d∈(S/p)∩J_p; dp∉S | P_(S/p)(d)={p^j: dp^(j+1)∈S}; F_dV_p=V_pF_d; (S/p)/d=∅ so 0 | holds |
| Restriction law | S={1,2,3,4}, T={1,2}, p=2 | Φ_T(x restricted)=x on {1,2}; Φ_S(x)₁ on {1,2,4} restricted to {1,2}; factor 3 dropped | holds |
| Proof, kernel step | n=dp^j maximal; d′=d, d∤d′, d′=de (e>1) | dV_(p^j)(a); c=gcd(d′,d), d/c>1 so restriction 0; F_e into W_∅=0 | holds; unit d gives bijection on kernels |
| Proof, kernel step, concrete | S={1,2,3}, p=2, n=3 and n=2 | F₃V₃=3; F₁V₃ restricted to {1,2} is 0; F₃V₂=V₂F₃, F₃ into W_∅ | holds |
| Proof, infinite S | limit over finite T⊆S | both sides are limits; each T∩J_p ⊆ S∩J_p consists of units | holds |
| Display "in p-typical lengths" | p=2, R=𝔽₂, S={1,2,3,4} | intended ℤ/8×𝔽₂ (16 elements, exponent 8); literal W_Div(3)×W_Div(1) = 𝔽₂³ | C01 |
| §1.10 against hesselholt Proposition 1.10 (printed p. 12; hesselholt lines 475–482) | hypothesis and map | every k∈I(S) invertible; k-th component restriction∘F_k to (S/k)∩P | same statement; README's route (induction, five lemma) is its own |
| §1.3 (seeded; cited by §1.10) against hesselholt Proposition 1.2 (printed p. 7; line 268) | ring structure, restriction | unique natural ring structure with ghost map a ring map; restriction a ring map | locator correct |
| §9.5 via DerivedModuleAlgebra §1.10, A=ℤ[q], f=h, g=p | M=ℤ[q][0]; N=ℤ[q]/(q²−1), g=2 | (ℤ[q]^∧_h)^∧_p=ℤ_p[[h]]; N torsion {(a,0)} killed by h, N/2=𝔽₂[h]/h² | the three conditions preserved, as the import says |
| Import paragraph, "completions on the right discrete" | N=H^i(M) | N^∧_h p-torsion-free ⇒ bounded p-torsion ⇒ Λ_p discrete | holds |
| Import paragraph against wagner Lemma 4.25 (printed p. 64; wagner lines 3198–3227) | conditions (a)–(c) | same three conditions; degreewise completion; cohomology commutes with h- and (p,h)-completion | locator correct |
| Headlines `BigWitt.ghost_image`, `QWitt.framedGamma_existsUnique` | elaboration | file unchanged by this pull request; both elaborate with `sorry` only | unchanged; C03 |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §9.5 (construction and *Needs*) | DerivedModuleAlgebra §1.10 | yes, at this head, end of its completion layer | yes: degreewise, cohomology, torsion-condition and two-parameter laws; bounds may depend on the degree | read with A=ℤ[q], f=h, g=p |
| Layer 9 Dependencies | DerivedModuleAlgebra §1.10 | yes | yes | as above |
| From TauCetiRoadmap.DerivedModuleAlgebra | DerivedModuleAlgebra §1.10 | yes | yes, including the three bullets (units and naturality; N^∧_f/g ≅ (N/g)^∧_f; no uniform bound) | N02 |
| Scope and ownership | DerivedModuleAlgebra §1.10 | yes | yes | the two DGAInfinity gaps it names are still below |
| §1.10 *Needs* | Tau Ceti, seven `TauCeti.BigWittVector` names | yes at the manifest's pin; absent at the commit the README names | yes: F, V, restriction, their commutation, the two p-typical equivalences | C02 |
| Downstream consumers | RefinedTraceMethodsPartII §§6.2, 7.2 | yes, on main | both name the decomposition (still as a declared gap there) over ℤ_(p)-algebras | §1.10's unit hypothesis is weaker, so covers it |

Downstream use: RefinedTraceMethodsPartII's requested isomorphism `W_S(R) ≅ ∏_{d ∈ S ∩ J_p} W_{s_S(d)}(R)` for a ℤ_(p)-algebra R, 5 clauses: R a ℤ_(p)-algebra → §1.10 unit hypothesis; S a truncation set → §1.1; s_S(d) → §1.10 (same definition, #P_S(d)); commutes with restriction, F_n, V_n up to the unit n → §1.10 restriction and prime-to-p bullets; F_p, V_p to p-typical F, V → §1.10 third bullet with §1.5.

- Change: README only, 28 insertions and 6 deletions; one heading added (§1.10, at the end of Layer 1 before its Examples); no layer or item of the merge-base README removed or retitled; `Suggested.lean` unchanged; the pull request's other changes lie in its nine other roadmap folders only.
- Automatic checks: the two TeX hits are real (N01); six gaps inherited from main (C04); the bare `import Mathlib` is a note only.
- Dependency check: `depcheck: 28 roadmaps, 131 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean` at the pins (Mathlib `9a422c5`, Tau Ceti `f98bd9c`): two `sorry` warnings (lines 82 and 102), nothing else.
- Library declarations opened at the pin: the 7 of §1.10's *Needs* line, `TauCeti.BigWitt.ghost_image`, `TruncationSet`, `frobenius_frobenius`; no prime-to-p decomposition of big Witt rings in `TauCeti/RingTheory/WittVector/Big/`.
- Source locators checked against the text: 3 (hesselholt Propositions 1.2 and 1.10 with Example 1.11; wagner Lemma 4.25). Of the seeded sample, §1.10 is the changed passage and §1.3 is cited by it; §§2.2, 3.2, 3.5–3.7, 5.1–5.4, 8.2a, 9.2, 9.3, 10.2 lie in untouched text the change does not affect.
- Cross-roadmap citations resolved: DerivedModuleAlgebra §1.10 at this head (and its consumer entry for QWittVectors); RefinedTraceMethodsPartII §§6.2, 7.2 and its contract on main. No roadmap on main other than this one states the decomposition.
- Pull request text: "QWittVectors | §1.10 | RefinedTraceMethodsPartII (token kept)", the closing of the cohomology-completion declaration by DerivedModuleAlgebra §1.10, "README files only (10)" and "Every cited roadmap is on `main`" agree with the head.

Overlap check: read HabiroCohomologyFoundations, PrismaticCohomologyPartII, HabiroRings (and RefinedTraceMethodsPartII as consumer); nothing shared: the prime-to-p decomposition is owned here (§1.10), the completion of unbounded complexes by DerivedModuleAlgebra §1.10. No other open pull request changes this folder.

Source independence: 5 passages compared with 2 sources (changed passages only), none shared beyond what the mathematics forces: §1.10's statement, proof and Checks against hesselholt Proposition 1.10, its proof and Example 1.11 (different route, different examples); the DerivedModuleAlgebra import paragraph and the §9.5 sentence against wagner Lemmas 4.24–4.25. Largest share of locators: wagner. No layer added, removed or reordered, so the arrangement was not compared.

Research link: The roadmap builds Wagner's q-Witt vectors and q-Hodge complexes (Wagner 2024, 2025), after Scholze's canonical q-deformations (2016) and Bhatt–Scholze (2019). The new §1.10 is Hesselholt's decomposition (The big de Rham–Witt complex, Proposition 1.10), used by RefinedTraceMethodsPartII for K-theory of cusps and truncated polynomial algebras. Rests on the README's sources and on hesselholt.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
