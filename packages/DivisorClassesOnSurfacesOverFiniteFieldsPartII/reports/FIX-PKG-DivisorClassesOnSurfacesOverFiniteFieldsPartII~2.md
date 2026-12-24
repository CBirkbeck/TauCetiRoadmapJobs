# FIX-PKG-DivisorClassesOnSurfacesOverFiniteFieldsPartII~2

One review: `REV-PKG-DivisorClassesOnSurfacesOverFiniteFieldsPartII` (one finding F01, which its
adversarial table also calls R01; small corrections C01–C03; notes N01–N04).

## REV-PKG-DivisorClassesOnSurfacesOverFiniteFieldsPartII/F01 (P2) — applied

The finding is right. At the pin, Tau Ceti has `AlgebraicGeometry.Scheme.Hom.cohomologyPullback`
(AlgebraicGeometry/Cohomology/Pullback.lean, `Hⁿ(X, M) →+ Hⁿ(Y, g^*M)`),
`TauCeti.AlgebraicGeometry.Scheme.Modules.cohomologyMap` (Cohomology/LongExactSequence.lean) and
`TauCeti.AlgebraicGeometry.InvertibleSheaf.pullbackTrivialIso` (LineBundle/Functoriality.lean,
`f^*O ≅ O`). That refutes the docstring's second reason. A single existential over the whole family
of representing pairs gets round the first.

Change: `Suggested.lean` now has the definition `cohomologyOnePullback` (`u^*` on `H¹(O)`, with a real
body) and the theorem `exists_lieEquiv_cohomology_one_natural`: one family `φ` with the three clauses
of 2.4 (a) for every pair, natural in compatible `(u, g)`. The "Not statable at the pins" paragraph
is gone. README §2.4 (b) names both, *Needs:* and the Tau Ceti contracts gained the three
declarations, and the filed form `exists_lieEquiv_cohomology_one` stays beside it.

## REV-PKG-DivisorClassesOnSurfacesOverFiniteFieldsPartII/C01 (small correction) — applied differently

Exact ids cannot stand on the *Needs:* lines yet. With `AlgebraicModuliForArithmeticGeometryPartII
§2.13` on the *Needs:* line of §2.3, the section check reports
`UNRESOLVED: …README.md:290: AlgebraicModuliForArithmeticGeometryPartII §2.13: not in the README`,
because the four units are not in their suppliers on main. The correction itself says "once the four
units stand in their suppliers", so the Layer form stays.

Change: each Layer item now carries the title of the unit it means, for example
`AlgebraicModuliForArithmeticGeometryPartII Layer 2 (properness of the Picard variety and algebraic
triviality by one family)`. Items the routes do not use directly are dropped:
- AlgebraicModuliForArithmeticGeometryPartII Layer 2 from §3.7, as asked.
- The same pattern in §3.8: GroupSchemesOverABase Layer 4 (used only through §3.6) and
  NeronModelsAndSemistableAbelianVarieties Layer 3 (used only through §3.7).

§3.8 keeps AlgebraicModuliForArithmeticGeometryPartII Layer 2. Its route (b) now cites §2.13 (ii) at
the step `n·L ∈ Pic⁰(K)`, as the filed route does ("Addition 1 (ii)"). The Dependencies paragraphs
of Layers 2 and 3 and the contract for §2.13 ("for §§2.3, 2.5 and 3.8") follow.

## REV-PKG-DivisorClassesOnSurfacesOverFiniteFieldsPartII/C02 (small correction) — applied

Change: the §3.9 route "§3.15 (a′) and (b′) in place of (a) and (b)" now reads "§3.15 (a′) in place of
(a)". The contract for NeronModelsAndSemistableAbelianVarieties §3.15 now says (a) serves §3.7 and
(a′) §3.9. It adds that (b) and (b′) state finiteness on the Picard schemes themselves, and that §3.7
repeats their argument for an arbitrary representing pair.

## REV-PKG-DivisorClassesOnSurfacesOverFiniteFieldsPartII/C03 (small correction) — applied

