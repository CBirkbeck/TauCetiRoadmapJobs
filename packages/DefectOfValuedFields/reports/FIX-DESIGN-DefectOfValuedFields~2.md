# FIX-DESIGN-DefectOfValuedFields~2: repair of the design review

Files changed: `packages/DefectOfValuedFields/design/README.md`, `packages/DefectOfValuedFields/design/plan.json`,
`packages/DefectOfValuedFields/sources.toml`. There is no `Suggested.lean` at the design stage, so nothing was
elaborated and no `#check` file was run.

## F01 (P1) — applied

§4.1: "the prolongation from `K̂` to `L·K̂` is unique" → for a prolongation `W`, `L·K̂` formed in the completion of `(L, W)` is that completion, and its valuation is the only prolongation of `K̂`'s valuation restricting to `W` on `L` (unique when `K̂` is henselian). Added a route, the counterexample as a Check, and plan target 4.1 to match.

Evidence: KN line 230 states the unrestricted uniqueness and KN lines 237–239 derive it from "is the
completion", which gives uniqueness only for prolongations that restrict to the given valuation on `L`. The
reviewer's instance is correct. `K = ℚ((t))` with the composite valuation is complete, so `K̂ = K`.
`L = K(√a) = ℚ(√a)((t))` with `a ≡ 1 mod p` a non-square. Then `p ∤ 2a` and `a` is a square mod `p`, so `p`
splits in `ℚ(√a)` and `V` has 2 prolongations to `L·K̂ = L`. The restricted form holds: the two completions
of `(L, W)` agree on `L` and, by continuity and density of `K`, on `K̂`. Pattern: the other uses of §4.1 need
only the completion part, which stays true: §5.5 (`L̂ = L·K̂`, as in KN Lemma 2.9, KN line 284) and §9.1.
The only other uniqueness claim is in §1.6, and it holds under the hypothesis `[L : K] = e·f` (KN Lemma 2.11).

## F02 (P2) — applied

§8.3: "for every algebraic `L ⊇ K′` … defectless and `d(F/K) = d(L/K)/d(L·F/F)`" → defectlessness for every algebraic `L ⊇ K′`, the quotient formula for such `L` with `L/K` h-finite. The Check names its statement instead of "condition 1"; new Check `K = ℚ_p`, `L = Kᵃ`. Plan target 8.3 follows.

Evidence: KN Theorem 1.5(2) quantifies over all algebraic `L ⊇ K′` (KN lines 124–128). KN Lemma 2.22(2) assumes
`L/K` h-finite (KN lines 576–577), and the proof of Theorem 1.5 uses Lemma 2.22 for finite `L` (KN lines
611–620). When `L/K` is h-finite, `(L·F)ʰ = L·Fʰ = Lʰ·Fʰ` is finite over `Fʰ`, so `d(L·F/F)` is defined.
Pattern: §8.2 ("`L·F` defectless in `L·E`" for algebraic `L ⊇ L₀`) concerns the finite extension `L·E/L·F`, and
§8.4 asserts that an extension is unramified, not a defect. Neither takes the defect of an infinite
extension, so neither changes.

## Small corrections and format notes (all applied; none disputed)

- C01: the prime-degree bullet moved from §1.1 into the statement of §1.4, with its reason (`q = d·e·f` in
  positive integers). The plan's API item `prime_degree` moved from 1.1b to 1.4. The users (§3.3 route,
  §2.4 route) already cite §1.4.
- C02: §0.2 now cites "CN Proposition 3.3" (CN line 286). The other CN §1 citations are correct: §0.1 and §0.2
  definitions (CN lines 101–118), and the inertia-field equivalence in §10.3 (CN lines 155–157).
