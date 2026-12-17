# Review of KatoEulerSystems (pull request #6704 at 9c74256)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 56 changed lines since `2eed295`. This review checked the new §4.1a (Momose's algebra splits at ordinary places), the new entries in the Layer 4 Dependencies and the References, and the pull request's text, against this head; the folder is the same as at the head the previous review read. The statement of 4.1a has the hypotheses of Brown–Ghate, Theorem 3.3.1, its commutant proof is correct and uses only 4.1 and `AutomorphicGaloisRepresentations` §5.1, and the three Checks are numerically right. There are no findings. There is one small correction, on the description: it does not say that BernoulliBoundsForClassGroupEigenspaces §13.1 on `main` already covers the ordinary case. There are two format notes, one on untouched text. Nothing is left for a human to decide.

## C01 — The description does not say that 4.1a is a case of a statement another roadmap on `main` owns

A reader of the description learns of two overlaps with family roadmaps on `main` (PadicFamilies §1.7a, StableHomotopyKTheory §4.24a) and would conclude there is no third. There is one. BernoulliBoundsForClassGroupEigenspaces §13.1 on `main` states that B splits at `λ₀` whenever `V_λ(f)` restricted to `G_(ℚ_p)` is reducible, and its ownership paragraph claims "the splitting of Momose's quaternion algebra at reducible places (Layer 13)". A newform ordinary at `p ∤ N` satisfies that hypothesis (the first Check of §13.1 there says so), so the statement of 4.1a is the ordinary good-reduction case of §13.1. The head of #3027 settles it: there §13.1 cites KatoEulerSystems §4.1a at the ordinary places above primes not dividing the level and keeps the other reducible places as its own.

The smallest repair is one more sentence in "What it leaves for the rest", in the form of the two already there, for instance: "In the same way, BernoulliBoundsForClassGroupEigenspaces states on `main`, in its §13.1, that Momose's algebra splits wherever the local representation at `p` is reducible, and claims that splitting in its ownership paragraph; KatoEulerSystems §4.1a states the case of an ordinary place above a prime not dividing the level. #3027 makes §13.1 cite §4.1a for that case; until that change merges, both roadmaps state it." The README needs no change: 4.1a cannot cite a later roadmap.

## N01 — Untouched text: README, 4.10 (the proof, "lowers the weights by `2r`"): "weights" means Frobenius weights, but the cited PadicHodgeRegulators §0.1 uses "weight" for the Hodge–Tate weight

"lowers the Frobenius weights by `2r`" would be unambiguous. Carried over from the earlier reviews; the pull request does not touch the sentence, and it belongs in a separate pull request.

## N02 — The corrected coefficient `a₅ = −1` has no locator

The second Check of 4.1a and the correction in the Brown–Ghate reference entry state `a₅ = −1` for the form in `S₃(38, χ₋₁₉)` without saying where a reader can confirm it. The LMFDB label 38.3.b.a would do, as 4.1 does for 243.2.a.d (its expansion is `q + βq² + 2βq³ − 2q⁴ − q⁵ − 4q⁶ + ⋯`, `β² = −2`); or the one-line reason that `χ₋₁₉(5) = 1` makes `a₅` real, hence rational, so `a₅² = −8` is impossible.

## Verified sound

