# Review of ExoticMonoidalStructuresAndAbstractAutomorphicity (pull request #4856 at 96f2c1d)

**Verdict:** accepted

**Summary.** An incremental re-review of the 60 lines changed since `146eab3`: the roadmap now states two former supplier contracts itself (transpose invariance of the Bernstein centre of GL₂(F) in §0.5, and projectivity, blockwise compactness and the endomorphism algebra of the spherical generator in §4.1) and cites FunctionFieldArithmetic §§0.4, 6.8, 6.9 and 7.7 for four others. Both new statements and their routes were recomputed and hold, the cited supplier sections exist and state what is used, and the two new source locators agree with the texts; there is no finding. There are three small corrections and two format notes, none blocking, and nothing for a human to decide.

## C01 — The new Check of §0.5 does not say that I(χ₁,χ₂) is normalized induction, and the Conventions make induction unnormalized

In the last Check of §0.5 (line 150) the central element z "acting on each I(χ₁,χ₂) … by χ₁(π) + χ₂(π)" exists only for normalized induction, and so does the identification of the contragredient with I(χ₁⁻¹,χ₂⁻¹). The Conventions (line 29) say that induction from the upper Borel is unnormalized, and the README first fixes I(χ₁,χ₂) as normalized only in the supplier contracts (line 1490), so a reader of Layer 0 may take the other reading. Under it the Check fails: unnormalized induction of (χ₁,χ₂) and of (χ₂ν⁻¹,χ₁ν), ν = |·|, have the same irreducible constituents (they are the normalized inductions of (χ₁ν^(1/2),χ₂ν^(−1/2)) and of its swap), but for χ₁(π) = 2, χ₂(π) = 1 the proposed scalars are 3 and q + 2/q, which differ for every q ≥ 3; no central element acts that way.

With normalized induction the values are as written (3, then 1/2 + 1 = 3/2 after inversion, then 3 after transpose). Writing "normalized induction I(χ₁,χ₂)" in the Check suffices.

## C02 — Four supplier contracts are still declared as gaps, as on `main`

Of the ten declarations the previous review listed, six are closed at this head. Four remain in the Exact supplier contracts as "What … must provide" lines: on SmoothRepresentationsOfLocalGroups the smooth balanced tensor, its Tor spectral sequence with residual actions and the firm centre enrichment (lines 1450–1454), and on EnhancedDerivedSheaves the ordinary presentable linear tensor (line 1508). They are on `main` and the description says that they stay, so they do not block. The repair is the same as for the others: state each in its supplier as a new section at the end of the layer whose subject it is and cite it, or state it in this roadmap if it is special to it.

## C03 — The description counts 40 README files; the head changes 38

The sentence "README files (40) and four Lean files" does not match the head: against the merge base the pull request changes 38 `README.md` files and 4 `Suggested.lean` files, 42 files in all. "README files (38) and four Lean files" would be right. What the description says of this roadmap (§§0.5 and 4.1, the sections of SmoothRepresentationsOfLocalGroups they rest on, the JL70 reference, the four contracts that stay) agrees with the head.

## N01 — AnalyticNumberTheoryPartII has no supplier subsection of its own

In the Exact supplier contracts, what is taken from AnalyticNumberTheoryPartII §5.3g is still stated inside the subsection for AutomorphicLFunctionsAndLocalFactors (line 1464), so a reader who scans the `### From …` headings does not find that supplier. A short subsection of its own, or a sentence naming it as a second supplier, would fix this.

## N02 — Untouched text: source citations carry line numbers of a private text extraction

Parenthetical citations on 64 lines of `README.md` add a reference such as "Dor23 line 748" after the source's own locator (for example at lines 141 and 501, both in passages this change edits). A reader of the published paper cannot find these; the theorem, section and printed-page locators beside them suffice. The new JL70 citation is correctly given by theorem number alone.

## Previous findings

The review of `146eab3` had no finding. Its other remarks:

