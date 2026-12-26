# FIX-PKG-ResolutionInPositiveCharacteristicPartIV~3

One review, `REV-PKG-ResolutionInPositiveCharacteristicPartIV~2`: one finding (F01, P2) and one
small correction (C01). The review calls the same finding "R01" in its tables; it is F01.

## F01 (P2) — applied

§5.5, route step 1. Old: anisotropy of the reduced leading terms over `κ_K`, "then in an ultrametric
field `L ⊇ K` an integral value forces integral inputs … over `κ_L` the leading terms stay
anisotropic by 4.1(b)". New: the dominance step is stated inside one ultrametric field `L`, with
anisotropy over `κ_L`; a sentence says that for coefficients `f(a_ij)` lifting an anisotropic
presentation over `κ_K` this follows by 4.1(b) when the image of the p-basis `z` in `κ_L` is
p-independent, and not from anisotropy over `κ_K` alone. Step 2 now says where its test comes
from: step 1 in each `L_m`, the image of `z` being p-independent in `κ_(L_m)` by the hypothesis of
(a), so 4.1(b) applies. The inputs of step 1 are renamed `v_i` (they were `z_i`, the letter of the
p-basis). New Check under 5.5: the reviewer's example `K = 𝔽_p(s)((t)) ⊂ L = 𝔽_p(u)((t))`,
`u^p = s`, as the negative control.

Verification. The finding is right. For `P = (X^p, −sX^p)` over `κ_K = 𝔽_p(s)`, a zero
`(y_1, y_2) ≠ 0` of `y_1^p − s y_2^p` has `y_2 ≠ 0` (else `y_1^p = 0`) and makes `s = (y_1/y_2)^p`,
not a p-th power in `𝔽_p(s)`: anisotropic. In `L`, `v = (u/t, 1/t)`: `v_1^p − s v_2^p =
s/t^p − s/t^p = 0`, norm `0 ≤ 1`, while `‖v_1‖ = ‖v_2‖ = 2`. For `p = 2`, `−s = s` and the sum is
`2s/t² = 0`. The old sentence asserted integrality there. The source carries the correct form:
OAI26lib, AR/WoundReduction.lean, `norm_le_one_of_anisotropic_sum` (OAI26lib extraction of that
module, lines 179–185) assumes anisotropy in the residue ring of the field holding the inputs, and
`sequence_isolation` (lines 248–281) obtains it in each `κ_(L_m)` from
`eq_zero_of_leading_sum_eq_zero hz (hz' m)`, that is 4.1(b) with the p-basis kept p-independent
(lines 276–277). The filed route of §10(ii) also says "with §7(iv) in each κ_L_m". The theorem 5.5
and its Lean signature `exists_norm_gap` already carry the preservation hypothesis: unchanged.

The proof of the new step 1 (as in the source): if some `‖v_i‖ > 1`, let `N_i = ‖v_i‖^(p^(d_i))`, `t`
attain `max N_i` with `d_t` largest among those attaining it, and `c = v_t^(p^(d_t))`, `‖c‖ > 1`.
Then `Σ a_ij v_i^(p^j)/c` has norm `< 1`; the terms with `j < d_i` have norm `< 1`
(`‖v_i‖^(p^j) < N_i ≤ ‖c‖` when `‖v_i‖ > 1`, and `≤ 1 < ‖c‖` otherwise); a term with `j = d_i`
reduces to `ā_(i,d_i)·y_i^(p^(d_i))` with `y_i` the residue of `v_i / v_t^(p^(d_t − d_i))` (norm
`1`) when `N_i = ‖c‖`, and `y_i = 0` otherwise; `y_t = 1`. So `y ≠ 0` is a zero over `κ_L`.

Pattern search. Every other passage that moves anisotropy along a map was read: 4.1(b) (hypothesis
of p-independence in `L` present), 5.4(b) route ("by 4.1(b) `P` stays anisotropic over `L`", under
the stated p-independence of `φ(z)`), 5.4(a) (the image of `z` in `κ_L` p-independent), 5.6 (closure
under additive roots is a definition whose anisotropy is over `κ_K` by design; its route uses the
definition, not step 1), `ClosedUnderAdditiveRoots` and `exists_norm_gap` in `Suggested.lean`
(hypotheses as in the README). None asserts the dropped implication; no other change.

## Small corrections

C01 (the two other additions of a PadicFunctionalAnalysis §1.5, at the heads of the open pull
requests for ArithmeticTensorProductFormulaPartIII and ActivationOfProjectedProductsPartIII): true,
and it asks for no edit. PadicFunctionalAnalysis on main ends Layer 1 with §1.4 (its README, heading
`### 1.4 Finite Banach modules`, then `### Examples`), so `1.5` is the id the worker's check takes;
the unit and `additions.json` keep it. The second to merge renumbers its addition and its citations.
No change.

