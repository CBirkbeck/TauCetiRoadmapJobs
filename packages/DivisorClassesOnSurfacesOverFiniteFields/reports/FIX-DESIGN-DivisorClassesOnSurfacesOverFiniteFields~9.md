# Repair report: FIX-DESIGN-DivisorClassesOnSurfacesOverFiniteFields~9

This round answers REV-DESIGN-DivisorClassesOnSurfacesOverFiniteFields~8. That review has two findings, F01
and F02, and one small correction, C01. It has no format notes.

Files changed:

- `packages/DivisorClassesOnSurfacesOverFiniteFields/design/README.md`;
- `packages/DivisorClassesOnSurfacesOverFiniteFields/design/plan.json`;
- `packages/DivisorClassesOnSurfacesOverFiniteFields/sources.toml`: locators of KAH23 and CTS09, and
  `cited_for` of CTS09.

The package is at the design stage and has no `Suggested.lean`. No elaboration and no `#check` comparison
were run.

## F01 (P2) — applied

**Old → new.** §3.2 route: "an alteration of a smooth compactification" → a proper compactification `X₀`
(Nagata), an alteration `π : X̃ → X₀` with `X̃` smooth projective, and a dense open `U ⊆ X` over which `π` is
finite flat of degree `d`; then KAH23 Proposition 2 (b), Lemme 3 (`d⁻¹` times the trace) and
Proposition 2 (a).

**Why the finding is right.**

- KAH23 (arXiv v3), proof of Théorème 1, printed p. 7 (KAH23 lines 228–235), starts from a dense open
  immersion `X ⊂ X₀` with `X₀` **proper**. It alters `X₀`, takes `U ⊆ X` over which `π` is finite and flat,
  and runs Proposition 2 b), Lemme 3, Proposition 2 a). That is lines 233–235; Lemme 3 is at lines 163–168,
  with the retraction `(1/deg f) f_*`.
- SchemeAndStackFoundations §4.19 (`alteration_theorem`) makes the *source* `X̄_1` regular and projective. It
  never makes the target smooth.
- Nothing in the design supplied a smooth compactification of an arbitrary smooth variety. That would be
  resolution of singularities in every dimension.

**New suppliers, all on main and checked there.**

- EtaleCohomologyFoundations §G.2 (`nagataCompactification`: separated finite type over a qcqs base).
- EtaleCohomologyFoundations §0.8 ("Algebraic finite traces": finite locally free trace, composite with
  pullback = rank, norm description on Kummer classes).
- SchemeAndStackFoundations:
  - §3.5 (norms along finite locally free maps, `Norm(π^*N) = N^{⊗d}`);
  - §4.12 (`generic_flatness`);
  - §4.16 (`IsAlteration`: finite over a nonempty open);
  - §4.13 (`regularLocus_eq_smoothLocus` over a perfect field);
  - §0.9 (limits).

**Same pattern, repaired.** The finding's suggested repair keeps "after a finite purely inseparable
extension" as the reason `X̃` is smooth. That step has a gap of the same kind as the finding: §4.19 gives
`X̄_1` regular, not smooth, over an imperfect field, and §4.19's own Check (`y² = x^p − t`) shows the
difference. The route now runs §4.19 over the perfect closure, where regular means smooth (§4.13). It then
descends the alteration to a finite purely inseparable extension (§0.9).

No other place in the README or `plan.json` uses a smooth compactification; I grepped "compactification" in
both.

**Other edits for this finding.**

- §3.2 Locators and *Needs:*, the Layer 3 Dependencies, Scope and ownership, and the
  EtaleCohomologyFoundations and SchemeAndStackFoundations contracts.
- `plan.json` 3.2: locator, prerequisites, and the new test `degreeOfCover`. The plan's supplier list now
  includes §§0.8 and G.2, and §§0.9, 4.12 and 4.16.
- New §3.2 Check *The degree of the cover*: the squaring map of `ℙ¹`, with `ℓ = 2` and `q` odd.

The statement of §3.2 is unchanged.

## F02 (P2) — applied

