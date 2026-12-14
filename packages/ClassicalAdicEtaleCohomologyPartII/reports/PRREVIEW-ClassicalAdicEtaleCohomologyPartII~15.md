# Review of ClassicalAdicEtaleCohomologyPartII (pull request #6292 at 00ef3d5)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 4 changed lines since `c5d46a6`. The change makes §7.7 cite AdicSpacesPartIV §R4.4a for its big smooth étale site, in the statement and in the *Needs:* line. That section exists at this head. For X = Spa(K, K°) it gives exactly the site of smooth rigid K-spaces that §7.7 uses, over every complete rank-one K, so in particular over the algebraically closed K of §7.7. Its Check at an algebraically closed K agrees with §7.7's value at Spa K. There are no findings. There are three small corrections, none blocking: the new supplier is missing from the supplier contracts, and two remarks are carried over on untouched text (the inherited supplier gaps and the extraction line numbers in locators). Nothing is left for a human to decide.

## C01 — The change adds AdicSpacesPartIV as a supplier of §7.7, but neither `## Exact supplier contracts` nor the Dependencies of Layer 7 names it

The supplier contracts are where a reader looks to see what this roadmap takes from each other roadmap. After this change they have no `### From TauCetiRoadmap.AdicSpacesPartIV` subsection, and the Dependencies paragraph of Layer 7 (line 1170) also does not mention AdicSpacesPartIV. A reader who uses either list will not see that §7.7 now relies on §R4.4a. Elsewhere, the description says that "supplier contracts name the new sections", but in this folder they do not.

The smallest repair is a short subsection after `### From TauCetiRoadmap.AdicSpacesPartII`. For example: "§R4.4a supplies the big smooth étale site SmRig_{K,ét} of smooth rigid K-spaces with jointly surjective étale coverings, and the continuous and cocontinuous inclusion of the small étale site; §7.7 uses it for X = Spa(K, K°)." It would also help to append "AdicSpacesPartIV §R4.4a for the big smooth étale site of §7.7" to the Layer 7 Dependencies paragraph.

## C02 — Untouched text: the supplier contracts still carry eleven supplier gaps inherited from main

The contracts still state eleven statements as "What <Supplier> must provide (gap:…)":

- `valuation-formal-proper-mapping`, `finite-formal-quotients` and `polystable-uniformization-zigzag`, for AdicSpacesPartIII (lines 1224–1234);
- `finite-branched-covers` and `proper-generic-smoothness`, for AdicSpacesPartV (lines 1282–1284);
- `valuation-upper-shriek`, `valuation-duality-amplitude` and `valuation-canonical-reflexivity`, for SchemeAndStackFoundations (lines 1300–1304);
- `general-nearby-coherence` and `integral-toric-field-extension`, for PadicHodgeTheory (lines 1328–1330);
- `quasi-excellent-direct-images`, for EtaleCohomologyFoundations (line 1354).

The repair would state each one in its supplier as a new section at the end of the layer the contract names, and cite it by its id. The layers are SchemeAndStackFoundations after §2.21, AdicSpacesPartIII R2, AdicSpacesPartV RZ.1 and RZ.2, PadicHodgeTheory Layer 2 and EtaleCohomologyFoundations F. A statement that is special to this roadmap could instead be stated here. All eleven gaps were already on main, so this does not block.

## C03 — Untouched text: 145 source locators end with a line number of a text extraction that no reader can resolve

Examples are "Z line 831" in §1.1 and "BH line 1102" in §7.5. There are three in Heuer's text, "H line 802", two of them on lines 1150 and 1166; line 1150 is the statement of §7.7 that this change edits. A reader holding the arXiv or published text has no such line numbers. Each one stands beside a theorem number and a printed page, which locate the statement without it. Deleting the "<key> line N" parts therefore loses nothing. On line 1150 it could be done in this pull request, since the line is already edited.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| §7.7 (changed: site now AdicSpacesPartIV §R4.4a) | Z=∅; Z=pt; Z two points; Z=ℙ¹, m=2; Z=pt, Y=ℙ¹, m=2; n=1 | ∅: all sheaves 0. pt: R⁰=Λ, Rᵐ=0 (m>0). Two points: R⁰=Λ². ℙ¹: R²=constant Λ(−1). pt×ℙ¹: H²=Λ(−1), sheaf 0. n=1: zero ring, all 0 | statement and its three Checks agree | none |
| §7.7 against §R4.4a Check (alg. closed K) | X=Spa K, K=C; value of Rᵐg_* at Spa K | every covering sieve of Spa C maximal ⇒ sheafification keeps the presheaf value: Rᵐg_*(ℤ/n)(Spa C)=Hᵐ(Z,ℤ/n), as §7.7 asserts | consistent | none |
| AdicSpacesPartIV §R4.4a (cited supplier) | K=ℚ_p, L=ℚ_p(√p); X=∅ | Spa L→Spa ℚ_p: a covering with no section (no ℚ_p-map L→ℚ_p), so the sieve is not maximal; ∅ is covered by the empty family | non-closed K needs the Galois-module base sheaf, as §7.7's route says | none |
| ClassicalAdicEtaleCohomology §§1.1–1.4 (cited by §7.7; this PR edits them) | word diff since c5d46a6 | 5 needs pointers "layer R4" → §R4.3/§R4.8; §1.2 gains a pointer to §1.11; no statement changed | still supplies the étale and pro-étale coefficients | none |
| §7.6, via the §7.7 route (BH Theorem 3.15, printed p. 20) | g=id; n=1; p∤n vs n=pᵃ | id: exchange is identity; n=1: 0→0; source splits into Huber's prime-to-p case and Lemma 3.25 | hypotheses match source (cartesian, f proper, D^(b)_zc) | none |
| §7.5 (BH Lemma 3.25, printed p. 25) | a=1, X=ℙ¹, C′/C | H⁰=𝔽_p, H²=𝔽_p(−1) on both sides; source hypotheses C′/C/ℚ_p alg. closed, proper X/C, D^b_zc(X,ℤ/pᵃ) | matches | none |
| Headline `monomial_root_duality` (unchanged) | n=0, any m; n=1, p=2, m=1 | n=0: A=𝔽_p, A_m=𝔽_p via bijective Frobenius, τ(1)=1, Ext^k=0. n=1: A_1≅A⊕A/(t₁)⊕A/(t₀); 2-periodic resolution gives Ext^k(A/(t₁),A)=ker t₀/im t₁=(t₁)/(t₁)=0 | true | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §7.7 | ClassicalAdicEtaleCohomology §§1.1–1.4 | yes, at this head (headings lines 41, 190, 300, 395) | yes | only needs pointers changed in this PR |
| §7.7 | AdicSpacesPartIV §R4.4a | yes, added by this PR (line 430) | yes: SmRig_{K,ét} for X=Spa(K,K°), K any complete rank-one field; sheaves in universe u+1 with sheafification | not listed in the contracts (C01) |

