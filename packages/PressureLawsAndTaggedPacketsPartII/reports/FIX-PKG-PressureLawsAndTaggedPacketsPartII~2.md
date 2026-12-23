# FIX-PKG-PressureLawsAndTaggedPacketsPartII~2

One review, REV-PKG-PressureLawsAndTaggedPacketsPartII: one finding (F01, P2), one small correction (C01), two format notes (N01, N02). F01 is applied. C01 is disputed, with the gate's refusal as evidence. N01 and N02 are applied.

## F01 (P2) — applied

Verified on ArithmeticTensorPrices (on main), §§3.1, 4.1 and 4.2. 1.13's height ("|x| ≤ 2^k, 2^k·x ∈ ℤ") is exactly the dyadic height of §3.1. "b-close to 2^b·ℤ" is §3.1's b-closeness to 0, with g ∈ ℤ for reals (§3.1, third bullet). A pure kernel between dense layouts is a restriction by one matrix per party. The two quantifier substitutions of the review hold (computed below). So on dyadic tensors on a finite set of ≥ 2 parties, 1.13(b) is ⪯₂.

Changes:
- 1.13(a): the height and closeness bullets now name ArithmeticTensorPrices §3.1. A paragraph after (b) says it is ⪯₂ of §4.1, extended in three ways, and gives the two substitutions. (c) is called the analogue of §4.2 (§4.2 asks it only on nonzero 0/1 tensors; (c) asks it on all rational tensors).
- The Check *Reflexivity* now names the Check *Degenerate* of §4.1.
- *Needs* of 1.13 and Layer 1 Dependencies: "ArithmeticTensorPrices §§3.1 and 4.1" added.
- Conventions "Two meanings of 'modular price'" and the Boundary: rewritten so that they separate the two notions and state how they are related, instead of denying a relation.
- Scope and ownership: this roadmap owns "the extension of ⪯₂ … (modular comparison)". It cites §§3.1 and 4.1.
- Exact supplier contracts: §3.1, §4.1 and §4.2 (the last named only).
- Summary supplier clause: now names the comparison as well.

Same pattern elsewhere: no other section restates ArithmeticTensorPrices material. 2.8 already cites its §2.5, and 2.9's route speaks of "modular tables" in prose only.

## C01 (small correction) — disputed

The fix asked for is to write the 1.4 Needs line as "AmenableGroups §§9.2 and 9.7". The review makes this conditional: "Once the unit stands in AmenableGroups". It does not stand there yet. §9.7 is this package's own addition (`additions/amenable-commutative-semigroup-means.md`), and AmenableGroups on main ends Layer 9 at §9.6.

The section gate reads suppliers on main. I made exactly the requested change on a scratch copy of the README and ran the gate on it. It refused the line:

`UNRESOLVED: TauCetiRoadmap/PressureLawsAndTaggedPacketsPartII/README.md:191: AmenableGroups §9.7: not in the README` — `sections: 1 finding(s) … (CYCLE, UNRESOLVED … block)`.

So the Needs line keeps the layer form ("AmenableGroups Layer 9 (its section on invariant means on commutative semigroups)"), which the gate accepts. The number §9.7 is still written where the gate does not read Needs: in the route, the status, the Dependencies prose and the supplier contracts. Once the worker applies the unit to AmenableGroups at the port, the line can read "AmenableGroups §§9.2 and 9.7".

## Format notes applied

- **N01.** Deleted the three "Route detail: … read in full …" lines of 2.9, 3.10 and 3.11. They record how the text was written, not mathematics. The T2 statuses still say what each route covers.
- **N02.** Verified at the pin (`#check` on ℂ_p in a scratch file): `RingHom.padicPrime`, `RingHom.mem_padicPrime_iff` and `RingHom.norm_pow_localDegree` (TauCeti/NumberTheory/NumberField/FinitePlace/Padic/Embedding.lean) apply to ι : K →+* `PadicComplex p`. `FinitePlace.localDegree` is e·f (TauCeti/NumberTheory/NumberField/PlacesOver/Ramification.lean).
  - The kernel step of 2.8(b) now says that (p, ι) lies over the prime 𝔭 = {x : |ι(x)| < 1} and that |ι(x)| = p^(−v_𝔭(x)/e_𝔭), naming these declarations and Mathlib `NumberField.FinitePlace.mk`.
  - They are added to the 2.8 Needs line.
  - "From Tau Ceti" now lists them, in place of "No declaration is consumed".
  - The "From Mathlib" bullet on `NumberField.FinitePlace` no longer says it is not used.

