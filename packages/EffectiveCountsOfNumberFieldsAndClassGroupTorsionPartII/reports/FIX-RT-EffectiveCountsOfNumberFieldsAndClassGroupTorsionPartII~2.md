# FIX-RT-EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartII~2

Both red-team passes of round 2 (~2a and ~2b) accepted the roadmap and raised no finding (no F or R item). Between them they give one small correction and four format notes:

- ~2a/N01 and ~2a/N02;
- ~2b/C01, ~2b/N01 and ~2b/N02.

They do not overlap. I checked each against the package, the base roadmap on main and the pinned libraries:

- **Applied:** four of the five.
- **Not applied:** ~2a/N01. The move it describes makes the package's section check fail with a blocking line (tested; below).

Only `packages/EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartII/README.md` changed. `Suggested.lean`, `additions.json`, `design/plan.json`, `sources.toml` and `metadata.toml` are untouched. Neither review's "For the human reviewers" section led to any change.

## RT-EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartII~2b/C01 (small correction) — applied

**The defect.** Base §1.1 defines ind(K, γ) only for γ ∈ Aut(A/ℚ), and `embeddingIndex` takes `γ : A ≃ₐ[ℚ] A`. The route of 12.1 nevertheless used ind(K, γ₀) for γ₀ ∈ I(w) ⊆ Gal(N/ℚ), which that definition does not cover.

**The change.** Step (ii) of 12.1 now opens: "For γ₀ ∈ Gal(N/ℚ) write ind(K, γ₀) for [K:ℚ] minus the number of orbits of γ₀ on the [K:ℚ] embeddings of K into N, the index of the base read in N; by (i) some γ₀ ∈ I(w) has ind(K, γ₀) ≥ 1." The extension step now reads "as every embedding of K into A lands in N, γ permutes the embeddings as γ₀ does, and ind(K, γ) = ind(K, γ₀)."

**Other uses checked.** ind is applied to an element of Gal(N/ℚ) nowhere else. 12.2, 13.3, 13.4 and 13.6 use ind(K, γ) for γ ∈ Aut(A/ℚ) only.

## RT-EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartII~2b/N01 (format note) — applied

**The change.** Four needs lines now cite EffectiveCountsOfNumberFieldsAndClassGroupTorsion §2.2:

- the three the note names, 7.7, 7.8 and 7.9;
- by the same pattern, 7.14. Its route reads the size t^6 of a member f of 𝒟 as "total degree at most t^6 and coefficients adding up to at most 2^g", which is base §2.2's definition.

The Layer 7 Dependencies paragraph now says the same for 7.7, 7.8, 7.9 and 7.14.

**Already right.** 7.1, 7.4, 7.11 and 7.13 already cited §2.2. 7.10 and 7.12 do not speak of sizes. The Layer 8 sections reach sizes only through 7.11 and 7.14.

## RT-EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartII~2b/N02 (format note) — applied

**Check of 10.3.** "(Tau Ceti counts the subfields of ℚ(√p₁, …, √p_r) …)" → "(Tau Ceti `TauCeti.Multiquadratic.card_intermediateField_adjoin_range` counts the subfields of ℚ(√d₁, …, √d_r), for radicands no nonempty product of which is a square, …)". This is the hypothesis `hindep` at the pin.

**"Used in Checks only".** Two entries were added:

- that Tau Ceti declaration, with its file and its hypotheses (2 ≠ 0 in K; a finite index set; square-class independence);
- Mathlib `NumberField.abs_discr_gt_two` (Mathlib/NumberTheory/NumberField/Discriminant/Basic.lean), used by the Checks of 12.2 and 13.2.

## RT-EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartII~2a/N02 (format note) — applied

**The defect.** The text said Tau Ceti supplies absolute heights. The height itself, `NumberField.absLogHeight₁`, is Mathlib's (Mathlib/NumberTheory/Height/NumberField.lean, line 145 at the pin).

**The change.**

