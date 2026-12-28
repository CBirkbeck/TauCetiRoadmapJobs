# FIX-RT-AbelianDualityAndLifting~2

This round answers the two red-team passes of round 2, `RT-AbelianDualityAndLifting~2a` and
`RT-AbelianDualityAndLifting~2b`. Both are "accepted" and neither has a finding (P1 or P2). Together they
raise two small corrections and four format notes, with no overlap. All six are right, and all six are
applied below.

Files changed:

- `packages/AbelianDualityAndLifting/README.md`;
- the needs line of the unit `additions/boundary-and-splittings-gm-extensions.md`
  (AbelianSchemesAndArithmeticModuli §A7.10).

`Suggested.lean`, `metadata.toml`, `sources.toml`, `design/plan.json`, `additions.json` and the other seven
units are unchanged.

## RT-AbelianDualityAndLifting~2a/C01 (small correction) — applied

Change: the unit §A7.10's needs, old "A0.3, A3.5, A7.2; …". New: "A0.3, A3.2 (`[n]` is an isogeny), A3.5,
A6.43 (additivity of the dual map, so `[n]^∨ = [n]`), A7.2; …". A6.43 is added for the same pattern, as
explained below.

Evidence. The review is right. The unit applies the isomorphism `β` of A3.5 "for `f = [n]`", and uses the
long exact sequence of `Hom(−, 𝔾_m)` on `0 → A[n] → A → A → 0`. Both need `[n]` to be an isogeny for
`n ≠ 0`. AbelianSchemesAndArithmeticModuli §A3.2 (1) on main states it: "For `n ≠ 0`, `[n]` is finite
locally free of rank `|n|^{2g}`, hence an isogeny". Its needs are A1.1, A1.5, A2.4, A3.1 and JacobianChallenge
Layer E, none in Layer A7, so the edge makes no cycle.

Pattern. Statement (1) of the same unit also uses `[n]^∨ = [n]` on `A^∨`, to read `ker([n]^∨)` as `A^∨[n]`.
The unit's needs did not reach that either:

- A2.2 has `dualMap_id` and `dualMap_comp` but no additivity;
- A3.5's needs are A2.2, A3.3 and ModularCurves 0.2.

AbelianSchemesAndArithmeticModuli §A6.43 on main opens with "Prove first AbelianScheme.dualMap_add: the
dual map of A2.2 is additive, `(f + g)^∨ = f^∨ + g^∨`". With `id^∨ = id`, that gives `[n]^∨ = [n]`. Its
needs (A1.2, A1.9, A2.2, A2.3, A2.5, A2.10, A3.1, A3.3, A3.4, A3.9, A6.26, A6.27) contain nothing in Layer
A7, so this edge makes no cycle either.

The section check of the content repository, run on AbelianSchemesAndArithmeticModuli in a scratch clone
with the eight units applied, gives "0 CYCLE, 0 UNRESOLVED, 0 HELD, 0 NO-NEEDS, 0 UNSECTIONED, 0 SLUG; 0
errors". The README of this roadmap needs no change for it: its §3.6 cites §A7.10, not these two sections.

## RT-AbelianDualityAndLifting~2b/C01 (small correction) — applied

Change: §1.1 (e), old: "… for biadditive `P` and every integer `n`; if `P` is biadditive …". New: "… every
integer `n` (the formal library's form is the case `n ≥ 0`; the case `n < 0` follows by composing with
`([−1], [−1])`, adjoint by (c)); …". The paragraph was re-wrapped; no other word changed.

