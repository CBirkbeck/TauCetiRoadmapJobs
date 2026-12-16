# Review of DeligneInterpolationCategories (pull request #6419 at 592023e)

**Verdict:** needs changes

**Summary.** Needs changes: one finding. The three findings of the previous review are repaired (the supplier theories are now cited instead of planned again, the universal property of `Rep(S_t)` is no longer attributed to EGNO Theorem 9.12.5, and `Suggested.lean` exists and elaborates), but the new growth paragraph of §4.2 rests its last step, "a super-Tannakian category has moderate growth", on TannakianCategories §4.4, which states only the converse. There are one small correction and two format notes, none blocking, and two points for a human.

## R01 (P2) — The step "super-Tannakian implies moderate growth" in §4.2 is credited to TannakianCategories §4.4, which states only the opposite implication

An implementer who reaches the last sentence of the growth paragraph ("Consequently X has no moderate growth, and Rep(S_t) is not super-Tannakian in the sense of TannakianCategories §4.4", with the Needs line "TannakianCategories §4.4 for moderate growth and the super-Tannakian implication") finds no statement to apply. TannakianCategories §4.4 defines super fiber functors, "super-Tannakian" and moderate growth, proves that annihilation by a Schur functor is equivalent to moderate growth, and proves that a category all of whose objects are so annihilated admits a super fiber functor. That a category with a super fiber functor has all objects of moderate growth is stated nowhere in it, and I found it in no other roadmap and not in the pinned libraries. The conclusion itself is true and is what EGNO Remark 9.12.6 asserts.

The smallest change is to state the step in §4.2 as part of the target, with its route: for a super fiber functor `ω` over `R ≠ 0`, pass to a residue field `K` of `R` modulo its odd ideal; `ω(X) ⊗ K` is a super vector space of some total dimension `N`, nonzero for `X ≠ 0` (the evaluation `X^∨ ⊗ X → 𝟙` is an epimorphism and `ω` is exact), so every simple constituent of `X^{⊗n}` contributes at least one dimension and `length(X^{⊗n}) ≤ Nⁿ`. Then the Needs line cites §4.4 for the definitions only. Alternatively add the implication to TannakianCategories §4.4 as a new section in this pull request and cite it.

## C01 — ClassicalGroups §5.1 gives the Weyl dimension for `GLₙ` only, while §3.2 uses it for the orthogonal and symplectic families too

§3.2 compares the dimensions of the labels of `Rep(GL_t)`, `Rep(O_t)` and `Rep(Sp_t)` "with ClassicalGroups' Weyl polynomials" and its Needs line cites "ClassicalGroups §5.1 for classical Weyl dimensions". That section is the comparison `finrank ℂ (TauCeti.rationalWeylFDRep ℂ n λ) = TauCeti.weylDimension λ` for the general linear group. For the orthogonal and symplectic groups the dimension formula is Tau Ceti's `TauCeti.finrank_eq_prod_coweightPairing_div` (`TauCeti/Algebra/Lie/HighestWeight/Weyl/Dimension.lean`), read on the carriers of ClassicalGroups Layer 3A. Cite those for the two form families, in §3.2 and in the contract "ClassicalGroups §5.1 supplies Weyl dimensions".

## N01 — The module docstring of `Suggested.lean` is titled "missing headline carriers" and describes the headlines in groups; the usual form is "Deligne interpolation categories: target signatures", with each headline that is not statable (§§2.1, 2.2, 3.1, 3.2, 4.1, 4.2) named beside the carrier it lacks.

