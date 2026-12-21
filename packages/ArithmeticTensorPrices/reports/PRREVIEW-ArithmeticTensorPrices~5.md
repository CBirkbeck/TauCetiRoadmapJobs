# Review of ArithmeticTensorPrices (pull request #7654 at 6c0fe81)
**Verdict:** needs changes

**Summary.** A review of the change against `main`: 19 changed lines since `be383f1`. I checked the one added section, 9.4 "Price systems as local prices", the supplier addition that PlanarPricesInPositiveCharacteristic 1.4 and 5.1 cite. Its statement, its four route steps and its three Checks are correct, and every supplier section it cites states what it uses. The one finding is about supply direction, not mathematics. ArithmeticTensorPrices is on main, yet it takes SpectralPointsOfPlacedTensors, which is not on main, as a supplier, and 9.4 adds five more citations of that roadmap. The edge was already there on main. There are two small corrections (9.4 gives no locator, which makes the Conventions sentence on sources untrue of it; the description does not name the added section) and one format note, none blocking. The humans decide where 9.4 should live while its supplier is open.

## R01 (P2) — ArithmeticTensorPrices is on main and takes SpectralPointsOfPlacedTensors, which is not on main, as a supplier; the new 9.4 rests on it too.

A reader of main who follows the supplier citations cannot open the cited sections. This change adds another section built on that roadmap: 9.4 is a statement about its price systems, and its needs line (line 676) reads "SpectralPointsOfPlacedTensors §§1.3, 1.4, 4.1, 4.2 and 5.1". I ran the check of supplier direction at this head. It reports one problem: an upward edge from ArithmeticTensorPrices (on main) to SpectralPointsOfPlacedTensors at README lines 293, 324, 332, 345, 366 and 374 (for instance line 293, "SpectralPointsOfPlacedTensors 1.2 (flattening ranks of labels)"). I confirmed it: `TauCetiRoadmap/SpectralPointsOfPlacedTensors/` exists neither on main nor at this head. It exists only at the head of its open pull request, where §§1.3, 1.4, 4.1, 4.2 and 5.1 state what 9.4 uses. The README names that roadmap on 51 lines at the merge base and on 58 at this head.

The smallest repair changes no text. The edge disappears once SpectralPointsOfPlacedTensors reaches main, and this pull request merges after it. The description's merge-order paragraph already plans that, and PlanarPricesInPositiveCharacteristic cannot merge earlier in any case, since it cites that roadmap itself. The other option keeps this pull request from adding to the dependence of a roadmap on main on an open one. Under it, 9.4 would be stated in PlanarPricesInPositiveCharacteristic, with a sentence saying it belongs at the end of ArithmeticTensorPrices Layer 9, and ArithmeticTensorPrices would stay as it is on main. Which option to take is the author's choice.

## C01 — 9.4 gives no locator, so the Conventions sentence "Elsewhere ATG or ACT locates a statement" is no longer true.

Line 28 lists the sections that cite no published source. Of all others it says that ATG or ACT locates their statement. 9.4 is not on the list, and it cites neither source, so a reader looking for the source of 9.4 is sent to ATG and ACT and finds no locator there. The supplier-addition rules leave line 28 unchanged, so the repair belongs in 9.4. A locator the README already gives fits: ACT Theorem A.1 (1) (p. 6) states the direct-sum rule soft_(W(S)) for the geometric functional H. By §A3 (p. 12, "Fix H as in Lemma A.5"), H is a spectral functional on the plane, so Theorem A.1 (1) is the planar case of 9.4. A sentence in the style of 9.3 would do: "Locator: ACT Theorem A.1 (1) (p. 6), the direct-sum rule of the geometric functional; the form for every price system is proved here."

## C02 — The description says the pull request adds "new sections at the end of a layer" to ArithmeticTensorPrices, but it adds one section and does not name it.

A reviewer of a roadmap on main needs to know which section the pull request adds. "Supplier additions: `TauCetiRoadmap/ArithmeticTensorPrices` (§9.4, Price systems as local prices, at the end of Layer 9, cited from this roadmap; nothing else in that folder changes)." would describe the change.

## N01 — The bookkeeping lists of the README do not mention 9.4.

Layer 9's Dependencies paragraph (line 697) still ends with 9.3. The SpectralPointsOfPlacedTensors contracts give the uses of 1.3, 1.4, 4.1, 4.2 and 5.1 without 9.4. The downstream consumers do not name PlanarPricesInPositiveCharacteristic. The rules for supplier additions allow a sentence at the end of each of these lists, for example "9.4 uses 8.1–8.4, 9.3 and SpectralPointsOfPlacedTensors 1.3, 1.4, 4.1, 4.2 and 5.1."

## Previous findings

- R01 of the previous review (the upward edge to SpectralPointsOfPlacedTensors): not repaired. Line 293 still reads "SpectralPointsOfPlacedTensors 1.2 (flattening ranks of labels)", and the folder is still absent on main (8c9484b). Written again as R01 above, now with the five citations that 9.4 adds.

## Verified sound

