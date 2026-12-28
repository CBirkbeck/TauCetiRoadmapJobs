# Report: FIX-PKG-CrystalsAndSyntomicWindowsPartII~2

One review (REV-PKG-CrystalsAndSyntomicWindowsPartII): two findings (F01, F02, both P2), one small
correction (C01), no format notes. Both findings concern supplier addition units under `additions/`.
`README.md`, `Suggested.lean`, `metadata.toml`, `sources.toml`, `additions.json` and `design/plan.json`
are unchanged. The units keep their ids, titles and placement: GaussManinAndKatzPCurvature §2.5,
AbelianSchemesAndArithmeticModuli §A4.15 (untouched) and ReductiveGroupsPartII §RG2.3.11.

## F01 (P2) — applied

Verified. In the special case of `additions/lang-strictly-henselian.md` (ReductiveGroupsPartII
§RG2.3.11), "`q` a power of `p`" lets in `q = p⁰ = 1`. Then `Fr = id` and `df = dφ`. With `φ = id` on
`𝔾_a` over `𝔽̄_2`, `Φ = 1 − id = 0`, so `Φ` is not onto. For `r ≥ 1`, `Fr` raises local coordinates to
the `q`-th power, and `d(a^q) = q·a^(q−1)·da = 0`. So the claim "differential `0` because that of `Fr`
is" holds exactly when `r ≥ 1`.

Change: "`p = 0` in `R`, …, `q` a power of `p`" → "a prime `p` with `p = 0` in `R`, …, `q = p^r` with
`r ≥ 1`", and the reason the differential vanishes is now stated in a parenthesis. The first Check (`f = id`
on `𝔾_a`) now also says that this is the excluded case `r = 0` (`q = 1`, `Fr = id`, `φ = id`), with
`Φ = 0` over `𝔽̄_2`. This is the negative control the review asked for.

Pattern search: the README cites §RG2.3.11 only for `G = 𝔾_aⁿ`, `q = p`, in 2.4(5) and its route, in
Scope, in Downstream consumers and in its contract under `### From TauCetiRoadmap.ReductiveGroupsPartII`.
The docstring of `cartier_surjective` in `Suggested.lean` also cites only that case. None of these
places writes a general power of `p`, so none changes. The last sentence of the unit specialises to
`R = 𝔽̄_q` with the `q`-Frobenius of a model over the finite field `𝔽_q`. There `q ≥ 2` automatically
and `r ≥ 1` holds.

## F02 (P2) — applied

Verified. Take `R = 𝔽_2[ε]/(ε²)` and the unit `t = 1 + ε`. The subring of squares is `𝔽_2`, and `1, t` is
a basis of `R` over it: the change of basis from `1, ε` has determinant 1. But `0 = 0²·1 + 0²·t =
ε²·1 + 0²·t` has two expansions, and `1² = t² = 1`. So the explanatory "that is, `{t}` is a `p`-basis of
`R` over its subring `R^p`" in `additions/unit-p-basis-logarithmic-units.md` is weaker than the
unique-root hypothesis that comes before it.

Change: "that is, `{t}` is a `p`-basis of `R` over its subring `R^p` of `p`-th powers" → "equivalently,
`R` is reduced and `1, t, …, t^(p−1)` form a basis of `R` over its subring `R^p` of `p`-th powers". The
Route now opens with the proof of the equivalence. Reducedness, with `p = 0`, is injectivity of
`x ↦ x^p`, so coefficients in `R^p` have unique roots. In the other direction, uniqueness applied to
`x^p·1 = y^p·1` and to the expansions of `0` gives injectivity and linear independence. The single
`**Check.**` is now `**Checks.**`: the old Laurent-ring Check, plus the `𝔽_2[ε]/(ε²)` example as a
negative control. The hypothesis itself (unique root coefficients, as filed) is unchanged.

Pattern search: README 1.2(a) ("for exactly one `p`-tuple … so `R` is reduced"), 1.6 ("a basis of `R`
over itself along `Frob`"), the Summary, the §2.5 contract and `HasUnitPBasis` in `Suggested.lean` (the
bijectivity of `(c_i) ↦ Σ c_i^p t^i`) all use the strong form. None of them changes.

## C01 — applied

Verified against [Milne AG] v2.00, Prop. 27.54 and its proof, printed p. 487 (worker extraction of
`iAG200.pdf`, lines 20248–20261). The proof takes a closed orbit of the twisted action. It then shows that
the stabiliser of a point of that orbit is finite, using a power of the Steinberg endomorphism that is a
Frobenius, and concludes by dimension. It uses no open orbits. Change in the unit's route: "as in the proof
of *lang-theorem* ([Milne AG], …)" → "compare the twisted-orbit argument in the proof of *lang-theorem*
([Milne AG], Prop. 27.54 and its proof, v2.00 p. 487), which takes a closed orbit and shows instead that
the stabiliser of its points is finite". The locator is the one ReductiveGroupsPartII's README already
gives for *lang-theorem*.

