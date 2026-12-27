Triage (claude) of REPORT-QuantumEnvelopingAlgebras~2 at 6bce0bb
Verdict: confirmed

## Evidence

What the roadmap asserts. The anchor is unchanged on main, in
`TauCetiRoadmap/QuantumEnvelopingAlgebras/README.md` §7.2, Checks, first item (README line 1235):
on selected weights `S(Eᵢ^(Lm)) = (−1)^(Lm)ζᵢ^(Lm(Lm−1))Kᵢ^(−Lm)Eᵢ^(Lm)` acts as `(−1)^mEᵢ^(Lm)`,
"because `L` is odd and `ζ^L = 1`; at even order the sign would differ". Layer 7 works with `L` odd
and nondivisible and `ζ` of order `L` (§7.1, through §5.2), so the first clause is the statement
the layer uses and the second is a remark about what lies outside it. `Suggested.lean` pins only
`exists_antipode`; nothing there depends on the anchor, so only the README wording is at issue.

What "even order" means in this roadmap. The Conventions (README lines 88–91) and §5.1 (line 873)
fix `L` as the order of `ζ²`, and say that `ζ` then has order `L` or `2L`, the even order being
`2L`. §5.2's last check (line 951) uses "at even order" in exactly this sense ("with `ζ^L = −1`").
So the remark, read with the roadmap's own conventions, says: for `ζ` of even order, with `L` the
order of `ζ²`, the sign with which `S(Eᵢ^(Lm))` acts on selected weights is not `(−1)^m`.

Computation (done by hand here, not taken from the report). Let `ζ²` have order `L ≥ 1`,
`ℓ = ℓᵢ = L/gcd(L, dᵢ)`, `r = ℓm`, and let `x` have weight `ν` with `⟨ν, hᵢ⟩ = ℓc`
(`c = ⟨ν, hᵢ*⟩`). By §1.2, `S(Eᵢ^(r)) = (−1)^r ζᵢ^(r(r−1)) Kᵢ^(−r)Eᵢ^(r)`.

- Coefficient. `ξ = ζᵢ²` has order exactly `ℓ`, and `ζᵢ^(r(r−1)) = ξ^(ℓm(ℓm−1)/2)`. If `ℓ` is odd,
  `m(ℓm−1)` is even, the exponent is a multiple of `ℓ`, the power is `1`, and `(−1)^(ℓm) = (−1)^m`.
  If `ℓ` is even, `ξ^(ℓ/2) = −1`, the exponent is `(ℓ/2)·m(ℓm−1)` with `ℓm−1` odd, the power is
  `(−1)^m`, and `(−1)^(ℓm) = 1`. In both cases `(−1)^r ζᵢ^(r(r−1)) = (−1)^m`.
- Cartan part. `Eᵢ^(r)x` has weight `ν + rαᵢ`, on which `Kᵢ^(−r)` acts by
  `ζᵢ^(−r(ℓc + 2r)) = (ζ^(dᵢℓ²))^(−mc) · (ζᵢ²)^(−ℓ²m²) = (ζᵢ*)^(−mc) = (ζᵢ*)^(mc)`, with
  `ζᵢ* = ζ^(dᵢℓᵢ²)`, whose square is `(ζᵢ²)^(ℓ²) = 1` (§5.1 already records `ζᵢ* ∈ {1, −1}`).

So `S(Eᵢ^(ℓᵢm))` acts on weight `ν ∈ X*` as `(−1)^m (ζᵢ*)^(m⟨ν, hᵢ*⟩) Eᵢ^(ℓᵢm)`, for every `L ≥ 1`.
Specializing to nondivisible `L` (`ℓᵢ = L`, weight `Lν`):

- `ζ` of odd order `L`: `ζᵢ* = 1`, sign `(−1)^m`. The first clause of the anchor is right.
- `L` even (then `ζ` has order `2L`, `ζ^L = −1`, and every `dᵢ` is odd): `ζᵢ* = (−1)^(dᵢL) = 1`,
  sign `(−1)^m`. The sign does not differ. Smallest instance, checked separately: `A₁`, `ζ = i`,
  `L = 2`, `m = 1`: `S(E^(2)) = ζ²K^(−2)E^(2) = −K^(−2)E^(2)`, and `K^(−2)` acts on the target
  weight (pairing `2c + 4`) by `ζ^(−2(2c+4)) = (−1)^(2c+4) = 1`; so `S(E^(2))` acts as `−E^(2)`.
  §5.3's check "Simply-laced normalized data at every even `L`: … `ζᵢ* = ζ^(L²) = 1`" (README line
  1046) already records the value of `ζᵢ*` that gives this.