The change adds one section, 9.4, and changes no other line. One row per statement of 9.4 and per remark.

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 9.4: δ is a width function, δ({a,b}) = d(a,b) | cut system on X = {a,b,c}, A = {a}, g = 1 | δ({a}) = 0; δ({a,b}) = H(E_ab(2)) = 1 = d(a,b); δ({b,c}) = 0 = d(b,c); δ({a,b,c}) = 1 ≥ 0 | holds | none |
| 9.4: F is a flexible price for the trivial v | X = {a,b}, d = 1, H = log₂ rank, T = I₂, c = 3, c = 0 | F(3·I₂) = 1 = log₂1 + F(I₂); F(0·T) = −∞ = log₂0 + F(T); F(I₂ ⊗ I₂) = 2 = 1 + 1; restriction to 0 gives −∞ ≤ 1 | holds | none |
| 9.4: direct-sum law | X = {a,b}, d = 1, block family I₂ on indices {0,1} and e₂⊗e₂ | F(I₃) = log₂3 = 1.585; soft₁(1, 0) = log₂(2 + 1) = 1.585 | holds | none |
| 9.4: law needs a block family | e₀⊗e₀, e₀⊗e₁ (8.2 non-example) | F(sum) = log₂1 = 0; soft₁(0, 0) = 1 | differs, as it must | none |
| 9.4: degenerate cases | S = {a}, members e₀, e₁ at a; empty family; one-point X | F(e₀+e₁) = 0 = max(0,0); F(0) = −∞ = soft(∅) = −∞; H ≡ 0 so F = 0 on nonzero | holds | none |
| 9.4 step 3: Σ T_i ≈ ⊕ T_i | I₂ split as e₀⊗e₀, e₁⊗e₁ | 0/1 map e_j ↦ e_(i,j) at both sites sends e₀⊗e₀+e₁⊗e₁ to the 2-block direct sum; converse is SPoPT 1.4(c) | holds | none |
| 9.4: "converse of 9.3(b)" | F from H at width δ | 9.3(b) gives H′_S = F = H on nonzero, 0 = H at zero; d_δ(a,b) = δ({a,b}) = d(a,b), d_δ(a,a) = 0 | H′ = H by extensionality | none |
| 9.4 Check: −∞ at zero needed | g > 0, family E_ab(2), 0 | soft_g(g, 0) = g·log₂3 = 1.585g ≠ g; soft_g(g, −∞) = g·log₂2 = g | true | none |
| 9.4 Check: distance 0 | zero system, e₀⊗e₀, e₁⊗e₁ | sum E_ab(2), F = 0; max(0, 0) = 0; δ = 0 | true | none |
| 9.4 Check: label as block family | cut system, S = {a,b,c}, δ(S) = g | members simple, F = g·log₂1 = 0; soft_g(0,0) = g·log₂2 = g = δ(S) = H(Δ_S(2)) | true | none |
| R01: supplier edge | main 8c9484b; this head; open head ccb2323 | folder absent on main and here; present at open head with §§1.3, 1.4, 4.1, 4.2, 5.1 | upward | R01 |
| C01: line 28 vs 9.4 | 9.4's text; ACT pp. 6, 11, 12 | line 28 lists 9.4 neither as unsourced nor gives it ATG/ACT; ACT Thm A.1(1) gives soft_W(S) for H of Lemma A.5 | sentence untrue of 9.4 | C01 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 9.4 | SpectralPointsOfPlacedTensors §1.3 | open head only | yes | products of placed tensors group to Kronecker products up to ≈ (API bullet 1) |
| 9.4 | SpectralPointsOfPlacedTensors §1.4 | open head only | yes | (c): an ordinary sum is a restriction of the direct sum on a nonempty party type |
| 9.4 | SpectralPointsOfPlacedTensors §4.1 | open head only | yes | price ≥ 0 on nonzero tensors; constant on ≈-classes (API) |
| 9.4 | SpectralPointsOfPlacedTensors §4.2 | open head only | yes | scale δ > 0 gives H = δ·log₂Φ, Φ a spectral point; δ = 0 gives H = 0 on nonzero |
| 9.4 | SpectralPointsOfPlacedTensors §5.1 | open head only | yes | price systems, (i), (ii), δ, zero on points, value 0 at zero tensors; distance-0 Check |

