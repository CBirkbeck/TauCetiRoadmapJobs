# Review of ChromaticHomotopyTheory (pull request #5314 at 1b86216)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 16 changed lines since `8671a3a`. The change replaces two supplier-gap contracts with citations of the new units GeneralizedCohomology G5.8 and EllipticCohomology E2.6, and corrects the GeneralAlgebraicKTheoryPartII "§8.8" citation to §8.6. Each new citation resolves at this head to a section that states every clause of the contract it replaces, with hypotheses covering §4.2's and Layer 0's use; no layer or item of the README on main is removed or retitled. Accepted with no finding; two small corrections (one on text the change does not touch, one on the description) and one format note on untouched text, none blocking. No question of scope is left for a human, and one licence fact about three reference links is noted for them.

## C01 — Untouched text: Layer 5 still declares two supplier gaps, gap:elliptic-spectral-affineness and gap:spectral-ringed-sites

These were already on `main` and the change does not touch them, but they leave §5.1's proof route, "spectral affineness and finite étale module base change", resting on contracts nobody states. They appear in §5.1's *Needs:* (line 390), the Layer 5 Dependencies (line 398) and the two "must provide" paragraphs under the EnhancedDerivedSheaves and EllipticCohomology contracts (lines 470 and 488). Neither supplier states them at this head: EllipticCohomology has no affineness statement for O^top, and EnhancedDerivedSheaves has no module category for an étale sheaf of E∞ rings on a stack.

The repair is the one this pull request applies to the other two gaps. Add the affineness QCoh(M̄_ell,O^top)≃Mod_Tmf and QCoh(M_ell,O^top)≃Mod_TMF (mm, Theorem 7.2, p.36) as a new section at the end of EllipticCohomology Layer 3. Add the spectral module category, with affine base change, étale descent, tensoring by spectra and the global-sections adjunction, at the end of an EnhancedDerivedSheaves E5 layer (E5:descent, on module descent, is the nearest). Then cite both in place of the tokens. Alternatively, state both in this roadmap ahead of §5.1.

## C02 — The description's note on other open pull requests leaves out four that rewrite lines this change also rewrites

The note under "Other open pull requests that edit these READMEs" names #4172, #4355, #4628 and #4629, and the merge-order paragraph orders this folder against #4355 and #4628 only. However, #4186, #4189, #4349 and #4396 carry the same README as #4355. Their version of `TauCetiRoadmap/ChromaticHomotopyTheory/README.md` is identical to #4355's, and it rewrites lines 79 and 299, which this pull request also rewrites, so their heads conflict with this one with no order stated. One added sentence would settle it, for example: "#4186, #4189, #4349 and #4396 carry #4355's edit of ChromaticHomotopyTheory and are rebased onto this pull request as #4355 is."

## N01 — Untouched text: 93 source locators are given as line numbers of a text extraction

