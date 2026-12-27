# FIX-RT-LocalDifferentsThroughEmbeddingsPartII~1

Repair of red-team round 1. Both passes (`RT-LocalDifferentsThroughEmbeddingsPartII~1a`, `~1b`) were accepted, with no F finding. They raised five small corrections and four notes. Edited: `packages/LocalDifferentsThroughEmbeddingsPartII/README.md`, `Suggested.lean` (two theorems added, docstring) and the supplier unit `additions/normalised-differents-perfect-residue.md` (one sentence). `design/plan.json`, `additions.json`, `metadata.toml` and `sources.toml` are unchanged.

## RT-LocalDifferentsThroughEmbeddingsPartII~1a/C01, RT-LocalDifferentsThroughEmbeddingsPartII~1b/N01 (small correction) — not actionable in this package: the section check refuses the signed ids on the needs lines until LocalDifferentsThroughEmbeddings and RamificationOfCompleteDiscretelyValuedFields §4a.4 stand on main

Both items ask for the exact ids on the needs lines of 1.1–1.3: `LocalDifferentsThroughEmbeddings §§…` instead of the pointer to the Dependencies, and `RamificationOfCompleteDiscretelyValuedFields §4a.4` instead of the layer-and-title form. ~1a/C01 itself times this change for the port.

Evidence. A scratch copy of the README had the requested forms on lines 98, 183 and 220 and no other change. `gate --sections` gave `18 finding(s)`:

- 16 lines `UNRESOLVED: …README.md:98|183|220: LocalDifferentsThroughEmbeddings §1.1 (§1.2, §2.3, §2.4, §3.5, §3.8, §3.9): no roadmap has that name`. The base exists only as an accepted board design: it is on neither content main nor an open pull request.
- 2 lines `UNRESOLVED: …README.md:183|220: RamificationOfCompleteDiscretelyValuedFields §4a.4: not in the README`. The section overlay applies no package addition.

The README as submitted gives `0 finding(s)`. Every id the reviewers asked for is already in the layer's Dependencies paragraph, signed (~1a checked each one).

At the port, once both suppliers are on main:
- write the signed ids on the three needs lines;
- drop the last sentence of the Conventions bullet "Citations of other roadmaps".

## RT-LocalDifferentsThroughEmbeddingsPartII~1a/C02 (small correction) — applied

Two additions:

- **"From Tau Ceti".** Gains `TauCeti.NumberField.rootDiscr_sup_eq_mul_of_isCoprime_discr` (NumberTheory/NumberField/Discriminant/Compositum.lean:80, read at the pin): intermediate fields K, F of a number field, `[IsGalois ℚ K]`, `IsCoprime (discr K) (discr F)`. It is described as used in the Checks of 1.1.
- **Dependencies of 1.1.** Old: "…for R_K, Unram and diffLog." New: adds "its Checks alone also use RamificationOfCompleteDiscretelyValuedFields §4a.4, clause (iii) of (A2), and Tau Ceti's `TauCeti.NumberField.rootDiscr_sup_eq_mul_of_isCoprime_discr`."

## RT-LocalDifferentsThroughEmbeddingsPartII~1a/C03 (small correction) — applied

Check "Law 4 without an inclusion" (1.1).
- Old: "(X² − 3 for ℚ_2(√−5) = ℚ_2(√3), with derivative 2√3)".
- New: "…with derivative 2√3 of valuation 2, ℤ_2[√3] being the integer ring as 3 ≡ 3 modulo 4)".

The values are recomputed in the adversarial pass below.

## RT-LocalDifferentsThroughEmbeddingsPartII~1a/N01 (note) — not actionable in this package: the lines it names lie outside this package's files

The note asks for two consumer entries:

- **The supplier's "Downstream consumers" entry** for this roadmap (§4a.4, with §§3a.1 and 4a.3). On the board, `additions/<slug>.md` holds only the unit, its heading and its body. The worker adds the consumer line when it applies the unit at the port. The package report already records this.
- **The base's consumer line**, which should name 1.2(c), 2.3(c), 3.5(e), 3.8(b), 3.9 rather than 3.6 and 4.12. That line belongs to the base's own design (`packages/LocalDifferentsThroughEmbeddings/design/README.md`), and this job may not edit it.

The note itself says that nothing changes in this README.

## RT-LocalDifferentsThroughEmbeddingsPartII~1a/N02 (note) — applied

