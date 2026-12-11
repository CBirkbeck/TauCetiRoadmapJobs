# Review of ChromaticHomotopyTheory (pull request #5314 at a493cbc)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since `d35dedd`, which the previous review accepted with no finding, and this round reads the pull request's title and description against the head. Every sentence of the description that concerns this roadmap agrees with the head: the two gap contracts replaced by citations of GeneralizedCohomology G5.8 and EllipticCohomology E2 item 6, the corrected citation of GeneralAlgebraicKTheoryPartII §8.6, and the count of 14 closed declarations. The suppliers' texts changed since `d35dedd`, and G5.8, E2 item 6 and §8.6 still state what this README uses. Accepted with no finding; one small correction and one format note, both on untouched text and carried from the previous review, neither blocking. One licence fact is noted for the human reviewers.

## C01 — Untouched text: Layer 5 still declares two supplier gaps, gap:elliptic-spectral-affineness and gap:spectral-ringed-sites

Both were on `main` and the change does not touch them, but §5.1's route (spectral affineness and finite étale module base change) rests on two contracts that no roadmap states. They stand in §5.1's *Needs:* (line 390), the Layer 5 Dependencies (line 398) and the two "must provide" paragraphs of the supplier contracts (lines 470 and 488). At this head EllipticCohomology has no affineness statement for Otop, and EnhancedDerivedSheaves has no module category for an étale sheaf of E∞ rings on a stack.

The repair is the one this pull request applies to the other two gaps: state QCoh(M̄_ell,Otop)≃Mod_Tmf and QCoh(M_ell,Otop)≃Mod_TMF (mm, Theorem 7.2) as a new unit at the end of EllipticCohomology Layer 3, and the quasicoherent spectral modules with affine base change, étale descent, tensoring by spectra and the global-sections adjunction as a new unit at the end of the EnhancedDerivedSheaves E5 layer on module descent; then cite both in place of the tokens. Or state both in this roadmap ahead of §5.1. A separate pull request is the place for it; the description already says that it does not take up every declaration against these suppliers.

## N01 — Untouched text: source locators given as line numbers of a text extraction

For example "csy line 1597" in §4.2 (line 251) and "lmmt line 398" in §3.1 (line 193), with the scheme described in the References preamble (line 514). A reader holding the arXiv or published text cannot resolve them; the theorem and page locators beside each already identify the passage, so the line numbers can be dropped in a separate pull request.

## Previous findings

