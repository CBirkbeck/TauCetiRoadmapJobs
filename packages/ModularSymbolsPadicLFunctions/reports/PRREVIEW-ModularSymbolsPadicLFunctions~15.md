# Review of ModularSymbolsPadicLFunctions (pull request #7284 at b41d2ab)
**Verdict:** accepted

**Summary.** An incremental re-review of the 124 lines changed since `6aafb9b`. In the README these are narrowed citations of LocallyAnalyticDistributions and a short new argument in §2.2 that the restriction maps `A[r₁] → A[r₂]` are completely continuous with dense image, both of which came in from `main`; the pull request's own citations of AutomorphicLFunctionsAndLocalFactors stand as reviewed before. Every cited section exists and states what is used, the new argument is correct, and no statement, heading or Lean declaration changes. Accepted, with two small corrections and one format note, none blocking; nothing is left for a human to decide.

## C01 — The supplier table leaves out §2.5 as a user of the ordinary `GL₂` interpolation factor

The row for AutomorphicLFunctionsAndLocalFactors in the supplier table (line 2827), which this pull request rewrites, gives "§§1.3 and 4.1" as the places that use §§AL.5.2.2 and AL.5.4.1. The *Needs:* line of "Interpolation and uniqueness of the p-adic L-function" in §2.5 (line 1640) cites §AL.5.4.1 as well, so a reader who plans from the table misses that dependency. "§§1.3, 2.5 and 4.1" makes the row agree with the text.

## C02 — Untouched text: in §1.4 the sign decomposition is in §0.3, not §0.5

The proof of the norm relations (§1.4, line 1282) passes to signed symbols "using the Hecke equivariance and sign decomposition of §0.5". §0.5 gives the `Γ₁(N)` Hecke operators; the plus/minus decomposition is the target of §0.3. "The Hecke equivariance of §0.5 and the sign decomposition of §0.3" makes the pointer match. This pull request did not write the sentence, so a separate one can carry the change.

## N01 — Untouched text: three code spans in §1.4 close with `)` instead of a backtick

They are the `U_ℓ`-eigenvalue (line 1270), the normalized `T_ℓ` identity (line 1274) and the `η`-component (line 1294). Each leaves an odd number of backticks in its paragraph, so prose and code font are swapped to the paragraph's end. Replace each `)` by a backtick.

## Previous findings

