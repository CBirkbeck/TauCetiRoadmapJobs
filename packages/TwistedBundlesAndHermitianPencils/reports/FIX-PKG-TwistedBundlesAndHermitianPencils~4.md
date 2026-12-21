# FIX-PKG-TwistedBundlesAndHermitianPencils~4

This round repairs the package review `REV-PKG-TwistedBundlesAndHermitianPencils~3`. That review has
one finding (F01, P2), no small corrections and no format notes.

Files changed, all under `packages/TwistedBundlesAndHermitianPencils/`:

- `README.md`: one new API bullet in 4.2, and one clause in the route of 5.3.

`Suggested.lean`, `metadata.toml`, `sources.toml`, `design/plan.json`, `additions.json` and the
units under `additions/` are unchanged.

## F01 (P2) — applied

Old: 4.2 defined "strong at ℓ" through the germs ("for all sufficiently divisible n"). It omitted the
filed §4(b) remark. New: 4.2 gains a bullet "Fixed-model criterion". It holds for every prime ℓ,
including ℓ = p. For each model (F, X₀, φ) with #F = p^e, X is strong at ℓ exactly when, for every
positive multiple n of e, ν_n^* fixes no nonzero vector. The bullet carries the proof. The route of
5.3 now cites the criterion.

**Verification.** The finding is right. Filed §4(b) states the criterion as a T1 remark, and the
README stated it nowhere. The last bullet of 4.1 is only the Galois-to-ν_n direction for classes
of Hⁱ(X, ℚ_ℓ(1)). The criterion follows from 4.1 as the review says:

- *Forward.* A model's family (ν_n), defined for e | n, represents the germ (4.1, "Two models of X
  give the same F_n and ν_n for all sufficiently divisible n"). Strongness therefore gives N with
  e | N such that ν_m^* has no nonzero fixed vector for every positive multiple m of N. For one fixed
  model, ν_n^r = φ ∘ (id × Spec σⁿ)^r ∘ φ⁻¹ = φ ∘ (id × Spec σ^(rn)) ∘ φ⁻¹ = ν_(rn), exactly and not
  only eventually. So x with ν_n^*x = x satisfies ν_(Nn)^*x = (ν_n^*)^N x = x, and Nn is a positive
  multiple of N, so x = 0.
- *Reverse.* This is the definition on this model's family with N = e.
- *ℓ = p.* Neither direction divides by anything, so ℓ = p needs no separate case.

The review's suggested wording is mathematically right. I applied it in the README's notation: the
model is the triple (F, X₀, φ) of 4.1, and ν_n is conjugated by φ. I also added one sentence that
the condition at n = e alone is weaker, from the review's −1 test.

**Pattern.** I searched the README for every use of strongness through a fixed model:

- **5.3, route.** A Galois-fixed y gives a vector fixed by ν_n^* for every positive multiple n of
  [F : 𝔽_p], and the route concluded "zero by strongness". It now says "zero by the fixed-model
  criterion of 4.2 for the model X₀ of X". That is the exact step used: it needs a vector fixed at
  one multiple of e, not at a sufficiently divisible n. The *Needs:* line already lists 4.2.
- **5.3, third Check (the converse under semisimplicity).** It uses the reverse direction for the
  models X₀ ×_F F′. It is correct as written and needs no change.
- **4.2, first bullet; 5.1; 5.2.** They use the germ form only and are unchanged.

## Checks run

All commands were run from the worker directory or from the content checkout. Paths are shown
relative to them.

**Lean**, `lake env lean <Suggested.lean>` from the content checkout (the file is unchanged):

```
…/Suggested.lean:62:8: warning: declaration uses `sorry`
```

That is the only message: one theorem with `sorry`. There is no other diagnostic, no `set_option`
and no sorry'd data. No `TauCeti.*` object file was missing, so nothing was built.

**Depcheck**, `tauceti-roadmap … gate --depcheck <README> --name TwistedBundlesAndHermitianPencils --order board/merge-order/ORDER.txt --movable --content content`:

```
depcheck: 66 roadmaps, 238 edges, 0 problem(s)
```

There is no UPWARD line and no CYCLE line.

**Sections**, `tauceti-roadmap … gate --sections <README> --name TwistedBundlesAndHermitianPencils --content content`:

```
sections: 0 finding(s) against c1c913c51960 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

**Citation leads** (the worker's resolve list): there are two, SchemeAndStackFoundations §2.26 and
GroupSchemesOverABase §4.10. Both are this package's own supplier additions (`additions.json`), as in
the previous rounds. This round adds no cross-roadmap citation.

## `#check` pass

I put `#check @TauCetiRoadmap.TwistedBundlesAndHermitianPencils.exists_pow_eq_pow_of_numericallyTrivial`
after a copy of `Suggested.lean` in a scratch file and elaborated it once:

```
∀ (k : Type u_1) [inst : Field k] [IsAlgClosed k] {X : Scheme} (x : X ⟶ Spec ↧k) [IsProper x],
  ∃ m, 0 < m ∧ ∀ (a : TauCeti.AlgebraicGeometry.LineBundleClass X),
    TauCeti.AlgebraicGeometry.LineBundleClass.NumericallyTrivial k x a → ∀ (n : ℕ), ↑n ≠ 0 → ∃ b, a ^ m = b ^ n
```

