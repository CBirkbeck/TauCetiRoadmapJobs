# Review of RightEquivalenceOfFormalPowerSeries (pull request #4675 at f078015)
**Verdict:** needs changes

**Summary.** Changes are needed, but only to how the README states its dependencies: I found no false statement, and every statement, Check and worked example I recomputed holds, including the identities (D1) and (D2) and the characteristic-3 counterexample of 3.4. The two findings are that the binary-cubic identities (D1) and (D2), which the routes of 3.4, 3.5 and 4.3 use, are cited on `*Needs:*` lines by a label no heading carries, and that the supplier sections of FormalLagrangeInversion are cited as bare `3.1` and `3.2`, which are also section numbers of this roadmap. There are six small corrections and one format note, none blocking; three points are left for the human reviewers (a preprint as the source of three targets, four targets without a source, an outside formalisation not compared).

## R01 (P2) — The identities (D1) and (D2) are prerequisites of 3.4, 3.5 and 4.3 but are not a section, so their `*Needs:*` lines cite something that cannot be resolved

The `*Needs:*` lines of 3.4 ("2.1; identity (D2)", line 423), 3.5 ("identity (D1)", line 457) and 4.3 ("identity (D2)", line 565) point at two labelled bullets of the Conventions (lines 74–81). The work is scheduled section by section from these lines, and a label that no heading carries resolves to nothing: the three sections are read as depending on a section that does not exist. The identities are also real work for an implementer (the `6 × 5` minors of (D2) carry the whole proof of 3.4 in characteristic 2), yet they have no target, no `*Needs:*` line of their own and no place in the build order.

The identities themselves are correct. I recomputed them as exact polynomial identities over `ℤ`: `discr(C ∘ L) − (det L)^6 discr(C) = 0`; the `4 × 4` determinant plus `3 discr P` is `0`; and the six `5 × 5` minors, from the last row omitted to the first, minus `discr P` times `−3c, 6b, −9a, −9d, 6c, −3b`, are each `0`.

