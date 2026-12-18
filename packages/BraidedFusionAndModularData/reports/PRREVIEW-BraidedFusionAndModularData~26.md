# Review of BraidedFusionAndModularData (pull request #6845 at 6603bb8)
**Verdict:** needs changes

**Summary.** A review of the change against `main`: 64 changed lines since `bca30b5`. The new Layer 5 (5.1–5.7) was read against Shimizu and Laugwitz–Walton at their theorem numbers, its seven `*Needs:*` lines against the suppliers on main, and the Lean file was elaborated. The mathematics of 5.1–5.7 agrees with the sources, but three findings need changes: the layer is restricted to characteristic zero although its sources and suppliers work in every characteristic; 5.6 lists a semisimple spherical section as a supplier of a nonsemisimple ribbon statement; and `Suggested.lean` neither states nor names any Layer 5 theorem although the double-centralizer theorem is statable at the pins. There are three small corrections and one format note, none blocking; nothing is left for a human to decide beyond the routine scope confirmation.

## R01 (P2) — Layer 5 is restricted to characteristic zero, but every statement in it holds, and is proved in its sources and suppliers, over any algebraically closed field

The layer opens "This layer works over an algebraically closed field of characteristic zero with finite braided tensor categories" (line 265). A reader building modular-characteristic examples (restricted enveloping algebras, `Rep(G)` in characteristic dividing `|G|`), which are the basic nonsemisimple finite tensor categories, cannot use 5.1–5.7 as stated, and nothing in the layer's routes uses the characteristic.

How I know. Shimizu fixes only "an algebraically closed field `k`" (§2.2) for Lemmas 4.4–4.8 and Theorems 4.2 and 4.9; Laugwitz–Walton likewise (§2.3) for Theorems 4.3, 4.17 and Corollary 4.20, adding characteristic zero only for their Nichols-algebra examples in §5. Both suppliers on main state their conventions "with arbitrary characteristic" (FiniteTensorAndExactModuleCategories, Conventions; TensorMoritaAndCentres, Conventions). The layer itself budgets for a case that does not exist in characteristic zero: 5.7 proves `FPdim ≥ 2` "including the one-simple nonsemisimple case", but by [EGNO] Corollary 4.4.2 a finite tensor category over a field of characteristic zero with unique simple object `𝟙` is `Vec`; Remark 4.4.3 gives `Rep(ℤ/p)` in characteristic `p` as the example that the clause is for (there `FPdim = 1·p`, and the formula of 5.5 with `E = D` reads `p·p = p·p`).

Smallest change: in the layer's opening sentence replace "of characteristic zero" by "of arbitrary characteristic" (the Summary's first paragraphs already scope characteristic zero to Layers 0–3). If a later consumer needs characteristic zero it says so in its own statement.

## R02 (P2) — 5.6 lists PivotalSpherical §10.1 in its `*Needs:*`, a theorem about finite semisimple spherical categories that cannot supply anything to a nonsemisimple ribbon statement

An implementer of 5.6 is sent to a section whose hypotheses (pivotal, spherical, finite semisimple, scalar endomorphisms of simples) the categories of Layer 5 do not satisfy, and is told by implication that the ribbon structure of `D` comes from a spherical one. PivotalSpherical §10.1 on main states: for a braided spherical finite semisimple category the twist of `TauCeti.balancedOfBraidedPivotal` is ribbon. 5.6 instead takes "a chosen ribbon `D`", restricts its twist to `E` and `E′` (Laugwitz–Walton Lemma 2.9) and compares twists under `E ⊠ E′ → D`; no step turns a spherical structure into a ribbon one.

What 5.6 uses is the notion of a ribbon structure on a braided rigid category, which the pinned Tau Ceti has without semisimplicity: `TauCeti.BalancedCategory` and `TauCeti.RibbonCategory` (`TauCeti/CategoryTheory/Monoidal/Braided/Balanced/Basic.lean`, `TauCeti/CategoryTheory/Monoidal/Braided/Ribbon.lean`). Smallest change: in the `*Needs:*` of 5.6 replace "PivotalSpherical §10.1" by those two declarations (and, if wanted, add the same clause to the supplier contracts under "From Mathlib and Tau Ceti").

