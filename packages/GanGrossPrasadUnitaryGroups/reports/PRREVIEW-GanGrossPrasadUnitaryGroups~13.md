# Review of GanGrossPrasadUnitaryGroups (pull request #4856 at 34bb553)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 112 changed lines since `6efc72c`. Checked: the two new sections (§2.7a, polynomially weighted Ξ-integrability; §3.11a, Bessel multiplicities of tempered inductions), the four contracts replaced by citations of new sections of AutomorphicFormsOnReductiveGroups and AutomorphicLFunctionsAndLocalFactors, and the new supplier SmoothRepresentationsOfLocalGroupsPartII. Both new statements are true and match published results. One finding: the route of §3.11a gets the factor c_θ(1)=1 from Rodier's theorem that the regular germ coefficient of a tempered character counts its Whittaker functionals, and no target or supplier states that theorem. There are three small corrections and one format note; one point is left for the human reviewers.

## R01 (P2) — The route of §3.11a gets c_θ(1)=1 from Rodier's germ–Whittaker theorem, which no target or supplier section states

The field case of §3.11a needs this step: without it the induction formula of §3.4 leaves an unknown factor c_θ(1), and the dimension count cannot be finished from the listed targets. That breaks the roadmap's own rule ("A proof uses only its listed targets, pinned declarations or recorded supplier gaps", How to read the build, line 21). The route (line 802) says the step holds "by the Whittaker interpretation of the regular coefficient cited in 3.3a". §3.3a (line 568) only names that fact as a locator inside the parenthesis of its theorem (c), and uses it in two Checks. None of its theorems (a)–(d) and none of its API bullets states it.

The fact is bp-arch Proposition 4.8.1(i), p. 115 (bp-arch line 4298–4300): for an irreducible tempered representation of a quasi-split group and a regular nilpotent orbit O, the germ coefficient c_{π,O}(1) is 1 or 0 according as π has a Whittaker model of type O. In the nonarchimedean case bp-arch attributes it to Rodier and to Mœglin–Waldspurger. No section on the Needs line of §3.11a states it either. SmoothRepresentationsOfLocalGroupsPartII §3.7 is about Whittaker functionals of induced representations, not germs. AutomorphicLFunctionsAndLocalFactors AL.3.1.1 bounds the dimension of Whittaker functionals, and gap:gl-tempered-genericity provides that they exist. The smallest repair is to state the fact as part of the target of §3.11a: for an irreducible tempered representation of a product of general linear groups over a nonarchimedean local field, the regular germ coefficient at the identity equals the dimension of its Whittaker functionals (bp-arch Proposition 4.8.1(i), p. 115). Its inputs (the local character expansion of §3.3a(a) and SmoothRepresentationsOfLocalGroups SR.2.3) would then go on the Needs line. Alternatively, it could be stated once as a clause of §3.3a(c). The untouched route of §3.5 relies on the same fact when it treats proper-Levi inductions with §3.4.

## C01 — §§2.7a and 3.11a state published results but give no source locator

A reader can't tell that these are standard results, and an implementer doesn't get the source proof. Statement 2.7a is bp-arch Lemma 6.5.1(i), p. 154, for F p-adic or real and E a field (there the weight e^{εσ(h)} is comparable to a power of |h|). Its key step, the strict negativity of ρ_H(X)−ρ_G(X⁺), is the inequality Ξ^{U(V)}(h) ≪ e^{−εσ(h)}Ξ^{U(W)}(h) of bp-arch (6.5.1), p. 155, and bp-unitary-tempered Lemme 12.0.5, p. 66. The route takes this step from the proof sketch of §2.7, not from its statement. The field case of §3.11a is bp-arch Corollary 7.6.1(i), p. 204 (with parabolic Q_W×U(V)), and bp-unitary-tempered Proposition 15.2.1, p. 93. Both allow any irreducible tempered inducing representation, not only square-integrable ones. Repair: add these locators in parentheses at the two claims.

