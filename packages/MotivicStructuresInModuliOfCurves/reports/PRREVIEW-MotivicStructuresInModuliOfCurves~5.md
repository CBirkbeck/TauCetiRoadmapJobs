# Review of MotivicStructuresInModuliOfCurves (pull request #4811 at efa4dca)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 8 changed lines since `7d85c93`. The change turns the declared gap for the plethystic exponential into citations of HabiroNahmSeries §5.8, which this pull request adds. I checked §5.8 against the contract it replaces, recomputed the scaling Check of §1.4, and checked the citations, the direction of supply and the elaboration. There is no finding. Two small corrections, neither blocking: the restatement of §5.8 leaves out its hypothesis that the filtration is by ideals, which the whole completed ring of §1.4 fails because `h` is invertible (its subring of non-negative degree satisfies it and carries all of §1.4); and the Scope and ownership import list still names only §5.1. Nothing is left for a human to decide.

## C01 — The restatement of HabiroNahmSeries §5.8 leaves out that the filtration is by ideals, and the completed ring of §1.4 meets that hypothesis only in non-negative degree

The paragraph "Consumed: §5.8" in the supplier contracts (line 1953) ends with "The completed symmetric functions of §1.4 are such an algebra". An implementer who applies §5.8 to that ring as written will find that one of its hypotheses fails. §5.8 asks for a decreasing filtration *by ideals* `F¹ ⊇ F² ⊇ ⋯`. The ring requested in gap:completed-symmetric-functions is `Λ̂((h))` with `deg h = 2`, so `h⁻¹` has degree −2. For example `p₁ ∈ F¹` but `h⁻¹p₁` has degree −1, so `F¹` is not an ideal of the whole ring. The restatement in this paragraph says only "decreasing multiplicative filtration", so it is broader than what §5.8 states.

Nothing in §1.4 is affected. The subring `F⁰` of elements of non-negative degree satisfies every hypothesis of §5.8. In it the `F^a` with `a ≥ 1` are ideals, and `ψ_r` multiplies degree by `r`, so it preserves `F⁰` and scales the filtration. `Ch(V)` lies in `F¹`: each summand has degree `2g − 2 + n ≥ 1`; for `V(0,3) = ℚ` it is `h⁻¹h₃`, of degree 1. `Δ` has degree 0, since `h^r` is paired with `∂²/∂p_r²` or `∂/∂p_{2r}` and `2r − 2r = 0`. `Δ` also kills 1, so `exp(Δ) Exp(Ch(V))` lies in `1 + F¹`. Exp and Log on `F¹` are the same maps whichever ring they are computed in. The smallest repair: add "by ideals" after "filtration" in the restatement, and replace the last sentence with "The elements of non-negative degree in the completed symmetric functions of §1.4 form such an algebra (`h` is invertible in the whole ring, so `F¹` is an ideal only of this subring); `Ch(V)` lies in its `F¹` and `Δ` preserves it."

## C02 — Scope and ownership still names only HabiroNahmSeries §5.1 among the imports from that roadmap, although §1.4 now consumes §5.8

The import bullet "augmentation-complete logarithms and exponentials are HabiroNahmSeries §5.1" (line 1828) is unchanged. The change moves the plethystic exponential and logarithm from a requested gap to HabiroNahmSeries §5.8 in the *Needs:* line of §1.4, in Layer 1's Dependencies and in the supplier contracts. Scope and ownership is where the README lists what it imports, so a reader looking there for the owner of Exp and Log finds only §5.1. Add "; the plethystic exponential and logarithm over complete Adams-filtered algebras are HabiroNahmSeries §5.8".

## Verified sound

Previous review of this folder: accepted with no findings, so there is nothing to check for repair.

| Statement | Instances tried | Values computed (each side) | Result | Change |
| --- | --- | --- | --- | --- |
| §1.4 Check, scaling bullet (line 225) | `ℚ[[t]]`, `ψ_r(t) = t^r` | `Σ t^r/r = −log(1−t)`, `Exp(t) = (1−t)⁻¹`; Log: `t²` coefficient `1/2 − 1/2 = 0`, `t⁶`: `1/6 − 1/6 − 1/6 + 1/6 = 0` | holds | none |
| same bullet, divergent case | binomial λ-structure, `ψ_r = id` | partial sums `t·H_n`: `t, 3t/2, 11t/6, 25t/12`, unbounded; `t ∈ F¹ ∖ F²` | holds | none |
| "Consumed: §5.8" (line 1953) against §5.8 | hypotheses side by side | §5.8: ideals, `ψ₁ = id`, `ψ_rψ_s = ψ_rs`, scaling, complete and separated; README: special λ (gives both identities), scaling; "by ideals" missing | C01 | C01 |
| §5.8 applied to the ring of §1.4 | `h⁻¹p₁`; `V(0,3) = ℚ`; degree of `Δ` | `h⁻¹p₁` has degree −1, not in `F¹`; `Ch(V) = h⁻¹h₃` degree 1; `ψ_r(h⁻¹h₃)` degree `r`; `Δ` degree `2r − 2r = 0` | holds on `F⁰` | C01 |
| Exp and Log formulas against GK | GK §8.4, Proposition 8.6 (gk lines 2001–2049) | GK: `Exp = exp(Σ p_n/n)∘f`, `Log = Σ μ(n)/n log(p_n∘f)`; README: the same with `ψ_r` for `p_r∘`, and `ψ_r log = log ψ_r` | holds | none |
| §1.4 *Needs:* (line 219), Layer 1 Dependencies (line 258) | resolve §§5.1, 5.8 | §5.1 is a heading of Layer 5, §5.8 a bold-labelled unit of Layer 5 at head; HabiroNahmSeries is on main, merge order 369 < 378 | holds | none |
| Direction of supply | §5.8's own *Needs:* | §5.1, SchemeKTheoryOperations §6.2.2, HabiroCyclotomicCompletions §1.1, Mathlib; none cites this roadmap | holds | none |
| Headline `stableMass_genus_four` (unchanged) | `n = 0` at `q = 2` and `q = 1` | `1+8+52+256+800+1600+2048+1664+1024+512 = 7965`; `q = 1`: 200; coefficients palindromic | holds | none |