Evidence. The review is right. In OAI26lib, AbelianVarieties/PairAdj.lean, the lemma `adj_n` takes
`(n : ℕ)` (OAI26lib line 52 of that file's extraction). The filed §1 (e) also says "n ∈ ℕ". So the Status
"(c)–(g) are proved in the collection's Lean development" covers the natural form only.

The integer statement is true:

- `([−1], [−1])` is adjoint, because `P(x, −y) = −P(x, y) = P(−x, y)` by (c);
- adjoint pairs compose, and `([m], [m])` composed with `([−1], [−1])` is `([−m], [−m])`.

So the filed natural form stands as the case `n ≥ 0` beside the integer form, as the brief asks for a
general statement, and the Status is now exact.

Pattern. A filed `ℕ` that the README widens to `ℤ`:

- in §2.4, (torsion), (split) and (multiplication) already carry the sentence "The formal library takes
  `n` natural …";
- §1.1 (c) is filed with "n ∈ ℤ";
- (killed) and (quasi-inverse) of §2.3 are filed with "n ≠ 0".

No other place needs the sentence.

## RT-AbelianDualityAndLifting~2a/N01 (format note) — applied

Change: §2.3's needs line, old "GroupSchemesOverABase §4.9;". New "GroupSchemesOverABase §§4.9 and 4.10;".
Layer 2 Dependencies, old "GroupSchemesOverABase §§4.9 and 5.6". New "§§4.9, 4.10 and 5.6". Contract, old
"named in the route of §2.3". New "for the route of §2.3".

Evidence. The note is right. The route of (étale multiplication) names `etale_zsmul_id` of
GroupSchemesOverABase §4.10 as the case of a field, beside AbelianSchemesAndArithmeticModuli §A3.2 (1) and
JacobianChallenge §E.7. Those two were already on the needs line, so §4.10 now stands beside them.

§4.10 on main reads "For `G` smooth over `k`, connected or not, prove `etale_zsmul_id`: `[n]` is étale".
Its Lean form takes `(hn : (n : k) ≠ 0)`. Its heading says "on a connected commutative group scheme", but
that heading covers its other two clauses; the clause cited here is stated "connected or not".

GroupSchemesOverABase is on main, so the dependency check is unchanged (0 problems, below).

## RT-AbelianDualityAndLifting~2a/N02 (format note) — applied

Change, in three places:

- §1.2 Checks, old "by coherent Künneth." and "Künneth gives". New: both cite EllipticSurfacesAndUniruledness
  §0.4, the second adding "both factors being quasi-compact with affine diagonal".
- Scope, old "named in the section on provenance only". New "named in the section on provenance and in
  two Checks of §1.2".
- Contract: likewise, with §0.4's hypotheses.

Evidence. The note is right. EllipticSurfacesAndUniruledness §0.4 on main ("Künneth and products") proves
`H^n(X ×_k Y, pr₁*F ⊗ pr₂*G) ≅ ⊕ H^p(X, F) ⊗ H^q(Y, G)` for quasi-compact `X`, `Y` over `k` with affine
diagonal and quasi-coherent `F`, `G`. Both Checks fall under it:

- `E`, `E₁`, `E₂` are proper, so separated;
- `α_p` is affine.

Recomputed: `1·1 + 1·1 = 2` for `E₁ × E₂`; `1·p + 1·0 = p` for `E × α_p` (`h⁰(α_p, O) = dim k[x]/(x^p) = p`,
and `h¹ = 0` on an affine scheme).

The section is not added to the `*Needs:*` line of §1.2. Its statement and its route (through the Picard
scheme and DivisorClassesOnSurfacesOverFiniteFieldsPartII §2.4) do not use Künneth; only the two Checks do.
The contract says so ("used by the Checks of §1.2 on `E₁ × E₂` and `E × α_p`").

## RT-AbelianDualityAndLifting~2b/N01 (format note) — applied

Change: Downstream consumers, old "TransferToTheTorus: §§1.1 (a), 1.1 (g) with SchemeAndStackFoundations
§3.15, 2.4 and 3.7;". New "TransferToTheTorus: §§1.1 (a) and (g), 2.4 and 3.7, with
SchemeAndStackFoundations §3.15;".

Evidence. The note is right: the old order put this roadmap's §§2.4 and 3.7 after another roadmap's name,
and SchemeAndStackFoundations has sections 2.4 and 3.7 of its own.

Pattern. A scan of the README and the units found no other id of this roadmap placed after a single
section of another roadmap: no match for a roadmap name, `§id`, then ", <digit>" or "and <digit>". The
CrystalsAndSyntomicWindows and FunctionFieldLeadingTerms entries end with the other roadmap's section.

## RT-AbelianDualityAndLifting~2b/N02 (format note) — applied

Change: §2.4 gains a Check, "*Universality without biadditivity is not duality*", after "Biadditivity is
needed in (universal)". It works the case `A = Spec k`, `D = E`, `P = O(0)`, and states the review's
general instance `(1 × pr₁)^*P₀ + pr_E^*O(0)` on `A × (A^∨ × E)` in one sentence.

Evidence. The review's instance is right. I recomputed it before writing it, and lead with its simplest
case, `A = Spec k`, where every step is a one-line computation.

- *Universal.* A biadditive `Q` on `Spec k × B` is `Q(0, id_B) = 0` by §1.1 (c). Then
  `(1 × g)^*P = g^*O(0)`. For `g = 0` this is `0`. For `g ≠ 0`, `g : B → E` is surjective and flat (§2.3
  (image) and (flat)), so `g^*O(0)` is the class of the effective Cartier divisor `ker g`, which is not
  empty. Its canonical section is not constant, and `Γ(B, O_B) = k`, so the class is not `0`. Hence `g = 0`
  is the unique solution.
- *Not biadditive.* `P(0, id_E) = O(0)` has degree `1`.
- *Not a duality.* `dim E = 1 ≠ 0`.
- *General instance.* Restricting to `{0} × B` forces `g₂^*O(0) = 0`, so `g₂ = 0`, and then `g₁ = h` by
  universality of `P₀`.

The Check names no Lean declaration, as the rules on Checks require. Nothing is added to `Suggested.lean`
(a Check is never mirrored there).

## Pattern search

- `[n]` used as an isogeny, or its dual, in the units: only §A7.10 uses `[n]^∨`. The other units were read:
  - §A3.14 cites A3.1 and A3.5 for a general isogeny `f`;
  - §6.19 works with `[pⁿ]` inside ShimuraCompactifications §6.18's own hypotheses.
- Supplier sections named in a route or a Check of a changed section but absent from its needs: §1.2
  (Künneth, Checks only, recorded in the contract); §2.3 (§4.10, now listed). The §2.4 Checks cite only
  sections already on its needs line. The new Check cites §2.3, which is on that line.

## Adversarial pass on the changed text

| statement | instances tried | values on each side | result | change |
|---|---|---|---|---|
| §A7.10 uses: `[n]` is an isogeny for `n ≠ 0` (A3.2 (1)) | `n = ±1`; `E[2]`, char `≠ 2`; `n = p`, char `p`; `n = 0` | `±1`: an isomorphism, `A[±1] = 0`, A3.5 gives `ker = 0 = 0^D`. `E[2]`: rank `4 = 2^(2·1)`, étale. `p`: rank `p^(2g)`, finite flat, not étale, A3.5 still applies (finite-flat). `n = 0` is excluded by the unit's `n ≠ 0` | covered by A3.2 (1) | needs: A3.2 |
| §A7.10 uses: `[n]^∨ = [n]` on `A^∨` (A6.43) | `n = 0, −1, 2`; wrong model `[n]^∨ = [n²]` | `0`: pullback along the zero map is trivial, `= [0]`. `−1`: `[−1]^*M ≅ M⁻¹` for `M ∈ Pic⁰`. `E`, `M = O([a] − [0])`, `n = 2`: `[2]^*M = O(Σ b_i − Σ t_i)`, `2b_i = a`, `t_i ∈ E[2]`; its sum is `4b = 2a`, so `[2]^*M = 2M`, not `4M` (`[n²]` holds only for symmetric classes outside `Pic⁰`) | additivity gives `[n]`; the wrong model is excluded | needs: A6.43 |
| §1.1 (e), `([n], [n])` adjoint for every integer `n` | `n = 0, 1, 2, −1, −2` on biadditive `P` | `0`: `P(x, 0) = 0 = P(0, y)`. `2`: both `2P`. `−1`: `P(x, −y) = −P(x, y) = P(−x, y)`. `−2`: `([2], [2])` composed with `([−1], [−1])` is `([−2], [−2])`, both sides `−2P` | true; the filed `n ∈ ℕ` form is the case `n ≥ 0` | sentence (`~2b/C01`) |
| §2.3 (étale multiplication), field case §4.10 | constant `ℤ/2` over `ℚ`, `n = 2`; `𝔾_a` over `𝔽_p`, `n = p`; `E` over `ℚ`, `n = 2` | `ℤ/2`: `[2]` sends both points to `0`, étale, not surjective (so "connected or not" matters). `𝔾_a`: `(p : 𝔽_p) = 0`, hypothesis fails, `[p] = 0` is not étale. `E`: étale of degree `4` | §4.10 is the case `S = Spec k` | needs, Dependencies, contract |
| §1.2 Checks with Künneth §0.4 | `E₁ × E₂`; `E × α_p` with `p = 2` and `p = 3` | `h¹ = 1·1 + 1·1 = 2 = dim`. `E × α_2`: `1·2 + 1·0 = 2 > 1 = rdim`. `E × α_3`: `3 > 1`. Hypotheses: `E` separated, `α_p` affine, `O` quasi-coherent | both Checks within §0.4 | citation |
| §2.4 Check, `P = O(0)` on `Spec k × E` | `B = Spec k`; `B = E`, `g = [m]`; `B = E × E`, `g = pr₁`; `g = [p]` in char `p` | `Spec k`: only `g = 0`, `Q = 0`. `[m]`, `m ≠ 0`: `g^*O(0) = O(E[m])`, degree `m² ≠ 0`. `pr₁`: `pr₁^*O(0)` restricts to `E × {0}` with degree `1`. `[p]`: `E[p]` non-reduced, degree `p² ≠ 0`. `P(0, id_E)`: degree `1`, so not biadditive; `dim` `1` vs `0` | universal, not biadditive, not a duality | new Check (`~2b/N02`) |
| §2.4 Check, general instance | `A = E`, `A^∨ = E` with `P₀`, `D = E × E′` | biadditive `Q = (1 × h)^*P₀`; `(1 × (g₁, g₂))^*P = (1 × g₁)^*P₀ + pr_B^*g₂^*O(0)`; on `{0} × B`: `0 = g₂^*O(0)`, so `g₂ = 0`; then `g₁ = h`. `P` on `{0} × D` is `pr_E′^*O(0) ≠ 0`; `dim D = 2 ≠ 1` | true | sentence in the Check |
| §2.4 Check against the section | (characterisation), "Biadditivity is needed in (universal)" | (characterisation) assumes `P` biadditive, and the Check shows that the assumption is needed. The earlier Check is about `Q`; the new one is about `P` | consistent | none |
| Downstream consumers, TransferToTheTorus | reading of the line | old: "SchemeAndStackFoundations §3.15, 2.4 and 3.7" read as three sections of that roadmap. New: this roadmap's §§1.1 (a), (g), 2.4, 3.7, plus SchemeAndStackFoundations §3.15 | unambiguous | wording |

## Supplier citations

One row for each `*Needs:*` item citing another roadmap in the sections whose text changed: §1.1 (its
(e)), §1.2 (its Checks), §2.3 (its needs), §2.4 (a Check) and the unit §A7.10. Each id was checked against
its heading:

- on main at 65c3f78;
- at the head of the open pull request for DivisorClassesOnSurfacesOverFiniteFieldsPartII (checkout 8589);
- at the head of the open pull request for DivisorClassesOnSurfacesOverFiniteFields (checkout 8015).

The units of this package are cited by their layer.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | DivisorClassesOnSurfacesOverFiniteFieldsPartII §§1.1 and 1.2 | yes, open head | yes | Lie algebras and line classes; neutral and based families, the representing predicate |
| 1.1 | DivisorClassesOnSurfacesOverFiniteFields §§10.1 and 10.4 | yes, open head | yes | line packages; the statement file's notions |
| 1.1 | AbelianSchemesAndArithmeticModuli §§A0.1, A0.3, A1.2, A2.2 and A2.10 | yes, main | yes | abelian schemes; Picard inputs (A0.3 (1) for the uniqueness in (e)); rigidity; dual and Poincaré bundle; Néron–Severi |
| 1.1 | JacobianChallenge §§E.2 and E.4 | yes, main | yes | projectivity; duality API with `(f × 1)^*P_B ≅ (1 × f^∨)^*P_A` |
| 1.1 | FunctorOfPoints §§4.4 and 5.1 | yes, main | yes | equivalence of the two notions of scheme; tangent spaces via dual numbers |
| 1.1 | SchemeAndStackFoundations Layer 3 (its section §3.15) | Layer 3 on main; §3.15 is this package's unit | yes | tangent modules over a base |
| 1.2 | DivisorClassesOnSurfacesOverFiniteFieldsPartII §§1.2, 2.3 and 2.4 | yes, open head | yes | representing predicate; representability; tangent space of the representing group |
| 1.2 | AbelianSchemesAndArithmeticModuli §§A2.1 and A2.2 | yes, main | yes | Raynaud representability; dual abelian scheme |
| 2.3 | AbelianSchemesAndArithmeticModuli §§A3.1, A3.2, A6.1 and A6.3 | yes, main | yes | isogenies over a base; multiplication maps; degree; images |
| 2.3 | GroupSchemesOverABase §§4.9 and 4.10 | yes, main | yes | §4.9 the flat factorisation over a field; §4.10 `etale_zsmul_id`, "smooth over `k`, connected or not" (new citation, `~2a/N01`) |
| 2.3 | GroupSchemesOverABase Layer 5 (its section §5.6) | Layer 5 on main; §5.6 is this package's unit | yes | `[n]` étale over any base |
| 2.3 | ModularCurves §§0.2 and 0.10 | yes, main | yes | finite locally free groups and Cartier duality; quotients |
| 2.3 | JacobianChallenge §E.7 | yes, main | yes | multiplication on abelian varieties over a field |
| 2.4 | DivisorClassesOnSurfacesOverFiniteFieldsPartII §§1.2, 2.3, 2.4 and 3.6 | yes, open head | yes | §3.6 abelian quotients and splitting of finite homomorphisms |
| 2.4 | DivisorClassesOnSurfacesOverFiniteFields §10.4 | yes, open head | yes | the duality predicate |
| 2.4 | AbelianSchemesAndArithmeticModuli §§A1.1, A1.5, A2.1, A2.2, A2.3, A2.4, A2.5, A2.10, A3.2, A6.5 and A6.16 | yes, main | yes | headings matched: products, cube, Raynaud, dual, Mumford map, `deg φ_L`, polarizations, NS, multiplication, complete reducibility, finiteness of NS |
| 2.4 | AbelianSchemesAndArithmeticModuli Layer A2 (its section §A2.11) | Layer A2 on main; §A2.11 is this package's unit | yes | duality locus |
| 2.4 | JacobianChallenge §§E.1, E.2, E.3 and E.5 | yes, main | yes | cube and square; projectivity; Picard functor and dual; polarizations |
| §A7.10 | AbelianSchemesAndArithmeticModuli §§A0.3, A3.2, A3.5, A6.43 and A7.2 | yes, main | yes | A3.2 (1): `[n]` an isogeny (new); A6.43: `dualMap_add` (new); A3.5 `β`; A7.2 the classification and sign |
| §A7.10 | SchemeAndStackFoundations §§2.9 and 2.9a | yes, main | yes | big-site sheaves `𝔾_m`; fppf cohomology |

EllipticSurfacesAndUniruledness §0.4, cited in two Checks of §1.2 and not on a needs line, is on main
under the heading "0.4 Künneth and products", with the hypotheses quoted above.

## Checks

**Elaboration.** `lake env lean packages/AbelianDualityAndLifting/Suggested.lean`, run from the content
checkout, exits 0. Its output is eight warnings `declaration uses 'sorry'` (lines 98, 118, 125, 136, 148,
165, 184, 207) and nothing else.

**Signatures.** `Suggested.lean` is byte-identical to the reviewed head (`git diff` empty), so the 13
elaborated types are those of the worker's `signatures.md`. No README statement of a Lean declaration
changed: the new §2.4 Check is prose and names no declaration.

**Dependency check**, output:

    depcheck: 156 roadmaps, 1021 edges, 0 problem(s)

**Section check**, output:

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: DivisorClassesOnSurfacesOverFiniteFieldsPartII (#8589 at b7db0ce); DivisorClassesOnSurfacesOverFiniteFields (#8015 at a9f7fc6)
    sections: 0 finding(s) against 65c3f78bc3c9 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

**Package checks.**

- The worker's additions check (`additions.package_problems` on the package with the accepted plan) reports
  `0 problem(s)`.
- The full gate on a scratch clone of the content repository, with the package and the eight units applied
  (`additions.apply_package`, no problems), reports `OK`. Every count is 0, including `tex`, `residue`,
  `readme-ids-missing`, `dropped`, `gaps`, `outside-folder`, `section-needs` and `section-check`.
- The content checkout was left clean.

**Gate failures.** None were listed with this job.

## For the maintainer

- The unit §A7.10 now names AbelianSchemesAndArithmeticModuli §§A3.2 and A6.43 on its needs line. Both
  exist on main, and the supplier's section check stays at 0 with the units applied.
- No id or Lean name of this roadmap changed, so the roadmaps that cite §§1.1, 1.2, 2.3, 2.4 and 3.5 are
  unaffected.
- The citation, made in round 1, of the SchemeAndStackFoundations Layer 0 section on Frobenius on line
  bundles still depends on the open pull request that adds RankGapsOnThickCrosses (§0.35 at that head);
  this round did not touch it.
- Ownership: no new construction was stated; every new citation points to a section on main.

## Beyond the filed text

- The Künneth citation (EllipticSurfacesAndUniruledness §0.4) in two Checks of §1.2 that the package added
  beyond the filed §2 Check.
- GroupSchemesOverABase §4.10 on the needs of §2.3.
- The §2.4 Check on a universal class that is not biadditive.
- AbelianSchemesAndArithmeticModuli §§A3.2 and A6.43 on the needs of the unit §A7.10.

No new source was cited, and `sources.toml` is unchanged.

## Doubts about the filed text

None.

## Filed text

| filed section | where in the roadmap | status |
|---|---|---|
| §1 (e) | §1.1 (e) | same: the integer form stands, with the filed form, "`n ∈ ℕ`", named as its case `n ≥ 0` (`~2b/C01`); no statement changed |
| §2 | §1.2 | same: statements, needs and the filed Check unchanged; two package Checks cite the Künneth section (`~2a/N02`) |
| §3 | §2.3 | same: statements unchanged; the needs gain GroupSchemesOverABase §4.10, named in the route (`~2a/N01`) |
| §4 | §2.4 | same: the sixteen clauses unchanged; one Check added (`~2b/N02`) |
| §1, Addition 5 (ASAM §A7.2, boundary form and splitting) | unit `additions/boundary-and-splittings-gm-extensions.md` (AbelianSchemesAndArithmeticModuli §A7.10) | same: statement and hypotheses unchanged; the needs gain §§A3.2 and A6.43 (`~2a/C01`) |
