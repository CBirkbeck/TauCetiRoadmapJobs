# Review of QuantumGroupsAtRootsOfUnity (pull request #8001 at 6d26c89)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 15 changed lines since `b9dd876`. The correction is right, and I recomputed by hand the two rewritten bullets of 1.7 and the new Check over `ℚ(v)`: `L ∣ L̃`, the choice `s = s̃^(L̃/L)`, the twist through `G̃` against 2.3, `s̃` in a finite extension (inseparable case included), and the failure of the old claim for `GL₂`. Every section citing 1.7 (3.3, 4.1, 7.1, 7.2, 9.3, 9.5, 10.1, 10.3, 10.7) and the consumers SpidersAndWebs §1.4 and QuantumGroupModularData §3.1 on main use no part of the withdrawn claim. Accepted, with no findings, two small corrections (one on untouched text) and no format notes; nothing is left for a human to decide.

## C01 — The new bullet on the twist and the double-braiding scalars uses 3.4, which 1.7's *Needs:* line does not name

The double-braiding scalars are the `z_V` that 3.4 defines. The claim that extending `k` leaves them unchanged comes from 3.4's statement that `z_V` is defined over `ℤ[s, s⁻¹]`. The *Needs:* line of 1.7 (line 460) names 2.2–2.3 for the braided statements, in a parenthetical, but it does not name 3.4. So an implementer of 1.7 is not told where the scalars come from. The repository's needs reader (`.github/scripts/gen_goals.py`) also skips the parenthetical: it reads 1.7's needs as 1.1, 1.3–1.5 and QuantumEnvelopingAlgebras §0.1.

The smallest change is to name 3.4 beside 2.2–2.3 in the parenthetical ("and 2.2–2.3 and 3.4 for the braided statements, …"). Making them stated needs would create no cycle, since 3.4 needs only 3.2 and 2.3 and neither reaches 1.7. But it would hold 4.1, 7.1 and 7.2 behind Layer 3, which the parenthetical seems meant to avoid.

## C02 — Untouched text: 1.7's *Needs:* line lists QuantumEnvelopingAlgebras 5.3 after a bare opener, and the needs reader drops it

Line 461 reads `QuantumEnvelopingAlgebras 0.1 (maps of data), 5.3 (the presentation of U̇_A)`. This roadmap has its own §5.3 (PBW bases). The reader keeps the supplier edge to QuantumEnvelopingAlgebras §0.1 but drops the edge to §5.3, the presentation on which the coset-decomposition bullet rests.

The same reader drops QuantumEnvelopingAlgebras 3.1, 5.3 and 7.1 from 1.1's line, 3.3, 4.2 and 7.1 from 1.8's, and 5.3 from 7.1's. An earlier review of this folder raised those three lines. This text is untouched, so the fix belongs in a separate pull request: `QuantumEnvelopingAlgebras §§0.1 (maps of data) and 5.3 (the presentation of U̇_A)`, and likewise with `§§` in the other three lines.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.7 bullet: statements not involving the braiding reduce to `G_sc` | `PGL₂ ⊂ SL₂`; `GL₂` via `SL₂ × 𝔾_m` | `ch Δ_PGL₂(α) = e^(2ω)+1+e^(−2ω) = ch Δ_SL₂(2ω)`; `Δ(ε₁)` is `Δ(ω)` in degree `1` | holds | none |
| 1.7 bullet: `L ∣ L̃` since `X ⊆ X̃` | `GL₂` trace form; `GL₂` zero form on `X^W`; `PGL₂`; `SL₃`; torus `ℤ`, `(1,1) = 1/3` | `(L, L̃)` = `(1,2)`, `(2,2)`, `(1,2)`, `(3,3)`, `(3,3)`; in general `{n : n(X,X) ⊆ ℤ} = Lℤ ∋ L̃` | holds | none |
| 1.7 bullet: `s = s̃^(L̃/L)` agrees with `G` on `X` | `GL₂` trace form, `s̃² = q` | `s = s̃² = q`; `s̃^(2(x,y)) = q^((x,y))` for `x, y ∈ X` | holds | none |
| twist through `G̃` against 2.3 | `GL₂` trace form: `ε₁ = ω + ζ`, determinant `2ζ` | via `G̃`: `s̃^(2·3/2)·s̃^(2·1/2) = s̃⁴ = q²`; 2.3: `q^((ε₁, ε₁+α)) = q²`; determinant `s̃^(2·2) = q²` = 2.3's Check | agree | none |
| `s̃` exists in a finite extension | char `2`, `k = 𝔽₂(v)`, `q = v`, `GL₂` | `t² − v` inseparable; `k' = 𝔽₂(v^(1/2))`, degree `2` | holds (no separability claimed) | none |
| extension leaves the scalars unchanged | `SL₂`, `z_Δ(1)` on `Δ(n)` | `χ₁(n) = q^(n+1) + q^(−(n+1)) ∈ k` (3.4); `Δ_k'(λ) = k' ⊗_k Δ_k(λ)` (1.3) | holds | C01 |
| new Check over `ℚ(v)` | `GL₂` trace form; `SL₂` | `L = 1`; `(ω,ω) = 1/2`, so `L = 2`; `D(E⊗1)D⁻¹ = E⊗K` forces `β(α, ω) = q^((α,ω)) = q`; `f² = v` impossible by degree parity | true | none |
| old claim (withdrawn) | same | the braiding of `G_sc = SL₂` needs `s_sc² = q`, absent in `ℚ(v)` | false as stated; correction right | none |
| 4.1 (sample; cites 1.7) | AST notes Claim 3.10.2 | source: induction on `≤_Q` with `∇`, quotient sequence, Prop. 3.5; README: dual with `Δ` and kernels | matches, in dual form | none |
| 7.2 (sample; cites 1.7) | HKS §2.4.3, §2.5 Theorem 3; `SL₂` Check | `ℓ_β = ℓ/gcd(ℓ, d_β)`, `ℓ = ord(q²)`; `s_(α,ℓ)·ℓω = −(ℓ+2)ω + 2ℓω = (ℓ−2)ω` | matches | none |
| 7.2 char-0 remark (`z_V` via 1.7) | Sawin §4 opening: `s` a primitive `lL`-th root | transported statement (blocks) involves no braiding; first bullet applies | unaffected | none |
| 10.3, 10.7 (sample 10.7; cite 1.7) | `PGL₂` (`L = 1`) in `SL₂` (`L = 2`); `GL₂` | braided only for `s_PGL₂ = s_SL₂²` (unchanged bullet); `GL₂` monoidal only, Homs `0` unless `n + 2a = m + 2b` | unaffected | none |
| 9.5 (cites 1.7 for every `G`) | `k` algebraically closed, char `0` | fusion coefficients involve no braiding; `s_sc ∈ k` | unaffected | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.7 | QuantumEnvelopingAlgebras §0.1 | yes, main | yes: a central isogeny of root data induces a map of data, functorially | read by the needs reader |
| 1.7 | QuantumEnvelopingAlgebras §5.3 | yes, main | yes: the presentation of `U̇` over every `A`-algebra, relations in `αᵢ` and `⟨λ, hᵢ⟩` | dropped by the needs reader (C02) |
| (consumer) SpidersAndWebs §1.4 | this roadmap 1.7 | yes | `SL_n` to `GL_n` for Weyl filtrations, no braiding | unaffected |
| (consumer) QuantumGroupModularData §3.1 | this roadmap §1.7 | yes | `s_X = s_P^(L_P/L_X)` over `ℂ`: the unchanged braided bullet | unaffected |

