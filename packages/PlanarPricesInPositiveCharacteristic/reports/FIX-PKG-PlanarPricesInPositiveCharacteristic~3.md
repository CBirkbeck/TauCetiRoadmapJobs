# FIX-PKG-PlanarPricesInPositiveCharacteristic~3

Repair round on the review REV-PKG-PlanarPricesInPositiveCharacteristic~2 (board pull request #40911, head 9389f4c). Only `README.md` changed, in §§2.2 and 2.3, the Layer 2 Examples line and one sentence of Scope and ownership. `Suggested.lean`, `metadata.toml`, `sources.toml`, `design/plan.json`, `additions.json` and the unit `additions/price-systems-are-local-prices.md` are unchanged. N01 was applied: the sentence "That roadmap is an open pull request, not on main, so they are owned here." became "They are owned here, as the theory of local certificates and polygons common to both readings." C01 is disputed; its section is below.

## F01 (P1) — applied

§2.2(c): "no labelling passes on a map without a root" → "… on a nonempty map without a root"; §2.2(d) likewise, "on a nonempty map in which no vertex carries the terminal 0". New negative-control Check "The empty map". Source: `PanelCert.rooted` (OAI26lib, DiskSpec.lean, extraction line 50–52) and `NameScheme.rooted` (SeparatorSpec.lean, extraction line 114–116) take `(v : V)`.

## F02 (P2) — applied

§2.2(f): "products of an amount at grade n by an integer c ≤ 2^(k_0)" → "… by a natural number c ≤ 2^(k_0)". Evidence: OAI26lib SeparatorGraded.lean `Numeric.scale` (extraction line 239–240) has `{k : ℕ} (hk : k ≤ 2 ^ S.b.fuel 0)`. No other statement of the roadmap multiplies amounts.

## F03 (P2) — applied

§2.2 Check: area 2(x₁y₂ − x₂y₁) → x₁y₂ − x₂y₁ (1 on the unit square); 2t(αy₂ − βx₂) → t(αy₂ − βx₂). Same pattern in route step 2 of (b): "a sum of squares" → "half a sum of squares". OAI26lib `area` (Disk.lean, extraction line 47–50) is twice the signed area; ArithmeticTensorPricesPartII §8.1 uses ordinary signed area.

## F04 (P2) — applied

§2.3: "for integers N ≥ 1" → "N ≥ 0", adding "(none when N = 0)" after the sites. New Check "The empty patch" (K = 0: one state, weight 1, evaluation 1). Source: `Polygon (N w s : ℕ)` (OAI26lib, PatchPolygon.lean, extraction line 326) and `initial` (PatchInitial.lean, extraction line 96–100), with no bound on K.

## C01 (small correction) — disputed

The review asks for `ArithmeticTensorPrices §§8.4 and 9.4` on the Needs line of 1.4 and `ArithmeticTensorPrices §9.4` on that of 5.1. I probed exactly these two lines on a scratch copy. `gate --sections` then reports:

```
UNRESOLVED: TauCetiRoadmap/PlanarPricesInPositiveCharacteristic/README.md:92: ArithmeticTensorPrices §9.4: not in the README
UNRESOLVED: TauCetiRoadmap/PlanarPricesInPositiveCharacteristic/README.md:417: ArithmeticTensorPrices §9.4: not in the README
sections: 2 finding(s) against a47988c64e2e (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

The check writes only this README into a clone of content main and applies no addition, so §9.4 does not exist there, and the UNRESOLVED lines block the submission. The Needs lines therefore keep "ArithmeticTensorPrices Layer 9 (its section on price systems as local prices)". That wording names the layer and the title of the added section, and the scheduler reads it as an edge to ArithmeticTensorPrices. The route lines, the Dependencies paragraphs and the supplier contract already cite §9.4 by id. After the port, when §9.4 is on main, both Needs lines can take the form the review asks for.

## Checks run

**Elaboration.** From `content/`, `lake env lean` on `packages/PlanarPricesInPositiveCharacteristic/Suggested.lean` (unchanged): exit 0, no errors. It gives 7 warnings `declaration uses 'sorry'`, at lines 311, 324, 336, 349, 357, 365 and 374, the seven headline theorems. No `TauCeti.*` object file was missing.

**`#check @name` comparison.** I made a scratch copy of the file and added `#check @name` for all 25 declarations. It elaborates with exit 0 and the same 7 warnings. The elaborated types are unchanged from round 2, and each matches its README statement. The two leads of `signatures.md` were checked again:

- `pad` drops `[Field K]`: its body uses only the dimensions and coefficients of `CoordTensor`.
- `moveSites` drops `[Field K]` and `[DecidableEq X]`: it transports along the bijection `e` and needs neither.

Neither binder is part of the README statements (SpectralPointsOfPlacedTensors 1.1, ArithmeticTensorPrices). No change.

**Depcheck gate** (`gate --depcheck … --order merge-order/ORDER.txt --movable`):

```
depcheck: 59 roadmaps, 208 edges, 0 problem(s)
```

There is no UPWARD, CYCLE or moved line.

**Sections gate** (`gate --sections`):

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: SpectralPointsOfPlacedTensors (#6836 at 811058e)
sections: 0 finding(s) against a47988c64e2e (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

**Other checks.**

- `additions.package_problems`: 0 problems. The unit still applies as `### 9.4 Price systems as local prices` at the end of ArithmeticTensorPrices Layer 9, before its Examples.
- `depgraph.sign_problems`: 0, both against the round-2 README and as new.
- `gates.manifest_text_problems` on `sources.toml`: 0.
- Scan of the README for machine paths and source line locators: none.

No gate failure was listed for this round.

## Adversarial pass

| statement | instances | values computed on each side | result | change |
|---|---|---|---|---|
| 2.2(c) exclusion, old | V = ∅, M = 1 | labellings 1^0 = 1, and the one labelling passes; the clause requires 0 | false | F01 |
| 2.2(c) exclusion, new | V = ∅; V = {v} with root false | ∅: the clause does not apply; {v}: `NameScheme.rooted` at v gives a root, so 0 labellings pass | true in both | — |
| 2.2(d) exclusion, old/new | V = ∅, b = 1; one vertex with mark none | ∅: 1 labelling passes against a required 0 (old), not covered (new); one vertex: `PanelCert.rooted` gives 0 labellings | old false, new true | F01 |
| 2.2(c) positive part | one vertex, root true, M = 1; weight 2, B = 2 | 1 labelling, name 0; total 2 = Σ weights | consistent | — |
| 2.2(e) on the empty map | V = ∅, any a | 1 labelling; empty cut: a·0 ≤ 0 + K·k | holds | new Check |
| 2.2(f) scaling | c = −1, x = 1; c = 0, 1; c = 2^(k_0), x = 2^(k_n) | −1 ∉ ℕ; 0, 1; 2^(k_0+k_n) ≤ 2^(2k_n) ≤ 2^(k_n^32) ≤ 2^(k_(n+1)) | natural multiplier lands at grade n + 1 | F02 |
| 2.2(f) sum | x = y = 2^(k_n) | 2^(k_n+1) ≤ 2^(k_(n+1)) | holds | — |
| 2.2 area Check, loops 0–2, 1–3 | x = (1,0), y = (0,1); x = (2,1), y = (−1,3) | shoelace on 0, x, x+y, y: 1 and 7; library `area` recursion: 2 and 14; old Check: 2 and 14 | old Check used the library's doubled unit | F03 |
| 2.2 area Check, loops 0–1, 2–3 | x, −x, y, −y | polygon 0, x, 0, y: area 0 in both units | limited by 0 | — |
| 2.2 not limited by 1 | form x₁ (α, β) = (0, 1), kernel x = (0, x₂), y = (t, y₂) | area 0·y₂ − x₂·t = −t·x₂ = t(αy₂ − βx₂) | not identically 0 | F03 |
| 2.2 route (b), slot squares | one slot, parameter t | library `area_sq`: t²; ordinary area t²/2 | "half a sum of squares" | F03 pattern |
| 2.3(a) initial polygon | K = 0, s = 0, w = 1 | s ≤ 4K: 0 ≤ 0; at most 2^(0·1) = 1 state, abs(g) ≤ 1; evaluation 1 = empty product | defined for N = 0 only | F04, new Check |
| 2.3(a) | K = 1, s = 4 | s ≤ 4K: 4 ≤ 4; N = 4 | unchanged | — |
| 2.3(b) energy at N = 0 | ℓ any | energy 0 ≤ 0²·ℓ·0² = 0 | holds | — |
| 2.3(c) at N = 0 | needs 0 < s ≤ N | no s | excluded by its hypothesis | — |
| 3.2 at K = 0 | N = 0, J = 1 | step 1 needs 0 < s ≤ 0: no patch | the patch rule holds vacuously | — |
| Scope sentence (N01) | — | timeless wording; no edge changes (depcheck still 208 edges) | — | N01 |

## Citations of the changed sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.2 | ArithmeticTensorPricesPartII §8.1 | #6991 head, §8.1 | yes: maps, darts, stubs, the area identity in ordinary signed area, derivability, scales, slabs | Needs line unchanged |
| 2.3 | ArithmeticTensorPrices §5.1 | content main a47988c | yes: square terms as contractions of four tables | unchanged |
| 2.3 | ArithmeticTensorPricesPartII §8.1 | #6991 head, §8.1 | yes: patches, rules, partition functions | unchanged |

## Notes for the maintainer

- No Lean name changed, and no section was added, renumbered or deleted. No other roadmap cites the changed sentences.
- After ArithmeticTensorPrices §9.4 reaches main, the Needs lines of 1.4 and 5.1 can cite `ArithmeticTensorPrices §§8.4 and 9.4` and `ArithmeticTensorPrices §9.4` (C01).
- Ownership against open pull requests: this round adds no construction. The ownership of §§2.2–2.3 is unchanged, and the overlap report lists no other open pull request that changes this roadmap.
- Two notes from round 2 still apply:
  - ArithmeticTensorPrices needs, at the port, a Layer 9 Dependencies sentence and a Downstream consumers entry for this roadmap.
  - GaussianModelsFromPlanarPrices should cite §9.4 and not add it again.
- The cached text of OAI26lib SeparatorSpec.lean comes from the repository's main branch, not from commit 25d68c0. I read `NameScheme.rooted` there. The manifest is unchanged.