- none — the previous report (at `d35dedd`) raised no finding (no R01).
- Its C01 (two inherited gaps) and N01 (line-number locators) concern untouched text and stand unchanged; they are carried above.
- Its C02 (the description named no order against #4186, #4189, #4349 and #4396) — repaired: the description now says they "contain #4355's commits and conflict with this pull request in the same four READMEs as #4355 … they are rebased onto this pull request as #4355 is."

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| G5.8 duality D_(p)V∧X≃F(V,X), cited at lines 79 and 458 (supplier text re-read at this head) | V=S_(p), X=Hℤ (not p-local); V=S/p, X=S_(p) | π₀F(S_(p),Hℤ)=Hom(ℤ_(p),ℤ)=0 vs π₀(S_(p)∧Hℤ)=ℤ_(p); D_(p)(S/p)=Σ⁻¹S/p, biduality Σ⁻¹Σ S/p=S/p | p-local target needed, and G5.8 states it | none |
| G5.8 compact ⇔ finite p-local ⇔ dualizable | S_(p) in Sp_(p) and in Sp; ⋁_(j≥0)S_(p) | [S_(p),⋁X_i]=⊕π₀X_i for p-local X_i; H₀(S_(p))=ℤ_(p) not finitely generated over ℤ; identity of the infinite wedge nonzero on every summand | compactness is relative to Sp_(p), as stated | none |
| E2 item 6 (text changed since `d35dedd`: locators per clause, convention note), cited at lines 13, 299, 351, 410, 486 | composition (i′,f′)∘(i,f); h=1, k=𝔽_p, Ĝ_m; Honda h=2 over 𝔽_(p²) | f′∘i′^*f: i′^*i^*Γ₀→i′^*Γ₀′→Γ₀″, well typed; 𝔾=ℤ_p^×, [−1]: +1 on π₀, −1 on π₂; Witt Frobenius ζ↦ζ^p≠ζ, ζ of order p²−1 | still states marked realization and 𝔾-action at every h≥1, perfect k; contract at line 486 covered | none |
| Scope's "§8.6" (line 410) | GeneralAlgebraicKTheoryPartII former-number table; §8.6 heading and *Needs:* | "8.6 Supersingular fixed-point description"; its *Needs:* still holds the level-three request on EllipticCohomology; order of GL₂(𝔽₃)=(9−1)(9−3)=48 | citation correct; description's sentence true | none |
| Description: "14 gap declarations become ordinary citations" | gap tokens at the merge base minus those at the head, per consumer README | 2 (this roadmap) + 6 (GeneralAlgebraicKTheoryPartII) + 1 (HermitianKTheoryOfPoincareCategories) + 1 (IndexTheory) + 4 (InverseGaloisAndArithmeticFundamentalGroupsPartII) = 14 | title and count agree with the head | none |
| Description: "19 new units in 5 supplier roadmaps" | its own table | 7+2+6+2+2=19 | consistent | none |

The rows for the untouched statements (§§3.1, 4.1–4.4, 5.1) stand as in the previous review, of `d35dedd`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Layer 0 Dependencies (line 79), contracts (line 458) | GeneralizedCohomology G5.8 | yes, "5.8 Finite p-local spectra and p-local duality (G5.8)" | yes: the three equivalent conditions, the filtered-colimit presentation, duality against p-local targets, the retract statement | G5.8 itself unchanged since `d35dedd` |
| §4.2 *Needs:* (line 299), Layer 4 Dependencies (line 351), contracts (line 486) | EllipticCohomology E2.6 | yes, Layer 2 item 6 | yes: E(k,Γ₀) for every h≥1 and perfect k, functoriality, 𝔾(k,Γ₀)-action, marking preserved | reworded since `d35dedd`; clauses kept |
| Scope (line 410) | GeneralAlgebraicKTheoryPartII §8.6 | yes | yes (the level-three request is in its *Needs:*) | former §8.8 |

- The pull request's text: the title and every sentence of the description that names this roadmap (the table row for G5.8 and E2 item 6, the corrected §8.6 citation, the reason `elliptic-level-three-galois` stays open, the note on #4186, #4189, #4349, #4396) were read against the head; none is contradicted. The folder's change against `main` is 16 lines, no heading and no Lean declaration removed or added, 6 layers before and after.
- Folder since `d35dedd`: 0 changed lines. Outside the folder since `d35dedd`: seven files, all in the pull request's own folders; those bearing on this roadmap (EllipticCohomology E2 item 6, GeneralAlgebraicKTheoryPartII §§6.3, 8.5–8.6, GeneralizedCohomology contracts) were read.
- Cross-roadmap citations resolved at this head: 3 (G5.8, E2 item 6, §8.6); both suppliers list this roadmap among their consumers (GeneralizedCohomology line 4764, EllipticCohomology line 2163).
- Dependency check: `depcheck: 28 roadmaps, 128 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed at this head. Elaboration: `lake env lean` on `TauCetiRoadmap/ChromaticHomotopyTheory/Suggested.lean` gives no output, exit 0; the file declares nothing (each headline is named in its docstring as not statable), so there is nothing to `#check` or probe.
- Changes outside the pull request's ten roadmap folders: none.
- Open pull requests: none drops an id this README cites; #4186, #4189, #4349, #4355, #4396, #4628 and #4629 conflict in this README, and the description states the order.

Overlap check: read GeneralAlgebraicKTheoryPartII (this head), BordismFormalGroups and StableHomotopyKTheoryPartII. Shared objects and owners, as in the previous review: Morava E-theories at every finite height, EllipticCohomology E2 item 6; finite p-local spectra and p-local duality, GeneralizedCohomology G5.8; TMF[1/3]→TMF(3), this roadmap's §5.1 (GeneralAlgebraicKTheoryPartII §8.6 keeps its request on EllipticCohomology, since citing §5.1 would close a cycle). The Lubin–Tate mapping property that GeneralAlgebraicKTheoryPartII §6.3 now owns is not stated here.

Source independence: changed passages only; the folder has no changed passage since `d35dedd`, so 0 passages were compared anew (the previous review compared 7 changed passages with 2 sources, none shared); largest share csy, 25 of 68 keyed locators; arrangement not compared, since the diff adds, removes or reorders no layer.

Research link: Layer 4 states the Carmeli–Schlank–Yanovski theorems on higher semiadditivity (csy 2018, Theorems 5.3.1, 5.3.5, 5.4.4) and the sharp bound of Land–Mathew–Meier–Tamme (lmmt 2020, Remark 2.12); Layer 5 the Mathew–Meier Galois extensions (mm 2013, Theorem 7.6); Part II targets Burklund–Hahn–Levy–Schlank (bhls 2023). Rests on the README's summary and those sources as read.

## Not verifiable

- hs, greenlees-sadofsky, hesselholt-ku: settled as uncertified, no text to read; no changed line cites them.
- The description's statements about the nine other folders (beyond the counts above) are left to those folders' reviews.

## Source issues

- none

## For the human reviewers

- Licence: the References link hs (line 517), greenlees-sadofsky (line 526) and hesselholt-ku (line 527) to copies in the "otherpapers" folder of Douglas Ravenel's university page; Ravenel is not an author of these, and the manifest records all three as uncertified. Untouched by this change.