## Adversarial pass on the changed text

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| RG2.3.11 special case, `q = p^r`, `r ≥ 1` | `r = 0`, `G = 𝔾_a`, `φ = id`, `R = 𝔽̄_2` | `Fr = id`, `df = 1`, `Φ = 0`, image `{0}` ≠ `R` | `r = 0` refutes, excluded | F01 |
| same | `r = 1`, `G = 𝔾_a`, `φ = id`, `R = 𝔽̄_p` | `f(x) = x^p`, `d(x^p) = 0`, `Φ(x) = x − x^p`; `X^p − X + y` separable, so a root exists for every `y` | onto | none |
| same | `r = 2`, `p = 2`, `G = 𝔾_m`, `φ = id`, `R = 𝔽̄_2` | `f(x) = x^4`, `d(x^4) = 4x³dx = 0`, `Φ(x) = x^(−3)`; every element of `𝔽̄_2^×` is a cube | onto | none |
| same, `G = 𝔾_aⁿ`, `q = p`, `R`-linear `L` | `n = 1`, `L = 0`; `L = id` | `Φ = id` (onto); `Φ(x) = x − x^p` (onto over a strictly henselian `R`: `X^p − X − y` has derivative `−1`) | as used by 2.4(5) | none |
| 2.5, equivalence of the two hypotheses | `𝔽_2[ε]/(ε²)`, `t = 1 + ε` | squares `= 𝔽_2`; `{1, t}` a basis (det 1); `(0,0)` and `(ε,0)` both give `0`; `1² = t² = 1` | weak form holds, strong fails: reducedness needed | F02 (Check added) |
| same | `𝔽_p[T, T⁻¹]`, `t = T` | reduced; `1, …, T^(p−1)` a basis over `𝔽_p[T^(±p)]`; unique roots, since Frobenius is injective | both forms hold | none |
| same | zero ring, `t = 0 = 1` | reduced; the tuple set is a singleton; every family is a basis of `0` over `0` | both forms hold | none |
| same | `𝔽_p`, `t = 1`, `p ≥ 2` | `1 = t`, so `1, t` are dependent over `𝔽_p`; `1 = 1^p·1 + 0 = 0 + 1^p·t` are two expansions | both forms fail | none |
| same | `𝔽_p(T)`, `t = T` | a field, hence reduced; `[𝔽_p(T) : 𝔽_p(T^p)] = p` with basis `1, …, T^(p−1)` | both forms hold | none |
| C01 wording | Milne AG Prop. 27.54, proof | closed orbit `O_x`; stabiliser finite, since `f^(mm′) = F^(mm′)` has finitely many fixed points; `dim O_x = dim G` | the source does not use the open-orbit step; the unit proves it itself (every orbit map is formally étale, because `f` kills the kernel of reduction) | C01 |

## Checks

- `lake env lean packages/CrystalsAndSyntomicWindowsPartII/Suggested.lean` from the content checkout
  (main c59372da): exit 0, exactly three warnings `declaration uses 'sorry'` (lines 82, 90, 100), no other
  message. `Suggested.lean` was not changed, so the elaborated signatures of `signatures.md` stand (7
  declarations, no lost binder). No `#check @name` pass was needed.
- Dependency check:

  ```text
  depcheck: 178 roadmaps, 1063 edges, 0 problem(s)
  ```

- Section check:

  ```text
  sections: 0 finding(s) against c59372da15fe (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
  ```

- Addition ids at main c59372da: GaussManinAndKatzPCurvature Layer 2 still ends at `### 2.4`,
  AbelianSchemesAndArithmeticModuli Layer A4 at `### A4.14`, and ReductiveGroupsPartII Layer RG2.3 at
  RG2.3.10. `roadmaps grep '### RG2\.3\.11|### A4\.15'` finds nothing on main or in any open roadmap pull
  request. No other board package's `additions.json` adds to these layers. The units still carry no record
  line, no gap wording and no HTML comment. The `.md` units are the only addition files changed. Their
  needs lines are unchanged: §2.2, PCurvature §§0.3, 1.4 and 2.3 for §2.5, and RG2.3.7 for §RG2.3.11.

Gate failures listed in the brief: none.

## For the maintainer

- No Lean name or README id changed. CrystalsAndSyntomicWindowsPartVI cites ReductiveGroupsPartII
  §RG2.3.11 only for `𝔾_aⁿ` with `q = p`, which is unaffected.
- The reviewer's question on AbelianSchemesAndArithmeticModuli §A2.12 asked for no change and none was
  made. As before, the §A4.15 unit's needs line cites "Layer A2", not the id A2.12, so it reads on main.
  The README's prose (Conventions, Scope, contracts) names §A2.12, the id AbelianDualityAndLifting's
  package gives to its biextension addition.

## Beyond the filed text

The equivalence "unique root coefficients ⇔ `R` reduced and `1, t, …, t^(p−1)` a basis over `R^p`",
with its proof in the route of GaussManinAndKatzPCurvature §2.5. The `𝔽_2[ε]/(ε²)` Check of that unit.
In ReductiveGroupsPartII §RG2.3.11: the reason `d(Fr) = 0`, and the `r = 0` sentence of its first Check.

## Doubts about the filed text

None. The filed Addition 3's "`q` a power of `p`" was false for `q = 1`. It is corrected below under
F01, not kept as a doubt.

## Filed text

| filed section | where | status |
|---|---|---|
| Addition 1 (units over a ring with a `p`-basis) | `additions/unit-p-basis-logarithmic-units.md`, GaussManinAndKatzPCurvature §2.5 | reworded: the filed hypothesis (unique `(c_0, …, c_(p−1))`) is unchanged. The package's added explanatory clause is corrected (F02), and it was not filed text. |
| Addition 3 (relative Lang) | `additions/lang-strictly-henselian.md`, ReductiveGroupsPartII §RG2.3.11 | corrected: F01. Filed "`q` a power of `p`" → "`q = p^r` with `r ≥ 1`". The general statement, the `𝔾_aⁿ`, `q = p` case and the `𝔽̄_q` case are as filed. |
