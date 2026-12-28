# Review of HigherLocalFieldRamification (pull request #9705 at afb6f2c)
**Verdict:** accepted

**Summary.** Accepted: the three findings of the previous review are repaired and the repairs are correct. The vector ramification index is now the multiplicative degree quotient, with the compositum form kept only under linear disjointness, and the Check of 0.2 uses the `ℤ/p^M`-span and weighted homogeneity. There is one small correction, to the pull request's description, and no format note; it does not block. The published text of Abrashkin 2007 remains unreadable here, and a specialist's confirmation of the corrected co-Epp theorem is still left to the human reviewers.

## C01 — The description's list of corrections to the source omits the vector ramification index

Point 9 of the description lists the places where the roadmap departs from [Abrashkin 2007, §§1–3], and a reader comparing with the source relies on it. Since this head, 2.2 of `TauCetiRoadmap/HigherLocalFieldRamification/README.md` (lines 407–413) takes `e_r = [M(r) : L(r)]/[M(r − 1) : L(r − 1)]` with values in `ℚ_{>0}`, and says that the second form the published §3.2 (a) equates it with, `[M(r) : L(r)M(r − 1)]`, is not multiplicative in general (Check at lines 425–429: `ē(M/K) = (p, p, 1/p)`). The description does not mention it.

Add to point 9, for instance: "the vector ramification index of §3.2 (a): the degree quotient, with rational coordinates; the compositum form holds under linear disjointness (separable extensions) only".

## Previous findings

- R01 — repaired: 2.2 defines `e_r = [M(r) : L(r)]/[M(r − 1) : L(r − 1)]` in `ℚ_{>0}`, states multiplicativity in towers, restricts the compositum form and the `e_N = 1` criterion to linear disjointness, and adds the Check `ē(M/K) = (p, p, 1/p)`.
- R02 — repaired: the Check of 0.2 takes the `ℤ/p^M`-span of the classes of Witt vectors over `𝔽_q` and of `[ct^{−b}]`, `c ∈ 𝔽_q`, and records the `𝔽_9` example showing why.
- R03 — repaired: "weighted homogeneous of weight `p^n` when the `i`-th components have weight `p^i`", hence ordinary degree at most `p^n` and valuation `≥ p^na` for `a ≤ 0`.
- N01 — repaired: 2.1, 2.4 and the References now say "unverified against [Hyodo 1986]", "unverified against [Ax 1970]", "(unverified)"; no reading narrative remains.

## Verified sound

Here `K_0 = 𝔽_p((u))((s))((t))`, `K = K_0(θ)`, `θ^p = t + su^p`, `M = K(s^{1/p})`, with constants `K_0(1) = 𝔽_p((t))`, `K_0(2) = 𝔽_p((s))((t))`.

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 2.2: vector index, quotient form | `K/K_0`, `M/K`, `M/K_0` | Degrees by level `(1,1,p)`, `(p,p²,p)`, `(p,p²,p²)`: indices `(1,1,p)`, `(p,p,1/p)`, `(p,p,1)` | Matches the Check | None |
| 2.2: multiplicativity in towers | `K_0 ⊂ K ⊂ M` | `(1,1,p)·(p,p,1/p) = (p,p,1)` equals `ē(M/K_0)`; compositum form gives `(p,p,p)` | Quotient form multiplicative, compositum form not | None |
| 2.2: valuation scaling | `u ∈ K_0` | `v_{K_0}(u) = (0,0,1)`; `ē(M/K_0)·(0,0,1) = (0,0,1)`; `u` is third parameter of `M = 𝔽_p((u))((s^{1/p}))((t^{1/p}))` | Agree | None |
| 2.2: compositum form under linear disjointness | `[M(r):L(r)] = [M(r):L(r)M(r−1)]·[L(r)M(r−1):L(r)]` | Second factor is `[M(r−1):L(r−1)]` exactly when linearly disjoint; `ℓ`-th root of `t_N`, `ℓ ≠ p`: both forms `ℓ` | Integer, forms agree | None |
| 2.2: separable implies linearly disjoint | `α ∈ M(r−1)` separable over `L` | Minimal polynomial over `L` has coefficients algebraic over `L(r−1)`, so in `L(r−1)`; stays irreducible over `L(r)` | Holds | None |
| 2.2: second Check, inseparable `N = 2` | `M = L(t_2^{1/p})` | Levels `(1,1,p)`: `e_1 = 1`, `e_2 = p/1 = p` | Unchanged under the new definition | None |
| 2.3: Herbrand function uses `ē(E(r)/K(r))^{−1}` | `E/K` separable | Linear disjointness applies, index integral, `e_r = [E(r):K(r)E(r−1)]` | No dependent statement changes | None |
| 0.2: weighted homogeneity | `p = 3`, `S_1 = X_1 + Y_1 − X_0²Y_0 − X_0Y_0²` | Weights `3, 3, 2+1, 1+2`: all `3`; ordinary degrees `1, 1, 3, 3 ≤ 3` | Holds | None |
| 0.2: reduction to the stated generators | component `j` of valuation `≥ p^ja`, `j ≤ M−1` | `V^j[y] ≡ F^jV^j[y] = p^j[y]`; `[ct^{−b}] ≡ [c^{1/p}t^{−b/p}]` for `p ∣ b`; so `p ∤ b ≤ −p^{M−1}a` | Finite generating set over `ℤ/p^M` | None |
| 0.2: scalar action does not descend | `𝔽_9 = 𝔽_3(i)`, `M = 1` | `i³ − i = −2i = i`, class `0`; `i·i = −1`, trace to `𝔽_3` is `−2 = 1 ≠ 0` | Example correct | None |
| 2.1: fixed-field attribution | Abrashkin2007 preprint §3.1 | States `C(N)_p^{Γ_K} = K` as well known, citing Hyodo with no locator (Abrashkin2007 line 534) | README's attribution accurate | None |