## Adversarial pass on the changed text

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 1.13(a) height = dyadic height of ATP §3.1 | x = 3/4, k = 2; x = 1/3; x = 0; x = 5, k = 2 | 3/4: \|x\| ≤ 4, 4x = 3 ∈ ℤ, denominator 4 ≤ 4, so both hold. 1/3: 2^k/3 ∉ ℤ for every k, not dyadic, so neither. 0: height 0 in both. 5: 5 > 4, so neither. | agree | none |
| 1.13(a) closeness = ATP §3.1 b-closeness to 0 | e = 2.5, b = 1; e = 0.75, b = 1 | 2.5: \|2.5 − 2·1\| = 0.5 ≤ 0.5, so it holds (ATP Check "P-close is not near"). 0.75: \|0.75 − 2z\| ≥ 0.75 > 0.5, so it fails (ATP non-example 1.5·2^(−P)). | agree | none |
| ⪯ ⇒ ⪯₂, ε = 1/(2c) | c = 3: n = 3, 5, 6 | 2^0.5 = 1.414 ≤ 2^1; 2^0.833 = 1.782 ≤ 2^1; 2^1 ≤ 2^2. In general ⌊y⌋ ≥ y/2 for y = n/c ≥ 1. | holds for n ≥ c | k = max(⌈C⌉, 0) written, because C may be negative |
| ⪯₂ ⇒ ⪯, c′ ≥ max(c, 1/ε) | ε = 0.3, c = 2, so c′ = 4: n = 4, 7 | ⌊4/4⌋ = 1 ≤ 1.2; ⌊7/4⌋ = 1 ≤ 2.1. In general ⌊n/c′⌋ ≤ n/c′ ≤ εn. (c′n)-close ⇒ (cn)-close by ATP §3.1. | holds | none |
| pure kernel = restriction on dense layouts | J = {a, b}, f = A(x_a, y_a)·B(x_b, y_b); the kernel Π_s[x ~_s y] | Σ_y f(x, y)u(y) = ((A ⊗ B)u)(x). Π_a δ(x_a, y_a) = identity matrices, height 0, one term. | agree; Reflexivity = ATP Degenerate | none |
| 1.13(c) vs ATP §4.2 | the "analogue" sentence | §4.2: H(X) ≤ H(Y) for nonzero 0/1 tensors with X ⪯₂ Y. (c): P(L, t) ≤ P(M, u) for all rational tensors with (L, t) ⪯ (M, u). | sentence states the difference correctly | none |
| Conventions bullet, (d)–(e) | table d on {x, y} | d(x, y) = W({x, y}) = the pair distance of a price at W (ATPF II §3.2); realising steps means d(x, y) = r for each Step(x, y, r) | consistent | none |
| 2.8(b) kernel step, \|ι(x)\| = p^(−v_𝔭(x)/e_𝔭) | ℚ, p = 3, x = 9; ℚ(i), p = 2, x = 1 + i | ℚ: e = f = 1, \|9\|_3 = 3^(−2), and the finite place gives 3^(−2). ℚ(i): 𝔭 = (1 + i), e = 2, f = 1; \|ι(1+i)\|² = \|2\|_2 = 1/2, so \|ι(1+i)\| = 2^(−1/2) = p^(−1/2); N(𝔭)^(−1) = 1/2. | agree; consistent with k_𝔭 > e_𝔭β(v)/log p | none |