Downstream use: the Getzler–Kapranov formula of §1.4 has 6 clauses: the completed ring with `h` → gap:completed-symmetric-functions (SchurWeyl Layer 7); Adams operations → SchemeKTheoryOperations §§6.2.1–6.2.2; `Ch` (Frobenius characteristic) → the same gap; `MV` → §1.3; convergence of `exp(Δ)` → the same gap; Exp and Log → HabiroNahmSeries §5.8 on the non-negative-degree subring (C01).

- **Sources:** the changed passages carry no locator. I read GK §§8.1–8.6 (gk lines 1981–2060) for the filtration and the Exp/Log definitions. None of the 15 seeded targets falls in the changed or affected passages.
- **Library declarations:** none in the changed text. `Suggested.lean` is unchanged since the merge base: 3 declarations; `#check @` on each gives the type the README states, with no binder lost.
- **Cross-roadmap citations resolved:** HabiroNahmSeries §§5.1 and 5.8 at this head; SchemeKTheoryOperations §§6.2.1–6.2.2 on main; for the overlap check, SymmetricFunctions §4.5 and HabiroCyclotomicCompletions §1.1 on main.
- **Automatic checks:** all passed. The one note, the bare `import Mathlib`, is about form and is never a finding.
- **Dependency check:** `depcheck: 48 roadmaps, 191 edges, 0 problem(s)`, with no UPWARD or CYCLE line.
- **Elaboration:** `lake env lean` on `Suggested.lean` exits 0. Its only message is the `sorry` warning at 91:8.
- **Other open pull requests:** the heads of #4628 and #4629 change this README by one line elsewhere. They leave the changed lines as on main and do not conflict in this folder.
- **Pull request text:** checked against this head. Nothing in it is contradicted for this folder. The folder gains no supplier and loses none, and no section or declaration is removed.

Overlap check: read VirtualFundamentalClassPartII, AlgebraicGromovWittenTheory (open), VirtualFundamentalClass, StableReduction (main) for the changed object, and SymmetricFunctions, HabiroCyclotomicCompletions, CountingBundlesAndHallAlgebrasOfCurves (main), which state a plethystic exponential. The one shared object is the plethystic exponential. The general complete Adams-filtered form belongs to HabiroNahmSeries §5.8. SymmetricFunctions §4.5 owns it on the completion of Λ with no Laurent variable, and its scope says so with reference to this roadmap's request. HabiroCyclotomicCompletions §1.1 owns `PE` on `tℚ((q))[[t]]`, and §5.8(vi) compares the two. This roadmap owns none of them and cites §5.8.

Source independence: changed passages only; 4 passages (the §1.4 *Needs:* line, the scaling Check, Layer 1 Dependencies, the §5.8 contract) compared with 1 source (gk §§8.1–8.6) and with HabiroNahmSeries §5.8; nothing shared beyond the formulas the mathematics forces; largest share clp, 72 of about 150 parenthesized locator groups; contents not compared (no layer added, removed or reordered).

Research link: §1.4 is the Getzler–Kapranov formula (Getzler–Kapranov 1994, Theorem 8.13). Bergström–Faber–Payne 2024 apply it in the proof of Proposition 9.6 for the genus-four counts that are a headline here. The roadmap's stated goal is the work of Canning–Larson–Payne 2024 and Bergström–Faber–Payne 2024. This rests on the README Summary and §1.4.

## Not verifiable

- none: the changed passages rest only on GK, which I read, and on HabiroNahmSeries §5.8 at this head.

## Source issues

- **Misprint** in gk at §8.1, p. 33 (arXiv v2): the source calls `Λ((ℏ))` the ring of Laurent series in `ℏ` over `Λ`; it should be the completion for the filtration `F^m`, since `Exp(ℏ⁻¹h₃)` has the nonzero term `ℏ^{−r}p_{3r}/(3r)` for every `r`; affects a stated result.

## For the human reviewers

- none
