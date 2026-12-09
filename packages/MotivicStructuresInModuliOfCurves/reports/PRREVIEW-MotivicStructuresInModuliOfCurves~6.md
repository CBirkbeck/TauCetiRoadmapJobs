# Review of MotivicStructuresInModuliOfCurves (pull request #4811 at ac43bb3)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 8 changed lines since `7d85c93`. The change replaces the declared gap for the plethystic exponential by citations of HabiroNahmSeries §5.8, which this pull request adds; I read §5.8 against the contract it replaces, recomputed the scaling Check of §1.4, and checked the citations, the direction of supply and the elaboration. There is no finding. The two small corrections of the previous review stand unrepaired, neither blocking: the restatement of §5.8 omits its hypothesis that the filtration is by ideals, which the whole completed ring of §1.4 fails because `h` is invertible (its subring of non-negative degree satisfies it and carries all of §1.4); and Scope and ownership still names only §5.1. Nothing is left for a human to decide.

## C01 — The restatement of HabiroNahmSeries §5.8 leaves out that the filtration is by ideals, and the completed ring of §1.4 meets that hypothesis only in non-negative degree

The paragraph "Consumed: §5.8" in the supplier contracts (line 1953) ends with "The completed symmetric functions of §1.4 are such an algebra". An implementer who applies §5.8 to that ring as written finds one of its hypotheses failing. §5.8 asks for a decreasing filtration *by ideals* `F¹ ⊇ F² ⊇ ⋯`. The ring requested in gap:completed-symmetric-functions is `Λ̂((h))` with `deg h = 2`, and §1.4 uses `h^{g−1}`, so `h⁻¹` (degree −2) is in it: `p₁ ∈ F¹` but `h⁻¹p₁` has degree −1, so `F¹` is not an ideal of the whole ring. The restatement says only "decreasing multiplicative filtration", which is broader than what §5.8 states.

No statement of §1.4 is affected. The subring `F⁰` of elements of non-negative degree satisfies every hypothesis of §5.8: there the `F^a`, `a ≥ 1`, are ideals, and `ψ_r` multiplies degree by `r`. `Ch(V)` lies in `F¹`, each summand having degree `2g − 2 + n ≥ 1` (for `V(0,3) = ℚ` it is `h⁻¹h₃`, of degree 1); `Δ` has degree `2r − 2r = 0` and kills 1, so `exp(Δ) Exp(Ch(V)) ∈ 1 + F¹`. The smallest repair: add "by ideals" after "filtration", and replace the last sentence by "The elements of non-negative degree in the completed symmetric functions of §1.4 form such an algebra (`h` is invertible in the whole ring, so `F¹` is an ideal only of this subring); `Ch(V)` lies in its `F¹` and `Δ` preserves it."

## C02 — Scope and ownership still names only HabiroNahmSeries §5.1 among the imports from that roadmap, although §1.4 now consumes §5.8

The import bullet "augmentation-complete logarithms and exponentials are HabiroNahmSeries §5.1" (line 1828) is unchanged, while the change moves the plethystic exponential and logarithm from a requested gap to HabiroNahmSeries §5.8 in the *Needs:* line of §1.4, in Layer 1's Dependencies and in the supplier contracts. A reader who looks in Scope and ownership for the owner of `Exp` and `Log` finds only §5.1. Add "; the plethystic exponential and logarithm over complete Adams-filtered algebras are HabiroNahmSeries §5.8".

## Verified sound

Previous review of this folder (at efa4dca): accepted, no findings; its small corrections C01 and C02 are not repaired (lines 1953 and 1828 read as they did; neither this folder nor HabiroNahmSeries changed since that head) and are repeated above.