The note asks for no change. The instance `numberField` has a real body. The Conventions bullet "Formal statements" names it, and the Conventions bullet "Fields and pads" defines a number field as a K ∈ Amb finite over ℚ. No edit.

## RT-LocalDifferentsThroughEmbeddingsPartII~1b/C01 (small correction) — applied

Applied by stating both bounds in `Suggested.lean`, the first of the reviewer's two options. They belong to the Summary's headline bullet, and both are statable with the file's own definitions. Leaving them out while the docstring says "every headline is statable" would be a statable-but-absent headline. New theorems after `localDiff_eq_finsum_cost`:

- `log_div_idx_le_neg_log_norm_sub` (1.2(b), OAI26lib cost_lb): for a uniformiser x ∈ 𝓞 K with ‖e x‖ = p^(−1/idx), and g ∈ inertia e with g ∉ K.fixingSubgroup, (log p)/idx ≤ −log‖e x − e(g x)‖.
- `localDiff_eq_zero_or_log_div_two_le` (1.2(b), diff_lb): localDiff = 0 ∨ (log p)/2 ≤ localDiff.

Both names now appear in README 1.2(b), in the Conventions bullet "Formal statements" and in the module docstring.

## RT-LocalDifferentsThroughEmbeddingsPartII~1b/C02 (small correction) — applied

Scope and ownership gains a bullet after PadicPeriodRings. It says that SmallRamificationAndAbelianVarietyBaseCases §1.1 states, for finite E/ℚ_p:
- the normalized different with its tower value;
- its vanishing exactly for unramified E;
- its invariance under unramified extension;
- its tame value 1 − 1/e;
- for Galois number fields, the local-to-global formula compared at law 9.

The bullet adds that the first four are cases of (A2)(i)–(iii) over K = ℚ_p, and that (A2) states them relatively and over any perfect-residue base. I read §1.1 on main. The filed text draws this same comparison.

## RT-LocalDifferentsThroughEmbeddingsPartII~1b/C03 (small correction) — applied

I read §4a.3 on main. Its statement is the completed maximal unramified base change. The Eisenstein generator appears only in its *Proof*, for Galois L/K. Changes:

- **Route of 1.2(b′)(i).** The citation is now "Serre1979, I §6, Proposition 18; Tau Ceti's `TauCeti.IsLocalRing.adjoin_eq_top_of_span_eval_eq_maximalIdeal` with the polynomial X, the residue extension being trivial; the proof of RamificationOfCompleteDiscretelyValuedFields §4a.3 uses the same…".

The same claim, that §4a.3 supplies the Eisenstein generator, stood in three more places, all repaired:

- **Needs line of 1.2.** Drops `RamificationOfCompleteDiscretelyValuedFields §4a.3`. Its statement is used nowhere. The accepted plan and the filed §2 Needs do not list it either.
- **Dependencies.** Drops "§4a.3 for the Eisenstein generator in (b′)(i)".
- **Scope bullet and supplier contract.** Now say that §4a.3 is the base change, compared in (b′)(i), and that its proof is where the generator appears.

## RT-LocalDifferentsThroughEmbeddingsPartII~1b/N02 (note) — applied

Unit (iii), last sentence of the proof.
- Old: "the two outer bounds are Tau Ceti's … divided by the ramification index".
- New: "the first two bounds are Tau Ceti's `TauCeti.ramificationIndex_sub_one_le_differentExponent` and `TauCeti.differentExponent_le_ramificationIndex_sub_one_add_natCastValuation` for `F′/F` divided by `e(F′/K)`".

This names the normalizing index exactly.

## Adversarial pass (statements added or changed)

Units are log 2 unless stated otherwise; ζ = ζ_8.