**Old → new.** §3.3 (b): "`(C_ℤ)(X, ℓ)` for every smooth projective `X`" → for every smooth **proper** `X`
over a finite field, the `ℤ_ℓ`-span of `cl_X(Pic X)`, with the Kummer map stated, is the Frob-fixed submodule
of `H²(X_k̄, ℤ_ℓ(1))`, by the Kummer argument from §3.2 (b). The Summary headline follows; projectivity is
kept for one-cycles and semisimplicity.

**Why the finding is right.**

- Filed §14 (a) states the rational assertion for smooth proper varieties over finitely generated fields "and
  over finite fields with ℤ_ℓ".
- OAI26TCD Corollary 14.1, printed p. 74 (OAI26TCD lines 3679–3684), keeps "smooth proper" for the integral
  divisor assertion.
- The design carried the integral part only for smooth projective `X`: §1.2's predicates, and
  MotivesAndAlgebraicCycles §7.2, whose domain is smooth projective.

The rational smooth proper assertion was already present, through §3.2 (b) in §3.3 (a).

**The route, without the projective-only predicates of §1.2.** The argument is CTS09 §2, Remarques 2.2, 3,
printed p. 5 (CTS09 lines 189–208), written there for projective `X`. It is run over `k`.

1. *Hochschild–Serre* (SchemeAndStackFoundations §2.15), with `cd Γ = 1`. It gives
   `0 → H¹(Γ, H¹(X_k̄, ℤ_ℓ(1))) → E → HZ^Γ → 0`, where `E = lim H²(X, μ_(ℓⁿ))` (EtaleCohomologyFoundations
   §F.4.2).
2. *The first term is finite.* Frobenius on `H¹` of a proper smooth variety has weight `1`
   (DeligneWeightsAndPurity §7.15 (ii)).
3. *Kummer sequences on `X`* (SchemeAndStackFoundations §2.11). The span `P` of `Pic X` in `E` is the kernel
   of `E → T_ℓ H²(X, 𝔾_m)`, so `E/P` is torsion-free.
4. *Conclusion.* By (a), `HZ^Γ/M` is torsion. So `E/P` is torsion modulo a finite group, hence zero, and
   `M = HZ^Γ`.

This uses only properness and smoothness, and it rests on the rational result of §3.2 (b), as the finding
asks. It needs no Picard variety and no Lang's theorem.

**Other edits for this finding.**

- New Check *Why the route of (b) needs properness*: `𝔾_m`, where `E/P = ℤ_ℓ ≠ 0`.
- §3.3 Locators, now with OAI26TCD p. 74/75 for (b) and CTS09.
- §3.3 *Needs:*, the Layer 3 Dependencies and Examples.
- Scope: one clause saying §3.3 (b) extends §7.2's integral statement beyond the projective domain.
- The DeligneWeightsAndPurity contract: §7.15.
- `plan.json` 3.3: statement, hypotheses, locator, prerequisites, and the new test `properness`.
- `sources.toml` CTS09: locator, and `cited_for` gains `3.3`.

Projectivity stays on (c) and on §3.4, as the finding asks.

## C01

C01 is not disputed and needs no edit. The proposed SchemeAndStackFoundations §2.26 is still the next free id
on main. Pull requests #7673, #7685 and #7710 each add a different §2.26. As C01 itself says, the second to
merge renumbers its addition and its citations; none of those sections is cited here as a supplier.

## Checks run

**Dependency gate** (final run): no UPWARD and no CYCLE line.

```
candidate: DivisorClassesOnSurfacesOverFiniteFields is not in the merge order yet; checked as if placed after ArithmeticTensorPricesPartII (the intake inserts it when its design is accepted)
depcheck: 75 roadmaps, 284 edges, 0 problem(s)
```

