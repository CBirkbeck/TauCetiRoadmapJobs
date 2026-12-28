# FIX-PKG-AbelianDualityAndLifting~3

This round repairs the findings of `REV-PKG-AbelianDualityAndLifting~2`: two findings, F01 and F02 (the review's
tables also call them R01 and R02), and one small correction, C01. Only
`packages/AbelianDualityAndLifting/README.md` changed. `Suggested.lean`, `metadata.toml`, `sources.toml`,
`design/plan.json`, `additions.json` and the units under `additions/` are unchanged.

## F01 (P2) — applied

The review is right. For `A = D = S` the row extension of `B^t` at `y = 0` is an extension of `A = S` by `𝔾_m`.
Its sequence `𝔾_m → E → S` makes `E ≅ 𝔾_m`, which is not `0`: over `S = Spec 𝔽₃`, `𝔾_m(𝔽₃) = {1, 2}`.

Old (Check of §3.6): "`A = D = S`: every group is `0`."
New: `A[n]`, `D[n]`, the characters of `A[n]` and the points `y`, `z` are `0`. Every row extension is `𝔾_m`, not
`0` (two rational points over `Spec 𝔽₃`). Its unit section is the only homomorphism from `A` or `A[n]`. So
(divide) holds with `z = 0`, and (realize) with `y = 0` and `s` the unit section.

This is the review's replacement. It also gives the values the two criteria take and the `𝔽₃` count that rules
out the wrong reading.

Pattern search for dimension-zero and trivial-group Checks in the README and the eight units:

- §1.1, *Zero group*: `Tan(S, s) = 0`, and the biadditive pairings of `S` with `H` are `0`. Both are true, since
  `S` is the trivial group and `P(0, y) = 0`.
- §3.6, *The trivial biextension*: its rows are `𝔾_m × Y`, which is correct.
- §3.7 Checks and §A1.10: `U = S` for `A = D = S`. True: the zero map `S → S` is an isomorphism.
- §A7.10: for `n = ±1`, `A[n] = 0` and both sides of (1) are `0`. True, since `Hom(0, 𝔾_m) = 0 = A^∨[±1]`.
- §A2.12: its rows are `𝔾_m × Y`, which is correct.

No other Check calls a `𝔾_m`-extension zero.

## F02 (P2) — applied

The review is right. On main, JacobianChallenge §E.7 states the étaleness equivalence for positive-dimensional
`A` only (`multiplication_etale_iff`). For `A = Spec 𝔽_p` and `n = p`, `[p] = id` is étale of degree
`p^0 = 1`, although `(p : 𝔽_p) = 0`.

Old (`## Exact supplier contracts`, From JacobianChallenge): "…of degree `|n|^(2g)`, étale iff `n` is nonzero in
the field".
New: "…of degree `|n|^(2g)`, and, for `g > 0`, étale iff `n` is nonzero in the field".

Pattern: the README's other uses of étale multiplication are §2.3 (étale multiplication), its route, its Checks,
the scope section and §5.6. All of them state only the direction "`n` invertible ⇒ `[n]` étale". That direction
holds in dimension `0` as well, so none needed a change.

## Other small corrections

- C01, applied. Old, in the paragraph of §3.5 on the Lean signatures: "`V` with `F ∘ V`, in Lean `F ≫ V`". New:
  "`V` with `V ∘ F`, in Lean `F ≫ V`". Here `F : D → D^(pⁿ)` and `V : D^(pⁿ) → D`, so `F ≫ V` (first `F`, then
  `V`) is the endomorphism `V ∘ F` of `D`. The docstrings of `exists_verschiebung_adjunction` and
  `exists_verschiebung_isogeny` already write `V ∘ F = pⁿ`.
  Pattern: every other `V ∘ F` and `F ∘ V` in the README and in §6.19 names the correct endomorphism: lines of
  §§2.3 and 3.5 and its Checks, and the ShimuraCompactifications and HodgeTateAndCanonicalSubgroups contracts.

