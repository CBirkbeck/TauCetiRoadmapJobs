# Review of EffectiveDiophantineMethods (pull request #7885 at c6c93b1)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 113 changed lines since `1fa9a99`. I checked every statement, Check and proof step of the two new Layer 0 sections, plus the one changed sentence of Scope and ownership. §0.12 is the split-prime vanishing criterion and §0.13 gives denominator and conjugate bounds and verification by reduction. Every Check was recomputed and is true, every proof route closes, and every Mathlib name on the new Needs lines exists at the pin. There is no finding. The pull request is accepted with two small corrections and two format notes, one of them on untouched text. The first correction is that the new sections cite no source, and their Needs lines leave out the Mathlib Kummer–Dedekind and conjugate-bound results that their routes use. The second is that the Provenance paragraph does not cover the new sections. Nothing is left for a human to decide.

## C01 — §§0.12–0.13 cite no source, and their Needs lines leave out the Mathlib results their proof sketches rest on

An implementer of §0.12(b) and (e) is not pointed to what the library already provides for exactly these steps. These are also the only two sections of the roadmap with no source. The proof sketch at lines 758–765 uses three facts: the fundamental identity `Σ e f = d`, Kummer–Dedekind at a prime where `f` is separable modulo `p`, and the fact that a nonzero algebraic integer has a conjugate of absolute value at least 1. The §0.13 sketch at lines 815–817 uses the triangle inequality and multiplicativity at every embedding. None of these appears on the Needs lines at 777 and 826.

The pinned Mathlib has all of them:

- `Ideal.sum_ramification_inertia_eq_finrank` (`RingTheory/RamificationInertia/Basic.lean`).
- `NumberField.RingOfIntegers.ZModXQuotSpanEquivQuotSpan`, `NumberField.Ideal.span_sub_intCast_mem_primesOver` and `NumberField.Ideal.inertiaDeg_span_sub_intCast` (`NumberTheory/NumberField/Ideal/KummerDedekind.lean`). Their hypothesis is `¬ p ∣ exponent θ`, so the route would add the step that `p ∤ disc f` implies it.
- `NumberField.exists_conjugate_one_le_norm`, `NumberField.house_add_le` and `NumberField.house_mul_le` (`NumberTheory/NumberField/House.lean`).

I would add these to the two Needs lines. I would also add a textbook locator for the norm of a principal ideal, the fundamental identity and Kummer–Dedekind, as every other section does. Mathlib's Kummer–Dedekind file cites Neukirch's *Algebraic Number Theory* for that theorem.

## C02 — The Provenance paragraph does not say whether §§0.12–0.13 have a counterpart in the formalization it surveys

Line 7936 reads "Sections 0.1–0.9 and Layers 1–6 have no counterpart in these two directories". The bullets after it discuss §§0.10–0.11. The new §§0.12–0.13 fall under neither, so a reader cannot tell whether they have prior art there. If the two directories hold nothing on reductions at split primes, the sentence would read "Sections 0.1–0.9, 0.12–0.13 and Layers 1–6 …".

## N01 — In §0.13(a), line 784, the matrices are given sizes `l × m` and `m × n` and then summed as "two matrices of equal size"

The sentence would read more cleanly with the sum stated on its own: "a pair for `X + Y` when `X` and `Y` have the same size".

## N02 — Untouched text: README §1.3, proof sketch (line 943): a code span still ends inside "i.e."

The span reads "`…cC·exp(−δX), i.e`. `X < (1/δ)log(cC/μ)`". It would read "`… < cC·exp(−δX)`, i.e. `X < (1/δ)log(cC/μ)`". This repeats N01 of the previous review.

## Previous findings

The previous review of this roadmap folder, made of another pull request whose text is now on `main`, had no finding.

- **C01 is repaired on `main`.** It concerned the line claiming that AdelicImagesAndModularCurves uses §§3.30–3.31. Downstream consumers now reads "ArithmeticDynamics uses the complete genus-two and genus-four point lists with their displayed rank hypotheses" (line 7894).
- **C02 does not apply here.** It concerned that pull request's own description.
- **N01 is not repaired.** It lies in untouched text that this change does not affect, and is carried above as N02.

