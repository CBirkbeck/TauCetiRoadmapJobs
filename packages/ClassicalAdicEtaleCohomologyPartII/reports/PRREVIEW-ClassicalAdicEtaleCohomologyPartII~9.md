# Review of ClassicalAdicEtaleCohomologyPartII (pull request #5304 at bcc3230)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 22 changed lines since `88b1f7a`. The change replaces the reduced-model-cofinality and refined-formal-algebraization contracts with citations of AdicSpacesPartIII §§R2.12 and R2.13, which this pull request adds. I checked those two sections against what §§1.4, 1.6, 1.7 and 5.1 use, and checked the sampled locators of §§1.4, 1.6 and 5.1 against Zavyalov's text. There is no finding. There are three small corrections: the relative-dimension clause attributed to R2.13, the locator for cofinality, and the inherited supplier gaps. There are also two format notes and one question for the author. Nothing is left for a human to decide.

## C01 — The contract line says R2.13 gives A of pure relative dimension d, but R2.13 states pure dimension d only for A[1/ϖ]

Someone implementing §1.4's route opens R2.13 to find that Spec A has pure relative dimension d over O_K. Reflexivity of the scheme canonical sheaf needs that property: Z Theorem 2.3.7, p. 17, assumes it, and the valuation-canonical-reflexivity contract asks for a "pure-d scheme". R2.13 says only that "`A[1/ϖ]` is smooth over K of pure relative dimension `d`". The special-fibre half is missing. That half is Z Lemma B.5(3), p. 89, which R2.13 cites but does not restate. The line at fault is the sentence under From TauCetiRoadmap.AdicSpacesPartIII (line 1230): "smooth generic fibre and pure relative dimension d".

Nothing fails. Because Â ≅ B, A/𝔪A = B/𝔪B, and the special fibre of Spf B has pure dimension d by Z Corollary B.4, p. 89. Either reading therefore gives the same A. The smallest repair is to write "smooth generic fibre of pure dimension d, its special fibre being that of Spf B" in line 1230. Alternatively, R2.13 could carry Z's clause (3) as it stands.

## C02 — Z Theorem 2.7.1, the locator given for cofinality, states only the equivalence; cofinality is Z Theorem B.9

The sentence on R2.12 (line 1228) ends "so these models are cofinal among admissible models of each qcqs reduced rigid K-space (Z Theorem 2.7.1, pp.25–26)". Theorem 2.7.1 (p. 25) states only the equivalence of the localized categories. Cofinality, meaning that every admissible model X of a reduced X_K receives a rig-isomorphism from a model with reduced special fibre, does not follow from that equivalence alone. It is the existence half of Z Theorem B.9, pp. 90–91: over algebraically closed K there is a finite rig-isomorphism X̃ → X whose source has reduced special fibre. The proof of 2.7.1 calls on B.9.

Cofinality is what §§1.7 and 5.1 use, so a reader checking them against the locator will not find it. Z's own §5.2 (p. 75) invokes 2.7.1 for the dominating model in the same way. Add "Z Theorem B.9, pp. 90–91" for the cofinality clause. R2.12(i) carries the same single locator.

## C03 — Untouched text: eleven supplier contracts inherited from main still stand as gaps

These are in the README, under Exact supplier contracts and in the Needs lines that name them: valuation-formal-proper-mapping, finite-formal-quotients and polystable-uniformization-zigzag (AdicSpacesPartIII); finite-branched-covers and proper-generic-smoothness (AdicSpacesPartV); valuation-upper-shriek, valuation-duality-amplitude and valuation-canonical-reflexivity (SchemeAndStackFoundations); general-nearby-coherence and integral-toric-field-extension (PadicHodgeTheory); quasi-excellent-direct-images (EtaleCohomologyFoundations). The change leaves them as they were on main. Each would be stated in its supplier as a new section at the end of the named layer and cited from here, or stated in this roadmap if it is special to it. This is a separate pull request's work and does not block this one.

## N01 — The changed lines cite sources by line numbers of a private text extraction

The changed lines cite Z, FQ and U by line numbers: "Z line 1125", "Z line 4217", "Z line 4253", "FQ line 756", "FQ line 1349", "Z line 3188" and "U line 169" (lines 288, 1228, 1230 and 1236). A reader holding the arXiv PDF cannot use them. The theorem numbers and printed pages beside them already locate each result, so the "line N" parts can go.

## N02 — Untouched text: the same extraction line numbers recur throughout the README

They appear in about 140 more places in the layers and the References (for example "Z line 831" in §1.1). The References paragraph declares this convention. A separate pull request could drop them in favour of the theorem numbers and pages already given.

## Questions for the author

- The description's table of declarations not closed lists only valuation-formal-proper-mapping for this roadmap. The roadmap also keeps two other contracts declared on AdicSpacesPartIII: finite-formal-quotients (FQ Remark 3.3.3, Theorems 3.3.4 and 4.4.1) and polystable-uniformization-zigzag (Z Theorem 4.4.1). This pull request neither closes them nor gives a reason for leaving them. Were they deliberately left out of its "98 requests in this area"? The description does not say how that set was chosen, so I could not tell.

