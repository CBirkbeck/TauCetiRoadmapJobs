# Repair of red-team round 2 (passes a and b)

Both passes accepted the roadmap. Neither raises a finding (P1 or P2). Between them they make three small corrections and one format note. All four were checked against the supplier texts and the pinned Mathlib, all four hold, and all four are applied. Each one has a section below, as in the earlier rounds. `Suggested.lean`, `additions.json`, the unit `additions/price-systems-are-local-prices.md`, `metadata.toml` and the `gaps` of `design/plan.json` are unchanged.

## RT-PlanarPricesInPositiveCharacteristic~2a/C01 (small correction) — applied

`sources.toml`, `cited_for`: OAI26lib "…, 4.3, 6.1, 6.3" → "…, 4.3, 6.1"; OAI26TCD ["6.1", "6.3"] → ["6.1"]; OAI26 ["5.1", "5.2", "6.1", "6.4"] → ["5.1", "5.2"].

Witness: a scan of the README by section shows the following. OAI26lib is named at 1.1, 1.2, 2.1–2.5, 3.1–3.3, 4.1–4.3 and 6.1. OAI26TCD is named at 6.1. OAI26 is named at 5.1 and 5.2. Outside the layers, all three are named in Conventions, Scope and ownership and References. 6.3 and 6.4 have no locator line, and Conventions lists them among the sections that cite no source. The OAI26 `version_note` already records the comparison in Scope and ownership "against 5.1, 5.2, 6.1 and 6.4".

## RT-PlanarPricesInPositiveCharacteristic~2a/N01 (format note) — applied

Route of 5.3(a): "A chain in P has a lower bound in P: the sets … are closed, nonempty and directed" → "Let P be nonempty. Every chain in P has a lower bound in P: the empty chain is bounded by any member of P; for a nonempty chain the sets … are closed in the compact set P, nonempty and directed … (…, which asks for a nonempty family)".

Witness at the pin: `zorn_le₀` (`Mathlib/Order/Zorn.lean`, line 113; `zorn_ge₀` is its `to_dual`) quantifies over every chain `c ⊆ s`, the empty one included. `IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed` (`Mathlib/Topology/Compactness/Compact.lean`, line 314) takes `[Nonempty ι]`. The same lemma is also used in step 3 of 4.2, but there the family is indexed by the finite sets S ∋ o, which include {o}, so it is nonempty and needs no change.

## RT-PlanarPricesInPositiveCharacteristic~2b/C01 (small correction) — applied

1.2:
- Needs line: "SpectralPointsOfPlacedTensors §§1.3, 4.1 and 5.1" → "§§1.2–1.4, 4.1 and 5.1". The sentence for 1.2 in the Layer 1 Dependencies paragraph changes the same way.
- Route (a): the triangle restriction E_ac(2) ≤ E_ab(2) ⊗ E_bc(2) now cites SpectralPointsOfPlacedTensors §1.2.
- Route (b): "restriction of placed tensors is restriction of their grouped tensors (§1.3)" → "… placed tensors with legs in a common party type … (SpectralPointsOfPlacedTensors §1.4(a))". The grouped tensor itself keeps §1.3.

Witness at the head of SpectralPointsOfPlacedTensors:
- §1.2 has, in its API, "Contracting two legs at one party: E_ac(q) ≤ E_ab(q) ⊗ E_bc(q)".
- §1.4 is stated "for tensors and placed tensors with legs placed in a common finite party type". Its clause (a) makes restriction compatible with grouping.
- ArithmeticTensorPricesPartII §8.4 defines restriction of objects "as in SpectralPointsOfPlacedTensors §§1.2 and 1.4".

Other places using the same objects, checked:
- README 26 and 77 cite §1.3 for grouped tensors and for the grouping of products. Both are correct (§1.3 API).
- The addition unit cites §1.3 for products and §1.4(c) for ordinary sums. Both are correct.

## RT-PlanarPricesInPositiveCharacteristic~2b/C02 (small correction) — applied

6.2: "Clauses (b)–(e) are the counterparts in characteristic p of ArithmeticTensorPricesPartII §9.3(a)–(c)." → "Clauses (b), (d) and (e) are the counterparts … of ArithmeticTensorPricesPartII §9.3(b), (a) and (c); of clause (c), ArithmeticTensorPricesPartII §9.3(b) states only the case of the corners of a unit square."

I made the reviewer's wording more precise. ArithmeticTensorPricesPartII §9.3(b), second sentence, does give the unit-square instance of 6.2(c): V₁ = 2, so 2·log₂ F(E(2)) = ‖x − y‖ is half the Euclidean distance. So "(c) has none" would itself overstate.

The same pattern appeared in two more places, and both are repaired:
- Route of 6.4: "in characteristic 0 they [(c)–(f)] are also ArithmeticTensorPricesPartII §9.3" → "in characteristic 0 the first clause of (c), (e) and (f) are also ArithmeticTensorPricesPartII §9.3(b)–(c)". §9.3 states neither 6.4(d) on every finite set nor the second clause of 6.4(c), which is 5.2.
- Scope and ownership: "characteristic 0, which is ArithmeticTensorPricesPartII §§8.4(d) and 9.3" → "characteristic 0, where its input is ArithmeticTensorPricesPartII §8.4(d) and ArithmeticTensorPricesPartII §9.3 states the first clause of 6.4(c), 6.4(e) and 6.4(f)".

The Downstream consumers sentence "4.3 and 6.2 complete … §§8.4(d) and 9.3(b)–(c)" is true as written and is unchanged.

