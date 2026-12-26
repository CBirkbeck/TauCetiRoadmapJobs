# Review of QuantumGroupsAtRootsOfUnity (pull request #8001 at 6d26c89)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 15 changed lines since `b9dd876`. The head is the one the previous review read; I recomputed the two rewritten bullets of 1.7 and the new Check over `ℚ(v)` by hand (`L ∣ L̃`, the choice `s = s̃^(L̃/L)`, the twist of `GL₂` through `G̃` against 2.3, the existence of `s̃` in a finite extension, the failure of the withdrawn claim) and read every passage that cites 1.7, here and in the two consuming roadmaps on main. Accepted: no findings, two small corrections (one on untouched text, both carried over from the previous review, which had no findings) and no format notes; nothing is left for a human to decide.

## C01 — The new bullet on the twist and the double-braiding scalars rests on 3.4, which 1.7's *Needs:* line does not name

The double-braiding scalars are the `z_V` of 3.4, and the claim that extending `k` does not change them is 3.4's statement that `z_V` is defined over `ℤ[s, s⁻¹]` with the value `χ_μ(λ)`. The *Needs:* line of 1.7 (line 460) names 2.2–2.3 for the braided statement, in a parenthetical, and not 3.4, so an implementer of the new bullet is not told where the scalars come from.

The smallest change is to name 3.4 beside 2.2–2.3 in the parenthetical ("and 2.2–2.3 and 3.4 for the braided statements, …"). Listing it as a full need would create no cycle (3.4 needs 3.2 and 2.3, neither of which reaches 1.7) but would hold 4.1, 7.1 and 7.2 behind Layer 3, which the parenthetical appears meant to avoid; either is acceptable.

## C02 — Untouched text: README.md, 1.7's *Needs:* line (line 461) lists QuantumEnvelopingAlgebras 5.3 after a bare opener

The line reads `QuantumEnvelopingAlgebras 0.1 (maps of data), 5.3 (the presentation of U̇_A)`. This roadmap has a section 5.3 of its own (PBW bases), so the repository's reader of needs lines takes the bare `5.3` as this roadmap's and loses the supplier edge to QuantumEnvelopingAlgebras §5.3, the presentation the coset-decomposition bullet rests on. The pull request did not write this line; for a separate pull request, the form that is read correctly is `QuantumEnvelopingAlgebras §§0.1 (maps of data) and 5.3 (the presentation of U̇_A)`.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.7: statements not involving the braiding reduce to `G_sc` | `PGL₂ ⊂ SL₂`; `GL₂ ⊂ SL₂ × 𝔾_m` | `ch Δ(α) = e^(2ω)+1+e^(−2ω)` on both sides; `Δ(ε₁)` = `Δ(ω)` in degree `1` | holds | none |
| 1.7: `L ∣ L̃` since `X ⊆ X̃` | `GL₂` trace form; `PGL₂`; torus `ℤ` with `(1,1) = 1/3` | `(L, L̃)` = `(1,2)`, `(1,2)`, `(3,3)`; `{n : n(X,X) ⊆ ℤ} = Lℤ` contains `L̃` | holds | none |
| 1.7: `s = s̃^(L̃/L)` gives `G`'s braiding on `X` | `GL₂` trace form, `s̃² = q` | `s = s̃² = q`; `s̃^(L̃(x,y)) = s^(L(x,y))` for `x, y ∈ X` | holds | none |
| twist through `G̃` against 2.3 | `GL₂`: `ε₁ = ω + ζ`; determinant `2ζ` | `G̃`: `s̃^(2·3/2)·s̃^(2·1/2) = s̃⁴ = q²`; 2.3: `q^((ε₁, ε₁+α)) = q^(1+1) = q²`; determinant `s̃^(2·2) = q²` | agree | none |
| `s̃` in a finite extension, for a given `s` | `k = ℚ(v)`; `k = 𝔽₂(v)`, `GL₂` | root of `t^(L̃/L) − s`, degree ≤ `L̃/L`; then `s̃^L̃ = s^L = q`; char 2: `t² − v` inseparable, still finite | holds | none |
| extension leaves twist and scalars unchanged | `SL₂`, `GL₂` | twist `s^(L(λ,λ+2ρ)) ∈ k`; `χ_μ(λ) = Σ dim·s^(L(2ν,λ+ρ)) ∈ k`, exponents integral since `2ρ ∈ X` | holds | C01 |
| new Check over `ℚ(v)` | `GL₂` trace form; `SL₂` | `(εᵢ,εⱼ) = δᵢⱼ`, `L = 1`, `s = q`; `(ω,ω) = 1/2`, `L = 2`; linearity forces `β(α,ω) = q^((α,ω)) = q`; `f² = v` fails by parity of degree | true | none |
| withdrawn claim | same | `G_sc = SL₂` needs `s_sc² = v`, absent from `ℚ(v)` | false as it stood; the correction is right | none |
| 7.2 char-0 remark (cites 1.7, `z_V`) | block decomposition for `G` from `G_sc` | transported statement involves no braiding: first changed bullet | unaffected | none |
| 9.5 (cites 1.7 for every `G`) | `k` algebraically closed, char `0` | `s̃ ∈ k`; fusion coefficients involve no braiding | unaffected | none |
| 10.3 (cites 1.7) | `PGL₂` in `SL₂`; `GL₂` | braided for `s_PGL₂ = s_SL₂²`: `L'/L = 2/1`, the unchanged third bullet; `GL₂` claimed monoidal only | unaffected | none |
| opening overview ("the `z_V` scalars are proved there and transported back") | new last bullet | transport holds over `k(s̃)`, scalars lie in `k` | consistent | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.7 | QuantumEnvelopingAlgebras 0.1 | yes, on main | yes: a homomorphism of lattices compatible with roots and coroots induces a map of data, functorially | — |
| 1.7 | QuantumEnvelopingAlgebras 5.3 | yes, on main | yes: the presentation of `U̇` over every `A`-algebra, relations in the `αᵢ` and the integers `⟨λ, hᵢ⟩` only | written after a bare opener (C02) |

