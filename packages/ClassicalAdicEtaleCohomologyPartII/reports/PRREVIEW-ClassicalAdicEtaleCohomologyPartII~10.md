# Review of ClassicalAdicEtaleCohomologyPartII (pull request #5304 at 82c775f)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 22 changed lines since `88b1f7a`. The change replaces the reduced-model-cofinality and refined-formal-algebraization contracts with citations of AdicSpacesPartIII §§R2.12 and R2.13, which this pull request adds; I read both sections at this head against what §§1.4, 1.6, 1.7 and 5.1 use, and the sampled locators of §§1.4, 1.6, 1.7 and 5.1 against Zavyalov's text. There is no finding. There are three small corrections (the relative-dimension clause attributed to R2.13, the locator for cofinality, the inherited supplier gaps), two format notes and one question for the author. Nothing is left for a human to decide.

## C01 — The contract line says R2.13 gives A of pure relative dimension d, but R2.13 states pure dimension d only for A[1/ϖ]

An implementer of §1.4's route opens R2.13 to find that Spec A has pure relative dimension d over O_K, which the reflexivity of the scheme canonical sheaf needs (Z Theorem 2.5.5, p. 24, is stated for a model of pure dimension d, and its proof calls on Z Lemma B.5). R2.13 says only that "`A[1/ϖ]` is smooth over `K` of pure relative dimension `d`"; the clause on A itself is Z Lemma B.5(3), p. 89, which R2.13 cites and does not restate. The sentence at fault is the one on R2.13 under From TauCetiRoadmap.AdicSpacesPartIII (line 1230): "smooth generic fibre and pure relative dimension d".

Nothing fails: the completion of A is B, so A/𝔪A = B/𝔪B, and the special fibre of Spf B has pure dimension d by Z Corollary B.4, p. 89; both readings give the same A. The smallest repair is "smooth generic fibre of pure dimension d, its special fibre being that of Spf B" in line 1230.

## C02 — Z Theorem 2.7.1, the locator given for cofinality, states only the equivalence; cofinality is Z Theorem B.9

The sentence on R2.12 (line 1228) ends "so these models are cofinal among admissible models of each qcqs reduced rigid K-space (Z Theorem 2.7.1, pp.25–26)". Theorem 2.7.1 (p. 25) states the equivalence of the localized category with qcqs reduced rigid spaces. That every admissible model of a reduced space receives a rig-isomorphism from a model with reduced special fibre, which is what §§1.7 and 5.1 use, is the existence half of Z Theorem B.9, p. 90 (a finite rig-isomorphism whose source has reduced special fibre); the proof of 2.7.1 calls on it. A reader checking the cofinality clause at the locator does not find it there.

R2.12 at this head already separates the two ("Theorem 2.7.1 … for (ii); Theorem B.9, p. 90, for (i)"). Add "Z Theorem B.9, p. 90" for the cofinality clause in line 1228 to match.

## C03 — Untouched text: eleven supplier contracts inherited from main still stand as gaps

In the README, under Exact supplier contracts and in the Needs lines that name them: valuation-formal-proper-mapping, finite-formal-quotients and polystable-uniformization-zigzag (AdicSpacesPartIII); finite-branched-covers and proper-generic-smoothness (AdicSpacesPartV); valuation-upper-shriek, valuation-duality-amplitude and valuation-canonical-reflexivity (SchemeAndStackFoundations); general-nearby-coherence and integral-toric-field-extension (PadicHodgeTheory); quasi-excellent-direct-images (EtaleCohomologyFoundations). The change leaves them as they were on main. Each would be stated in its supplier as a new section at the end of the named layer and cited from here, or stated in this roadmap if it is special to it. That is a separate pull request's work and does not block this one.

## N01 — The changed lines cite sources by line numbers of a private text extraction

"Z line 1125", "Z line 4217", "Z line 4253", "FQ line 756", "FQ line 1349", "Z line 3188" and "U line 169" (lines 288, 1228, 1230 and 1236) cannot be used by a reader holding the arXiv PDF. The theorem numbers and printed pages beside them already locate each result, so the "line N" parts can go.

## N02 — Untouched text: the same extraction line numbers recur throughout the README

They stand in about ninety more lines of the layers and the References (for example "Z line 987" in §1.4 and "Z line 3640" in §5.1), a convention the References paragraph declares. A separate pull request could drop them in favour of the theorem numbers and pages already given.

## Questions for the author

- The description's table of declarations not closed lists only valuation-formal-proper-mapping for this roadmap. The roadmap keeps two more contracts declared on AdicSpacesPartIII, finite-formal-quotients (FQ Remark 3.3.3, Theorems 3.3.4 and 4.4.1) and polystable-uniformization-zigzag (Z Theorem 4.4.1), which this pull request neither closes nor gives a reason for leaving. Were they deliberately outside its "98 requests in this area"? The description does not say how that set was chosen, so I could not tell.

