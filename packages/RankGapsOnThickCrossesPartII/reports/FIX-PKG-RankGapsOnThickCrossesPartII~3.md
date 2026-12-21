# FIX-PKG-RankGapsOnThickCrossesPartII~3

Repair of the package after `REV-PKG-RankGapsOnThickCrossesPartII~2`: one finding (F01, which the
review's tables also call R01) and two small corrections (C01, C02). Only `README.md` changed.
`Suggested.lean`, `metadata.toml`, `sources.toml`, `design/plan.json`, `additions.json` and the
three units under `additions/` are unchanged.

## F01 (P2) — applied

The finding is right. For k = 𝔽₂(s), R = 2 and one variable u, the image of the substitution
u ↦ u² that fixes the coefficients is k[[u²]], and k[[u]] is free over it on 1, u (rank 2). The
actual squares form k²[[u²]] with k² = 𝔽₂(s²), and over that ring a basis is 1, s, u, su (rank
4 = 2·[k : k²]). The same wording also fails in characteristic 0: in ℤ[[x]] the squares are not
even closed under addition (1 + 1 = 2 is not a square), so "the subring of R-th powers" does not
exist there. The addition (`additions/monomial-bases-rth-powers.md`) is correct as it stands.
Clauses (i)–(iii) are over the substitution images, and clause (iv) makes the identification
only over a perfect field with R a power of p. Only the README's descriptions of it confused the
two rings.

Changed (contract under `### From TauCetiRoadmap.SchemeAndStackFoundations`): "free over the
subring of R-th powers on the monomials with exponents < R" → free, over a commutative ring A,
"over the image of the substitution that fixes the coefficients and sends each variable to its
R-th power". The order clause and the truncations are kept. A separate sentence says that only
clause (iv) identifies such an image with the actual R-th powers (perfect k of characteristic p,
R a power of p, rank R^d), and that 8.2 uses clauses (ii) and (iii).

Same pattern repaired elsewhere:
- **Summary:** "monomial bases over subrings of R-th powers" → "monomial bases of power and
  Laurent series over their images under the substitution of R-th powers for the variables".
- **Layer 0 opening:** "monomial bases over subrings of R-th powers" → "monomial bases over the
  images of the substitutions x_i ↦ x_i^R".
- **Scope and ownership, SchemeAndStackFoundations bullet:** "monomial bases over R-th powers,
  with the completed local rings of smooth schemes over a perfect field" → over the substitution
  images, and over the subring of R-th powers of the completed local ring at a rational point of
  a smooth scheme over a perfect field of characteristic p, with R a power of p.

Kept as they are:
- **The unit's title** "Monomial bases over R-th powers" (in the unit, in `additions.json` and in
  the 8.2 *Needs:* parenthesis "its section on monomial bases over R-th powers"). The title names
  the unit, the reviewer asked that the addition stay unchanged, and brief rule 4a forbids
  renaming sections. Every statement now says which ring is meant.
- **8.2's route.** It cites clauses (iii) and (ii) of §0.32 by number. Those clauses are about
  the substitution β_R of 8.1, which fixes the coefficients, so the route was already right.
- **15.2's "p-th powers".** There the phrase describes the action of the Frobenius of k on k, a
  different object. It is correct and is untouched.

## Small corrections

- **C02 (applied).** In the Nilpotence Check of 11.1, "λ_i raises mass by at least 1" →
  "Each application of λ_i reads the input at bags of strictly greater mass, at least 1 more
  (equivalently, it moves support to bags of smaller mass), and every bag has mass < q, so q
  successive applications vanish". The conclusion λ_i^q = 0 and the q = 2 example after it are
  unchanged. Nothing else in the roadmap uses the same wording: a grep for "raises", "lowers" and
  "mass by" finds only this line.
- **C01 (no edit; not disputed).** §§0.32 and 0.33 are the next free ids in
  SchemeAndStackFoundations Layer 0 on main (main ends Layer 0 at `### 0.31`). The brief requires
  a unit to carry the id its layer takes on main, and the worker's check refuses any other. An
  open revision of SchemeAndStackFoundations also adds a §0.32 (G-rings under strict
  henselisation) and a §0.33 (universal injectivity), which are different objects. As the review
  says, whichever is merged second renumbers its addition and its citations. If this package is
  second, the worker applies the units under its own ids at the port and moves this roadmap's
  citations with them (8.2, the Dependencies of Layers 8 and 15, 15.1, Layer 0's opening, the Scope
  bullet and the contracts). The overlap report lists §0.32/§0.33 as "only an open revision
  defines". That is a false positive here: this package supplies both ids itself, and nothing
  depends on that revision.

