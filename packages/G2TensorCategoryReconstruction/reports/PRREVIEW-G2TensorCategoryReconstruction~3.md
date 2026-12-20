# Review of G2TensorCategoryReconstruction (pull request #6762 at 17247a9)

**Verdict:** needs changes

**Summary.** Changes are needed, for three reasons. Section 5.2 asks for a proof that no level beyond `k=−2,1,2,4,9,12` has a fusion-ring automorphism, and for levels with `3∤(k+12)` no source proves that (the source's own claim is false there, as the README's new computation shows and this review reproduces up to `k=30`). Section 4.1 builds the category of a system of F-symbols and its braidings again, which PresentationsOfMonoidalCategories on main and the pinned Tau Ceti already have; and §4.3 presents the Birman–Murakami–Wenzl algebra that the open BMWAlgebras roadmap also presents. Both findings of the previous review are repaired. There are three small corrections and one format note, none blocking, and two facts for the human reviewers.

## R01 (P2) — "No level outside this list has a nontrivial automorphism" has no proof in any cited source when `3∤(k+12)`, and the source's own statement of it is false there

Section 5.2 (lines 520–530) lists the levels in `−2≤k≤30` whose fusion ring has a nontrivial automorphism and then asks to "prove that no level outside this list has a nontrivial automorphism, so that for every other level the marked and unmarked classifications agree". An implementer has nothing to follow for that sentence beyond `k=30`, and the unmarked classification of §5.2 rests on it.

The section's only locator for it is [G3] Theorem 6.9, whose proof says that the fusion ring has nontrivial automorphisms only for `k=9` and `k=12` and attributes this to Gannon's classification for affine fusion rings (G3 line 1388). The rings with `3∤(k+12)` are not among the affine G₂ rings (those are the levels `3|k`), and the claim is false for them: recomputing the rings from the root datum by the Kac–Walton formula, I find, as the README does, an automorphism of order two at `k=1` (`Λ₁↔2Λ₁+Λ₂`), `k=2` (`Λ₁↔4Λ₁`, `Λ₂↔2Λ₂`, `3Λ₁↔2Λ₁+Λ₂`) and `k=4` (`Λ₁↔3Λ₂`, `2Λ₁↔2Λ₂`, `Λ₁+Λ₂↔3Λ₁+Λ₂`), order three at `k=9`, order two at `k=12` and `k=−2`, and only the identity at every other level from `−2` to `30`. So the README's list is right in that range, but for `3∤(k+12)` and `k>30` the statement is a computation extrapolated, with no proof to cite.

The smallest change: split the sentence. For `3|k` cite the affine classification that [G3] cites. For `3∤(k+12)` either give the statement a route of its own with its inputs (for instance: an automorphism preserves Frobenius–Perron dimensions, which are the quantum dimensions at `Q=e^{2πi/(k+12)}`, and one shows that for `k>4` no other simple object has the dimension of `V` and the fusion rule of `V`), or state the marked-equals-unmarked conclusion for the levels whose automorphism group §5.2 determines and say that the general statement is not in the literature.

## R02 (P2) — Section 4.1 constructs the category of a system of F-symbols, its braidings and the extraction of normal forms, which PresentationsOfMonoidalCategories and the pinned Tau Ceti already have

Section 4.1 (lines 337–343) says: "Use the finite split matrix category with multiplicity-vector objects and the native matrix Hom spaces. Construct its tensor product, associator, unitors and duality", proves pentagon and hexagons "in the actual models" and extracts "the gauge-normal form from any such marked category". Its `*Needs:*` line names no roadmap for this, so an implementer would build the construction a second time.

PresentationsOfMonoidalCategories, on main, is that construction: §1.1 defines the model with objects graded finite sets and morphisms grade-wise matrices, §1.2 its monoidal structure from F-symbols satisfying the pentagon, §§2.2–2.3 extraction of the F-symbols of a category with a split simple family and the equivalence with the model, §3.2 classification up to gauge, §§4.1–4.2 braidings from R-symbols and their extraction, and Layer 5 rigidity. The pinned Tau Ceti has it: `TauCeti.FSymbols.Model` (TauCeti/CategoryTheory/Monoidal/FSymbols/Model.lean) and `TauCeti.FusionBasis.existsUnique_fSymbols` (TauCeti/CategoryTheory/Monoidal/FSymbols/Extraction.lean). That roadmap's examples already carry the Fibonacci matrix, as `[[a,a],[1,−a]]`, the transpose of the `[[a,1],[a,−a]]` used here.