## C02 — The consumer entry for QuantitativeOrbitMethodAndMicrolocalAnalysisOnLieGroups, which this change edits, still points to "G8" and §7.4

A reader who follows the pointer finds nothing. In the third bullet of Downstream consumers (line 1441), which this pull request rewrites, the consumer is still labelled "G8" and said to consume "factorization §§4.2, 7.4". At this head the consumer's README contains no "G8". It cites this roadmap for §§2.6, 2.7, 2.7a, 3.3, 3.11a, 4.2, 5.1a and 6.2, and never for §7.4. The previous review raised this when the bullet was untouched. The closing sentence of §2.7 (line 410, untouched) has the same "G8". Repair: drop "G8", and replace "factorization §§4.2, 7.4" with "factorization §4.2, the split Whittaker identity §5.1a and the local relative characters §6.2".

## C03 — The description does not say that this pull request and #4352 change the same line of this README

Whichever of the two merges second will hit a conflict on that line without warning. #4352 also changes the consumer bullet on line 1441: it changes "moment-map geometry" to "momentum map geometry". This pull request removes "upper-semicontinuity" from the same sentence and adds §§2.7a and 3.11a, so the two heads conflict there. The description names #4811 for three other READMEs, but not #4352. Repair: add, for example, "GanGrossPrasadUnitaryGroups: #4352 edits the same consumer bullet; whichever merges second takes the other's wording on that line."

## N01 — 236 locators end with a line number of a private text extraction

These are carried from the previous review. Twelve of them are in lines this change rewrites: the consumption paragraphs for AutomorphicFormsOnReductiveGroups §§2.11, 2.23 and 2.24 and the import of AL.3.8.3, for example "jsz-bessel Proposition 3.1, p. 6, jsz-bessel line 207–216". The theorem and printed page are enough; the trailing line references could be dropped.

## Previous review

