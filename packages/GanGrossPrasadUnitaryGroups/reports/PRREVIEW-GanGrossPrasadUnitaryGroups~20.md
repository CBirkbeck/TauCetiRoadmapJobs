# Review of GanGrossPrasadUnitaryGroups (pull request #4856 at a2703e5)

**Verdict:** needs changes

**Summary.** An incremental re-review of the 150 lines changed since `6844336`: the last 22 declared supplier contracts became citations, and each cited section was read at this head. Three citations claim more than the cited section states: the epsilon identities of §§3.1–3.2 are not in AutomorphicLFunctionsAndLocalFactors AL.4.2.5, the unit-test fundamental lemma is cited in every residue characteristic while EndoscopicTransferAndUnitaryTraceComparison §4.13 states the group form only in odd residue characteristic, and the theta-lift sign of §3.8 is the opposite of the one in MetaplecticAutomorphicForms §3.47. There are also one small correction and one format note, neither blocking, and one question for the author; one point is left for the human reviewers.

## R01 (P2) — The epsilon identities that §§3.1 and 3.2 use are not stated in AL.4.2.5, the section now cited for them

The supplier contract for AutomorphicLFunctionsAndLocalFactors (line 1590) says AL.4.2.5 gives "the central epsilon identities for conjugate-orthogonal parameters, duality and scaling laws", and the *Needs:* lines of §§3.1, 3.2, 3.11a, 4.3, 5.1, 5.3 and 6.5 cite it as "signed Asai factors and epsilon identities". The route of §3.1 (line 452) rests on "the conjugate-orthogonal sign identity", ε(1/2,M,ψ_E)=1 for conjugate-orthogonal M and ψ_E trivial on F, and §3.2 on the change-of-additive-character law. An implementer who opens AL.4.2.5 finds none of this, so the well-definedness of the epsilon character has no supplier.

AL.4.2.5 at this head (`TauCetiRoadmap/AutomorphicLFunctionsAndLocalFactors/README.md`, line 2406) states two things: the sum, tensor and dual laws of the signed Asai representations, and the identification of the adjoint representation with `As^{(−1)^m}`. Its text, Checks and *Needs:* line contain no epsilon factor. The identity is not automatic: over ℂ/ℝ with ψ_ℂ(z)=exp(2π(z−z̄)), ε(1/2,χ_κ,ψ_ℂ)=(−i)^κ·i^|κ| is 1 for κ=±2 (conjugate-orthogonal) but sgn κ for κ=±1 (conjugate-symplectic). No other roadmap at this head states the conjugate-orthogonal identity; ArtinRepresentations §2.4 (on main) has the duality law W(ρ,ψ)W(ρ^∨,ψ)=det ρ(−1) and the character-scaling law for local constants, and its §6.2 has the orthogonal Fröhlich–Queyrut theorem only.

Smallest repair: state the conjugate-orthogonal identity as a statement of §3.1 itself (ggp Proposition 5.2(2), with its hypothesis that ψ_E is trivial on F), or add it to AL.4.2.5 in this pull request; cite the section that owns multiplicativity, duality and scaling of epsilon factors of Weil–Deligne and archimedean Weil representations (ArtinRepresentations §2.4 at finite places if its generality covers the use; AL.1.3 at ℂ/ℝ); and change the label "and epsilon identities" on the seven *Needs:* lines and in the contract sentence to match.

## R02 (P2) — The unit-test fundamental lemma is cited "in every residue characteristic", but §4.13 states the group form only for odd residue characteristic

The contract (line 1570) consumes EndoscopicTransferAndUnitaryTraceComparison §4.13 "for the unit-test matching at unramified places of every residue characteristic", and §6.4 (line 1285) takes "finite S containing infinite and all bad places" with the hyperspecial unit test at every inert place outside S. For F=ℚ, E=ℚ(√−3), the place 2 is inert and unramified, so nothing in §6.4 puts it in S, and the comparison then uses the unit test of G′(ℤ₂).

§4.13 at this head (line 2083 of that README) proves the Lie-algebra form in every residue characteristic and says in its hypotheses: "the group form for unramified `E/F` assumes odd residue characteristic, the infinitesimal form does not". Its §6.31, which §6.4 also cites, requires that S "contains the places above 2" for this reason. bp-fundamental Theorem 1 (p. 3; bp-fundamental line 99) is the Lie-algebra statement; the group version is referred there to Yun's §2.6.

