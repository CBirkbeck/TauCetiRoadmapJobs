# Review of ReducedYetterDrinfeldPrimeRibbonCategories (pull request #6852 at 2ee5f03)
**Verdict:** accepted

**Summary.** Accepted: the previous blocking supplier citation is repaired, and the added Deligne factor-embedding argument follows from the cited finite algebra models and product construction. There are no remaining findings, small corrections or format notes. Nothing additional requires a human decision beyond final approval.

## Previous findings

- R01 — repaired: §3.3, lines 111–113, states the exact fully faithful factor embedding and its topologizing image directly; its prerequisites and supplier contracts no longer import BraidedFusionAndModularData §§5.1, 5.6–5.7.

The previous C01 is repaired by `core = true`; C02 by the description's hash-free list of three open suppliers; N01 by the helper names in §4.3 and the qualified skew-primitive name in the contracts.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 3.3 fully faithful factor functor | A=B=Rep(C₂); X=1⊕sign | End_A(X)=k²; End_(A⊠B)(X⊠1)=k²⊗k=k² | full faithfulness agrees | R01 repaired |
| 3.3 exactness and subquotients | finite algebra model; unit represented by simple S; M=k², dim S=d | 0→kᵈ→k²ᵈ→kᵈ→0; submodules U⊗S have dimension d·dim U | matrix action on S forces this submodule form | added argument valid |
| 3.3 tensor and dual closure | X,Y in A; simple unit in B | (X⊠1)⊗(Y⊠1)=(X⊗Y)⊠1; both duals give X*⊠1 | image closed under tensor and duals | added argument valid |
| 3.3 proper nontrivial image | A=B=Rep(C₂); boundary A=Vec or B=Vec | image simples=2, ambient simples=4; A=Vec gives image Vec; B=Vec gives whole category | both nontriviality guards necessary | added argument valid |
| 3.3 primeness implication | quotient endpoints 0 and ker ε | image categories Rep(U) and Vec; a proper nontrivial factor image equals neither | contradiction uses §2.2 and §3.2 | no centralizer theorem needed |
| 4.3 helper identification | N=4,z=3; primitive ω of order 4 | Q=[[-3,1],[2,-3]]; hPaired=(g₁⁰g₂³,g₁²); fᵢgᵢ=(g₂³,g₁²) | matches after group relations | names now explicit |
| 4.3 root-vector helpers | ω⁴=1 | hB=v₁v₂−ωv₂v₁; hB'=w₁w₂−ω²w₂w₁; ω⁻²=ω² | matches §4.2 | names now explicit |

Rows for untouched statements stand as in the previous review of `2b5cdf3`.

For the subquotient calculation, the algebra acting on the simple module S has image End_k(S), since k is algebraically closed. Its invariant subspaces in M⊗S are precisely U⊗S; invariance under the other algebra is precisely its invariance on U. This also covers nonsemisimple finite algebra models. Full faithfulness uses End(S)=k, not semisimplicity of B.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 3.3 | HopfCentralQuotients §0.3 | yes, #6845 | yes | finite Hopf Drinfeld-map/nondegeneracy comparison |
| 3.3 | FiniteTensorAndExactModuleCategories §0.1 | yes, main | yes | finite algebra models and linear equivalences |
| 3.3 | FiniteTensorAndExactModuleCategories §0.4 | yes, main | yes | finite Deligne products, componentwise tensor and duals, simple unit |
| 3.3 | FiniteTensorAndExactModuleCategories §0.5 | yes, main | yes | projective-weighted FP dimension and product formula |

- Sources: Z Definition 2.4, Corollaries 4.10 (pp. 20–21) and 4.15 (p. 22), and Example 2.16 (pp. 11–12) re-read; the factor embedding is explicitly a construction from suppliers, not attributed to a numbered theorem of Z. Sampled §4.3 changed only its helper-name sentence.
- Library: opened Mathlib/RingTheory/Coalgebra/Primitive.lean:48, Mathlib/RingTheory/HopfAlgebra/Basic.lean:64 and Mathlib/RingTheory/HopfAlgebra/Quotient.lean:40; the latter needs the separate two-sided ideal instance for the quotient.
- Signatures: all 10 supplied elaborated types compared with unchanged Suggested.lean and the added helper-name sentence; no lost binder or new Lean statement. The prior one-tactic probe remains applicable.
- Automatic checks: all passed at this head, including the targeted build and supplier-gap check. Independent elaboration succeeded with only the expected `sorry` warning at line 92.
- Dependency check: `depcheck: 140 roadmaps, 690 edges, 0 problem(s)`; no UPWARD or CYCLE.
- Section check: `sections: 0 finding(s) against bca30b5814e4 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`; open suppliers resolved at CoalgebraFiltrationsAndChevalley #6418 (831061e), DiagonalNicholsAlgebrasAndPointedGeneration #6822 (643919a), HopfCentralQuotients #6845 (99b4b78).
- PR text: describes the added roadmap, its dimension headline and its three open suppliers; no stale pinned hash. The remaining BraidedFusionAndModularData entry is in the generated `depends-on` block, outside the prose check. No files changed outside this folder.
- Filed text: none found.

Overlap check: re-read HopfCentralQuotients, SemisimpleCentralDoubleQuotients and HopfBraidingAndDoubles scope; central quotient theory belongs to the first, A(p,q) to the second, R/double dictionaries to the third. The changed factor embedding is derived here from FiniteTensorAndExactModuleCategories §§0.1, 0.4; BraidedFusionAndModularData's open Layer 5 owns the stronger centralizer/decomposition results. Its mention at line 153 is an ownership exclusion, not an imported prerequisite. Other overlap conclusions stand as in the previous review.

Source independence: changed passages only; 2 passages (§§3.3, 4.3) compared with 1 source (Z), no copied expression found. The other changes name existing declarations or delimit ownership. Largest source share remains Z, 35 of 52 numbered source-line locators as counted previously; no layer added, removed or reordered, so the previous independent-arrangement assessment stands.

Research link: The headline targets are Theorems 2.15, 4.6, 4.14 and Corollaries 4.7, 4.15 of Zhou (2025), which build prime nonsemisimple modular categories on the reduced data and double quotient of Andruskiewitsch–Radford–Schneider (2010), Definition 3.2 and Theorem 3.7; rests on the README and both texts as read.

Scope: mainstream mathematics — Andruskiewitsch–Radford–Schneider, J. Algebra 324 (2010) 2932–2970 (arXiv journal reference); Zhou, J. Algebra 662 (2025) 832–851 (Crossref record of the published version, read here as arXiv v2); Etingof–Gelaki–Nikshych–Ostrik, AMS 2015. The pull request's author is not an author of any; pointed Hopf algebras and modular tensor categories.

## Filed text

Filed text: none found.

## Not verifiable

- Zhou's published version remains unverified; the cited arXiv v2 was read. The untouched description's K(α,n) exclusion calculation remains unverified as in the previous report.

## Source issues

- **Misprint** in Z at Example 2.16, (2.16), p. 12: the source says conjugation of a negative generator produces a positive generator; it should be the same negative generator; affects nothing.
- **Error** in Z at Example 2.16, (2.19), p. 12: the source says the negative coefficients use q₁₂; it should be q₂₁, because the negative braiding is inverse transpose; affects a stated result.

## For the human reviewers

- none
