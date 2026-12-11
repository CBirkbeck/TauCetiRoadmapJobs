# Review of GanGrossPrasadUnitaryGroups (pull request #4856 at 055b6d5)

**Verdict:** accepted

**Summary.** An incremental re-review of the 60 lines changed since `1b8ac42`: seven supplier contracts become citations of sections this pull request adds to AutomorphicSpectralTheory, SmoothRepresentationsOfLocalGroups and AutomorphicLFunctionsAndLocalFactors, and the "G8" label of §2.7 is replaced. Each cited section exists at this head and states what the citing sections use, with matching conventions; no finding. Accepted, with three small corrections (one in the pull request's description, which counts seven of the eleven contracts this roadmap turns into citations) and one format note, none blocking; one point is left for the human reviewers.

## C01 — The description counts seven of the eleven contracts of this roadmap that become citations

A reader who compares the description with `main` cannot account for four contracts. The description says "In GanGrossPrasadUnitaryGroups, seven contracts become citations of new sections: … Its other 23 contracts stay declared." The README on `main` declares 34 contracts and this head 23, so eleven become citations. The four the sentence leaves out are archimedean-globalization, archimedean-generic-induction and archimedean-seminorms, which become citations of AutomorphicFormsOnReductiveGroups §§2.23, 2.11 and 2.24, and local-rankin-selberg, which becomes a citation of AutomorphicLFunctionsAndLocalFactors AL.3.8.3 (all four sections are in the description's own table of new units).

Text that would be right: "In GanGrossPrasadUnitaryGroups, eleven contracts become citations of new sections: archimedean-globalization, archimedean-generic-induction and archimedean-seminorms of AutomorphicFormsOnReductiveGroups §§2.23, 2.11 and 2.24; local-rankin-selberg of AutomorphicLFunctionsAndLocalFactors AL.3.8.3; local-smoothing-trace of …" (the rest as it stands), ending "Its other 23 contracts stay declared."

## C02 — The supplier contract for the smoothing trace drops the admissibility that AutomorphicSpectralTheory §0.52 assumes at finite places

The contract paragraph for §0.52 (`TauCetiRoadmap/GanGrossPrasadUnitaryGroups/README.md`, line 1546) reads "for an irreducible unitary σ of a reductive group over a characteristic-zero local field … σ(f) is a trace-class smooth endomorphism". §0.52 at this head states this, at a finite place, under the assumption that the smooth vectors of σ are admissible (its standing hypotheses say so, and its last Check shows that the trace-class assertion fails without admissibility). The use in §6.2 is covered, since the representations of this roadmap are admissible at finite places by its conventions, so nothing stated here is affected; the paragraph only attributes to the supplier more than it states. Add "with admissible smooth vectors at finite places" after "irreducible unitary σ", as the pull request's description already does.

## C03 — Twenty-three supplier contracts of this roadmap stay as declared gaps

This pull request turns eleven of the roadmap's 34 gap declarations into citations and leaves 23 as they are on `main`, each a "must provide" paragraph in the supplier contracts (for example local-categories, local-bernstein, enhanced-packets, automorphic-spectrum, the five relative-comparison contracts). They are inherited, so they do not block. The repair is the same as for the eleven: state each in its supplier as a new section at the end of the layer whose subject it is, and cite it; or state it here when it is special to this roadmap.

## N01 — 215 locators still end with a line number of a private text extraction

For example "harris, Proposition 2.1 and proof, pp. 5–8; harris line 230–250" in §2.7. A reader holding the paper cannot use the line number; the theorem and printed page are enough. The seven contract paragraphs rewritten in this change no longer carry any.

## Previous findings

- The report on `1b8ac42` had no finding (no R-numbered remark), so there is none to account for.
- Its C01 (the "G8" label in §2.7) — repaired: line 410 reads "the unitary Ξ-integrability used by QuantitativeOrbitMethodAndMicrolocalAnalysisOnLieGroups"; the README has 0 occurrences of "G8".
- Its C02 (thirty declared gaps) — partly repaired: seven more became citations, 23 remain. Written again as C03.
- Its N01 (extraction line numbers in locators) — not repaired: 215 remain. Written again as N01.
- Its question on the residue-characteristic hypotheses behind bp-arch Proposition 4.8.1(i) stands as asked; the text of §3.11a is unchanged.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §6.2 trace identity against AutomorphicSpectralTheory §0.52 (inner-product conventions) | rank-one `T_(x,y)`; `G=GL₁`, σ=χ | §0.52: `T_{x,y}(z)=⟪y,z⟫x`, conjugate-first, `tr(π(g)T_{x,y})=⟪y,π(g)x⟫`; here `B(z,y)x`, linear-first, `B(σ(g)x,y)`: equal. GL₁: `χ(g)c` both sides | Agree | none |
| §§5.1a, 5.3 Fourier identity against AL.3.1.4 | k=1; k=2, t=diag(t₁,t₂) | k=1: `ϑ(W,W′)=W(1)conj(W′(1))` both sides. k=2: `F(x)=∫ψ(ax)W(a)conj W′(a)da/abs(a)`, inversion gives `abs(t₁/t₂)⁻¹W(t)conj W′(t)=δ_B(t)⁻¹W(t)conj W′(t)` | Agree; zhang-period (4.33) has the same `δ⁻¹` | none |
| Unramified value `ϑ_k(W,W)=vol(GL_k(O))L(1,π×π^∨)` (contract and AL.3.1.4) | k=1, χ unramified | `vol(O^×)=1−q⁻¹`, `L(1,χ×χ⁻¹)=(1−q⁻¹)⁻¹`, product 1 = `abs(W(1))²` | Agree | none |
| §§2.7, 2.7a integrand bound from AutomorphicSpectralTheory §2.26 | exponent in Cartan coordinates | `Ξ_G≪e^(−ρ_G(X⁺))ℓ^d`, `Ξ_H≪e^(−ρ_H(X))ℓ^d`, density `≪δ_H⁻¹=e^(2ρ_H(X))`: product `e^(ρ_H(X)−ρ_G(X⁺))` times a polynomial, as §2.7a writes | Agree | none |
| §3.10 non-example against SR.5.4 | k=3, pairwise distinct unitary characters | SR.5.4: `dim π_U=k!=6`, `dim Hom_U(π,1)=6`, Whittaker line 1; Check of §3.10: 6 and 1 | Agree | none |
| §2.4 against SR.5.5 | k=r+1≥2, τ supercuspidal of `GL_k(E)`, E a field; n=1 | SR.5.5: `τ` restricted to `P_n` is `c-Ind_{U_n}^{P_n}ψ`, unnormalised, F nonarchimedean of characteristic zero; n=1 gives ℂ. ggp p. 63 states the same restriction | Covers the use | none |
| §§3.3, 3.5, 6.3a against AutomorphicSpectralTheory §2.27 | clauses used | Inversion with `μ(π)=d(σ)μ_M(σ)`, matricial Paley–Wiener, independence of tempered characters, elliptic decomposition; all local fields of characteristic zero | Covers both former contracts (nonarchimedean and real) | none |
| Description: "seven contracts become citations … Its other 23 contracts stay declared" | gap slugs on `main` and at head | `main` 34, head 23; 11 dropped: the 7 named and archimedean-globalization, archimedean-generic-induction, archimedean-seminorms, local-rankin-selberg | Four left out | C01 |
| Description: "82 new units in 23 supplier roadmaps"; title "95" | rows of its table; its own counts | 23 rows, units sum to 82; 88 citations + 7 closed by consumers = 95 | Consistent | none |
| Description: closing sentence of §2.7; consumer entry "drops upper-semicontinuity" | line 410 and the downstream entry on `main` and at head | as described; the entry at head lists §§2.6, 2.7, 2.7a, 3.3, 3.11a, 4.2, 5.1a, 6.2 | Accurate | none |

The rows for the roadmap's other statements stand as in the previous review, of `1b8ac42`: no statement changed (the diff changes *Needs:* lines, dependency lines, route sentences naming the supplier, and contract paragraphs).

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §2.4 (route, Needs), Layer 2 dependencies | SmoothRepresentationsOfLocalGroups §SR.5.5 | yes, at this head | yes | mirabolic restriction of cuspidal representations, characteristic zero |
| §3.10 (Needs), Layer 3 dependencies | SmoothRepresentationsOfLocalGroups §SR.5.4 | yes, at this head | yes | unitary principal series: `k!` coinvariants, Whittaker line |
| §§2.7, 2.7a, 3.2a, 3.3, 3.3a, 3.5 (Needs), Layers 2–3 dependencies | AutomorphicSpectralTheory §2.26 | yes, at this head | yes | Ξ estimates, uniform tempered bound, Cartan density (stated in its route sentence) |
| §§3.3, 3.5, 6.3a (Needs), Layers 3 and 6 dependencies | AutomorphicSpectralTheory §2.27 | yes, at this head | yes | Plancherel inversion, character independence, elliptic decomposition |
| §6.2 (route, API, Needs), Layer 6 dependencies | AutomorphicSpectralTheory §0.52 | yes, at this head | yes | admissibility at finite places assumed there (C02) |
| §§5.1a, 5.3 (Needs), Layer 5 dependencies | AutomorphicLFunctionsAndLocalFactors AL.3.1.4 | yes, at this head | yes | pairing, unramified value, Fourier identity for tempered π |

- Source locators checked against the text: 7, those of the rewritten contract paragraphs (ggp §15, pp. 62–63, ggp line 2217; bp-arch §§1.5, 2.2, 2.6 pp. 58–60, 2.7 pp. 61–63, bp-arch line 2224 and 2334; bp-arch §7.2, pp. 180–181, bp-arch line 6775–6800; zhang-period (3.2), pp. 13–14, and Lemma 4.9, pp. 30–31, zhang-period line 672 and 1523). Of the seeded sample, §§3.10, 5.1a, 6.2 and 6.3a fall in changed lines (their *Needs:* lines and, in §6.2, the route); the other sampled targets are untouched.
- Library declarations opened: 0; `Suggested.lean` declares nothing and did not change.
- Cross-roadmap citations resolved: 6 sections (table above), each also read for hypotheses; SmoothRepresentationsOfLocalGroups names this roadmap as a consumer of SR.5.4 and SR.5.5.
- Automatic checks: all passed; the bare `import Mathlib` is a note about form only. `lake env lean` on `Suggested.lean`: exit 0, no diagnostic. Dependency check: `depcheck: 28 roadmaps, 133 edges, 0 problem(s)`; no UPWARD, CYCLE or moved line.
- Revision record: against the merge base 0 headings removed, 3 added; no layer removed, retitled or added; 0 Lean declarations changed. The removed slugs occur nowhere in the README (0 occurrences each of the seven).
- No file outside `TauCetiRoadmap/` changes; the other folders the pull request changes are its own and have their own reviews.
- Overlap check: read AutomorphicSpectralTheoryPartII, TwistedAutomorphicDescents, AutomorphicLFunctionsAndLocalFactorsPartII; nothing shared. One other open pull request (#4352) changes this README, on the downstream-consumers entry, and the description states the conflict and its resolution; no cited id is dropped. The five ids this pull request adds to suppliers that other open pull requests add too are cited nowhere in this README (0 occurrences): the second to merge renumbers its addition and its citations, and nothing here follows.
- Source independence: changed passages only; 6 passages (the rewritten contract paragraphs) compared with 3 sources (ggp, bp-arch, zhang-period), none shared; largest share ggp, about 54 of 236 locators, not recounted. Arrangement not compared: no layer added, removed or reordered.
- Research link: §§2.7a and 3.11a are Beuzart-Plessis's Ξ-integrability lemma (2015, Lemma 6.5.1) and induction invariance of Bessel multiplicities (2012, Prop. 15.2.1; 2015, Cor. 7.6.1), with Rodier's germ–Whittaker theorem; the roadmap plans the unitary GGP programme (GGP 2009; AGRS 2007; Harris 2012; BPLZZ 2019; BPCZ 2020). Rests on README sources and texts read.

## Not verifiable

- Rodier's paper and Mœglin–Waldspurger's paper, which bp-arch cites for Proposition 4.8.1(i), are not in the manifest and were not read; the README cites bp-arch only.
- xue-bessel is waived; no changed passage cites it.

## Source issues

- none

## For the human reviewers

- **Not tested.** `TauCetiRoadmap/GanGrossPrasadUnitaryGroups/Suggested.lean` states no declaration, so the build tests no mathematics of this roadmap (unchanged by this pull request).