Rows for untouched statements stand as in the previous review, of `b8ef23d`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.2 | FunctionFieldArithmetic §3.1 | Yes, main | Yes | Artin–Schreier–Witt operator and quotient; heading at line 656 |
| 2.1 | HigherLocalClassFieldTheoryFoundations §0.5 | Yes, main | Yes | Finite extensions; heading at line 199 |
| 2.1 | PadicPeriodRings §2.1 | Yes, main | Yes, dimension one | General completed field and Ax–Sen–Tate; heading at line 278 |

- Sources: three locators checked in arXiv:math/0503200v1 for the changed passages: §3.1 (fixed field, Abrashkin2007 line 534), §3.2 (a) (degree-quotient definition, line 580), §3.2 (valuation `v_L = ē(L_1/L)^{−1}v_{L_1}`, line 586).
- Libraries: `WittVector.wittAdd` opened in `Mathlib/RingTheory/WittVector/Defs.lean`; Lean statements unchanged, four signatures compared with the README, no lost binder.
- Suppliers: three cross-roadmap citations of the changed sections resolved above; the uses of `ē` in LocalAnabelianGeometryPartIII §§5.1–5.2 are for separable extensions, where the index is integral.
- Automatic checks: all passed, including the targeted build, the dependency check, the section check and the supplier-gap check; none set aside. Dependency check rerun: `depcheck: 165 roadmaps, 1111 edges, 0 problem(s)`. Section check rerun: `sections: 0 finding(s) against 539f589b7ccd (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`.
- Elaboration: `lake env lean` on `TauCetiRoadmap/HigherLocalFieldRamification/Suggested.lean` gives two `sorry` warnings and nothing else.
- Scope and change: the diff adds no section, target or source; no layer added, removed or reordered; no change outside the pull request's three folders; no fingerprint transition; `core = true`.
- Filed text: none found.

Overlap check: read LocalAnabelianGeometryPartII (main and open), FieldOfNorms (open), HigherLocalClassFieldTheoryFesenko and HigherLocalClassFieldTheoryKato; the higher topology belongs to Fesenko §1.1 and is cited, classical field-of-norms theory to FieldOfNorms; the higher-dimensional standardization and filtration are owned here. Nothing else shared.

Source independence: changed passages only, 4 passages compared with one source, the arXiv preprint of Abrashkin2007; none shared. Largest share: Abrashkin2007, 38 of 54 bracketed source citations. No layer was added, removed or reordered, so the arrangement was not compared again. The published text could not be compared.

Research link: the co-Epp theorem, the `J(N)`-filtration and the P-topology are the inputs of Abrashkin's higher field-of-norms functor and analogue of the Grothendieck conjecture (Abrashkin 2007, §§4–9, read in the preprint; Abrashkin 2004, §2); the README's Summary names LocalAnabelianGeometryPartIII as the consumer.

Scope: mainstream mathematics — number theory. Abrashkin, J. Algebraic Geom. 16 (2007), DOI resolves to the AMS (text not readable); Abrashkin, J. Théor. Nombres Bordeaux 16 (2004), read on Numdam. Cited authors do not match the contributor. Lowest rung: higher local fields of HigherLocalClassFieldTheoryFoundations.

## Filed text

Filed text: none found.

## Not verifiable

- The published Abrashkin 2007 text (paywalled): the README's sentence that §3.2 (a), p. 689, also writes `e_r = [M(r) : L(r)M(r − 1)]` could not be read; the arXiv preprint v1 gives the degree quotient only, which is the definition the roadmap now uses. Printed page numbers were not checked.
- Hyodo 1986 and Ax 1970, which the README marks unverified: the sources service found no legal copy of either (the publishers' pages are paywalled). Abrashkin 2002, Prop. 10, likewise not read.
- The complete induction of the separable co-Epp theorem through cases (a0)–(c), as in the previous review.

## Source issues

- none

## For the human reviewers

- The counterexample in README 1.3 contradicts Abrashkin's unrestricted separable-standardization assertion (Theorem 1, Prop. 3.1). Specialist confirmation of the corrected theorem and its induction remains appropriate.
- The published Abrashkin 2007 text, carrying 38 of 54 bracketed source citations, was unreadable; comparison used [arXiv:math/0503200v1](https://arxiv.org/abs/math/0503200v1), whose numbering differs.
- The description's point 2 says the route for group invariance (README 2.4) is the contributor's own; the first-residue-field statement is stated without proof in Abrashkin 2004 §2.2 and rests on the unread Abrashkin 2002.