| Statement | Instances tried | Values on each side | Result | Change |
| --- | --- | --- | --- | --- |
| `log_div_idx_le_neg_log_norm_sub` | ℚ(i) at 2, x = 1 + i, g acting as conjugation | (1/2)·log 2 ≤ −log\|2i\| = log 2 | holds | none |
| same | ℚ(√3) at 3, x = √3 | (log 3)/2 ≤ −log\|2√3\| = (log 3)/2 | equality | none |
| same | ℚ(ζ) at 2, x = ζ − 1, g = σ_3, σ_5, σ_7 | 1/4 ≤ 1/2, 1, 1/2 | holds | none |
| same, without `hgK` | g fixing K | RHS −log 0 = 0 < (log p)/idx | fails, so the hypothesis is needed | none |
| same, without `hx` | x = 2 in ℚ(i) at 2, g conjugation | −log\|2 − 2\| = 0 < 1/2 | fails, so the hypothesis is needed | none |
| same, without `hg` | ℚ(i) at 5 (split, idx = 1, K ⊆ ur e), x = 2 + i with \|e(x)\| = 1/5, g ∉ inertia acting as conjugation | \|e(2 + i) − e(2 − i)\| = \|2i\|_5 = 1, so 0 < log 5 | fails, so the hypothesis is needed | none |
| same, junk values | idx | idx is a finite index ≥ 1 (README 1.2 Notation), so rpow and the division are never 0-degenerate | fine | none |
| `localDiff_eq_zero_or_log_div_two_le` | ℚ(√−3) at 2; ℚ(√3) at 3; ℚ(i), ℚ(ζ) at 2; the cubic of discriminant −23 at 23 over 𝔭₁ and over 𝔭₂ | 0; (log 3)/2 = (log 3)/2; 1 ≥ 1/2 and 2 ≥ 1/2; 0 and (log 23)/2 = (log 23)/2 | holds; equality in the tame quadratic cases | none |
| same, variant "≥ log p unless 0" | ℚ(√3) at 3 | (log 3)/2 < log 3 | the variant fails; this tame case is already a 1.2 Check | none |
| Check, law 4 (~1a/C03) | ℤ_2[√3] | disc(X² − 3) = 12 has v_2 = 2 = δ·f = 2·1, so the order is maximal; (X + 1)² − 3 = X² + 2X − 2 is Eisenstein; −5/3 ≡ −15 ≡ 1 mod 8; v(2√3) = 2 + 0 = 2, e = 2, d = 1 | localDiff = log 2 on both sides | wording only |
| Check 1.1, (A2)(iii) (~1a/C02) | ℚ_2(√2) ⊆ ℚ_2(ζ), r = 2, e = 4 | ν(L_e/K_e) = 2/4 = 1/2 ≤ 1/4 + 1; 3/2 + 5/4 = 2.75 ≥ 2 | holds | none |
| Check 1.1, law 11 equality (~1a/C02) | ℚ(i), ℚ(√5) inside ℚ(i, √5); ℚ(i) Galois; gcd(−4, 5) = 1 | \|disc\| = 4²·5² = 400, rd = 400^(1/4) = 2√5 = 2·√5 | equal, as the Tau Ceti declaration gives | none |
| Scope, SRAVBC §1.1 against (A2) (~1b/C02) | tower: ℚ_2 ⊆ ℚ_2(√2) ⊆ ℚ_2(ζ); tame: ℚ_3(√3)/ℚ_3 | 3/2 + 2/4 = 2; (iii) with r = 2, v_3(2) = 0 gives 1/2 ≤ ν ≤ 1/2, the value 1 − 1/2 | the clauses named match | none |
| Route of 1.2(b′)(i), Tau Ceti generator (~1b/C03) | ℚ_2(√2)/ℚ_2, π = √2, g = X | residue extension trivial, so `hres` holds; span{π} = maximal ideal, so `hgen` holds; ℤ_2[√2] = O | applies to every totally ramified K_e/K₀, Galois or not | citation reworded |
| Unit (iii), the first two bounds (~1b/N02) | ℚ_2(√2) ⊆ ℚ_2(ζ): r = 2, v_F′(2) = 4 | 1 ≤ δ = 2 ≤ 1 + 4; divided by e(F′/ℚ_2) = 4: 1/4 ≤ 1/2 ≤ 5/4 | holds | wording only |

## Supplier citations added or changed

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | RamificationOfCompleteDiscretelyValuedFields §4a.4 (Dependencies, Checks only) | the unit of this package (id 4a.4, `package_problems` []) | yes: (iii) the two-sided bound for a totally ramified step | used only by the first Check of 1.1 |
| 1.2 | RamificationOfCompleteDiscretelyValuedFields §4a.3 (route prose only) | yes, main | not needed: cited as a comparison with its proof | dropped from the needs line and the Dependencies (~1b/C03) |
| Scope | SmallRamificationAndAbelianVarietyBaseCases §1.1 | yes, main | a comparison, not a prerequisite | already cited at law 9 in 1.3; on main, so no edge question |