- `ζ` of order `2L` with `L` odd: `ζᵢ* = (−1)^(dᵢ)`, sign `(−1)^(m(1 + dᵢ⟨ν, hᵢ⟩))` on the weight
  `Lν`. It differs from `(−1)^m` exactly when `dᵢ`, `m` and `⟨ν, hᵢ⟩` are all odd.

Hence "at even order the sign would differ" is false as a general statement under the roadmap's
conventions: it fails for every `ζ` of order divisible by `4` (`L` even), and for order `2L` with
`L` odd it holds only on some weights and only for odd `dᵢ`. The only reading under which the
clause is literally true is the one that abandons the convention and lets `L` be an even order of
`ζ` itself with `ζ^L = 1` (then the displayed formula gives sign `1`); the roadmap does not use
`L` that way anywhere else, and in that reading the selected weights `Lν` are not those of the
contraction for `ζ` (whose `ℓᵢ` come from the order `L/2` of `ζ²`). The remark is a side comment in
a check; no numbered statement of Layer 7 and no target depends on it, and the layer's own
statements (odd nondivisible `L`) are unaffected.

Declarations read, as data, at the merge commit `df2be014a5dc` of the linked pull request (they
are newer than the pin, which has no `antipode_dividedE_mul_smul`), in
`TauCeti/QuantumGroups/Frobenius/Antipode.lean`:
`SatisfiesWeightLaws.antipode_dividedE_mul_smul` and `…antipode_dividedF_mul_smul` assume
`0 < L`, `IsPrimitiveRoot (laurentParameter k ^ 2) L`, weight laws on `M`, and `x` of weight `ν` in
`D.modifiedWeightLattice L`, and conclude that the antipode of `Eᵢ^(ℓᵢn)` (resp. `Fᵢ^(ℓᵢn)`) acts
on `x` as `(−1)^n (ζ^(dᵢ*))^(⟨ν, hᵢ*⟩ n)` times `Eᵢ^(ℓᵢn)` (resp. `Fᵢ^(ℓᵢn)`), with `dᵢ*` the
symmetrizer of the modified datum. This is the formula derived above; the statement has no parity
hypothesis on `L`. I read the statements and the proof outline; I did not elaborate the file.

Taken from the reporter: only the pointer to the anchor and to the two declarations. The
`A₁`, `ζ = i` example and the three cases were recomputed here. The reporter's citations
(GrosKaneda2013 §6, Lusztig1993 Chapter 35) were not needed and were not re-read for this verdict.

## Correction

`TauCetiRoadmap/QuantumEnvelopingAlgebras/README.md`, Layer 7, §7.2, Checks, first item: keep the
check and its first clause, and restate the closing remark. The item should say:

- On selected weights `S(Eᵢ^(Lm)) = (−1)^(Lm)ζᵢ^(Lm(Lm−1))Kᵢ^(−Lm)Eᵢ^(Lm)` acts as `(−1)^mEᵢ^(Lm)`,
  because `L` is odd and `ζ^L = 1`. In general, for `ζ²` of order `L ≥ 1`, `S(Eᵢ^(ℓᵢm))` and
  `S(Fᵢ^(ℓᵢm))` act on a weight `ν ∈ X*` as `(−1)^m (ζᵢ*)^(m⟨ν, hᵢ*⟩)` times `Eᵢ^(ℓᵢm)`,
  `Fᵢ^(ℓᵢm)`, with `ζᵢ* = ζ^(dᵢℓᵢ²) ∈ {1, −1}` of §5.1; so the sign is still `(−1)^m` for even
  nondivisible `L`, and it changes, to `(−1)^(m(1 + ⟨ν, hᵢ⟩))` on the weight `Lν`, only for `ζ` of
  order `2L` with `L` odd nondivisible and `dᵢ` odd.

A shorter form with the same content is acceptable: replace "at even order the sign would differ"
by "for `ζ` of order `2L` with `L` odd the sign can differ (by `(ζᵢ*)^(m⟨ν, hᵢ*⟩)`), and for even
`L` it does not". No other item changes: §7.1, the statements and bullets of §7.2, the Targets and
`TauCetiRoadmap/QuantumEnvelopingAlgebras/Suggested.lean` stay as they are.
