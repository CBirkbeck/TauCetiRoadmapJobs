# FIX-DESIGN-IntegralClosureOfIdealsAndReductionsPartII~5

This round repairs the design (`packages/IntegralClosureOfIdealsAndReductionsPartII/design/README.md`,
`design/plan.json`, `sources.toml`) against the review REV-DESIGN-IntegralClosureOfIdealsAndReductionsPartII~4.
That review raised one finding (numbered F01 in its list, R01 in its tables), one small correction (C01)
and two format notes (N01, N02). The finding is correct and is applied as the review proposed. The small
correction and both notes are applied; C01 needed one more supplier, explained below.

## F01 (P2) — applied

What changed: §8.1 (a) "Then `ht Q + trdeg κ(Q) ≤ ht P + trdeg_R S`, with equality when `R` is universally
catenary" → "The inequality … is DeformationAndDerivedPatchingAlgebraPartII §K3.6's finite-type height
inequality … Prove that equality holds when `R` is universally catenary"; the route of (a) proves only the
equality. §8.2's route takes `dim R[It] ≤ dim R + 1` from §K3.6. Scope, Needs, Dependencies, supplier
contract and `plan.json` cite §K3.6.

**The finding is correct.** On main, `TauCetiRoadmap/DeformationAndDerivedPatchingAlgebraPartII/README.md`,
§K3.6 "Support and dimension", states two targets that this roadmap also stated:

- "Finite-type height inequality" (README lines 1576–1600 on main): for an injective finite-type
  extension of Noetherian domains `A ⊂ B` and a prime `q` of `B` over `p`,
  `ht q + trdeg_{κ(p)} κ(q) ≤ ht p + trdeg_{Frac A} Frac B`. It has no catenarity hypothesis, cites Stacks
  tag 02IJ, and its route is induction on generators through
  `Ideal.height_eq_height_add_of_liesOver_of_hasGoingDown`. With `A = R`, `B = S`, `q = Q` this is §8.1 (a)'s
  inequality, hypothesis for hypothesis. (`B` is Noetherian there and finitely generated over the
  Noetherian `R` here, which is the same condition. `Algebra.trdeg R S` is the fraction-field
  transcendence degree, as §K3.6 says.)
- "The dimension of a Rees algebra" (lines 1607–1617): `dim A[Jt] ≤ dim A + 1` for a Noetherian `A` and
  every ideal `J`. That roadmap's scope lists "the dimension bound for the Rees algebra" as its own.

That roadmap is on main and is in the merge order (ORDER.txt line 85), so it is a legal supplier. The old
scope sentence ("the dimension inequality and formula … no other roadmap owns") was therefore false.

**What stays here, and why.** The §K3.6 inequality covers only finitely generated `S`.

- The equality over universally catenary `R` (HS Theorem B.3.2) stays here.
- Cohen's form for arbitrary extension domains, §8.1 (b), stays here. It is needed beyond the
  finite-type case: the errata's proof of the Mori–Nagata theorem applies it to a localization of `R̄`
  (`huneke-swanson-errata` line 221), which is not finitely generated. That is §10.2's route.
- The dimension formula, §8.1 (c), stays here.
- The exact values in §8.2 (a) stay here (§K3.6 claims no equality).

**Pattern searched.** Every place the README uses the inequality:

- §8.1 (b) route: now reads "the inequality of (a)", meaning the §K3.6 statement.
- §8.2 route: both upper bounds now come from §K3.6.
- §10.1 (f) and §12.5 (c), (d), (h): these use the equality or the dimension formula, which stay here.
  No change.
- §10.2, §12.7 and §12.8 routes: these use Cohen's form (b). No change, except one wording fix in §10.2.
  "§8.1 (b) and (d)" became "§8.1 (b), and (d) above", because §8.1 has no (d). The (d) meant is
  §10.2 (d), which is Exercise 4.30 of the errata (`huneke-swanson-errata` line 226).
- §12.5 (a) route ("`mS̄` has height at least two (§§8.1, 8.2)"): it cites the sections as a whole, and
  they still supply the result. No change.