## Supplier citations of the changed text

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.2 | SpectralPointsOfPlacedTensors §1.2 | open head (#6836 at 811058e) | yes | E_ac(q) ≤ E_ab(q) ⊗ E_bc(q), used at q = 2 |
| 1.2 | SpectralPointsOfPlacedTensors §1.3 | open head | yes | grouped tensor T_x of a placed tensor |
| 1.2 | SpectralPointsOfPlacedTensors §1.4(a) | open head | yes | restriction of placed tensors with legs in a common party type, compatible with grouping |
| 6.2 (prose) | ArithmeticTensorPricesPartII §9.3(a)–(c) | open head (#6991) | yes | (a) non-tree spectral point over ℚ; (b) price system with Euclidean wires and V₁ in characteristic 0, unit square at half distance; (c) no cheap resolutions in characteristic 0 |
| 6.4 (route), Scope | ArithmeticTensorPricesPartII §§8.4(d), 9.3(b)–(c) | open head | yes | as above |
| 5.3 | Mathlib `zorn_ge₀`, `IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed` | pin | yes | hypotheses read at the pin (above) |

## Adversarial pass on the changed text

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.2(a), triangle inequality through §1.2 | a, b, c distinct, q = 2; a = b; a = c | d_p(a, c) = p(E_ac(2)) ≤ p(E_ab(2) ⊗ E_bc(2)) = d_p(a, b) + d_p(b, c); at a = b the wire E_aa(2) has both legs at one site, so it costs 0 and the inequality reads d(a, c) ≤ 0 + d(a, c); at a = c the left side is 0 | holds | citation added |
| 1.2(b), object ≈ grouped tensor through §1.4(a) | x = (T, y) with all legs at one site s; a wire with legs at a ≠ b | grouped tensor ≈ a nonzero vector at s, ≈ ⟨1⟩ (§1.3, Checks), and the price is 0 on both sides; the grouped tensor is E_ab(q) (§1.3, Checks), so the price is d_p(a, b)·log₂ q on both sides | holds | citation moved |
| 5.3(a), lower bounds of chains | P = ∅; P = {p₀}; empty chain; chain {c₁ ≤ c₂} | P = ∅: no claim ("if it is nonempty"); P = {p₀}: p₀ is minimal; empty chain: any member is a lower bound, vacuously; for {c₁ ≤ c₂} the sets are {q ≤ c₁} ⊆ {q ≤ c₂}, both contain c₁, and the intersection contains c₁ | holds | clause added |
| 6.2, counterparts | 6.2(b)–(e) against §9.3(a)–(c) | (b) ↔ 9.3(b), first sentence; (d) ↔ 9.3(a) over ℚ, a violation that relabelling makes non-tree at the crossing pairing; (e) ↔ 9.3(c); (c) at the unit square: V₁ = 2, so log₂ F(E_xy(2)) = ‖x − y‖/2, which is 9.3(b), second sentence; (c) at three non-collinear points: absent from 9.3 | corrected sentence true | rewritten |
| 6.4 route, characteristic 0 | (c)–(f) against §9.3 | (c), first clause ↔ 9.3(b); (c), second clause is 5.2 and absent from 9.3; (d) at S = two points (F(E(2)) = 2, a = ℓ) is absent from 9.3; (e) ↔ 9.3(b) at the square: √2 > 1 = 1; (f) ↔ 9.3(c) | corrected sentence true | rewritten |
| Scope, 6.4 in characteristic 0 | same | as in the previous row | true | rewritten |
| `cited_for` | every section with a locator line | lib at 14 sections; TCD at 6.1; OAI26 at 5.1, 5.2 | matches the README | edited |

No Check or worked example uses an object whose statement changed: the statements of 1.2, 5.3, 6.2 and 6.4 are unchanged, and only their routes and citations changed. I recomputed the Checks of 6.2 against the corrected sentence. "Half the Euclidean distance": √2 ≈ 1.414 > 1. "Shared-bit price": (1 + 1 + √2)/2 ≈ 1.707 ∈ [√2, 2]. Both agree with the Checks of ArithmeticTensorPricesPartII §9.3.

## Checks

Elaboration (`lake env lean` on `Suggested.lean`, from the content checkout): exit 0, with six warnings "declaration uses `sorry`" at lines 309, 322, 336, 345, 353 and 362. No errors.

Signatures: I put `#check @name` for all 24 declarations in one scratch copy of the file and elaborated it once. Each elaborated type matches its README statement, and nothing in the file changed this round. The two leads in the signatures list, `pad` and `moveSites`, do not have `[Field K]` in their types. Their bodies only copy dimensions and coordinates (`Suggested.lean` lines 98–108), so they need no field structure, and every use applies them at a field.

Dependency check:

```
depcheck: 63 roadmaps, 227 edges, 0 problem(s)
```

No UPWARD, CYCLE or `moved:` line.

Section check:

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: SpectralPointsOfPlacedTensors (#6836 at 811058e)
sections: 0 finding(s) against c63af7579f3d (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Citation resolver: one lead, "ArithmeticTensorPrices §9.4: ArithmeticTensorPrices has no 9.4 (checked main, #5447, #7134)". This is the package's own supplier addition (`additions.json`, id 9.4, the next free id of Layer 9 on main and at both open revisions). The worker applies it at the port. The overlaps report lists no other adder of that id.

## For the maintainer

- No cross-roadmap name changed, and no section was added, renumbered or removed. The only new supplier edges are SpectralPointsOfPlacedTensors §§1.2 and 1.4. Both are on a roadmap that comes earlier in the merge order and that already supplies this one.
- No new construction was stated, so this round needed no ownership search.
- No source was fetched or requested. `needs-references.toml` was not written.
- The reviews' sections for human reviewers (licence of the library's `Resolution` shape, and the class of the openai/math files) were not acted on, as the brief directs.