## Verified sound

**Previous review.** The previous review of this folder had no finding, so nothing is carried over.

**Supplier citations of the changed sections.**

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §1.4 (route, Needs) | AdicSpacesPartIII §R2.13 | yes, Layer R2 at this head | yes: flat f.p. A, Â≅B, A[1/ϖ] smooth pure d over any complete rank-one K | special-fibre dimension via Z Cor. B.4 (C01) |
| §1.4 (Needs) | AdicSpacesPartIII §§F0.8, R2.8 | yes, main | yes: formal GAGA and completion of schemes | unchanged items |
| §1.4 (Needs) | SchemeAndStackFoundations §0.6 | yes, main ("Reflexive sheaves, reflexive hulls and Hartogs") | yes, with the inherited contract | C03 |
| §1.6 (route, Needs) | AdicSpacesPartIII §R2.13 | yes | yes: K algebraically closed is a special case | none |
| §1.7 (Check, Needs) | AdicSpacesPartIII §R2.12 | yes | yes: (i) cofinality, (ii) equivalence, K algebraically closed, as §1.7 assumes | locator (C02) |
| §1.7 (Needs) | AdicSpacesPartIII §§R2.2–R2.8 | yes, main | yes: Raynaud localization (R2.5) | unchanged |
| §5.1 (route, Needs) | AdicSpacesPartIII §R2.12 | yes | yes: over C, essential surjectivity and dominating models | none |
| §5.1 (route) | AdicSpacesPartIII §R2.6 | yes, main (formal-rigid-properness-comparison) | yes: proper iff generic fibre proper | "properness comparison" |
| Contracts, line 1228 | AdicSpacesPartIII §R2.12 | yes | yes | C02 |
| Contracts, line 1230 | AdicSpacesPartIII §R2.13 | yes | yes, up to the special-fibre clause | C01 |

**Adversarial pass.**

| Statement | Instances tried | One side | Other side | Result; change |
|---|---|---|---|---|
| Line 1228: R2.12 gives reduced-model cofinality, K algebraically closed | closed disc over C; X = Spf O_C⟨T,S⟩/(S²−ϖ²T) | Spf O_C⟨T⟩ and its (T,ϖ)-blow-up: special fibres A¹ and A¹∪P¹, both reduced, rig-isomorphic, not isomorphic | X has special fibre k[T,S]/(S²); T=u², S=ϖu gives finite rig-iso Spf O_C⟨u⟩→X, reduced fibre (Z Thm B.9) | true; C02 |
| §1.7 Check: R2.12 needs K algebraically closed | K=ℚ_p, L=ℚ_p(√p), p=2 and 3; base change to C | O_L/p = 𝔽_p[t]/(t²), t≠0 with t²=0 for p=2,3; Z Lemma B.7 forces any model to be O_L | L⊗C = C×C; model Spf(O_C×O_C) has special fibre k×k, reduced | true; none |
| Line 1230: R2.13 gives flat f.p. A, Â≅B, smooth generic fibre, pure relative dimension d | B=O_K⟨T,U⟩/(TU−ϖ), d=1; B=O_K, d=0; A′=A×K[x,z] | A=O_K[T,U]/(TU−ϖ): A[1/ϖ]=K[T,T⁻¹], dim 1; special fibre k[T,U]/(TU), pure dim 1 | A′ is flat f.p. with completion B, but A′[1/ϖ] has a 2-dimensional component: the pure-d clause has content | true; C01 |
| §1.4 Hartogs for ω and reflexive F (sampled) | 𝔛=Spf O_C⟨T⟩ with 𝔘=D(T) and 𝔘=∅; Spf O_C | O_C⟨T,T⁻¹⟩ ∩ C⟨T⟩ = O_C⟨T⟩: sections recovered | 𝔘=∅ gives C⟨T⟩ ≠ O_C⟨T⟩, and C ≠ O_C on Spf O_C: density needed (Z Lemma 2.5.4) | true; none |
| §1.6 canonical s_𝔛 (sampled) | point; torus via R2.13; U=T⁻¹; K of characteristic p | s(1)=1; Spf O_C⟨T,T⁻¹⟩ algebraized by O_C[T,T⁻¹]; s(dlog T)=dlog T | dU/U = −dT/T on both sides; Z §2.7 fixes only K algebraically closed, any characteristic | true; none |
| §5.1 global almost trace (sampled) | Spa C; two points; ℙ¹; p=2 | d=0: model Spf O_C, Tr=id; (a,b)↦a+b, so (1,1)↦0 at p=2 | ℙ¹: H² maps to O_C^a/p(−1) in degree 2=2d; Z Def. 5.2.1's displayed [2d] puts it in degree −2 | true; source misprint below |
| Headline `monomial_root_duality` (unchanged) | n=0 any p; n=1, p=2, m=1 | n=0: A=𝔽_p, τ=id, Ext^k=0 for k>0 | n=1: odd t₀-powers span a summand ≅A/(t₁); Ext¹=ker t₀/im t₁=0; τ(t₀²)=t₀ | true; none |