- The previous review (of `2279c5e`) had no finding.
- Its C01 (the "G8" and §7.4 pointers) is not repaired. It now sits in a line the change rewrites and is C02 above.
- Its N01 is not repaired: 236 line locators at the merge base and at this head.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §2.7a, GL₂(F)⊃GL₁(F), F real or p-adic | X=log\|t\|, ρ_H=0, ρ_G(X⁺)=\|X\|/2, \|h\|=e^{\|X\|} | c=1/2, c′=1, so η<1/2; direct: ∫₁^∞ t^{η−3/2}(1+log t)dt finite iff η<1/2; diverges at η=1/2 | Agrees with the Check | none |
| §2.7a, F=ℂ, usual absolute value | Ξ≍\|t\|^{−1}(1+log\|t\|), d^×z=dr dθ/r | ∫₁^∞ r^{η−2}(1+log r)dr finite iff η<1 | Agrees with the Check | none |
| §2.7a exponent negativity, split GL₃⊃GL₂ | X=(x₁,x₂), three orderings of (x₁,x₂,0) | ρ_G(X⁺)−ρ_H(X) = (x₁+x₂)/2, (x₁−x₂)/2, −(x₁+x₂)/2 on the three regions; >0 off X=0 | True | none |
| §2.7a exponent negativity, real U(2,1)⊃U(1,1) | BC₁ roots (mult. 2, 1) against A₁ (mult. 1) | ρ_G=2x, ρ_H=x; margin x>0, c=1 | True; matches bp-arch (6.5.1), p. 155 | C01 (locator) |
| §2.7a tail bound and W=0 | Markov on \|h\|>T; trivial H with Haar mass 1 | tail ≤ T^{−η}I_η since (\|h\|/T)^η>1 there; W=0 gives ‖R(1)‖^η | True | none |
| §2.7a against its source | bp-arch Lemma 6.5.1(i), p. 154 | G₀=U(W)×U(V₀), H₀=U(W) diagonal; ∃ε: ∫Ξ^{G₀}e^{εσ}<∞ ⇔ §2.7a with \|h\|^η | Same statement; split E and F=ℂ are covered by the route only | C01 |
| §3.11a field case, dim = m(π,τ₀) | bp-arch Cor. 7.6.1(i) with Q=P×U(V); thesis Prop. 15.2.1 | m(π⊠Ind(σ))=m(σ̃), σ̃=τ₀⊠π, pair (W₀,V), V/W₀=H^a⊕L | True; sources allow tempered τ | C01 |
| §3.11a step c_θ(1)=1 | bp-arch Prop. 4.8.1(i), p. 115; GL₂ Steinberg | c_{π,O}(1)=1 iff Whittaker model of type O; Steinberg gives 1 (as the §3.3a Check) | True, but stated by no target or supplier | R01 |
| §3.11a Check, hyperbolic plane over E | U(1,1) Borel, M=E^×, τ=χ | W₀=0, V≅H⊕L, a=1: dim = Whittaker multiplicity of π on U(V), free of χ, λ | Consistent with 2.6's W=0 Check | none |
| §3.11a split case | GL₃⊃GL₂, P=B of GL₂, unitary χ₁λ₁, χ₂λ₂ | Rodier heredity: dim Wh(I)=1, every constituent generic, so I is irreducible; 3.11 gives 1 | True | none |
| §3.11a conjugate clause and non-example | Ī_λ, λ̄=λ^{−1}; I=σ₁⊕σ₂ with total 1 | Ī_λ=Ind(τ̄⊗λ̄), τ̄ square-integrable; m(π,σ₁)+m(π,σ₂)=1 | True | none |
| AL.3.8.3 import (replaces gap:local-rankin-selberg) | q=2, n=1, 2; ν(ψ)=1, q=3 | 1/2; 3/8=6/16; c₁=3^{−1/2}·(2/3)=2·3^{−3/2} | Supplier states the same c_n, a/b law, c_n=1 at ∞ | none |
| tempered-local-regularity, new sentence | AL.3.3.11 on Re(s)>0; Steinberg of GL₂ | L(s,η^i) at s=i≥1 and the pair factor at 1/2 are covered; L(s,St×St) has poles at Re s=0, −1; adjoint at s=1 is not covered | Sentence accurate | none |
| AFRG §2.23 (replaces gap:archimedean-globalization) | H=N⋊U(W)→U(W) onto; split adjacent H=G₂ | K_H maps onto K₂; T(ι₁h·x)=ν(h)π₂^∨(ι₂h)T(x) is the stated character law | Covers the old request | none |
| AFRG §2.11 and §2.24 (replace two gaps) | E=ℂ, ℝ×ℝ, ℂ×ℂ; ξ(t) | d=1 or 2 as stated; ξ(t)=∏(1+t_i/t_{i+1}), product over two factors; π_W enters as the Fréchet space E | Covers the old requests | none |
| AL contract count, "five" | Contracts under From AutomorphicLFunctionsAndLocalFactors | factor-epsilon, tempered-regularity, hermitian-global-values, whittaker-pairing-fourier, global-mirabolic-norms = 5 | True | none |
| Consumer bullet, line 1441 | QOM README at head | "G8": 0; §7.4 cited: 0; cited §§2.6, 2.7, 2.7a, 3.3, 3.11a, 4.2, 5.1a, 6.2 | Pointers wrong | C02 |
| Description against this folder | gaps closed and declared; new supplier; open heads | 4 of 34 gaps closed, 30 declared in README; SR PartII stated; #4352 conflict not named | One omission | C03 |

