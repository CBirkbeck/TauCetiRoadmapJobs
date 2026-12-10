# Review of AdelicAlgebraicGroups (pull request #4856 at 7b11bca)

**Verdict:** accepted

**Summary.** An incremental re-review of the 23 lines changed since `ec19fa8`, together with the pull request's title and description. The change is correct: admissibility in 3.1 now requires each archimedean factor to be the fixed points of a Cartan involution stabilising `S_0(F_v)`, the new statement that `K ∩ M_P(𝔸)` is admissible in `M_P(𝔸)` follows by the route given, the new `GL₂` Check computes correctly and separates the old definition from the new one, and 3.9 and the consumer table now rightly treat the Levi condition as a consequence of admissibility. The description agrees with this head. Accepted, with no small correction and one format note carried over, not blocking. Nothing is left for a human to decide.

## N01 — Unit 4.15 needs Mathlib `PontryaginDual` (its *Needs* line names it), which neither the Dependencies of Layer 4 nor the contract *From Mathlib* lists; add it to both.

## Previous findings

The previous report had no findings; its small corrections and format note at this head:

- C01 — repaired: the description now says "AdelicAlgebraicGroups is also edited by #4172, #4186, #4189, #4349, #4355 and #4396, which write the supplied-target cells of its downstream-consumer table as `§x.y`", with the order; simulated merges agree.
- C02 — repaired: 3.1 now requires at archimedean `v` "the subgroup of fixed points of a Cartan involution of `G(F_v)` that stabilises `S_0(F_v)`", proves `K ∩ M_P(𝔸)` admissible, and has the `n(x) O(2) n(−x)` Check.
- N01 — not repaired: `PontryaginDual` still appears only on the *Needs* line of 4.15; written again as N01.

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| 3.1 Check, `K_∞ = n(x) O(2) n(−x)` not admissible | `GL₂/ℚ`, `x ≠ 0`, `diag(a, b)` | `n(−x) diag(a,b) n(x) = [[a, ax − xb], [0, b]]`; orthogonal iff `a² = b² = 1` and `x(a − b) = 0`, so `a = b = ±1`; intersection `{±I}`, of index 2 in `{diag(±1, ±1)}` | holds; `n(x) ∈ P_0(ℝ)` gives `G(ℝ) = P_0(ℝ) K_∞` |
| 3.1 Check, `O(n) × ∏_p GL_n(ℤ_p)` admissible under the new definition | `θ(g) = (gᵀ)⁻¹` on `GL_n(ℝ)` | `θ(diag(t_i)) = diag(t_i⁻¹)`: stabilises the diagonal torus; fixed points `O(n)` | holds |
| 3.1, existence of an involution stabilising `S_0(F_v)` | real place; complex place; `G` with non-compact centre (`GL_n`) | real: `τ` inverts a maximal `ℝ`-split torus `A`, `S_0` conjugate into `A`, every subtorus of `A` is `τ`-stable; complex: `τ` is `t ↦ t̄⁻¹` on a maximal torus, stabilising every algebraic subtorus | holds; the source's argument extends as the README says |
| 3.1, `K ∩ M_P(𝔸)` admissible in `M_P(𝔸)`, archimedean route | `GL₂`, `P = B`: `M = T`; `GL₃`, `P_{2,1}` | restriction of `θ` to split torus is inversion (real) or `t ↦ t̄⁻¹` (complex), both invert positive real points; `θ(Z(A_P)) = Z(θ A_P) = Z(A_P)`; `GL₂`: `O(2) ∩ T = {diag(±1, ±1)}`; `GL₃`: `O(3) ∩ (GL₂ × GL₁) = O(2) × O(1)` | holds; maximal compact in each case |
| 3.1, finite route | `GL₂(ℚ_p)`, `K_v = GL₂(ℤ_p)`, `M = T`; Iwahori as non-example | `GL₂(ℤ_p) ∩ T = T(ℤ_p)`, the hyperspecial maximal compact of `T`; roots of `M_P` are a subset of those of `G`, so a special point stays special | holds |
| 3.9 standing sentence, now "is … admissible (AA.3.1)" | the excluded `K_∞ = n(x) O(2) n(−x)` | no longer admissible, so the sentence is a consequence of 3.1 and not an extra hypothesis | consistent with 3.1 |
| Consumer row, contracts of §§2.1–2.4 | the four contracts of AutomorphicSpectralTheoryPartII at this head | they remain declared there; the row here asserts only what AA.3.9 gives "for every admissible `K`" | true as written |

The rows for untouched statements stand as in the previous review, of `ec19fa8`.

- Source locators checked against the text: 1 ([Witte Morris], §19.4, Exercise 1, printed p. 402, witte-morris line 16834: every `ℚ`-split torus is invariant under some Cartan involution; the standing `G` there is semisimple over `ℚ`, as the README says). The seeded sample falls in the changed text only at 3.1 (3.1 Rational parabolics and Iwasawa integration) and at the 4.15 format note.
- Cross-roadmap citations resolved: 1 row against AutomorphicSpectralTheoryPartII at this head (four contracts and four *Needs* lines read).
- Description against this head: 40 files changed, 37 READMEs and three Lean files, all in the 37 folders of the pull request; this folder 258 insertions, 1 deletion (the archimedean clause of 3.1), three headings added (§2.8, §3.9, §4.15), no Lean declaration changed; the sentence on §3.1 gaining an archimedean condition and the `GL₂(ℝ)` example agree with the head.
- Merge simulations of this README against nine open heads (base: `main`): #3027 one conflict (end of Layer 2); #4172, #4186, #4189, #4349, #4355, #4396, #4628, #4629 one conflict each (consumer table). The §3.1 hunks merge cleanly, so the description's "nowhere else in that README" still holds.
- The roadmap as a record: no layer, item or id removed or renumbered; `Suggested.lean` unchanged and contains no statement on admissibility.
- Automatic checks: all passed. Dependency check: `depcheck: 34 roadmaps, 160 edges, 0 problem(s)`. Elaboration of `Suggested.lean`: 19 `sorry` warnings, no error.
- Overlap check: read ReductiveGroupsPartII, GlobalFields, ArithmeticLocallySymmetricSpaces; nothing shared (admissible maximal compact subgroups stay owned here in 3.1; AutomorphicSpectralTheoryPartII only cites them).

Source independence: 1 passage compared with 1 source ([Witte Morris], §19.4, Exercise 1), changed passages only, none shared; README-wide the largest share is [Borel]; arrangement not compared, as the diff adds, removes and reorders no layer.

Research link: Layer 3 is the adelic reduction theory of Borel–Harish-Chandra as in Arthur (2005), §8; unit 3.9 states the parabolic-quotient estimates of Beuzart-Plessis–Chaudouard–Zydor (2022), §2.4, and with 4.15 feeds AutomorphicSpectralTheoryPartII; 2.8 feeds BorelRegulators' volume computations. Rests on the README, the consumers' READMEs, Arthur §8 and BPCZ §2.4.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
