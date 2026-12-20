# Review of BraidedFusionAndModularData (pull request #6762 at 17247a9)

**Verdict:** needs changes

**Summary.** An incremental re-review of the 68 lines changed since `b92a213`. The repair of §3.4 lists the inputs the previous review named, but two points still block: the route to the Frobenius–Perron identity for a degenerate ambient category passes through the nondegeneracy of `Z(C)`, which is §2.3 and is not on the `*Needs:*` line; and the new text says that [DGNO] Theorem 3.10 assumes a pivotal structure, which it does not. Four small corrections and two format notes do not block; one question is put to the author; nothing is left for a human to decide.

## R01 (P2) — The route of §3.4 to `FPdim(D) FPdim(D′) = FPdim(C) FPdim(D ∩ C′)` for degenerate `C` uses the nondegeneracy of `Z(C)`, which is §2.3 and is not on the `*Needs:*` line

An implementer who has what the line lists (line 263–265: "§§0.1, 0.2, 1.2; FiniteTensorAndExactModuleCategories §0.5; PivotalSpherical §§6.4, 11.6; TensorMoritaAndCentres §§1.1, 3.1; OcneanuRigidity §1.1") can prove the identity only when `C′ ≃ Vec_k`. The route's last sentence, "The FP-dimension identity then follows by combining these with the factorization equivalence of §1.2", is the nondegenerate case alone: there the equivalence `C ⊠ C^op ≃ Z(C)` gives the two copies `C₊`, `C₋` of `C` in `Z_D(C)` with `C₊ ∩ C₋ = D′` and `C₊ ∨ C₋ = Z_D(C)`, and the join formula gives `FPdim(D) FPdim(D′) = FPdim(C)` (DGNO lines 1509–1517, equation (57)). For arbitrary `C` the source embeds `C` in `Z(C)`, uses that `Z(C)` is nondegenerate, applies (57) there to `C` and to `D ∨ C≀` (centralizers taken in `Z(C)`), and compares two values of `FPdim(D ∨ C≀)` (DGNO lines 1520–1528, equations (58), (59)). The nondegeneracy of `Z(C)` for a fusion category without a pivot is this roadmap's §2.3 (first two sentences), which the line omits. The section's own second Check is such a case: for `C = D = Rep(C₂)`, `Z(C)` is the toric code, `C≀ = D≀ = C`, and both computations give `FPdim(D ∨ C≀) = 2·2/2 = 4/2 = 2`; with no step through `Z(C)` the factor `FPdim(D ∩ C′)` never appears.

The smallest change: add `2.3` to the `*Needs:*` line of §3.4 (§2.3 needs 1.2 and suppliers only, so no cycle arises), and replace the last sentence of the route by two: that the nondegenerate case follows from these with §1.2, and that the general case applies it inside `Z(C)`, nondegenerate by §2.3, with `D′ = D≀ ∩ C` and `D ∩ C≀ = D ∩ C′`, using the join formula for `D` and `C≀` and the centre square of PivotalSpherical §11.6.

## R02 (P2) — [DGNO] Theorem 3.10 does not assume a pivotal structure

The paragraph on `D″ = D ∨ C′` ends (lines 307–308): "the categorical-dimension argument of [DGNO] Theorem 3.10, which assumes a pivotal structure". The theorem is stated for every braided fusion category (DGNO line 1059). Its dimension is the sum of squared norms `|X|² = d₊(X) d₋(X)`, formed from an isomorphism `X ≅ X**` chosen for each simple object separately and independent of that choice (DGNO lines 982–993), and its proof (DGNO lines 1449–1476) uses only those and the matrix of Definition 2.28. The sentence also contradicts the reference line of the same section, which lists Theorem 3.10 and says "with no pivotal hypothesis". A reader would conclude that Corollary 3.11 as the source proves it is unavailable here, which is wrong.

The smallest change: replace "which assumes a pivotal structure" by "which uses categorical dimensions (sums of squared norms) where this section uses FP dimensions". The preference for the FP route may stay; its reason is then the suppliers at hand, not a hypothesis of the source.

## C01 — The join formula is stated for subcategories of the braided category `C`, where its hypothesis is empty and where it is not applied

Lines 296–299 ask for `FPdim(A) FPdim(B) = FPdim(A ∨ B) FPdim(A ∩ B)` "for fusion subcategories A, B of C whose simple objects commute up to isomorphism". In §3.4 `C` is braided, so every pair of objects commutes and the hypothesis says nothing. The route applies the formula in `Z_D(C)`, which is not braided, to `C₊` and `C₋`, and in `Z(C)`; [DGNO] Lemma 3.38 is stated for an arbitrary fusion category (DGNO lines 1477–1484). Write "of a fusion category `E`, not assumed braided".

## C02 — The third Check of §3.4 cannot detect the error it names