Smallest repair: in the contract sentence say that the group form is consumed at unramified places of odd residue characteristic (and the infinitesimal form in every one); in §6.4 and §6.5 (lines 1285 and 1309) let S contain the places above 2, as §6.31 does. Since S is chosen, no conclusion of Layer 7 changes. The sentence of §6.3a that smooth transfer "does not depend on the finite set outside which the components are hyperspecial units" (line 1263) then holds for sets containing the dyadic places.

## R03 (P2) — The equal-rank theta sign in §3.8 uses conj(ψ_C), the opposite of the section it now cites

§3.8 (line 694) reads the equal-rank target signature from θη(e_i)=ε(φ_iχ_A⁻¹,conj(ψ_C))η(e_i), "selected by real-small-theta", with ψ_C(z)=exp(2π(z−conj(z))). Real-small-theta is now MetaplecticAutomorphicForms §3.47, which states `η′(a_i) = ε(1/2, φ_i ⊗ χ_V^{−1}, ψ_ℂ)η(a_i)` for the same ψ_ℂ, unconjugated, and whose third Check says the conjugate character gives the opposite sign. Before this change the formula was this roadmap's own request; now it contradicts its supplier.

The two differ at every generator. In equal rank n, φ_i=χ_κ with κ≡n−1 mod 2 and χ_A=μ^n, so φ_iχ_A⁻¹=χ_(κ−n) has odd exponent k, and ε(1/2,χ_k,ψ_ℂ)=(−i)^k·i^|k|=sgn k, while for conj(ψ_ℂ) it is i^k·i^|k|=−sgn k (k=1: +1 against −1). Every θη(e_i) is therefore reversed, and by the signature count p′=t+#{i:θη(e_i)=(−1)^(i−1)} that §3.8 takes from the same section, so is the selected signature.

Smallest repair: replace conj(ψ_C) by ψ_C in that formula, as §3.47 has it.

## C01 — Three sentences of the supplier contracts still speak of requests

After the change nothing is requested, but the Mathlib contract says "The requested arbitrary-form group must agree with it on the identity Gram matrix" (line 1472; the group is now ReductiveGroupsPartII §RG2.0a.4, which states that agreement), and the EndoscopicTransferAndUnitaryTraceComparison contract says "The following supplements require the additional mathematics before the unconditional local and all-number-field endpoints here can be proved" (line 1554; what follows are citations of §§11.5, 11.6, 4.12–4.16, 6.31 and 11.15). The opening paragraph of the contracts (line 1465) likewise says a cited section "must be proved before a dependent target is implemented". Naming the sections in the first two, as the neighbouring paragraphs do, would make them read as the rest.

## N01 — About 180 locators still end with a line number of a private text extraction

For example "bplzz Lemma 4.9, pp. 35–36, bplzz line 1710–1771" in §6.3a. A reader holding the paper cannot use the line number; the theorem and printed page are enough. The change removed those inside the former contract paragraphs.

## Questions for the author

- In the third comparison of §3.8 (line 702) the equal-rank criterion is written with conj((ψ₀)_C). Is the conjugation there intended (xue-real Proposition 3.6), or is it the same slip as in R03? The extraction of xue-real loses overbars, so the character in Proposition 3.6 could not be read.

## Previous findings