The smallest change: add PresentationsOfMonoidalCategories §§1.1, 1.2, 2.2, 2.3, 3.2, 4.1 and 4.2 (and its Layer 5 if duality is taken from it) to the `*Needs:*` line of §4.1, replace the two construction sentences by the statement of the rank-two F- and R-symbols in that roadmap's conventions, and keep here what is special to rank two: the solutions `a²+a=1`, the four braidings, completeness, and Ostrik's nonexistence for `n≥2`.

## R03 (P2) — The Birman–Murakami–Wenzl algebra is presented both in §4.3 and in the open BMWAlgebras roadmap

Section 4.3 (lines 417–421) says "Construct the native rank-three BMW quotient of the braid-group algebra", gives the relations `Tᵢ−Tᵢ⁻¹=(q_B−q_B⁻¹)(1−Eᵢ)`, `EᵢTᵢ=r⁻¹Eᵢ`, `EᵢTᵢ₋₁^±¹Eᵢ=r^±¹Eᵢ` and asks for "its universal action". BMWAlgebras (pull request #7188, a new roadmap) §1.1 defines `BW_n(S)` by the same relations in the form `g_i−g_i⁻¹=z(1−e_i)`, `g_ie_i=λe_i`, `e_ig_{i±1}e_i=λ⁻¹e_i`, with its universal property, the map from `TauCeti.BraidGroup n`, base change and the tower maps (TauCetiRoadmap/BMWAlgebras/README.md, §1.1). Two open roadmaps would each declare the algebra.

The smallest change: cite BMWAlgebras §1.1 in the `*Needs:*` line of §4.3 for the algebra at `λ=r⁻¹`, `z=q_B−q_B⁻¹` and its universal property, and keep here what that roadmap does not state: the Markov trace, the trace-radical quotient, the rank-three cutoff and the comparison with the even-label category. If the author prefers to own the specialisation here, a sentence saying that the general algebra is BMWAlgebras' and that §4.3 defines only its quotient at these parameters would also settle the ownership.

## C01 — The three cases §5.2 leaves to "decide" are determined, and one of them is a new identification

Section 5.2 (lines 525–528) asks, for `k=1,2,4`, to decide whether the automorphism is realised by a monoidal equivalence. The reading of the channel eigenvalue that [G3] Lemma 6.8 uses at `k=9` decides all three. With `c_λ=(λ,λ+2ρ)` and `X` the image of `Λ₁`, the exponent of `Q` on the image of the `2Λ₁` channel is `(c_ν−2c_X)/4`: at `k=1`, `(28−128)/4≡1 (mod 13)`; at `k=2`, `(28−144)/4≡−1 (mod 14)`; at `k=4`, with `ν=2Λ₂`, `(60−216)/4≡9 (mod 16)`. The sign is fixed by the dimension: `dim_Q(X)=dim_{Q′}(V)` holds for `Q′=Q`, `Q⁻¹`, `Q⁹` respectively (values `0.5647`, `1.1099`, `−0.0824` at `Q=e^{2πi/(k+12)}`), and under the automorphism the whole `S`-matrix and the twists at `Q` equal those at `Q′`. Since the re-marked category satisfies the hypotheses of §3.3, the automorphism is realised in each case.

So the targets can be stated: at `k=1` a braided autoequivalence and nothing new; at `k=2` a braided equivalence `C(Q)≃C(Q⁻¹)`, so three monoidal classes as before but three braided classes rather than six; at `k=4` a braided equivalence `C(Q)≃C(−Q)`, so the eight primitive 16th roots give two monoidal classes and four braided ones. The last contradicts [G3] Theorem 6.9 as printed, which the README would do well to say where it cites that theorem.

## C02 — The reason given for leaving out `k=−4` would leave out `k=3` and `k=0` as well

The Conventions (lines 52–57) say that a label set without a seven-dimensional `V` is not a marked G₂ type, and that at `k=−4` the pair `{0,Λ₁}` fails the marked hypothesis because `2Λ₁` and `Λ₂` are both absent. At `k=3` the label set is the same pair `{0,Λ₁}` (`3(a+2b)≤3`), and at `k=0` there is no `V` at all, yet both are levels the roadmap treats. What separates them is the multiplication (`V⊗V=1` at `k=−4`, `V⊗V=1+V` at `k=3`) and the range `k≥−2` of [G] §1.5. Give that as the reason.

## C03 — One locator is still given by description

The Conventions (line 65) cite "MW, Section 3 and its ribbon-eigenvalue proposition"; it is [G] Proposition 3.9.

## N01 — TeX subscript outside a code span

Line 515 writes `V_{Λ₂}` in running text; write it as the simple object of weight `Λ₂`, or in a code span.

## Questions for the author

- Section 4.4 asks for "ordinary tensor and ribbon recognition theorems" at `k=−1` and `k=6` through the Tuba–Wenzl reconstruction. Is the abstract category there assumed ribbon, with "ordinary" meaning classification up to tensor equivalence? The erratum to [T] (Remark 0.2) covers categories that are not braided only when the diagonal is that of a ribbon category; the text does not say which hypothesis is meant.
- The pivotal-uniqueness step of §5.2 uses `TauCeti.monoidalAutCharacterEquiv`, which assumes finite-dimensional endomorphisms of simples and a universal grading group of the category; is it also meant for the generic family, whose set of simple objects is infinite? I did not check whether the pinned declaration's hypotheses admit that case.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| Conventions: label sets, range of `k` | `k=−5,−4,−3,0,3` | `{0}`; `{0,Λ₁}` with `V²=1`; empty; `{0}`; `{0,Λ₁}` with `V²=1+V` | formulas right; stated reason for `k=−4` also fits `k=3` | C02 |
| Conventions: channel eigenvalues `Q,−1,−Q⁻³,Q⁻⁶` | exponents `(c_ν−24)/4`, `c=(λ,λ+2ρ)` | `2Λ₁`: `(28−24)/4=1`; `Λ₂`: `0`; `Λ₁`: `−3`; `0`: `−6` | agree; [G] Prop. 3.9 | C03 |
| 0.3 power categories (sample) | [G] v1 §§6.2–6.3, Eq. (6.1), Lemma 6.3; [P] §4.11 | locators exist with the stated content (G lines 1135–1170, P line 813) | supported | none |
| 1.1 quantum categories (sample) | QuantumGroupsAtRootsOfUnity §§1.1, 2.2, 2.3, 3.1–3.4, 8.1–8.4, 9.1–9.5 | all 16 headings present on main | supplier covers the use | none |
| 1.2 channels, parameter (sample) | [G] Prop. 1.6, Thm 4.1, Eq. (1.7); [P] §3.3, Thm 3.3; Cubic §5.1 | Cubic §5.1 marks the four channels and their scalars; here only what follows | supported, one owner | none |
| 1.3 small-level rings (sample) | Kac–Walton rings at `k=−1,3,6,−2` | ranks `5,2,4,4`; associative, commutative, nonnegative; `V²=1+V+A+B` at `k=−2` | agree; [R] §3.2, Thm 3.4 | none |
| 2.1 endpoint modules (sample) | [G] Lemma 1.5, §§3–4; [B] Thm 4.7 | theorem numbers exist (B line 1053: complete list of simple `K₄` modules) | supported | none |
| 2.2 matrix generation (sample) | [G] v1 Def. 5.7, Lemmas 5.8–5.9, Thm 5.10 | Def. 5.7 line 999, Lemmas lines 1002, 1020, Thm line 1081 | locators repaired | none |
| 2.3 path rigidity (sample) | [P] §4.1, Thm 4.1, §§4.1–4.10; [G] Thm 6.1, Remark 6.2 | all present; Remark 4.15 is the root-of-unity remark | supported | none |
| 3.1 tensor functor (sample) | [G] Eq. (6.1), Lemma 6.3, Thm 6.4 | present (lines 1156, 1172) | supported | none |
| 3.2 generic (headline, sample) | [G] v1 Thm 6.4(a); [P] Thm 4.14 | Thm 4.1(a): `q²` is 1 or not a root of unity | supported | none |
| 3.3 regular finite (headline, sample) | [G] v1 Thm 6.4(b) (`k≥−2`); [G3] Thm 6.6 (`k≥1`, `k=3,6` by Lemma 1.5) | README: `k≥1`, `k≠3,6` | agrees with v3 | none |
| 4.1 rank two (sample) | `F=[[a,1],[a,−a]]`; main's `[[a,a],[1,−a]]` | both square to `[[a²+a,0],[0,a²+a]]=1`; [O] Lemmas 2.1–2.2, §2.5 present | true; construction owned elsewhere | R02 |
| 4.2 `k=−2` (headline, sample) | dimensions; automorphism | `(2+φ)²=5+5φ`; `(2+φ)(3−φ)=5`; `Λ₂↔2Λ₁` is the only nontrivial automorphism | agree; [D] Thm 3.13; Cubic §5.2 owns the example | none |
| 4.3 rank-three extension | relations against BMWAlgebras §1.1 | `z=q_B−q_B⁻¹`, `λ=r⁻¹`: same three relations | same algebra, two owners | R03 |
| 4.4 levels `−1,0,3,6` (sample) | label counts | `5,1,2,4` | agree | question |
| 5.1 graphs (sample) | [K] Thms 5.1, 5.3, 6.10; SpidersAndWebs §§7.1–7.3 | K lines 806, 855, 1117; three headings on main | supported | none |
| 5.2 marked criteria (sample) | [G3] Lemma 6.7 | hypothesis "no nontrivial automorphism", conclusion `q̃²=q^{±2}` (line 1355) | supported | none |
| 5.2 `k=9` | automorphism group; `Q′` | order 3, `Λ₁→Λ₂→3Λ₁`; `(28−48)/4=−5`; `S,T` at `Q` match those at `Q⁴` under the inverse | agree; [G3] Lemma 6.8 | none |
| 5.2 `k=12` | automorphism; `Q′` | order 2, `Λ₁↔2Λ₂`, `Λ₂↔4Λ₁`; `S,T` match at `Q′=Q` | autoequivalence, as stated | none |
| 5.2 `k=1,2,4` | automorphism group; `Q′` | order 2 each; `Q′=Q`, `Q⁻¹`, `Q⁹`; `S,T` match | README's list right; outcomes determined | C01 |
| 5.2 other levels | `−2≤k≤30`, ranks up to 120 | automorphism group trivial at all 27 other levels; adjoint subcategory is everything at every level | true in range; no proof beyond | R01 |
| `rankTwoF_involutive` | any field, `a²+a=1` | entries `a²+a, 0, 0, a²+a` | true; `simp`, `rfl`, `decide`, `simp [rankTwoF, ha]` do not close it; marked a sanity check | none |

Earlier remarks at this head: R01 (two owners with CubicBraidAlgebrasAndPathRigidity) repaired — §§0.2, 1.2, 4.2 now say "constructed once, in CubicBraidAlgebrasAndPathRigidity §5.1, and are consumed here" and cite §§5.1, 5.2, which state those objects at that roadmap's head; R02 (§5.2 criteria) repaired — marked criteria cite [G3] Lemma 6.7, `k=9` and `k=12` are targets; C01–C07 and N01 all repaired (locators, [G3] entry, range of `k`, `*Needs:*` of §4.2, pinned declaration in §5.2, docstrings, namespace, title, supplier contracts).

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.1 | QuantumGroupsAtRootsOfUnity §§0.1–0.4, 3.3, 9.5 | yes, main | yes | |
| 0.2 | CubicBraidAlgebrasAndPathRigidity §5.1 | yes, open head | yes | braid action, algebra map, two-step path spaces |
| 0.3 | TemperleyLieb §§7.1, 8.1 | yes, main | yes | |
| 1.1 | QuantumGroupsAtRootsOfUnity §§1.1, 2.2, 2.3, 3.1–3.4, 8.1–8.4, 9.1–9.5 | yes, main | yes | |
| 1.2 | CubicBraidAlgebrasAndPathRigidity §5.1 | yes, open head | yes | four channels and scalars |
| 1.2 | PivotalSpherical §§6.1, 6.2 | yes, main | yes | |
| 1.3 | QuantumGroupsAtRootsOfUnity §§10.1, 10.2 | yes, main | yes | |
| 2.1 | CubicBraidAlgebrasAndPathRigidity §§2.1, 2.2, 4.1–4.3, 5.1 | yes, open head | yes | |
| 2.2 | CubicBraidAlgebrasAndPathRigidity §§3.1, 3.2, 5.1 | yes, open head | yes | |
| 2.3 | CubicBraidAlgebrasAndPathRigidity §§0.2, 3.2, 4.3 | yes, open head | yes | |
| 4.1 | QuantumGroupsAtRootsOfUnity §§10.1, 10.2 | yes, main | yes | |
| 4.1 | PivotalSpherical §§6.1, 6.2 | yes, main | yes | |
| 4.1 | TensorMoritaAndCentres §§0.2, 1.1, 3.1 | yes, main | yes | |
| 4.1 | BraidedFusionAndModularData §§2.3, 3.1, 3.3 | yes, main | yes | PresentationsOfMonoidalCategories not cited (R02) |
| 4.2 | CubicBraidAlgebrasAndPathRigidity §5.2 | yes, open head | yes | ring, `Fib⊠Fib`, failure at two strands, `5+5φ` |
| 4.2 | BraidedFusionAndModularData §§0.1, 0.2, 3.4 | yes; §3.4 added by this pull request | yes | `D⊠D′→C` an equivalence for nondegenerate `D` |
| 4.2 | PivotalSpherical §§6.1, 6.2, 6.4 | yes, main | yes | |
| 4.3 | QuantumGroupsAtRootsOfUnity §§10.1, 10.2 | yes, main | yes | |
| 4.3 | PivotalSpherical §6.4 | yes, main | yes | |
| 4.3 | CubicBraidAlgebrasAndPathRigidity §0.1 | yes, open head | yes | BMWAlgebras §1.1 not cited (R03) |
| 4.4 | QuantumGroupsAtRootsOfUnity §§10.1, 10.2 | yes, main | yes | |
| 4.4 | TemperleyLieb §§7.5, 8.1 | yes, main | yes | |
| 5.1 | SpidersAndWebs §§7.1–7.3 | yes, main | yes | |
| 5.1 | G2PolynomialRecognitionAndDeformations §§0.1, 1.1, 1.2, 3.1 | yes, open head | yes | |

- Source locators checked against the text this round: 46, in [G] v1, [G3], [P], [B], [K], [O], [T] with erratum, [R], [D]; all resolve; one by description (C03).
- Library declarations opened at the pin: `TauCeti.monoidalAutCharacterEquiv` (TauCeti/CategoryTheory/Monoidal/Grading/Classification.lean), `TauCeti.universalGradingGroup` (…/Grading/Universal.lean), `TauCeti.FSymbols.Model` (…/Monoidal/FSymbols/Model.lean), `TauCeti.FusionBasis.existsUnique_fSymbols` (…/FSymbols/Extraction.lean), `TauCeti.RibbonCategory`, `TauCeti.SimpleClasses`, `TauCeti.fusionCoeff`; no BMW algebra at the pin.
- Cross-roadmap citations resolved: 24 rows above, all found.
- Dependency check: `depcheck: 51 roadmaps, 174 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Section check: 19 UNRESOLVED lines, every one a citation of CubicBraidAlgebrasAndPathRigidity or G2PolynomialRecognitionAndDeformations ("no roadmap has that name"); no CYCLE, HELD, NO-NEEDS or UNSECTIONED line.
- Elaboration of `Suggested.lean`: `sorry` the only warning. `#check` of both declarations: `rankTwoF` keeps `[Field F]`; nothing lost. No change outside the two folders of the pull request.
- Downstream use: generic reconstruction (§3.2), 5 clauses: marked ring → §0.1; ribbon, non-symmetric → Conventions; `Q` not a root of unity → §1.2; native category → §1.1 with QuantumGroupsAtRootsOfUnity §§1.1, 3.1–3.4; ribbon equivalence → §§2.3, 3.1. Regular finite reconstruction (§3.3), 5 clauses: finite marked ring, `k≥1`, `k≠3,6` → §0.1; primitive `(k+12)`-th root → §1.2; negligible quotient → §1.1 with QuantumGroupsAtRootsOfUnity §§9.2–9.5; braid generation → §§2.1–2.2; equivalence → §§2.3, 3.1.
- Downstream use: classification up to equivalence (§5.2), 4 clauses: marked criterion → §5.2 with [G3] Lemma 6.7; `k=9`, `12` → §5.2; `k=1,2,4` → §5.2, outcome left open (C01); every other level → no proof for `3∤(k+12)` (R01). None of the three is statable at the pins; the module docstring says so and names the missing carriers.

Overlap check: read CubicBraidAlgebrasAndPathRigidity, G2PolynomialRecognitionAndDeformations, TypeAFusionReconstruction, QuantumGroupModularData, SpidersAndWebs, GenericQuantumGroupTensorCategories, and by object PresentationsOfMonoidalCategories, OcneanuRigidity and BMWAlgebras; braid action on `Hom(Y,V⊗ⁿ)`, path spaces and the `k=−2` example: CubicBraidAlgebrasAndPathRigidity, now cited; model of F-symbols, extraction, R-symbol braidings: PresentationsOfMonoidalCategories (R02); BMW presentation: BMWAlgebras (R03); rank-two classification and its completeness: this roadmap (OcneanuRigidity has it only as a Check).

Source independence: 12 passages compared with 7 sources ([G], [G3], [P], [O], [T], [D], [R]), none shared beyond formulas, standard names and one five-word phrase; largest share G with G3 (Martirosyan–Wenzl), 26 of 64 citations; contents compared with G: independent (its §2 is the cubic supplier's, its §§3–4 one section here, Layer 4 and §5.2's automorphism analysis have no counterpart in v1; the order of Layers 0–3 is forced by the `*Needs:*` lines of §§2.1, 2.3, 3.1).

Research link: Layers 2–3 are the reconstruction theorem of Martirosyan–Wenzl (2025) for ribbon categories with G₂ fusion rules, built on their path-rigidity paper (2020); Layer 4 uses Ostrik (2003) and Tuba–Wenzl (2005); Layer 5 connects to Kuperberg's spiders (1996) and Snyder–Spencer (2026). Rests on the sources read.

Scope: mainstream mathematics — the headline reconstruction is Martirosyan–Wenzl, arXiv:2510.09922 (a preprint), counted with refereed literature stating its notions: Tuba–Wenzl, J. reine angew. Math. 581 (2005); Kuperberg, Comm. Math. Phys. 180 (1996); Rowell, J. Pure Appl. Algebra 212 (2008); venues read from the arXiv records.

## Not verifiable

- Gannon, The automorphisms of affine fusion rings (Adv. Math. 165, 2002), which [G3] cites for the automorphism groups: not opened (no open copy found in the cache); what it covers is taken from [G3]'s description and from the label counts.
- The journals of [O] and [D]: the arXiv records carry no journal reference; not checked at the publishers.
- [S] §§2–3 and the exceptional table of [B] were not read again this round.
- EGNO §§4.7, 8.2, 8.20 in the References: cited by no section, not checked.

Automatic checks set aside as false positives: the section check reports nineteen citations of the two supplier roadmaps as unresolved because those roadmaps are not in this branch's tree; both are new roadmaps in open pull requests that the description names, and every cited section exists at their heads.

## Source issues

- **Error** in G3 at the proof of Theorem 6.9, p. 37: the source says the fusion ring of type `G₂,k` has nontrivial automorphisms only for `k=9` and `k=12`; it should add `k=1,2,4`, each of order two, where `3∤(k+12)` and the affine classification does not apply; affects a stated result.
- **Error** in G3 at Theorem 6.9, p. 36: the source says the categories for two parameters are monoidally equivalent only if the parameters are equal or inverse, except at `k=9`; it should also except `k=4`, where the argument of its Lemma 6.8 gives `C(Q)≃C(−Q)`; affects a stated result.
- **Error** in G at Theorem 5.10 and Theorem 6.4(b), arXiv v1: the source says braid surjectivity and reconstruction hold for every type `G₂,k` with `k≥−2`; it should be `k≥1`, `k≠3,6`; affects a stated result; corrected in print at arXiv v3, Theorems 5.5 and 6.6.
- **Misprint** in O at the proof of Theorem 2.1, p. 4: the source says the Gauss-sum identity is equivalent to `θ+θ⁻¹=nd`; it should be `θ+θ⁻¹=−nd`; affects nothing.
- **Error** in T at Lemma 4.4(b) and Corollary 4.9: the source states part (b) with `Θ` and the corollary for every `Θ`; it should be `Θ⁻¹`, and `Θ=±1` for the corollary; affects a stated result; corrected in print at the erratum appended to arXiv v3.

## For the human reviewers

- Section 5.2's list of automorphisms at `k=1,2,4` (README lines 520–530) is the pull request author's computation, reproduced in this review up to `k=30`; no source states it, and it contradicts [G3] Theorem 6.9.
- Both files end or begin with an author line naming AI tools, the README's with an e-mail address (README line 654, `Suggested.lean` line 2); whether roadmap files carry such a line is yours to decide.
