# Review of ArithmeticKTheoryPartII (pull request #5277 at a873d03)

**Verdict:** accepted

**Summary.** An incremental re-review of the two lines changed since `17a0a45`, and of the pull request's title and description against this head. The one changed sentence now takes "B finitely generated as an A-module", which is the hypothesis of SchemeKTheoryOperations §6.14 and repairs the previous small correction; it introduces no new problem. There are no findings. One small correction and two format notes remain, none blocking: ten supplier gaps inherited from `main`, extraction-line locators, and an identifier that another open pull request also adds to a supplier. The title and the quoted part of the description hold at this head for this roadmap. Nothing is left for a human to decide.

## C01 — Untouched text: ten supplier contracts are still declared as gaps

Lines 973, 989, 1027, 1037, 1043, 1057, 1059, 1065, 1079 and 1089 of `## Exact supplier contracts` each say what another roadmap "must provide", so the statements that §§0.4, 0.5, 4.2, 5.1, 7.3, 7.7 and Layer 8 rest on are stated nowhere yet. §0.4 itself still rests on one of them, the full-cyclotomic-cover descent asked of ArithmeticKTheory §6.11 (lines 105, 113, 973). All ten are on `main`; this pull request adds none and closes two (the Bernoulli criterion, now IntegralIwasawaTheory §12.7, and the duality transfer, now SchemeKTheoryOperations §6.14). The repair for each, in a separate pull request: state it in its supplier as a new section at the end of the layer the contract names and cite it, or state it here if it is special to this roadmap.

## N01 — Extraction-line locators remain

The statement and route of §0.4 (lines 103 and 105) still end "FGV line 667" and "FGV lines 667–704"; a reader holding FGV cannot resolve them, and "Proposition 2.15 and Remark 2.16, author copy pp. 15–16" beside them already gives the place. Would drop them; the form recurs in untouched locators throughout (95 lines of the README).

## N02 — SmoothRepresentationsOfLocalGroups §SR.5.4 is added by two open pull requests

This pull request and #4856 each add a unit numbered §SR.5.4 to SmoothRepresentationsOfLocalGroups: the second to merge renumbers its addition and its citations. This roadmap does not cite that section.

## Previous findings

- The previous review, of `17a0a45`, had no findings (no R-numbered point). Its small corrections and format notes:
- C01 (ten inherited gaps) — not repaired: ten "What … must provide" paragraphs stand at the lines listed above. Raised again as C01.
- C02 ("finitely generated over A") — repaired: line 983 reads "for Dedekind domains A⊂B with B finitely generated as an A-module, separable fraction-field extension and inverse different 𝔡_(B/A)⁻¹"; no new problem.
- N01 (extraction-line locators) — not repaired: lines 103 and 105 keep "FGV line 667" and "FGV lines 667–704". Raised again as N01.
- N02 (§SR.5.4 added twice) — unchanged; written again as N02.
- Seeded sample: none of the fifteen sampled targets (§§0.1, 0.5, 2.1, 3.3, 3.6, 4.2, 4.3, 6.3, 7.3, 7.4, 7.5, 7.7, 8.1, 8.2, 8.5) lies in the changed passage, which is a paragraph of the supplier contracts; the source locator of §0.4, which that paragraph serves, was read again (below).

## Verified sound

| Statement | Instances | This roadmap's side | Source or supplier side | Result |
|---|---|---|---|---|
| Contract paragraph, hypothesis on A⊂B (line 983, changed) | ℤ⊂ℤ[1/p]; ℤ⊂ℤ[ζ₃]; ℤ[1/3]⊂ℤ[1/3][ζ₃] | ℤ[1/p] is not a finite ℤ-module: now excluded. ℤ[ζ₃] free of rank 2; O′₃ free of rank 2 over ℤ[1/3]: both admitted | §6.14: "B finitely generated as an A-module", hence finitely generated projective, so restriction of scalars gives f_* | equal hypotheses; both uses covered |
| Same paragraph: f_*∘δ_(𝔡⁻¹)=δ_A∘f_*, principal case | ℤ⊂ℤ[i], P=B; q=3 | 𝔡⁻¹=½ℤ[i], x↦Tr(x·−) onto Hom_ℤ(ℤ[i],ℤ); 𝔡(ℤ[ζ₃]/ℤ)=(2ζ₃+1)=(√−3), norm 3 = disc | §6.14: 𝔡⁻¹≅Hom_A(B,A) by the trace; principal 𝔡 gives δ_B≃δ_(𝔡⁻¹) | agrees |
| Same paragraph: unit different over ℤ[1/p] | q=3, 9 | N(Φ_q′(ζ_q)) = 3 and 3⁹, powers of p, units once p is inverted | §6.14 needs only principal | principal |
| §0.4 route citing the paragraph (line 105) | q odd | uses transfer O′_q→ℤ[1/p] and O_q→ℤ, each a finite module extension | FGV Remark 2.16: transfer K_*(O_q;ℤ/q)→K_*(ℤ;ℤ/q) commutes with ψ⁻¹ since the different is principal | supported |