- The report on `6844336` had no finding (no R-numbered remark), so there is none to account for.
- Its C01 (22 declared supplier contracts) — repaired: the README contains no "must provide" paragraph and no gap label at this head; three of the citations that replace them are R01–R03, and residual wording is C01.
- Its N01 (extraction line numbers) — not repaired: about 180 remain. Written again as N01.
- The earlier question on the residue-characteristic hypotheses behind bp-arch Proposition 4.8.1(i) stands as asked; §3.11a changed only in its *Needs:* line.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §3.1 route: conjugate-orthogonal sign identity, cited to AL.4.2.5 | ℂ/ℝ, χ_κ, ψ_ℂ=exp(2π(z−z̄)), κ=±2, ±1 | κ=2: (−i)²·i²=1; κ=−2: 1; κ=1: +1; κ=−1: −1. AL.4.2.5 contains no ε | Identity true for even κ only; not in the cited section | R01 |
| §6.4 with §4.13 | F=ℚ, E=ℚ(√−3), v=2 | 2 inert, unramified (disc −3); not a "bad place"; §4.13 group form: odd residue characteristic only; §6.31 needs S∋2 | Citation claims more than stated | R02 |
| §3.8 equal-rank sign against MetaplecticAutomorphicForms §3.47 | k=κ−n odd, k=1, −1 | ψ_ℂ: k=1: (−i)·i=+1; k=−1: (−i)⁻¹·i=−1. conj(ψ_ℂ): k=1: i·i=−1; k=−1: i⁻¹·i=+1 | Opposite signs at every generator | R03 |
| Contract: Hom_H(π⊗ρ,ν)≃Hom_H(π,ρ^∨⊗ν) from SR.0.4 (1) | B(hx,hy)=ν(h)B(x,y), action ν⁻¹(h)ρ(h) on y | B(hx,ν⁻¹(h)hy)=ν⁻¹(h)ν(h)B(x,y)=B(x,y); dual of ρ⊗ν⁻¹ is ρ^∨⊗ν | Agree | none |
| Contract: Ind_unnorm(ρ)=i_P(δ_P^(−1/2)ρ) from SR.2.2 | i_Pσ=Ind(δ_P^(1/2)⊗σ) | δ_P^(1/2)·δ_P^(−1/2)ρ=ρ, so i_P(δ_P^(−1/2)ρ)=Ind_P^G ρ=I_P(ρ) | Agree | none |
| Contract: AL.4.2.6 for regularity at the edge | m=1, μ conjugate-orthogonal; nontempered μ·abs^(±β) | L_F(s,μ,As⁻)=L_F(s,η), finite nonzero at 1; nontempered: pole at s=2β>0 | Agree, boundedness needed | none |
| Contract: AdelicAlgebraicGroups §2.9 against `GGP.8` factor | U(V) of rank n+1 | M=⊕_(i≤n+1)η^i(1−i), Δ_v=∏_(i=1..n+1)L_v(i,η^i), the product in §7.4 | Agree | none |
| Contract: EndoscopicTransferAndUnitaryTraceComparison §11.6 pole sign | rank N=m | sign (−1)^(N−1) there, (−1)^(m+1) in §6.4: same parity; S_ψ=(ℤ/2)^r, so 2^(−r_total) for two ranks | Agree | none |
| Description: "all 34 contracts become citations and the roadmap declares no supplier gap" | "must provide" and gap labels at merge base, at `6844336`, at head | 34, 22, 0 | Agree | none |

The rows for the roadmap's other statements stand as in the previous review, of `6844336`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §§1.1, 1.3, 3.4 | ReductiveGroupsPartII §RG2.0a.4 | yes | yes | complements, hyperbolic bases, Witt, U(h), split case, Gram comparison, pure inner forms |
| §§2.1–2.4, 3.3, 3.10–3.11a, 5.1a, 5.2 | SmoothRepresentationsOfLocalGroups §SR.0.4, §SR.2.2 | yes (on main) | yes | the tensor–Hom and normalization comparisons are derived in the contract |
| §2.4 | SmoothRepresentationsOfLocalGroups §SR.3.5 | yes | yes | (1)–(3), split E and every residue characteristic |
| §5.3 | SmoothRepresentationsOfLocalGroups §SR.4.6 | yes | yes | spherical coefficients, volumes, W°(1)=1, p=2 |
| §§3.1, 3.2, 3.6–3.10, 4.3 | EndoscopicTransferAndUnitaryTraceComparison §11.5 | yes | yes | (a)–(f); conditional on its §11.0d, which the contract retains |
| §§4.3, 4.4, 5.1, 6.4, 6.5, 7.1, 7.3, 7.4 | same, §11.6 | yes | yes | conditional on §11.0e |
| §3.6 | same, §4.12 | yes | yes | |
| §§6.3a, 6.4 | same, §4.13 | yes | no | group form only in odd residue characteristic: R02 |
| §§6.3a, 6.4 | same, §4.15 | yes | yes | |
| §§6.3a, 6.4, 6.5 | same, §4.16 | yes | yes | |
| §6.4 | same, §6.31 | yes | yes | its S contains the places above 2 |
| §§6.3a, 6.5 | same, §11.15 | yes | yes | |
| §§3.1, 3.2, 3.11a, 4.3, 5.1, 5.3, 6.5 | AutomorphicLFunctionsAndLocalFactors AL.4.2.5 | yes | no | Asai laws and adjoint identification only; no epsilon identity: R01 |
| §§5.1, 5.1a, 5.3 | same, AL.4.2.6 | yes | yes | |
| §§4.4, 5.1, 6.1, 6.1a, 7.2 | same, AL.5.3.3 | yes | yes | |
| §§6.1, 6.1a | same, AL.5.1.3 | yes | yes | |
| §3.8 | MetaplecticAutomorphicForms §3.46 | yes | yes | ψ(x)=exp(−2πix), n′=n or n+1 |
| §3.8 | MetaplecticAutomorphicForms §3.47 | yes | no | states the sign with ψ_ℂ, §3.8 uses conj(ψ_C): R03 |
| §§4.1, 5.4, 5.5, 6.1, 6.1a, 6.2a, 6.4, 7.3, 7.4 | AdelicAlgebraicGroups §2.9 | yes | yes | |
| §§4.1, 4.2, 5.3, 6.1 | AutomorphicFormsOnReductiveGroups §4.8 | yes | yes | (1)–(3) |
| §§6.1, 6.1a, 6.2, 6.2a, 6.3 | AutomorphicSpectralTheoryPartII §§2.15a, 3.1, 3.3–3.4, 3.8–3.10 | yes (on main) | yes | |
| §§6.3a, 6.4 | AutomorphicSpectralTheoryPartII §§0.5, 0.11, 4.3, 5.3, 5.8 | yes (§§0.11, 5.8 new) | yes | |

