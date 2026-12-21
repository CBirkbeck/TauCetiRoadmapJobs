# Review of ArithmeticTensorPrices (pull request #7654 at 36ed10d)
**Verdict:** needs changes

**Summary.** A review of the change against `main`: 20 changed lines since `be383f1`. I checked the added section 9.4 "Price systems as local prices" (statement, four route steps, three Checks), the one added line of Layer 9's Dependencies, and the five sections of SpectralPointsOfPlacedTensors that 9.4 cites; the mathematics is correct and each cited section states what is used. One finding remains, on the direction of supply and not on the mathematics: ArithmeticTensorPrices is on main and names SpectralPointsOfPlacedTensors, which is not on main, as a supplier, and 9.4 rests on it too. There are two small corrections (9.4 has no locator while the Conventions say every section outside a fixed list has one; the fingerprint changes of Layer 9 are not classified) and one format note, none blocking. Where 9.4 lives while its supplier is open is for the humans to decide.

## R01 (P2) — ArithmeticTensorPrices is on main and takes SpectralPointsOfPlacedTensors, which is not on main, as a supplier; the new 9.4 and its Dependencies line add to that edge.

A reader of main who follows 9.4's needs cannot open the cited sections, and a roadmap on main may consume only the libraries and roadmaps on main. The needs line of 9.4 (line 676) reads "SpectralPointsOfPlacedTensors §§1.3, 1.4, 4.1, 4.2 and 5.1", and the added Dependencies sentence (line 698) repeats it. I ran the check of supplier direction at this head: it reports one upward edge, from ArithmeticTensorPrices (on main) to SpectralPointsOfPlacedTensors, at README lines 293, 324, 332, 345, 366 and 374 (for instance line 293, "SpectralPointsOfPlacedTensors 1.2 (flattening ranks of labels)"). I confirmed it: the folder `TauCetiRoadmap/SpectralPointsOfPlacedTensors/` is absent on main (8c9484b) and at this head; it exists only at the head of its open pull request (ccb2323). The edge at lines 293–374 is already on main; what this pull request adds to it is 9.4.

The smallest repair changes no text: the edge disappears when SpectralPointsOfPlacedTensors reaches main, and the description's merge-order paragraph already places this pull request after it. The alternative keeps this pull request from extending the edge: state 9.4 in PlanarPricesInPositiveCharacteristic, in a section of its own with a sentence saying it belongs at the end of ArithmeticTensorPrices Layer 9, and leave this folder as it is on main. The choice is the author's.

## C01 — 9.4 gives no locator, so the Conventions sentence "Elsewhere ATG or ACT locates a statement" is not true of it.

The Sources paragraph of the Conventions (line 28) lists the sections that cite no published source and says that elsewhere ATG or ACT locates the statement. 9.4 is not on that list and cites neither, so a reader is sent to ATG and ACT for it and finds nothing. Line 28 is old text and stays; the repair belongs in 9.4, with a locator the README already gives. ACT Theorem A.1 (1) (p. 6) states the direct-sum rule soft_(W(S)) for the geometric functional, which is the planar case of 9.4. A sentence in the style of 9.3 would do: "Locator: ACT Theorem A.1 (1) (p. 6), the direct-sum rule of the geometric functional; the form for every price system is proved here."

## C02 — The pull request changes the fingerprints of Layer 9 and of 9.1–9.3 and classifies none of them.

