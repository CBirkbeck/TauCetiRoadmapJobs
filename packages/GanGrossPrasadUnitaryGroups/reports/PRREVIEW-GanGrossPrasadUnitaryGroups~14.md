# Review of GanGrossPrasadUnitaryGroups (pull request #4856 at dcd4f41)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 114 changed lines since `6efc72c`. Checked: the repairs of the previous review's finding and corrections, the germ–Whittaker assertion now stated in §3.11a with its route and Needs line, the source locators added to §§2.7a and 3.11a, the rewritten consumer entry, and the description against this head. The previous finding is repaired and no finding remains: accepted, with one small correction and one format note, both in untouched text and neither blocking, and one question for the author. One point is left for the human reviewers.

## C01 — Untouched text: the closing sentence of §2.7 still points to a "microlocal G8 obligation"

A reader who looks for "G8" in the consuming roadmap finds nothing. The last sentence of §2.7 (`TauCetiRoadmap/GanGrossPrasadUnitaryGroups/README.md`, line 410) reads "the unitary portion of the microlocal G8 obligation"; the README of QuantitativeOrbitMethodAndMicrolocalAnalysisOnLieGroups at this head contains no "G8" (0 occurrences). This pull request removed the same label from the consumer entry but does not touch this sentence. For a separate pull request: write "the unitary Ξ-integrability used by QuantitativeOrbitMethodAndMicrolocalAnalysisOnLieGroups".

## N01 — Untouched text: 224 locators still end with a line number of a private text extraction

This head removed the twelve in the lines the change rewrites; the 224 that remain (for example "bp-arch §1.8, pp. 40–41, bp-arch line 1557–1568" in §3.3a) are in text the pull request does not touch. The theorem and printed page are enough.

## Questions for the author

- §3.11a states the germ–Whittaker equality for "every residue characteristic", and its route says "follow Rodier's argument". bp-arch Proposition 4.8.1(i) attributes the p-adic case to Rodier (split groups) and to Mœglin–Waldspurger. As I recall, Mœglin–Waldspurger assume odd residual characteristic, and Rodier's paper has a restriction of its own; I could not open either text (neither is in the manifest), nor confirm the later reference for p=2. For GL_n the argument seems to go through with the congruence subgroups 1+ϖ^j M_n(O_E) in place of exponentials of lattices (the pairing ψ(ϖ^(−2j)tr(Y(x−1))) is a character there, since (x−1)(y−1)∈ϖ^(2j)M_n(O_E)). Is that the intended route at p=2? If so, a clause saying it would spare an implementer the search.

## Previous review

