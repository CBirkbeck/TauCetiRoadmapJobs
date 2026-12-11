# Review of ChromaticHomotopyTheory (pull request #5314 at d35dedd)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 16 changed lines since `8671a3a`. The change replaces two supplier-gap contracts by citations of the new units GeneralizedCohomology G5.8 and EllipticCohomology E2.6 and corrects one citation of GeneralAlgebraicKTheoryPartII (§8.8 to §8.6); each new citation was opened at this head and states every clause of the contract it replaces, with hypotheses that cover Layer 0's and §4.2's use, and no layer or item of the README on `main` is removed or retitled. The folder is unchanged since the head the previous review read, which raised no finding. Accepted with no finding; two small corrections (one on untouched text, one on the description) and one format note on untouched text, none blocking. Nothing of scope is left for a human; one licence fact about three reference links is noted for them.

## C01 — Untouched text: Layer 5 still declares two supplier gaps, gap:elliptic-spectral-affineness and gap:spectral-ringed-sites

Both were on `main` and the change does not touch them, but §5.1's route ("spectral affineness and finite étale module base change") rests on two contracts that no roadmap states. They stand in §5.1's *Needs:* (line 390), the Layer 5 Dependencies (line 398) and the two "must provide" paragraphs of the supplier contracts (lines 470 and 488). At this head EllipticCohomology has no affineness statement for Otop, and EnhancedDerivedSheaves has no module category for an étale sheaf of E∞ rings on a stack.

The repair is the one this pull request applies to the other two gaps: state QCoh(M̄_ell,Otop)≃Mod_Tmf and QCoh(M_ell,Otop)≃Mod_TMF (mm, Theorem 7.2) as a new unit at the end of EllipticCohomology Layer 3, and the quasicoherent spectral modules with affine base change, étale descent, tensoring by spectra and the global-sections adjunction as a new unit at the end of the EnhancedDerivedSheaves E5 layer on module descent; then cite both in place of the tokens. Or state both in this roadmap ahead of §5.1. A separate pull request is the place for it.

## C02 — The description's note on other open pull requests leaves out four whose heads conflict with this README

The note "Other open pull requests that edit these READMEs" names #4172, #4355, #4628 and #4629, and the order given for this folder names #4355 and #4628. A trial merge of this head with each of #4186, #4189, #4349 and #4396 also conflicts in `TauCetiRoadmap/ChromaticHomotopyTheory/README.md`: their copy of this README is identical to #4355's (the same file content), which rewrites lines this pull request rewrites (the Layer 0 Dependencies and §4.2's *Needs:*). No order is stated against those four. One sentence would do: "#4186, #4189, #4349 and #4396 carry #4355's edit of ChromaticHomotopyTheory and are rebased onto this pull request as #4355 is."

## N01 — Untouched text: source locators given as line numbers of a text extraction

For example "csy line 1597" in §4.2 (line 251) and "lmmt line 398" in §3.1 (line 193), 116 line references in all, with the scheme described in the References preamble (line 514). A reader holding the arXiv or published text cannot resolve them; the theorem and page locators beside each already identify the passage, so the line numbers can be dropped in a separate pull request.

## Verified sound