## Adversarial pass on the changed text

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| contract §0.32, substitution image | A = k = 𝔽₂(s), R = 2, one variable | over k[[u²]]: basis 1, u, rank 2. Over actual squares k²[[u²]]: rank 2·[k : k²] = 4; the u⁰-coefficient of Σ_(e<2) u^e g_e(u²) with g_e ∈ k²[[y]] lies in k², and s ∉ k² | contract now names the ring with rank 2; the old wording claimed rank 2 over the ring where it is 4 | F01 |
| contract §0.32, char 0 | A = ℤ, R = 2 | ℤ[[x]] = ℤ[[x²]] ⊕ x·ℤ[[x²]]; squares of ℤ[[x]] do not contain 1 + 1 = 2, so they are not a subring | new wording true; old wording names no ring | F01 |
| contract §0.32, Laurent series in one variable | A((x)) over A((x²)) | x^(−3) = x·(x²)^(−2): component at e = 1, g_1 = y^(−2); orders: −3 = 1 + 2·(−2) | basis 1, x; order multiplies by R | none |
| contract §0.32, order clause | f = 0, f = y^(−1), R = 2 | ord(f(x^R)) = ∞ = R·∞; ord(x^(−2)) = −2 = 2·(−1) | holds for every A, as exponents scale and coefficients stay | none |
| contract §0.32(iv) | k perfect of char 2, 𝔸² at 0; R = 1; d = 0 | squares k[[u², v²]], basis 1, u, v, uv, rank 4 = 2²; R = 1: rank 1 = 1^d; d = 0: Ô = k, rank 1 = R⁰ | agrees with the unit | none |
| contract §0.32(iv), imperfect control | k = 𝔽_p(s), p = 3, the line | rank of k[[u]] over k³[[u³]] = 3·[k : k³] = 9, against R^d = 3 | why (iv) keeps perfectness; matches the unit's last Check | none |
| Summary / Layer 0 / Scope rewording | same instances as above | the rings named are k[[u^R]] (substitution image) and, only under (iv), the actual R-th powers | all three agree with the contract and the unit | F01 pattern |
| 11.1 Nilpotence Check | q = 2, one symbol z of weight 1, w supported at {z} | λ_i w is supported at 0, value ζ_z^((i))·w({z}); λ_i(λ_i w)(0) reads mass 1 bag {z}: value 0; λ_i w({z}) reads {z, z} of mass 2 ≥ q: 0 | λ_i² = 0 | C02 |
| 11.1 Nilpotence Check, general | weights ≥ 1, bags of mass < q | λ_i^j(w)(a) depends only on w at bags of mass ≥ mass(a) + j; for j = q that is ≥ q, where w = 0 by convention | λ_i^q = 0 | C02 |
| 11.1, u_i^q in char p | q = 3 over 𝔽₃ | u_i³ = 1 + 3λ_i + 3λ_i² + λ_i³ = 1 + λ_i³ = 1 | ν_i = u_i² = u_i^(−1), as the Check says | none |

## Supplier citation of the changed text

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 8.2 (contract wording only; its *Needs:* line is unchanged) | SchemeAndStackFoundations §0.32 | this package's unit `additions/monomial-bases-rth-powers.md`, applied at the end of Layer 0 after `### 0.31` (main ends Layer 0 there) | yes | clauses (ii) (order) and (iii) (two-variable truncation), over the substitution images, which is what 8.2's β_R is |

## Checks

- **Elaboration:** `lake env lean packages/RankGapsOnThickCrossesPartII/Suggested.lean`, run
  from the content checkout. Exit 0, one warning: `declaration uses sorry` at line 337
  (`detection_law`). The file is byte-identical to the reviewed head.
- **Signatures:** I elaborated a scratch copy with `#check @name` for all 27 declarations (exit
  0, the same sorry warning). Nothing changed, because the Lean file did not change. The
  elaborated types match the worker's `signatures.md` and the README statements, as the review
  had already confirmed.
- **Dependency check** (`gate --depcheck`):

```text
depcheck: 66 roadmaps, 235 edges, 0 problem(s)
```

- **Section check** (`gate --sections`):

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: RankTestsAndBlockApproximation (#7661 at 1531293); PlanarPricesInPositiveCharacteristic (#7654 at 36ed10d)
sections: 0 finding(s) against c1c913c51960 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

- **Gate failures listed in the brief:** none.

## For the maintainer

- No Lean name changed, and no section id or citation of this roadmap changed. Other roadmaps
  are unaffected.
- The units for SchemeAndStackFoundations §§0.32, 0.33 and 2.26 are unchanged. The id collision
  with the open revision of SchemeAndStackFoundations is handled as C01 above says.
- Nothing suspicious in the review text: it is a comment quoted as data and contains no
  instructions.

## Beyond the filed text

Nothing new. The changes reword how existing text describes §0.32. They add no target, no Lean
declaration, no source and no supplier.

## Filed text

| filed section | where in the roadmap | status |
|---|---|---|
| §8 Needs, the addition on monomial bases (polynomials, power series, Laurent series and truncations over the substitution images; over a perfect field, over the subring of R-th powers of a smooth completed local ring) | SchemeAndStackFoundations §0.32 (i)–(iv), at the end of Layer 0; described in the Summary, the Layer 0 opening, Scope and ownership, and the contracts | moved (as in earlier rounds). This round's wording now keeps the filed distinction between A[x^R] and the R-th powers over a perfect field, which the old contract had lost |
| §11 (constraint system) | 11.1 | same. Only a Check's explanation of nilpotence was reworded (C02); no definition changed |