## R03 (P2) — `Suggested.lean` has no acceptance test for Layer 5 and its docstring does not mention the layer, although the double-centralizer theorem of 5.5 is statable at the pins

The change adds seven targets and no Lean line; the module docstring still describes "README §§1–3" only. So the finished layer is tested against nothing, and a reader cannot tell which Layer 5 theorems are missing because a carrier is missing.

Statable: 5.5's "nondegenerate `D` gives `E″ = E`" (Shimizu (4.8)). With two small definitions on native carriers, the Müger centralizer of an `ObjectProperty C` and the predicate "closed under isomorphisms, subobjects, quotients, biproducts, tensor and both duals, containing the unit" (Mathlib's `ObjectProperty.IsClosedUnderSubobjects`, `IsClosedUnderQuotients`), and the finiteness hypotheses spelled as FiniteTensorAndExactModuleCategories does (`FiniteDimensional` Homs, `IsArtinianObject`, `IsNoetherianObject`, `EnoughProjectives`, finitely many simples), the statement

    theorem double_centralizer (… finiteness …)
        (hnd : ∀ X, centralizer C (fun _ => True) X → ∃ n, Nonempty (X ≅ ∐ fun _ : Fin n => 𝟙_ C))
        (E : ObjectProperty C) (hE : IsTensorFull C E) :
        centralizer C (centralizer C E) = E

elaborates against the pinned Mathlib with `sorry` as its only warning (I ran it; it needed `[IsAlgClosed k]`, `[MonoidalLinear k C]`, `[Simple (𝟙_ C)]` and no hypothesis the README lacks). Not statable, as far as I can see: the FP-dimension formulas of 5.2, 5.3 and 5.5 (no nonsemisimple `FPdim` at the pins; the pinned `TauCeti.frobeniusPerronDim` is the split fusion one) and the factorizations of 5.4, 5.6 and 5.7 (the pinned `TauCeti.DeligneProduct` is the additive envelope of the linear tensor product, which is the Deligne product only for finite semisimple categories, and carries no braiding).

Smallest change: add the double-centralizer statement under a `/-! ## Layer 5 -/` comment, and add two sentences to the docstring naming the theorems of 5.4, 5.6 and 5.7 and the FP-dimension formulas as not statable, with the missing carriers.

## C01 — The Layer 5 source lines cite TeX labels, which a reader of the arXiv PDF or the published papers cannot look up

Lines 270–306 cite, for example, "S `lem:FPdim-cap`" and "LW `thm:decomp`". The labels exist only in the TeX sources. I checked each against the source; the numbers (arXiv v2 of both) are:

- [S]: `lem:coend-adj` = Lemma 2.2; `lem:coend-exist` = Lemma 2.3; `eq:factor-functor`, `eq:factor-functor-def-c` = (3.10), (3.11); `thm:factor-tricen` = Theorem 4.2; `def:ten-ful-subcat` = Definition 4.3; `lem:topologizing` = Lemma 4.4; `lem:Hopf-monad-ZS` = Lemma 4.5; `lem:FPdim-center-wrt-S` = Lemma 4.6; `lem:FPdim-coend` = Lemma 4.7; `lem:FPdim-cap` = Lemma 4.8 and `eq:FPdim-cap-pf-1` = (4.2); `eq:C-embeds-ZC` = (4.3); `eq:FPdim-Im-G` = (4.4); `thm:dim-muger-cent` = Theorem 4.9 with `eq:FPdim-centralizer-1`, `-2` = (4.5), (4.6).
- [LW]: `lem:ribbon-subcat` = Lemma 2.9; `eq:centralizer` = (4.1); `lem:cent-finite` = Lemma 4.2; `thm:centmodular` = Theorem 4.3; `thm:decomp` = Theorem 4.17; `def:prime` = Definition 4.19; `cor:primedecomp` = Corollary 4.20.