Change: the §2.4 Check and the Layer 2 Examples now name the cubic `y² + xy = x³`. Its tangent cone at
the origin is `y(y + x)`, two rational lines in every characteristic; it has no other singular point,
and `(0:1:0)` is a smooth rational point. The Check adds that a node with conjugate tangent directions
gives a non-split torus, with the same two values. I chose this cubic over the reviewer's
`y² = x³ + x²` because that one is cuspidal in characteristic `2`, where its tangent cone is
`(y + x)²`.

Same pattern: the Check of the unit `additions/picard-variety-properness-one-family.md` ("a nodal
rational proper curve with one node … `G⁰ = G_m`") now asks for rational tangent directions, names
`y² + xy = x³`, and notes that the non-split torus is not proper either.

## REV-PKG-DivisorClassesOnSurfacesOverFiniteFieldsPartII/N01 (format note) — applied

Change: in the Summary, "which gains" / "which gain" → "which proves" / "which prove", three times.
Section numbers stay out of the Summary.

## REV-PKG-DivisorClassesOnSurfacesOverFiniteFieldsPartII/N02 (format note) — applied

Change: the docstring of `exists_abelianQuotient` now reads "(Brion, Theorem 5.2.2 and its proof,
and Proposition 2.9.2)", matching README §3.6 (a).

## REV-PKG-DivisorClassesOnSurfacesOverFiniteFieldsPartII/N03 (format note) — not actionable in this package: whichever change merges second renumbers its addition and its citations; no edit here decides which

Nothing changed. `scratch/overlaps.md` confirms both double adds:
- `GroupSchemesOverABase §4.10`: also added by #7673 and the TwistedBundlesAndHermitianPencils
  package.
- `SchemeAndStackFoundations §4.26`: also added by #7690, #7915, #8268 and three packages.

## REV-PKG-DivisorClassesOnSurfacesOverFiniteFieldsPartII/N04 (format note) — applied

The arXiv record of 1509.03059 has the comment "To appear at Proc. Symp. Pure Math. 94 (2017)".

Change: the References entry now reads "Proc. Sympos. Pure Math. 94 (2017)". The `sources.toml`
venue is now "Proceedings of Symposia in Pure Mathematics 94 (2017) (notes of the 2015 Clifford
Lectures)". The key and the arXiv locators are unchanged.

## Checks run

**Elaboration.** I ran `lake env lean packages/DivisorClassesOnSurfacesOverFiniteFieldsPartII/Suggested.lean`
from the content checkout. The output was ten `declaration uses 'sorry'` warnings (lines 162, 173, 199,
228, 240, 250, 261, 278, 296 and 317) and nothing else. The modules `TauCeti.AlgebraicGeometry.Cohomology.Pullback`
and `TauCeti.AlgebraicGeometry.Cohomology.LongExactSequence` were already built at the pin.

**`#check @name`.** I appended `#check @name` for all 22 declarations to a scratch copy and
elaborated it once: no errors. Twenty types are unchanged from `scratch/signatures.md`. The two new
ones:
- `cohomologyOnePullback : {X Y : Scheme} → (Y ⟶ X) → Cohomology (trivial X).obj 1 →+ Cohomology (trivial Y).obj 1`.
- `exists_lieEquiv_cohomology_one_natural`: binders as in the README. Each variety `X` carries
  `IsSeparated`, `LocallyOfFiniteType` and `QuasiCompact`; `D` carries `GrpObj` and `IsCommMonObj`;
  `g` carries `IsMonHom`; and `y ≫ u = x` and `(Y ◁ g)^*Q = (u ▷ D)^*P` are hypotheses.

No section `variable` is involved, because the file has none.

**Dependency check** (`gate --depcheck … --movable`):

```
depcheck: 109 roadmaps, 499 edges, 0 problem(s)
```

No UPWARD, CYCLE or `moved:` line. The counts differ from the review's 113/513 because the index
drifts between rounds.