**Ownership by object.** I searched main and the open heads (`roadmaps grep '02IJ|Lemma 10\.113\.1'`).
Only DeformationAndDerivedPatchingAlgebraPartII states the inequality. "Dimension formula" in the
commutative-algebra sense and `dim gr_I(R) = dim R` are stated by no other roadmap on main. The
DeformationAndDerivedPatchingAlgebra statement at its README line 899 is a different theorem, about
dominant maps of Jacobson schemes.

`design/plan.json`:

- 8.1: the statement says the inequality is §K3.6's, and `roadmap:DeformationAndDerivedPatchingAlgebraPartII §K3.6`
  is added as a prerequisite.
- 8.2: the same prerequisite is added.
- A supplier entry for that roadmap is added, with section `§K3.6`.

## Small corrections and format notes

- **C01 — applied, with an added supplier.** In §12.5 (d), the descent now goes along
  `(R_P)^ → (R̂_Q)^` and no longer along `R_P → (R̂_Q)^`. The route gives the flatness of that map:
  - modulo the `n`-th power of the maximal ideal, the map is `R_P/PⁿR_P → (R̂_Q)^/Pⁿ(R̂_Q)^`;
  - this is flat because `(R̂_Q)^` is flat over `R_P`;
  - the Noetherian local criterion of flatness then applies; it is AdicSpacesPartIII §R2.10,
    *adic-local-flatness-criterion*, on main;
  - the map is local, so it is faithfully flat.

  The criterion is not at the Mathlib pin. Grepping `Mathlib/RingTheory/Flat`,
  `Mathlib/RingTheory/LocalRing` and Tau Ceti found no `Tor₁` or "modulo `Iⁿ`" flatness criterion. Each
  route input must have an owner, so I cited AdicSpacesPartIII. It is the only roadmap that states the
  criterion as its own target. EnhancedDerivedSheaves proves it inside a Frobenius target, and
  ModularCurves only uses it. K3SurfacesAndSymplecticBoundedness cites it the same way ("R2.10's
  adic-local-flatness-criterion").

  The reviewer's wording ("faithfully flat because `R_P → R̂_Q` is flat and local") is applied with this
  justification. I did not adopt the source's own argument, because it is wrong (see "Source issue"
  below). The README records this in one parenthesis.

  AdicSpacesPartIII §R2.10 is added to §12.5's *Needs*, Layer 12's Dependencies, the scope ("The
  Noetherian local criterion of flatness: AdicSpacesPartIII §R2.10, *adic-local-flatness-criterion*") and
  a new supplier contract. In `plan.json` it is a prerequisite of 12.5 and a supplier entry.
- **N01 — applied.** The §7.5 (c) route now reads: "by the base's §1.5: modulo each minimal prime `p` not
  containing `I` by (b), and modulo each minimal prime `p ⊇ I` because `Px ⊆ (Iⁿ)‾ ⊆ p` with `P ⊄ p` gives
  `x ∈ p`". This is checked in the table below.
- **N02 — applied.** The §10.1 (b) route cites HS Lemma 4.8.3 beside (a) and names its proof's
  module-finite subalgebra `B ⊆ R̄` and its completion (`huneke-swanson` lines 3939–3963).
  `plan.json` 10.1's locator and the `huneke-swanson` locator list in `sources.toml` gain 4.8.3.

## Source issue (recorded in `sources.toml`)

The proof of HS Theorem B.5.2 contains a claim (printed p. 419; `huneke-swanson` lines 18744–18748):
every finitely generated module over `(R_P)^` is the completion of a finitely generated `R_P`-module.
This claim is false.

Counterexample. Take `R = k[x, y]_{(x, y)}`, `P = m`, and `M = k[[x, y]]/(y − f(x))` with `f ∈ xk[[x]]`
transcendental over `k(x)`.

- If `M ≅ N ⊗ R̂` for a finite `N`, then `N` is cyclic by Nakayama, say `N = R/J`.
- Comparing annihilators gives `JR̂ = (y − f)`.
- Faithful flatness then gives `J = (y − f)R̂ ∩ R`. This is `0`, because `g(x, f(x)) = 0` forces `g = 0`.
- So `(y − f) = 0`, which is absurd.

The theorem itself is true, by the argument above. The errata do not mention it. The errata entry's
`version_note` now lists it with B.4.6 and B.4.7.

## Adversarial pass (statements added or changed)

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §8.1 (a), the inequality cited from §K3.6 | `k ⊆ k[x, y]`, `Q = (x)`; `k[x] ⊆ k[x, x⁻¹]`, `Q = (x − 1)`; `S = R`, `Q = P` | `1 + 1 = 0 + 2`; `1 + 0 = 1 + 0` with `trdeg_R S = 0`; `ht P + 0 = ht P + 0`; §K3.6's Checks `1 + 0 ≤ 0 + 1`, `2 + 0 ≤ 1 + 1` | same statement as §K3.6 | cited |
| §8.1 (a), equality needs universal catenarity | Nagata's 2-dimensional Noetherian local domain `R` (catenary, not universally catenary) whose normalization has a maximal ideal `Q` of height one; `S = C` finitely generated with `P′ = C ∩ Q` as in §10.1 (c) | `ht P′ = ht Q = 1`, `P′ ∩ R = m`, `κ(P′)` algebraic over `κ(m)`: `1 + 0 < 2 + 0` | equality fails without the hypothesis; statement keeps it | none |
| §8.1 (a) route, the step `S = R[x]/𝔫` | `R = k[t]`, `𝔫 = (tx − 1)`, `Q′ = (t − 1, x − 1)` | `𝔫` lies over `0`, height `1`; `ht Q′ = 2 = ht(Q′/𝔫) + 1 = 1 + 1`; for `R[x]`: `2 + 0 = 1 + 1`; for `S = k[t, t⁻¹]`: `1 + 0 = 1 + 0` | equality passes | route rewritten |
| §8.1 (b) route | chain `Q₀ ⊊ ⋯ ⊊ Q_h = Q`, `t` independent residues, `T` generated by separating elements | `ht(Q ∩ T) ≥ h`, `trdeg κ(Q ∩ T) ≥ t`, `trdeg_R T ≤ trdeg_R S`: `h + t ≤ ht P + trdeg_R S` | sound with §K3.6 as input | wording |
| §8.2 (a) route, upper bounds | `J = R`: `R[t]`; `k[[x, y]]/(xy)` localized, `I = (x)`; `I = 0`: `R[t⁻¹]` | `dim R + 1` attained; `dim R[It] = 2 ≤ 1 + 1`; `dim R[0t, t⁻¹] = dim R + 1`, and heights in `R[It, t⁻¹]` `≤ ht(Q ∩ R) + 1` since `trdeg_R = 1` | bounds as claimed; exact values unchanged | cite §K3.6 |
| §12.5 (d) route, flatness of `(R_P)^ → (R̂_Q)^` | `R = k[x, y]_{(x, y)}`, `P = (x)`, `Q = xR̂`; `P = m`; `P = 0` | `k(y)[[x]] → k((y))[[x]]`, modulo `xⁿ`: `k(y)[x]/xⁿ → k((y))[x]/xⁿ` free; identity `R̂ → R̂`; `K → (R̂_Q)^` over a field | flat and local, hence faithfully flat | route rewritten |
| §12.5 (d) route, hypotheses of the criterion | `A = (R_P)^`, `I = m_A`, `B = M = (R̂_Q)^` | `A`, `B` Noetherian; `IB ⊆ m_B = Jac(B)`; Artin–Rees in `A`; Krull intersection on finite `B`-modules | conditions of §R2.10 hold | none |
| HS B.5.2 claim (source) | `M = k[[x, y]]/(y − f(x))` over `R = k[x, y]_{(x, y)}` | `JR̂ = (y − f)`, `J = 0`, contradiction | claim false, theorem true | recorded |
| §7.5 (c) route | `R = k[[x, y]]/(xy)`, `I = (x)`, `p = (x) ⊇ I`, `p = (y) ⊉ I`; `n = 1` | for `p ⊇ I`: `Px ⊆ (Iⁿ)‾ ⊆ √I ⊆ p`, `P = m ⊄ (x)`, so `x ∈ p`; for `p ⊉ I`: (b) with `J = Iⁿ`, exponent `1`: `(Iⁿ·I)‾ : I = (Iⁿ)‾` | both branches give the closure condition of base §1.5 | applied |
| §10.1 (b) route | HS Lemma 4.8.3 against (a) | the lemma's proof builds `B = R[aᵢⱼ]` module-finite, `B′ = B̂_red ⊆ T`, lying over for `B′ ⊆ T` | citation names the argument | applied |
| §10.2 (e) route, "(d) above" | errata proof of 4.10.5 | uses Exercise 4.30 = §10.2 (d), and Theorem B.2.5 for a localization of `R̄` = §8.1 (b) | reference resolved | wording |
| Scope sentence | owners of 02IJ and of `dim A[Jt] ≤ dim A + 1` on main and at the open heads | only DeformationAndDerivedPatchingAlgebraPartII §K3.6; Cohen's non-finite form, equality, dimension formula: no other owner | true as rewritten | applied |
| Supplier contract §K3.6 | main's text side by side | same hypotheses; `trdeg_A B` = fraction-field degree (`Algebra.trdeg`) | agrees | added |
| Supplier contract §R2.10 | main's text | Noetherian form: `A` Noetherian, `I ⊆ Jac A`, `M` finite over Noetherian `B` with `IB ⊆ Jac B` | agrees | added |

## Checks

**Dependency check, before the edits:**

    candidate: IntegralClosureOfIdealsAndReductionsPartII is not in the merge order yet; checked as if placed after SkeinLasagnaModules (the intake inserts it when its design is accepted)
    depcheck: 51 roadmaps, 252 edges, 0 problem(s)

**Dependency check, after the edits:**

    candidate: IntegralClosureOfIdealsAndReductionsPartII is not in the merge order yet; checked as if placed after SkeinLasagnaModules (the intake inserts it when its design is accepted)
    depcheck: 51 roadmaps, 253 edges, 0 problem(s)

There is no UPWARD and no CYCLE line. The one new edge is DeformationAndDerivedPatchingAlgebraPartII. I
renamed AdicSpacesPartIII in a scratch copy and the count stayed 253. So the check does not count edges to
roadmaps on main that are absent from `ORDER.txt`. Such a roadmap is always earlier.

**Other checks:**

- **Citation resolver** (`roadmaps resolve` on the edited README): no cross-roadmap citation and no Lean
  name found nowhere. This run says it did not check names outside TauCetiRoadmap on this host. The
  worker's earlier lead, `Ring.IsJapanese.of_complete_local`, is a false positive. It is the name
  SchemeAndStackFoundations §0.20 proposes on main (that README, lines 2000 and 2069), and the README
  cites it as that roadmap's item. No pinned declaration is claimed. Unchanged.
- **`design/plan.json`:**
  - it round-trips byte for byte with `json.dumps(indent=1, ensure_ascii=False)`;
  - a depth-first search over the `target:` prerequisites finds no cycle and no dangling target;
  - it has 9 layers, 48 targets, 120 tests and no gaps (unchanged).
- **`sources.toml`:** it parses as TOML. No source was added. The citations of this round are a Stacks
  tag already recorded (02IJ), HS 4.8.3 (added to the existing locator list) and roadmaps.
- **Lean:** a design has no `Suggested.lean`, so there is no elaboration and no `#check` step.
- **Line widths:** no line I introduced exceeds the README's width.

## For the maintainer

- **New suppliers**, both on main:
  - DeformationAndDerivedPatchingAlgebraPartII §K3.6 (the finite-type height inequality and the Rees
    algebra bound);
  - AdicSpacesPartIII §R2.10 (*adic-local-flatness-criterion*).

  No target id, target name or layer of this roadmap changed.
- **Open revisions of AdicSpacesPartIII.** The tree-wide open revisions #4172, #4186, #4189, #4349,
  #4355, #4396, #4628 and #4629 move *adic-local-flatness-criterion* from §R2.10 to §R2.1. At their heads,
  §R2.10 keeps the sentence "The flatness criterion modulo powers of an ideal is R2.1's
  *adic-local-flatness-criterion*". That maps the old place to the new one, so the citation stays valid
  and needs no dependency. The README also names the target itself. At the same heads,
  DeformationAndDerivedPatchingAlgebraPartII §K3.6 is unchanged.
- **Ownership against open pull requests** was checked by object search over all 373 open heads
  (`roadmaps grep`), not by reading each roadmap.
- **Nothing in the review text** was suspicious or instruction-like.