## Verified sound

**Previous review.** The previous review of this folder (at `bcc3230`) had no finding, so none is carried over. The folder is unchanged since that head. Its small corrections on line 1230 ("smooth generic fibre and pure relative dimension d") and line 1228 ("(Z Theorem 2.7.1, pp.25–26, Z line 1125)") stand as written and are C01 and C02 above; the supplier half of the second is repaired, R2.12 now citing Theorem B.9 for clause (i). The inherited gaps and the two format notes are unchanged.

**Supplier citations of the changed sections.**

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §1.4 (route, Needs) | AdicSpacesPartIII §R2.13 | yes, Layer R2 at this head | yes: flat f.p. A, completion ≅ B, A[1/ϖ] smooth pure d, any complete rank-one K | special-fibre dimension via Z Cor. B.4 (C01) |
| §1.4 (Needs) | AdicSpacesPartIII §§F0.8, R2.8 | yes, main and this head | yes: formal GAGA; formal completions of schemes | unchanged items |
| §1.4 (Needs) | SchemeAndStackFoundations §0.6 | yes, main | yes, with the inherited reflexivity contract | C03 |
| §1.6 (route, Needs) | AdicSpacesPartIII §R2.13 | yes | yes: algebraically closed K is a special case | none |
| §1.6 (Needs) | AdicSpacesPartIII §§F0.8, R2.8 | yes | yes | unchanged items |
| §1.7 (Check, Needs) | AdicSpacesPartIII §R2.12 | yes | yes: (i) cofinality, (ii) equivalence; K algebraically closed as §1.7 assumes; its own Check gives the ℚ_p(√p) non-example | none |
| §1.7 (Needs) | AdicSpacesPartIII §§R2.2–R2.8 | yes, main | yes: admissible models, blow-ups, Raynaud localization | unchanged |
| §5.1 (route, Needs) | AdicSpacesPartIII §R2.12 | yes | yes: over C, a reduced-fibre model below any model, hence a common dominating one | none |
| §5.1 (Needs) | AdicSpacesPartIII §§R2.2–R2.8 | yes, main | yes: R2.6 gives the properness comparison the route names | unchanged |
| Contracts, line 1228 | AdicSpacesPartIII §R2.12 | yes | yes | locator (C02) |
| Contracts, line 1230 | AdicSpacesPartIII §R2.13 | yes | yes, up to the special-fibre clause | C01 |

**Adversarial pass.**

| Statement | Instances tried | One side | Other side | Result; change |
|---|---|---|---|---|
| Line 1228: R2.12 gives reduced-model cofinality over algebraically closed K | A = O_C⟨T,S⟩/(S²−ϖ²T); closed disc and its blow-up in (T,ϖ) | A/𝔪A = k[T,S]/(S²), nonreduced; u=S/ϖ has u²=T, A_K=K⟨u⟩, A°_K=O_C⟨u⟩, fibre k[u] reduced, finite over A | disc: fibres A¹ and A¹∪P¹, both reduced, rig-isomorphic, not isomorphic: localization nontrivial | true; C02 |
| §1.7 Check: cofinality needs K algebraically closed | K=ℚ_p, L=ℚ_p(√p), p=2,3; base change to C | O_L/p = 𝔽_p[t]/(t²), t≠0, t²=0; Z Lemma B.7 forces a reduced-fibre model to equal O_L | L⊗C = C×C; Spf(O_C×O_C) has fibre k×k, reduced | true; none |
| Line 1230: R2.13 gives flat f.p. A with completion B, smooth generic fibre, pure relative dimension d | B=O_K⟨T,U⟩/(TU−ϖ), d=1; A′=A×K[x,z] | A=O_K[T,U]/(TU−ϖ): A[1/ϖ]=K[T,T⁻¹] dim 1; fibre k[T,U]/(TU) pure dim 1 | A′ flat f.p. (K=O_K[y]/(ϖy−1)), completion B, but generic fibre has a 2-dimensional component: purity clause has content | true; C01 |
| §1.4 reflexive recovery ω≅Glue_𝔘(ω) (sampled) | Spf O_C⟨T⟩ with 𝔘=D(T), 𝔘=∅; Spf O_C | O_C⟨T,T⁻¹⟩ ∩ C⟨T⟩ = O_C⟨T⟩ | 𝔘=∅ gives C⟨T⟩ ≠ O_C⟨T⟩ and C ≠ O_C: density needed, as Z Lemma 2.5.4 assumes | true; none |
| §1.6 canonical s_𝔛 (sampled) | point; torus algebraized by O_C[T,T⁻¹] via R2.13; U=T⁻¹ | s(1)=1; s(dlog T)=generic generator | dlog U = −dlog T on both sides; Z §2.7 fixes K algebraically closed, any characteristic | true; none |
| §1.7 coherent trace (sampled) | identity; r copies; T↦Tʳ, r=p in mixed characteristic | Tr=id; (1,0)↦1; Tr(dlog T)=dlog S | Tr(f^*dlog S)=r·dlog S since dlog S=r dlog T; value p at r=p, nonzero in K | true; none |
| §5.1 global almost trace (sampled) | Spa C; two points at p=2; P¹ | d=0: Tr=id; (1,1)↦1+1=0 | P¹: H² → O_Cᵃ/p(−1) needs target in degree 2 = shift [−2]; Z Def. 5.2.1's displayed [2d] contradicts its own composite ending in [−2d] | true; source misprint below |