- Downstream use: QuantitativeOrbitMethodAndMicrolocalAnalysisOnLieGroups gap:unitary-xi-polynomial-tail (on main), 4 clauses: ℝ or ℂ → §2.7a (all local F); split or nonsplit codimension-one pair → §2.7a with r=0, split included; η depending on the pair → §2.7a (pair and R); algebraic norm \|h\| → §2.7a, R. Its unitary halves of gap:induced-multiplicity-one and gap:distinction-upper-semicontinuity, 3 clauses: p-adic → §3.11a; dim Hom_H(π⊗Ī,ℂ)≤1 → §3.11a; independence of λ → §3.11a.
- Source locators checked against the text: 15. bp-arch Prop. 1.5.1 (p. 30), 4.8.1 (p. 115), 7.4.1 (p. 192), Lemma 6.5.1 and (6.5.1) (pp. 154–155), Cor. 7.6.1 (p. 204), Lemma 11.3.1 (p. 272), Thms 11.4.1–11.4.3 (p. 273). bp-unitary-tempered Lemme 12.0.5 (p. 66), Prop. 15.2.1 (p. 93), Thm 17.1.1 (p. 100), §17.5 (p. 105). ggp Thm 17.2 (p. 68). jsz-bessel Prop. 3.1 and Lemma 6.2. harris Thm 2.12.
- Library declarations opened: 0 (the change names no Mathlib or Tau Ceti declaration; `Suggested.lean` declares nothing).
- Cross-roadmap citations resolved: 9. AutomorphicFormsOnReductiveGroups §§2.11, 2.23, 2.24 and AutomorphicLFunctionsAndLocalFactors AL.3.3.11 and AL.3.8.3 at this head (new units of this pull request). AL.3.1.1 and SR.3.3 as on main. SmoothRepresentationsOfLocalGroupsPartII §3.7 is on main and identical at this head. Also the consumer's citations of §§2.7a and 3.11a.
- Automatic checks: all passed; the only note is the bare `import Mathlib`, which is never a remark. Elaboration of `Suggested.lean` with `lake env lean`: exit 0, no diagnostic (unchanged file, no declaration). Dependency check: `depcheck: 48 roadmaps, 187 edges, 0 problem(s)`; no UPWARD, CYCLE or moved line.
- Revision record: 7 layers at the merge base and at this head; 0 headings removed, 3 added (§2.7a, §3.11a and one supplier subsection); no layer item removed or renumbered. The 4 closed contracts are now citations, and the 30 remaining slugs are each declared once under the supplier contracts.
- Overlap check: read AutomorphicSpectralTheoryPartII, TwistedAutomorphicDescents and AutomorphicLFunctionsAndLocalFactorsPartII; nothing shared. TwistedAutomorphicDescents imports the unitary Bessel data of §§1.1–1.3, 2.1–2.6 and 4.1–4.4 from here and owns orthogonal uniqueness in its §1.4. AutomorphicSpectralTheoryPartII cites §6.3a. No other roadmap states the objects of §§2.7a and 3.11a. One other open pull request (#4352) changes this README (C03). No cited id is dropped.
- Source independence: changed passages only. 12 passages compared with 4 sources (bp-arch, bp-unitary-tempered, jsz-bessel, zhang-period): none shared. The route of §3.11a follows the logical steps of bp-unitary-tempered §17.5 in its own words and in the opposite direction. Largest share ggp, 54 of 236 locators, not recounted (the change adds no locator). Arrangement not compared: no layer added, removed or reordered.
- Research link: The new §§2.7a and 3.11a are Beuzart-Plessis's Ξ-integrability lemma (2015, Lemma 6.5.1) and the induction invariance of Bessel multiplicities (2012, Prop. 15.2.1; 2015, Cor. 7.6.1), consumed by the quantitative orbit method roadmap. The roadmap plans the unitary GGP programme (GGP 2009; AGRS 2007; Sun–Zhu 2009; Harris 2012; BPLZZ 2019; BPCZ 2020). Rests on README sources and texts read.

## Not verifiable

- xue-bessel is waived and cited by its recorded locator only; no changed passage cites it.

## Source issues

- none

## For the human reviewers

- **Not tested.** `TauCetiRoadmap/GanGrossPrasadUnitaryGroups/Suggested.lean` states no declaration, so the build tests no mathematics of this roadmap (unchanged by this pull request).