- Diff: 19 added lines, 0 removed, one heading (`### 9.4`) added at the end of Layer 9, before its Examples; id 9.4 is mentioned nowhere in the README at the merge base; 12 layers at base and head; no Lean declaration added, removed or restated; no change outside the two folders the pull request owns.
- Source locators checked against the text: 5. ACT Section A1 p. 5 (8.2), Theorem A.1 (1)–(2) p. 6 (8.3, 8.4), Theorem A.1 (1) p. 6 (8.5), soft_w p. 6 (8.1), plus Lemma A.5 p. 11 and §A3 p. 12 for C01. Printed pages equal the cache's page markers. The other sampled targets (2.4, 3.4, 4.1, 4.2, 5.2, 5.3, 6.1, 7.1, 10.2, 11.3, 12.2) are in untouched text that the change does not affect.
- Cross-roadmap citations resolved: 5 (table above) at the open head of SpectralPointsOfPlacedTensors (ccb2323; its last commit changes none of these sections against 811058e). Own citations 8.1–8.4 and 9.3 also checked against what 9.4 uses (O_v = K for the trivial v is 8.3).
- Consumers: only PlanarPricesInPositiveCharacteristic cites ArithmeticTensorPrices 9.4 (1.4, 5.1, scope lists), with the meaning 9.4 has. No other open pull request or board package adds a 9.4. The two other open pull requests that change this folder merge cleanly with this one.
- Library: no price system, local price or block family of tensors in pinned Tau Ceti; its `IsBlockFamily` is an unrelated A∞/tensor-word notion. The five signature leads (dropped `[Field K]`, `[DecidableEq X]`, `[NumberField K]`) are definitions (`pad`, `cutWidth`, `archNorm`, `HasArchObstruction`, `softMax`) whose bodies do not use the binder, in untouched text: no remark.
- Elaboration: `lake env lean` on `Suggested.lean` exits 0 with ten `declaration uses 'sorry'` warnings and nothing else. The file is unchanged by this pull request.
- Automatic checks: the dependency check reports the one upward edge (R01). The section check reports 0 findings. My own full gate run also lists the three PlanarPricesInPositiveCharacteristic files as outside the folder, because a standalone run does not know that folder belongs to this pull request. The brief names it as the pull request's own, and the worker's run does not flag it.
- The two untouched-text notes of the previous review, on the mesh written (ℤ/17) × 3ℤ (lines 121, 126) and on "With b = 0" in 6.2 (line 452), still stand. They concern another pull request's text and are not repeated here.

Downstream use: PlanarPricesInPositiveCharacteristic 1.4 (a dual-test price p, with −∞ at zero, is a local price for the trivial absolute value at w_p with pair values d_p), 4 clauses: price system of p → PlanarPricesInPositiveCharacteristic 1.2; F a flexible price → ArithmeticTensorPrices 9.4 step 2 with 8.3; direct-sum law at w_p → 9.4 steps 3–4; pair values w_p({a,b}) = d_p(a,b) → 9.4 first clause with SpectralPointsOfPlacedTensors 5.1(ii). Its 5.1 then needs the trivial absolute value to be nonarchimedean for ArithmeticTensorPricesPartII §1.1, which holds.

Overlap check: read ArithmeticTensorPricesPartII, SpectralPointsOfPlacedTensors, PlanarPricesInPositiveCharacteristic, GaussianModelsFromPlanarPricesPartII, BilinearComplexityAndBorderRank, LowRankRandomizedAndTensorApproximation, GlobalFields. Objects of 9.4: price systems → SpectralPointsOfPlacedTensors 5.1; local prices and width functions → here 8.4; price system ⇒ local price → here 9.4 only (ArithmeticTensorPricesPartII 1.1 and 8.4 use local prices and dual-test prices but do not state it; PlanarPricesInPositiveCharacteristic 1.4 cites it). Nothing else is shared with the change.

depcheck output:

    UPWARD: ArithmeticTensorPrices (on main) -> SpectralPointsOfPlacedTensors (#513) at README lines [293, 324, 332, 345, 366, 374]
    depcheck: 64 roadmaps, 229 edges, 1 problem(s)

section check output:

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: SpectralPointsOfPlacedTensors (#6836 at 811058e)
    sections: 0 finding(s) against be383f16f886 (CYCLE, UNRESOLVED and HELD block)

Source independence: changed passages only: 8 passages of 9.4 (statement, four route steps, three Checks) compared with 1 source (ACT Theorem A.1 p. 6, the spectral-space paragraph p. 8, the direct-sum proof pp. 24–25); none shared. ACT proves its rule by a multinomial argument, while 9.4 uses additivity of a spectral point under ⊕. Largest share: ATG and ACT, 13 and 12 of the 20 locator lines (some cite both). Contents were not compared, since the diff adds, removes and reorders no layer.

Research link: Layers 1–2 and 10.1 are geometry of numbers (transference after Banaszczyk 1993, adelic Minkowski); Layers 3–12 are the two-error ranks and tensor prices of the OpenAI preprints ATG and ACT (2026), and 9.4 generalises the direct-sum rule of ACT Theorem A.1 (1) for its geometric functional. Rests on the README and on ACT as read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published mathematics, personal mathematics and importance. Here it does so for ATG, ACT and OAI26lib (OpenAI mathematics collection, unrefereed, read in the cache). The added 9.4 generalises ACT Theorem A.1 (1) and is used by PlanarPricesInPositiveCharacteristic. Field: number theory and tensor rank. The author matches no cited author.

## Not verifiable

- Ban93, Weil1974, Cassels1967: recorded as uncertified, not in the cache; the changed passages do not rest on them.

## Source issues

- none

## For the human reviewers

- Merge order: ArithmeticTensorPrices on main already cites SpectralPointsOfPlacedTensors (open, #6836; README line 293 and others), and 9.4 adds five more citations of it. Your choice: keep 9.4 here and merge after #6836, or move it to PlanarPricesInPositiveCharacteristic.
