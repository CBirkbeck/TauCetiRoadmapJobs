# Review of G2TensorCategoryReconstruction (pull request #6762 at b92a213)

**Verdict:** needs changes

**Summary.** Changes are needed, for two reasons. The roadmap and its open supplier CubicBraidAlgebrasAndPathRigidity both construct the braid action on `Hom(Y,V⊗ⁿ)` with its two-step path spaces and the whole four-object `k=−2` example, so those objects have two owners; and the equivalence criteria of §5.2 have no locator in the cited version of the main source and omit the exceptional identifications at `k=9` that the current version of that source proves. The computed parts (conventions, channel eigenvalues, the small-level rings, the rank-two data, the counts at `k=−2`) all check. There are seven small corrections and one format note, none blocking, and two points for the human reviewers.

## R01 (P2) — The braid action on `Hom(Y,V⊗ⁿ)`, the two-step path spaces and the whole `k=−2` Fibonacci-product example are constructed both here and in CubicBraidAlgebrasAndPathRigidity

An implementer meets two specifications of the same objects and cannot tell which is the definition and which the consumer; two files would end up declaring them.

CubicBraidAlgebrasAndPathRigidity §5.1 (at the head of its open pull request, #6759) says: for a semisimple ribbon category with marked generator `V`, construct the braid action on every `Hom(Y,V⊗ⁿ)`, the algebra map into `End(V⊗ⁿ)` and the two-step path spaces from actual decomposition maps, and, for a proposed G₂ reconstruction, mark the four channels of `V²` and calculate their braiding and twist scalars. Section 0.2 here (lines 90–100) constructs the same braid actions and path spaces with `*Needs:* §0.1` only, and §1.2 (line 147) computes the same four channel scalars. The cubic roadmap's §5.2 constructs the full based ring on `1,V,A,B`, the category `Fib⊠Fib` with `V=X⊠X`, the failure of `ℂ[B₂]→End(V²)` to be surjective and `Dim=5+5φ`; §4.2 here (lines 354–368) constructs the same ring, proves the same failure "as in the cubic supplier" and the same dimension, and its `*Needs:*` line does not cite the cubic roadmap at all.

The smallest change: one owner each. Either cite CubicBraidAlgebrasAndPathRigidity §5.1 in the `*Needs:*` lines of §§0.2 and 1.2 and §5.2 in that of §4.2, and state here only what goes beyond them (the path algebras and matrix equivalences with `End(V⊗ⁿ)`, the restriction compatibilities, the classification of all products), or keep these constructions here and have the cubic roadmap's Layer 5 state only the blockwise criteria. The first fits the direction of supply already in place (§§2.1–2.2 cite the cubic §5.1).

## R02 (P2) — The equivalence criteria of §5.2 are not in the cited version of the source, and "complete equivalence criteria in each classification family" omits the identifications at `k=9`

Section 5.2 (lines 466–472) asks for "complete equivalence criteria in each classification family" and for comparison maps under "changes of simple marking", and then states only `Q=Q′` (braided) and `Q′=Q` or `Q⁻¹` (ordinary) for the generic and regular finite marked families, citing "[G], parameter and normalization comparisons". An implementer who takes these as the classification of the regular finite categories gets the wrong answer at `k=9`.

The cited arXiv v1 of [G] has no statement comparing the categories for different parameters (its Theorem 6.4 and Corollary 6.7 stop at "equivalent to the quotient for some `q²`"). The current arXiv version v3 does: Lemma 6.7 proves `q̃²=q^{±2}` for monoidally equivalent categories whose fusion ring has no nontrivial automorphism; Lemma 6.8 shows that at `k=9` (`Q` a primitive 21st root) the order-three automorphism `Λ₁→Λ₂→3Λ₁→Λ₁` of the fusion ring gives `C(Q)≃C(Q⁻⁵)≃C(Q⁴)`, so the twelve primitive roots give two monoidal classes, not six; Theorem 6.9 states the criterion with that exception, and notes that the automorphism at `k=12` is realised by a braided autoequivalence and gives nothing new. The first equivalence is obtained there by taking `V_{Λ₂}` as the generator and reading its braiding eigenvalue `q⁻¹⁰` on the `2Λ₁` channel, so it concerns the braided classification as well. With markings fixed, the criterion of §5.2 is what Lemma 6.7 proves; without them it fails at `k=9`.

The smallest change: cite [G] in its v3 numbering for this section (Lemmas 6.7–6.8, Theorem 6.9); say that `Q=Q′` and `Q′=Q^{±1}` are the criteria for equivalences that preserve the marking; and add, beside the sentence on small-level factor permutations, the targets for the two levels whose fusion ring has a nontrivial automorphism: the three-fold identification at `k=9` and the autoequivalence at `k=12`, with the statement that no other regular level has one.

## C01 — Two locators point at numbers the sources do not have

In §0.2 (line 102) "[P], §§1.1–1.7": Section 1 of [P] has subsections 1.1–1.6 only. In §2.2 (line 227) "[G], Lemmas 5.7–5.9": in arXiv v1, 5.7 is a definition (of a recent `AB₂` representation) and the lemmas are 5.8 and 5.9. "§§1.1–1.6" and "Definition 5.7, Lemmas 5.8–5.9" would be right.

## C02 — Several references are given by description or by a LaTeX label instead of a number

A reader holding the papers cannot look up "the theorem labeled norootsofunity" (§1.2, line 160; it is [P] Theorem 3.3), "the application theorem" (§3.2, line 286; [P] Theorem 4.14), "[B], diagonalizable cubic classification" (§2.1, line 208; [B] Theorem 4.7), "[K], rank-two spider comparison" (§5.1, line 456) or "[Q], the cited suppliers". Give the theorem numbers; for [Q] the section numbers are already in the `*Needs:*` lines.

## C03 — The corrections to [G] describe arXiv v1; the current version v3 already makes most of them and numbers its results differently

The README pins [G] to v1, and its statements about v1 are accurate. But arXiv v3 restricts the finite theorem to `k≥1`, `k≠3,6` (Theorem 6.6), states for `k=−2` only that the fusion rules are those of a product of two Fibonacci categories (Lemma 1.5(c)), and renumbers: the surjectivity theorem is 5.5, the main theorem 6.6, the spider corollary 6.12. A reader who opens the current version finds neither the "blanket `k=−2` assertions" the References entry mentions nor the cited numbers. Either cite v3 with its numbering, or keep v1 and add one sentence in the References entry saying that v3 restricts the theorem as Layers 3–4 do.

## C04 — The Conventions give the label sets for every `k` but not the range of `k`

For `k=−4` the stated condition `2a+3b≤k+6` gives the labels `{0,Λ₁}` with `V⊗V=1`, and for `k=−5` it gives `{0}`; both lie within the hypotheses of QuantumGroupsAtRootsOfUnity §9.3 (`ℓ=8,7≥6`). No layer treats them, while the Summary says the small levels are `−2,−1,0,3,6`. [G] §1.5 fixes `k≥−2`. State that range in the Conventions, or add the two levels (Vec, and a pointed rank-two category) to Layer 4.

## C05 — Two sections use inputs their `*Needs:*` lines do not list

Section 4.2 computes the global dimension of "the quantum quotients" at `k=−2` and constructs the quantum-product comparison (lines 367–370), which needs the native quotient of §1.1; its `*Needs:*` line lists §§0.1 and 4.1 only. Section 5.2 derives uniqueness of the pivotal structure "from the trivial universal grading" (line 473) and cites nothing for it; the pinned Tau Ceti has `TauCeti.universalGradingGroup` (TauCeti/CategoryTheory/Monoidal/Grading/Universal.lean) and, beside it, the identification of the monoidal automorphisms of the identity functor with its characters, which is what the step needs. Add §1.1 to the first line and that declaration to the second.

## C06 — The one theorem of `Suggested.lean` is a 2×2 matrix identity that follows from `a²+a=1` by expanding the product

`rankTwoF_involutive` computes `[[a,1],[a,−a]]² = 1` (entries `a²+a`, `a−a`, `a²−a²`, `a+a²`), so as a target it asks an implementer for nothing about the roadmap's objects. If it is kept as a sanity check on the associator matrix of §4.1, say so in its docstring; the statement it stands for is the pentagon equation for that matrix, which is the README's target.

## C07 — The module comment names no headline theorem and does not say why none is stated

The headline theorems (the generic reconstruction of §3.2, the regular finite one of §3.3, the small-level classifications of Layer 4) are not statable at the pins: Tau Ceti has `RibbonCategory`, `BraidGroup`, `SimpleClasses` and `fusionCoeff`, but no representation category of a quantum group, no negligible quotient of tilting modules and no Deligne product. The comment at the top of `Suggested.lean` says only that the file is a prototype. Name the three headlines there and the carriers each lacks.

## N01 — Form of the two files

`Suggested.lean` opens with a plain comment rather than a module docstring, its namespace is `TauCeti.G2ReconstructionPrototype` (inside the library's own namespace) rather than `TauCetiRoadmap.G2TensorCategoryReconstruction`, and `rankTwoF_involutive` has no docstring. The README's title lacks "Roadmap:", and it has no section listing what it takes from each supplier, so the supplier sections can only be collected from the `*Needs:*` lines.

## Questions for the author

- Section 4.4 asks for "ordinary tensor and ribbon recognition theorems" at `k=−1` and `k=6` through the Tuba–Wenzl reconstruction. Is the abstract category there assumed ribbon, with "ordinary" meaning classification up to tensor equivalence? The erratum to [T] (Remark 0.2) covers non-braided categories only when the diagonal is that of a ribbon category; I could not tell from the text which hypothesis §4.4 intends.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| Conventions: coordinates | `aΛ₁+bΛ₂`, `Λ₁=(1,0,−1)`, `Λ₂=(1,1,−2)` | `(a+b, b, −a−2b)`; `μ₁≥μ₂≥0`; [G] v1 line 118 prints `μᵢ≥0` only | README right, source slip noted | none |
| Conventions: label sets | alcove of QuantumGroupsAtRootsOfUnity §0.3 at `ℓ=k+12` | `3∣ℓ`: `a+2b+3<ℓ/3` ⇔ `3(a+2b)≤k`; else `2a+3b+5<ℓ` ⇔ `2a+3b≤k+6`; [G] §1.5 same | agree | C04 (range of `k`) |
| Conventions: channel eigenvalues `Q,−1,−Q⁻³,Q⁻⁶` | `Q→1`; `k=−2` as Fib⊠Yang–Lee, `λ=e^{3πi/5}`, `μ=e^{πi/5}` | `1,−1,−1,1` (S² = 27+1, Λ² = 14+7); `λ²μ=e^{7πi/5}=Q`, `λμ²=−1`, `λμ=e^{4πi/5}=−Q⁻³`, `λ²μ²=e^{8πi/5}=Q⁻⁶` | agree; [G] Prop. 3.9 | none |
| 0.2 path algebras (sample) | [G] §1.8, Eqs. (1.9), (1.10); [P] §§1.1–1.6 | restriction rule and path basis as stated | supported | C01, R01 |
| 0.3 power categories (sample) | [G] Eq. (6.1), Lemma 6.3; [P] §4.11 | unit embeddings in powers 2 and 3, `Θ(2)=Θ(3)=1` | supported | none |
| 1.1 quantum categories (sample) | QuantumGroupsAtRootsOfUnity §§9.2–9.5 at `ℓ=10,11,12,13` | Sawin's bound `ℓ≥12` (`3∣ℓ`), `ℓ≥6` otherwise: holds for all `k≥−2` | supplier covers the use | none |
| 1.2 channels, parameter (sample) | `dim V` at `Q` of order 10, 11 | `[2][7][12]/([4][6])=−1` at 10; `−0.546` at 11; [G] Thm 4.1, [P] Thm 3.3 | supported | C02 |
| 1.3 small-level rings (sample) | Kac–Walton `V`-multiplication at `k=−1,3,6,−2`, SL₂ even part at `ℓ=11,5,9` | tables equal under the stated bijections; determinants of `1,V,V²,…`: `−1, 1, −1`; `0` at `k=−2` | agree; [R] §3.2 Thm 3.4(c) | none |
| 2.1 eight-dimensional module | multiplicity of `Λ₁+Λ₂` in `V⊗⁴` | `8` at `k=1,2,4,5,7,9`; `5` at `k=−1`; absent at `k=−2,0,3,6` | README's scope right | none |
| 2.2 matrix generation (sample) | [G] v1 Def. 5.7, Lemmas 5.8–5.9, Thm 5.10; `Fib⊠Fib` at `n=2` | eigenvalues `λ⁴,λ³,λ³,λ²`: 3 distinct on `ℂ⁴` | restriction to `k≥1`, `k≠3,6` needed and made | C01 |
| 2.3 path rigidity (sample) | [P] §4.1 (a)–(c), Thm 4.1, Remark 4.15 | the three assumptions as the README lists them | supported | none |
| 3.1 tensor functor (sample) | [G] Eq. (6.1), Lemma 6.3, Thm 6.4 | conjugating units `u,v` in the proof: natural isomorphism, not equality | supported | none |
| 3.2 generic (headline) | [G] v1 Thm 6.4(a); v3 Thm 6.6(a) | non-symmetric ⇒ `q²` not a root of unity | supported | none |
| 3.3 regular finite (headline, sample) | [G] v1 Thm 6.4(b) (`k≥−2`), v3 Thm 6.6(b) (`k≥1`, `k≠3,6`) | README: `k≥1`, `k≠3,6`, primitive `(k+12)`-th root | agrees with v3 | C03 |
| 4.1 rank two (sample) | `F=[[a,1],[a,−a]]`; `λ²+aλ+1=0`; twist via `θd=λ²+λd` | `F²=1`; `Φ₁₀(λ)=0`; `a=φ⁻¹`: `λ=e^{±3πi/5}`, `a=−φ`: `λ=e^{±πi/5}`; `θ=λ⁻²` both; `θ+θ⁻¹=1−d²=−nd` | agree; [O] Lemmas 2.1–2.2, §2.5; sign slip in [O] | C06 |
| 4.2 `k=−2` (headline, sample) | ring from `A²=1+A`, `B²=1+B`, `V=AB`; dimensions | `VA=V+B`, `V²=1+V+A+B`; `(2+φ)²=5+5φ`; `(2+φ)(3−φ)=5`; [D] Thm 3.13 | agree | R01, C05 |
| 4.3 rank-three extension (sample) | [T] Prop. 6.5, Thm 4.8, erratum Errors 1–2 | relations (R1), (R2) as stated; `Θ→Θ⁻¹` in Lemma 4.4(b); `Θ=±1` for Cor. 4.9 | supported | question |
| 4.4 levels `−1,0,3,6` (sample) | label counts | `5, 1, 2, 4`; SL₂ even labels at `ℓ=11,·,5,9`: `5,·,2,4` | agree | question |
| 5.1 graphs (sample) | [G] §§6.4–6.6, Cor. 6.7 (`q²≠±1`); SpidersAndWebs §7.3 circle | `q¹⁰+q⁸+q²+1+q⁻²+q⁻⁸+q⁻¹⁰` at `q=1`: 7 | supported | C02 |
| 5.2 markings (sample) | `k=9`, `Q` of order 21; `k=−2` counts | `(−5)²≡4`, `(−5)³≡1 (mod 21)`: orbits of size 6, two classes; `2·2=4`, 3 unordered; `4·4=16`, 10 unordered | marked criterion true; unmarked fails at `k=9` | R02, C05 |
| `rankTwoF_involutive` | any commutative ring, `a²+a=1` | entries `a²+a, 0, 0, a²+a` | true; one-tactic probes `simp`, `rfl` do not close it | C06 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.1 | QuantumGroupsAtRootsOfUnity §§0.1–0.4, 3.3, 9.5 | yes, main | yes | Kac–Walton under Sawin's bound, met for `k≥−2` |
| 0.3 | TemperleyLieb §§7.1, 8.1 | yes, main | yes | envelope and monoidal extension |
| 1.1 | QuantumGroupsAtRootsOfUnity §§1.1, 2.2, 2.3, 3.1–3.4, 8.1–8.4, 9.1–9.5 | yes, main | yes | |
| 1.2 | PivotalSpherical §§6.1, 6.2 | yes, main | yes | squared norms, global dimension |
| 1.3 | QuantumGroupsAtRootsOfUnity §§10.1, 10.2 | yes, main | yes | even part is the `PGL₂` item of §10.1 |
| 2.1 | CubicBraidAlgebrasAndPathRigidity §§2.1, 2.2, 4.1–4.3, 5.1 | yes, open head | yes | §5.1 also overlaps §0.2 (R01) |
| 2.2 | CubicBraidAlgebrasAndPathRigidity §§3.1, 3.2, 5.1 | yes, open head | yes | |
| 2.3 | CubicBraidAlgebrasAndPathRigidity §§0.2, 3.2, 4.3 | yes, open head | yes | |
| 4.1 | QuantumGroupsAtRootsOfUnity §§10.1, 10.2 | yes, main | yes | |
| 4.1 | PivotalSpherical §§6.1, 6.2 | yes, main | yes | |
| 4.1 | TensorMoritaAndCentres §§0.2, 1.1, 3.1 | yes, main | yes | canonical central algebra |
| 4.1 | BraidedFusionAndModularData §§2.3, 3.1, 3.3 | yes, main | yes | modular centre, Gauss sums |
| 4.2 | BraidedFusionAndModularData §§0.1, 0.2, 3.4 | yes; §3.4 added by this pull request | yes | factorization for a nondegenerate subcategory |
| 4.2 | PivotalSpherical §§6.1, 6.2, 6.4 | yes, main | yes | Deligne product |
| 4.3 | QuantumGroupsAtRootsOfUnity §§10.1, 10.2 | yes, main | yes | |
| 4.3 | PivotalSpherical §6.4 | yes, main | yes | |
| 4.3 | CubicBraidAlgebrasAndPathRigidity §0.1 | yes, open head | yes | cubic quotient under the BMW quotient |
| 4.4 | QuantumGroupsAtRootsOfUnity §§10.1, 10.2 | yes, main | yes | |
| 4.4 | TemperleyLieb §§7.5, 8.1 | yes, main | yes | root-of-unity quotient |
| 5.1 | SpidersAndWebs §§7.1–7.4 | §§7.1–7.3 main; §7.4 only at the head of the pull request adding G2PolynomialRecognitionAndDeformations | yes | the description names that pull request |
| 5.1 | G2PolynomialRecognitionAndDeformations §§0.1, 1.1, 1.2, 3.1 | yes, open head | yes | |

- Source locators checked against the text: about 30, in [G] v1 and v3, [P], [T] with erratum, [O], [R], [D], [S]; 2 wrong numbers (C01), 5 by description (C02).
- Library declarations opened at the pin: `TauCeti.BraidGroup` (GroupTheory/SpecificGroups/Braid/Basic.lean), `TauCeti.RibbonCategory` (CategoryTheory/Monoidal/Braided/Ribbon.lean), `TauCeti.fusionCoeff` (CategoryTheory/Semisimple/GrothendieckRing.lean), `TauCeti.SimpleClasses` (CategoryTheory/Simple/Classes.lean), `TauCeti.universalGradingGroup` (CategoryTheory/Monoidal/Grading/Universal.lean); no quantum-group representation category, tilting quotient or Deligne product at the pin.
- Cross-roadmap citations resolved: 21 rows above, all found; one resolved only at an open head that the description names.
- Dependency check: `depcheck: 38 roadmaps, 144 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed at this head. Elaboration of `Suggested.lean`: `sorry` the only warning. Elaborated types of both declarations compared with the README: `rankTwoF` keeps `[Field F]`; nothing lost.
- Downstream use: generic reconstruction (§3.2), 5 clauses: marked ring → §0.1; ribbon, non-symmetric → Conventions; `Q` not a root of unity → §1.2; native category → §1.1 with QuantumGroupsAtRootsOfUnity §§1.1, 3.1–3.4; ribbon equivalence → §§2.3, 3.1.
- Downstream use: regular finite reconstruction (§3.3), 5 clauses: finite marked ring, `k≥1`, `k≠3,6` → §0.1; primitive `(k+12)`-th root → §1.2; negligible quotient → §1.1 with QuantumGroupsAtRootsOfUnity §§9.2–9.5; braid generation → §§2.1–2.2; equivalence → §§2.3, 3.1.
- Downstream use: classification up to equivalence (§5.2), 3 clauses: marked criterion → §5.2; change of marking at small levels → §5.2; change of marking at `k=9`, `12` → no provider (R02). Neither statement is statable at the pins (C07).

Overlap check: read CubicBraidAlgebrasAndPathRigidity, G2PolynomialRecognitionAndDeformations, TypeAFusionReconstruction, QuantumGroupModularData, GenericQuantumGroupTensorCategories, ConcreteFusionCategories; braid action on `Hom(Y,V⊗ⁿ)`, two-step path spaces and the `k=−2` `Fib⊠Fib` example are shared with CubicBraidAlgebrasAndPathRigidity, which is the earlier owner (R01); the one-colour polynomial G₂ model and its generic comparison belong to SpidersAndWebs §7.4 and G2PolynomialRecognitionAndDeformations §3.1 and are cited, not restated.

Source independence: 10 passages compared with 6 sources, none shared beyond formulas and standard names; largest share G (Martirosyan–Wenzl), 19 of 52 locators; contents compared with G: independent (its §2 is left to the cubic supplier, its §§3–4 are one section here, Layer 4 has no counterpart in it; the order of Layers 0–3 is forced by the `*Needs:*` lines of §§2.1, 2.3, 3.1).

Research link: Layers 2–3 are the reconstruction theorem of Martirosyan–Wenzl (2025) for ribbon categories with G₂ fusion rules, built on their path-rigidity paper (2020); Layer 4 uses Ostrik (2003) and Tuba–Wenzl (2005); Layer 5 connects to Kuperberg's spiders (1996) and Snyder–Spencer (2026). Rests on the sources read.

## Not verifiable

- [K] (Kuperberg) for §5.1: the README gives no locator to check; the text is readable.
- [B] beyond the existence of its Theorem 4.7: the exceptional table that §2.1 uses was not compared entry by entry; it is the cubic supplier's content.
- EGNO §§4.7, 8.2, 8.20 in the References: cited by no section, not checked.

## Source issues

- **Error** in G at Theorem 5.10 and Theorem 6.4(b), arXiv v1, pp. 29 and 31: the source says braid surjectivity and reconstruction hold for every type `G₂,k` with `k≥−2`; it should be `k≥1`, `k≠3,6`, since `Fib⊠Fib` at `k=−2` has three braid eigenvalues on a four-dimensional algebra; affects a stated result; corrected in print at arXiv v3, Theorems 5.5 and 6.6.
- **Error** in G at Lemma 1.5(c), arXiv v1, p. 8: the source says categories of type `G₂,−2` are equivalent to the product of the two inequivalent Fibonacci categories; it should be that they have the fusion rules of a product of two Fibonacci-type categories; affects a stated result; corrected in print at arXiv v3, Lemma 1.5(c).
- **Misprint** in G at §1.2, arXiv v1, p. 3: the source describes the dominant weights in coordinates by `μᵢ≥0`; it should be `μ₁≥μ₂≥0`; affects nothing.
- **Misprint** in O at the proof of Theorem 2.1, p. 4: the source says the Gauss-sum identity is equivalent to `θ+θ⁻¹=nd`; it should be `θ+θ⁻¹=−nd`; affects nothing.
- **Error** in T at Lemma 4.4(b) and Corollary 4.9: the source states part (b) with `Θ` and the corollary for every `Θ`; it should be `Θ⁻¹`, and `Θ=±1` for the corollary; affects a stated result; corrected in print at the erratum appended to arXiv v3.

## For the human reviewers

- Scope: the main source [G] (Martirosyan–Wenzl, arXiv 2510.09922) and its companion [B] are preprints; the README corrects v1 of [G], and v3 already restricts its theorem to the same range.
- Both files end with an author line carrying an e-mail address and the names of AI tools (README line 525, `Suggested.lean` line 4); whether roadmap files carry such a line is yours to decide.
