# Review of TensorMoritaAndCentres (pull request #6631 at bfe91c0)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 123 changed lines since `5ef5b07`. The three new sections (1.3, 2.3, 3.4), the narrowed *Needs* lines of 2.2 and 3.1, and the summary, scope and reference lines were read against EGNO §§7.17 and 8.7 and against the supplier sections they cite. One finding: the duality theorem of 2.3 is stated for categories and modules that neither its own hypotheses nor EGNO Theorem 7.17.4 cover. Sections 1.3 and 3.4 are sound as stated. Three small corrections and one format note do not block; nothing is left for a human to decide.

## R01 (P2) — Section 2.3 states the dominance/full-faithfulness exchange in a generality that neither its hypotheses nor EGNO Theorem 7.17.4 cover

An implementer who follows the citation gets a proof of a narrower statement, and the construction as hypothesised cannot be applied to its own output. The section takes "finite tensor categories C,D" and a module M that is exact over both, not required to be indecomposable over C, and says "The duals may be multitensor categories when M is decomposable" (lines 167–175). It then asserts that dualizing twice recovers F and that dominance and full faithfulness are exchanged (lines 177–179). Dualizing F* means applying the construction to a tensor functor `D*_M → C*_M` between multitensor categories, which the opening hypotheses exclude. EGNO sets up exact pairs for finite multitensor C, D (opening of §7.17, p. 170), but before Definition 7.17.3 (p. 171) it restricts to tensor categories with M indecomposable over C and says only that the results can be extended; the proof of Theorem 7.17.4 compares Frobenius–Perron dimensions of images through Corollaries 6.3.5 and 6.3.6, which are stated for tensor functors between finite tensor categories. So "with the stated faithful-module generality" (line 184) attributes to the source a case it does not prove, and the README names no route for it. The third paragraph depends on the same case when read with its locator: the proof of Proposition 7.17.5 applies Theorem 7.17.4 to the inclusion of the diagonal subcategory `⊕_i E_ii` in E, a functor of multitensor categories.

The smallest change has two parts. State the exact pair, F* and the double-dual comparison for finite multitensor C, D with M faithful and exact over both, as the opening of EGNO §7.17 does. For the exchange theorem, either add "C, D tensor and M indecomposable over C" (the case Theorem 7.17.4 proves, and the only one 3.4 uses, since D is indecomposable over `C ⊠ D^rev`), or keep the general statement and give its route. One half is direct: if F is dominant, a C-module transformation between D-module endofunctors is a D-module transformation, because the compatibility square at a subquotient of F(X) follows from the square at F(X) by exactness of the action and of module functors (FiniteTensorAndExactModuleCategories §§1.1, 2.2). The other implications need an argument on the blocks of the multitensor duals. If the restricted form is chosen, the diagonal-component equivalence `E_jj^rev ≃ (E_ii)*_(E_ij)` can still be obtained without it, from the 2-equivalence of 2.2 applied to the faithful exact E-module `E ⊗ 𝟙_i`, whose dual is `E_ii^rev` and which sends `E ⊗ 𝟙_j` to `E_ij`.

## C01 — The unit decomposition used for the diagonal components in 2.3 has no locator and no provider

