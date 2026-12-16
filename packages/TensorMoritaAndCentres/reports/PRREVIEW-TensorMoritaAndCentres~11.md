# Review of TensorMoritaAndCentres (pull request #6631 at 2727390)

**Verdict:** accepted

**Summary.** An incremental re-review of the 130 lines changed since `bfe91c0`. The one finding of the previous review is repaired: the exchange of dominance and full faithfulness in 2.3 is now stated for tensor categories with a module indecomposable over C, the case EGNO Theorem 7.17.4 proves, and the general multitensor case is a separate target (2.4) with its own route; the diagonal-component equivalence no longer rests on the restricted theorem. No finding remains. Three small corrections and one format note do not block; nothing is left for a human to decide.

## C01 — The *Needs* line of 2.3 omits §3.1, which supplies the dimension equality its exchange theorem uses

An implementer who follows the stated route for the exchange theorem needs `FPdim(C*_M) = FPdim(C)` and `FPdim(D*_M) = FPdim(D)` before Corollaries 6.3.5–6.3.6 can be applied: the proof of EGNO Theorem 7.17.4 opens with them, from Corollary 7.16.7 (EGNO line 8551–8552). In this roadmap that equality is the "Morita-dual FP invariance" of 3.1 (lines 268–271), and the *Needs* line of 2.3 (lines 199–200) lists §§1.1–1.2, 2.2 and supplier sections only. Adding §3.1 for the exchange theorem creates no cycle: 3.1 needs Layer 0, §§1.1–1.2 and 2.1–2.2, not 2.3. The line of 3.4 already lists §3.1 for the same comparison.

## C02 — The description does not mention the new section 2.4 and counts three new sections

The description lists "TensorMoritaAndCentres §§1.3, 2.3, 3.4" and says "all three new sections have unique identifiers and Needs lines". This head adds four sections: 2.4, the general multitensor exchange, is new, and the exchange theorem of 2.3 is now restricted to tensor categories with M indecomposable over C. Text that would be right: "§§1.3, 2.3, 2.4, 3.4 … §2.3 proves the exchange for tensor categories and a C-indecomposable module (EGNO Theorem 7.17.4); §2.4 states the general multitensor case as a separate target", and "all four new sections". The sentence "No … Lean implementations are changed" would also say that the module docstring of `Suggested.lean` gains five lines naming the statements of §§1.3, 2.3–2.4 and 3.4 as not statable.

## C03 — The unit-block statements of 2.3 are also stated by an open revision of FiniteTensorAndExactModuleCategories