## N02 — The reference "Deligne, Catégories tensorielles, 2002, for the growth comparison" still has no locator; TannakianCategories §4.4 cites its Proposition 0.5 for the equivalence between moderate growth and annihilation by a Schur functor.

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions | TemperleyLieb §7.3 | yes, on main | yes | field `K`, `End(X_i) = K`, no maps between distinct `X_i`, finite biproducts: abelian, `X_i` simple; family not required finite |
| 0.2 | SchurWeyl §§9.1–9.3 | yes, on main | yes | `B_k(δ)` on `TauCeti.BrauerDiagram k`, the two classical actions, first fundamental theorem |
| 1.1 | TemperleyLieb §§7.1, 8.1 | yes, on main | yes | monoidal, linear, rigid instances on `Mat_` and `Karoubi`; strong monoidal extension and recognition criterion |
| 1.2 | PivotalSpherical §2.1 | yes, on main | yes | cited for scalar-endomorphism objects only, which is what it states |
| 3.1 | TemperleyLieb §§5.1, 7.3 | yes, on main | yes | cell modules, Gram form, radical, semisimplicity criterion over a field |
| 3.1 | SchurWeyl Layers 2–3, §§4.1–4.3, 5.1 | yes, on main | yes | Young symmetrizers, Specht modules, `κ_t = n!/f^λ = ∏ hooks` |
| 3.2 | TemperleyLieb §§5.1, 7.3 | yes, on main | yes | as for 3.1 |
| 3.2 | SchurWeyl §§9.1–9.3, 9.8 | yes, on main | yes | generic split semisimplicity of `B_k(δ)` and Rui's criterion |
| 3.2 | ClassicalGroups §5.1 | yes, on main | in part | general linear group only (C01) |
| 4.1 | HopfologicalAlgebra §7.3 | yes, on main | yes | `G`-graded spaces with bicharacter braiding, super case `χ(i,j) = (−1)^(ij)` |
| 4.1 | TannakianCategories §4.4 | yes, on main | yes | super modules with the Koszul rule |
| 4.1 | SchurWeyl §§9.2–9.3 | yes, on main | yes | orthogonal and symplectic invariant theory |
| 4.2 | ClassicalGroups §§6.1–6.2 | yes, on main | yes | `GLₙ ↓ GLₙ₋₁`, `SOₙ ↓ SOₙ₋₁`, `Spₙ ↓ Spₙ₋₂` |
| 4.2 | TannakianCategories §4.4 | yes, on main | in part | moderate growth and "super-Tannakian" defined; the implication used is the converse of the one stated (R01) |

Dependency check: `depcheck: 35 roadmaps, 134 edges, 0 problem(s)`; no upward or cyclic edge.

Overlap check: read TemperleyLieb (main and its open revision), TannakianCategories, NonsymmetricTannakaReconstruction, FusionArithmeticAndLifting, DistinguishedObjectsAndQuasiHopfIntegrals, BraidedFusionWittAndCores, BasedRingsAndFusionGradings; the objects shared with TemperleyLieb (cellular theory, envelopes), SchurWeyl (Brauer algebra, Specht modules), ClassicalGroups (Weyl dimensions, branching), HopfologicalAlgebra and TannakianCategories (super conventions) are now cited from their owners; the partition category, the varying-size and oriented Brauer categories and the four interpolation categories have no other owner.

## Previous findings

