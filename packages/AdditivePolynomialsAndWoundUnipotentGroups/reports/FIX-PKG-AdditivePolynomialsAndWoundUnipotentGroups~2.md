# FIX-PKG-AdditivePolynomialsAndWoundUnipotentGroups~2

One review, `REV-PKG-AdditivePolynomialsAndWoundUnipotentGroups`: one finding (F01; the review's
adversarial table calls it R01), two small corrections (C01, C02) and two format notes (N01, N02).
All five are correct and all are applied. The review's sections for the human reviewers were read
and left alone.

## F01 (P2) — applied

Last Check of 2.3: "`f` and `f·τ` have the same kernel (ABCLNP26, Remark 3.4)" → "`f` and `τ·f`
have the same kernel, since `ev(τ·f) = ev(f)^q`, and so have `f` and `c·f` (compare ABCLNP26,
Remark 3.4)". It now adds the right multiple as a negative control:
`ker(f·τ) = {x : x^q ∈ ker f}`, which is `0` for `f = 1 + t⁻¹τ` over `𝔽_q(t)`.

Verification. The README multiplies by composition (Conventions, "Ring order is composition"; 1.2,
`ev(f·g) = ev(f) ∘ ev(g)`; Check of 1.2, `ev(F·a) = ev(F) ∘ ev(a)`). So `ev(f·τ) = ev(f)(x^q)` and
`ev(τ·f) = ev(f)^q`.
- `f = 1 + t⁻¹τ`, `L = 𝔽_q(t)`: `ker f = 𝔽_q·u` with `u^(q−1) = −t`, which has `q` elements.
  Suppose `x ≠ 0` and `x^q = c·u` with `c ∈ 𝔽_q^×`. Then `(x/c)^q = u`, since `c^q = c`. The
  element `x/c` of `L_s` is both separable and purely inseparable over `L(u) = 𝔽_q(u)` (because
  `t = −u^(q−1)`), so it lies in `𝔽_q(u)`. But `u` is not a `q`-th power there: a `q`-th power has
  `u`-degree divisible by `q`. Hence `ker(f·τ) = 0`.
- `q = 2`: `ker f = {0, t}`, and `ker(f·τ) = {x : x² ∈ {0, t}} ∩ L_s = {0}`, as `√t ∉ L_s`.
  `τ·f = τ + t⁻²τ²` has `ev = (x + t⁻¹x²)²`, so its kernel is `{0, t}`, equal to `ker f`. `t·f = t + τ`
  has kernel `{0, t}` too.