Replace the labels by these numbers in the seven `Source:` lines and in the [LW] reference entry, and drop "Original TeX labels in Layer 5 identify the statements and proofs" from the [S] entry. The reference entries could also give the published versions: Adv. Math. 355 (2019) 106778 and Int. Math. Res. Not. 2022, no. 20, 15826–15868.

## C02 — The supplier-contract sentence for Layer 5 cites TensorMoritaAndCentres §1.3, which does not exist, and §2.1, which no Layer 5 section uses

Lines 353–357 say Layer 5 uses "TensorMoritaAndCentres §§1.1–1.3, 2.1–2.2, 3.1–3.2". TensorMoritaAndCentres on main has Layer 1 sections 1.1 and 1.2 only, and the `*Needs:*` lines of 5.2, 5.4 and 5.5 cite §§1.1–1.2, 2.2, 3.1–3.2. Write "§§1.1–1.2, 2.2, 3.1–3.2" so the contract agrees with the sections.

## C03 — The description does not say how this change is ordered against the two other open pull requests that edit the same places of this README

Pull requests #6418 and #6762 (same author) each insert text directly before `## Checks` and edit the scope and supplier-contract paragraphs that this change edits; #6418's head still has the sentence "… Witt-group classification, nonsemisimple factorizability or congruence results" that this change rewrites, and it adds the Layer 4 (§§4.1–4.7) that explains why this README goes from Layer 3 to Layer 5. Add one sentence to the description, for example: "This change conflicts textually with #6418 (which adds Layer 4) and #6762 in this README; whichever merges second is rebased on the first, and Layer 5 keeps its number." Once both are in, the fusion formulas of #6418's §4.2 are the semisimple case of 5.5 and could say so.

## N01 — Three inputs that Layer 5 says it proves have EGNO locators that could be cited

5.2's "dominance of restriction by the fully faithful inclusion and its dual" is [EGNO] Theorem 7.17.4; the "finite dominant-equal-FPdim equivalence argument" of 5.4 and 5.6 is [EGNO] Proposition 6.3.4; the factorizability of the centre of a finite tensor category used in the general case of 5.5 is [EGNO] Proposition 8.6.3. I read all three at these numbers.

## Verified sound

