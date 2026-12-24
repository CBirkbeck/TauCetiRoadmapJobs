# FIX-RT-MetricPoincareInequalities~2: repair of red-team round 2

Both passes of round 2 (RT-MetricPoincareInequalities~2a and ~2b) accept the roadmap and raise no
finding (no R or F item). They raise one format note (pass a, N01), two small corrections (pass b,
C01 and C02) and one more format note (pass b, N01). Pass a N01 and pass b C01 are the same point.
All of them are true and were applied, so none needed a section here. Each still gets one below,
so that the record is complete. Only `packages/MetricPoincareInequalities/README.md` changed.
`Suggested.lean`, `sources.toml`, `metadata.toml`, `additions.json` and the plan are unchanged.

## RT-MetricPoincareInequalities~2a/N01, RT-MetricPoincareInequalities~2b/C01 (format note, small correction) — applied

The Checks of 3.8 (the n-cycle, "by 1.2(a)") and 3.9 (ℤ/3, "by 1.2(a) and (c)") use 1.2. Their
`*Needs:*` lines now carry "§1.2 (for the Checks)", as 4.11 already did. The Dependencies of
Layer 3 add "and 1.2 in its Checks" for both sections. 1.2 needs only 1.1 and 1.3, so no cycle
arises. Listing 1.2 on the `*Needs:*` line of 1.3 would close a cycle (1.2 needs 1.3). So the last
Check of 1.3 now reads: when V has at least two states, γ_2(Q, π; ℚ) is the value that 1.2(a), a
later section resting on this one, computes for ℝ; a remark, since nothing in 1.3 uses 1.2. The
Dependencies of Layer 1 say the same in one sentence. The clause "when V has at least two states"
is there because 1.2(a) is scoped that way (on one state it does not apply).

## RT-MetricPoincareInequalities~2b/C02 (small correction) — applied

A paragraph "CN targets through their completion" now follows the relation paragraph of 3.10. It
says that the complete CAT(0) bound of (b), and that of (c) with p = 2 and Γ = 1, hold with the same
constants for every CN space. The reason: the completion X̂ is a complete CN space, hence CAT(0)
(2.4(a)), and γ⁺ is the same for X and X̂ (1.3(a), for γ⁺). 4.12(b) gains one sentence: by that
paragraph its bound holds for a class of CN spaces. The `*Needs:*` line of 3.10 gains §§1.3 and
2.4 and Mathlib `UniformSpace.Completion`. The filed statements of 3.10 and 4.12 are unchanged.

Verification of the reviewer's argument (my own computation):

- The completion of a CN space is CN. Take a pseudometric CN space X with midpoint map m. Let
  x_n → x̂ and y_n → ŷ with x_n, y_n in X, write m_n = m(x_n, y_n) and d_n = d(x_n, y_n). By (CN)
  for (x_n, y_n) at z = m_k:
  `d(m_k, m_n)² ≤ (d(m_k, x_n)² + d(m_k, y_n)²)/2 − d_n²/4`.
  By 2.4(b), d(m_k, x_k) = d_k/2, so d(m_k, x_n) ≤ d_k/2 + d(x_k, x_n), and likewise for y. The
  right side tends to (D²/4 + D²/4)/2 − D²/4 = 0, where D = d(x̂, ŷ). So (m_n) is Cauchy and has a
  limit m̂ in X̂ (Mathlib: `UniformSpace.Completion.instMetricSpace` and `.completeSpace` give a
  complete metric space). (CN) holds for x_n, y_n and every z ∈ X. Both sides are continuous in z,
  so it extends to z ∈ X̂ by density. Then let n → ∞.
- Numerical check of the displayed bound in ℝ with m the average: x_k = 0, y_k = 2, x_n = 0.1,
  y_n = 2. Then d(m_k, m_n)² = 0.0025 and the right side is (1.21 + 1)/2 − 3.61/4 = 0.2025.
- 2.4(a) (CATZeroSpaces §1.1, (ii) ⇒ (i), stated on complete pseudometric spaces, as I read it on
  main) makes X̂ CAT(0).
- γ⁺ is the same for X and X̂: the opening of 1.3 extends 1.3(a) to γ⁺_p.
- So γ⁺(avg_t A; X) = γ⁺(avg_t A; X̂) ≤ c₀·max{1, γ⁺(A; X̂)/t} = c₀·max{1, γ⁺(A; X)/t}.
- For 4.12(b), the route (b) applied to X̂ gives the hypothesis of (a) for K = d_X² with C = 4c₀
  and ε = 1.
- The reviewer's dyadic instance holds. For μ = (1/3)δ_0 + (2/3)δ_1 the 2-barycentric inequality
  in ℝ reduces to (x − B)² + (B − 2/3)² ≤ (x − 2/3)² for all x in X. Letting dyadic x → 2/3
  forces B = 2/3, which is not dyadic.

Ownership: `roadmaps grep` on main and the open heads found no statement that the completion of a
CN space (or of a CAT(0) space) is CAT(0). CATZeroSpaces on main does not mention completions.
The step is a short remark special to this use, and it stays here.

## RT-MetricPoincareInequalities~2b/N01 (format note) — applied

The Conventions now say what `lazyKernel` μ is in library terms. It is the transition matrix of
the lazy kernel of MarkovChainMixing §2.4, applied to the Markov kernel of P_μ. That lazy kernel is
Tau Ceti `ProbabilityTheory.Kernel.lazyKernel`, in another namespace. The link is
`ProbabilityTheory.Kernel.transitionMatrix_lazyKernel`; I opened it at the pin in
`TauCeti/Probability/Kernel/Lazy.lean`, where it states `(lazyKernel κ).transitionMatrix = 2⁻¹ •
(1 + κ.transitionMatrix)`. Both names are added under `### From Tau Ceti`. The MarkovChainMixing
§2.4 contract bullet now says the lazy kernel's matrix for the kernel of P_μ is L_μ. Before, the
bullet could be read as saying 1.3(c) names the lazy kernel, which it does not. Witness: μ the point mass at
the swap on two states gives rows ½δ_x + ½δ_(σx), matrix (I + S)/2 = Π = `lazyKernel` μ.