- C03, applied differently: §6.4 gets a bullet "Linear disjointness" with its hypotheses, a route and a Check.
  The Check is `K = 𝔽_p(t)` in `F = 𝔽_p(t^{1/p})` with `b = t^{1/p}`, where `[F(b) : F] = 1 < p`. *Needs* now
  points at that bullet. The bullet states only the case where `K` is relatively separable-algebraically
  closed and `b` is separable. The case of a relatively algebraically closed `K` is already in the pinned Tau
  Ceti (`TauCeti/FieldTheory/Minpoly/IsIntegrallyClosedIn.lean`):
  `TauCeti.IntermediateField.finrank_adjoin_simple_eq_finrank_adjoin_simple_of_isIntegrallyClosedIn` gives
  `[F(b) : F] = [K(b) : K]` for every algebraic `b`, and `TauCeti.linearDisjoint_fieldRange_of_isIntegrallyClosedIn`
  covers separable extensions. So that case is cited in §6.4 *Needs*, the Layer 6 Dependencies, Scope and
  "From Tau Ceti" rather than restated. The plan's 6.4 gained an API item, two `tauceti:` prerequisites and a test.
- C04: the §3.4 route now starts with K10a Proposition 6.4: extremality for every separable polynomial forces
  henselianity (K10a lines 2031–2091). Proposition 6.3 then reduces to henselian `K`, and the route notes that
  Lemma 2.11 needs the unique prolongation (K10a lines 515–517). Plan locator updated.
- C05: Layer 9's example `𝔽_p(t, s)/𝔽_p(t)` is replaced, since `𝔽_p(t)` is not henselian. For `p ≥ 5`, take
  `K = 𝔽_p(t)ʰ` and `F = K(s, u)` with `u² = s³ + 1` and `u ∈ 1 + t𝔽_p[[t]]`. `F` is an elliptic function field,
  not rational, separable inside `K̂`, and `F ⊆ K(s)ʰ` by §9.1. This agrees with Hensel's lemma for
  `X² − (s³ + 1)`, whose residue roots `±1` are simple.
- C06: "LocalUniformization" and "AdditivePolynomialsAndWoundUnipotentGroups" are neither on main, nor in the
  open pull-request index, nor board packages; they are only target files on the board. The Summary,
  Downstream consumers and Scope now say "a planned roadmap on local uniformization" and "a planned roadmap on
  additive polynomials". The plan's `consumers` entry was renamed the same way.
- C07: §1.5's remark now places the slip in the last line of the proof of KN Lemma 2.10 (KN line 313), not in
  the statement (KN lines 303–305).
- N01: the plan's 1.1b (the defect) is merged into target 1.1 (kind `definition`, name `defect`). The
  fundamental inequality is kept as API item `sum_ramificationIndex_mul_residueDegree_le`. The tests,
  locators and prerequisites were merged, and `target:1.1b` was renamed to `target:1.1` in 1.2, 1.4, 2.1 and
  2.2. The plan went from 48 to 47 targets and from 82 to 85 tests.
- N02: §2.5's "(d) ⇒ (a)" and §8.3's "condition 1" are now named by their statements.
- N03: the maximal purely wild extension is renamed `P` (and `P_s`) in §2.3 (tame lifting), §§6.2–6.3 and the
  LocalFieldsRamificationPartII contract, and in the plan's 6.2. `W` now means only a valuation ring.

## Questions for the author (no finding; recorded)

- KV14 Theorem 11.1: K19 cites it only by its conclusion (K19 lines 135, 758), and KV14 is settled
  `uncertified`, so its hypotheses cannot be stated from a legal text. §9.2 is unchanged.
- §5.5: "need not be finite" became "need not even be algebraic", which is the reviewer's point. Witness:
  `K = ℚ((t))` with the composite valuation and `L = Kʰ` (h-finite, infinite). `Kʰ ⊇ ℚʰ`, so `L̂ ⊇ ℚʰ((t))`.
  That field is transcendental over `K̂ = ℚ((t))`, since an element algebraic over `ℚ((t))` has its
  coefficients in a finite extension of `ℚ`.

## Checks run

Dependency check (gate), after all edits:

    candidate: DefectOfValuedFields is not in the merge order yet; checked as if placed after SkeinLasagnaModules (the intake inserts it when its design is accepted)
    depcheck: 51 roadmaps, 253 edges, 0 problem(s)

No UPWARD or CYCLE line. Citation resolution (`roadmaps resolve` on the README): cross-roadmap citations
found nowhere: none; Lean names found nowhere: none. `plan.json` round-trips byte-exact
(`json.dumps(indent=1, ensure_ascii=False)`, no trailing newline). `sources.toml` parses. Locators were added
for K10a Proposition 6.4, KN Lemmas 2.21–2.22 and CN Proposition 3.3; no new source keys and no
`needs-references.toml`.

