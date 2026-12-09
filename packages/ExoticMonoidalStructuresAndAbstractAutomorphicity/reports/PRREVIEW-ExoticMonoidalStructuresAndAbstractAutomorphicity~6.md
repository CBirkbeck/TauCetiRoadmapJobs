# Review of ExoticMonoidalStructuresAndAbstractAutomorphicity (pull request #4856 at 0383a67)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 64 changed lines since `6efc72c`. The change replaces six declared supplier gaps by citations of AutomorphicLFunctionsAndLocalFactors AL.0.3.8, AL.0.3.9, AL.2.4.2 and AL.3.4.4, GL2AutomorphicRepresentationsAndTransfer §§R16.2.14–R16.2.15 and AnalyticNumberTheoryPartII §5.3g. I read each cited section at this head and recomputed what this roadmap takes from it: the weighted torus action and η of §6.1, the convergence half-plane of §12.2, the reducibility Check of §1.4, and the field and character generality of the Fourier contract. Each section states what is consumed, so there is no finding. There is one small correction and two format notes, none blocking, and nothing for a human to decide.

## C01 — The description does not say that this roadmap gains a supplier, AnalyticNumberTheoryPartII

A reader of the description cannot tell that this roadmap now depends on a roadmap it did not depend on before. The README at the merge base never names AnalyticNumberTheoryPartII; at this head it cites §5.3g of that roadmap for Fourier transforms over local fields of characteristic zero in the *Needs* lines of §§0.4, 1.1, 4.2 and 6.1, in the Dependencies of Layers 0, 1, 4 and 6, and in the AutomorphicLFunctionsAndLocalFactors contract (line 1463). The description lists the roadmaps that suppliers cite for the first time, but not this one for a consumer.

One sentence would do, for example: "ExoticMonoidalStructuresAndAbstractAutomorphicity now also cites AnalyticNumberTheoryPartII §5.3g, which it did not cite before, for its Fourier transforms in characteristic zero."

## N01 — AnalyticNumberTheoryPartII has no supplier subsection of its own

In the Exact supplier contracts, what is taken from AnalyticNumberTheoryPartII §5.3g is stated inside the subsection for AutomorphicLFunctionsAndLocalFactors (line 1463), so a reader who scans the `### From …` headings for the suppliers does not find it. A short subsection of its own, or a sentence in the existing one naming it as a second supplier, would fix this.

## N02 — Untouched text: the README's source citations carry line numbers of a private text extraction

In `README.md`, 66 parenthetical citations add a reference such as "Dor23 line 491" after the source's own locator (for example at lines 49, 713 and 1517). These numbers name a place in a working file that a reader of the published paper cannot find. The theorem, section and printed-page locators beside them are sufficient, so the line references can be dropped. This text is on `main` and is not part of the change; it is for a separate pull request.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 6.1: the weighted T-action is the one AL.0.3.9 identifies with S(T) | translation (u,v)·f(λ,y)=f(uλ,vy) pulled back along (a,d)↦(d⁻¹,ad), twisted by \|a/d\|; f=1_O⊗1_O×, (a,d)=(π,1) | pullback gives \|a/d\|f(d⁻¹λ,ady), the §6.1 formula and Dor21 Def. B.3.1; (π,1)·f = q⁻¹·1_O⊗1_{π⁻¹O×} on both | agree | none |
| 6.1: η is T-equivariant (route sentence, changed line) | general (a,d), (λ,y), λ≠0 | (a,d)·ηf: \|a/d\|·\|d⁻²λ²ady\|⁻¹f(aλy,dλ⁻¹) = \|λ²y\|⁻¹f(aλy,dλ⁻¹); η((a,d)·f): the same | holds | none |
| AL.0.3.9's Θ against the contract "1_O× ↦ 1_O" and Dor20Z Claim A.3 | O×-invariants as functions of the valuation m; h=1_{ϖ^k O×} | Θ₀h(m)=Σ_{j≤m}h(j), so 1_{ϖ^kO×}↦1_{P^k}; inverse f(m)−f(m−1) sends 1_{P^k} back; k=0 gives 1_O | agree | none |
| Fourier contract (line 1463): AL.0.3.8 with §5.3g | 𝔽₃((t)), ν=0, f=1_P⊗1_O; ℚ₂; a finite extension of ℚ_p | F₁f=3⁻¹1_{P⁻¹}⊗1_O, F₁F₁f=3⁻¹·vol(P⁻¹)·f=f; §5.3g has no residue-characteristic condition and covers ψ_v(a·) | every nonarchimedean F of characteristic ≠ 2 and every nontrivial ψ covered | none |
| 4.2 (sample; Needs changed), third Check | 𝔽₃((t)), e = coefficient of t⁻¹ | e trivial on O, nontrivial at t⁻¹, so ν=0 (as in AL.0.3.1); e(t⁻²)=1 with t⁻²∉O | Check true; conventions agree | none |
| 12.2 route: convergence from AL.2.4.2 | local factor at t=Re s+1/2; c=1, Φ=⊗1_{M₂(O_v)} | Σ_k(1+…+q^k)q^{−kt}=((1−q^{−t})(1−q^{1−t}))⁻¹; product needs Σq_v^{1−t}<∞, t>2, Re s>3/2; \|c\|≤‖φ′‖∞‖φ‖₁ | a right half-plane, as the contract asks | none |
| 12.1 (sample; cited by 12.2) | Dor23 Prop. 2.5, p. 10 | exponents s+1/2 (GJ), s−1/2 (JL), factor ∫f\|y\|^{s+1/2}: the same in README and source | agrees | none |
| 1.4 third Check, now citing R16.2.14 | F=𝔽₃((t)); I(ν¹ᐟ²,ν⁻¹ᐟ²); I(1,1) | covariance δ¹ᐟ²ν¹ᐟ²(a)ν⁻¹ᐟ²(d)=\|a/d\|=δ_B: constants are a quotient, Steinberg the sub; ratio 1∉{ν,ν⁻¹} | same as R16.2.14's Check | none |
| 1.3 (sample; Needs changed), first Check | Ψ(g,y)=Φ(g)f(y det g) | μ(β⊗Ψ)(y)=∫β(g)Φ(g)f(y)d×g; formula Ψ(g,y/det g) as in Dor23 Remark 2.21 | Check true; locator agrees | none |
| 1.2–1.4, 5.2, 5.5, 10.5 via R16.2.15 | principal series, Steinberg, supercuspidal | Jacquet boundary dimensions 2, 1, 0; R16.2.15 holds for every nonarchimedean F, the contract asks characteristic ≠ 2 | covers | none |
| 10.3 and Layer 10 via AL.3.4.4 | n=2; ω₀∘det in A₀(ω₀²) | AL.3.4.4: dim Hom(π,A₀(ω))≤1 for each fixed ω, n≥1; the determinant character has nonzero constant term, multiplicity 0 | matches "each fixed smooth central character" | none |
| 5.5 (sample; Needs changed) | Dor23 Example 3.55, p. 35; Remark 2.6, p. 10 | source: V⊗Hom(1,V)→V⊛V an isomorphism for generic irreducible V; algebra after fixing a Whittaker vector | statement and locator agree | none |
| 6.2 (sample; depends on 6.1) | Dor21 Def. B.4.1, p. 23 | î(V)=i(Hom_T(L,V)), r̂ its left adjoint; Remark B.4.2 separates it from the δ¹ᐟ² normalization | agrees | none |
| Summary sentence on the local classification (changed) | R16.2.14's hypotheses | "any nonarchimedean local field, of characteristic zero or of positive characteristic" contains odd positive characteristic | true | none |

