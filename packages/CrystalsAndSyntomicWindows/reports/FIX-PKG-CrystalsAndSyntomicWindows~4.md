# FIX-PKG-CrystalsAndSyntomicWindows~4

This round answers one review, REV-PKG-CrystalsAndSyntomicWindows~3 (verdict needs_changes). It has one
finding (F01, which its adversarial and citation tables also call R01) and one small correction (C01).
Its scope warning and its "For the human reviewers" section list no finding, and nothing was changed
for them.

Only `packages/CrystalsAndSyntomicWindows/README.md` changed. `Suggested.lean`, `metadata.toml`,
`sources.toml`, `design/plan.json`, `additions.json` and `additions/jouanolou-device.md` are unchanged.

## F01 (P2) — applied

1.1(b), old: "Prove: a coefficient map … induces injective (onto) maps …; `ι_0`, `ι_∞` are injective;
and the maps of (a) commute …. Route T1 as written."

New: "The end maps `ι_0`, `ι_∞` are injective over every ring by NeronModelsAndHeights §1.1(a), hence
so are the maps `k[T, T⁻¹] → ℓ` of (a)." The Prove sentence keeps two claims: injective/onto coefficient
maps, and the commutation clause. Its route now credits the square of NeronModelsAndHeights §1.1(a).

The *Needs:* line of 1.1(b) now names what is used: the end maps, their injectivity and their square
with coefficient maps.

Evidence. `packages/NeronModelsAndHeights/design/README.md`, §1.1(a), defines `ι_e : R[T, T⁻¹] → R((T))`
for every ring `R`. Its first bullet gives injectivity by reversing the index twice
(`sgn(e)·(sgn(e)·i) = i`). Its second bullet gives the square with coefficientwise maps and their
functoriality. NeronModelsAndHeights is earlier in the merge order. The finding is right.

What stays a target here, and why. The specialisations NeronModelsAndHeights does not state:
- the corestriction into the returning subfield `ℓ`;
- the map `𝔽_p((T)) → ℓ`;
- the injective/onto clause, which NeronModelsAndHeights does not state: it treats only identities,
  composites and isomorphisms.

The route now reads: the square for the coefficient maps `𝔽_p → k`, `a` and `φ`, plus compatibility
with composites (`a` is the identity on `𝔽_p`), read inside `ℓ ⊂ k((T))`.

Pattern. I searched the README for every `ι_`, "end map", "commute" and NeronModelsAndHeights.
- 1.1(a) already cites NeronModelsAndHeights §1.1(a) for the end maps over any ring.
- Two sentences now name injectivity and the square as NeronModelsAndHeights':
  - the NeronModelsAndHeights bullet of `## Scope and ownership`;
  - the `### From TauCetiRoadmap.NeronModelsAndHeights` contract.
- 1.1(h) states its commutation laws on the completions `G_c → L_f` over `W`, which NeronModelsAndHeights
  does not have. Its route checks them on `c T^i`. This is no restatement, so it is unchanged.
- The second clause of 1.1(k)(ii) concerns tails of order `j > 0`, not injectivity. It is unchanged.
- No Check claimed end-map injectivity.

## Other small corrections

- C01 (SchemeAndStackFoundations §4.27 has two adders): this is a remark, and no edit was made. Main
  (a74223d) still ends Layer 4 with `### 4.26 Ideal sheaves monomial along a strict normal crossings
  support`. Layer 4 mentions "4.28" only after de Jong's name, and "§§4.22–4.28" only after
  "de Jong,". So 4.27 is still the next free id.
  - Other adders of 4.27: pull request 7915 and the board packages listed in the overlap report.
  - Whichever merges second renumbers its addition and its citations.

## Checks

- `lake env lean packages/CrystalsAndSyntomicWindows/Suggested.lean`, run from the content checkout,
  exited 0. Its only output: `Suggested.lean:58:8: warning: declaration uses 'sorry'`. The file is
  unchanged.
- `#check @…` for `boxIdeal`, `BoxAlgebra` and `exists_basis_boxMonomials`, in one scratch copy
  elaborated once.
  - All three keep `[CommRing R]` and `[Fintype I]`.
  - The theorem keeps `1 < p`, an arbitrary `a : I → I → R` and the basis indexed by `I → Fin p`, as in
    1.5.
  - Nothing changed.
- Dependency check (`gate --depcheck … --movable`): `depcheck: 161 roadmaps, 1041 edges, 0 problem(s)`.
  There is no UPWARD, CYCLE or moved line.