- The previous report had no finding (R01, R02, …); its small corrections and format note follow.
- C01 (the description's first two bullets) — repaired: the pull request now makes the changes across the roadmaps that the description names, and says "Some supplier summaries still cite whole layers".
- C02 (no merge order against #7285) — repaired: #7285 is on `main` and merged into this branch; the *Needs:* paragraph of §2.5 carries both "LocallyAnalyticDistributions §2.1" and "AutomorphicLFunctionsAndLocalFactors §AL.5.4.1".
- C03 (the §0.5 pointer in §1.4) — not repaired; untouched text, carried as C02 above.
- N01 (three code spans in §1.4) — not repaired; untouched text, carried as N01 above.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result |
|---|---|---|---|
| §2.2 restriction `A[r₁] → A[r₂]` completely continuous | general `r₁ > r₂`; `r₁ = 1`, `r₂ = 1/3`, `z⁹` recentred at 1 | tail after degree `N` at most `(r₂/r₁)^N`; terms of degree `m = 4,…,9`: valuations of `C(9,m)3^m` at least 6, bound `m ≥ 4` | Pass |
| §2.2 the image is dense | `p = 3`, `B[ℤ₃, 1/3]` in `B[ℤ₃, 1]`, `P = z³ − z` | at distance `ρ < 1` from `ℤ₃`, `\|P\| = ρ`; at distance 1, `\|P\| = 1`; so `{\|P\| ≤ 1/3} = B[ℤ₃, 1/3]`, a Weierstrass domain | Pass |
| §2.2 the step `A[1] → A[1/p]` from the supplier's §0.3 | supplier radius index `h = 0` to `h + 1 = 1` | radii `p⁰ = 1` and `p⁻¹`; supplier tail bound `C·p^(−N)` against `(r₂/r₁)^N = p^(−N)` | Pass |
| §2.5 uniqueness, against LocallyAnalyticDistributions §2.1 | `N = k`, `r = h`; `k = 0`, `h = 1` with `dδ₀` | supplier `r < N + 1` is `h < k + 1`; `dδ₀(1_(a+pⁿℤ_p)) = 0` and `dδ₀(x) = 1`: uniqueness fails at `h = k + 1` | Pass |
| §2.5 order zero is a bounded measure | `h = 0`; Haar masses `p^(−n)` | admissible of order 0 means bounded masses; Haar norms `pⁿ` are unbounded, hence excluded | Pass |
| §3.2 sharpness of the threshold | `k = 0`: `log_p(s)`; general `k` | `log_p` has order 1 `= k + 1` and zeros at `s = ζ`; the product over `0 ≤ i ≤ k` has order `k + 1`, zeros `γ^jζ` | Pass |
| §2.5 interpolation, sign against [PS] §6.2 (1) | `τ(χ)τ(χ⁻¹) = χ(−1)pⁿ`; `n = 0` | `p^(n(j+1))/((−2πi)^jτ(χ⁻¹)) = (−1)^jχ(−1)·p^(nj)τ(χ)/(2πi)^j`; `e = 1 − p^j/α` from the relation at `a = 0` | Pass |
| §§1.3, 4.1 Euler factors, against §§AL.5.2.2 and AL.5.4.1 | level 11, `p = 3`, `j = 0`: roots of `X² + X + 3` | `α + β = −1`, `αβ = 3`; `1 − β/3 = 1 − 1/α`, so the product is `(1 − 1/α)²` on both sides | Pass |

The rows for untouched statements stand as in the previous review, of `6aafb9b`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §1.3 `p`-stabilisations of a newform | AutomorphicLFunctionsAndLocalFactors §AL.5.2.2 | yes | yes: coefficient formula, identities at indices prime to and divisible by `p`, `U_p`-eigenrelation | good prime, nonzero root |
| §1.3 L-functions of `p`-stabilised forms | AutomorphicLFunctionsAndLocalFactors §AL.5.2.2 | yes | yes: factor relation, half-plane then meromorphic | supplier writes `χ⁻¹` for `χ` |
| §2.2 Distribution modules | LocallyAnalyticDistributions §0.0 | yes | yes: locally convex inductive and projective limits | citation shortened only |
| §2.2 Distribution modules | LocallyAnalyticDistributions §0.1 | yes | yes: closed-disc functions with Gauss norm; `LA(ℤ_p, L)` as an inductive limit | — |
| §2.2 Distribution modules | LocallyAnalyticDistributions §0.3 | yes | yes: restriction from radius index `h` to `h + 1` is completely continuous | general radii are argued in §2.2 itself |
| §2.2 Distribution modules | LocallyAnalyticDistributions §4.15 | yes | yes: universal-character action, cocycle law and handedness | unchanged |
| §2.4 Slope decomposition of the fibre | LocallyAnalyticDistributions §4.1 | yes | yes: complete continuity by finite-image approximation | — |
| §2.4 Slope decomposition of the fibre | LocallyAnalyticDistributions §§4.7–4.8 | yes | yes: root projectors; finite projective root kernels | — |
| §2.4 Slope decomposition of the fibre | LocallyAnalyticDistributions §4.14 | yes | yes: finite projective spectral summands of (Pr) modules | — |
| §2.4 Slope decomposition of the fibre | LocallyAnalyticDistributions §4.16 | yes | yes: "Uniqueness of the h-slope decomposition" | — |
| §2.5 Interpolation and uniqueness | LocallyAnalyticDistributions §2.1 | yes | yes: uniqueness when `r < N + 1` | — |
| §2.5 Interpolation and uniqueness | AutomorphicLFunctionsAndLocalFactors §AL.5.4.1 | yes | yes: two-factor expression; value 1 at ramified characters | missing from the table row (C01) |
| §2.5 Ordinary measures | LocallyAnalyticDistributions §2.1 | yes | yes: "Order zero is bounded measures" | — |
| §2.5 Ordinary measures | PadicMeasuresIwasawaAlgebras (`𝒪⟦ℤ_p^×⟧`) | yes, §1.7 | yes: comparison with the completed group algebra | cited by object; unchanged |
| §3.2 Interpolation does not determine | LocallyAnalyticDistributions §§2.1, 2.3 | yes | yes: `d^(N+1)δ₀` in §2.1; failure at a critical coordinate order in §2.3 | — |
| §4.1 The two Euler factors at `p` | AutomorphicLFunctionsAndLocalFactors §AL.5.4.1 | yes | yes: the product and both specialisations | — |
| §4.2 Supersingular primes (cyclotomic factors) | LocallyAnalyticDistributions §1.2 | yes | yes: open-disc series, their evaluation and tail estimate | — |

- Source locators read beside the changed passages: 11. [PS] §§3.1–3.3 (pp. 15–17), Proposition 3.1 (p. 16), Lemma 5.5 and Proposition 5.6 (pp. 23–24), Proposition 5.7 (pp. 24–25), Lemma 6.2 (p. 27), §6.2 (1) and (2) (p. 27), Proposition 6.3 (pp. 28–29), §6.4 (p. 29); [Bellaïche] §1.4.3 (p. 7) and (5) (p. 8); [RJW] Appendix B.2 (p. 79). All support the text.
- Seeded sample: 2.2, 2.5, 3.2 and 4.1 lie in or beside changed text and were checked there; the other targets are untouched.
- Library declarations: the five Tau Ceti coefficient criteria and level-raising theorems named in §1.3 and in the supplier's §AL.5.2.2 are at the pin (`NumberTheory/ModularForms/HeckeSlash/` and `NumberTheory/ModularForms/Degeneracy.lean`).
- Record of the roadmap: 5 layers at the merge base and at the head; no heading, item or Lean declaration removed, added or retitled.
- Dependency check: `74 roadmaps, 274 edges, 0 problem(s)`. Section check: `0 finding(s) against c1c913c51960`. The head merges into `main` without a conflict.
- Automatic checks: all passed. `Suggested.lean` is unchanged and elaborates with two `sorry` warnings (lines 75 and 100) and no error.
- Files changed outside the folder: the pull request's own roadmap folders and its fingerprint-change record; nothing else.
- Filed text: none found.

Overlap check: read PadicFamilies (on main and at #3027), ModularIwasawaMainConjectures, ModularForms and OrdinaryAutomorphicFormsAndModularityLifting, their openings and their mentions of this roadmap; no object shared by the change. PadicFamilies and ModularIwasawaMainConjectures cite this roadmap for single-form symbols, periods and measures; families belong to PadicFamilies.

Source independence: changed passages only; 6 changed passages compared with 3 sources ([PS], [Bellaïche], [RJW]), none shared beyond standard terms; largest share [PS], as in the full review; contents not compared again (no layer added, removed or reordered).

Research link: the roadmap builds the overconvergent modular symbols and p-adic L-functions of Pollack–Stevens (2011) and the critical-slope theory of Bellaïche (2012), with Mazur–Tate elements (1987) at finite level; the changed citations concern the Euler factors of the interpolation formula. Rests on the README's summary and references.

Scope: mainstream mathematics — the change adds no section, target or source. Headline targets are stated in Pollack–Stevens, Ann. Sci. Éc. Norm. Supér. (2011), and Bellaïche, Invent. Math. 189 (2012); venues as the README's references give them, not verified again this round.

## Not verifiable

- The kinds given in the pull request's fingerprint-change record: the fingerprint report could not be made, so they were not compared with the changes.

## Source issues

- **Misprint** in PS at §6.4, Definition 6.4, printed p. 29: the source says the form lies in weight `k`; it should be weight `k + 2`, as in §6.2; affects nothing.
- **Misprint** in PS at §6.4, Proposition 6.5, (3), printed p. 29: the source says the `L`-value is at 1; it should be at `j + 1`; affects a stated result.
- **Error** in PS at §6.2, (1), printed p. 27: the source says one formula for all conductors; against (2) it needs the sign `(−1)^jχ(−1)` and, at `n = 0`, the factor `1 − p^j/α`; affects a stated result.
- **Misprint** in Bellaiche at §1.4.3, (5), arXiv v1 p. 8: the source says the Euler factors of the refinement `f_β` have `α` in the denominators; it should be `β`; affects a stated result.
- **Misprint** in Bellaiche at §1.4.3, the product defining `log^{[k]}`, arXiv v1 p. 8: the source says the product runs over `i` while the factor uses `j`; it should be one index; affects nothing.

## For the human reviewers

- none
