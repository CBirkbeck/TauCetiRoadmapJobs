# Review of BraidedFusionAndModularData (pull request #6845 at 99b4b78)
**Verdict:** accepted

**Summary.** An incremental re-review of the 93 lines changed since `6603bb8`. All three findings of the previous review are repaired: Layer 5 now works in arbitrary characteristic, 5.6 needs the pinned ribbon and balanced structures instead of a semisimple spherical section, and `Suggested.lean` states the double-centralizer theorem of 5.5 and names the Layer 5 targets that are not statable; the new statement was read against Shimizu Theorem 4.9, elaborated, and tested on instances. No finding remains. There are two small corrections and one format note, none blocking, and nothing is left for a human to decide.

## C01 — The sentence of 5.5 that points to the Lean statement names it `D″ = D`, but in this section's letters the theorem is `E″ = E`

In 5.5 (line 294) the README says "Suggested.lean states the nondegenerate case `D″ = D` as `Layer5.centralizer_centralizer`". In 5.5 the ambient category is `D` and the tensor full subcategory is `E`; the sentence two lines above reads "nondegenerate D gives E''=E", and the Lean theorem concludes `centralizer (centralizer E) = E` for a tensor full `E`. `D″ = D` is Shimizu's lettering of (4.8), where `D` is the subcategory and `C` the ambient category; in the README's lettering it reads as the trivial statement about the whole category. Write `E″ = E`.

## C02 — The description orders this change against two of the open pull requests that conflict with it in this folder, and not against the other two

The description says "This change conflicts textually with #6418 … and #6762 in that README; whichever merges second is rebased on the first". At their present heads #6759 (README) and #7707 (README and `Suggested.lean`) conflict with this change as well. Extend the sentence to name them, for example "… with #6418, #6759, #6762 and #7707 in that folder; whichever merges later is rebased on what merged before, and Layer 5 keeps its number".

## N01 — The Lean pointer of 5.5 has no blank line before the `Source:` line

Lines 294–295 render as one paragraph ("… `Layer5.IsTensorFull`. Source: S Theorem 4.9 …"); a blank line, or moving the pointer after the `*Needs:*` line, would keep the source line readable.

## Previous findings

- R01 — repaired: "This layer works over an algebraically closed field of arbitrary characteristic with finite braided tensor categories" (line 265); no other sentence restricts Layer 5.
- R02 — repaired: the `*Needs:*` of 5.6 reads "Tau Ceti `TauCeti.BalancedCategory` and `TauCeti.RibbonCategory`"; both classes exist at the pin; PivotalSpherical §10.1 is gone from it.
- R03 — repaired: `Layer5.centralizer_centralizer` with `centralizer`, `IsTensorFull`, `IsFiniteLinear`; the module docstring names §§5.2–5.7 targets not statable and their missing carriers. The pointer sentence it added mislabels the statement (C01).
- C01 — repaired: all seven `Source:` lines and both reference entries cite printed numbers; each was found at its number in arXiv v2 of [S] and [LW].
- C02 — repaired: "TensorMoritaAndCentres §§1.1–1.2, 2.2, 3.1–3.2" (line 357).
- C03 — partly repaired: the description states the order against #6418 and #6762; #6759 and #7707 now conflict too (C02 above).
- N01 — repaired: [EGNO] Theorem 7.17.4, Proposition 6.3.4 and Proposition 8.6.3 are cited in 5.2, 5.4, 5.5 and 5.6.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| `Layer5.centralizer_centralizer` (5.5, nondegenerate case, S (4.8)) | `Vec`; semion, `E = Vec`; toric code, `E = ⟨e⟩`; `Rep(C₂)` symmetric, `E = Vec` | `E=⊤`: `E′=⊤`, `E″=⊤`. `E′ = C`, `E″ = C′ = Vec`. `E′ = ⟨e⟩ = E`, `E″ = E`. `C′ = C` has the sign object: `hnd` fails, and `E″ = C ≠ E` | true where hypotheses hold; `hnd` excludes the failing case | none |
| `Layer5.centralizer` | `X = 𝟙`; `X = 0`; `Y` outside `E` | `β_(𝟙,Y) ≫ β_(Y,𝟙) = 𝟙`: unit in every centralizer; zero object in every centralizer; no condition | matches LW (4.1) and the README convention `β_(X,Y).hom ≫ β_(Y,X).hom = 𝟙` | none |
| `Layer5.IsTensorFull` | `E = {sums of 𝟙}` in `Rep(ℤ/p)`, char `p`; `E = {𝟙}` alone | closed under subquotients, sums, tensor, duals: tensor full; regular rep (extension of trivials) not in it. `{𝟙}` fails `biprod_mem` | matches S Definition 4.3 (topologizing, not extension-closed) | none |
| `Layer5.IsFiniteLinear` | compared field by field with FiniteTensorAndExactModuleCategories' structure of the same name | five fields identical (finite Homs, Artinian, Noetherian, enough projectives, finite simple family in `Type u`) | same notion; different namespace, no shared fully qualified name | none |
| `hnd` with `n = 0` | `X = 0` | `∐` over `Fin 0` is the zero object, which centralizes everything | consistent | none |
| Layer 5 opening, arbitrary characteristic | `Rep(ℤ/p)`, char `p`, `E = D` | `FPdim(E)FPdim(E′) = p·p`, `FPdim(D)FPdim(E∩D′) = p·p` | 5.5 formula holds; 5.7's one-simple case now has an instance | none |