## Verified sound

| Statement | Instances tried | Values computed | Result |
| --- | --- | --- | --- |
| §0.12(a) norm criterion | `ℚ(i)`, `T = {(3)}`, `α = 3`; `T = ∅`; `K = ℚ` | `∏N(𝔭) = 9 = 3·3 = ∏B_σ`: hypothesis fails exactly at `α ≠ 0`; `T = ∅` forces `|N(α)| < 1` | true; sharp at an inert prime |
| §0.12(b) split primes | `ℚ(√2)`, `S = {7, 17}`, `P = 119`; `ℚ(i)` at 2 | `√2 ↦ 3, 4 (7)`, `6, 11 (17)`; `a + b√2` killed by all four iff `119 ∣ a, b`; `ℚ(i) → 𝔽₂`: one map | true; ramified 2 excluded |
| §0.12(c) comparison | `ℚ`, `α = 1`, `β = −1`, `S = {2}` | `2B = 2 = P`, `1 ≡ −1 (mod 2)` | true; strict inequality needed |
| §0.12(d) denominators | `ℚ(√2)`, `x = (1+√2)/3`, `D = 3`, `S = {7}` | conjugates ≈ 0.805, −0.138; `DB ≈ 2.41 < 7`; `φ₃(x) = 4·3⁻¹ ≡ 6 ≠ 0` | consistent with `x ≠ 0` |
| §0.12(e) roots and maps, comparison with §0.6 | `X² − 2`, `p = 7`, `a = 3` | Vandermonde `4 − 3 = 1 ≠ 0`; `f′(3) = 6` unit, `f(3) = 7`: datum; `(1+3)/3 ≡ 6` both ways | agree |
| §0.12 Checks 1–6 | as stated | `3² ≡ 4² ≡ 2 (7)`; `N(3−√2) = 7`; `3+√2 ≈ 4.41`; image 6; `2+i ↦ 4, 0 (5)`; `ℤ[√3] → 𝔽₃`: `√3 ↦ 0` | all true |
| §0.13(a) pairs | `J = [[1,1],[1,1]]`; `X = Y = (1/2)` | `J² = 2J`, pair `(1, 2)` attained; `1/4` needs `DD′ = 4`, `lcm = 2` fails | true; `DD′` needed |
| §0.13(b) polynomial values | `x = 1/2`, `g = X² − X` | `L₂ = L₁ = 1`, bound `3/4 ≥ 1/4`; `4·g(x) = −1`, `2·g(x) = −1/2` | true |
| §0.13(c) verification | `ℚ`, `S = {7}`, `x = 1/2`; `g = 2X − 1`, `g = X² − X` | bounds `4 < 7`, `3 < 7`; reductions `2·4 − 1 ≡ 0`, `16 − 4 ≡ 5`; `g(x) = 0`, `−1/4` | equivalence holds both ways |
| §0.13(c) pentagon shape | `s` products of two, `t` of three | `k = 3`, `L₂ ≤ s`, `L₃ ≤ t`, `L₀ = L₁ = 0` gives `D³(sB² + tB³)` | matches (b) |
| §0.13(d) invertibility and rank | `(7)` at 2; `(2)` at 2; `J = (1,1)ᵀ(1,1)` | 7 a unit of `ℤ_(2)`, not of `ℤ`; ranks 0 mod 2, 1 over `ℚ`; `J` rank 1 mod p, factor through `r = 1` | true |
| Scope and ownership, line 7944 | headings at lines 718, 779 | names §§0.12–0.13, the ids those headings carry | true |
| Needs lines (C01) | lines 777, 826 against sketches 758–765, 815–817 | fundamental identity, Kummer–Dedekind, conjugate at least 1 used; none listed; all in Mathlib at the pin | C01 |
| Provenance (C02) | line 7936 | covers §§0.1–0.9 and Layers 1–6, bullets §§0.10–0.11; §§0.12–0.13 in neither | C02 |