- Previous review (same head): no findings; its two small corrections stand as C01 and C02 above.
- Source locators: the change adds none and none was opened this round; the seeded sample falls in no changed or affected passage.
- Library declarations: none opened; the change adds no Lean name and `Suggested.lean` is unchanged since the merge base.
- Cross-roadmap citations: the 2 of 1.7 resolved on main; consumers SpidersAndWebs §1.4 (Weyl filtrations for `SL_n` and `GL_n`, no braiding) and QuantumGroupModularData §3.1 (`s_X = s_P^(L_P/L_X)`, the unchanged braided bullet) read and unaffected. Since `b9dd876` main changed only generated status files in this folder and in QuantumEnvelopingAlgebras.
- Automatic checks: all passed. Dependency check: `depcheck: 154 roadmaps, 798 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against b9dd876d85e1 (CYCLE, UNRESOLVED and HELD block)`. Nothing changed outside the folder except the record file. `metadata.toml` has `core = true`.
- Elaboration: `lake env lean` on `Suggested.lean` exits 0 with 19 warnings, all `declaration uses sorry`.
- Fingerprints: 1.7 recorded `strengthened` and read so; right, since the section now requires the reduction over an extension and no longer asserts the braided reduction over `k`.
- Pull request text: title and description read against the head; the counterexample (`β((a,b),(c,d)) = q^(ac+bd)` for `GL₂`, no square root of `v` for `SL₂`) and the account of the two bullets and the Check are true of the head.
- Filed text: none found.

Downstream use: 9.5, the Kac–Walton formula for every root datum, 4 clauses: `fusionCoeff` of `C(G, q)` → 9.4; reduction from `G` to `G_sc` of a statement without braiding → 1.7, first changed bullet; the `G_sc` case through `z_V` → 3.4, over algebraically closed `k`, which contains `s̃`; `N_(λμ)^ν` → 3.3.

Overlap check: read TemperleyLieb, SpidersAndWebs and KacMoodyPartII on main (and QuantumEnvelopingAlgebras, the supplier of 1.7); maps of data are owned by QuantumEnvelopingAlgebras 0.1 and cited here; the change of root datum for `Rep_q` is owned here only; nothing else shared. The six other open pull requests that change this folder merge cleanly with this head.

Source independence: changed passages only; 3 passages (two bullets, one Check) compared with 0 sources, as the change adds no locator and the text is the roadmap's own computation; no layer added, removed or reordered, so contents not compared.

Research link: 1.7 is how the README transports Sawin's results on closed subsets of the Weyl alcove (2006), stated for simply connected simple data, to every root datum; the new bullet records the root of `q` this needs. Rests on the README (Scope and ownership, 9.5).

Scope: mainstream mathematics — headlines carried by Sawin, J. Knot Theory Ramifications 15 (2006), Andersen, Comm. Math. Phys. 149 (1992), and Andersen–Stroppel–Tubbenhauer, Pacific J. Math. 292 (2018), venues as the earlier report of this head recorded them; the change is a correction and adds no section, target or source.

## Filed text

Filed text: none found.

## Not verifiable

- none in the changed or affected text: the change cites no source.

## Source issues

- none

## For the human reviewers

- none