- Change: 2 lines of README replaced (statement and *Needs:* of §7.7). No heading, layer or Lean declaration removed, added or restated; layers at c5d46a6 all kept with their subjects.
- Previous review (of this folder on another pull request's head): no findings; its C01 and C02 are unrepaired in untouched text and are C02 and C03 here. Its C03 concerned that other pull request's description and does not apply to this one.
- Seeded sample: none of its targets lies in changed or affected text. Re-read nonetheless: §7.5 (BH Lemma 3.25, line 1102) and §7.6 (BH Theorem 3.15, line 864), with no defect. The others were not re-read.
- Cross-roadmap citations resolved: 2 rows above. Ownership: the big smooth étale site of rigid spaces is stated only by AdicSpacesPartIV §R4.4a (searched main and the open heads for SmRig, "big smooth étale" and "big étale site of smooth rigid"). The scheme big étale sites of ArithmeticGaloisDuality and PurityForFlatCohomology are other objects.
- Dependency check: `depcheck: 24 roadmaps, 112 edges, 0 problem(s)`; no UPWARD or CYCLE line. AdicSpacesPartIV is on main, and its README cites ClassicalAdicEtaleCohomologyPartII nowhere.
- Automatic checks: all passed at this head. No file outside the pull request's own folders changed.
- Elaboration: `lake env lean` on `TauCetiRoadmap/ClassicalAdicEtaleCohomologyPartII/Suggested.lean` gives one warning, `declaration uses 'sorry'` at line 89, and no error. The file is unchanged, and its 8 elaborated types lost no binder. The docstring's claim that §7.7 lacks the big smooth rigid étale site still holds at the pins: no declaration in Tau Ceti or in AdicSpacesPartIV/Suggested.lean.
- Pull-request text: the sentence "ClassicalAdicEtaleCohomologyPartII §7.7 takes its big smooth étale site from AdicSpacesPartIV §R4.4a", and the one saying each citation is added to the section's *Needs:* line, agree with the head. No range or whole-layer *Needs:* citation here takes in a new section of the ten roadmaps (only the contract heading "Layers R0–R1" of AdicSpacesPartII covers R1.10, which is unused).
- Overlap check: read ClassicalAdicEtaleCohomology, AInfCohomology, AdicSpacesPartV (and AdicSpacesPartIV §R4.4a, the new supplier); nothing shared. Open pull requests #4629 and #5417 also change this folder and merge cleanly with this head.
- Source independence: changed passages only. The 2 changed lines add a section citation and share no wording with any source. In addition, §§7.5–7.6 were compared with BH Lemma 3.25 and Theorem 3.15: they share only the forced statement vocabulary. Largest share: Z, 65 of the 145 line-tagged locators. Arrangement not compared, since no layer is added, removed or reordered.
- Research link: Layers 0–5 are the mod-p and p-adic Poincaré duality for smooth proper rigid spaces of Zavyalov (2021, Z). Layer 7 is the Zariski-constructible proper pushforward and base change of Bhatt–Hansen (2021, BH). §7.7 is the input of Heuer's p-adic Simpson correspondence (2025, H, Proposition 2.18). Rests on the README summary and on BH as read.

## Not verifiable

- H (Heuer 2025), Proposition 2.18 at the locator of §7.7: the source is settled as uncertified. Whether Heuer's site has exactly the jointly surjective étale coverings of §R4.4a was therefore not compared.

## Source issues

- none

## For the human reviewers

- none