The third paragraph of 2.3 (lines 186–194) starts from the decomposition of the unit into simple summands and proves that each `E_ii` is a finite tensor category and each `E_ij` is nonzero. This rests on semisimplicity of `End(𝟙)`, on `𝟙_i ⊗ 𝟙_j = 0` for i ≠ j, and on nonvanishing of every block for indecomposable E. None of the sections on its *Needs* line states these (FiniteTensorAndExactModuleCategories on main assumes a simple unit throughout), and no locator is given. Add them to what the paragraph proves, with EGNO Theorem 4.3.1 and Remark 4.3.4. An open revision of FiniteTensorAndExactModuleCategories (#6418) adds a section "Units, multitensor blocks and unit extensions" with the same block statements; whichever of the two merges second should cite the other instead of proving the blocks twice.

## C02 — The *Needs* line of 3.4 omits the Deligne product and the divisibility statement its route uses

The route of 3.4 dualizes the inclusion `C ⊠ D^rev → D ⊠ D^rev` acting on D (EGNO, proof of Theorem 7.17.6, p. 172), so it uses the finite Deligne product and its tensor structure, FiniteTensorAndExactModuleCategories §0.4; the line (lines 310–311) lists §§0.1, 0.5, 2.1, 3.2 only, and 3.1 supplies the regular action of `C ⊠ C^rev` alone. The "algebraic-integrality step" is EGNO Corollary 6.2.2 (p. 123), for a surjective tensor functor between finite tensor categories; §0.5 of the supplier states the identity of Theorem 6.2.1 it follows from, but not the divisibility. Add §0.4 to the line and the locator Corollary 6.2.2 to the step.

## C03 — The module docstring of `Suggested.lean` does not name the three new headline statements

The README now has three further headline statements: the two induction functors (1.3), the exchange of dominance and full faithfulness (2.3) and the Lagrange index theorem (3.4). The docstring names only 1.2, 2.2 and 3.3 as not statable. None of the three is statable at the pins: the pinned libraries have left-linear functors and their transformations (`CategoryTheory.Functor.LeftLinear`, `CategoryTheory.NatTrans.IsLeftLinear`) but no monoidal category of module endofunctors and no Frobenius–Perron dimension of a nonsemisimple finite tensor category. Add one sentence saying so.

## N01 — The EGNO reference entry lists the new theorems but not their sections

The entry adds Theorems 7.17.4, 7.17.6 and Proposition 8.7.1 while its section list still reads "§§7.11–7.12, 7.16, 8.5 and 8.12"; add §§7.17 and 8.7.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 1.3 α⁺, α⁻ are strong monoidal C → Fun_C(M,M) with tensorator m⁻¹ | strict M; composite α(X)α(Y) against α(X⊗Y) at Z | α⁺: c_(Y,Z) then c_(X,Z) = c_(X⊗Y,Z); α⁻: c_(Z,Y)⁻¹ then c_(Z,X)⁻¹ = c_(Z,X⊗Y)⁻¹ | both hexagons close; agrees with EGNO (8.20) | none |
| 1.3 identity functor C^rev → C with tensorator c_(X,Y) | type of the tensorator | X⊗Y → Y⊗X = image of X ⊗^rev Y | well typed; monoidal by the hexagon | none |
| 1.3 Checks | C = Vec; nonsymmetric braiding; noninvertible M | c = c⁻¹ in Vec; ratio c_(Y,X)c_(X,Y) ≠ id; functors defined without invertibility | true | none |
| 2.3 F dominant ⇔ F* fully faithful | Rep(G) → Vec on Vec; Vec → Rep(G) on Vec; Vec → Vec_G on Vec_G | F* = Vec → Vec_G: full, not dominant; F* = Vec_G → Vec: dominant, not full; F*(⊕g) = all-ones matrix in Mat_n(Vec): dominant | true on instances; general case not in source | R01 |
| 2.3 double dual F** = F | M decomposable over C (Vec → Vec_G) | F*: Vec_G^rev → Mat_n(Vec), target multitensor; README hypothesis: tensor | hypothesis excludes F* | R01 |
| 2.3 E_jj^rev ≃ (E_ii)*_(E_ij) | E = Mat_2(Vec); route via 2.2 with M = E⊗𝟙_i | E_ii = Vec, E_ij = Vec, dual Vec; Fun_E(E𝟙_i, E𝟙_j) = 𝟙_i E 𝟙_j | true; matches Prop 7.17.5 | C01 |
| 2.3 E_ij exact over E_ii | P projective in E_ii, X in E_ik | P projective in E (summand); P⊗X projective in E, lies in E_ik | true | none |
| 2.3 Check Rep_k(G) → Vec_k | G nontrivial, char 0 | regular rep maps onto every object; Hom(F𝟙,FV) ≠ Hom(𝟙,V) for V = k[G] | dominant, not full | none |
| 3.4 FPdim(D)/FPdim(C) algebraic integer | Vec_H ⊂ Vec_G; Vec ⊂ Fib; Vec ⊂ Rep_k(G), p divides order of G | [G:H]; 1+φ² = (5+√5)/2, root of x²−5x+5; order of G | true; matches Thm 7.17.6 | none |
| 3.4 D exact over C ⊠ D^rev, not over C | Vec ⊂ Rep_k(C_p), char p | (P⊠Q)·X = P⊗X⊗Q projective as Q is; 𝟙·X = X not projective | true; README check correct | none |
| 3.4 weakly integral ⇒ integer | ratio rational and algebraic integer | ℚ ∩ algebraic integers = ℤ; positive as both dimensions positive | true | none |
| 3.4 route dimension count | F*: Z(D) → (C⊠D^rev)*_D | FPdim(D)² against FPdim(C)·FPdim(D); ratio FPdim(D)/FPdim(C) | Cor 6.2.2 applies (D indecomposable over C⊠D^rev) | C02 |
| 2.2, 3.1 narrowed *Needs* | old "Layers 0–1", "Layers 0–2" | new lists omit 1.3, 2.3 only; 2.3 → 2.2, 3.4 → 2.3, 3.1 | no cycle | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.3 | FiniteTensorAndExactModuleCategories §1.1 | yes | yes: module functors, transformations, composition | |
| 1.3 | FiniteTensorAndExactModuleCategories §2.2 | yes | yes: exactness of module functors on exact modules | |
| 2.3 | FiniteTensorAndExactModuleCategories §0.1 | yes | yes: finite algebra models | |
| 2.3 | FiniteTensorAndExactModuleCategories §0.3 | yes | yes: adjoints of finite functors | |
| 2.3 | FiniteTensorAndExactModuleCategories §0.5 | yes | yes: FP dimension; the subquotient condition, there called surjectivity | |
| 2.3 | FiniteTensorAndExactModuleCategories §§2.1–2.2 | yes | yes: exactness, components, module-functor exactness | unit decomposition not there (C01) |
| 2.3 | FiniteTensorAndExactModuleCategories §3.2 | yes | yes: reconstruction | |
| 3.1 | FiniteTensorAndExactModuleCategories §§0.4–0.5 | yes | yes: finite Deligne product with its tensor structure, simples and projective covers; FP dimension with `FPdim(C) = Σ FPdim(S_i) FPdim(P_i)`, surjective functors | citation unchanged; only the layer list on the line narrowed |
| 3.1 | FiniteTensorAndExactModuleCategories §§3.1–3.2 | yes | yes: internal Hom and internal-end algebra; reconstruction `M ≌ RightMod_C([m,m])` under its two hypotheses | citation unchanged |
| 3.4 | FiniteTensorAndExactModuleCategories §§0.1, 0.5, 2.1, 3.2 | yes | yes, except the Deligne product (§0.4) and divisibility (C02) | |

- Source locators checked against the text: 15 in EGNO (Definitions 7.17.1–7.17.3, Theorem 7.17.4, Proposition 7.17.5, Theorem 7.17.6, Remark 7.17.7, (8.20), Proposition 8.7.1, Remark 8.7.2; also Corollary 6.2.2, Corollaries 6.3.5–6.3.6, Definition 4.11.1, Theorem 4.3.1, Remark 4.3.4). EGNO line 8524–8596, 10374–10401, 6258, 4307.
- Seeded sample: the targets in untouched sections (0.1–1.2, 2.1, 2.2, 3.1–3.3) fall outside the change; only the *Needs* lines of 2.2 and 3.1 changed and were checked.
- Library declarations opened at the pin: `CategoryTheory.BraidedCategory` (Mathlib/CategoryTheory/Monoidal/Braided/Basic.lean), `CategoryTheory.Functor.Monoidal` (Mathlib/CategoryTheory/Monoidal/Functor.lean), `Functor.LeftLinear` and `NatTrans.IsLeftLinear` (TauCeti/CategoryTheory/Monoidal/Action/LinearFunctor.lean).
- Cross-roadmap citations resolved: 8 rows above, all on main; the consumer edit in FusionExtensionsAndBrauerPicard §§0.1, 0.3 cites sections that exist at this head.
- Record against the merge base: no layer, section or item removed or retitled; 3 sections added under new ids.
- Automatic checks: all passed. Dependency check: `depcheck: 37 roadmaps, 142 edges, 0 problem(s)`. `Suggested.lean` elaborates with no message (it declares nothing; no one-tactic probe applies).
- Overlap check: read FiniteTensorAndExactModuleCategories (main and the open revision), ConcreteFusionCategories, TensorFibreFunctorsAndReconstruction, BraidedFusionAndModularData; multitensor unit blocks are stated here (2.3) and in the open revision of FiniteTensorAndExactModuleCategories (C01); α-induction is owned here and consumed by FusionExtensionsAndBrauerPicard §0.3; nothing else shared.
- Source independence: 7 passages compared with 1 source (changed passages only), none shared; largest share EGNO; arrangement not compared (no layer added, removed or reordered).
- Research link: Sections 2.3 and 3.4 are the duality and Lagrange theorems of Etingof–Ostrik (2004) as presented in Etingof–Gelaki–Nikshych–Ostrik (2015) §7.17; 1.3 is the α-induction of EGNO §8.7 used for Picard groups of braided categories. Rests on the README's sources and EGNO's notes to Chapters 7 and 8.

## Not verifiable

- The exchange theorem of 2.3 for M decomposable over C: EGNO asserts the extension without proof; checked on three instances only.

## Source issues

- **Misprint** in EGNO at the proof of Theorem 7.17.4, p. 171: the source says the dimension comparisons follow from Propositions 6.3.5 and 6.3.6; it should be Corollaries 6.3.5 and 6.3.6; affects nothing.
- **Misprint** in EGNO at Definition 4.11.1: the source says a tensor subcategory C of D contains the unit object of C; it should be the unit object of D; affects nothing.
- **Gap** in EGNO at §7.17, before Definition 7.17.3, p. 171: the source says the results for tensor categories and C-indecomposable modules extend to the general multitensor case, and uses that case in Proposition 7.17.5; it should give the extension; affects the proof.

## For the human reviewers

- none