Examples are "csy line 1597" in §4.2 (line 251) and "behrens line 1024" in Conventions (line 29), and the References preamble (line 514) describes the scheme. A reader holding the arXiv or published text cannot resolve these numbers. The theorem and page locators that stand beside each one already identify the passage, so the line numbers could be dropped in a separate pull request.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| G5.8 duality, cited at line 79 and line 458 | V=S_(p), X=Hℤ; V=S/p | π₀F(S_(p),Hℤ)=Hom(ℤ_(p),ℤ)=0 vs π₀(S_(p)∧Hℤ)=ℤ_(p); D(S/p)=Σ⁻¹S/p | needs a p-local target, as the Layer 0 Check (line 65) says | none |
| G5.8 compact ⇔ finite p-local | S_(p); ⋁_(j≥0)S_(p) | [S_(p),⋁X_i]=⊕π₀X_i, so compact in Sp_(p); H₀=ℤ_(p) not finitely generated, so not compact in Sp; identity of wedge hits every summand | agrees with Layer 0 Checks (lines 51, 55) | none |
| E2.6 realization, cited at lines 13, 299, 351, 410, 486 | h=1, k=𝔽_p, Ĝ_m; h=2 Honda over 𝔽₄ (p=2) | A=ℤ_p, 𝔾=ℤ_p^×, [−1] trivial on π₀, −1 on π₂; π₀=W(𝔽₄)[[u₁]], Frobenius ζ↦ζ²≠ζ (ζ³=1) | matches Conventions Check (line 39): ψ_(−1)u=−u, identity on π₀ | none |
| §4.2 ∞-semiadditivity, E_n clause | n=1, p=2; n=k=2 | [2](z)=2z+z², rank 2=p¹; p^(binom(2,2))=p vs p⁴; π₀E_n=W(k)[[u_i]] torsion-free, so p^n is rational and nonzero in R_D^tf | E2.6's marking supplies the π₀ and formal group the bootstrap uses | none |
| §4.2 height-zero boundary | H𝔽_q (q≠p) in S[1/p]-local spectra; csy Sp_T(0) | π₀(H𝔽_q^tC_q)=𝔽_q≠0; csy line 4103 sets Sp_T(0)=Sp_ℚ | README's n≥1 plus Sp_ℚ equals csy Theorem 5.3.1 for n≥0 | none |
| §4.2 π-finite fiber comparison | n=1: BC_p→*, K(C_p,2)→* | K(1)^*(BC_p) rank p, reduced rank p−1≥1; p^(binom(1,2))=1, reduced K(1)-homology of K(C_p,2) zero | n-connectivity needed and sufficient (csy Theorem 5.3.5, p.80) | none |
| §4.3 sharp bound (sample) | n=1: K(ℤ/p,2), BC_p | K(ℤ/p,2) 2-connective, acyclic; BC_p only 1-connective, reduced K(1)-rank p−1≠0 | lmmt Remark 2.12, p.10 gives m=n+1 | none |
| §4.4 weak-ring criterion (sample) | R=H𝔽_p; R=Hℚ, n=0 | H𝔽_p: K(∞)⊗R≠0, H̃_(n+1)(K(C_p,n+1);𝔽_p)=𝔽_p; Hℚ: S/p⊗Hℚ=0, all four hold | csy Theorem 5.4.4, p.83 has the four conditions | none |
| §5.1 Galois (sample; its N=3 case is named at line 410) | N=1, 2, 3 | orders 1, (4−1)(4−2)=6, (9−1)(9−3)=48 | mm Theorem 7.6, p.38 states the faithful GL₂(ℤ/n)-Galois extension | none |
| line 410's "§8.6" | GeneralAlgebraicKTheoryPartII former-number table and §8.6 | table maps former §8.8 to §8.6; §8.6's Needs carries the level-three request; no §8.8 heading at head | citation correct | none |
| §4.1 (sample, untouched) | p=2, 3 | ((1+z)²−1)/z=2+z, z=−2, ℚ₂; z²+3z+3 Eisenstein | consistent | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Layer 0 Dependencies (line 79) | GeneralizedCohomology G5.8 | yes, §5.8 at this head | yes: compact ⇔ finite p-local ⇔ dualizable, filtered-colimit presentation, duality with p-local targets | covers each clause of the removed contract |
| Layer 0 Dependencies (line 79) | GeneralizedCohomology G2–G3, G5.1 | yes | yes (G5.1 finite duality) | unchanged items |
| §4.2 *Needs:* (line 299) | EllipticCohomology E2.6 | yes, Layer 2 item 6 at this head | yes: E∞ E(k,Γ₀) at every height h≥1, perfect k, marked π₀ and formal group | its mapping-space bullet goes beyond goerss Theorem 3.6 as printed; §4.2 does not use it |
| §4.2 *Needs:* (line 299) | GeneralAlgebraicKTheoryPartII §§4.4, 4.14, 4.22, 4.24 | yes | yes, by statement title | unchanged items |
| §4.2 *Needs:* (line 299) | BordismFormalGroups F1/F3/F5, F6.2–F6.3, F6.5; EnhancedDerivedSheaves E3; StableHomotopyKTheory §3.18 | yes | yes, by title | unchanged items |
| Layer 4 Dependencies (line 351) | EllipticCohomology E2 with E2.6 | yes | yes | — |
| Layer 4 Dependencies (line 351) | GeneralizedCohomology G3.7, G5.4; StableHomotopyKTheoryPartII §§2.7, 7.2; RefinedTraceMethods §6.8; DGFloer §1.4 | yes | yes, by title | unchanged items |
| Scope (line 410) | GeneralAlgebraicKTheoryPartII §8.6 | yes | yes: its Needs holds the TMF[1/3]→TMF(3) request | former §8.8 |
| Contracts (line 458) | GeneralizedCohomology G5.8 | yes | yes | — |
| Contracts (line 486) | EllipticCohomology E2.6 | yes | yes: functor on FG_p reducing to (i,f), marking preserved | — |
| Summary (line 13) | EllipticCohomology O^top, level stacks, E-theories | E3, E6, E2.6 | yes | — |

