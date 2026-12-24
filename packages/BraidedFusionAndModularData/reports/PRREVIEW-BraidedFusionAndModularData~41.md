# Review of BraidedFusionAndModularData (pull request #6762 at 50c7507)

**Verdict:** accepted

**Summary.** An incremental re-review of the 82 lines changed since `17247a9`. Both findings of the previous review are repaired: §3.4 now lists §2.3 and gives the route to the Frobenius–Perron identity in two steps (nondegenerate `C`, then arbitrary `C` inside `Z(C)`), and the sentence on [DGNO] Theorem 3.10 no longer attributes a pivotal hypothesis to it. No finding remains; one small correction (the description does not name a fourth open pull request whose head conflicts in this README) and one format note, neither blocking. Nothing is left for a human to decide.

## C01 — The description names two of the open pull requests that conflict in this README, and a third, unnamed one conflicts too

The paragraph "Overlap and textual conflict with the other open revisions of BraidedFusionAndModularData" names #6418 and #6845. A trial merge of this head with the head of #7707 ("relate invertible objects to pivotal structures without positivity", which adds a §1.3 to this roadmap and extends its PivotalSpherical supplier paragraph and its [EGNO] reference entry) also conflicts in `TauCetiRoadmap/BraidedFusionAndModularData/README.md`: both pull requests edit the paragraph ending "11.4's squared-norm/categorical formula is different" and the [EGNO] entry of the References. The two change different targets (a new §1.3 there, §3.4 here), so only the order is missing. Add a sentence such as "#7707 also edits the PivotalSpherical supplier paragraph and the [EGNO] reference entry of that README; whichever merges later rebases and keeps both additions." (#6759 conflicts in the same file as well; it is listed under "Depends on" as merging first, so its order is stated.)

## N01 — The simple-unit step of the fusion property of `Z_D(C)` can cite the supplier already on the `*Needs:*` line

§3.4 cites [EGNO] Definition 7.12.2 for "the unit is simple"; TensorMoritaAndCentres §1.1 states that the unit of the dual category is simple exactly when the module category is indecomposable, so "gives only a finite multitensor category" undersells it. Only semisimplicity ([EGNO] Corollary 9.3.3) is the new target.

## Previous findings

- R01 — repaired: "*Needs:* §§0.1, 0.2, 1.2, 2.3; …" and "For arbitrary C, embed C in Z(C), which is nondegenerate by §2.3 … Compute FPdim(D ∨ C≀) twice … ([DGNO] (58), (59))."
- R02 — repaired: "the argument of [DGNO] Theorem 3.10 and Corollary 3.11, which uses categorical dimensions, the sums of squared norms of [DGNO] §2.4.2, where this section uses FP dimensions."
- C01 — repaired: "for fusion subcategories A, B of a fusion category E, not assumed braided, whose simple objects commute up to isomorphism".
- C02 — repaired: "In the same `C = Rep(C₂)` take `D = Vec_k`: `D′ = C` and `D″ = C′ = C = D ∨ C′`, of FP dimension 2, while `D` has FP dimension 1."
- C03 — repaired: the [DGNO] entry now ends "For 3.4, arXiv:0906.0620v3 §3.2 (Theorems 3.4, 3.10, 3.13 and 3.14, Corollaries 3.5, 3.9 and 3.11) and §3.6 (Lemma 3.38 and the proof of Theorem 3.14)."
- C04 — repaired: the description says "§3.4 consumes OcneanuRigidity §1.1 for the relative centre, a new supplier of that roadmap, together with TensorMoritaAndCentres §§1.1, 3.1, … and its own §2.3."
- N01 — repaired: "Prove FPdim Z_D(C) = FPdim(D ⊠ C^op) = FPdim(D) FPdim(C) from Morita-dual FP invariance, TensorMoritaAndCentres §3.1, and the product formula of FiniteTensorAndExactModuleCategories §0.5."
- N02 — not taken up (it was an offer): §3.4 still closes Layer 3. Not raised again.
- Question (semisimplicity of `Z_D(C)`) — answered: "Prove that Z_D(C) is a fusion category: … multifusion in characteristic zero ([EGNO] Corollary 9.3.3), and C is already indecomposable over C^op, so the unit is simple ([EGNO] Definition 7.12.2 and the sentence after it)."

## Verified sound

