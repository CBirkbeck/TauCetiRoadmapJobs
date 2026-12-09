# Review of ExoticMonoidalStructuresAndAbstractAutomorphicity (pull request #4856 at 34bb553)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 64 changed lines since `6efc72c`. The change turns six declared supplier gaps into citations: AutomorphicLFunctionsAndLocalFactors AL.0.3.8, AL.0.3.9, AL.2.4.2 and AL.3.4.4, GL2AutomorphicRepresentationsAndTransfer §§R16.2.14–R16.2.15, and AnalyticNumberTheoryPartII §5.3g. I checked each cited section against the contract it replaces, including its hypotheses, its field generality, the weighted torus action of §6.1 and the convergence half-plane used in §12.2. Each section states what this roadmap uses, so there is no finding. There is one small correction (the description does not mention the new supplier) and one format note, and nothing new for a human to decide.

## C01 — The description does not say that this roadmap gains a supplier, AnalyticNumberTheoryPartII

The README at the merge base never cites AnalyticNumberTheoryPartII. At this head it cites §5.3g of that roadmap in nine places for Fourier transforms over local fields of characteristic zero:

- the *Needs* lines of §§0.4, 1.1, 4.2 and 6.1;
- the Dependencies of Layers 0, 1, 4 and 6;
- the AutomorphicLFunctionsAndLocalFactors contract (line 1463).

The description lists the roadmaps that suppliers cite for the first time, but not those a consumer does. A reader of the description therefore cannot tell that this roadmap now depends on another roadmap. One sentence would do, for example: "ExoticMonoidalStructuresAndAbstractAutomorphicity now also cites AnalyticNumberTheoryPartII §5.3g, which it did not cite before, for its characteristic-zero Fourier transforms."

## N01 — AnalyticNumberTheoryPartII has no supplier subsection of its own

Among the Exact supplier contracts, the contract for AnalyticNumberTheoryPartII sits inside the subsection for AutomorphicLFunctionsAndLocalFactors (line 1463). A reader who scans the `### From …` headings for this roadmap's suppliers will not find it. Either a short `### From TauCetiRoadmap.AnalyticNumberTheoryPartII` subsection or a sentence in the existing subsection naming it as a second supplier would fix this.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 1.4, third Check (now cites R16.2.14) | F = 𝔽₃((t)); I(ν¹ᐟ²,ν⁻¹ᐟ²); I(1,1) | \|t\| = 1/3, ν⁻¹(t) = 3; covariance δ¹ᐟ²χ₁χ₂ = \|a/d\| gives Steinberg sub, trivial quotient, Whittaker dims 1, 0; ratio 1 not excluded | same values as R16.2.14's first Check | none |
| 6.1 route: AL.0.3.9 identifies the weighted torus module with S(T) | α(a,d) = (d⁻¹,ad), inverse (u,v) ↦ (uv,u⁻¹); f = 1_O⊗1_O×, (a,d) = (π,1) | pulled-back translation twisted by \|a/d\| = §6.1 action = Dor21 Def. B.3.1; (π,1)·f = q⁻¹1_O⊗1_{π⁻¹O×} | agrees | none |
| 6.1 η equivariance (re-checked against the cited action) | general (a,d), (λ,y), λ ≠ 0 | both sides equal \|λ²y\|⁻¹f(aλy, dλ⁻¹) | holds | none |
| Θ of AL.0.3.9 against Dor20Z Claim A.3 (6.1, Dor20Z reference note) | h = 1_O×; a nontrivial O×-type | convolution with δ₁ on units plus 1 on \|g\| < 1 gives Σ_{n≥0} h(xϖ⁻ⁿ) = Θ₀h; 1_O× ↦ 1_O; identity on that type | same map | none |
| 0.4 middle Weyl square, via AL.0.3.8 or §5.3g | 𝔽₃((t)), ν = 0, B the determinant polarization, y = t | M₂(O) self-dual (Gram det 1); for tB dual t⁻¹M₂(O), index 81, volume 1/9 = \|t\|²; square sends m to −m (τ = 1) | matches the \|y\|² factor | none |
| 12.2 route: convergence from AL.2.4.2 | c = 1, Φ = ⊗1_{M₂(O_v)}, X = ℙ¹; f ∈ S(A×) | ζ_K(s+1/2)ζ_K(s−1/2), pole factor (1−q^{3/2−s})⁻¹, so Re s > 3/2; \|c\| ≤ ‖φ′‖∞‖φ‖₁; ∫\|f\|\|y\|^σ finite | covers the common domain 12.2 needs | none |
| 12.1 local zeta comparison (sample; cited by 12.2) | Dor23 Prop. 2.5, p. 10 | det exponent s+1/2, Kirillov exponent s−1/2, factor ∫f\|y\|^{s+1/2}: identical in README and source | agrees | none |
| 10.3 via AL.3.4.4 | n = 2, ω₀∘det against A₀(ω₀²) | central character ω₀(z²) = ω₀²(z); its constant term is itself, nonzero, so multiplicity 0 ≤ 1; fixed central character as contracted | agrees | none |
| 1.2–1.4, 5.2, 5.5, 10.5 via R16.2.15 | unramified principal series, St, supercuspidal | π_N dimensions 2, 1, 0; supercuspidal K = C_c^∞(F×), as in 1.4's first Check; every nonarchimedean F, contract asks char ≠ 2 | covers | none |
| 5.5 generic idempotent algebras (sample; Needs changed) | Dor23 Ex. 3.55 p. 35, Remark 2.6 p. 10 | unit surjection with kernel K: K⊛X → X vanishes, so X ≅ X⊛X; uniqueness μ = λ∘(u⊛id)⁻¹ | locator and statement agree | none |
| Summary sentence on the local classification (changed) | R16.2.14's hypotheses | "any nonarchimedean local field, of either characteristic" contains odd positive and zero characteristic | true | none |
| Characteristic-zero coverage by §5.3g (contract, line 1463) | ℚ₂; a finite extension E/ℚ_p | §5.3g has no residue-characteristic restriction; E is a completion of a number field (Krasner) | dyadic F covered, as Conventions require | none |