The smallest change: state (D1) and (D2) in a numbered section of their own (for instance a new last section of Layer 1, needing nothing beyond Mathlib's `Cubic.discr`), and cite that section by its number in the `*Needs:*` lines of 3.4, 3.5 and 4.3. The Conventions can keep the definitions of `cubicForm` and `cubicPart`.

## R02 (P2) — The supplier sections of FormalLagrangeInversion are cited as bare `3.1` and `3.2`, which are section numbers of this roadmap too

The `*Needs:*` line of 1.2 reads "FormalLagrangeInversion 3.1 (…) and 3.2 (…)" (lines 136–137), and the Dependencies of Layer 1 read "FormalLagrangeInversion 3.1 and 3.2" (line 244). This roadmap has its own sections 3.1 and 3.2. The repository's tools read an id without a section sign after a bare roadmap name as possibly this roadmap's own and then drop it or take it as internal; here that either loses the one supplier edge the roadmap has, or makes 1.2 depend on the splitting lemma 3.2, which itself needs 1.2. Nothing shows the loss, and the merge order is built from these lines.

The cited sections exist on main and state what is used (table under "Verified sound"). The smallest change: write `FormalLagrangeInversion §§3.1 and 3.2` in both places (the declaration names can stay in the parentheses after it).

## C01 — The route of 4.3 uses a step proved inside the route of 4.2, and 4.3 does not list 4.2

Step (i) of 4.3 (line 552) says "As in 4.2 … `μ(f) = dim B/J_B(R)`". That is step (ii) of the route of 4.2 (lines 527–532): the Milnor number of a split sum `q + R` equals the Milnor number of `R` in the remaining variables. It is a statement in its own right, used by two targets, and the `*Needs:*` line of 4.3 lists neither 4.2 nor a section stating it, so an implementer of 4.3 finds no target to cite. Stating it as its own section (hypotheses: `char K ≠ 2`, `aᵢ ≠ 0`, `R` free of `S`) and citing it from 4.2 and 4.3 would settle it; adding 4.2 to the `*Needs:*` line of 4.3 would not, since 4.3 does not use the statement of 4.2.

## C02 — The hypothesis `f ∈ 𝔪²` of 4.1 is not used

The route of 4.1 uses only that `𝔪 ⊆ span_K(gᵢ) + J(f)` and `G(x, 0) = f`; nowhere does it use `f ∈ 𝔪²`, and the statement holds for every `f` (for `f = x`, `J(f)` is the unit ideal, `κ` may be empty, and the route gives `Φ(G) = x + α(t)`). The source has the hypothesis (Greuel, Theorem 2.4), so keeping it is defensible; if it is kept, one clause saying that it is the source's and is not needed by the route would tell an implementer not to look for its use. The Lean statement carries it as `hf`.

## C03 — The real normal forms of the Summary are stated in no target

The Summary's last headline says that over `ℝ` the cubic is `x³ − 3xy²` for positive and `x³ + y³` for negative discriminant. In 4.3 this appears only as the last sentence of the route (lines 562–563), not in the statement, and the Lean statement of 4.3 does not have it. It does follow from 4.3, 3.5 and 1.6, and the sign is well defined by (D1). Adding the sentence to the statement of 4.3 (for `K = ℝ`, `P` can be taken to be one of the two models, according to the sign of `discr P`) would make the Summary's claim a stated result.

## C04 — 3.4, 3.5, 4.2 and 4.3 carry no source

These four targets, two of which are headline theorems, are marked "(Proved here.)" and cite nothing, so a reader cannot compare the statements with the literature. They are the classical recognition of `A_k` in corank one and of `D₄` by the cubic part. A locator into a text that states them (Greuel's survey names Arnold's classification before its Theorem 3.5 and cites the book of Greuel, Lossen and Shustin throughout; I did not open either for these statements) would close this. The routes can stay the roadmap's own.

## C05 — `metadata.toml` lacks `core = true`

The file holds only `topic = "math.AG"`. A roadmap in algebra and geometry is core, and one without the key is passed over by workers choosing core roadmaps. Add the line `core = true` after the topic, as FormalLagrangeInversion has it.

## C06 — The description of `𝔪^k` by coefficients is used as an input but is neither a cited declaration nor a target

The Conventions assert that for finite `σ`, `f ∈ 𝔪^k` exactly when all coefficients of total degree `< k` vanish (line 45), and the routes of 1.1, 1.4 and 2.1 rest on it; the `*Needs:*` line of 1.4 is "Conventions (the powers `𝔪^k`)". The statement is true, but I found no declaration at the pinned Mathlib that states it for `IsLocalRing.maximalIdeal (MvPowerSeries σ K)` (searched `Mathlib/RingTheory/MvPowerSeries/Order.lean`, `Inverse.lean` and `Equiv.lean`; the nearest are `MvPowerSeries.maximalIdeal_eq_comap_constantCoeff` and `MvPowerSeries.truncTotal_sub_truncTotal_mem_pow_idealOfVars`). Either name the declaration that gives it, or state it as a short target (it could share the new section of R01's layer) and cite that.

## N01 — Form of `Suggested.lean`

The module docstring does not say that every headline theorem is statable at the pins, and the layers are marked by `section Layer1` … rather than by `/-! ## Layer k: <title> -/` comments.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Conventions (D1) | generic `a,b,c,d` and `L = (p q; r s)` over `ℤ` | `discr(C∘L) − (ps−qr)^6 discr(C) = 0` exactly | holds | R01 |
| Conventions (D2) | generic `a,b,c,d` over `ℤ` | `det₄ + 3 discr = 0`; six minors minus `discr·(−3c, 6b, −9a, −9d, 6c, −3b)` all `0` | holds, order as stated | R01 |
| Conventions, `discr` values | `x³−3xy²`, `x³+y³`, `x²y+y³`, `x³+3xy²` | `108`, `−27`, `−4`, `−108` | agree with 3.4 Checks and Layer 3 Examples | none |
| 1.1 | `K = 𝔽₂`; `σ` empty | `xᵢ − c` unit for each `c ≠ 0`, so constant term of `φ(xᵢ)` is `0`; empty: `φ = id` | holds | none |
| 1.2 | `x + x²`; `x²`; `σ` empty | inverse `x − x² + 2x³ − 5x⁴`; `L = 0`; empty determinant `1` | holds | R02 |
| 1.3 | chain rule transpose | `(∂ᵢaⱼ)(0) = L(a)ⱼᵢ`, so `M(0) = L(a)ᵀ` | holds | none |
| 1.4 | `m = 0`; `𝔽₂`, `1 + x`; Newton step | `m = 0` excluded by `(m : K) ≠ 0`; squares have even exponents; `r_{e+1} ∈ 𝔪^(j+1)` from `2j ≥ j+1` | holds | C06 |
| 1.5 | `x⁴` over `ℚ`; `I = ⊤`; `σ` empty | `J = (x³)`, `μ = 3`, `𝔪² ⊄ J`; length `0`, `𝔪⁰ = ⊤` | holds, exponent sharp | none |
| 1.6 | `τ` empty; `σ = {x,y}`, `τ = {y}` | free of all variables = constants; `x + y` not free of `x` | holds | none |
| 2.1 | `x³+y³` (`k=2,o=3`); `x⁴` (`k=3,o=4`); `x²` (`k=1,o=2`); `σ` empty; `o = 1` | `3`-, `4`-, `2`-determined; `x⁴ − x⁵ ∈ 𝔪⁴`, orders `4 ≠ 5`; empty: no `f` of finite order; route: `o + 2M = N + 2` | holds; matches BGM Theorem 2.1(a) | none |
| 3.1 | `𝔽₂`, `x² + x³`; `m = 0` | `x²(1+x)` not a square, `φ(x²)` is; `m = 0` excluded | holds | none |
| 3.2 | `x² + xy + y³`; `f = 0`; Step B | `H = (2 1; 1 0)`, rank `2`; `S = ∅`; `∂ᵢh₁ = τ(F)`, `ρ(aᵢxᵢ² + h') = h₁` | holds | none |
| 3.3 | `S = ∅`; `S` all variables | `φ` itself; `g₀ = g₁ = 0`; `span{lⱼ : j ∈ S} = span{xᵢ : i ∈ S}` | holds; matches Greuel Proposition 2.7(1) | none |
| 3.4 | char 2: `x³+y³`, `x²y+xy²`; char 3: `x²y+xy²` | char 2 minors `discr·(c, 0, a, d, 0, b)`, both `J = (x², y²)`; char 3: `discr = 1`, `∂ₓC = y(2x+y)`, `∂_yC = x(x+2y)`, both `0` on `x = y` | holds for `char ≠ 3`; fails in char 3 as stated | R01, C04 |
| 3.5 | `x³ − 3xy²`, `x³ + y³`, `x³ + 3xy²` | three real lines, `108 > 0`; one real line, `−27`, `−108 < 0` | sign convention right | R01, C04 |
| 4.1 | `σ` empty; `G = f`; `κ` empty; `f = x` | `α = G`; trivial triple; `𝔪 ⊆ J(f)`; holds without `f ∈ 𝔪²` | holds; matches Greuel Theorem 2.4 | C02 |
| 4.1 Examples | `x⁴`, `x³`, `x³+y³`, `x³−3xy²` | `𝔪/J` spanned by `{x, x²}`, `{x}`, `{x, y, xy}`, `{x, y, x²}` (`x³ ≡ xy² ≡ 0`) | agree | none |
| 4.2 | `x² + xy³`; `σ` empty; corank `0` | `μ = 5`, `(x + y³/2)² − y⁶/4`; empty: `J = 0`, `μ = 1`, corank `0` | holds | C04 |
| 4.3 | `t = 2, 3`; `x²y + y⁴`; `x³+y³+z³` | `1 + t(t+1)/2 = 4, 7`; `μ = 5`, `discr = 0`; corank `3`, `μ = 8` | holds | C01, C03, C04 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.2 | FormalLagrangeInversion 3.1 | yes, on main: "3.1 The Jacobian at the origin" | yes: `jacobianAtZero`, `jacobianAtZero_X`, `jacobianAtZero_subst` (finite variables, `h` with zero constant terms) | written without `§` (R02) |
| 1.2 | FormalLagrangeInversion 3.2 | yes, on main: "3.2 The inverse function theorem" | yes: `existsUnique_subst_inverse_iff` over a commutative ring, used with `R = K` from right to left | written without `§` (R02) |

- Source locators checked against the text: 13 (BGM Theorem 2.1(a) with proof, Lemma 2.2, Remark 2.3, Corollary 2.4, Theorem 2.5(a); Greuel Definitions 1.1–1.2, p. 6, p. 13, Theorem 1.14, Theorem 2.4 with proof, Theorem 2.6(1) with p. 26, Proposition 2.7(1) with proof, footnote 7); all support the statements; BGM and Greuel's Theorem 1.10 assume more on `K` than 2.1, whose route is field-independent.
- Library declarations opened at the pins: 18 in Mathlib and 8 in Tau Ceti, all present with the hypotheses the supplier contracts give (`Cubic.discr` formula read at `Mathlib/Algebra/CubicDiscriminant.lean`). No pinned declaration states 1.1–1.6 in several variables.
- Cross-roadmap citations resolved: 2 (table above); the copied `jacobianAtZero` agrees with the supplier's definition character for character and has a different fully qualified name.
- Dependency check: `depcheck: 156 roadmaps, 808 edges, 0 problem(s)`. Supplier-gap check: nothing reported.
- Elaboration of `Suggested.lean`: 16 `sorry` warnings, nothing else. `#check @name` on all 16 theorems: each elaborated type equals its README statement and keeps `[Fintype σ]`. One-tactic probe (`rfl`, `simp`, `infer_instance`, `constructor <;> simp`): closes none of the 16.
- Downstream use: determinacy criterion 2.1, 7 clauses: field and series → Mathlib `MvPowerSeries`; `𝔪` → `IsLocalRing.maximalIdeal`; order → `MvPowerSeries.order`; `J(f)` → `jacobianIdeal`; right equivalence → `IsRightEquiv`; determinacy → `IsDetermined`; exponent `2k+2−o` → natural subtraction, safe since `o ≤ k+1`.
- Downstream use: splitting lemma 3.2 and 3.3, 6 clauses: `char K ≠ 2` → `ringChar`; rank → `hessian`, `Matrix.rank`; residual free of `S` → `IsFreeOf`, 1.6; `g ∈ 𝔪³` → ideal power; equivalence in fewer variables → 1.6; automorphisms → 1.1, 1.2. Normal forms 4.2 and 4.3, 5 clauses: `CharZero`; `corank`; `milnorNumber`; `cubicForm`, `Cubic.discr`; real case → 3.5 (C03).
- Filed text: none found.

Overlap check: read FormalLagrangeInversion, FormalLaurentPuiseux, BellPolynomialsAndRiordanArrays (main) and HadamardProductsAndDFiniteSeries; FormalLagrangeInversion owns the Jacobian at the origin and the formal inverse and implicit function theorems, cited here; FormalLaurentPuiseux and pinned Tau Ceti own the one-variable automorphisms, cited here; nothing else shared. The files of LambertWFunction were not available and it was not read.

Source independence: 13 passages compared with 2 sources, none shared beyond formulas and notation (the route of 4.1 keeps Greuel's symbols `h_ν`, `b_{jν}`); largest share Greuel, 9 of 15 locators; contents compared with Greuel: independent (its §2 has unfoldings before the splitting lemma and no section on automorphisms or determinacy apart from §1; Layers 1 and 4 have no counterpart).

Research link: Layer 2 is the determinacy bound of Boubakri, Greuel and Markwig (2012); Layers 3 and 4 are the splitting lemma and complete unfoldings of Greuel's 2026 survey, which uses them for the classification of simple singularities in positive characteristic. Rests on the two sources read.

Scope: mainstream mathematics — 2.1 is in Boubakri–Greuel–Markwig, Rev. Mat. Complut. 25 (2012), 61–85 (journal reference and DOI read on the arXiv listing). 3.2, 3.3 and 4.1 are cited from Greuel's 2026 arXiv preprint, which counts together with that article; its refereed antecedents were read from its bibliography only.

## Filed text

Filed text: none found.

## Not verifiable

- The section check could not be run in this checkout (it has no copy of the script); the three unresolved citations of R01 were confirmed by reading lines 423, 457 and 565.
- PaperLib (google-deepmind/formal-papers): the repository was not opened, so the Scope section's description of it and the comparison of `Suggested.lean` with it were not checked.
- LambertWFunction: its files were not available; ownership against it was not checked.
- The published version of BGM was not read; locators were checked in arXiv v3, which the README cites.

## Source issues

- **Misprint** in Greuel at Corollary 2.8(1), p. 23: the source says the residual part for `char ≠ 2` is unique up to right equivalence in the ring of the variables from index `2l+1` on; it should be from index `k+1` on, with `k` the rank; affects nothing.

## For the human reviewers

- Scope: the locators of 3.2, 3.3 and 4.1 are into Greuel, arXiv:2602.02042v2, a 2026 preprint; its bibliography lists a refereed article for the splitting lemma (Greuel–Pfister, J. Algebra 689), which the README does not cite and I did not open.
- Scope: 3.4, 3.5, 4.2 and 4.3 (two headline theorems) cite no source and are marked "(Proved here.)" (README lines 399–458, 514–565); they are classical statements, the proofs are the roadmap's own. No cited author matches the pull request's author.
- Licence: the README credits PaperLib of google-deepmind/formal-papers (Apache-2.0) as prior work and says no route cites it; `jacobianIdeal` and `milnorNumber` share their short names with it. I did not open that repository to compare declarations.