- Previous review: it had no finding. Its small correction (the description omits the new supplier) and its format note (no supplier subsection) are not repaired; the description and the folder are unchanged, and both are repeated above as C01 and N01.
- The record: the README at `6efc72c` and at this head have the same 13 layers and the same headings; no layer, item or Check is removed. The 32 replaced lines are *Needs* lines, Dependencies, contract text, one Check sentence, two route sentences, one summary sentence and one reference note.
- Source locators checked against the text: 10. Dor23: (2.2), p. 8 (line 360); Remark 2.21, p. 17 (line 854); Prop. 2.5, p. 10 (line 453); Remark 2.6, p. 10 (line 474); Construction 3.44, p. 31 (line 1554); Example 3.55, p. 35 (line 1741). Dor21: Def. B.2.8 (line 742); Def. B.3.1 (line 832); Def. B.4.1 (line 973). Dor20Z: Thm A.1, p. 25, and Claim A.3, p. 26 (lines 1054, 1060).
- Cross-roadmap citations resolved: AL.0.3.1, AL.0.3.8, AL.0.3.9, AL.0.6.1, AL.2.4.2, AL.3.4.4, R16.2.14 and R16.2.15 at this head (AL.0.3.8, AL.0.3.9, AL.2.4.2, AL.3.4.4, R16.2.14 and R16.2.15 are added by this pull request and are unchanged since the head the previous review read), and AnalyticNumberTheoryPartII §5.3g, identical on main and at this head. No cited section's *Needs* line names this roadmap.
- Library declarations opened: none; the change cites no library declaration and `Suggested.lean` is unchanged.
- Automatic checks: all passed at this head. Dependency check: `depcheck: 47 roadmaps, 181 edges, 0 problem(s)`; no UPWARD or CYCLE line. The 37 files the pull request changes are the READMEs of its own 37 folders; nothing outside them.
- Elaboration: `lake env lean` on `Suggested.lean` exited 0 with no output. The file declares nothing (its docstring names every headline as not statable), so there is no signature to compare and nothing to probe for padding.
- Downstream-use check not run: this is a review of the change.

Overlap check: read AutomorphicLFunctionsAndLocalFactorsPartII, SmoothRepresentationsOfLocalGroups, AutomorphicLFunctionsAndLocalFactors; the one shared object is the isomorphism class of the weighted torus module S(F × F×), owned by AutomorphicLFunctionsAndLocalFactors AL.0.3.9 and imported in §6.1, which owns Lnorm and η. No open pull request changes this roadmap or drops an id it cites.

Source independence: changed passages only; 8 passages compared with 3 sources (Dor23, Dor21, Dor20Z), none shared beyond formulas; largest share Dor23, 45 of 59 locator citations; the diff adds, removes or reorders no layer, so the arrangement was not compared.

Research link: Layers 0–5 and 7–9 state the main theorems of Dor, Forum Math. Pi 11 (2023) (Dor23 Theorems 2.2 and 3.52, §4); Layers 6 and 10 those of Dor's 2021 preprint on global parabolic induction. Rests on the README's summary and references and on Dor23 and Dor21 as read.

## Not verifiable

- Arm67, recorded as paywalled and cited by locator only; the change does not touch the theta-characteristic contract that rests on it.
- The source of R16.2.14 ([bh06] §§9.10–9.11) is cited by the supplier, not by this roadmap, and was not opened.

## Source issues

- none

## For the human reviewers

- none