For `C = D = Rep(C₂)` one has `D″ = C = D`, so a proof that silently used `C′ ≃ Vec_k` and concluded `D″ = D` passes. Take `D = Vec_k` in the same `C` instead: `D′ = C`, `D″ = C′ = C = D ∨ C′`, of FP dimension 2, while `D` has FP dimension 1, so `D″ ≠ D`.

## C03 — The [DGNO] entry under References still names Proposition 3.7 only

The reference line of §3.4 now lists Theorems 3.4, 3.10, 3.13, 3.14, Corollaries 3.5, 3.11, Lemma 3.38 and §3.6; the entry of the bibliography says "Proposition 3.7 for the pivot-free general characteristic-zero criterion". A sentence at its end naming §§3.2 and 3.6 for §3.4 would let it cover what the README cites.

## C04 — The description does not say that §3.4 brings a new supplier to this roadmap

§3.4 now consumes OcneanuRigidity §1.1 (a roadmap this README did not cite before; the head adds `### From OcneanuRigidity`), and two further sections of roadmaps it already cited, TensorMoritaAndCentres §1.1 and PivotalSpherical §11.6 for §3.4. Add to the paragraph "Roadmaps this PR changes, and why" a clause such as "§3.4 consumes OcneanuRigidity §1.1 for the relative centre, a new supplier of that roadmap".

## N01 — The sentence on `FPdim Z_D(C)` names the centre square as an input where the product formula is meant

`FPdim Z_D(C) = FPdim(D ⊠ C^op) = FPdim(D) FPdim(C)` uses Morita-dual invariance and the product formula of FiniteTensorAndExactModuleCategories §0.5; `FPdim Z(C) = FPdim(C)²` enters only in the general case of R01.

## N02 — §3.4 still closes the layer on Gauss sums, though its subject is centralizer theory

Offered in the previous review and not taken up; it stays an offer.

## Questions for the author

- The join formula is applied to `C₊`, `C₋` inside `Z_D(C)` through regular elements of a fusion category. Which cited section gives that `Z_D(C)` is semisimple? TensorMoritaAndCentres §1.1 states that the dual category is finite multitensor; I found no section of the cited roadmaps stating that the dual of a fusion category by a semisimple module category is fusion in characteristic zero, and did not search every roadmap for it.

## Previous findings

- R01 — partly repaired: "*Needs:* §§0.1, 0.2, 1.2; FiniteTensorAndExactModuleCategories §0.5; PivotalSpherical §§6.4, 11.6; TensorMoritaAndCentres §§1.1, 3.1; OcneanuRigidity §1.1." The named inputs are listed and stated as targets; §2.3 is missing (R01).
- C01 — partly repaired: "References: [DGNO] Theorem 3.4 and Corollaries 3.5 and 3.11, Theorems 3.10, 3.13 and 3.14, Lemma 3.38 and §3.6"; the bibliography entry is unchanged (C03).
- C02 — repaired: the description now has "Merge order against the other two open revisions of BraidedFusionAndModularData", proposing that this one merges first.
- C03 — not taken up (it was offered): §3.4 still closes Layer 3. Carried as N02.
- N01 — repaired: the sentence is replaced by "**Checks for 3.4.**" with the values `≈ 13.09` and `2 · 2 = 2 · 2`; its third bullet is C02.
- N02 — repaired: "nondegenerate meaning D ∩ D′ ≃ Vec_k, the pivot-free reading of [DGNO] Theorem 3.4 and Corollary 3.5".

## Verified sound

| statement | instances tried | values on each side | result | change |
|---|---|---|---|---|
| §3.4 FP identity, general `C` (route) | `C = D = Rep(C₂)`, `Z(C)` toric code | (58): 2·2/2 = 2; (59): 4/2 = 2; needs `Z(C)′ = Vec` | true; route needs §2.3; DGNO lines 1520–1528 | R01 |
| §3.4 FP identity, nondegenerate `C` | `Fib ⊠ Fib`, `D = Fib ⊠ 1`; toric code, `D = ⟨e⟩` | 3.618·3.618 = 13.09 = 13.09·1; `FPdim Z_D(C)·FPdim D′ = 8·2 = 16 = 4²` | true; DGNO (57) | none |
| `D″ = D ∨ C′` by the README's FP argument | general; `Rep(C₂)`, `D = Vec` | `(D∨C′)′ = D′ = D‴`; both sides `FPdim(C)FPdim(C′)/FPdim(D′)`; 2·2/2 = 2 = FPdim `D″` | true; argument sound | none |
| "Theorem 3.10 … assumes a pivotal structure" | DGNO lines 982–993, 1059–1066, 1449–1476 | squared norms per simple, no pivot; any braided fusion category | false sentence | R02 |
| Join formula, Lemma 3.38 | toric code `A = ⟨e⟩, B = ⟨m⟩`; `A = B`; braided `C` | 2·2 = 4·1; 2·2 = 2·2; hypothesis (53) automatic when braided | true; stated on the wrong ambient category | C01 |
| `FPdim Z_D(C) = FPdim(D) FPdim(C)` | `D = Vec`; `D = C = Vec(C₂)` | `FPdim C = 1·FPdim C`; 4 = 2·2 | true; DGNO (56), line 1506 | N01 |
| Check 1 of §3.4 | `φ = (1+√5)/2` | `1+φ² = (5+√5)/2 = 3.618`; square 13.09 | true | none |
| Check 2 of §3.4 | `Rep(C₂)` | 2·2 = 2·2; without factor 4 ≠ 2; `D ∩ D′ = D ≠ Vec` | true, discriminating | none |
| Check 3 of §3.4 | `C = D = Rep(C₂)`; `D = Vec` | `D″ = C = D` (wrong claim `D″ = D` also holds); `D = Vec`: 2 ≠ 1 | true but tests nothing | C02 |
| "nondegenerate meaning `D ∩ D′ ≃ Vec_k`" | toric code `⟨e⟩`; `Fib ⊠ 1` | `⟨e⟩ ∩ ⟨e⟩′ = ⟨e⟩`, degenerate; `Fib ∩ Fib′ = Vec` | true; DGNO Cor 3.5, line 1032 | none |