Ownership: the new statements are the separable linear disjointness lemma and the relative uniqueness of the
completion's valuation. I searched for both by object with `roadmaps grep`, which covers main and the heads of
all open roadmap pull requests, including the 45 in the list. No roadmap states either. Tau Ceti owns the
relatively algebraically closed case, cited as above.

## Adversarial pass (new or changed statements)

| Statement | Instances | Values computed | Result |
|---|---|---|---|
| §4.1 relative uniqueness | trivial `V`; `ℚ(√2)/ℚ` at `7`, `W₁`; `ℚ((t))`, `L = K(√a)`; `K = ℚ(t)` composite, `L = K(√a)` | `L·K̂ = L`, 1 prolongation; `L·K̂ = ℚ_7`, 1; `L·K̂ = L`, 2 prolongations, 1 over `W₁`; `L·K̂ = ℚ(√a)((t))`, 2, restricting to `W₁ ≠ W₂` | holds; the old unrestricted form fails in the third case |
| §4.1 "unique when `K̂` henselian" | `ℚ_p`; `ℚ((t))` composite | complete height one ⇒ henselian, 1 prolongation; not henselian, 2 | consistent |
| §8.3 quotient formula, h-finite `L` | `K = ℚ_p`, `F = K(x)` Gauss, `L = ℚ_p(√p)`; `K = 𝔽_p(t, sᵖ)`, `L = 𝔽_p(t, s)`, `F = K(x)` | `d(F/K) = 1 = 1/1`; `d(L/K) = p`, `d(L·F/F) = p`, `p/p = 1`, product `p² ≠ 1` | holds; product form fails |
| §8.3, `L = Kᵃ` | `K = ℚ_p` | `[Lʰ : Kʰ] = ∞`; junk `0/0 = 0 ≠ 1` | formula restricted; defectlessness kept |
| §1.4 prime degree | `q = 2, p = 2`: `𝔽₂(t, s)/𝔽₂(t, s²)`; `ℚ₂(√2)/ℚ₂`; `q = 3, p = 2` | `e = f = 1, d = 2`; `e = 2, f = 1, d = 1`; `d ∈ {1}`, `3/2` excluded by integrality | holds |
| §6.4 linear disjointness | `K = ℚ̄ ∩ ℚ_p` in `ℚ_p`, `b = √p`; `ℚ ⊂ ℚ(√2)`, `b = √2`; `𝔽_p(t) ⊂ 𝔽_p(t^{1/p})`, `b = t^{1/p}` | `2 = 2`; `1 < 2` (not closed); `1 < p` (`b` inseparable) | holds; both hypotheses needed (Check added) |
| §3.4 Proposition 6.4 step | `ℚ` at `7`, `X² − 2`; trivial valuation | values unbounded, not henselian; values in `{0, ∞}`, henselian | consistent |
| Layer 9 example | `p = 5`; `p = 3`; `p = 2` | `x³ + 1` separable, genus 1, residue roots `±1` simple; `(x + 1)³` singular; `±1` coincide | `p ≥ 5` needed, as stated |
| §2.5 route (renamed) | `𝔽_p(t)` `t`-adic, `M = 𝔽_p((t))` | `[M : Mᵖ] = p = [ℤ : pℤ]·1 = [K : Kᵖ]` | holds |
| §6.2 `P` renaming | `ℚ_p`; trivially valued `𝔽_p(t)` | `Γ_P = ℤ[1/p]`, `κ_P = 𝔽_p`; `P_s = K`, `κ_P = 𝔽_p(t)^{perf}` | values unchanged |
| §5.5 wording | `ℚ((t))` composite, `L = Kʰ` | `L̂ ⊇ ℚʰ((t))`, transcendental over `ℚ((t))` | "not even algebraic" holds |

## For the maintainer

- No roadmap cites this package yet; no id changed meaning. The plan's target id `1.1b` no longer exists (merged
  into 1.1), and the consumer `LocalUniformization` is now "a planned roadmap on local uniformization". If the
  board's local-uniformization target becomes a roadmap, name it there.
- §6.4 now depends on two pinned Tau Ceti declarations (listed under "From Tau Ceti").
- No source text is missing.