Scope (step 0): the change adds one layer whose statements are Shimizu's Lemmas 4.4–4.8, Theorems 4.2, 4.9 and Laugwitz–Walton's Theorems 4.3, 4.17, Corollary 4.20, which the roadmap's subject (centralizers and factorizability) needs; no statement is the contributor's own (the termination count of 5.7 is a proof step of Corollary 4.20). Passes.

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 5.1 centralizer closed under subquotients, tensor, duals; topologizing ≠ extension-closed | `Vec ⊂ Rep(ℤ/p)`, char `p` | sums of `𝟙` closed under subquotients; regular rep is an extension of trivials, not in it | agrees with S Def 4.3, Lemma 4.4; LW (4.1), Lemma 4.2 | none |
| 5.2 `FPdim Z(S;C) = FPdim(S)FPdim(C)`, `FPdim Z_S(𝟙) = FPdim(S)` | `S = Vec`; `S = C = Vec(C₂)` | `Z(Vec;C) = C`: `1·FPdim C`; `Z_S(𝟙)=𝟙`: 1. `Z(C)`: `2·2 = 4`; `Z_C(𝟙) = ⊕ X*⊗X`: 2 | agrees with S Lemmas 4.6, 4.7 | none |
| 5.3 `FPdim(A∨B)FPdim(A∩B) = FPdim(A)FPdim(B)` | `A=B=C`; `A=Vec`; toric code `A=⟨e⟩`, `B=⟨m⟩` | `d·d = d·d`; `FPdim B·1 = 1·FPdim B`; `4·1 = 2·2` | agrees with S Lemma 4.8 | none |
| 5.4 `C⊠C̄ → Z(C)` equivalence iff `C′ ≃ Vec`; half-braiding formula | symmetric `Rep(C₂)`; semion; composite typed | `C₊∩C₋ = C`, image has FPdim `4/2 = 2 ≠ 4`; semion: `4/1 = 4`; `V⊗W⊗X → V⊗X⊗W → X⊗V⊗W` | agrees with S (3.10), (3.11), (4.3), (4.4), Theorem 4.2 | none |
| 5.5 `FPdim(E)FPdim(E′) = FPdim(D)FPdim(E∩D′)`, `E″ = E∨D′` | `Rep(C₂)`, `E=D` and `E=Vec`; toric code `E=⟨e⟩`; `Rep(ℤ/p)` char `p` | `2·2=2·2`; `1·2=2·1`, `E″ = D = Vec∨D′`; `E′=E`: `2·2=4·1`, `E″=E`; `p·p=p·p` | agrees with S Theorem 4.9, (4.5)–(4.8) | R01 (field), R03 (Lean) |
| 5.6 centre of `E′` ≃ centre of `E`; `E⊠E′ ≃ D` ribbon | toric code `E=⟨e⟩`; double semion `E` = semion | `E∩E′ = E`, both degenerate; `E′` = conjugate semion, `2·2 = 4`, both nondegenerate | agrees with LW Lemma 2.9, Theorems 4.3, 4.17 | R02 (`*Needs:*`) |
| 5.7 prime decomposition; `FPdim ≥ 2`; `2^r ≤ FPdim(D)` | `Vec`; double semion; toric code; one simple, char `p` | empty product; `r=2`, `2² ≤ 4`; toric code has only `⟨e⟩,⟨m⟩,⟨em⟩` proper, all degenerate, so prime, `2¹ ≤ 4`; `FPdim = p ≥ 2` | agrees with LW Def 4.19, Cor 4.20 | R01 (the one-simple case) |
| Layer 5 opening: nondegenerate = transparent centre is sums of `𝟙` | `Rep(C₂)`, semion | `C′ = C` not sums of `𝟙`; `C′ = Vec` | S Def 4.1, LW Def 2.10 | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 5.1 | FiniteTensorAndExactModuleCategories §§0.1–0.3 | yes | yes | finite models, exactness, adjoints of exact functors |
| 5.2 | FiniteTensorAndExactModuleCategories §§0.3–0.5, 2.1–2.2 | yes | yes | Eilenberg–Watts, Deligne product with covers `P⊠Q`, adjoint FP formula, exact modules |
| 5.2 | TensorMoritaAndCentres §§1.1–1.2, 2.2, 3.1 | yes | yes | dual category, centre as dual of `C⊠C^rev`, Morita-dual FP invariance |
| 5.3 | FiniteTensorAndExactModuleCategories §§0.3–0.5 | yes | yes | adjoint FP formula for surjective functors |
| 5.4 | FiniteTensorAndExactModuleCategories §§0.4–0.5 | yes | yes | |
| 5.4 | TensorMoritaAndCentres §3.1 | yes | yes | `FPdim Z(C) = FPdim(C)²` |
| 5.5 | TensorMoritaAndCentres §§1.1–1.2, 3.1–3.2 | yes | yes | centre factorizability itself is a target of 5.5 |
| 5.5 | FiniteTensorAndExactModuleCategories §0.5 | yes | yes | |
| 5.6 | FiniteTensorAndExactModuleCategories §§0.4–0.5 | yes | yes | |
| 5.6 | PivotalSpherical §10.1 | yes | no | semisimple spherical-to-ribbon converse: R02 |
| 5.7 | FiniteTensorAndExactModuleCategories §0.5 | yes | yes | `FPdim(C) = Σ FPdim(S_i)FPdim(P_i)` |
| supplier contracts | TensorMoritaAndCentres §§1.1–1.3, 2.1–2.2, 3.1–3.2 | §1.3 no | n/a | C02 |