## Adversarial pass on the changed text

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 5.5 step 1 (new), dominance over `κ_L` | `L = 𝔽_p(u)((t))`, `P = (X^p, −u^pX^p)` read over `κ_L` | leading terms vanish at `(u, 1)`: `u^p − u^p = 0`; anisotropy over `κ_L` fails, so the statement makes no claim on `v = (u/t, 1/t)` | consistent with the counterexample | step restated |
| same | `L = 𝔽_p((t))`, `τ` one index, `P_1 = X^p − X` (`d = 1`, `a_10 = −1`, `a_11 = 1`), `v = 1/t` | leading term `y^p`, anisotropic over `𝔽_p`; `v^p − v = t^(−p) − t^(−1)`, norm `2^p > 1`: value not integral, no contradiction | consistent | none |
| same | ties: `(X^p, X)` over `𝔽_p((t))`, `d = (1, 0)`, `v = (1/t, −1/t^p)`, `p = 2, 3` | `N = (2^p, 2^p)`; the rule picks `t = 1` (`d = 1`); `y_2` = residue of `(−1/t^p)/(1/t)^p` = `−1`, `y = (1, −1)`, and `y_1^p + y_2 = 0`; indeed `v_1^p + v_2 = 0` is integral with both `‖v_i‖ > 1`, and the leading terms are not anisotropic over `𝔽_p`, so step 1 makes no claim. Picking `t = 2` instead would need `v_1 / v_2^(p^(−1))`, undefined | the tie rule (largest `d_t`) is needed; the hypothesis excludes the case | none |
| same | empty `τ` | sum `0`, integral; no `v_i` to check | vacuous, true | none |
| same | all `‖v_i‖ ≤ 1` | conclusion holds trivially; the scaling argument is not invoked | true | none |
| 5.5 step 2, test of 5.3(b) | `f_m` with `f_m(z)` p-independent in `κ_(L_m)` | 4.1(b) over `κ_K → κ_(L_m)` gives anisotropy over `κ_(L_m)`; step 1 at each index `m` where the value is integral gives integral inputs there, so the classes lie in `B` | matches source `sequence_isolation` | sentence added |
| 5.5 new Check | `p = 2, 3`; `K = 𝔽_p(s)((t))`, `L = 𝔽_p(u)((t))`, `‖t‖ = 1/2` | `‖u/t‖ = ‖1/t‖ = 2` (`u` a unit, residue `u ≠ 0`); `v_1^p − s v_2^p = 0` for both `p`; over `κ_K` a zero forces `s ∈ 𝔽_p(s)^p`, false; `κ_K` infinite, `(s)` a p-basis of `𝔽_p(s)`, its image `u^p` a p-th power in `κ_L` | the Check is true and separates the old sentence from the new one | Check added |
| 5.5(a) statement, against the new Check | the same `f` | `f` keeps no p-independence of `(s)`, so it is outside the maps of (a); the theorem makes no claim there | no conflict | none |

## Checks

- `lake env lean packages/ResolutionInPositiveCharacteristicPartIV/Suggested.lean`, from the content
  checkout: exit 0; seven `declaration uses 'sorry'` warnings, at lines 102, 137, 200, 255, 276, 302
  and 400; nothing else. No `TauCeti.*` object file was missing.
- `Suggested.lean` is unchanged in this round. The elaborated type of `exists_norm_gap` (worker's
  `signatures.md`) was compared with 5.5(a) as it now reads: the integral lifts `z`, the p-basis of
  their residues, contractivity of `f` and p-independence of the residues of `f(z_i)` are all in the
  signature, `Δ` before `L`, `f` and `g`. No binder lost; no change.
- Dependency check:

```text
depcheck: 139 roadmaps, 686 edges, 0 problem(s)
```

- Section check:

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: MetricUltraproductsOfNormedRings (#7675 at bab5dad); ResolutionInPositiveCharacteristicPartV (#7897 at 7146d9a)
sections: 0 finding(s) against d72692a4c207 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

No gate failures were listed for this round.

## For the maintainer

- No name that other roadmaps cite changed; no section id changed; `Suggested.lean`,
  `additions.json`, the shear unit, `plan.json`, `metadata.toml` and `sources.toml` are unchanged.
- PadicFunctionalAnalysis §1.5 is added by this package and by two open pull requests (and two other
  board packages, per the overlap report): the second to merge renumbers its addition and its
  citations (C01).
- The review's "For the human reviewers" section (licence of adapted formal names; closed-proof
  status of §§9.1–9.2 read but not rebuilt) lists no finding; nothing was changed for it.

## Beyond the filed text

One Check under 5.5 (anisotropy over `κ_K` does not pass to an inseparable residue extension), the
negative control of the dominance step.

## Filed text

| filed | where | carried |
|---|---|---|
| §10(ii) (norm gap), route | 5.5, route steps 1–2 | reworded; the statements are unchanged. The route sentence the README had written (anisotropy over `κ_K` concluded in any `L ⊇ K`) is corrected: F01. It now follows the filed route, which takes anisotropy in each `κ_(L_m)` from filed §7(iv) (here 4.1(b)); the filed phrase "over any ultrametric field" is carried as step 1 over any ultrametric `L`, with anisotropy over `κ_L`. |