The rows for the untouched statements stand as in the previous review, of `b92a213`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §3.4 | FiniteTensorAndExactModuleCategories §0.5 | yes, on main | yes: product formula for FP dimension | unchanged |
| §3.4 | PivotalSpherical §6.4 | yes, on main | yes: Deligne product of fusion categories is fusion | unchanged |
| §3.4 | PivotalSpherical §11.6 | yes, on main | yes: `FPdim Z(C) = FPdim(C)²`, characteristic zero, no pivot | new |
| §3.4 | TensorMoritaAndCentres §1.1 | yes, on main | yes: `Fun_C(M,M)` as finite multitensor category | new; see the question |
| §3.4 | TensorMoritaAndCentres §3.1 | yes, on main | yes: Morita-dual FP invariance; dominance as subquotient condition, for `Z(C) → C` only, as the README says | new |
| §3.4 | OcneanuRigidity §1.1 | yes, on main | yes: `Z(F)` for a monoidal functor from a fusion category; monoidal, faithful forgetful functor | new; no citation back, no cycle |

- Source locators checked this round: 9 (DGNO Definition 2.28, Theorems 3.4, 3.10, 3.13, 3.14, Corollaries 3.5, 3.11, Lemma 3.38, §§3.5–3.6 with (53)–(59)).
- Cross-roadmap sections opened on main: 6 (the table), and this roadmap's §§1.2, 2.3; G2TensorCategoryReconstruction §4.2 at this head cites §§0.1, 0.2, 3.4, all present.
- Dependency check: `depcheck: 51 roadmaps, 173 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Section check: `sections: 0 finding(s) against 8cfa2e6e30aa (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration of `Suggested.lean` (unchanged by the pull request): exit 0, 15 `sorry` warnings and nothing else. Automatic checks: all passed.
- Changes outside the folder: only `TauCetiRoadmap/G2TensorCategoryReconstruction/`, the pull request's own folder.
- Overlap check: read PivotalSpherical, ConcreteFusionCategories, QuantumGroupModularData, OcneanuRigidity, TensorMoritaAndCentres; the relative centre is owned by OcneanuRigidity §1.1 and the dual category by TensorMoritaAndCentres §1.1, both cited; nothing else shared.
- Pull request text: the merge-order paragraph and "it adds `BraidedFusionAndModularData` §3.4" agree with the head; what is unstated is C04.

Source independence: changed passages only; 5 passages (the nondegeneracy clause, the route paragraph, the join formula, the paragraph on `D″`, the Checks) compared with 1 source, DGNO, none shared beyond formulas, and the argument for `D″` is not the source's; largest share EGNO; contents not compared (no layer added, removed or reordered).

Research link: §3.4 is Müger's decomposition of a braided fusion category along a nondegenerate subcategory in the pivot-free form of Drinfeld–Gelaki–Nikshych–Ostrik (2010), used in the classification of braided fusion categories and here by the G₂ small-level reconstruction; rests on the README's sources and DGNO §3.

Scope: mainstream mathematics — the added §3.4 is Theorems 3.13 and 3.14 and Corollary 3.11 of Drinfeld–Gelaki–Nikshych–Ostrik, Selecta Math. (N.S.) 16 (2010), 1–119 (venue verified from the DOI registry record; text read in the arXiv version); the roadmap's other targets rest on Etingof–Gelaki–Nikshych–Ostrik, AMS Surveys 205 (2015). No cited author matches the pull request's author.

## Not verifiable

- The section numbers the description gives for the two other open revisions (a §4.2 and §§5.5–5.6) and their conflicts with this head: taken from the index of open pull requests; their texts were not opened and no trial merge was made this round.

## Source issues

- none

## For the human reviewers

- none