## Adversarial pass on the changed statements

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §3.6 Check, `A = D = S` | `S = Spec 𝔽₃`, `n = 2`; `S = Spec 𝔽₃`, `n = 3`; `S = ∅` | `A[n] = D[n] = S`, so `Hom(A[n], 𝔾_m) = {1}`. Row `E ≅ 𝔾_m`, `#E(𝔽₃) = 2 ≠ 1 = #0(𝔽₃)`. Homomorphisms `S → E` give the unit only. (divide): `y = 0`, `z = 0`, `nz = 0 = y`. (realize): `c = 1`, `y = 0`, `s = 1`, `s|_(A[n]) = 1 = c`. For `n = 3 = p` the values are the same, since `A[3] = S` scheme-theoretically. For `S = ∅` every set is a singleton and both criteria are trivially true | true; the old Check was false on the row | F01 |
| §3.6 Check, the trivial biextension (same object, recomputed) | `A = D = S`, `L = O`, `l = r = 0` | Row `𝔾_m × S = 𝔾_m`, which agrees with the new Check. The class `0` on `S ×_S S`: `(S, S, 0)` is a dual pair (§1.1 *Zero group*) | consistent | none |
| JacobianChallenge §E.7 contract | `A = Spec 𝔽_p`, `n = p`; `E` an elliptic curve over `𝔽_p`, `n = p`; `E` over `ℚ`, `n = 2` | `g = 0`: `[p] = id`, degree `p^0 = 1`, étale, while `p = 0` in `𝔽_p`, so the old iff fails. `g = 1`, `n = p`: `d[p] = p = 0`, degree `p²`, not étale, and the iff holds. `g = 1` over `ℚ`, `n = 2`: `2 ≠ 0`, `[2]` étale of degree `4`, and the iff holds | the iff needs `g > 0`; the degree `|n|^(2g)` holds for every `g` (`1 = p^0`) | F02 |
| §3.5, the Lean convention `F ≫ V` | `𝔾_m` over `𝔽_p`, `n = 1`; `n = 0` | `F = (z ↦ z^p) : 𝔾_m → 𝔾_m^(p)`, `V = 1`, `F ≫ V = V ∘ F = (z ↦ z^p) = [p]` on the source `D`. `F ∘ V` is an endomorphism of the twist, also `[p]` there. For `n = 0`: `F = c⁻¹`, `V = c`, `V ∘ F = 1 = [p⁰]` | notation only, as the review says | C01 |

## Supplier citations

No `*Needs:*` line changed. One supplier contract was corrected, F02, checked against JacobianChallenge on main.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.3 | JacobianChallenge §E.7 | yes, main (`### E.7 Multiplication and characteristic p`) | yes: `[n]` finite locally free and surjective of degree `|n|^(2 dim A)` for `n ≠ 0`. For `dim A > 0`, étale exactly when `(n : k) ≠ 0` | §2.3 uses only "`n` invertible ⇒ étale" over a field, which holds in every dimension; the contract summary now carries `g > 0` (F02) |

## Checks

- **Elaboration.** Ran `lake env lean packages/AbelianDualityAndLifting/Suggested.lean` from the content checkout.
  Exit 0. The output is eight warnings `declaration uses 'sorry'` (lines 98, 117, 124, 135, 147, 164, 183, 206) and
  nothing else.
  `Suggested.lean` did not change in this round. Its elaborated signatures (the worker's `signatures.md`) were
  compared again with the one paragraph of the README that changed near a Lean name, the §3.5 signatures
  paragraph. Both §3.5 theorems state `iterateRelativeFrobeniusCommGrpHom … ≫ V = (p ^ n : ℕ) • 𝟙`, which is
  `V ∘ F = [pⁿ]` on the source, as the README now says. No binder changed.
- **Dependency check** (`gate --depcheck … --movable`):

  ```
  depcheck: 178 roadmaps, 1063 edges, 0 problem(s)
  ```

  There is no UPWARD, CYCLE or `moved:` line.
- **Check of the needs of sections** (`gate --sections`):

  ```
  sections: citations of roadmaps not on main read against the head of the open pull request that adds each: DivisorClassesOnSurfacesOverFiniteFieldsPartII (#8589 at b7db0ce); DivisorClassesOnSurfacesOverFiniteFields (#8015 at a9f7fc6)
  sections: 0 finding(s) against eff9ee24a0a8 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
  ```

## For the maintainer

- No name that other roadmaps cite has changed. No unit, id or Lean declaration changed.
- The filed text (§6, Check) has the same false sentence, "`A = D = Spec k`: every group is `0`". The README
  carries the corrected Check, as recorded below.

## Filed text

| filed section | where in the roadmap | status |
|---|---|---|
| §6, Check "`A = D = Spec k`: every group is `0`" | §3.6, Checks | corrected: F01. Filed: "every group is `0`". New: the kernels, characters and points are `0`, and every row extension is `𝔾_m` with only its unit section as homomorphism from `A` or `A[n]`. The statements (a)–(e) of §6 are unchanged |
| §5 | §3.5 | same. Only the notation of the paragraph on the Lean signatures changed (`V ∘ F`, C01) |
| §3 (needs: JacobianChallenge §E.7) | §2.3; From JacobianChallenge | same citation. Only the contract's paraphrase of §E.7 gains its hypothesis `g > 0` (F02) |

## Beyond the filed text

The new §3.6 Check also gives the values of (divide) and (realize) at `A = D = S`, and the `𝔽₃` point count that
separates `𝔾_m` from `0`.