**Section check** (`gate --sections`):

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: DivisorClassesOnSurfacesOverFiniteFields (#8015 at 6ef3960)
sections: 0 finding(s) against 7dbf55265bff (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

**Library and ownership.** Grepping the pinned Tau Ceti for a named map `u^*` on `H¹(O)` found
`cohomologyPullback` (any module), `cohomologyPullbackLinearEquivOfIsIso` and
`cohomologyPullbackBaseLinearEquivOfIsIso` (only for isomorphisms or closed immersions). None of them
is the composite with `pullbackTrivialIso`, so `cohomologyOnePullback` is a two-line definition this
file needs to state 2.4 (b), not a duplicate. Its name sits in this roadmap's namespace.

## Adversarial pass on the changed statements

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| `cohomologyOnePullback` (`u^*` on `H¹(O)`) | `u = id`; `u : E₁ → E₁ × E₂`, `z ↦ (z, 0)` | `u^♯ : u⁻¹O_X → O_Y` is the composite of the comparison `u⁻¹O_X → u^*O_X` with `pullbackTrivialIso`, so the map is the standard one; for `id` it is the identity; for the inclusion, `k² = H¹(O_(E₁×E₂)) → H¹(O_(E₁)) = k` is the projection onto the first Künneth summand, rank `1` | standard pullback; zero map excluded (see next row) | new definition |
| 2.4 (b) `exists_lieEquiv_cohomology_one_natural`, degenerate | `X = Y = Spec k`; `u = id`, `g = id` | `H¹ = 0`, both sides `1`; `φ(c) = φ(c) ≫ 𝟙` | holds | new theorem |
| 2.4 (b), sign witness | `X = Y = E` elliptic, `x = y = O`, `u = [−1]`, `D = E` with `P = O(Δ − {O}×E − E×{O})` | `([−1]×1)^*P` is the family `d ↦ O([−d] − [O])`, so the compatible `g` is `[−1]`, and `Lie(g) = −1`; `[−1]^*` is `−1` on `H⁰(Ω)` and the identity on `H¹(Ω) = k`, so by Serre duality it is `−1` on `H¹(O_E)` | `−1 = −1`: the direction and sign agree | none |
| 2.4 (b), non-injective `u^*` | `X = E₁ × E₂`, `Y = E₁`, `u` the inclusion, `D = E₁^∨ × E₂^∨`, `E = E₁^∨` | `g` is the projection, `Lie(g) : k² → k` is the projection, and so is `u^*` | consistent; the same example as the Check of §3.7 | none |
| 2.4 (b), vacuity | the family of trivial maps `φ ≡ 1` | it satisfies naturality (`1 ≫ g = 1`) but fails injectivity when `H¹ ≠ 0`, and the range clause when `Lie(D) ≠ 0` (elliptic: `Lie = k`) | the clauses of (a) inside the statement exclude it; the README says so | README sentence |
| 2.4 (b), truth by the route | `w = φ_D(c) ∈ D(k[ε])`; compatible `(u, g)` | class of `g ∘ w` under `Q` is `(1×w)^*(1×g)^*Q = (1×w)^*(u×1)^*P = (u×1_(k[ε]))^*(1×w)^*P = (u×1)^*ι_X(c) = ι_Y(u^*c)` (units sequence natural under `u × 1`, KLE05 Theorem 5.11 proof); uniqueness in `Represents` for `T = Spec k[ε]` | `φ_E(u^*c) = φ_D(c) ≫ g` | none |
| §3.6 (a) docstring locator | BRI16 Theorem 5.2.2 (equivariant compactifications), Proposition 2.9.2 (p. 26) | the statement is a step of the proof of 5.2.2 for proper `G`, plus 2.9.2 | locator now "Theorem 5.2.2 and its proof, and Proposition 2.9.2" | N02 |
| §2.4 Check, nodal cubic | `y² + xy = x³` in characteristic `0`, `2`, `3`; `y² = x³ + x²` in characteristic `2` | singular points: `F_x = y − 3x²`, `F_y = 2y + x`, only `(0,0)` (characteristic ≠ 2, 3: the other candidate `(−1/6, 1/12)` has `F = −1/432 ≠ 0`); tangent cone `y(y+x)`, two rational lines; at `(0:1:0)`, `∂/∂Z = 1`; `Pic⁰ = 𝔾_m`, `Lie = k`, `p_a = 1`. For `y² = x³ + x²` in characteristic `2`, the cone is `(y+x)²`, a cusp with `Pic⁰ = 𝔾_a` | the named curve has `D = 𝔾_m` in every characteristic | C03 |
| Unit §2.13 Check (i) | split vs non-split node | split: `G⁰ = 𝔾_m`; non-split: the norm-one torus of `k(√a)`; neither is proper | the statement "smoothness needed in (i)" holds for both | C03 pattern |
| §3.8 (b) route, citation | `L` torsion, `n·L ∈ Pic⁰_(X_K/K)(K)`, `K = K̄` | by §2.13 (ii) a `K`-point of `G⁰` is algebraically trivial; by §1.2 (c) (vi) these are the image of the evaluation | the step uses §2.13 (ii), as the filed route says | C01 (Needs keeps AMAG-II Layer 2) |
| §3.9 route | finite `k`, `(C, y, u)` from §3.15 (a′) | the finiteness of `g` comes from §2.4 (b) (injective tangent map, unramified, translations over `k̄`, proper hence finite, descent), with no field hypothesis; (b′) is not used | "(a′) in place of (a)" | C02 |

## Beyond the filed text

- `cohomologyOnePullback` and `exists_lieEquiv_cohomology_one_natural`: the filed §4 naturality
  clause, now stated in Lean as one family of maps over all representing pairs.
- The README §2.4 sentence saying the clauses of (a) belong to the Lean statement.
- The named nodal cubic `y² + xy = x³` and the non-split torus remark (Checks of §2.4 and of the
  unit §2.13).
- The titles of the planned units on the *Needs:* lines.
- The volume and year of BRI16.

## For the maintainer

- No name another roadmap cites changed. The units keep their ids (2.13, 4.10, 3.15, 4.26). The only
  change to a unit is the Check line of AlgebraicModuliForArithmeticGeometryPartII §2.13.
- At the port, once the four units stand in their suppliers, the Layer items on the *Needs:* lines of
  §§2.3, 2.5, 3.6, 3.8 and 3.9 can become the exact ids:
  - `AlgebraicModuliForArithmeticGeometryPartII §2.13`
  - `GroupSchemesOverABase §4.10`
  - `NeronModelsAndSemistableAbelianVarieties §3.15`
  - `SchemeAndStackFoundations §4.26`
- The review's question for the author (GroupSchemesOverABase §4.10 (ii) in every characteristic) is
  not a finding. The filed text divides the two cases as the package does; nothing changed.
- Ownership against open pull requests: `cohomologyOnePullback` is a two-line composite of pinned
  Tau Ceti maps, and no other roadmap was found to own `u^*` on `H¹(O)` as a separate construction.

## Filed text

| Filed section | Where in the roadmap | Status |
|---|---|---|
| §4 (tangent space and its naturality) | §2.4 (a), (b): `exists_lieEquiv_cohomology_one` for (a), `exists_lieEquiv_cohomology_one_natural` with `cohomologyOnePullback` for (b) | same; (b) now also stated in `Suggested.lean` |
| §6 (a) | §3.6 (a), `exists_abelianQuotient` | same (docstring locator only) |
| §7 | §3.7 | same (its *Needs:* line only) |
| §8 (b) route | §3.8 route (b) | same; the citation of Addition 1 (ii) is now carried as AlgebraicModuliForArithmeticGeometryPartII §2.13 (ii) |
| Addition 1 (i), (ii) | AlgebraicModuliForArithmeticGeometryPartII §2.13 | same (its Check only) |
| Addition 3 (a′), (b′) | NeronModelsAndSemistableAbelianVarieties §3.15; the §3.9 route and contract | same (the route cites (a′) alone) |
