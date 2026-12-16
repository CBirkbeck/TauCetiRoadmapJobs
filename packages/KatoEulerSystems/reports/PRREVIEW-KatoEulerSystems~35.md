# Review of KatoEulerSystems (pull request #6704 at 8118a5d)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 56 changed lines since `2eed295`. This review checked the new §4.1a (Momose's algebra splits at ordinary places), the new entries in the Layer 4 Dependencies and the References, and the pull request's text, all against this head. The statement of 4.1a has the same generality as Brown–Ghate, Theorem 3.3.1, and as Ribet's Theorem 6 for weight two. Its commutant proof is correct and uses only 4.1 and `AutomorphicGaloisRepresentations` §5.1. Both Checks are numerically right, and so is the corrected coefficient of Brown–Ghate's Example 4.3.4. There are no findings and no small corrections. There are two format notes, neither blocking: one is carried over from the earlier reviews and concerns untouched text. Nothing is left for a human to decide.

## N01 — Untouched text: README, 4.10 (line 1920): "weights" there means Frobenius weights, but the cited PadicHodgeRegulators §0.1 uses "weight" for the Hodge–Tate weight

"lowers the weights by `2r` … (`PadicHodgeRegulators` §0.1)" would be unambiguous as "lowers the Frobenius weights by `2r`", because §0.1 there gives `ℚ_p(1)` weight `+1` by its filtration definition. This is carried over from the earlier reviews. The pull request does not touch the sentence; it belongs in a separate pull request.

## N02 — The corrected coefficient `a₅ = −1` has no locator

The Check of 4.1a (line 1550) and the correction in the Brown–Ghate entry (line 3687) state `a₅ = −1` for the form in `S₃(38, χ₋₁₉)` without saying where a reader can confirm it. One option is the LMFDB label of that newform, 38.3.b.a, which is how 4.1 already cites 243.2.a.d. The LMFDB expansion is `q + βq² + 2βq³ − 2q⁴ − q⁵ − 4q⁶ + ⋯` with `β² = −2`, so `a₃² = −8` and `a₅ = −1`. Another option is the one-line reason: `χ₋₁₉(5) = 1`, so `a₅` is real and `a₅² = −8` is impossible.

## Verified sound

| statement | instances tried | values computed (each side) | result |
|---|---|---|---|
| 4.1a, B splits at `λ₀` when `p ∤ N` and `a_p` is a λ-adic unit | Brown–Ghate (BG) Examples 4.3.1–4.3.4, all with `F⁰ = ℚ`; Γ trivial | 4.3.1: `a₃² = 6`, `v₃ = 1/2`, ramified at 3; 4.3.3: `a₅ = 0`, ramified at 5; 4.3.2: `v₅(a₅) = 1/2`, ramified at 5; 4.3.4: `a₅ = −1`, split at 5 | every ramified good place is non-ordinary; no counterexample |
| 4.1a, against its sources | BG Thm 3.3.1 (BrownGhate2003 line 1245, printed p. 1656); Ribet Thm 6 (RibetParis1981 line 332, p. 274) | BG: `p ∤ N`, `v(a_p²ε(p)⁻¹) = 0` at a place of `F⁰`, ⇔ `w(a_p) = 0` at one or all `w`; Ribet: weight 2 | same hypotheses and generality; wording independent |
| 4.1a proof: dimension count | `t = [F:F⁰]`; `B_(λ₀) = D` a division algebra | `dim V_(λ₀) = 2t`; `V ≅ D^(t/2)`; `C = M_(t/2)(D^op)`, simple module of dim `4·t/2 = 2t`; `dim ker(ρ(τ)−c) = t`, in `(0, 2t)` | contradiction holds; `t` odd forces a split algebra anyway |
| 4.1a proof: existence of τ | `p = 2, 3`; `k = 2, 3` | `κ(H∩I_p)` is open in `ℤ_p^×`; its `(k−1)`-torsion is finite (only `±1` when `p = 2`); `c = κ(τ)^(1−k) ≠ 1` | τ exists for every p and k ≥ 2 |
| 4.1a proof: convention of the eigenvalues | Kato's `V(f)` (cohomological realization) vs the arithmetic one (AGR §5.1) | nrd on H is `κ^(1−k)` (4.1): eigenvalues `1, κ(τ)^(1−k)`; arithmetic: `1, κ(τ)^(k−1)` | both distinct; the argument holds in either convention |
| 4.1a proof: other places `λ'` above `λ₀` | reduced characteristic polynomial of `ρ(τ)` | `(X−1)(X−c) ∈ F⁰_(λ₀)[X]`, the same on every `V_(λ')` | properness only needs the factor `V_λ` |
| Check 1 (Γ trivial) | `F⁰ = F`, `t = 1` | `B ⊂ M₂(F)` of dimension 4 equals `M₂(F)`; `2t = 2` is not divisible by 4 | true |
| Check 2: `S₃(38, χ₋₁₉)` | LMFDB 38.3.b.a; BG Ex. 4.3.4 (line 1769, p. 1674) | `a₂ = β`, `a₃ = 2β`, `a₄ = −2`, `a₅ = −1`, `a₆ = −4`, `β² = −2`; `χ₋₁₉(5) = (1/5) = 1`; X ramified at {2, ∞} | `a₅` is a 5-adic unit, so split at 5; true |
| Check 3: `S₂(57, χ₅₇)` | LMFDB 57.2.d.a, `ν⁴+4ν²+9 = 0`; BG Ex. 4.3.2 (line 1755, p. 1674) | `a₅ = ν²+2`, `a₅² = −9+4 = −5`; `a₂² = 2`; twists by characters of conductor 3, 19, 57; X ramified at {2, 5} | non-ordinary and ramified at 5; true |
| References: correction of BG Ex. 4.3.4 | BG line 1774 against 38.3.b.a | printed `a₅² = −8`; actual `a₃² = 4β² = −8`, `a₅² = 1` | correction right (Source issues) |
| 4.1a second paragraph (cited 4.1, B against X) | Ribet1985 lines 241–243 (p. 190) and 252–258 (p. 191); BG lines 527, 540 (pp. 1629–1630) | D is a quaternion algebra with the Brauer class of X; `ρ|_H` lands in `(D⊗ℚ_l)^×`, nrd is the `(k−1)`-th power; BG 2.3.6 for weight 2, 2.3.8 for k ≥ 2 | as stated |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 4.1a | AutomorphicGaloisRepresentations §5.1 | yes (on `main`; this pull request does not change it) | yes: for a classical newform with `k ≥ 2`, `p ∤ N` and `a_p` a λ-adic unit, a filtration with an unramified quotient, which is the unramified sub on the cohomological realization | already in this README's supplier contract (§§5.1–5.2) |
| Layer 4 Dependencies | AutomorphicGaloisRepresentations §5.1 | yes | yes, as above | the only line changed outside 4.1a and the References |