- Source locators: 5 read. These are AST notes Claim 3.10.2 (AST2018 lines 1994–2015) and Assumption 2.1 (line 204); HKS §2.4.3 (lines 353–363) and §2.5 Theorem 3 (lines 465–471); and Sawin Corollary 6 with the §4 convention for `s` (Sawin2006 lines 789–793). All match.
- Library declarations opened: none needed. The change adds no Lean name, and `Suggested.lean` is unchanged since the merge base.
- Cross-roadmap citations: the 2 of 1.7 and the 2 consumers on main above were resolved. Main has not changed this folder or QuantumEnvelopingAlgebras since `b9dd876`. The four other open revisions of this folder (#6828, #7803, #7892, #7972) keep the old 1.7, merge cleanly with this head, and add no use of 1.7 for a braided statement.
- Automatic checks: all passed. Dependency check: `depcheck: 81 roadmaps, 302 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against b9dd876d85e1 (CYCLE, UNRESOLVED and HELD block)`. No change outside the folder other than the record file.
- Elaboration: `lake env lean` on `Suggested.lean` exits 0 with 19 warnings, all `declaration uses sorry`.
- Fingerprints: 1.7 is recorded `strengthened`, and the check reads it so. That is right: the section now requires the extension of scalars and the reduction made over it, and it drops the unconditional braided reduction.
- Pull request text: title and description read against the head. The counterexample, the bicharacter `q^(ac + bd)` and the account of the new bullet are each true; no sentence is contradicted.
- Filed text: none found.

Downstream use: 9.5, the Kac–Walton formula for every root datum `G`, reached through `G_sc`. 4 clauses:
- `fusionCoeff` of `C(G, q)` → 9.4;
- reduction from `G` to `G_sc` of a statement not involving the braiding → 1.7, first changed bullet;
- the `G_sc` case through `z_V` → 3.4 and Sawin §5, over an algebraically closed `k`, which contains `s_sc`;
- `N_(λμ)^ν` → 3.3.

The twist of the headline of 9.3–9.5 comes from 2.3 for every `G` directly, not through 1.7.

Overlap check: read TemperleyLieb, SpidersAndWebs, KacMoodyPartII and QuantumEnvelopingAlgebras on main, and QuantumEnvelopingAlgebras at #7717. Maps of data are owned by QuantumEnvelopingAlgebras §0.1 and cited here. The change of root datum for `Rep_q` and its braided form are owned here only, and consumed by SpidersAndWebs and QuantumGroupModularData. Nothing else is shared.

Source independence: changed passages only. 3 passages (the two bullets and the Check) were compared with 2 sources: Sawin's convention for `s` (§§2 and 4) and the AST notes. Nothing is shared beyond the forced formulas. The change adds no locator and adds, removes or reorders no layer, so the contents were not compared.

Research link: 1.7's reduction to the simply connected cover is how the README transports Sawin's results (J. Knot Theory Ramifications 15, 2006), stated for simply connected simple data with `s` a primitive `lL`-th root, to every root datum; the new bullet records the root of `q` that this needs. This rests on the README and the Sawin text I read.

Scope: mainstream mathematics — headlines carried by Sawin, J. Knot Theory Ramifications 15 (2006), Andersen, Comm. Math. Phys. 149 (1992), and Andersen–Stroppel–Tubbenhauer, Pacific J. Math. 292 (2018); venues as in the README and earlier rounds' publisher records. The change is a correction and adds no target.

## Filed text

Filed text: none found.

## Not verifiable

- Andersen 2003, Theorems 3.1, 3.13, 4.3 and Corollary 4.4 (7.2): paywalled at Elsevier, and the README cites them as restated by Hodge–Karuppuchamy–Scott, whose restatement I read.
- Jantzen 1987, Part II, 6.13, 6.15–6.17 (7.2): no legal copy found by the sources service in earlier rounds.

## Source issues

- none

## For the human reviewers

- none