- Summary: "Mathlib supplies dual numbers, differents, …; Tau Ceti supplies absolute heights, …" → "Mathlib supplies dual numbers, the absolute height, differents, …; Tau Ceti supplies lemmas on absolute heights, …".
- Scope list: "the absolute height" added to the Mathlib clause, and "absolute heights and their local-to-global bounds" → "lemmas on absolute heights and their local-to-global bounds".

**Already right.** The contracts already listed the height under Mathlib and the lemmas (`NumberField.absLogHeight₁_eq_div` and the others) under Tau Ceti.

## RT-EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartII~2a/N01 (format note) — not actionable in this package: the package's section check applies no supplier addition, so citing a new base §2.10 from a needs line is a blocking UNRESOLVED line until the port

**The note is right on the facts:**

- the base, EffectiveCountsOfNumberFieldsAndClassGroupTorsion, is on main, not under Completed;
- its Layer 2 ends at 2.9, and its README never mentions 2.10;
- rules (i)–(iii) of 7.4 and the first sentence of (iv) would fit there as an addition "### 2.10 Further rules for sizes".

The note itself says nothing is unowned and every citation of 7.4 resolves.

**Why the move cannot be made here.** It would need needs lines citing EffectiveCountsOfNumberFieldsAndClassGroupTorsion §2.10, and the package gate cannot resolve such a line. I tested this in this round. On a scratch copy of the README, I changed only the needs line of 7.7 to cite "EffectiveCountsOfNumberFieldsAndClassGroupTorsion §2.10" and ran the section check. It printed:

    UNRESOLVED: TauCetiRoadmap/EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartII/README.md:180: EffectiveCountsOfNumberFieldsAndClassGroupTorsion §2.10: not in the README
    sections: 1 finding(s) against a47988c64e2e (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

Dropping the citation instead would hide a prerequisite. So the rules stay as 7.4, with its sentence saying they belong with base §2.2 in that roadmap's Layer 2, as the accepted plan has them.

**Steps for a maintainer at the port** (recorded in the PKG report, unchanged):

- add "### 2.10 Further rules for sizes" to the base, needing §2.2;
- keep 7.4 here with the second sentence of (iv), on the derivatives of X − j and Σ a_i·X^i, which is special to this roadmap;
- re-cite base §2.10 in 7.7, 7.8, 7.9 and 7.11.

## Checks

**Elaboration.** `lake env lean packages/EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartII/Suggested.lean`, run from the content checkout: exit 0. It prints seven "declaration uses `sorry`" warnings, for the seven theorems at lines 237, 252, 266, 280, 292, 303 and 316. There are no errors and no other messages. The file is unchanged this round.

**`#check` sweep.** I put `#check @name` for all 25 declarations into one scratch copy of the file and elaborated it once. All 25 elaborated. The file has no `variable` or `include` line, so no binder was lost. Each elaborated type agrees with its README statement:

- `embeddingIndex : IntermediateField ℚ A → Gal(A/ℚ) → ℕ`, as base §1.1 has it. ~2b/C01 changes the README route, not this declaration.
- `card_pow_eq_one_classGroup_le_pow_mul_ncard` keeps `1 ≤ l` and the modulus `l * (discr K).natAbs`.
- `finite_and_ncard_fieldsUnramifiedOutside_le` keeps `[IsAlgClosed A] [CharZero A]`, `1 ≤ n` and `1 ≤ m`.

Nothing changed.

**Direction check** (`gate --depcheck … --movable`):

    depcheck: 55 roadmaps, 190 edges, 0 problem(s)

No UPWARD or CYCLE line.

**Needs of sections** (`gate --sections`):

    sections: 0 finding(s) against a47988c64e2e (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

**Citations** (`roadmaps resolve` on the README): "Cross-roadmap citations found nowhere: None. Lean names found nowhere: None."

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 7.7 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §2.2 | yes, on main | yes: elements of size g over a subset S of a commutative ring | added this round |
| 7.8 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §2.2 | yes, on main | yes: integer polynomials of size g, as the elements of size g over the variables | added this round |
| 7.9 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §2.2 | yes, on main | yes: sizes over V ∪ {X} and integer polynomials of size 2b | added this round |
| 7.14 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §2.2 | yes, on main | yes: size g means total degree ≤ g and coefficient sum ≤ 2^g | added this round |
| 12.1 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §§1.1 and 1.2 | yes, on main | yes: ind(K, γ) for γ ∈ Aut(A/ℚ), Ind(a), and 1.2(i). The route now defines the reading in N itself. | unchanged citation |

## Adversarial pass on the changed text

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 12.1 (ii), ind(K, γ₀) in N | K = ℚ(√2) = N, p = 2, γ₀ the conjugation | orbits 1 of 2 embeddings, ind = 1; Σ(e−1)f = (2−1)·1 = 1; 2^1 divides 8 | holds | clause added |
| 12.1 (ii) | cyclic cubic of discriminant 49, N = K, p = 7, γ₀ a 3-cycle in I(w) = Gal | ind = 3 − 1 = 2; Σ(e−1)f = 2; 7² divides 49 | holds | — |
| 12.1 (ii) | K = ℚ(∛2), N = ℚ(∛2, ω), p = 3: e(w \| 3) = 6, I(w) = S₃; p = 2: e(w \| 2) = 3, I(w) = A₃ | 3-cycle: ind = 2 ≤ Σ(e−1)f = 2 at both primes; 3² and 2² divide 108 = 2²·3³; a transposition (in I(w) at 3): ind = 1 | holds | — |
| 12.1 (ii) | degenerate: K = ℚ | one embedding, ind = 0 for every γ₀; disc = 1 has no prime divisor, so the statement is vacuous | holds | — |
| 12.1, extension | γ ∈ Aut(A/ℚ) with γ restricted to N equal to γ₀ | every τ : K → A has image in N, so γ∘τ = γ₀∘τ; #Hom(K, A) = #Hom(K, N) = [K:ℚ] | holds | wording |
| 10.3 Check with the Tau Ceti count | ℚ(√2, √3): d = (2, 3); negative: d = (2, 8) | products 2, 3, 6 are not squares; 𝔽₂² has 5 subspaces = 5 subfields (ℚ, ℚ(√2), ℚ(√3), ℚ(√6), the whole field). For (2, 8), 2·8 = 16 is a square and ℚ(√2, √8) = ℚ(√2) has 2 subfields, not 5: the hypothesis is needed. | holds | name added |
| `NumberField.abs_discr_gt_two` in the Checks of 12.2 and 13.2 | degree 1; degree 2 | ℚ: abs(disc) = 1; least quadratic abs(disc) = 3 > 2 | holds | listed |
| Summary and scope: who supplies the height | Mathlib and Tau Ceti at the pins | `absLogHeight₁` is a def in Mathlib/NumberTheory/Height/NumberField.lean:145; `absLogHeight₁_eq_div`, `_eq_of_minpoly_eq` and `_natCast` are in TauCeti/NumberTheory/Height/NumberField.lean:417, 480 and 540 | true | wording |
| needs of 7.7, 7.8, 7.9 and 7.14 | base §2.2 on main | it defines size over a subset of a commutative ring, the polynomial reading over variables, and size as degree plus coefficient sum | true | §2.2 added |

## For the maintainer

- **Ownership.** No new construction was added, so no ownership question arises. The new citations are base §2.2 (on main), one Tau Ceti declaration and one Mathlib declaration, all checked at the pins. The overlap report lists no open pull request that changes this folder or drops an id it cites.
- **Ids.** No id of this roadmap changed, and no Lean name changed.
- **Sources.** None were fetched. No `needs-references.toml` was written.
- **Size rules.** The rules of 7.4 can move to the base as §2.10 at the port (see ~2a/N01 above). Inside the package lane the move is blocked by the section check.