- The perfect case (the review's example): `L = 𝔽_9`, `q = 3`, `v² = a ∈ 𝔽_9 ∖ 𝔽_3`. The line
  `V = 𝔽_3·v` is Galois-stable, since `v^9 = ±v`. But `V³ = a·V ≠ V`, so
  `ker(f_V·τ) = Frob⁻¹(V) ≠ V`.
- Degenerate case `f = 1`: `τ·1 = 1·τ = τ`, with kernel `0 = ker 1`. The two orders agree here, so
  the Check uses a nontrivial `f`.

The source makes the same slip (ABCLNP26, Remark 3.4; ABCLNP26 lines 698–703). It claims `f` and
`fτ` have the same kernel, because Frobenius permutes every Galois-stable subspace; the two
examples above refute that. In its own convention (`τc = c^qτ`, `f ↦ Σ c_i x^(q^i)`, ABCLNP26
lines 609 and 654–666), `fτ` is `f ∘ Frob`. The README now writes "compare" for that citation.
Its `c·f` clause is correct and is kept.

Pattern search. I searched the README for every other kernel or divisor claim that multiplies by
`τ` or `F`, by "same kernel", by `ker(`, and by left or right division:
- 2.3, `1 − τ` right-divides `τ² − 1 = −(1 + τ)(1 − τ)`: correct, `1 − τ` is the right factor.
- 2.3, Prop. 3.3 route `g = q·f + r`: correct in the composition order.
- 3.4, `Q = ker(g·Fʳ)` and `Q/α_p ≅ ker(g·Fʳ⁻¹)` through `F`: correct, since `F` maps
  `{g(F^r x) = 0}` onto `{g(F^(r−1) y) = 0}` with kernel `α_p`.
- Layer 2 Example, `t + τ` normalised to `1 + t⁻¹τ`: a left scalar, which keeps the kernel.

None needed a change.

## Small corrections and format notes (applied)

- **C01** (`Suggested.lean` docstring): added that the two results the summary names "along the
  way" are intermediate results and not stated in the file. They are Russell's forms of `𝔾_a`
  (§§5.5–5.6) and Conrad's solvable structure theorem (§8.3), and the docstring says which
  definitions each would need. It does not claim they are unstatable: both could be stated with
  more definitions, which the file only makes for headline theorems.
- **C02** (8.4): verified against Con15, Prop. 5.11 and its proof (Con15 lines 1221–1232). With
  `K = k(G)` regular over `k`, 8.3 gives `(R_k(G)_split)_K = (R_k(G)_K)_split`. `R_k(G)_K` is normal
  in `G_K` (Tau Ceti `TauCeti.CommHopfAlgCat.isNormal_baseChangeHopfIdeal`,
  `…/HopfIdeal/Normal/BaseChange.lean` line 55). The split part is preserved by every automorphism,
  because it is the largest normal smooth connected (S′) subgroup. So `R_k(G)_K = R_K(G_K)` is never
  used. The edits:
  - The 8.4 route now spells this argument out.
  - 8.4's *Needs:* drops `gap:radicals-separable` and adds `isNormal_baseChangeHopfIdeal`. That name
    is also added to the Tau Ceti supplier contract.
  - The gap is removed from Layer 8's Dependencies.
  - Pattern: only 8.4 used the gap's second clause (`R_k(G)_K = R_K(G_K)`), so the gap is narrowed
    to the `R_u,k` clause that 6.6 uses. This is done in the README contract and in `plan.json`
    `gaps` (`needs`, `detail`, `title`, `neededBy` = `["6.6"]`). The Con15 "before Prop. 5.10"
    locator, which is about `R_k` and `R_us,k`, is dropped from the gap.
  - Instances checked: `GL_n` (`R_k = 𝔾_m`, central); `Res_(k′/k)𝔾_m` (`R_k = G`, split part
    `𝔾_m`, central); unipotent `G` (`R_k(G)_split = G_split`, normal by 6.4); `G = 1`.
- **N01**: the Conventions sentence on universes now says that `K` of the base-change statement of
  6.4 lies in the universe of `k`, and why nothing is lost: an (S)-subgroup of `G_K` and the chain
  witnessing (S) are defined over a finitely generated subextension, which is separable and has a
  copy in that universe. The `Suggested.lean` docstring says the same, with the reason it is
  forced: `FiniteTypeCommHopfAlgCat.baseChange` sends `{u, u}` to `{w, max w u}`, and `IsSplitPart`
  needs `{w, w}`.
- **N02**: "(ABCLNP26, Prop. 3.2, where the subspaces are `𝔽_q`-linear; …)" → "(ABCLNP26,
  Prop. 3.2, which misprints the subspaces as linear over the base field; …)". The source prints
  "F-linear subspaces" (ABCLNP26 line 677), where `F` is its base field.

## Checks

- **Elaboration**: `lake env lean packages/AdditivePolynomialsAndWoundUnipotentGroups/Suggested.lean`
  from the content repository exits 0. The output is nine warnings, all `declaration uses sorry`
  (lines 94, 121, 137, 197, 206, 217, 229, 248, 268), and no errors.
- **Signatures**: I put `#check @name` for all 16 declarations in one scratch copy and elaborated it
  once. Every type is unchanged from the elaborated signatures given with the brief (only
  docstrings changed) and agrees with its README statement. `isSplitPart_baseChange` elaborates
  with `K : Type u_1`, the universe of `k`, which the README and the docstring now state (N01).