## Suggested.lean

- **Elaboration.** `lake env lean packages/LocalDifferentsThroughEmbeddingsPartII/Suggested.lean`, run from the content checkout, gives no error. It gives exactly 9 warnings, each `declaration uses 'sorry'`, at lines 172, 184, 193, 201, 210, 219, 228, 236 and 246, one per theorem. The imports are unchanged.
- **Signatures.** I put `#check @name` for all 18 declarations in one scratch copy and elaborated it once. 16 types are identical to the supplied signatures. The two new types are:
  - `∀ p [Fact p.Prime] K [FiniteDimensional ℚ ↥K] e (x : 𝓞 ↥K), ‖e ↑↑x‖ = ↑p ^ (-(↑(idx p K e))⁻¹) → ∀ g ∈ inertia p e, g ∉ K.fixingSubgroup → Real.log ↑p / ↑(idx p K e) ≤ -Real.log ‖e ↑↑x - e (g ↑↑x)‖`
  - `∀ p [Fact p.Prime] K [FiniteDimensional ℚ ↥K] e, localDiff p K e = 0 ∨ Real.log ↑p / 2 ≤ localDiff p K e`

  Both match README 1.2(b). No `variable` block is used, so no binder is lost.
- **Tau Ceti name in the README.** `TauCeti.NumberField.rootDiscr_sup_eq_mul_of_isCoprime_discr` was checked in the pinned source (Compositum.lean:80, in `namespace TauCeti.NumberField`). Its module is not imported by the file, and its object file is not built.
- **Gate scans.** I ran the worker's Python read-only. `readme_identifiers_missing` [], `scan_process_residue` [], `scan_private_paths` [], `scan_tex_residue` [], `lean_text_hits` all empty, `additions.package_problems` [].

## Dependency check

```
depcheck: 174 roadmaps, 1014 edges, 0 problem(s)
```

The count is unchanged from before the edits (1014). There is no UPWARD, CYCLE or `moved:` line.

## Section check

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPacketsPartIII (#8415 at 2c122f3)
sections: 0 finding(s) against 2c514723a5a1 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

## Notes for the maintainer

- **New Lean names.** `log_div_idx_le_neg_log_norm_sub` and `localDiff_eq_zero_or_log_div_two_le`. No existing name changed. Consumers that cite 1.2(b) by id are unaffected.
- **Supplier edge to §4a.3.** 1.2's needs line no longer names RamificationOfCompleteDiscretelyValuedFields §4a.3. The supplier edge to that roadmap stays, through §3a.1 and §4a.4.
- **At the port** (~1a/C01, ~1b/N01, ~1a/N01):
  - sign the ids on the needs lines of 1.1–1.3;
  - drop the last sentence of the Conventions bullet "Citations of other roadmaps";
  - add the supplier's Downstream consumers entry for §4a.4.
- **The base's design.** Its consumer line for this roadmap should name 1.2(c), 2.3(c), 3.5(e), 3.8(b) and 3.9 (~1a/N01).
- **Ownership against open pull requests.** Not re-checked beyond the overlap report, which lists none. This round adds no construction.

## Beyond the filed text

- The Lean theorems `log_div_idx_le_neg_log_norm_sub` and `localDiff_eq_zero_or_log_div_two_le`, which state filed §2(b)'s lower bounds.
- The supplier-contract entry for `TauCeti.NumberField.rootDiscr_sup_eq_mul_of_isCoprime_discr`.
- The clarifying clause on ℤ_2[√3] in a Check of 1.1.

## Filed text

| Filed section | Where in the roadmap | Verdict |
| --- | --- | --- |
| §1 Needs, "Already in the library and the tree" (SmallRamificationAndAbelianVarietyBaseCases §1.1 comparison) | Scope and ownership, new bullet | reworded (restored comparison) |
| §2(b), the lower bounds | 1.2(b); Lean `log_div_idx_le_neg_log_norm_sub`, `localDiff_eq_zero_or_log_div_two_le` | same |
| §2 Route, O_(K_e) = O_(K₀)[π] | route of 1.2(b′)(i), now cited to Serre and Tau Ceti, with §4a.3's proof as a comparison | same |
| §2 Needs | needs line of 1.2 (RamificationOfCompleteDiscretelyValuedFields §4a.3 dropped; the filed §2 Needs does not name it) | same |