## Adversarial pass on the changed text

| statement | instances tried | values on each side | result | change |
| --- | --- | --- | --- | --- |
| 1.3, last Check (reworded) | V with one state; two states, X = ℚ | one state: γ_2(ℚ) = γ_2(ℝ) = 0, 1.2(a) silent; two states, swap: γ_2(ℚ) = γ_2(ℝ) = 1/2 = 1/gap 2 | true | "when V has at least two states" added |
| 3.10, CN targets through their completion | X = ℚ and the dyadic points of ℝ (completion ℝ); X empty; X of diameter 0; A = swap, t = 2; A = Π | ℚ: γ⁺(A; ℚ) = γ⁺(A; ℝ) = 1/(1 − λ(A)); empty: no maps, every γ⁺ = 0 ≤ c₀; diameter 0: completion a point, γ⁺ = 0; swap, t = 2: (A + A²)/2 = Π, γ⁺ = 1 ≤ c₀·max{1, ∞/2} = ∞; Π: 1 ≤ c₀ | true | added |
| the Cauchy estimate inside it | ℝ, x_k = 0, y_k = 2, x_n = 0.1, y_n = 2 | 0.0025 ≤ 0.2025 | true | added |
| 4.12(b), the added sentence | class {ℚ}; G_0 with γ⁺(G_0; ℚ) = γ⁺(G_0; ℝ) ≤ γ | γ⁺(𝒜_t(A); ℚ) = γ⁺(𝒜_t(A); ℝ) ≤ 4c₀·max{1, γ⁺(A; ℝ)/t}, the same with ℚ | true | added |
| Conventions, `lazyKernel` μ and the Tau Ceti lazy kernel | swap on two states; ρ on ℤ/3 | (I + S)/2 = Π for both; for ρ, both give the entry 1/2 at (0, 0) and at (0, 1), and 0 at (1, 0) | agree | added |
| `*Needs:*` lines of 3.8, 3.9, 3.10 | section check | 0 findings; 1.2 needs 1.1 and 1.3, and 2.4 needs 1.1, so there is no cycle | true | added |

`Suggested.lean` was not changed. No binder can have moved, and no new `#check` pass was needed.
The elaborated types are those in the worker's `signatures.md`.

## Checks

- Elaboration: `lake env lean packages/MetricPoincareInequalities/Suggested.lean`, run from the
  content checkout, exit 0. The only messages are the nine `declaration uses 'sorry'` warnings of
  the nine theorems (lines 99, 110, 120, 164, 188, 199, 213, 228, 257). There are no errors.
- Dependency check:

      depcheck: 110 roadmaps, 499 edges, 0 problem(s)

  There is no UPWARD, CYCLE or `moved:` line.
- Section check:

      sections: 0 finding(s) against 22b32d0664a3 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

- `roadmaps resolve` on the README: no cross-roadmap citation and no Lean name was found nowhere.
  `ProbabilityTheory.Kernel.lazyKernel` and `ProbabilityTheory.Kernel.transitionMatrix_lazyKernel`
  were also confirmed at the Tau Ceti pin by hand.

There were no gate failures to repair. `additions.json` is still `{"additions": []}`. The plan has
no `gaps` entries and is unchanged.

## For the maintainer

- No Lean name changed, and no section id was added, removed or renumbered.
- No source was added or fetched, and `sources.toml` is unchanged.
- 3.10 now needs §§1.3 and 2.4 (for the passage to CN spaces). Both are earlier sections of this
  roadmap, so the scheduling order of Layer 3 is unchanged in effect.
- The consumers named in the README (SamplingFromExpandingNets I–II, ExtractionOfGaussianFlags I
  and III) cite this roadmap's sections for comparison only, and nothing they cite changed meaning.
- Nothing in the reviewed text (the reviews, sibling READMEs, the pinned sources) asked for
  anything outside this job.

## Beyond the filed text

- 3.10: the paragraph on CN targets through their completion, a consequence of 1.3(a), 2.4(a),
  2.4(b) and 3.10(b)–(c). 4.12(b): one sentence drawing the same consequence for its bound.
- Conventions: the identification of L_μ with the transition matrix of Tau Ceti's lazy kernel,
  with the two declarations listed under `### From Tau Ceti`.
- 3.8 and 3.9: §1.2 on their `*Needs:*` lines, marked as used by the Checks.

## Filed text

| Filed section | Here | Status |
| --- | --- | --- |
| Notation and conventions (random permutations) | Conventions | same; one clause added identifying L_μ with the lazy kernel of MarkovChainMixing §2.4, which the filed Neighbours paragraph already names |
| §3 | 1.3 | same statements; the last Check is reworded as a forward remark, scoped to two states |
| §8 | 3.8 | same; its `*Needs:*` line marks §1.2 as used by the Checks |
| §9 | 3.9 | same; its `*Needs:*` line marks §1.2 as used by the Checks |
| §10 | 3.10 | same statements, and the filed relation paragraph is kept word for word; a remark on CN targets is added after it, and the `*Needs:*` line gains §§1.3 and 2.4 for that remark |
| §12 | 4.12 | same statement; one sentence added to (b) drawing the consequence for classes of CN spaces |

## Doubts about the filed text

None.
