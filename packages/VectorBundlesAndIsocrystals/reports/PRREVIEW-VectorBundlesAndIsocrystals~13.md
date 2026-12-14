# Review of VectorBundlesAndIsocrystals (pull request #4629 at 279a23c)

**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of 44 changed lines since `ceea316`. The change is the merge of `main`, which brings Layer 5's two new units (*Countable inverse systems of BC objects* and *Bounded period targets of BC maps*) with their Dependencies, consumer and supplier-contract sentences, and one repair of the pull request's own, in Layer 5's Dependencies. Both units were read against Colmez–Nizioł Remark 3.15 and Corollary 3.18 and their Checks recomputed; the citations of LocallyAnalyticDistributions §§0.0 and 0.2 and of the Tau Ceti Mittag-Leffler theorem resolve. No finding. There are three small corrections and two format notes, none blocking; nothing is left for a human beyond the final approval.

## C01 — The description's entry for this roadmap says Layer 5's "other blocks use one another and stay one block", but the head now has a group there that no other block uses

With `main` merged, Layer 5 ends with the group *Countable limits and bounded period targets* (line 1622) and its two units. They need *Artinian property of BC*, *Dimension and the abelian BC category*, *Exact faithful Banach realization*, *Sympathetic Vector Spaces* and *Finite-Dimensional Banach–Colmez presentations*, and no unit of the layer needs them, so they are not part of the mutually dependent block the sentence describes; they stay unnumbered, and CstConjectureForDaggerVarieties §§4.1 and 4.3 and VectorBundlesAndIsocrystalsPartII §§6.1 and 6.4 cite them by title. The entry would be right with one more sentence: "The group *Countable limits and bounded period targets*, which comes from `main` and only uses that block, keeps its place at the end of Layer 5 without a number and is cited by the titles of its two units."

## C02 — Layer 5's Dependencies (line 1666) name Layers 1–3 and §6.1 but not Layers 0 and 4, though its units use §0.5 and §§4.1–4.3

Carried from the previous review, on a line this head edits twice. §5.1's *Needs:* line cites §0.5; *Small-slope resolutions of positive bundles* uses §4.2's classification and Hom/Ext calculus, *Étale positive-slope presentations* uses §4.1's base change of the HN filtration, and *The tilted coherent heart* uses §4.3. The line would be right as "*Needs:* Layers 0–4; the family HN and local-system targets of §6.1 …".

## C03 — *VS Hom vanishing from torsion period modules* still asks for "a bounded-image lemma for arbitrary natural maps" in prose, and that lemma is now a unit of the same layer that its *Needs:* line does not cite

An implementer of the Hom-vanishing unit (line 1552) reads that the `B_dR` case "requires a bounded-image lemma for arbitrary natural maps" and finds no pointer, while *Bounded period targets of BC maps* (line 1648) states exactly that lemma for every BC object and says of itself that in the torsion case it is this unit's bounded-image step. The new unit needs only *Sympathetic Vector Spaces* and *Finite-Dimensional Banach–Colmez presentations*, so the edge creates no cycle. Appending "[Bounded period targets of BC maps](#bounded-period-targets-of-bc-maps)" to the *Needs:* line at line 1558 would close it.

## N01 — In *Bounded period targets of BC maps* (line 1650), "the content is that one N serves every `Λ`" undersells the statement

Uniformity over the elements of a single `W(Λ)` is already the point at `Λ = C`, where the unit's third Check (a source that is not BC) fails. "one N serves every element of every `W(Λ)`" would say what is meant.

## N02 — The third bullet of *Countable inverse systems of BC objects* (line 1634) says "the left heart", while LocallyAnalyticDistributions §0.0 constructs two

§0.0 builds a nonseparated and a Hausdorff left heart. All terms here are Fréchet and `ker δ_Λ` is closed, so the statement holds in both; "in either left heart" would remove the choice.

## Deferred findings

- D01 — resolved: BunGAndNewtonStrata's supplier paragraph (line 1881) now lists “Slope-dependent cohomology vanishing” among the Layer 5 units; VStackSheavesAndLisseCategories' four citations say Layer 5 as well.

## Previous findings

The previous report had no finding (R); its small corrections and question are accounted for here.

- C01 — not repaired in this folder: deferred (D01), and now resolved there: BunGAndNewtonStrata line 1881 reads "Layer 5, “Two-term Banach–Colmez geometry”, “Ordinary Banach–Colmez properness”, “Quotients by contracting automorphisms” and “Slope-dependent cohomology vanishing”".
- C02 — repaired: line 1666 reads "the family HN and local-system targets of §6.1 for general two-term geometry"; the sentence appended on `main` about LocallyAnalyticDistributions §§0.0 and 0.2 is kept after it.
- C03 — not repaired: line 1666 still opens "*Needs:* Layers 1–3;". Written again as C02.
- Question (BunGAndNewtonStrata §§2.8 and 4.8 and the `H¹` vanishing) — concerns that folder's *Needs:* lines; not asked again here.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| *Countable inverse systems of BC objects*: `δ_Λ` onto, kernel the limit | constant tower `ℚ_p`; `W_n=ℚ_p^n` with projections; `V_n=⊕_{j≥n}ℚ_p` | `a_n=−Σ_{k<n}b_k` gives `a_n−a_{n+1}=b_n`, kernel constants; limit `ℚ_p^ℕ` ∋ `(p^{−n})`; `lim¹=ℚ_p^ℕ/ℚ_p^{(ℕ)}≠0`, images never stabilise | true; negative control separates BC from VS | none |
| same, Mittag-Leffler step | chain `im(f_{n,m})`, m≥n | BC abelian, images are subobjects, descending; CN Remark 3.15(i): dimension then height stabilise | stationary; source at p. 16 supports it | none |
| same, left cohomology of `[∏→∏]` | LocallyAnalyticDistributions §0.0 truncations in degrees 0, 1 | `H̃¹=[coim δ→∏]=[∏/ker δ→∏]`, an isomorphism by open mapping, so 0; `H̃⁰=[0→ker δ]`; kernel closed, so Hausdorff heart too | true in both hearts | N02 |
| *Bounded period targets of BC maps* | `W=ℚ_p`, `b=t^{−3}`; torsion `B_dR⁺`-Module; constant VS `ℚ_p^{(ℕ)}`, `e_k↦t^{−k}` | image `ℚ_p·t^{−3}`: N=3 holds, N=2 fails; `f=0` by CN Cor. 3.18(ii), N=0; image contains every `t^{−k}`, no N | true; statement is the step in CN's proof of 3.18(ii), p. 18 | N01, C03 |
| Layer 5 Dependencies (line 1666) | what the two-term block takes from Layer 6 | constant-polygon splitting and local systems, both §6.1; vanishing unit is in Layer 5; Layers 0 and 4 absent | "§6.1" correct; list incomplete | C02 |
| Downstream consumers sentence (line 2071) | the four cited sections | CstConjectureForDaggerVarieties §§4.1, 4.3 *Needs:* (lines 719, 747) and VectorBundlesAndIsocrystalsPartII §§6.1, 6.4 (lines 1048, 1093) cite the units by title | true | none |