The rows for untouched statements stand as in the previous review, of `17a0a45`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Supplier contracts, SchemeKTheoryOperations paragraph (line 983, changed) | SchemeKTheoryOperations §6.14 | yes, on `main` and at this head (the pull request does not change that folder), "Duality involutions and finite transfers" | yes: δ_ω for invertible ω; Dedekind A⊂B with B a finitely generated A-module and separable fraction fields; f_*∘δ_(𝔡⁻¹)=δ_A∘f_*; principal case; smash with any spectrum; π_mδ_R=ψ⁻¹ for R regular noetherian of finite Krull dimension | the supplier's consumer list names §0.4 of this roadmap |
| §0.4 (lines 105, 113), which the changed paragraph serves | SchemeKTheoryOperations §§6.1, 6.9–6.11, 6.14 | yes | yes, as in the previous review; unchanged lines | — |

- Source locators checked against the text: 1 (FGV Proposition 2.15 and Remark 2.16, printed pp. 15–16, FGV lines 667–682): the coinvariant isomorphisms for O′_q over ℤ[1/p], q odd, and the remark on transfer and ψ⁻¹ through the principal different.
- Supplier text opened: SchemeKTheoryOperations §6.14, its Dedekind paragraph and its transfer paragraph (A→B making B a finitely generated projective A-module); IntegralIwasawaTheory §12.7 exists at this head ("The rational field and Bernoulli numerators").
- Cross-roadmap citations of the changed line: 1, resolved; no citation of the README is found nowhere.
- Automatic checks: the worker's checks all passed. A rerun here without the list of the pull request's own folders reports files of the other 23 folders as lying outside this one; they are the pull request's own, and nothing outside the 24 folders changes. Dependency check: `depcheck: 36 roadmaps, 165 edges, 0 problem(s)`, no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `TauCetiRoadmap/ArithmeticKTheoryPartII/Suggested.lean` gives four `sorry` warnings (lines 61, 104, 135, 158) and nothing else; the file is unchanged since `17a0a45`.
- Record: against the merge base, 37 changed lines in the README (18 insertions, 19 deletions), no heading, layer or Lean declaration removed, added or retitled.
- The pull request's text against this head: the title's 37 holds (gap tokens closed against the merge base: 13+8+4+3+3+2+2+2 in 8 consumer READMEs, two of them this roadmap's); "35 new units in 16 supplier roadmaps" agrees with the table (35 in 16 rows); 25+4+1+7=37; "README files (24) and four Lean files" holds (24 and 4 counted); the sentence on `gap:duality-transfer` and §6.14 holds (lines 105, 113, 981, 983); the New-units row for IntegralIwasawaTheory §12.7 holds (lines 392, 394, 913, 921, 1069); the note on the Artin formula holds (§5.1 "the inverse of the product", the ℚ(√−23) Check at line 538, §6.2 "minus the identity", the contract kept at line 1027); "every contract is untouched except ArithmeticKTheoryPartII's" holds for this roadmap. No sentence contradicted; no removed section, declaration or supplier left unstated. The quote of the description is cut in the last note; what follows the cut was not read.
- Wording: the changed sentence was set beside FGV lines 675–682; nothing shared beyond the names of the objects.

Overlap check: read ArithmeticKTheory, KTheoryFiniteLocalFields, StableHomotopyKTheory (on main; the third list is empty); nothing shared by the changed passage: the duality involutions and the transfer comparison are owned by SchemeKTheoryOperations §6.14 and only cited here. The other open pull request that changes this folder, #5417, merges cleanly with this head.

Source independence: changed passages only; 1 changed passage compared with 1 source (FGV, Remark 2.16), none shared; largest share FGV, about 94 of 116 locators; no layer added, removed or reordered, so the arrangement was not compared.

Research link: the headline theorems are the main results of Feng–Galatius–Venkatesh, The Galois action on symplectic K-theory (2022), Theorems 7.8 and 8.1, resting on Borel (1974), Mirzaii–van der Kallen (2002) and the Mazur–Wiles Bernoulli criterion now cited from IntegralIwasawaTheory §12.7; from the README Summary and FGV §1.1.1.

## Not verifiable

- charney1987, Corollary 4.5 (§8.4): recorded as uncertified; untouched by this change.
- The part of the pull request's description after the cut of the quote: not available to this review.

## Source issues

- **Error** in FGV at Theorem 6.6(i), equation (6.3), p. 36: the source says the image of the translating line X under its arithmetic Artin map (2.11) is the class of the sum over Φ of w_(στ)⁻¹σw_τ; it should be the inverse class, since for ℚ(√−23), identity type and σ restricting to Frobenius at 𝔭 over 2, the conjugate of ℂ/O is ℂ/𝔭⁻¹; affects a stated result.
- **Error** in FGV at §7.3, the formula after (7.19), p. 42: the source says the cocycle α(σ,x) is the class of σ⊗x; it should be minus that class once (6.3) carries its inverse, by the source's own relation (7.17); affects the proof.
- **Gap** in FGV at Theorem 8.1 and its proof, p. 48: the source allows p = max n_j and says p ≥ n_i makes ch_(n_i) p-integral; it should require p > max n_j, since ch_p of a line bundle is c₁^p/p!; affects a stated result.

## For the human reviewers

- none