| Statement | Instances tried | Values computed (each side) | Result | Change |
| --- | --- | --- | --- | --- |
| §1.4 Check, scaling bullet (line 225) | `ℚ[[t]]`, `ψ_r(t) = t^r` | `Σ t^r/r = −log(1−t)`, `Exp(t) = (1−t)⁻¹`; Log: coefficient of `t^m` is `(1/m) Σ_{r∣m} μ(r)`: 1 at `m=1`, 0 at `m=2,6` | holds | none |
| same bullet, divergent case | `ψ_r = id` | partial sums `t·H_n`: `t, 3t/2, 11t/6, 25t/12`; `ψ₂(t) = t ∈ F¹ ∖ F²` | holds | none |
| "Consumed: §5.8" (line 1953) against §5.8 | hypotheses side by side | §5.8: ideals, `ψ₁ = id`, `ψ_rψ_s = ψ_rs`, scaling, complete, separated; README: special λ (gives both identities), scaling; "by ideals" absent | C01 | C01 |
| §5.8 applied to the ring of §1.4 | `h⁻¹p₁`; `V(0,3) = ℚ`; `Δ` | `deg h⁻¹p₁ = −1 ∉ F¹`; `Ch(V) = h⁻¹h₃`, degree 1; `ψ_r` of it degree `r`; `deg Δ = 0` | holds on `F⁰` | C01 |
| Exp, Log against GK §8 | GK (8.1)–Proposition 8.6, Theorem 8.13 (gk lines 1981–2060, 2140–2176) | GK: `Exp = exp(Σ p_n/n)∘f`, `Log = Σ μ(n)/n log(p_n∘f)`; README the same with `ψ_r`; Theorem 8.13 as §1.4 states | holds | none |
| §1.4 *Needs:* (line 219), Layer 1 Dependencies (line 258) | resolve §§5.1, 5.8 | §5.1 a heading of Layer 5, §5.8 a bold-labelled unit of Layer 5 at this head; HabiroNahmSeries on main, merge order 369 < 378 | holds | none |
| Direction of supply | §5.8's own *Needs:* | §5.1, SchemeKTheoryOperations §6.2.2, HabiroCyclotomicCompletions §1.1, Mathlib; none cites this roadmap | holds | none |
| Headline `stableMass_genus_four` (unchanged) | `n = 0` at `q = 2`, `q = 1` | `1+8+52+256+800+1600+2048+1664+1024+512 = 7965`; `q = 1`: 200; coefficients palindromic | holds | none |

Downstream use: the Getzler–Kapranov formula of §1.4, 6 clauses: completed ring with `h` → gap:completed-symmetric-functions (SchurWeyl Layer 7); Adams operations → SchemeKTheoryOperations §§6.2.1–6.2.2; `Ch` → the same gap; `MV` → §1.3; convergence of `exp(Δ)` → the same gap; `Exp`, `Log` → HabiroNahmSeries §5.8 on the non-negative-degree subring (C01).

- **Sources:** the changed passages carry no locator; GK (8.1)–8.6 and Theorem 8.13 read for the filtration and the Exp/Log definitions. None of the 15 seeded targets lies in a changed or affected passage.
- **Library declarations:** none in the changed text. `Suggested.lean` is unchanged since the merge base: 3 declarations, elaborated types as the README states, no binder lost.
- **Cross-roadmap citations resolved:** HabiroNahmSeries §§5.1, 5.8 at this head; SchemeKTheoryOperations on main; SchurWeyl on main under RepresentationTheory.
- **Automatic checks:** all passed; the one note (bare `import Mathlib`) is form and never a finding.
- **Dependency check:** `depcheck: 48 roadmaps, 191 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- **Elaboration:** `lake env lean` on `Suggested.lean` exits with the single warning `declaration uses sorry` at 91:8.
- **Other open pull requests:** #4628 and #4629 conflict with this pull request only in other folders' READMEs, not in this folder.
- **Pull request text:** read against this head; for this folder nothing is contradicted: no supplier gained or lost, no section or declaration removed, and the description names HabiroNahmSeries §5.8 as new and this roadmap's gap as closed by it.

Overlap check: read VirtualFundamentalClassPartII, AlgebraicGromovWittenTheory (open), VirtualFundamentalClass, StableReduction (main), and HabiroNahmSeries §5.8 at this head; the one object the change concerns, the plethystic exponential over complete Adams-filtered algebras, is owned by HabiroNahmSeries §5.8 (its consumer line names this roadmap); this roadmap owns no copy and cites it.

Source independence: changed passages only; 4 passages (the §1.4 *Needs:* line, the scaling Check, Layer 1 Dependencies, the §5.8 contract) compared with 1 source (gk §8) and with HabiroNahmSeries §5.8; nothing shared beyond formulas the mathematics forces; largest share clp, 72 of about 150 parenthesized locator groups; contents not compared (no layer added, removed or reordered).

Research link: §1.4 is the Getzler–Kapranov formula (Getzler–Kapranov 1994, Theorem 8.13), which Bergström–Faber–Payne 2024 apply in the proof of Proposition 9.6 for the genus-four counts that are the headline here; the roadmap's goal is the work of Canning–Larson–Payne 2024 and Bergström–Faber–Payne 2024. Rests on the README Summary and §1.4.

## Not verifiable

- none: the changed passages rest only on GK, which was read, and on HabiroNahmSeries §5.8 at this head.

## Source issues

- **Misprint** in gk at (8.1), p. 33 (arXiv v2): the source calls `Λ((ℏ))` the ring of Laurent series in `ℏ` over `Λ`; it should be the completion for the filtration `F^m`, since `Exp(ℏ⁻¹h₃)` has the nonzero term `ℏ^{−r}p_{3r}/(3r)` for every `r`; affects a stated result.

## For the human reviewers

- none