The rows for the statements of 5.1–5.4, 5.6 and 5.7 stand as in the previous review, of `6603bb8`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 5.6 | Tau Ceti `TauCeti.BalancedCategory`, `TauCeti.RibbonCategory` (pinned library, replacing PivotalSpherical §10.1) | yes | yes | twist and ribbon axiom on a braided (rigid) category, no semisimplicity |
| 5.1 | FiniteTensorAndExactModuleCategories §§0.1, 0.2, 0.3 | yes | yes | finite algebra models and finite length (0.1), exact tensoring and duality (0.2), adjoints of exact functors between finite categories (0.3); hypotheses: finite linear abelian, rigid |
| 5.2 | FiniteTensorAndExactModuleCategories §§0.3, 0.4, 0.5, 2.1, 2.2 | yes | yes | finite Eilenberg–Watts and adjoints (0.3), Deligne product with projective covers `P_i ⊠ Q_j` (0.4), adjoint dimension formula for a surjective functor (0.5), exact module categories and module functors (2.1, 2.2) |
| 5.2 | TensorMoritaAndCentres §§1.1, 1.2, 2.2, 3.1 | yes | yes | dual tensor category of an exact module (1.1, 1.2), Morita witnesses (2.2), the centre as dual of the regular `C ⊠ C^rev` action with Morita-dual FP invariance (3.1); no semisimplicity assumed |
| 5.3 | FiniteTensorAndExactModuleCategories §§0.3, 0.4, 0.5 | yes | yes | right adjoints and Eilenberg–Watts (0.3), Deligne product (0.4), `FPdim(I(X)) = FPdim(C)/FPdim(D) · FPdim(X)` for surjective functors, with surjectivity as the subquotient condition (0.5) |
| 5.4 | FiniteTensorAndExactModuleCategories §§0.4, 0.5 | yes | yes | `C ⊠ C̄` as a finite tensor category (0.4); `FPdim(C ⊠ D) = FPdim(C)FPdim(D)` and a monomorphism of equal FP dimension is an isomorphism (0.5) |
| 5.4 | TensorMoritaAndCentres §3.1 | yes | yes | `FPdim Z(C) = FPdim(C)²` with `FPdim(C) = Σ FPdim(S_i)FPdim(P_i)`, nonsemisimple; comparison with the half-braiding centre |
| 5.5 | FiniteTensorAndExactModuleCategories §0.5 | yes | yes | FP dimension of finite tensor categories and its positivity; equal dimension plus inclusion is completed in 5.5 itself |
| 5.5 | TensorMoritaAndCentres §§1.1, 1.2, 3.1, 3.2 | yes | yes | dual categories and the double-dual comparison (1.1, 1.2), the centre through the regular bimodule (3.1), braided centre transport (3.2) |
| 5.6 | FiniteTensorAndExactModuleCategories §§0.4, 0.5 | yes | yes | Deligne product `E ⊠ E′` with componentwise tensor structure (0.4); product formula and dominance in the subquotient sense (0.5) |
| 5.7 | FiniteTensorAndExactModuleCategories §0.5 | yes | yes | `FPdim(C) = Σ FPdim(S_i)FPdim(P_i)`, from which the bound `FPdim ≥ 2` for a nontrivial category is derived in 5.7; product formula |
| supplier contracts | TensorMoritaAndCentres §§1.1–1.2, 2.2, 3.1–3.2 | yes | yes | agrees with the `*Needs:*` lines of 5.2, 5.4, 5.5 |