- Source locators checked against the text: 14 in Z, namely Theorem 2.7.1 (p. 25); Lemmas 2.7.3 and 2.7.5 with Remark 2.7.4 (pp. 26–27); Lemmas 2.5.3–2.5.4 and Theorem 2.5.5 (pp. 22–24); Theorem 2.3.7 (p. 17); Corollary B.4 and Lemma B.5 (p. 89); Lemma B.7 and Theorem B.9 (pp. 90–91); Definitions 5.2.1 and 5.2.3 with Lemma 5.2.2 (pp. 75–76); and the qcqs convention in §1.4, footnote 4 (p. 7).
- Library at the pins: the pinned Tau Ceti `TauCeti/AlgebraicGeometry/FormalScheme/` has no admissible models, generic fibres, rig-isomorphisms or algebraization, and the pinned Mathlib has no formal schemes. R2.12 and R2.13 duplicate nothing there. Elkik algebraization elsewhere (AdicSpacesPartIV F1.5, AdicEtaleGeometry A1.0.4) is noetherian only.
- Cross-roadmap citations resolved: 9 (AdicSpacesPartIII §§R2.12 and R2.13 at this head; §§F0.8, R2.2–R2.8 and R2.6 on main; SchemeAndStackFoundations §0.6 on main; AdicSpacesPartIV F1.5 and AdicEtaleGeometry A1.0.4 for ownership; ClassicalAdicEtaleCohomology's relative curve case of the reduced fibre theorem).
- The record: the README at `88b1f7a` and at this head have the same 7 layers and the same headings. All 8 lines that named either contract now cite R2.12 or R2.13, and no item or statement is removed. The Layer 1 Dependencies paragraph and the scope paragraph stay true.
- Automatic checks: every check passed at this head. My rerun of the dependency check printed "depcheck: 30 roadmaps, 152 edges, 0 problem(s)": no upward edge, no cycle and no moved line.
- Elaboration: `lake env lean` on `Suggested.lean` exits 0 with one warning, "declaration uses `sorry`" at line 89. The file is unchanged since the merge base.
- Other open pull requests that change this folder: the heads of #4186, #4628 and #4629 edit lines 94, 174, 1074 and 1198, none of the lines changed here. The description fixes the order for this folder (#4355, then #4629, then this one). No id this README cites is dropped, and no new id is added twice.
- Downstream-use check: not run, since this is a review of the change and the diff changes no headline statement or `Suggested.lean`.

Overlap check: read ClassicalAdicEtaleCohomology (on main and at its open revisions), AdicSpacesPartV and AInfCohomology. Nothing is shared with the changed text. ClassicalAdicEtaleCohomology states only the relative curve case of the reduced fibre theorem, after a rig-étale cover. AInfCohomology §AI.6.6 uses the theorem without stating it. The third list is empty.

Source independence: changed passages only. I compared 6 passages (the R2.12 and R2.13 sentences, the §1.7 Check, and the routes of §§1.4, 1.6 and 5.1) with 1 source, Z. Nothing is shared beyond theorem statements that can be written only one way; the longest shared run is "flat finitely presented O_K-algebra A", 5 words. Z has the largest share of locators, about 63 of 120. The arrangement was not compared, because no layer was added, removed or reordered.

Research link: Layers 1–5 state Zavyalov's mod-p and p-adic Poincaré duality for smooth proper rigid spaces (Zavyalov, arXiv 2021, v3 2024). Layer 7 is Bhatt–Hansen's Zariski-constructible proper base change (2021), whose constant-sheaf consequence Heuer (2025) uses for the p-adic Simpson correspondence. This rests on the README's Summary and References, and on Z §5.2.

## Not verifiable

- H, Heuer, Proposition 2.18: settled as uncertified, and outside the changed text.
- The description I read in full is from the pull request at a later head than bcc3230; the quoted portion agrees with it. The step-8 check rests on the shared text.

Automatic checks set aside as false positives: the check that a pull request changes nothing outside the roadmap folder under review (it keeps a review from passing edits to other roadmaps unread) flagged 24 files in the other roadmap folders of this pull request when it was run without the list of the folders the pull request adds or revises. Each of those folders is this pull request's own work and has a review of its own, so none of the 24 files is a change outside this folder; run with that list, the same check passes.

## Source issues

- **Misprint** in Z at Definition 5.2.1, p. 75: the displayed target of the global trace has shift [2d], while the composite defining it ends in [−2d]; it should be [−2d]; affects nothing.
- **Misprint** in Z at Lemma 2.7.3, proof, Step 2, p. 26: two consecutive isomorphisms in the displayed chain are each called "the third"; the last should be "the fourth"; affects nothing.

## For the human reviewers

- none