- R01 — repaired: §§0.2, 1.1, 3.1, 3.2, 4.1 now say "extend Tau Ceti's fixed-size Brauer diagrams", "Reuse the general cellular module … API", "Use the existing bicharacter/Koszul graded category", with SchurWeyl, TemperleyLieb, ClassicalGroups and HopfologicalAlgebra sections in the Needs lines (one citation imprecise, C01).
- R02 — repaired: "Deligne (2007) §8.3 as cited and used by Comes–Ostrik Definition 6.7 … EGNO Theorem 9.12.5 supplies labels and specialization, not this universal property."
- R03 — repaired: `Suggested.lean` exists, states nothing, names the missing carriers in its docstring, and elaborates without messages (N01 on its form).
- C01 — partly repaired: "prove length(X^n)≥B_n … Consequently X has no moderate growth, and Rep(S_t) is not super-Tannakian in the sense of TannakianCategories §4.4"; the last implication has no provider (R01).
- C02 — repaired: "Construct Rep(Sp_(2n))→Rep_k(Sp_(2n)) sending the generator to k^(2n) with its skew form."
- C03 — repaired: "prove that the resulting objects have End=k, no morphisms between distinct labels, and that every object is their finite biproduct; deduce abelianness and simplicity by envelope recognition", with TemperleyLieb §7.3 cited.
- C04 — repaired: "Tau Ceti `leftTrace` and `trace`; PivotalSpherical §2.1 only for scalar-endomorphism comparisons."
- N01 — repaired: the line is no longer in the README (it remains in the pull request's description, where it belongs).
- N02 — repaired: `CategoryTheory.Mat_`, `CategoryTheory.Idempotents.Karoubi`, `CategoryTheory.RigidCategory`, `CategoryTheory.MonObj`, `CategoryTheory.ComonObj`, all present at the pin.
- N03 — partly repaired: every section now cites numbered statements and Deligne 2007 has §8.3; Deligne 2002 still has none (N02).
- N04 — repaired: the Check with `k[x]/(x²)`, `μΔ(1)=2x≠1`, stands in §2.1.

## Verified sound

| statement | instances tried | values on each side | result | change |
|---|---|---|---|---|
| 2.1 Check (new) | `k[x]/(x²)`, `ε(1)=0`, `ε(x)=1` | pairing `⟨1,x⟩=1`, `⟨x,x⟩=0`; dual basis of `{1,x}` is `{x,1}`; `Δ(1)=1⊗x+x⊗1`; `μΔ(1)=2x`, never `1` | true | none |
| 2.1 source (changed) | Comes–Ostrik before Def. 6.7 | source: universal property of `Rep(S_t)` referred to Deligne 2007, 8.3; README: "§8.3 as cited and used by Comes–Ostrik Definition 6.7" | agree | none |
| 3.1 generic semisimplicity (reworded) | `t = 0`; `t ∉ ℤ≥0` | EGNO 9.12.5(ii) and Comes–Ostrik Cor. 5.23: semisimple iff `t` not a nonnegative integer; README range the same; TemperleyLieb §7.3 hypotheses = the three properties listed | agree | none |
| 3.2 generic semisimplicity (reworded) | `t ∉ ℤ` | EGNO 9.12.10(i), 9.12.13(i): semisimple for `t ∉ ℤ`; Weyl dimension supplier: §5.1 is `GLₙ` only | statement agrees; citation partial | C01 |
| 4.1 symplectic specialization (new) | `t = 2n` | conventions: generator dimension `t`, classical value `2n`; underlying Brauer loop `−2n`; EGNO 9.12.13(iii) covers `Sp` by the sign change | agree | none |
| 4.2 Bell bound (reworded) | `n = 0, 1, 2, 3`; `t ∉ ℤ≥0` | `dim Hom(𝟙, X^n)` = set partitions of `n` points = `1, 1, 2, 5`; in the semisimple range this is the multiplicity of `𝟙`, so `length ≥ B_n`; EGNO Remark 9.12.6 the same | true | none |
| 4.2 not super-Tannakian (new) | TannakianCategories §4.4 | supplier: Schur-annihilated ⇔ moderate growth; all annihilated ⇒ super fiber functor; needed: super fiber functor ⇒ moderate growth, not stated | true, step unowned | R01 |
| 4.2 restriction (reworded) | generator dimensions | `(t−1)+1 = t`; `(2t−2)+2 = 2t`; `A ⊕ 𝟙`: `εη = (t−1)+1`; Comes–Ostrik Def. 6.7 sends the generator to generator plus unit | agree | none |

The rows for the untouched statements (0.1 composition, 0.2 sign convention, 1.1 definitions, 1.2 `dim X^m = t^m`, 2.2) stand as in the previous review, of `8415b3d`.

- Source locators checked against the text: 15 (EGNO Lemma 9.12.1, Remarks 9.12.3, 9.12.6, 9.12.8, Theorems 9.12.5, 9.12.10, 9.12.13, Exercises 9.12.11, 9.12.14; Comes–Ostrik §2, Cor. 5.23, Def. 6.7; Comes–Wilson §3.1 words and diagrams, Prop. 3.5.1, Thm 4.6.2; its §§5 and 8 opened for the specializations).
- Library declarations opened at the pin: `CategoryTheory.MonObj` (`Mathlib/CategoryTheory/Monoidal/Mon.lean`), `ComonObj` (`…/Monoidal/Comon_.lean`), `RigidCategory` (`…/Monoidal/Rigid/Basic.lean`), `SymmetricCategory` (`…/Monoidal/Braided/Basic.lean`), `Mat_`, `Karoubi`; Tau Ceti `BrauerDiagram`, `composeDiagram`, `middleLoopCount`, `permToBrauer`, `BrauerAlgebra`, `CellularBasis`, `leftTrace`, `trace` (`TauCeti/CategoryTheory/Monoidal/Pivotal/Spherical.lean`), `youngSymmetrizer`, `spechtModule`, `finrank_eq_prod_coweightPairing_div`.
- Cross-roadmap citations resolved: 14 of 14 exist on main (table above); 12 state what is used, 2 in part.
- Automatic checks: all passed on this head; the dependency check is clean. `Suggested.lean` elaborates with no message (it declares nothing, so there is no signature to compare and no one-tactic probe to run).
- Headlines: the universal properties (§§2.1–2.2), generic classification and abelianness (§§3.1–3.2), the specialization functors (§4.1) and the Bell bound (§4.2); none is statable at the pins (no partition category, no varying-size or oriented Brauer category), and the docstring says so.

Source independence: changed passages only; 8 passages compared with 3 sources (EGNO, Comes–Ostrik, Comes–Wilson), none shared; largest share EGNO, 24 of 35 locators; the diff adds, removes and reorders no layer, so the contents comparison stands as before: independent. Deligne 2007 and Deligne 2002 were not read.

Research link: The four categories are those of Deligne–Milne 1982 and Deligne 2007; Layer 3 states results of Comes–Ostrik 2011 and Comes–Wilson 2012, Layer 4 the specializations to supergroups, and §4.2 the failure of the growth condition of Deligne 2002. Rests on the README's references and on EGNO §9.12, Comes–Ostrik and Comes–Wilson as read.

## Not verifiable

- Deligne, La catégorie des représentations du groupe symétrique S_t (2007), §8.3: no legal copy read; the locator is confirmed only through Comes–Ostrik's reference before their Definition 6.7.
- Deligne, Catégories tensorielles (2002): not opened; read only as TannakianCategories §4.4 restates it.
- "Generic branching rules" (§4.2) and "the criterion for two idempotent presentations to be isomorphic" (§1.2) still carry no explicit statement to check.

## Source issues

- **Misprint** in EGNO at §9.12.1, p. 306: the source writes the refinement relation and the sum defining the second basis with the inequality one way round; it should be reversed, the sum running over coarser partitions; affects nothing; corrected in print at the authors' errata list, entry for p. 306, line 10.
- **Misprint** in EGNO at Exercise 9.12.11, p. 309: the source describes the factor `d_λ` as the dimension of a representation of the general linear group of rank `|λ|`; it should be rank `r`, the number of parts; affects nothing; corrected in print at the authors' errata list, entry for p. 309.
- **Misprint** in EGNO at §9.12.3, p. 310, last paragraph: the source gives the highest weight as the sum of `λ_i ω_i`; it should be the sum of `(λ_i − λ_{i+1}) ω_i` with `λ_{r+1} = 0`; affects nothing; corrected in print at the authors' errata list, entry for p. 310.

## For the human reviewers

- **Licence / authorship.** The pull request's description states the text was written "aided by Muse Spark and Codex", that no Lean ran locally, and gives the contributor's e-mail address; the README no longer carries that line.
- **Not tested.** Deligne 2007, the primary source for the symmetric-group category and its universal property, could not be read; §2.1 was checked by computation and against Comes–Ostrik only.