- C01 — partly repaired: six of the ten declarations are now statements of §§0.5 and 4.1 or citations of FunctionFieldArithmetic §§0.4, 6.8, 6.9, 7.7; four "must provide" lines remain (lines 1450–1454, 1508); repeated above as C02.
- N01 — not repaired: the §5.3g contract still stands under `### From TauCetiRoadmap.AutomorphicLFunctionsAndLocalFactors`; repeated above as N01.
- N02 — not repaired: 64 lines still carry "Dor23 line N"-style references; repeated above as N02.
- N03 — repaired: the description no longer mentions the other pull request; its four FunctionFieldArithmetic sections are on `main` and are cited here by section.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §0.5, transpose fixes the centre of GL₂(F) | g = (a b; c d), w = (0 1; −1 0); irreducible V infinite-dimensional; V = χ∘det | wgw⁻¹ = (d −c; −b a) = det(g)·g⁻ᵀ; V∘θ ≅ ω_V⁻¹⊗V ≅ Ṽ (JL70 2.18(i)); χ∘det∘θ = χ⁻¹∘det; (V∘θ)^∨ ≅ V | holds; no characteristic hypothesis used | none |
| §0.5, how zᵀ acts | f central in H(G,Kₙ), Kₙ transpose-stable | (V∘θ)^∨(f) is the dual of π(fᵀ), so scalar of fᵀ on V = scalar of f on (V∘θ)^∨ | as the route says | none |
| §0.5 new Check (inversion) | χ₁(π)=2, χ₂(π)=1; normalized and unnormalized induction | normalized: 3; inversion 1/2+1 = 3/2; transpose: I∘θ ≅ I(χ₂⁻¹,χ₁⁻¹), dual I(χ₂,χ₁), 3. Unnormalized: 3 against q+2/q, no such z | true for normalized induction only | C01 |
| §4.1, E projective, E_c compact, Zsph ≅ underlineEnd(E) | χ trivial, χ ramified; block with no character | S(O×) = ⊕χ χ; E = ⊕χ c-Ind_K(χ∘det); Hom_G(c-Ind_K χ, V) = (V⊗χ⁻¹)^K exact; one summand per block of χ̃∘det, 0 elsewhere; End(c-Ind_K 1) = H(G,K) = ℂ[X₁^±,X₂^±]^{S₂} = Z_c | holds | none |
| §8.5 and Layer 8, FunctionFieldArithmetic §§6.8–6.9 | g = 1; diag(π_v,1) | §6.8: ⟨N(𝔸), GL₂(K)⟩ = det⁻¹(Kˣ) ⊇ SL₂(𝔸); diag(π_v,1) outside. §6.9: p(f) ∈ C_c^∞(C_K), ∫f = ∫p(f) | supplies what §8.5 imports | none |
| §10.5, FunctionFieldArithmetic §7.7 | hypothesis p ≠ 2 against context A (odd characteristic) | §7.7: every irreducible subquotient of Ind μ, normalized or not, is a subquotient of C^∞(Γ∖GL₂(𝔸)); p ≠ 2 holds in A | supplies what §10.5 imports | none |
| §11.1, FunctionFieldArithmetic §0.4 | p odd, p = 2 | §0.4: D with 2D − K principal, L⊗L ≅ Ω, every p; README uses odd p | covers the use | none |

The rows for untouched statements stand as in the previous review, of `146eab3`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §0.5 | SmoothRepresentationsOfLocalGroups §SR.1.3, bernstein-centre-corners | yes, at this head | yes: Z(G,Λ) ≅ lim_K Z(H(G,K;Λ)) over a cofinal family | Kₙ is cofinal |
| §0.5, §4.1 | SmoothRepresentationsOfLocalGroups §SR.3.2, bernstein-centre-blocks | yes | yes: Z_s ≅ ℂ[D_s]^{W_s}, scalar z(scs V) on every irreducible V | unchanged since `146eab3` |
| §4.1 | SmoothRepresentationsOfLocalGroups §SR.0.3, invariants-exact | yes | yes: invariants exact for invertible pro-order | gives exactness of Hom_G(c-Ind_K χ, −) |
| §4.1 | SmoothRepresentationsOfLocalGroups §SR.4.1, satake-isomorphism | yes | yes: spherical Hecke algebra ≅ W₀-invariants after adjoining √q | over ℂ |
| §4.1 | SmoothRepresentationsOfLocalGroups §§SR.2.1–SR.2.3 | yes | yes | unchanged since `146eab3` |
| §4.3 | §4.1 (internal) | yes | yes | replaces the former twisted-spherical-centre contract |
| §4.3 | SmoothRepresentationsOfLocalGroups §§SR.2.1–SR.2.3 and §SR.3.2 | yes, at this head | SR.3.2 yes (block centre and its scalars on irreducibles); SR.2.1–SR.2.3 state induction, Jacquet functors and Whittaker functionals, not the balanced tensor | the balanced tensor is the declared contract of C02; Needs line unchanged since `146eab3` |
| §8.5, Layer 8 | FunctionFieldArithmetic §§6.1–6.2, 6.8, 6.9 | yes, on `main` | yes | U is written N in §6.8, as the contract says |
| §8.5 | AutomorphicLFunctionsAndLocalFactors AL.0.6.1, Curve additive analysis | yes, at this head | yes: completion-valued adeles of 𝔽_q(X), product Haar measure, discrete cocompact rational diagonal, compact unipotent quotients with integration in stages | used for the Fourier averaging over U(F)\U(A) |
| §10.5 | GL2AutomorphicRepresentationsAndTransfer §§R16.2.1, R16.2.8, R16.2.14, R16.2.15 | yes, at this head | yes: R16.2.14 classifies irreducibles of GL₂(F) in every characteristic, with St⊗χdet and χdet in one induced module; R16.2.15 gives Kirillov realizations of all generic ones | R16.2.1 and R16.2.8 are the characteristic-zero forms; the function-field use rests on R16.2.14–R16.2.15 |
| §10.5 | SmoothRepresentationsOfLocalGroups §SR.3a.1 (jacquet-subrepresentation, admissibility-of-irreducibles), §SR.5.2 (segment-representations) | yes, at this head | yes: embedding into i_P σ; admissibility, Schur and central character; L(Δ) generic, Z(Δ) the other constituent | for GL₂ the segment [−1/2, 1/2] gives St and the determinant character |
| §10.5, Layer 10 | FunctionFieldArithmetic §§6.3, 7.7 | yes, on `main` | yes, under p ≠ 2 | holds in context A |
| §11.1, Layer 11 | FunctionFieldArithmetic §§0.3–0.4 | yes, on `main` | yes | Arm67 is cited there for odd p |
| §11.1 | AutomorphicLFunctionsAndLocalFactors AL.0.6.1, Curve additive analysis | yes, at this head | yes: residue character of a nonzero differential, its scaling under ω↦aω, the annihilator of a fractional ideal, triviality on the rational diagonal | ω↦aω shifts each n_v by ord_v(a), so a²ω shifts by 2ord_v(a), as the Check of §11.1 computes |