- Downstream use: §4.2's ∞-semiadditivity of K(n)-local E_n-modules, 5 clauses: prime p, n≥1 → Conventions; E_n over perfect k, E∞ → EllipticCohomology E2.6; K(n) and L_K(n) → BordismFormalGroups F6.1, F6.3; module category → BordismFormalGroups F6.5, EnhancedDerivedSheaves E5; bootstrap → §4.2.
- Source locators checked against the text: 17 (csy 13: Lemma 3.1.2, Definitions 3.1.3, 3.1.5, 3.1.10, Theorem 4.3.10, Lemma 5.1.7, Corollary 5.1.9, Proposition 5.1.15, Corollary 5.1.17, Theorems 5.3.1, 5.3.5, 5.4.4, Corollary 5.3.7; mm Theorem 7.6; lmmt Remark 2.12; cm-tate Remark 2.8; goerss Theorem 3.6); printed pages equal the cited pages.
- Cross-roadmap citations of the changed lines resolved at this head: 35 sections in 10 roadmaps, all present.
- Record: 6 layers at the merge base, 6 at the head, none removed or retitled; no section tags in the README; no heading changed.
- Duplication: nothing on `main` or at the open heads states finite p-local spectra or all-height Lubin–Tate realization except G5.8 and E2.6; GeneralAlgebraicKTheoryPartII §6.1a consumes E2.6.
- Dependency check: `depcheck: 28 roadmaps, 128 edges, 0 problem(s)`: no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `TauCetiRoadmap/ChromaticHomotopyTheory/Suggested.lean` gives no output; the file is unchanged and declares nothing, so there is nothing to `#check`.
- Changes outside the listed folders: none.

Overlap check: read GeneralAlgebraicKTheoryPartII (main and the open heads), BordismFormalGroups and StableHomotopyKTheoryPartII. Shared objects and their owners: Morava E-theories at every height, EllipticCohomology E2.6; finite p-local spectra and p-local duality, GeneralizedCohomology G5.8; TMF[1/3]→TMF(3), this roadmap's §5.1 (GeneralAlgebraicKTheoryPartII §8.6 requests it from EllipticCohomology, which does not state it).

Source independence: 7 changed passages compared with 2 sources (goerss §3.3, csy §5.1), none shared; changed passages only; largest share csy, 39 of 93 locators; arrangement not compared, since no layer is added, removed or reordered.

Research link: Layer 4 states the Carmeli–Schlank–Yanovski theorems (csy 2018, Theorems 5.3.1, 5.3.5, 5.4.4) on higher semiadditivity, Layer 5 the Mathew–Meier Galois extension (mm 2013, Theorem 7.6), and Part II targets the Burklund–Hahn–Levy–Schlank telescope counterexamples (bhls 2023). The README's summary and those sources, read at the cited theorems, support this.

## Not verifiable

- Sample target 3.1: outside the changed and affected text, so its locators were not opened in this review of the change.
- hs, greenlees-sadofsky, hesselholt-ku: settled as uncertified, with no text to read; no changed line cites them.

Automatic checks set aside as false positives: a run of the checks that is not told which folders the pull request revises reports the changes to the nine other folders (AlgebraicTopology, CharacteristicClasses, EllipticCohomology, GeneralAlgebraicKTheoryPartII, GeneralizedCohomology, GeometricTopology, HermitianKTheoryOfPoincareCategories, IndexTheory, InverseGaloisAndArithmeticFundamentalGroupsPartII) as edits outside this roadmap's folder. Those folders are the pull request's own, and each has its own review.

## Source issues

- **Misprint** in csy at §5.1, the sentence introducing Lemma 5.1.7, p.73: the source spells "dualizable" without its "l"; it should read "dualizable"; affects nothing.

## For the human reviewers

- Licence: the References link hs (line 517), greenlees-sadofsky (line 526) and hesselholt-ku (line 527) to copies in the "otherpapers" folder of Douglas Ravenel's university page. Ravenel is not an author of these works, and the manifest records all three as uncertified.