The fingerprint check on the merge of this head with main lists four transitions in this folder: Layer 9 (its own text, which gains 9.4) and 9.1, 9.2 and 9.3 (through the layer's Dependencies paragraph, which gains a sentence). The pull request has no record file under `goals/fingerprint-changes/`, so each is unclassified, and the completions recorded for these units cannot be carried over or reset. The statements of 9.1–9.3 are unchanged word for word; Layer 9 now holds one more section. `tauceti-roadmap fingerprints --pr 7654 --kinds FILE` writes the record; the kinds are the author's to set by reading the change.

## N01 — Two of the README's lists still do not mention 9.4.

The Dependencies paragraph of Layer 9 now has its sentence for 9.4 (line 698), and it is accurate. Under "From TauCetiRoadmap.SpectralPointsOfPlacedTensors" the entries for 1.3, 1.4, 4.1, 4.2 and 5.1 still end "used in 9.3" or earlier (for instance "5.1: price systems on pseudometric spaces, used in 9.3."), and the downstream consumers do not name PlanarPricesInPositiveCharacteristic, which cites 9.4 in its 1.4 and 5.1. A sentence at the end of each list would complete them.

## Previous findings

- R01 of the previous review (the upward edge to SpectralPointsOfPlacedTensors): not repaired. Line 293 still reads "SpectralPointsOfPlacedTensors 1.2 (flattening ranks of labels)", line 676 still cites §§1.3, 1.4, 4.1, 4.2 and 5.1, and the folder is still absent on main. Written again as R01.
- C01 (no locator in 9.4): not repaired; 9.4 is unchanged since the head the previous review read. Written again as C01.
- C02 of the previous review (the description did not name the added section): repaired. The description now reads "a new section, §9.4 "Price systems as local prices", at the end of Layer 9, cited from this roadmap, and a sentence for it under the paragraph of that layer's Dependencies; nothing else in that folder changes", which is what the diff shows.
- N01 (the lists do not mention 9.4): partly repaired. Line 698, "9.4 uses 8.1–8.4, 9.3 and SpectralPointsOfPlacedTensors §§1.3, 1.4, 4.1, 4.2 and 5.1.", is new and agrees with the needs line; the supplier contracts and the consumers are as before. Written again as N01.

## Verified sound

The change adds one section, 9.4, and one Dependencies sentence, and changes no other line. One row per statement of 9.4, per added list line and per remark.

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 9.4: δ is a width function, δ({a,b}) = d(a,b) | cut system on {a,b,c} across {a}, g = 1 | δ({a}) = 0; δ({a,b}) = H(I₂) = 1 = d(a,b); δ({b,c}) = 0 = d(b,c); δ({a,b,c}) = 1 ≥ 0; Δ_{a,b}(2) = E_ab(2) | holds | none |
| 9.4: F is a flexible price for the trivial v | X = {a,b}, d = 1, H = log₂ rank; T = I₂; c = 3, c = 0 | F(3I₂) = 1 = log₂1 + 1; F(0·T) = −∞ = log₂0 + F(T); F(I₂⊗I₂) = 2 = 1 + 1; restriction to 0: −∞ ≤ 1 | holds | none |
| 9.4: direct-sum law, δ(S) > 0 | d = 1, block family I₂ on indices {0,1} and e₂⊗e₂ | F(I₃) = log₂3 ≈ 1.585; soft₁(1, 0) = log₂(2 + 1) ≈ 1.585 | holds | none |
| 9.4: law fails off block families | e₀⊗e₀, e₀⊗e₁ (non-example of 8.2) | F(sum) = log₂1 = 0; soft₁(0,0) = 1 | differs, as it must | none |
| 9.4: degenerate cases | S = {a} with e₀, e₁ at a; empty family; all members zero; one-point X | F(e₀+e₁) = 0 = max(0,0); F(0) = −∞ = soft(∅); −∞ = soft(−∞,−∞); F = 0 on nonzero | holds | none |
| 9.4 step 3: Σ T_i ≈ ⊕ T_i | I₂ = e₀⊗e₀ + e₁⊗e₁; a site of S without legs | e_j ↦ e_(j,0) at both sites gives the 2-block direct sum; at the empty site one member is nonzero, its index goes to its block | holds | none |
| 9.4: "converse of 9.3(b)" | F from H at width δ | 9.3(b) gives H′_S = F = H on nonzero, 0 = H at zero; d_δ(a,b) = d(a,b), d_δ(a,a) = 0 | H′ = H by extensionality (5.1) | none |
| 9.4 Check: −∞ at zero needed | g > 0, family E_ab(2), 0 | soft_g(g, 0) = g·log₂3 ≈ 1.585g ≠ g; soft_g(g, −∞) = g·log₂2 = g | true | none |
| 9.4 Check: distance 0 | zero system, e₀⊗e₀, e₁⊗e₁ | sum E_ab(2), F = 0; max(0,0) = 0; δ = 0 | true | none |
| 9.4 Check: label as block family | cut system, S = {a,b,c}, δ(S) = g | members simple, F = 0; soft_g(0,0) = g·log₂2 = g; flattening rank of Δ_S(2) across {a} is 2, so H = g | true | none |
| Dependencies line 698 | against the needs line 676 and the route | both list 8.1–8.4, 9.3 and §§1.3, 1.4, 4.1, 4.2, 5.1; route uses 8.1 (soft), 8.2, 8.3 (O_v = K), 8.4 (definition), 9.3(b) | true, names only what 9.4 needs | none |
| R01: supplier edge | main 8c9484b; this head; open head ccb2323 | folder absent on main and here; present at the open head | upward | R01 |
| C01: line 28 against 9.4 | 9.4's text; ACT p. 6 | 9.4 is neither on the list of unsourced sections nor carries a locator; ACT Theorem A.1 (1) has soft_W(S) for H | sentence untrue of 9.4 | C01 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 9.4 | SpectralPointsOfPlacedTensors §1.3 | open head only | yes | products of placed tensors group to Kronecker products up to ≈ (first API bullet) |
| 9.4 | SpectralPointsOfPlacedTensors §1.4 | open head only | yes | (c): an ordinary sum is a restriction of the direct sum on a nonempty party type |
| 9.4 | SpectralPointsOfPlacedTensors §4.1 | open head only | yes | H ≥ 0 on nonzero tensors, constant on ≈-classes; monotone and additive on nonzero tensors |
| 9.4 | SpectralPointsOfPlacedTensors §4.2 | open head only | yes | δ > 0: H = δ·log₂F, F a spectral point with F(0) = 0; δ = 0: H = 0 on nonzero |
| 9.4 | SpectralPointsOfPlacedTensors §5.1 | open head only | yes | price systems, (i), (ii), δ, zero function on single points, 0 at zero tensors; the distance-0 Check |

- Diff: 20 added lines, 0 removed; one heading (`### 9.4`) at the end of Layer 9, before its Examples; one sentence on a new line under the Dependencies paragraph; 12 layers at the merge base and at the head; no Lean declaration added, removed or restated; no change outside the two folders the pull request owns.
- Source locators checked against the text: 2 for the changed passages (ACT Theorem A.1 (1), p. 6, at ACT line 283; ACT's proof of the direct-sum rule, pp. 24–25, at ACT line 1233). The sampled targets (1.1, 1.2, 2.1, 2.4, 3.4, 4.1, 6.1, 6.2, 7.1–7.3, 10.1, 11.3, 12.1, 12.3) lie in untouched text the change does not affect.
- Cross-roadmap citations resolved: 5 (table above), read at the open head of SpectralPointsOfPlacedTensors; own citations 8.1–8.4 and 9.3 read at this head.
- Consumers: PlanarPricesInPositiveCharacteristic 1.4 and 5.1 cite ArithmeticTensorPrices §9.4 with the meaning 9.4 has. No other open pull request or board package adds a 9.4; the two other open pull requests that change this folder merge cleanly with this one.
- Library: no price system or local price in the pinned Tau Ceti (no file mentions `PriceSystem` or `IsLocalPrice`), so 9.4 is stated nowhere in the libraries.
- Elaboration: `lake env lean` on `TauCetiRoadmap/ArithmeticTensorPrices/Suggested.lean` gives ten `declaration uses sorry` warnings and nothing else; the file is unchanged by this pull request.
- Automatic checks: the dependency check reports the one upward edge (R01); the section check reports 0 findings; the fingerprint report lists 4 unclassified transitions (C02).

Downstream use: PlanarPricesInPositiveCharacteristic 1.4 (a dual-test price with −∞ at zero is a local price for the trivial absolute value at its shared-bit price, with pair values the wire pseudometric), 4 clauses: price system of p → PlanarPricesInPositiveCharacteristic 1.2; flexible price → 9.4 step 2 with 8.3; direct-sum law → 9.4 steps 3–4; pair values → 9.4 first clause with SpectralPointsOfPlacedTensors 5.1(ii).

Overlap check: read ArithmeticTensorPricesPartII, SpectralPointsOfPlacedTensors, GaussianModelsFromPlanarPricesPartII, PlanarPricesInPositiveCharacteristic; price systems → SpectralPointsOfPlacedTensors 5.1; local prices and width functions → here 8.4; price system ⇒ local price → here 9.4 only (ArithmeticTensorPricesPartII 9.0 proves the special case of log₂ of a tight conic profile and does not state the general form). Nothing else is shared with the change.

depcheck output:

    UPWARD: ArithmeticTensorPrices (on main) -> SpectralPointsOfPlacedTensors (#514) at README lines [293, 324, 332, 345, 366, 374]
    depcheck: 64 roadmaps, 229 edges, 1 problem(s)

section check output:

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: SpectralPointsOfPlacedTensors (#6836 at ccb2323)
    sections: 0 finding(s) against be383f16f886 (CYCLE, UNRESOLVED and HELD block)

Source independence: changed passages only: 8 passages of 9.4 (statement, four route steps, three Checks) compared with 1 source (ACT Theorem A.1 p. 6 and its direct-sum proof pp. 24–25); none shared: ACT argues by multinomial types, 9.4 by additivity of a spectral point under ⊕. Largest share of locators: ATG and ACT. Contents not compared, the diff adding, removing and reordering no layer.

Research link: Layers 1–2 and 10.1 are geometry of numbers (transference after Banaszczyk 1993); Layers 3–12 are the two-error ranks and tensor prices of the OpenAI preprints ATG and ACT (2026); 9.4 generalises the direct-sum rule of ACT Theorem A.1 (1). Rests on the README and on ACT as read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published mathematics, personal mathematics and importance. Here it does so for ATG, ACT and OAI26lib (OpenAI mathematics collection, unrefereed, read in the cache). The added 9.4 generalises ACT Theorem A.1 (1) and is used by PlanarPricesInPositiveCharacteristic. Field: number theory and tensor rank. The author matches no cited author.

## Not verifiable

- Ban93, Weil1974, Cassels1967: recorded as uncertified, not in the cache; the changed passages do not rest on them.

## Source issues

- none

## For the human reviewers

- Merge order: ArithmeticTensorPrices on main already cites SpectralPointsOfPlacedTensors (open, #6836; README line 293 and others), and 9.4 adds citations of it. Your choice: keep 9.4 here and merge after #6836, or move it to PlanarPricesInPositiveCharacteristic.