- Source locators checked against the text: 2. JL70 Theorem 2.18(i) (JL70 line 2672) states the contragredient as ω⁻¹⊗π for infinite-dimensional irreducible admissible π. Dor23, the paragraph after Remark 3.43, p. 31 (Dor23 line 1544), asserts projectivity, compactness on each component and Zsph ≅ Hom(E,E) without proof; §4.1 supplies its own route.
- Seeded sample: none of the sampled targets lies in a changed passage except through the supplier lines of §10.5 and Layer 8, checked in the tables above; the previous sample rows stand.
- Cross-roadmap citations resolved: 9 rows above; the cited sections of SmoothRepresentationsOfLocalGroups, AutomorphicLFunctionsAndLocalFactors and GL2AutomorphicRepresentationsAndTransfer are untouched by those folders' changes since `146eab3` (new units at the ends of layers and list lines only).
- Library declarations opened: none; `Suggested.lean` declares nothing and is unchanged.
- Automatic checks: all passed at this head. Dependency check: `depcheck: 31 roadmaps, 149 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `Suggested.lean` exited 0 with no output.
- Record: 13 layers at the merge base, 13 at the head; no heading or Lean declaration removed or added. The pull request changes 42 files, all in its own roadmap folders.
- Downstream-use check not run: incremental re-review.

Overlap check: read AutomorphicLFunctionsAndLocalFactorsPartII, SmoothRepresentationsOfLocalGroups, AutomorphicLFunctionsAndLocalFactors; the one shared object is the isomorphism class of the weighted torus module S(F × F×), owned by AutomorphicLFunctionsAndLocalFactors AL.0.3.9 and imported in §6.1. The transpose invariance of §0.5 and the generator computation of §4.1 concern GL₂(F) and this roadmap's own generator E and are stated in neither supplier; this roadmap owns them. No other open pull request changes this roadmap. The ids AutomorphicLFunctionsAndLocalFactors §AL.3.9.7, EndoscopicTransferAndUnitaryTraceComparison §2.17, PadicHodgeTheory §8.4 and ReductiveGroupsPartII §RG2.3.8 that other open pull requests also add are not cited by this roadmap; the second to merge renumbers its addition and its citations.

Source independence: changed passages only; 3 passages compared with 2 sources (the statement and route added to §4.1 with Dor23 p. 31, longest shared run 6 words; the route and Check of §0.5 with JL70 Theorem 2.18, none shared); largest share Dor23, as in the previous review; no layer added, removed or reordered, so the arrangement was not compared.

Research link: Layers 0–5 and 7–9 state the main theorems of Dor, Forum Math. Pi 11 (2023) (Dor23 Theorems 2.2 and 3.52, §4); Layers 6 and 10 those of Dor's 2021 preprint on global parabolic induction. Rests on the README's summary and references and on Dor23 and Dor21 as read.

## Not verifiable

- Arm67, recorded as paywalled and cited by locator only; it now enters through FunctionFieldArithmetic §0.4, which cites it for odd p.
- The proof sketches of FunctionFieldArithmetic §§6.9 and 7.7 were read for their statements and hypotheses only; they belong to that roadmap on `main`.
- The description's totals for the whole pull request (72 gaps, 64 units, 15 suppliers, 26 consumers) and its New units table were not recounted beyond the file count of C03.

## Source issues

- none

## For the human reviewers

- none