- R01 (the route of §3.11a took c_θ(1)=1 from a fact no target stated): repaired. §3.11a now states it as part of its target, "the germ coefficient c_(θ_σ)(1) of 3.3a at the identity equals the dimension of the space of Whittaker functionals of σ … hence equals 1 (bp-arch Proposition 4.8.1(i), p. 115)", with a route and with SR.2.3, AL.3.1.1 and gl-tempered-genericity on the Needs line; the field-case route now cites "the germ assertion".
- C01 (no locators in §§2.7a and 3.11a): repaired. §2.7a cites bp-arch Lemma 6.5.1(i), p. 154, bp-arch (6.5.1), p. 155 and bp-unitary-tempered Lemme 12.0.5, p. 66; §3.11a cites bp-arch Corollary 7.6.1(i), p. 204 and bp-unitary-tempered Proposition 15.2.1, p. 93. All five read at their locators.
- C02 ("G8" and §7.4 in the consumer entry): repaired in the entry ("factorization §4.2, the split Whittaker identity §5.1a and the local relative characters §6.2"); the same label in the untouched sentence of §2.7 is C01 above.
- C03 (the description did not name #4352): repaired; the description's last note names it and the line.
- N01: repaired in the changed lines (12 removed); the rest is N01 above.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §3.11a germ assertion: c_(θ_σ)(1) = dim Wh(σ) = 1, σ tempered of L_GL | GL₁(E); GL₂ Steinberg; GL₂ unitary principal series; trivial L_GL (P=U(W)) | GL₁: orbit {0}, c=θ(1)=1, Wh dim 1. Steinberg: 1 and 1. Principal series: ½·2=1 and 1. Trivial group: 1 and 1 | True; equals bp-arch Prop. 4.8.1(i), p. 115 | none |
| Same, why "tempered" is harmless and what it excludes | trivial representation of GL₂ (not tempered) | c=½·lim D^(1/2)=0, Wh dim 0: Rodier's equality still holds, "hence 1" fails; excluded by temperedness | Consistent with the §3.3a Checks | none |
| §3.11a: one regular nilpotent orbit in Lie(L_GL) | gl₂(E): e=[[0,1],[0,0]], diag(a,1)e diag(a,1)⁻¹=a·e; contrast sl₂ | GL₂(E): all a·e conjugate, 1 orbit; SL₂: orbits indexed by E^×/E^×², so c_θ averages there; product of GL factors: 1 | True; makes c_θ(1) the single coefficient | none |
| Rodier route, GL₁ and limit shape | K_j=1+ϖ^jO_E, χ_j trivial; GL₂: χ_j(x)=ψ(ϖ^(−2j)tr(Y(x−1))) | GL₁: fixed line of a character, dim 1 = c. GL₂: (x−1)(y−1)∈ϖ^(2j)M₂(O), so χ_j multiplicative; only orbits through Y contribute | Route sound for GL_n; p=2 attribution is the question | Question |
| §3.11a field case = m(π,τ₀), new locators | bp-arch Cor. 7.6.1(i); thesis Prop. 15.2.1 | bp-arch line 7789–7790: m(π)=m(σ̃) for irreducible σ, π=i_Q^G(σ); thesis line 4608: m(π,σ)=m(π,σ̃), σ=i(σ₊⊗σ̃), tempered σ₊ | Sources state it; both allow tempered inducing data | none |
| §2.7a locator and the remark "\|h\|^η≤Ce^(εσ(h))" | bp-arch Lemma 6.5.1(i); H=GL₁, R(t)=t | bp-arch line 5726–5730: ∫_(H₀)Ξ^(G₀)e^(εσ)<∞, G₀=U(W)×U(V₀); \|t\|^η=e^(ησ(t)), so η≤ε suffices | True | none |
| §2.7a route parenthesis on negativity | bp-arch (6.5.1); thesis Lemme 12.0.5 | (6.5.1): Ξ^(G₀)≪(Ξ^(H₀))²e^(−ε′σ), i.e. Ξ^(U(V₀))≪Ξ^(U(W))e^(−ε′σ) after dividing by Ξ^(U(W)); thesis line 3242 says the same | Agrees with the README's form | none |
| Consumer entry (line 1443) | consumer's README at this head | cites §§2.6, 2.7, 2.7a, 3.3, 3.11a, 4.2, 5.1a, 6.2; "G8": 0; §7.4: 0 | Entry now matches | C01 for line 410 |
| Description against this folder | two new units; one supplier added; #4352 | §§2.7a, 3.11a listed; SmoothRepresentationsOfLocalGroupsPartII named; tempered-local-regularity said to stay; #4352 named with the line | Accurate | none |

- Downstream use: QuantitativeOrbitMethodAndMicrolocalAnalysisOnLieGroups, unitary half of its induced-multiplicity contracts, 3 clauses: p-adic adjacent pair → §3.11a; dim Hom ≤ 1 for the full tempered induction → §3.11a (germ assertion now a target inside it); independence of λ → §3.11a. Its polynomial-tail request, 4 clauses → §2.7a, as in the previous review (statement unchanged, locators added).
- Source locators checked against the text: 6 (bp-arch Prop. 4.8.1(i) p. 115, Lemma 6.5.1(i) p. 154, (6.5.1) p. 155, Cor. 7.6.1(i) p. 204; bp-unitary-tempered Lemme 12.0.5 p. 66, Prop. 15.2.1 p. 93), each with its printed page read from the page's own foot. Of the seeded sample, only §3.3a is affected by the change (it supplies c_θ); its Whittaker locator was read. The other sampled targets lie in untouched, unaffected text.
- Library declarations opened: 0 (the change names none; `Suggested.lean` declares nothing).
- Cross-roadmap citations resolved: 5. AutomorphicLFunctionsAndLocalFactors AL.3.1.1 (uniqueness for irreducible admissible representations of GL_n over a nonarchimedean field), SmoothRepresentationsOfLocalGroups SR.2.3 and SR.3.3 on main, SmoothRepresentationsOfLocalGroupsPartII §3.7, and the consumer's citations of §§2.7a and 3.11a.
- Automatic checks: all passed; the bare `import Mathlib` is a note about form only. `lake env lean` on `Suggested.lean`: exit 0, no diagnostic. Dependency check: `depcheck: 48 roadmaps, 187 edges, 0 problem(s)`; no UPWARD, CYCLE or moved line.
- Revision record: 83 layer and section headings at the merge base, 86 at this head; 0 removed, 3 added (§2.7a, §3.11a, one supplier subsection); no id changes subject. The pull request changes 37 README files, all in the roadmap folders it names; nothing else.
- Overlap check: read AutomorphicSpectralTheoryPartII, TwistedAutomorphicDescents, AutomorphicLFunctionsAndLocalFactorsPartII; nothing shared. One other open pull request (#4352) changes this README on the consumer entry; the description states it and the order. No cited id is dropped.
- Source independence: changed passages only. 8 passages compared with 2 sources (bp-arch, bp-unitary-tempered): none shared; the germ route is a description of the method in the roadmap's words, and bp-arch gives no proof to follow there. Largest share ggp, about 54 of 236 locators, not recounted. Arrangement not compared: no layer added, removed or reordered.
- Research link: §§2.7a and 3.11a are Beuzart-Plessis's Ξ-integrability lemma (2015, Lemma 6.5.1) and induction invariance of Bessel multiplicities (2012, Prop. 15.2.1; 2015, Cor. 7.6.1), with Rodier's germ–Whittaker theorem; the roadmap plans the unitary GGP programme (GGP 2009; AGRS 2007; Harris 2012; BPLZZ 2019; BPCZ 2020). Rests on README sources and texts read.

## Not verifiable

- Rodier's paper and Mœglin–Waldspurger's paper, which bp-arch cites for Proposition 4.8.1(i), are not in the manifest and were not read; the README cites bp-arch only. Their residual-characteristic hypotheses are the question above.
- xue-bessel is waived; no changed passage cites it.

## Source issues

- none

## For the human reviewers

- **Not tested.** `TauCetiRoadmap/GanGrossPrasadUnitaryGroups/Suggested.lean` states no declaration, so the build tests no mathematics of this roadmap (unchanged by this pull request).