- Source locators checked against the text: 3 (bp-fundamental Theorem 1, p. 3; bpcz §10.1.3 and Proposition 10.1.6.1 with Remark 10.1.6.2, p. 88). The seeded sample falls in passages whose only change is a *Needs:* line; those citations are the rows above.
- Library declarations opened: 0; `Suggested.lean` declares nothing and did not change.
- Cross-roadmap citations resolved at this head: 22 rows above (36 section ids), each heading found; 33 of the ids are new in this pull request and 3 groups are on main (SR.0.4, SR.2.2, the AutomorphicSpectralTheoryPartII sections other than §§0.11 and 5.8).
- Automatic checks: the worker's run at this head passed all of them; the bare `import Mathlib` is a note about form only. `lake env lean` on `Suggested.lean`: exit 0, no diagnostic. Dependency check: `depcheck: 28 roadmaps, 127 edges, 0 problem(s)`; no UPWARD, CYCLE or moved line.
- Revision record: against the merge base 0 headings removed, 4 added; no layer removed, retitled or added; 0 Lean declarations changed. The head merges with `main` without conflict; nothing outside `TauCetiRoadmap/` changes.
- Pull request text: the title and the sentences of the description on this roadmap (the §2.7 sentence, "all 34 contracts become citations", the nine suppliers of new units, the sections on main, AutomorphicSpectralTheoryPartII as a new supplier with its new §§0.11 and 5.8, the consumer's citation of TwistedAutomorphicDescents §1.4) agree with the head; the description was read as far as it is quoted, and its table lies after the cut.
- Overlap check: read TwistedAutomorphicDescents, AutomorphicSpectralTheoryPartII, AutomorphicLFunctionsAndLocalFactorsPartII; nothing shared (the first two name this roadmap as consumer or supplier of distinct sections). #4352 conflicts on the downstream-consumers entry, as the description states; #5417 merges cleanly; no cited id is dropped. SmoothRepresentationsOfLocalGroups §SR.5.4 (also added by #5277) and AutomorphicLFunctionsAndLocalFactors §AL.3.9.7 (also #3027): the second to merge renumbers its addition and its citations.
- Source independence: changed passages only; 4 passages compared with 2 sources (bp-fundamental, bpcz), none shared; largest share ggp, about 54 of 236 locators, not recounted. Arrangement not compared: no layer added, removed or reordered.
- Research link: §§2.7a and 3.11a are Beuzart-Plessis's Ξ-integrability lemma (2015, Lemma 6.5.1) and induction invariance of Bessel multiplicities (2012, Prop. 15.2.1; 2015, Cor. 7.6.1), with Rodier's germ–Whittaker theorem; the roadmap plans the unitary GGP programme (GGP 2009; AGRS 2007; Harris 2012; BPLZZ 2019; BPCZ 2020). Rests on README sources and texts read.

## Not verifiable

- Yun's paper, which §4.13 of the supplier cites for the odd-residue-characteristic hypothesis of the group form, is not in the manifest and was not read; R02 rests on what §4.13 and §6.31 state and on bp-fundamental p. 3.
- xue-real Proposition 3.6 and equation (3.12): the extraction loses overbars, so the conjugation of the additive character could not be read there; R03 rests on the supplier's statement and the computed epsilon values.
- Rodier's and Mœglin–Waldspurger's papers behind bp-arch Proposition 4.8.1(i) are not in the manifest; xue-bessel is waived.

## Source issues

- none

## For the human reviewers

- **Not tested.** `TauCetiRoadmap/GanGrossPrasadUnitaryGroups/Suggested.lean` states no declaration, so the build tests no mathematics of this roadmap (unchanged by this pull request).
