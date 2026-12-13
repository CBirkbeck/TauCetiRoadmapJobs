# Review of ZeroDimensionalIdeals (pull request #5534 at c9802d9)

**Verdict:** accepted

**Summary.** An incremental re-review of the 8 lines changed since `4a1df4c`: the repaired code span in §3.3, the sentence for §3.3 in the Dependencies of Layer 3, and the new scope paragraph relating §3.3 to RealRootCountingAndIsolation §4.3. All three are correct (the scope paragraph was recomputed on `R[X]/(f)` and resolved against §§4.1 and 4.3 of that roadmap at this head), and no finding remains, so the folder is accepted. Two small corrections and two format notes of the previous review stand in untouched text, none blocking. The Basu–Pollack–Roy locator of §3.3 is still left to the human reviewers.

## C01 — Untouched text: `README.md`, 2.2 and 2.3 take the ideal over the algebraically closed field itself, narrower than Cox's statements

Layer 2 opens by taking the points "over `K` itself" (lines 201–202) and 2.2, 2.3 assume `K` algebraically closed, while Cox's Theorem 1.1 and formula (1.2) are for any field with the points over its algebraic closure (Cox2020 lines 13–40). The README does not say at these locators that it is narrower. Naming Cox's setting at the two locators would do; this text is not part of the change.

## C02 — Untouched text: `README.md`, 2.3, "with Cox's sign convention" reads as if the displayed formula used it

The parenthesis at line 254 follows the monic product `∏ (X − C (f a)) ^ μ(a)`, whereas Cox's (1.2) is for `det(m_f − x I)`. "Cox states it for `det(m_f − X)`, see Conventions" would read correctly; this text is not part of the change.

## N01 — Untouched text: `README.md`, 3.1 and References, the proof of Cox's Theorem 4.1 is on p. 6 only

Lines 329 and 809 give "proof pp. 6–7"; the proof ends on p. 6 (Cox2020 line 285).

## N02 — Untouched text: `README.md`, the Check of 4.2 on "Sturmfels's degree-8 eliminant" has no locator

Line 537 attributes the polynomial to the book without a page or example number.

## Previous findings

The previous review, of `4a1df4c`, had no finding (no R item) and accepted the folder. Its small corrections and format notes at this head:

- Its C01 (§3.3 against RealRootCountingAndIsolation §4.3) — repaired: "For `A = R[X]/(f)` with `f ≠ 0`, §3.3 gives the signature clause of RealRootCountingAndIsolation §4.3 in the power basis of its §4.1" (Scope, lines 689–692).
- Its C02, C03 — not repaired; written again as C01, C02 above.
- Its N01 (unbalanced code span) — repaired: "and `A` a finite-dimensional commutative" (line 415).
- Its N02 (Dependencies of Layer 3) — repaired: "§3.3 uses the trace calculation of §§3.1–3.2 and Tau Ceti's algebraic closedness of `R[i]`" (line 460).
- Its N03, N04 — not repaired; written again as N01, N02 above.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| Scope paragraph: §3.3 at `A = R[X]/(f)`, `f ≠ 0`, is the signature clause of RealRootCountingAndIsolation §4.3 | `f = x² − 2`, `h = x`; `f = x² + 1`, `h = 1`; `f = (x−1)²`, `h = 1`; `f` a nonzero constant; `f = 0` | Gram in `1, x`: `[[0,4],[4,0]]` → 0 = 1 − 1; `diag(2,−2)` → 0 = 0; `[[2,2],[2,2]]` → 1 = 1; `A = 0`, empty matrix, 0 = 0; `R[X]` not finite, correctly excluded | holds | none |
| Scope paragraph: "in the power basis of its §4.1" | the definition of `Her(f, g)` in §4.1 | entry `(j,k)` is the trace of multiplication by `g Xʲ⁺ᵏ` on `K[X]/(f)`, i.e. the Gram entry of `trace(h u v)` at `Xʲ, Xᵏ`; §4.1 names `AdjoinRoot.powerBasis` | holds | none |
| Scope paragraph: "also gives the individual inertia indices" | §4.3, first bullet | `sigPos` = real roots with `g > 0` plus pairs with `g(β) ≠ 0`; `sigNeg` likewise; §3.3 states only the difference | holds | none |
| Dependencies sentence for §3.3 | the route and Needs line of §3.3 | route extends the local-factor calculation of §§3.1–3.2; Needs lists `TauCeti.RealClosure.isAlgClosed_quadraticAlgebra` | agrees | none |
| §3.3 first sentence (code span) | the statement at lines 415–424 | spans now balanced; statement otherwise word for word as reviewed: signature = `#{φ(h) > 0} − #{φ(h) < 0}` | unchanged | none |