**Section gate:** no CYCLE, UNRESOLVED, HELD, NO-NEEDS or UNSECTIONED line.

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ArithmeticTensorPricesPartII (#6991 at 571f6d5); SpectralPointsOfPlacedTensors (#6836 at ccb2323)
sections: 0 finding(s) against 5b28a75a41bf (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

**Other checks.**

- The worker's `design.validate_plan` on the edited `plan.json` returns `[]`. The design summary reads:
  10 layers, 42 targets, 73 tests, 2 gaps (2 for suppliers).
- `plan.json` round-trips byte for byte as `json.dumps(indent=1, ensure_ascii=False)` plus a final newline.
- The added lines contain no `$`, no HTML comment, no gap wording, no line locator and no machine path.

## Supplier citations added in the changed sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 3.2 | EtaleCohomologyFoundations §G.2 | yes, main | yes: every separated finite-type morphism to a qcqs base is compactifiable; dense replacement | applied to `X → Spec K`; the closure of `X` is integral |
| 3.2 | EtaleCohomologyFoundations §0.8 | yes, main ("Algebraic finite traces") | yes: trace for finite locally free maps, composite with the unit is the rank, norm description on Kummer classes for invertible `n` | passed to the limit over `n` |
| 3.2 | SchemeAndStackFoundations §0.9 | yes, main | yes: limits and spreading out | descends the alteration from the perfect closure |
| 3.2 | SchemeAndStackFoundations §3.5 | yes, main | yes: `lineBundleNorm` along finite locally free maps; `Norm(π^*N) = N^{⊗d}` | |
| 3.2 | SchemeAndStackFoundations §4.12 | yes, main | yes: `generic_flatness` over an integral base | |
| 3.2 | SchemeAndStackFoundations §4.13 | yes, main | yes: `regularLocus_eq_smoothLocus` over a perfect field | |
| 3.2 | SchemeAndStackFoundations §4.16 | yes, main | yes: `IsAlteration` is finite over a nonempty open | |
| 3.2 | SchemeAndStackFoundations §4.19 | yes, main | yes, with a proper target: `X_1` is proper, so `j` is also closed and `X_1` is regular projective | the target is not made smooth, and none is asked |
| 3.3 | EtaleCohomologyFoundations §§0.9, F.4.2, F.4.4, F.4.6 | yes, main | yes: Kummer Chern class, `RΓ(K_ℤℓ) ≅ Rlim RΓ(K_n)`, finite generation over a separably closed field, continuous action | |
| 3.3 | SchemeAndStackFoundations §2.11 | yes, main | yes: `0 → Pic/n → H²(μ_n) → Br′[n] → 0` on every scheme | |
| 3.3 | SchemeAndStackFoundations §2.15 | yes, main | yes: Hochschild–Serre and the field comparison | |
| 3.3 | DeligneWeightsAndPurity §7.15 | yes, main | yes: (ii) for proper smooth `X₀`, the eigenvalues on `Hⁱ` are Weil `q`-numbers of weight `i` | |

## Adversarial pass (changed statements)

| statement | instances | values | result | change |
|---|---|---|---|---|
| §3.2 route, proper compactification | `X = 𝔾_m`; `X` = the projective cone over a smooth plane cubic minus its vertex | `X₀ = ℙ¹`, `π = id`, `d = 1`. For the cone, `X₀` is the projective cone, singular at the vertex; the blow-up there is a projective alteration of degree `1`, finite over `X₀ ∖ {vertex} ⊇ X` | route runs with a singular `X₀`; no smooth compactification is used | applied |
| §3.2 trace normalization | `π : ℙ¹ → ℙ¹`, `[x:y] ↦ [x²:y²]`, `q` odd, `ℓ = 2` | `π^*cl(O(1)) = 2·gen`; `tr(cl π^*O(1)) = cl(O(1)^{⊗2}) = 2·cl(O(1))`; `tr∘π^* = 2`; one geometric point over `[0:1]` | `1/2 ∈ ℚ_2`, `∉ ℤ_2`: the step is rational only | Check added |
| §3.2 imperfect field | `y² = x^p − t` over `𝔽_p(t)` (SSF §4.19 Check) | regular, not smooth; over `k(t^{1/p})` singular at `u = y = 0` | §4.19 alone gives regular `X̄_1`; perfect closure + §4.13 + descent gives smooth | route made explicit |
| §3.3 (b) degenerate | `X = ∅`; `X = Spec k` | `Pic = 0`, `HZ = 0`; `E = H¹(Γ, 0) = 0` | `0 = 0` | — |
| §3.3 (b) `ℙ¹` | `X = ℙ¹_k` | `H¹(ℙ¹_k̄) = 0`, so `E = HZ^Γ = ℤ_ℓ`; `P = ℤ_ℓ·cl(O(1)) = E` | `M = ℤ_ℓ = HZ^Γ` | — |
| §3.3 (b) torsion | Enriques surface, `p ≠ 2`, `ℓ = 2` | `HZ_tors = ℤ/2·cl(ω)`; `E/P` torsion-free forces the torsion into `P`; `ω` is defined over `k` | torsion class in the span, as `(C_ℤ)` requires | — |
| §3.3 (b) finite first term | `X = E × E′` over `𝔽_2`, traces `a = 1`, `b = −1` | `H¹(X_k̄, ℤ_ℓ(1)) = T_ℓE ⊕ T_ℓE′`; coinvariants `E(𝔽_2)[ℓ^∞] ⊕ E′(𝔽_2)[ℓ^∞]`, of orders dividing `2 + 1 − 1 = 2` and `2 + 1 + 1 = 4` | finite, as §7.15 predicts | — |
| §3.3 (b) properness | `X = 𝔾_m` over `𝔽_q` | `H¹(1) = ℤ_ℓ` with trivial Frob (untwisted eigenvalue `q`); `H¹(Γ, ℤ_ℓ) = ℤ_ℓ`; `HZ = 0`, `E = ℤ_ℓ`, `P = 0`, `T_ℓ Br(𝔾_m) = ℤ_ℓ` | `E/P = ℤ_ℓ ≠ 0`; §7.12's bound "weights ≥ 1" does not exclude weight 2 | Check added |
| §3.3 (b) projective agreement | `X` smooth projective | the new assertion is the definition of `(C_ℤ)(X, ℓ)` in §1.2 | agrees with the old (b) | — |
| Summary headline | `X` smooth proper; `X` projective of pure dimension `e`; `ℙ² ⊔ ℙ¹` | rational: §3.2 (b) through §3.3 (a); integral: §3.3 (b); one-cycles only for projective pure-dimensional `X` (§3.4 Check `ℙ² ⊔ ℙ¹` gives `ℚ_ℓ ⊕ 0 ≠ ℚ_ℓ²`); semisimplicity, §3.3 (c), projective | hypotheses equal those of the layers | reworded |

## Notes for the maintainer

- No name that another roadmap cites has changed. No supplier addition changed.
- The two supplier units are still as earlier rounds settled them: SchemeAndStackFoundations §2.26 and
  JacobianChallenge §E.8.
- The new supplier sections are all on main: EtaleCohomologyFoundations §§0.8, G.2;
  SchemeAndStackFoundations §§0.9, 4.12, 4.13, 4.16; DeligneWeightsAndPurity §7.15. They add no upward edge,
  as the gate confirms.
- The two gate runs of this round reported different totals (73 roadmaps and 263 edges, then 75 and 284).
  Both reported 0 problems; the final run is quoted above.

## Beyond the filed text

- The §3.2 Check *The degree of the cover* (squaring map of `ℙ¹`, `ℓ = 2`), and the `plan.json` test
  `degreeOfCover`.
- The §3.3 Check *Why the route of (b) needs properness* (`𝔾_m`), and the `plan.json` test `properness`.
- The explicit Kummer route of §3.3 (b) through DeligneWeightsAndPurity §7.15, and the explicit compactification
  and descent route of §3.2. These come with the supplier sections listed above.

## Doubts about the filed text

None.

## Filed text

| filed section | where | status |
|---|---|---|
| 14 (a) | §3.3 (a) with §3.2 (b) (rational, smooth proper); §3.3 (b) (integral over finite fields, smooth proper); Summary | reworded: the integral clause is now carried at its filed generality, smooth proper varieties over finite fields, instead of smooth projective only |
| 14 (c) | §3.3 (c), §3.4 | same: projectivity kept for one-cycles and semisimplicity, as filed |