- Previous review (of `dd68849`): no finding to re-check. Of its remark on untouched text, the gap sentence citing "AL.3, Curve additive analysis" is gone; the contract now cites AL.0.6.1. The rational-theta-characteristic contract still names AlgebraicVectorBundles, which is a roadmap on main; that sentence is true and untouched.
- The record: the README at `6efc72c` and at this head have the same 13 layers. No layer, heading, item or Check is removed or retitled. The 32 replaced lines are *Needs*, Dependencies and contract text, one Check sentence, two route sentences, one summary sentence and one reference note.
- Source locators checked against the text: 9. Dor23: Ex. 3.55, p. 35 (line 1741); Remark 2.6, p. 10 (line 474); Prop. 2.5, p. 10 (line 453); §4.1, pp. 38–39 (lines 1904–1929); Remark 4.11, p. 44 (line 2181). Dor21: Def. B.2.8, p. 18 (line 742); Def. B.3.1, p. 20 (line 832). Dor20Z: Thm A.1, p. 25 (line 1054); Claim A.3, p. 26 (line 1060).
- Cross-roadmap citations resolved: AL.0.3.8, AL.0.3.9, AL.2.4.2, AL.3.4.4, R16.2.14 and R16.2.15 at this head (added by this pull request), and AnalyticNumberTheoryPartII §5.3g on main (`a0d9a08`). The downstream-consumer lists of AL and GL2 name this roadmap with the same sections. None of the cited sections' *Needs* lines reaches back into this roadmap.
- The overall ownership check: read AutomorphicLFunctionsAndLocalFactors (at this head), the scope and ownership of AutomorphicLFunctionsAndLocalFactorsPartII, SmoothRepresentationsOfLocalGroups and GL2AutomorphicRepresentationsAndTransfer §R16.2. No other roadmap names the exotic product, the triality kernel or abstractly automorphic representations.
- Automatic checks: the worker's gate passed every check at this head. Dependency check: `depcheck: 48 roadmaps, 184 edges, 0 problem(s)`. Every supplier is on main and earlier in the merge order. The brief's diff command for changes outside the pull request's folders printed nothing.
- Elaboration: `lake env lean` on `Suggested.lean` exited 0 with no output. The file is unchanged and declares nothing, so there are no signatures to compare and nothing to probe for padding. No new library declaration is cited.
- Downstream-use check not run, because this is a review of the change.

Overlap check: read AutomorphicLFunctionsAndLocalFactorsPartII, SmoothRepresentationsOfLocalGroups and AutomorphicLFunctionsAndLocalFactors. The one shared object is the isomorphism class of the weighted torus module S(F × F×). AutomorphicLFunctionsAndLocalFactors AL.0.3.9 owns it, and §6.1 here imports it while owning Lnorm and η. Nothing else is shared.

Source independence: changed passages only. 4 passages compared with 3 sources (Dor23 Remark 4.11, Dor21 Def. B.3.1, Dor20Z Thm A.1 and Claim A.3), none shared. Largest share: Dor23, cited in 45 of 59 locator citations. The diff adds, removes or reorders no layer, so the arrangement was not compared again.

Research link: Layers 0–5 and 7–9 state the main theorems of Dor, Forum Math. Pi 11 (2023) e20 (Dor23 Theorems 2.2 and 3.52, §4). Layers 6 and 10 state those of Dor's global parabolic induction preprint (2021). This rests on the README's summary and references and on Dor23 as read.

## Not verifiable

- Arm67, which `sources.toml` records as uncertified (paywalled) and which is cited by locator only. The change does not touch the theta-characteristic contract that rests on it.
- The source of R16.2.14 (`[bh06]` §§9.10–9.11) is cited by the supplier, not by this roadmap, and was not opened.

Automatic checks set aside as false positives: the check that guards against a pull request editing files outside its own roadmap folders, run without the list of folders this pull request revises, named the READMEs of the 36 other roadmaps it revises; those edits belong to this pull request by design, and with its folders listed the check finds no change outside them.

## Source issues

- none

## For the human reviewers

- none