- Source locators checked against the text: 8 (BG Thms 2.3.6, 2.3.8, 3.3.1, Exs. 4.3.2, 4.3.4 and the printed pages; Ribet 1981 Thm 6, p. 274, and pp. 263–276; Ribet 1985 §3, pp. 190–191). Coefficient data checked against LMFDB 38.3.b.a and 57.2.d.a. No sampled target lies in or cites changed text: none of them cites 4.1a or AGR §5.1.
- Earlier review: it had no findings and no small corrections. Its one format note (on "weights" in 4.10) is not repaired: the sentence stands unchanged at line 1920 and is carried over as N01.
- Record: against the merge base, no layer or item is removed or retitled. One heading is added (4.1a). `Suggested.lean` is unchanged. The folder's change against current `main` is the same 56 lines. No supplier is added or dropped.
- Other open pull requests: 4.1a and its References entry are identical, line for line, at the head of the parent pull request this one is split from. That pull request's consumer BernoulliBoundsForClassGroupEigenspaces cites §4.1a as stated. The description says this part merges first.
- Automatic checks: all passed. Dependency check: `depcheck: 38 roadmaps, 161 edges, 0 problem(s)`.
- Elaboration of `Suggested.lean`: only `declaration uses sorry`, at lines 52 and 77.
- The added lines hold no hidden characters, HTML comments or gap wording. No file outside the pull request's own folders changes.
- Overlap check: read ModularIwasawaMainConjectures, ModularIwasawaMainConjecturesPartII, BeilinsonFlach and PadicFamilies. Nothing is shared: no other roadmap on `main` or at an open head states the splitting of Momose's algebra, which stays with 4.1's owner.
- Pull request's text: the KatoEulerSystems bullet, "carried unchanged" and "merged with `main`'s changes, without conflict" agree with this head. The source dates (2003, 1981) lie in the stated range.

Source independence: 7 passages compared with 3 sources (changed passages only): the 4.1a statement against BG Thm 3.3.1 and Ribet Thm 6; the proof against BG's proof of 3.3.1, which takes another route (crystals and slopes, not the inertia commutant); the second paragraph against BG pp. 1629–1630 and Ribet 1985 pp. 190–191; the two Checks against BG Exs. 4.3.2 and 4.3.4; the References entry. None is shared beyond forced formulas. The largest share is Kato2004, roughly 90 of about 265 locator strings (rough count). Contents were not compared: no layer is added, removed or reordered.

Research link: 4.1a gives Momose's quaternion algebra split, and so (through admissible_of_split in 4.1) Kato's fixed-space hypothesis 13.4(v), at every ordinary place of a non-CM newform. This rests on Brown–Ghate (2003), Theorem 3.3.1 and Ribet (1981), Theorem 6, and feeds Kato's (2004) divisibility theorems 12.4–12.5. Based on the README and BrownGhate2003 §3.3.

## Not verifiable

- Ribet 1980 (Math. Ann. 253), Theorem 5.1, and Momose, Theorem 4.1: cited in 4.1a only "as stated in Brown–Ghate, Theorem 2.3.6", which was checked. Ribet1980 is settled as uncertified, and Momose is not in the manifest.

## Source issues

- **Misprint** in BrownGhate2003 at Example 4.3.4, p. 1674: the source says `a₅² = −8` for the primitive form in `S₃(38, χ₋₁₉)` and deduces that it is ordinary at 5; it should say `a₃² = −8` (and `a₅ = −1`, a 5-adic unit), since `χ₋₁₉(5) = 1` makes `a₅` rational; affects nothing.

## For the human reviewers

- none