The third paragraph of 2.3 (lines 188–193) now proves semisimplicity of `End(𝟙)`, orthogonality of the unit summands, and nonvanishing of every block of an indecomposable multitensor category. The open revision of FiniteTensorAndExactModuleCategories (#6418) adds §0.6 "Units, multitensor blocks and unit extensions" with the same statements, including "C is indecomposable iff every `C_ij` is nonzero". That revision is not on main, so this roadmap cannot cite it and stating the blocks here is right for now. Whichever of the two merges second should replace its copy by a citation of the other, so that the blocks have one owner.

## N01 — Two of the block statements in 2.3 are exercises in EGNO, not at the locators given

The parenthesis "(EGNO Theorem 4.3.1, Remark 4.3.4)" on line 193 covers semisimplicity and the block decomposition. Orthogonality `𝟙_i⊗𝟙_j=0` is Exercise 4.3.3, and the fact behind nonvanishing of all blocks (a product of nonzero objects of `C_ij` and `C_jk` is nonzero) is Exercise 4.3.11(1). Adding the two exercise numbers would tell a reader that the source leaves these to be proved.

## Previous findings

- R01 — repaired: "For the dominance/full-faithfulness exchange in this section require C,D to be tensor categories and M to be indecomposable over C"; 2.4 states the general case with a route; the diagonal components use the column module `E⊗𝟙_i`.
- C01 — repaired: 2.3 now proves "semisimplicity of End(𝟙), orthogonality 𝟙_i⊗𝟙_j=0 for i≠j, and nonvanishing of all blocks E_ij" with EGNO Theorem 4.3.1 and Remark 4.3.4; the overlap with the open revision is written again as C03.
- C02 — repaired: the line reads "FiniteTensorAndExactModuleCategories §§0.1, 0.4–0.5, 2.1, 3.2" and the route says "Apply EGNO Corollary 6.2.2 to the resulting surjective tensor functor".
- C03 — repaired: the docstring names the induction functors of §1.3, the exchange theorem of §§2.3–2.4 and §3.4, each with the carrier it lacks at the pins.
- N01 — repaired: the entry reads "§§7.11–7.12, 7.16–7.17, 8.5, 8.7 and 8.12".

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 2.3 exact pair, F*, F** = F for multitensor C, D | Vec→Vec_G on Vec_G; Vec⊕Vec→Mat₂(Vec) on the column Vec² | F*: Vec_G^rev→Mat_n(Vec), pair again exact and faithful; F*: Vec→Vec⊕Vec diagonal, units of C*_M act as component identities | hypotheses now cover F*; matches EGNO §7.17 opening | none |
| 2.3 exchange, C, D tensor, M indecomposable over C | Rep_k(G)→Vec on Vec; Vec→Rep_k(G) on Vec | F* = Vec→Vec_G: full, not dominant; F* = Vec_G→Vec: dominant, Hom(F*δ_g,F*δ_h)=k ≠ 0 | true; M indecomposable over D too, so duals are tensor and Cor. 6.3.5–6.3.6 apply | C01 (FPdim of duals from 3.1) |
| 2.3 blocks of indecomposable E | relation i~j iff E_ij≠0 | symmetric by duals; transitive: X⊗Y=0 forces Y ⊂ X*⊗X⊗Y = 0 | one class iff indecomposable; all blocks nonzero | N01 |
| 2.3 E_jj^rev ≃ (E_ii)*_(E_ij) by the column module | E = Mat_n(Vec); general E | Fun_E(E𝟙_i,E𝟙_i) = 𝟙_iE𝟙_i reversed = E_ii^rev; N ↦ 𝟙_iN sends E𝟙_j to E_ij; End_E(E𝟙_j) = E_jj^rev | true; no use of Theorem 7.17.4 | none |
| 2.3 Check Mat_n(Vec_k) | n summands | blocks 𝟙_iE𝟙_j = Vec; dual of column = Vec | true | none |
| 2.4 F dominant ⇒ F* fully faithful | Δ: Vec→Vec⊕Vec on Vec⊕Vec | F* = Vec⊕Vec→Mat₂(Vec) diagonal blocks: Hom spaces equal, full | true; F* is always faithful | none |
| 2.4 F fully faithful ⇒ F* dominant, by epic counit | Vec→Rep_k(G) on Vec; Vec⊕Vec→Mat₂(Vec) on Vec²; Vec⊕Vec→Vec_G⊕Vec regular | R(V)=⊕_g V, counit V^n→V epic; F* = Vec→Vec⊕Vec diagonal, dominant not full; F* = Vec_G→Mat_n(Vec) dominant | true on instances; epic counit ⇔ dominance since projectives are injective | none |
| 2.4 converses from F** = F | apply both implications to F* | F* dominant ⇒ F** = F fully faithful; F* fully faithful ⇒ F dominant | closes both equivalences; needs the dual pair exact and faithful (stated in 2.3) | none |
| 2.4 Check Vec→Vec⊕Vec | End(F𝟙) against End(𝟙); off-diagonal block of Mat₂(Vec) | k² ≠ k, (V,W) ⊂ Δ(V⊕W); off-diagonal object not a subquotient of a diagonal one | F dominant not full, F* full not dominant | none |
| 3.4 route through C⊠D^rev → D⊠D^rev on D | Vec_H ⊂ Vec_G; Vec ⊂ Rep_k(C_p), char p | FPdim(D)²/(FPdim(C)FPdim(D)) = [G:H]; (P⊠Q)·X = P⊗X⊗Q projective by Q, 𝟙·X = X not | Cor. 6.2.2 applies to F*: Z(D) → (C⊠D^rev)*_D; D indecomposable over C⊠D^rev | none |

The rows of the previous review for untouched statements (1.3, the Checks of 3.4, the narrowed *Needs* lines of 2.2 and 3.1) stand as in the previous review, of `bfe91c0`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.3 | FiniteTensorAndExactModuleCategories §0.1 | yes | yes: finite algebra models | |
| 2.3 | FiniteTensorAndExactModuleCategories §0.3 | yes | yes: adjoints of exact functors between finite categories | |
| 2.3 | FiniteTensorAndExactModuleCategories §0.5 | yes | yes: FP dimension and surjective functors | dual-category dimension is 3.1 here (C01) |
| 2.3 | FiniteTensorAndExactModuleCategories §§2.1–2.2 | yes | yes: exactness, components, exactness and adjoints of module functors | supplier has a simple unit; 2.3 itself extends to multitensor actions |
| 2.3 | FiniteTensorAndExactModuleCategories §3.2 | yes | yes: reconstruction | |
| 2.4 | FiniteTensorAndExactModuleCategories §§0.1, 0.3 | yes | yes: algebra models; right adjoint of an exact functor of finite categories | |
| 2.4 | FiniteTensorAndExactModuleCategories §§2.1–2.2 | yes | yes: exactness of the action and of module functors, used for the subquotient argument | |
| 2.4 | FiniteTensorAndExactModuleCategories §§3.1–3.2 | yes | yes: internal Homs, reconstruction | |
| 3.4 | FiniteTensorAndExactModuleCategories §§0.1, 0.4–0.5, 2.1, 3.2 | yes | yes: Deligne product with its tensor structure (0.4), FP dimension (0.5), projective-action criterion (2.1) | divisibility is EGNO Corollary 6.2.2, now cited |

- Source locators checked against the text: 9 in EGNO (Theorem 4.3.1, Exercise 4.3.3, Remark 4.3.4, Exercise 4.3.11, Corollary 6.2.2, Corollaries 6.3.5–6.3.6, §7.17 opening through Theorem 7.17.6, Corollary 7.16.7). EGNO line 3748–3775, 3812–3814, 6258–6263, 6403–6414, 8426–8427, 8524–8592.
- Seeded sample: of the sampled targets, 2.3, 2.4 and 3.4 fall in the change and were checked as above; the others are untouched.
- Cross-roadmap citations resolved: 9 rows above, all on main. The consumer lines of FusionExtensionsAndBrauerPicard (§§1.3, 3.1–3.3 of this roadmap) cite sections that exist at this head.
- Record against the merge base: no layer, section or item removed or retitled; four sections added under new ids (1.3, 2.3, 2.4, 3.4).
- Automatic checks: all passed. Dependency check: `depcheck: 37 roadmaps, 142 edges, 0 problem(s)`. `Suggested.lean` elaborates with no message; it declares nothing, so no signature comparison or one-tactic probe applies. No change outside the two folders of the pull request.
- Overlap check: read FiniteTensorAndExactModuleCategories (main and the open revision), ConcreteFusionCategories, FullCentresAndModularInvariants (by search for exact pairs and dual tensor functors: none); multitensor unit blocks are stated here (2.3) and in §0.6 of the open revision of FiniteTensorAndExactModuleCategories (C03); exact pairs and the exchange theorems are stated only here.
- Source independence: 6 passages compared with 1 source (changed passages only), none shared; largest share EGNO; arrangement not compared again (2.4 is a section added inside Layer 2, no layer added, removed or reordered).
- Research link: Sections 2.3, 2.4 and 3.4 are the duality and Lagrange theorems of Etingof–Ostrik (2004) as presented in Etingof–Gelaki–Nikshych–Ostrik (2015) §7.17; 1.3 is the α-induction of EGNO §8.7 used for Picard groups of braided categories. Rests on the README's sources and EGNO's notes to Chapters 7 and 8.

## Not verifiable

- The general multitensor exchange of 2.4: EGNO asserts it without proof; the route of 2.4 was checked for consistency and on four instances, not proved.

## Source issues

- **Misprint** in EGNO at the proof of Theorem 7.17.4, p. 171: the source says the dimension comparisons follow from Propositions 6.3.5 and 6.3.6; it should be Corollaries 6.3.5 and 6.3.6; affects nothing.
- **Gap** in EGNO at §7.17, before Definition 7.17.3, p. 171: the source says the results for tensor categories and C-indecomposable modules extend to the general multitensor case, and uses that case in Proposition 7.17.5; it should give the extension; affects the proof.

## For the human reviewers

- none