- Source locators checked against the text: 17 in [S] (S lines 229–791), 7 in [LW] (LW lines 345–751), 6 in [EGNO] (Cor 4.4.2, Prop 6.3.4, Thm 7.17.4, Prop 8.6.3, Prop 3.3.4, Thm 4.4.1); all 24 TeX labels resolved against the arXiv sources.
- Library declarations opened at the pin: `TauCeti.RibbonCategory` (`TauCeti/CategoryTheory/Monoidal/Braided/Ribbon.lean`), `TauCeti.BalancedCategory`, `TauCeti.DeligneProduct` (`TauCeti/CategoryTheory/Linear/DeligneProduct/Basic.lean`, `Semisimple.lean`), Mathlib `ObjectProperty.IsClosedUnderSubobjects`, `IsClosedUnderQuotients`, `IsArtinianObject`.
- Cross-roadmap citations resolved: 12 (table above), against the suppliers on main, which equal the branch's copies.
- Record: the merge-base README has Layers 0–3 with 10 sections; the head keeps all of them unchanged and adds Layer 5; no id removed or renamed.
- Automatic checks: all passed at this head; dependency check `depcheck: 42 roadmaps, 137 edges, 0 problem(s)`; `Suggested.lean` elaborates with `sorry` warnings only (15); no file outside the two roadmap folders of the pull request changes.
- Padding probe and `#check` comparison: not repeated, the change adds and alters no Lean declaration.
- Ownership: no roadmap on main or open pull request other than this one states Shimizu's or Laugwitz–Walton's theorems; #6852 and #6860 cite §§5.1, 5.4–5.7 as consumers; #6418's §4.2 is the fusion case (C03).
- Overlap check: read PivotalSpherical, ConcreteFusionCategories, TensorMoritaAndCentres; nothing shared (ribbon structures are PivotalSpherical's and Tau Ceti's and are consumed; pointed Müger centres are ConcreteFusionCategories' examples; finite centres and Morita invariance are TensorMoritaAndCentres' and are consumed).

Downstream use: nondegenerate ribbon factorization `E ⊠ E′ ≃ D` (HopfCentralQuotients and the README summary), 6 clauses: finite braided tensor category → FiniteTensorAndExactModuleCategories Conventions, §0.2; topologizing tensor full `E` → 5.1; centralizer `E′` → 5.1; nondegenerate → Layer 5 opening; Deligne product with braiding → FiniteTensorAndExactModuleCategories §0.4 and this roadmap 0.2; ribbon structure and ribbon equivalence → pinned `TauCeti.RibbonCategory` (not PivotalSpherical §10.1: R02).

Source independence: 12 passages compared with 2 sources (changed passages only), none shared beyond formulas and standard names; largest share S, 17 of 24 Layer 5 locators; contents compared with S §4: independent (5.1 merges S §4.1 with part of §4.2, 5.2–5.3 split §4.2, 5.6–5.7 come from LW; the order 5.1→5.5 is forced by the `*Needs:*` lines).

Research link: Layer 5 states the nonsemisimple factorizability and double-centralizer theorems of Shimizu (2019) and the modular decomposition theorems of Laugwitz–Walton (2022), which the latter use to build non-semisimple modular categories from relative centres; rests on the README's sources, both read.

Scope: mainstream mathematics — the added targets are stated in K. Shimizu, Adv. Math. 355 (2019) 106778, and R. Laugwitz, C. Walton, Int. Math. Res. Not. 2022 (20), 15826–15868 (both venues verified in Crossref metadata), with EGNO, AMS Math. Surveys Monogr. 205 (2015), for the fusion case.

## Not verifiable

- none

## Source issues

- **Gap** in LW at Theorem 4.17, proof, printed p. 18: the source says the tensor functor from the Deligne product onto the join of the two subcategories is essentially surjective by construction; it should be that it is surjective in the subquotient sense, which is what the cited equal-dimension criterion needs; affects nothing.

## For the human reviewers

- none