This matches README 0.1: k algebraically closed, X proper, m ≥ 1 depending only on X, and n
invertible in k. Nothing changed. The new 4.2 bullet introduces no backticked name.

## Adversarial pass on the changed statements

Here ν_n is the automorphism of one fixed model, Fix(·) is the subgroup of fixed vectors in
T_ℓ H²(X, 𝔾_m), and "crit." is the fixed-model criterion.

| statement | instances tried | values on the two sides | result | change |
|---|---|---|---|---|
| 4.2 crit., forward | ν_e^* = −1 on T_ℓ ≅ ℤ₃ (test operator) | Fix(ν_e) = 0, Fix(ν_(2e)) = ℤ₃. For every threshold N with e ∣ N, 2N is a multiple of N with ν_(2N)^* = (−1)^(2N/e) = 1, so X is not strong. The criterion fails at n = 2e. | both sides false: agree | "n = e alone is weaker" sentence added |
| 4.2 crit., same test at ℓ = 2 | −1 on ℤ₂ | −x = x gives 2x = 0, so x = 0 (torsion-free); Fix(ν_(2e)) = ℤ₂ | agree; no division by 2 or by p is used | none |
| 4.2 crit., degenerate | X = ∅, Spec k, a curve; ℓ = p and ℓ ≠ p | T_ℓ H²(−, 𝔾_m) = 0 (2.1(d)), so Fix = 0 for every n on both sides | both true | none |
| 4.2 crit., n = 0 | admitting n = 0 | ν_0 = id, so Fix(ν_0) = T_ℓ, which would force T_ℓ = 0. The criterion uses positive multiples only, as the definition does. | the convention is consistent | none |
| 4.2 crit., model independence | X = Spec k ⊔ Spec k with the models Spec 𝔽_p ⊔ Spec 𝔽_p (e = 1) and Spec 𝔽_(p²) over 𝔽_p (e = 1, ν_1 swaps the points); abstract variant with the second model's ν_1^* = −1, so ν_2^* = 1 in both models | T_ℓ = 0 gives both true. In the variant both criteria fail at n = 2. | agree | none |
| 4.2 crit., exact power law | one model, r = 3 | (id × Spec σⁿ)³ = id × Spec σ^(3n), because Spec is functorial and σⁿ ∘ σⁿ ∘ σⁿ = σ^(3n) | exact for one model | none |
| 4.2 crit., a geometric instance with T_ℓ ≠ 0 | X = E × E′ over 𝔽̄_p, E, E′ ordinary and not isogenous over 𝔽̄_p, model over 𝔽_q | ρ = 2, b₂ = 6, so V_ℓ H²(X, 𝔾_m) has dimension 4, with eigenvalues of σ^n equal to (q/(α_iβ_j))^(n/e). These are roots of unity only if E and E′ become isogenous (Tate's isogeny theorem). | Fix = 0 at every multiple, so strong, and the criterion holds | none (no Check added: Tate's isogeny theorem is not a supplier here) |
| 5.3 route, criterion use | non-split quadric over 𝔽_q (5.3 Check) | T_ℓ = 0, so the fixed vector ℓ^aκ_ℚ(y) = 0; y = a + b ∈ N(X) | agrees with the Check | none |
| 5.3 route, which n | y fixed by Gal(F̄/F), e = [F : 𝔽_p] | fixed by ν_n^* for every multiple n of e (4.1); the criterion needs one such n | the step is now exact | clause changed |

## Supplier citations in the changed text

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 4.2 (new bullet) | §4.1 (this roadmap) | here | yes: the models, ν_n = φ ∘ (id × Spec σⁿ) ∘ φ⁻¹ for e ∣ n, ν_(mn) = ν_nᵐ, and agreement of models for all sufficiently divisible n | no cross-roadmap citation |
| 5.3 (route clause) | §4.2 (this roadmap) | here | yes: the new bullet, forward direction | Needs already lists 4.2 |

## Beyond the filed text

- In 4.2, one sentence: the condition at n = e alone is weaker than strongness (the −1 test). This
  is a remark on the quantifier, not a target.
- In 5.3, the route now names the criterion as the step it uses.

## Doubts about the filed text

None new. The doubt recorded in the previous round still stands: the F_n-form equivalence also holds
at ℓ = p.

## For the maintainer

- No name that another roadmap cites changed, and no section id changed. The new bullet sits inside
  §4.2.
- The accepted design's §4.2 has no fixed-model criterion. The package had therefore carried filed
  §4(b)'s remark as not carried, and this review raised it. I added it as an API bullet of §4.2: it
  is a consequence of 4.1 and needs no new section, supplier or Lean declaration.
- Ownership against open pull requests: nothing new is constructed here. The criterion is a property
  of this roadmap's own strongness predicate, so no owner search was needed.
- The port lines for the two supplier additions are as listed in the previous report.

## Filed text

| filed section | status |
|---|---|
| §4(b), the definition of "strong at ℓ" | corrected: F03 (REV-PKG~2), unchanged this round (4.2, every prime ℓ) |
| §4(b), the T1 remark (fixed-model criterion: X is strong at ℓ iff no nonzero x ∈ T_ℓ Br X is fixed by (id_(X₀) × Spec σ_n)^* for any positive multiple n of [F : 𝔽_p]) | reworded: 4.2, bullet "Fixed-model criterion", with the model φ and every prime ℓ; carried after F01; used in the 5.3 route |

No other filed section was touched.