Previous review (at 1b86216): no finding to repair. Its C01, C02 and N01 stand unchanged at this head (the folder and the description are the same) and are carried above.

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| G5.8 duality, cited at lines 79 and 458 | V=S_(p), X=Hℤ; V=S/p | π₀F(S_(p),Hℤ)=Hom(ℤ_(p),ℤ)=0 vs π₀(S_(p)∧Hℤ)=ℤ_(p); D_(p)(S/p)=Σ⁻¹S/p | p-local target needed; G5.8 states it; agrees with Layer 0 Check (line 65) | none |
| G5.8 compact ⇔ finite p-local ⇔ dualizable | S_(p); ⋁_(j≥0)S_(p) | [S_(p),⋁X_i]=⊕π₀X_i (compact in Sp_(p)); H₀(S_(p))=ℤ_(p) not finitely generated (not compact in Sp); wedge identity nonzero on every summand | agrees with Layer 0 Checks (lines 51, 55) | none |
| G5.8 filtered-colimit presentation | X=S_(p)[1/p]=Sℚ | Sℚ=hocolim(S_(p)→p→S_(p)→…), each term finite p-local; smashing localization commutes with hocolim | third clause of the removed contract is stated | none |
| E2.6 realization, cited at lines 13, 299, 351, 410, 486 | h=1, k=𝔽_p, Ĝ_m; h=2 Honda over 𝔽_(p²) | A=ℤ_p, 𝔾=ℤ_p^×, [−1]: +1 on π₀, −1 on π₂; Witt Frobenius ζ↦ζ^p≠ζ for ζ of order p²−1 | marking keeps π₀ and formal group; matches the removed contract's "universal formal-group map and deformation identification" | none |
| §4.2 ∞-semiadditivity, E_n clause (sample) | n=1, p=2; n=k=2; k>n | [2](z)=2z+z², rank 2=p¹; p^(binom(2,2))=p vs p^(nk)=p⁴; binom(n,k)=0 gives 1 | E2.6 supplies E_n with π₀ torsion-free, so p^(binom(n,k)) is rational nonzero in R_D^tf; csy Theorem 5.3.1 (line 3882) | none |
| §4.2 π-finite fibre comparison | n=1: BC_p→*, K(C_p,2)→* | reduced K(1)-rank p−1≥1; p^(binom(1,2))=1, reduced rank 0 | n-connectivity needed; csy Theorem 5.3.5 (line 3930) states n≥0, π-finite n-connected fibres | none |
| §3.1 Serre filtration (sample, untouched) | F=*, X=Y; Y=* | E²_(s,t)=H_s(Y;E_t), the Atiyah–Hirzebruch case; E²_(0,t)=E_t(F_+), collapses | lmmt proof of Prop. 2.11(ii) (line 398) and bhm Lemma 3.5 (line 258) use this spectral sequence | none |
| §4.1 raw Tate spectrum (sample, untouched) | p=2, 3 | ((1+z)²−1)/z=2+z, z=−2 gives ℚ₂; z²+3z+3 Eisenstein gives ℚ₃(ζ₃) | cm-tate Remark 2.8 (line 129) gives the nonvanishing across heights | none |
| §4.3 sharp bound (sample, untouched) | n=1: K(ℤ/p,2) vs BC_p | 2-connective and K(1)-acyclic vs 1-connective with reduced rank p−1 | lmmt Remark 2.12 (line 406): m=n+1 | none |
| §4.4 weak-ring criterion (sample, untouched) | R=Hℚ, n=0; R=H𝔽_p | all four hold; K(∞)⊗R≠0 and H̃_(n+1)(K(C_p,n+1);𝔽_p)=𝔽_p | csy Theorem 5.4.4 (line 4036) has three conditions, Remark 5.4.5 (line 4060) the fourth; both cited | none |
| §5.1 Galois extension (sample; N=3 case named at line 410) | N=1, 2, 3 | orders 1, (4−1)(4−2)=6, (9−1)(9−3)=48 | mm Definition 7.3 (line 1758), Theorem 7.6 (line 1801): faithful GL₂(ℤ/n)-Galois | none |
| line 410's "§8.6" | former-number table of GeneralAlgebraicKTheoryPartII; its §8.6 | table row: former §8.8 → §8.6; §8.6 "Supersingular fixed-point description", its Needs holds the level-three request | citation correct | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Layer 0 Dependencies (line 79) | GeneralizedCohomology G5.8 | yes, "5.8 Finite p-local spectra and p-local duality (G5.8)" | yes: compact ⇔ finite p-local ⇔ dualizable, filtered-colimit presentation, duality against p-local targets, retract statement | every clause of the removed contract |
| Layer 0 Dependencies (line 79) | GeneralizedCohomology G2–G3, G5.1; BordismFormalGroups F6.1; AlgebraicTopology Stage 4 | yes | yes | unchanged items |
| §4.2 *Needs:* (line 299) | EllipticCohomology E2.6 | yes, Layer 2 item 6 | yes: marked E∞ ring E(k,Γ₀) for every height h≥1 and perfect k, functoriality, 𝔾(k,Γ₀)-action | — |
| §4.2 *Needs:* (line 299) | GeneralAlgebraicKTheoryPartII §§4.4, 4.14, 4.22, 4.24; BordismFormalGroups F1/F3/F5, F6.2–F6.3, F6.5; EnhancedDerivedSheaves E3; StableHomotopyKTheory §3.18 | yes | yes | unchanged items |
| Layer 4 Dependencies (line 351) | EllipticCohomology E2, including E2.6 | yes | yes | other items unchanged |
| Scope (line 410) | EllipticCohomology E2.6; GeneralAlgebraicKTheoryPartII §8.6 | yes; yes | yes; yes (level-three request in its Needs) | former §8.8 |
| Contracts (line 458) | GeneralizedCohomology G5.8 | yes | yes | — |
| Contracts (line 486) | EllipticCohomology E2.6 | yes | yes: semilinear action, W(σ) on W(k), marking preserved | — |
| Summary (line 13) | EllipticCohomology (Otop, level stacks, E-theories) | E3, E6, E2.6 | yes | — |