## Supplier citations added or changed

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.13 | ArithmeticTensorPrices §3.1 | main | yes: P-closeness with g Gaussian (g ∈ ℤ for reals), dyadic height, monotonicity in P | |
| 1.13 | ArithmeticTensorPrices §4.1 | main | yes: ⪯₂ on dyadic tensors on a finite type of ≥ 2 parties, ∀ε ∀c ∃C, ≤ 2^(εn) restrictions of height ≤ Cn; Check *Degenerate* | |
| 1.13 (prose, Conventions, Boundary) | ArithmeticTensorPrices §4.2 | main | yes: modular price, monotone along ⪯₂ on nonzero 0/1 tensors | named only, not on a Needs line |
| 2.8 | Tau Ceti `RingHom.padicPrime`, `RingHom.mem_padicPrime_iff`, `RingHom.norm_pow_localDegree` | pin | yes, elaborated at ι : K →+* ℂ_[p] | |
| 2.8 | Mathlib `NumberField.FinitePlace.mk` | pin | yes | |

## Checks

- **Lean.** `lake env lean packages/PressureLawsAndTaggedPacketsPartII/Suggested.lean` (from the content checkout): exit 0, four warnings "declaration uses `sorry`" (lines 60, 71, 105, 122), nothing else. Suggested.lean is unchanged by this round, so the elaborated types are those of `signatures.md`, with no binder lost. No Lean name was added to or removed from the README's own names (`readme_identifiers_missing`: none).
- **Dependency check:** `depcheck: 96 roadmaps, 419 edges, 0 problem(s)`. No UPWARD, CYCLE or moved line.
- **Section check:**
  - `sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPackets (#7656 at 4300cfd); ArithmeticTensorProductFormula (#7719 at f8019b2); ArithmeticTensorPricesPartII (#6991 at 571f6d5); ArithmeticTensorProductFormulaPartII (#7877 at 06f62f9)`
  - `sections: 0 finding(s) against a13636c29e86`
- **Package additions:** `package_problems` returned `[]`. `additions.json` and `additions/` are unchanged.
- **Scans:** process residue none, private paths none.
- **Citations (`roadmaps resolve`):** the only line is `AmenableGroups §9.7: AmenableGroups has no 9.7 (checked main)`. That is this package's own addition (see C01). There are no Lean names found nowhere.
- **Gate failures listed in the brief:** none.

## For the maintainer

- **ArithmeticTensorProductFormulaPartX.** It is planned to cite 1.13. It should also cite ArithmeticTensorPrices §§3.1 and 4.1 for heights, closeness and ⪯₂, and say that its comparison extends ⪯₂. Its board folder here holds a target only.
- **At the port.** Once AmenableGroups §9.7 is on main, the 1.4 Needs line can become "AmenableGroups §§9.2 and 9.7" (C01).
- **Names other roadmaps cite.** None renamed. Section ids are unchanged.
- **Ownership against open pull requests.** Checked for this change. The two-error comparison has one owner on main (ArithmeticTensorPrices), now cited. No open roadmap was found that owns the rational or layout extension.

## Filed text

| Filed section | Where | Status |
| --- | --- | --- |
| §8 Characters over places | 2.8 | (a) unchanged. The route of the added (b) names the Tau Ceti declarations for the kernel step (N02). |
| §9 Product formula from modular prices | 2.9, with the modular tables in 1.13 | Theorem unchanged. Its hypothesis, moved down to 1.13, now cites ArithmeticTensorPrices §§3.1 and 4.1 and says how its comparison extends ⪯₂ (F01). The reading note (route detail) is dropped (N01). |
| §10 Inner tolls and chip agreement | 3.10 | Statement and status T2 unchanged. The filed reading note "(Chipped read in full; …)" is dropped as process residue (N01). |
| §11 Costs from a formula | 3.11 | Statement and status T2 unchanged. The filed reading note "(Result and Ticket read in full; …)" is dropped (N01). |

No row is `corrected:`.

## Beyond the filed text

- 1.13: the paragraph relating modular comparison to ⪯₂ (the two substitutions), and the sentence relating respecting prices to ArithmeticTensorPrices §4.2.
- Supplier contract rows for ArithmeticTensorPrices §§3.1, 4.1 and 4.2, and for Tau Ceti `RingHom.padicPrime`, `RingHom.mem_padicPrime_iff` and `RingHom.norm_pow_localDegree`.
- The kernel step of 2.8(b) names those declarations and Mathlib `NumberField.FinitePlace.mk`.

## Doubts about the filed text

None new.