- **Dependency direction** (verbatim): `depcheck: 51 roadmaps, 250 edges, 0 problem(s)`. No UPWARD
  or CYCLE line.
- **Full gate on a scratch copy** of README, `Suggested.lean` and `metadata.toml`: every check is
  0 (`latex`, `tex`, `readme-ids-missing`, `statement-hygiene`, `imports`, `layer-ids`,
  `depcheck`, …) except `git=1` ("not a git repository"), which comes from the copy not being a git
  checkout.
- **plan.json**: still valid JSON; only the `radicals-separable` entry of `gaps` changed. Target
  8.4's `prerequisites` outside `gaps` still list `gap:radicals-separable`; the brief does not
  allow me to edit them. The slug still exists, so the plan validator's slug check passes.

## Adversarial pass on the changed statements

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 2.3 Check, `ker(τ·f) = ker f` | `f = 1 + t⁻¹τ`, `q = 2, 3`; `f = 1` | `ev(τ·f) = (x + t⁻¹x^q)^q`, kernel `𝔽_q·u`; `{0, t}` for `q = 2`; `ker τ = 0 = ker 1` | true | new text |
| 2.3 Check, `ker(c·f) = ker f` | `c = t`, `f = 1 + t⁻¹τ`, `q = 2` | `t + τ`: `tx + x² = 0` ⇒ `x ∈ {0, t}` | true (a right scalar would give `c⁻¹·ker f`, so "left" matters) | new text |
| 2.3 Check, `ker(f·τ) = 0` | `𝔽_q(t)`, `q = 2, 3`; `𝔽_9` | `x^q = cu` forces `u` a `q`-th power in `𝔽_q(u)`, false; `√t ∉ L_s`; `V³ = aV ≠ V` | true | new negative control |
| 8.4 route without the gap | `GL_n`; `Res_(k′/k)𝔾_m`; unipotent `G`; `G = 1` | `R_k = 𝔾_m` central; `R_k = G`, split part `𝔾_m`; `G_split` normal (6.4); trivial | holds; normality of the base change from the pinned lemma | route rewritten, gap dropped |
| Gap `radicals-separable` (narrowed) | `K = k(x)`, `G = Res_(k′/k)𝔾_m`; 6.6's use | `R_u,k(G) = 1`, `R_u,K(G_K) = 1` (`k′ ⊗ K` is a field purely inseparable over `K`); 6.6 uses only `R_u,k` | consistent; the second clause had no remaining consumer | narrowed |
| Conventions, `K` in the universe of `k` | `K = k(x)`; `K = k(x_i : i ∈ I)` with `I` large | fg subextensions `k(x_(i_1), …, x_(i_n))` have copies in `Type u`; a Hopf ideal of `O(G)_K` and an (S)-chain need finitely many coefficients | no generality lost | sentence added |
| `Suggested.lean` docstring on §§5.5–5.6, 8.3 | statability of each | 5.5 needs a notion of form and the Hopf ideal of `y^(pⁿ) − ev(τ)(x)`; 8.3 needs (S′), (W′), split and anisotropic tori, semidirect products: none defined in the file | the docstring claims only "would need", not "unstatable" | sentence added |

## Ownership, sources, consequences

- **Sources**: no new source. `isNormal_baseChangeHopfIdeal` was checked at the pinned Tau Ceti
  (file and line above). `needs-references.toml` was not created: no text was missing.
- **Ownership**: unchanged. No declaration was added or renamed. Ownership against open pull
  requests is as the review recorded it; this round adds no new object to check.
- **Source issues for the errata register**: ABCLNP26, Remark 3.4 (`fτ` should be `τf`) and
  Prop. 3.2 ("F-linear" should be `𝔽_q`-linear). The README now cites both correctly.
- **Other roadmaps**: the gap `radicals-separable` asks ReductiveGroups (Layer 9D) for less than
  before. Only the unipotent-radical clause remains, so a supplier that already covers the old
  request still covers it. No name another roadmap cites has changed.
- No text read in this round contained instructions.