The rows for untouched statements stand as in the previous review, of `ceea316`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Layer 5, *Countable inverse systems of BC objects* | LocallyAnalyticDistributions §0.0 (Left hearts and strict exactness) | yes, on main | yes: both left hearts, the truncations with `coim(d_(n−1))→E_n`, the fully faithful embedding `V↦[0→V]`, strict monomorphisms are classical | says "the left heart" (N02) |
| Layer 5, *Countable inverse systems of BC objects* | LocallyAnalyticDistributions §0.2 (Fréchet open mapping) | yes, on main | yes: a continuous linear surjection of Fréchet spaces over a complete nontrivially valued field is open | covers `ℚ_p` |
| Layer 5 Dependencies | LocallyAnalyticDistributions §§0.0 and 0.2 | yes | yes, as above | sentence from main, kept through the merge |
| Exact supplier contracts | LocallyAnalyticDistributions §§0.0, 0.2 | yes | yes, as above | supplier is earlier in the merge order and does not cite this roadmap |

- Source locators checked against the text: 2 (Colmez–Nizioł author copy: Remark 3.15, printed p. 16; Corollary 3.18 with its proof, printed p. 18). None of the fifteen sampled sections lies in a changed passage; their text is unchanged since the head at which they were checked.
- Library declarations opened at the pin: `TauCeti.ModuleTower.shift_surjective_of_isMittagLeffler` (`TauCeti/Algebra/Category/ModuleCat/Tower/MittagLeffler/Basic.lean`): the shift map of a Mittag-Leffler tower of modules is surjective, as the unit uses it.
- Cross-roadmap citations resolved: 2 supplier sections (three places), 4 consumer sections, the 6 in-page anchors of the two new *Needs:* lines (all headings present at this head), and the 5 citations of the moved vanishing unit in BunGAndNewtonStrata and VStackSheavesAndLisseCategories.
- Record: 7 layers at the merge base and at the head, none removed or retitled; the two new units are those of `main`, unaltered.
- Automatic checks: all passed. Dependency check: `depcheck: 24 roadmaps, 114 edges, 0 problem(s)`, no UPWARD or CYCLE line.
- Elaboration of `TauCetiRoadmap/VectorBundlesAndIsocrystals/Suggested.lean`: one warning, `declaration uses sorry` at line 81. The file is unchanged since the merge base, so the one-tactic probe was not rerun; the elaborated signatures of its 4 declarations show no lost binder.
- Changes outside the folder: 92 files, all `README.md` or `Suggested.lean` of the roadmap folders the pull request lists as its own.
- Description: the entry for this roadmap agrees with the head except for the sentence of C01. Another open pull request changes this roadmap and merges cleanly with this head.

Overlap check: read VectorBundlesAndIsocrystalsPartII, RelativeFarguesFontaine, RelativeFarguesFontainePartII, CstConjectureForDaggerVarieties and PadicHodgeTheory; nothing shared: the two new units are owned here and cited by title from CstConjectureForDaggerVarieties and VectorBundlesAndIsocrystalsPartII, and the left hearts and open mapping theorem are owned by LocallyAnalyticDistributions and cited.

Source independence: changed passages only. 4 passages compared with 1 source (the statement and the route of each new unit against Colmez–Nizioł Remark 3.15 and the proof of Corollary 3.18); none shared beyond formulas and the source's terms (5 consecutive words at most). Largest share FS, 43 of 156 linked locators. No layer was added, removed or reordered, so the arrangement was not compared.

Research link: Layers 2–6 are the vector-bundle, Banach–Colmez and family foundations of Fargues–Scholze's geometrization of local Langlands (2021, Ch. II) and of Fargues–Fontaine's classification (Astérisque 406, 2018); Layer 5's classical category is that of Colmez–Nizioł. This rests on the README's summary and references and on FS Ch. II.

## Not verifiable

- Colmez's Lemme 7.10 (reference [10] of Colmez–Nizioł), which the proof of Corollary 3.18 uses for the presentation of a BC of dimension 1 by Graphs of additive elements: not opened; the README cites Colmez–Nizioł's proof for it and says the description comes with the source.
- FS, CS and Ked printed pages in untouched text: as in the previous review.

## Source issues

- none

## For the human reviewers

- none