The rows for the untouched statements stand as in the previous review, of `4a1df4c`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Scope and ownership (new paragraph) | RealRootCountingAndIsolation §4.3 | yes, at this head (the pull request's own folder); the link's anchor matches the heading | yes: signature of `Her(f, g)` is `TaQ(g, f)` over a real closed field | a comparison, not a supplier edge; no route here uses it |
| Scope and ownership (new paragraph) | RealRootCountingAndIsolation §4.1 | yes | yes: `Her(f, g)` defined by traces on `K[X]/(f)` in the power basis | — |

- Source locators checked against the text: 0 (the change adds none). The seeded sample falls in the change only at 3.3, whose one locator (Basu–Pollack–Roy, Theorem 4.100) is unreadable as before.
- Library declarations: the change names none that the previous review did not open at the pin.
- Cross-roadmap citations resolved: 2 (table above). RealRootCountingAndIsolation names this roadmap's §2.3 and §§3.1–3.2 in its scope "not used by a route", and this paragraph names its §4.3 as a comparison: no route in either direction, each object has one owner.
- Overlap check: read GroebnerEliminationAndBezout, GroebnerGeometry, ToricIdealsAndMarkovBases, RealRootCountingAndIsolation, PolynomialRemainderSequencesAndResultants; the one-variable Hermite theorem is owned by RealRootCountingAndIsolation §4.3 and the general-algebra signature by §3.3 here, now stated in Scope; nothing else shared. The other open pull request changing this folder merges cleanly.
- Record: no layer, heading or Lean declaration removed or renumbered by the change; `Suggested.lean` is unchanged since `4a1df4c`.
- Dependency check: `depcheck: 35 roadmaps, 145 edges, 0 problem(s)`; no UPWARD or CYCLE line. The pull request changes nothing outside its four roadmap folders.
- Elaboration: `Suggested.lean` elaborates with `sorry` as the only warning (13 theorems). The automatic checks all passed on this head.
- The pull request's text: its sentence on this folder (§3.3 over arbitrary ordered real closed fields, nonreduced algebras and the zero algebra included) agrees with the head; the title and the count "three changed suggested Lean files" still hold.

Source independence: changed passages only; 2 added passages (the Dependencies sentence, the scope paragraph) compared with 2 sources (Cox2020, CoxDAndrea2023), none shared; they cite no source; largest share of the change's locators: none added; no layer added, removed or reordered, so the arrangement was not compared.

Research link: Layer 3 is the trace-form count of real solutions (Pedersen–Roy–Szpirglas, as surveyed by Cox 2020), now over every real closed field, the form in which Basu–Pollack–Roy (2006) use it for multivariate sign determination; rests on the README's References and Cox2020 lines 383–397.

## Not verifiable

- Basu–Pollack–Roy, *Algorithms in Real Algebraic Geometry*, second edition, §4.6, Theorem 4.100, pp. 151–152 (the locator of 3.3, untouched by this change): the Springer copy is paywalled and no legal copy with the 2006 numbering was read. The statement and route of 3.3 were verified by computation in the previous review.

## Source issues

- none

## For the human reviewers

- **Not tested.** Basu–Pollack–Roy (2006), Theorem 4.100, pp. 151–152, the only source §3.3 cites (`TauCetiRoadmap/ZeroDimensionalIdeals/README.md`, lines 436 and 799–800), could not be read: wording and locator of §3.3 were not compared with it.