| statement | instances tried | values computed (each side) | result |
|---|---|---|---|
| 4.1a: B splits at `λ₀` when `p ∤ N`, `a_p` a λ-adic unit | Brown–Ghate Exs. 4.3.1–4.3.4 (`F⁰ = ℚ`); Γ trivial | 4.3.1: `a₃² = 6`, ramified at 3; 4.3.2: `a₅² = −5`, ramified at 5; 4.3.3: `a₅ = 0`, ramified at 5; 4.3.4: `a₅ = −1`, split at 5 | every ramified good place is non-ordinary |
| 4.1a against its sources | BrownGhate2003 line 1245 (Thm 3.3.1, printed p. 1656); RibetParis1981 line 332 (Thm 6, p. 274) | source: `p ∤ N`, `v(a_p² ε(p)⁻¹) = 0`, equivalently `w(a_p) = 0` for one or all `w | v`; README: `a_p` a λ-adic unit | same hypotheses; Ribet is weight 2 as stated |
| 4.1a proof: dimension count | `B_(λ₀) = D` division, `t = [F:F⁰]` | `dim V_(λ₀) = 2t`; `V ≅ D^(t/2)`; `C = M_(t/2)(D^op)` with simple module of dimension `4·t/2 = 2t`; `dim ker(ρ(τ) − c) ≥ 1` and `< 2t` | contradiction; `t` odd already forces split (`4 ∤ 2t`) |
| 4.1a proof: existence of τ | `p = 2, 3`; `k = 2, 3` | `κ(H ∩ I_p)` open in `ℤ_p^×`, infinite; `(k−1)`-torsion of `ℤ_p^×` finite | τ with `κ(τ)^(k−1) ≠ 1` exists for all p, `k ≥ 2` |
| 4.1a proof: eigenvalues of `ρ_f(τ)` | cohomological vs arithmetic realization (AGR §5.1 gives both) | unramified piece: eigenvalue 1; nrd `= κ^(1−k)` on H (4.1): other eigenvalue `κ(τ)^(1−k)`; arithmetic: `κ(τ)^(k−1)` | distinct in either convention |
| 4.1a proof: C-stability | `ρ_f(τ)` in the image of `B_(λ₀)` | `x ∈ C` commutes with `ρ_f(τ)`, so preserves `ker(ρ_f(τ) − c)` | holds |
| Check 1 (Γ trivial) | `t = 1` | `B ⊂ M₂(F)`, `dim_F B = 4 = dim M₂(F)` | split everywhere; agrees with 4.1 |
| Check 2: `S₃(38, χ₋₁₉)` | LMFDB 38.3.b.a; BrownGhate2003 line 1769 (Ex. 4.3.4, p. 1674) | `a₃ = 2β`, `a₅ = −1`, `β² = −2`; `χ₋₁₉(5) = (1/5) = 1`; inner twist 19.b; X ramified at {2, ∞} | 5-adic unit, split at 5: true |
| Check 3: `S₂(57, χ₅₇)` | BrownGhate2003 line 1755 (Ex. 4.3.2, p. 1674) | `a₅² = −5`, `v₅(a₅) = 1/2`; `χ₅₇(5) = (2/5) = −1`, so `a₅` purely imaginary, consistent; twists `χ₋₃, χ₋₁₉, χ₅₇`; X ramified at {2, 5}; `5 ∤ 57` | non-ordinary and ramified at 5: true |
| References: correction of Ex. 4.3.4 | printed `a₅² = −8` (line 1774) against 38.3.b.a | `a₃² = 4β² = −8`, `a₅² = 1` | correction right |
| 4.1a second paragraph (X against B) | Ribet1985 lines 241–243, 252–258 (pp. 190–191); BrownGhate2003 lines 527, 540 (pp. 1629–1630) | D quaternion with the Brauer class of X, commutant of X; nrd∘ρ a `(k−1)`-th power of the cyclotomic character; 2.3.6 weight 2, 2.3.8 `k ≥ 2` | as stated |
| 4.1a against BernoulliBounds §13.1 on `main` | ordinary at `p ∤ N` | ordinary ⇒ `V_λ(f)|G_(ℚ_p)` reducible ⇒ §13.1 gives the same conclusion | 4.1a is a case of §13.1 (C01) |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 4.1a | AutomorphicGaloisRepresentations §5.1 | yes (at this head; the pull request's change to that folder does not touch §5.1) | yes: classical `k ≥ 2`, `p ∤ N`, `a_p` a λ-adic unit; `0 → V⁺ → V → V⁻ → 0` with unramified quotient, unramified sub on the cohomological realization | |
| Layer 4 Dependencies | AutomorphicGaloisRepresentations §5.1 | yes | yes, as above | the only line changed outside 4.1a and the References |

- Source locators checked against the text: 8 (Brown–Ghate Theorems 2.3.6, 2.3.8, 3.3.1, Examples 4.3.2, 4.3.4 with printed pages 1629, 1630, 1656, 1674; Ribet 1981 Theorem 6, p. 274; Ribet 1985 §3, pp. 190–191). Coefficients checked against LMFDB 38.3.b.a. No target of the seeded sample lies in or cites the changed text (4.1a is cited only in the References).
- Earlier review (of the head before this one; the folder has not changed since): no findings, no small corrections. Its two format notes are not repaired and are carried as N01 (untouched text) and N02.
- Record: against the merge base no layer or item is removed or retitled; one heading added (4.1a); `Suggested.lean` unchanged; no supplier added or dropped (§5.1 of a supplier already in the contracts).
- Other open pull requests: at the head of #3027 the folder is this head's without §4.10 and its citations, which `main` has gained since; 4.1a and its reference entries are the same there. Its BernoulliBoundsForClassGroupEigenspaces cites §4.1a as stated.
- Automatic checks: all passed. Dependency check: `depcheck: 39 roadmaps, 154 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean`: only `declaration uses sorry`, at lines 52 and 77. The three elaborated signatures are unchanged and none lost a binder.
- No file outside the pull request's own folders changes; the added lines hold no gap wording or HTML comment.
- Overlap check: read ModularIwasawaMainConjectures, ModularIwasawaMainConjecturesPartII, BeilinsonFlach, PadicFamilies; nothing shared with those. Searched `main` for the object: BernoulliBoundsForClassGroupEigenspaces §13.1 owns the splitting at reducible places and KatoEulerSystems §4.1a its ordinary good-reduction case; the later roadmap cites the earlier at #3027 (C01).

Downstream use: 4.1a (the one statement the change adds), 5 clauses: non-CM newform, F, Γ, `F⁰`, B → 4.1; λ above `p ∤ N` with `a_p` a λ-adic unit → stated; splitting at `λ₀` → 4.1a; ordinary filtration → AutomorphicGaloisRepresentations §5.1; consequence (admissibility) → admissible_of_split in 4.1. Not statable in Lean at the pins (no carrier for `ρ_f` or B); `Suggested.lean` rightly unchanged.

Source independence: 7 passages compared with 3 sources (changed passages only): the 4.1a statement against Brown–Ghate Theorem 3.3.1 and Ribet Theorem 6; the proof against Brown–Ghate's proof (crystalline slopes, a different route); the second paragraph against Brown–Ghate pp. 1629–1630 and Ribet 1985 pp. 190–191; two Checks against Examples 4.3.2 and 4.3.4; the reference entry. None shared beyond forced formulas. Largest share Kato2004, roughly 90 of about 265 locators (rough count); contents not compared, since no layer is added, removed or reordered.

Research link: 4.1a makes Momose's quaternion algebra split, hence (by admissible_of_split of 4.1) Kato's fixed-space hypothesis 13.4(v) hold, at every ordinary place of a non-CM newform; it rests on Brown–Ghate (2003), Theorem 3.3.1 and Ribet (1981), Theorem 6, and feeds Kato's (2004) Theorems 12.4–12.5. Based on the README and BrownGhate2003 §3.3.

## Not verifiable

- Ribet 1980 (Math. Ann. 253), Theorem 5.1, and Momose, Theorem 4.1: cited in 4.1a only "as stated in Brown–Ghate, Theorem 2.3.6", which was checked; Ribet 1980 is paywalled and Momose's paper is not among the roadmap's recorded sources.

## Source issues

- **Misprint** in BrownGhate2003 at Example 4.3.4, p. 1674: the source says `a₅² = −8` for the primitive form in `S₃(38, χ₋₁₉)` and deduces ordinarity at 5; it should be `a₃² = −8`, with `a₅ = −1` a 5-adic unit; affects nothing.

## For the human reviewers

- none