- Source locators checked against the text: 11 in Z, namely Theorem 2.7.1 (p. 25) and its proof, Lemma 2.7.3 (p. 26), Theorem/Definition 2.7.6 (p. 27), Lemma 2.5.4 and Theorem 2.5.5 (pp. 22–24), Corollary B.4 and Lemma B.5 (p. 89), Lemma B.7 and Theorem B.9 (p. 90), Definition 5.2.1 and Lemma 5.2.2 (p. 75) (Z lines 1125, 1142, 1201, 987, 1032, 4212, 4217, 4253, 4268, 3640, 3648).
- Cross-roadmap citations resolved: AdicSpacesPartIII §§R2.12 and R2.13 at this head (they follow R2.11, the last unit of Layer R2 on main; main has no R2.12 of its own); §§F0.8 and R2.2–R2.8 on main; the supplier's consumer list names §§1.7 and 5.1 for R2.12 and §§1.4 and 1.6 for R2.13, matching the eight citing lines here.
- The record: the README at `88b1f7a` and at this head have the same 7 layers and headings; the diff changes eleven lines, removes no item or statement, and no line still names either closed contract. "All three AdicSpacesPartIII contracts" counts the three that remain (proper mapping, finite quotients, polystable zigzag).
- Automatic checks: all passed at this head. Dependency check rerun: "depcheck: 28 roadmaps, 135 edges, 0 problem(s)"; no upward edge, no cycle, no moved line.
- Elaboration: `lake env lean` on `Suggested.lean` exits 0 with the single warning "declaration uses `sorry`" (line 89). The file is unchanged since the merge base, so the 8 elaborated signatures are those accepted on main.
- Other open pull requests: the listed conflicts of #4186, #4189, #4349, #4355, #4396, #4628 and #4629 with this pull request lie in other folders' READMEs, none in this folder; the description gives this folder's order as this pull request, then #4355, then #4629. A trial merge of this head with `main` is clean. No id this README cites is dropped and no new id is added twice.
- Downstream-use check: not run; this is a review of the change, which alters no headline statement and no Lean declaration.

Overlap check: read ClassicalAdicEtaleCohomology, AdicSpacesPartV, AInfCohomology; nothing shared with the changed text (reduced-fibre cofinality and refined algebraization are owned by AdicSpacesPartIII §§R2.12–R2.13 alone; AdicSpacesPartIV F1.5 is the noetherian Elkik statement, as R2.13 says). The third list is empty.

Source independence: changed passages only; 6 passages compared (the R2.12 and R2.13 sentences, the §1.7 Check, the routes of §§1.4, 1.6 and 5.1) with 1 source, Z; none shared beyond statements that can be written one way (longest shared run 5 words); largest share Z, roughly half of the locators; arrangement not compared, since no layer is added, removed or reordered.

Research link: Layers 1–5 state Zavyalov's mod-p and p-adic Poincaré duality for smooth proper rigid spaces (Zavyalov 2021); Layer 7 is the Zariski-constructible proper base change of Bhatt–Hansen (2021), which Heuer (2025) uses for the p-adic Simpson correspondence. Rests on the README's Summary and References and on Z §5.2.

## Not verifiable

- H, Heuer, Proposition 2.18: settled as uncertified, and outside the changed text.
- The pull request's description was read as quoted for this head and as it stands now on a later head; the lines about this folder agree in both.

Automatic checks set aside as false positives: the check that a pull request changes nothing outside the roadmap folder under review, when run without the list of folders the pull request itself adds or revises, flags the READMEs of the other roadmap folders of this pull request; each of those folders is the pull request's own work with a review of its own, and none is a change outside this folder.

## Source issues

- **Misprint** in Z at Definition 5.2.1, p. 75: the displayed target of the global trace carries the shift [2d], while the composite that defines it ends in [−2d]; it should be [−2d]; affects nothing.

## For the human reviewers

- none