- **Source locators.** The changed text cites none. The seeded sample (§§0.8, 1.4, 2.16, 2.20, 3.4, 3.6, 3.25, 4.16, 5.19, 5.22, 6.9, 6.16, 6.17, 6.28, 6.37) lies outside the changed text, and no changed passage cites any of it. I read §0.6, which §0.12(e) cites: its datum condition holds for every integer lift of a simple root modulo `p`.
- **Library declarations opened at the pin.** All nine declarations on the new Needs lines, plus the `NumberField.Embeddings` namespace, exist: `NumberField.house`, `Ideal.absNorm_dvd_norm_of_mem`, `Algebra.norm_eq_prod_embeddings`, `Polynomial.discr`, `Ideal.primesOver`, `Matrix.isUnit_iff_isUnit_det`, `MvPolynomial`, `Matrix.rank` and `IsLocalRing`. I also opened the seven declarations named in C01.
- **Cross-roadmap citations.** The changed sections cite no other roadmap, so no supplier-citation table is needed. No roadmap on `main` or in an open pull request cites §0.12 or §0.13.
- **Record.** The change is 112 insertions and 1 deletion (the Scope sentence, reworded). No layer, item or id is removed, renumbered or retitled. §§0.12–0.13 are new ids at the end of Layer 0. Nothing changes outside the folder, and no fingerprint changes.
- **Automatic checks.** All passed. Dependency check: `depcheck: 80 roadmaps, 301 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 1fa9a990374e`. Elaboration of the unchanged `Suggested.lean`: 12 `declaration uses sorry` warnings and nothing else.
- **Not rerun.** The downstream-use check was not run because this is a review of a change. The one-tactic probe and `#check` comparison were not rerun because `Suggested.lean` is unchanged since the merge base. §§0.12–0.13 add no headline theorem.
- **Filed text.** None found.

Overlap check: read DiophantineApproximationAndTranscendence (§§0.2–0.3), HeightsRationalPointsAndObstructions, HyperellipticCurves and EllipticCurves (scope, on main and at their open revisions), ComputationalNumberTheory (§§0.13, 2.9, 2.23) and ArithmeticDynamics (scope), and beyond the lists ClassicalArithmeticCompletion (its monogenic Kummer–Dedekind input) and the open PresentationsOfMonoidalCategories; nothing shared: the split-prime vanishing criterion of §0.12 and the denominator and bound pairs of §0.13 have no other owner, and Kummer–Dedekind, the fundamental identity and the house bounds are Mathlib's.

Source independence: changed passages only. The two new sections cite no source, so no passage had a source to compare against. Their wording was compared with the docstrings of the Mathlib declarations they name (`Ideal.absNorm_dvd_norm_of_mem`, `NumberField.house`, `Matrix.isUnit_iff_isUnit_det`, the Kummer–Dedekind file), and none is shared. The arrangement was not compared, since no layer was added, removed or reordered.

Research link: the roadmap's targets are the exact steps behind the solutions of Thue, Thue–Mahler and S-unit equations by Tzanakis and de Weger (1989, 1992) and de Weger (1989), with Matveev's and Yu's bounds. §§0.12–0.13 add an exact identity test in number fields, and the README names the pentagon equation of F-symbols as one use. This rests on the README's Summary and §0.13(c).

Scope: mainstream mathematics — the added §§0.12–0.13 are classical algebraic number theory (the norm of an ideal divides the norms of its elements, Σef = n, Kummer–Dedekind); Neukirch, Algebraic Number Theory (Springer, Grundlehren 322, 1999) and Marcus, Number Fields (Springer, 1977), venues read from Mathlib's bibliography at the pin, which formalises these inputs.

## Filed text

Filed text: none found.

## Not verifiable

- Neukirch and Marcus were not opened, since both are paywalled. Their venues were read from Mathlib's bibliography, and no locator in them is asked for.
- Belabas, *Topics in computational algebraic number theory* (J. Théor. Nombres Bordeaux 16 (2004)), was sought as a refereed statement of the multimodular argument. Its open copies did not answer.
- The AxiomMath/Mordell repository was not read for counterparts of §§0.12–0.13 (C02).

## Source issues

- none

## For the human reviewers

- none