No changed `*Needs:*` line adds a citation of another roadmap; the rows for 5.1–5.7 were resolved against both supplier READMEs on main, where every cited section exists under its id.

- Source locators checked against the text: [S] Lemmas 2.2, 2.3, 4.4–4.8, Definition 4.3, Theorems 4.2, 4.9, (3.10), (3.11), (4.2)–(4.6), (4.8) (S lines 229–744); [LW] Lemma 2.9, (4.1), Lemma 4.2, Theorems 4.3, 4.17, Definition 4.19, Corollary 4.20 (LW lines 345–751); [EGNO] Theorem 7.17.4, Propositions 6.3.4, 8.6.3 (EGNO lines 8549, 6370, 10346). 27 locators, all at their numbers.
- Library declarations opened at the pin: Mathlib `ObjectProperty.IsClosedUnderSubobjects`, `IsClosedUnderQuotients` (`Mathlib/CategoryTheory/ObjectProperty/EpiMono.lean`); Tau Ceti `BalancedCategory` (`TauCeti/CategoryTheory/Monoidal/Braided/Balanced/Basic.lean`), `RibbonCategory` (`TauCeti/CategoryTheory/Monoidal/Braided/Ribbon.lean`).
- Elaboration: `Suggested.lean` elaborates with `sorry` as its only warning (16). `#check @name` for the four new declarations: `centralizer_centralizer` keeps every binder (`Field k`, `Abelian`, `Linear`, `MonoidalPreadditive`, `MonoidalLinear`, `RigidCategory`, `BraidedCategory`, `IsAlgClosed`, `Simple (𝟙_ C)`); the definitions keep exactly those their types mention. One-tactic probe (`rfl`, `simp [centralizer]`, `aesop`, `exact?`): not closed except by the theorem itself; not padding.
- Automatic checks: all passed at this head. `depcheck: 138 roadmaps, 679 edges, 0 problem(s)`; `sections: 0 finding(s) against bca30b5814e4 (CYCLE, UNRESOLVED and HELD block)`. No change outside the pull request's two roadmap folders and its fingerprint record.
- Record and fingerprints: Layers 0–3 and their ten sections are unchanged from the merge base (the hunks of the change lie in the Summary, after §3.3, and in scope, supplier contracts and references); the 14 units recorded `editorial` are editorial.
- Pull request text: the pins named (Lean 4.37.0-rc1, Mathlib 9a422c5, Tau Ceti f98bd9c) are those of the manifest; "arbitrary characteristic", seven Layer 5 targets and the §5.5 Lean statement agree with the head; see C02.
- Overlap check: read PivotalSpherical, ConcreteFusionCategories, TensorMoritaAndCentres; nothing shared (as in the previous review; the change adds no object).
- Filed text: none found.

Source independence: 9 passages compared with 3 sources (changed passages only: the seven `Source:` lines, the Lean docstrings of `centralizer`, `IsTensorFull` and `centralizer_centralizer`), none shared beyond formulas and standard names; largest share S, 17 of 27 Layer 5 locators; arrangement not compared again (no layer added, removed or reordered).

Research link: Layer 5 states the nonsemisimple factorizability and double-centralizer theorems of Shimizu (2019) and the modular decomposition theorems of Laugwitz–Walton (2022), which the latter use to build non-semisimple modular categories from relative centres; rests on the README's sources, both read.

Scope: mainstream mathematics — the added targets are stated in K. Shimizu, Adv. Math. 355 (2019) 106778, and R. Laugwitz, C. Walton, Int. Math. Res. Not. 2022 (20), 15826–15868 (both venues verified in Crossref metadata), with EGNO, AMS Math. Surveys Monogr. 205 (2015), for the fusion case.

## Filed text

Filed text: none found.

## Not verifiable

- none

## Source issues

- **Gap** in LW at Theorem 4.17, proof, printed p. 18: the source says the tensor functor from the Deligne product onto the join of the two subcategories is essentially surjective by construction; it should be that it is surjective in the subquotient sense, which is what the cited equal-dimension criterion needs; affects nothing.

## For the human reviewers

- none