- Downstream use: §4.2's ∞-semiadditivity of K(n)-local E_n-modules, 5 clauses: prime p and n≥1 → Conventions; E_n over perfect k as an E∞ ring → EllipticCohomology E2.6; K(n) and its localization → BordismFormalGroups F6.1, F6.3; local module category and norms → BordismFormalGroups F6.5, EnhancedDerivedSheaves E3; bootstrap → §4.2 itself.
- Source locators checked against the text: 12 (lmmt Proposition 2.11 and Remark 2.12; bhm Lemma 3.5; cm-tate Remark 2.8; csy Theorem 5.3.1, Theorem 5.3.5, Lemma 5.1.7, Corollary 5.1.9, Theorem 5.4.4, Remark 5.4.5; mm Definition 7.3, Theorem 7.6); printed pages agree with those cited.
- Cross-roadmap citations of the changed lines resolved at this head: G5.8, E2.6 and GeneralAlgebraicKTheoryPartII §8.6 read in full; both suppliers list this roadmap among their consumers (GeneralizedCohomology line 4764, EllipticCohomology line 2157).
- Record: 6 layers at the merge base, 6 at the head, none removed or retitled; no heading changed; `Suggested.lean` unchanged.
- Duplication: on `main` only BordismFormalGroups and GeneralAlgebraicKTheoryPartII mention finite p-local spectra, as a notion they use; neither states the compactness or duality theorem. The Goerss–Hopkins–Miller realization is assigned to EllipticCohomology by BordismFormalGroups. No second owner.
- Open pull requests: #4186, #4189, #4349, #4355, #4396, #4628 and #4629 each conflict with this head in this README on a trial merge; the first five carry one identical copy of the file, the last two another. None drops an id this README cites.
- Dependency check: `depcheck: 28 roadmaps, 128 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `TauCetiRoadmap/ChromaticHomotopyTheory/Suggested.lean` gives no output, exit 0; the file declares nothing (every headline is named in its docstring as not statable, with the missing carriers), so there is no declaration to `#check` or probe. Changes outside the pull request's ten folders: none.

Overlap check: read GeneralAlgebraicKTheoryPartII (this head and the open heads), BordismFormalGroups and StableHomotopyKTheoryPartII. Shared objects and owners: Morava E-theories at every finite height, EllipticCohomology E2.6; finite p-local spectra and p-local duality, GeneralizedCohomology G5.8; TMF[1/3]→TMF(3), this roadmap's §5.1 (GeneralAlgebraicKTheoryPartII §8.6 keeps its request on EllipticCohomology, since citing §5.1 would close a cycle).

Source independence: 7 changed passages compared with 2 sources (goerss Theorem 3.6 and its surroundings, csy §5.3), none shared; changed passages only; largest share csy, 25 of 68 keyed locators; arrangement not compared, since the diff adds, removes or reorders no layer.

Research link: Layer 4 states the Carmeli–Schlank–Yanovski theorems on higher semiadditivity (csy 2018, Theorems 5.3.1, 5.3.5, 5.4.4) and the sharp bound of Land–Mathew–Meier–Tamme (lmmt 2020, Remark 2.12); Layer 5 the Mathew–Meier Galois extensions (mm 2013, Theorem 7.6); Part II targets Burklund–Hahn–Levy–Schlank (bhls 2023). Rests on the README's summary and those sources as read.

## Not verifiable

- hs, greenlees-sadofsky, hesselholt-ku: settled as uncertified, no text to read; no changed line cites them (§4.1's and Layer 0's locators into them were not checked).

Automatic checks set aside as false positives: a run of the checks that is not told which folders the pull request revises reports the changes to its nine other roadmap folders as edits outside this roadmap's folder; those folders are the pull request's own and each has its own review.

## Source issues

- none

## For the human reviewers

- Licence: the References link hs (line 517), greenlees-sadofsky (line 526) and hesselholt-ku (line 527) to copies in the "otherpapers" folder of Douglas Ravenel's university page; Ravenel is not an author of these, and the manifest records all three as uncertified. Untouched by this change.