| statement | instances tried | values on each side | result | change |
|---|---|---|---|---|
| §3.4 FP identity, nondegenerate `C` (route via `C₊`, `C₋` in `Z_D(C)`) | toric code, `D = ⟨e⟩`; `Fib ⊠ Fib`, `D = Fib ⊠ 1` | `FPdim Z_D(C)·FPdim D′ = 8·2 = 16 = 4²`; `(3.618·13.09)·3.618 = 13.09²` | true; DGNO lines 1509–1517 | none |
| §3.4 FP identity, arbitrary `C` (route via `Z(C)`) | `C = D = Rep(C₂)`; `C = Rep(C₂)`, `D = Vec` | (58): 2·2/2 = 2, (59): 4/2 = 2; (58): 1·2/1 = 2, (59): 4/2 = 2, identity 1·2 = 2·1 | true; DGNO lines 1520–1528 | none |
| `C≀≀ = C`, `(D ∨ C≀)≀ = D′` | `C = Rep(C₂)` in toric code | `FPdim C≀ = 4/2 = 2`, `FPdim C≀≀ = 4/2 = 2 = FPdim C`, `C ⊆ C≀≀`; `D≀ ∩ C≀≀ = D≀ ∩ C` | true | none |
| `Z_D(C)` is fusion | `D = Vec`: `Z_D(C) = C`; `D = C`: `Z(C)` | `C` regular over `C^op` is indecomposable, so unit simple; EGNO Cor 9.3.3 needs `D ⊠ C^op` fusion (PivotalSpherical §6.4) and `C` semisimple | true; EGNO lines 7778–7781, 14093–14094 | none |
| `FPdim Z_D(C) = FPdim(D) FPdim(C)` | `D = Vec`; `D = C = Rep(C₂)` | `FPdim C = 1·FPdim C`; 4 = 2·2 | true; DGNO (56) | none |
| Join formula in a fusion category `E` | toric code `A = ⟨e⟩`, `B = ⟨m⟩`; `A = B` | 2·2 = 4·1; 2·2 = 2·2 | true; DGNO Lemma 3.38 is for any fusion category | none |
| Sentence on Theorem 3.10 and Corollary 3.11 | DGNO lines 366, 1059–1073, 1449–1476 | dimension there is the sum of squared norms; Cor 3.11 rests on 3.10(ii) | true | none |
| Check 3 of §3.4 | `C = Rep(C₂)`, `D = Vec` | `D′ = C`, `D″ = C′ = C`, `D ∨ C′ = C`: 2 = 2; wrong claim `D″ = D`: 2 ≠ 1 | true, discriminating | none |
| Supplier paragraphs (PivotalSpherical §11.6; FTEMC §0.5; TMC §§1.1, 3.1) | against the route | §11.6 used in §1.2 and in the `Z(C)` step; §0.5 for `FPdim(D ⊠ C^op)` | agree with §3.4 | none |

The rows for the untouched statements stand as in the previous review, of `17247a9`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §3.4 | FiniteTensorAndExactModuleCategories §0.5 | yes, on main | yes: product formula for FP dimension | unchanged citation, now named in the route |
| §3.4 | PivotalSpherical §6.4 | yes, on main | yes: Deligne product of fusion categories is fusion | unchanged |
| §3.4 | PivotalSpherical §11.6 | yes, on main | yes: `FPdim Z(C) = FPdim(C)²`, characteristic zero, no pivot | unchanged |
| §3.4 | TensorMoritaAndCentres §1.1 | yes, on main | yes: `Fun_C(M,M)` as finite multitensor category; the fusion property is a target of §3.4 | unchanged |
| §3.4 | TensorMoritaAndCentres §3.1 | yes, on main | yes: Morita-dual FP invariance; dominance for `Z(C) → C` only, as the README says | unchanged |
| §3.4 | OcneanuRigidity §1.1 | yes, on main | yes: relative centre of a monoidal functor from a fusion category | unchanged |

- Source locators checked this round: 11 (DGNO §2.4.2, Corollary 3.9, Theorem 3.10, Corollary 3.11, Lemma 3.38, (56)–(59), §3.2 as the home of Theorems 3.4–3.14, the version line `arXiv:0906.0620v3`; EGNO Definition 7.12.2 with the sentence after it, printed p. 155; Corollary 9.3.3, printed p. 279).
- Own sections opened: §§1.2 (equal-FP criterion, [DGNO] Proposition 3.7) and 2.3 (centre of a fusion category is factorizable, transparent centre trivial, no pivot; needs 1.2 and suppliers only, so no cycle with 3.4).
- Dependency check: `depcheck: 104 roadmaps, 464 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Section check: `sections: 0 finding(s) against 8cfa2e6e30aa (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration of `Suggested.lean` (unchanged by the pull request): exit 0, 15 `sorry` warnings and nothing else. Automatic checks: all passed.
- Changes outside the folder: only `TauCetiRoadmap/G2TensorCategoryReconstruction/`, the pull request's own folder; its §4.2 cites §§0.1, 0.2, 3.4 here, all present.
- Overlap check: read PivotalSpherical, TensorMoritaAndCentres, ConcreteFusionCategories, OcneanuRigidity; the relative centre is owned by OcneanuRigidity §1.1 and the dual category by TensorMoritaAndCentres §1.1, both cited; nothing else shared.
- Pull request text: trial merge with main clean, as the description says; trial merges with the heads of #6418, #6845, #6759 and #7707 each conflict in this README; the last is C01.
- Filed text: none found.

Source independence: changed passages only; 6 passages (the fusion property of `Z_D(C)`, the two-step route, the join formula, the sentence on Theorem 3.10, Check 3, the reference lines) compared with 2 sources, DGNO and EGNO, none shared beyond formulas and standard names; largest share EGNO; contents not compared (no layer added, removed or reordered).

Research link: §3.4 is Müger's decomposition of a braided fusion category along a nondegenerate subcategory in the pivot-free form of Drinfeld–Gelaki–Nikshych–Ostrik (2010), used in the classification of braided fusion categories and here by the G₂ small-level reconstruction; rests on the README's sources and DGNO §3.

Scope: mainstream mathematics — the added §3.4 is Theorems 3.13 and 3.14 and Corollary 3.11 of Drinfeld–Gelaki–Nikshych–Ostrik, Selecta Math. (N.S.) 16 (2010), 1–119 (venue verified from the DOI registry record; text read in the arXiv version); the roadmap's other targets rest on Etingof–Gelaki–Nikshych–Ostrik, AMS Surveys 205 (2015). No cited author matches the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- The section numbers the description gives for #6418 (a §4.2) and #6845 (§§5.1–5.7): their READMEs were not read this round; only the trial merges were made, against the locally held heads.

## Source issues

- none

## For the human reviewers

- none