- Section check (`gate --sections`):
  `sections: citations of roadmaps not on main read against the head of the open pull request that adds each: DivisorClassesOnSurfacesOverFiniteFieldsPartII (#8589 at b7db0ce)`
  and
  `sections: 0 finding(s) against a74223d1fb64 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`.
- `roadmaps resolve` gives two leads, AbelianDualityAndLiftingPartII (line 58) and
  AbelianDualityAndLifting (line 73). Both are board-only suppliers whose designs carry the cited ids.
  Lean names found nowhere: none.

## Adversarial pass (changed statements)

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 1.1(b), injectivity of `ι_∞` (now cited) | `R = k`, `x = Σ a_i T^i` | coefficient of `T^(−i)` in `ι_∞(x)` is `a_i`; image `0` forces every `a_i = 0` | injective; corestriction to `ℓ` injective as `ℓ ⊂ k((T))` | F01 |
| 1.1(b), injectivity at the zero ring | `R = 0` | both sides `0`; `0 → 0` injective | the cited "every ring" includes it | none |
| 1.1(b), `ι_∞` with the inclusion from `𝔽_p` | `ℤ → 𝔽_3`, `z = 2T − T⁻¹` (the supplier's square at another coefficient map) | `ι_∞` then reduce: `2T⁻¹ − T ↦ 2T⁻¹ + 2T`; reduce then `ι_∞`: `2T + 2T⁻¹ ↦ 2T⁻¹ + 2T` | equal | none |
| 1.1(b), `ι_∞` with `a` | `p = 2`, `α ∈ 𝔽_4 ∖ 𝔽_2`, `α² = α + 1`, `x = αT + T⁻¹` | `ι_∞(a x) = ι_∞((α+1)T + T⁻¹) = (α+1)T⁻¹ + T`; `a(ι_∞ x) = a(αT⁻¹ + T) = (α+1)T⁻¹ + T` | equal | none |
| 1.1(b), inclusion with `a` | `p = 3`, `T + 2 ∈ 𝔽_3[T, T⁻¹]` | `a(T + 2) = T + 2³ = T + 2` in `k[T, T⁻¹]` | `a` fixes the image | none |
| 1.1(b), wrong variant: `ι_∞ = ι_0` | `T` at `∞` | `ι_0(T) = T` versus `ι_∞(T) = T⁻¹`; the supplier's coefficient rule picks `T⁻¹` | the cited end map is the reversed one | none |
| 1.1(b), coefficient maps (kept) | `𝔽_p → k` injective; `ℤ → 𝔽_p` onto | `Σ c_i T^i ↦ Σ c_i T^i` is `0` only if every `c_i = 0`; lift `Σ c̄_i T^i` coefficientwise with `0 ↦ 0`, support bounded below | both claims hold for series and polynomials | none |

## Citations of the changed sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1(b) | NeronModelsAndHeights §1.1(a) (named on the *Needs:* line, signed in the Dependencies of Layer 1) | board design `packages/NeronModelsAndHeights/design/README.md`, §1.1(a) | yes: `ι_e` over every ring, injective; square with coefficientwise maps; identities and composites | not on main; the Dependencies line "1.1(a) and 1.1(b) use NeronModelsAndHeights §1.1 (clause (a))" is unchanged |

## For the maintainer

- No Lean name changed, and no id of this roadmap changed.
- 1.1(b) now relies on NeronModelsAndHeights §1.1(a) for injectivity and the coefficient-map square, not
  only for the end maps. If the NeronModelsAndHeights package moves these bullets, the citations in
  1.1(b), Scope and ownership and the supplier contract follow them.
- Ownership against open pull requests was checked only for this object. I read the NeronModelsAndHeights
  design that the review named, and no other open roadmap was searched again.

## Beyond the filed text

Nothing beyond the filed text was added. The route sentence of 1.1(b) names the supplier's square.

## Filed text

| filed section | where in the roadmap | status |
|---|---|---|
| §1(b), clause "ι_0, ι_∞ are injective" | 1.1(b) | cited: NeronModelsAndHeights §1.1(a). The supplier states injectivity of `ι_e : R[T, T⁻¹] → R((T))` for every ring `R`. The filed clause is for `R = k` with values in `ℓ`, which follows because `ℓ` is a subring of `k((T))`. |
| §1(b), the other clauses (principal ideal domain, injective/onto coefficient maps, commutation) | 1.1(b) | same. The commutation route now credits the square of NeronModelsAndHeights §1.1(a). |
