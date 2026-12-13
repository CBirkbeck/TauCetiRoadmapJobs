# Review of ZeroDimensionalIdeals (pull request #5727 at f452219)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 28 changed lines since `923ab9f`. The change rewrites four source attributions in `README.md` (2.2, 2.3, 3.1, the third Check of 4.2) and the two matching entries of the References; no statement, route, heading or Lean declaration changes. The three attributions to Cox (2020) were read against the arXiv v3 text and are correct, and the sign remark of 2.3 agrees with Conventions; there is no finding, so the folder is accepted, with one format note. The new page locator for Sturmfels's eliminant could not be read against the book and is left to the human reviewers.

## N01 — The eliminant of 4.2 is located as "§2.1, p. 14" in the Check and as "example (2.1) (p. 14)" in the References

In the third Check of 4.2 (line 499) the polynomial is placed in a section, §2.1; the References (lines 754–755) place it at "example (2.1)", which reads as a displayed equation number. A reader cannot tell whether one place or two is meant. Using the same designation in both would settle it.

## Previous findings

The previous review of this folder read it on another pull request (#5534, at `c9802d9`) and had no finding. Its four remarks were all on text this change rewrites:

- Its C01 (2.2 and 2.3 narrower than Cox's statements, not said at the locators): repaired. "Cox (2020), Theorem 1.1, p. 1 (statement only), works over any base field and takes the points and eigenvalues over its algebraic closure" (2.2, lines 224–225), and the same for Theorem 1.2 and (1.2) in 2.3 (lines 254–255).
- Its C02 ("with Cox's sign convention" beside the monic product): repaired. "Cox writes the formula for `det(m_f − X)`. See Conventions for the sign change to the monic characteristic polynomial" (2.3, lines 255–256).
- Its N01 (proof of Cox's Theorem 4.1 given as pp. 6–7): repaired in 3.1 (line 330, "statement and proof on p. 6") and in the References (line 759).
- Its N02 (the degree-8 eliminant without a locator): repaired in form, "the degree-8 eliminant of Sturmfels (2002), §2.1, p. 14" (line 499); the locator itself could not be read (below).

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 2.2 attribution: Cox's Theorem 1.1 is over any field, points and eigenvalues over the closure; the README's is over algebraically closed `K` | `(x² + 1) ⊆ ℝ[x]`, `f = x²`; same over `ℂ` | over `ℝ`: `m_f = −1`, eigenvalue `−1`, no real point; over `ℂ`: points `±i`, `f(±i) = −1`. Cox's form holds, README's needs closedness | sentence true | none |
| 2.3 attribution: Cox's (1.2) is for `det(m_f − X)`, sign change in Conventions | `K[x]/(x − 2)`, `f = x`; `(x²(x − 1))`, `f = x`; `A = 0` | `X − 2` against `2 − X`; `X²(X − 1)` against `(0 − X)²(1 − X) = −X²(X − 1)`, factor `(−1)³`; both `1`, factor `(−1)⁰` | agrees with `(−1)^(dim A)` of Conventions | none |
| 3.1 attribution: Cox's Theorem 4.1, statement and proof on p. 6 | `A = ℝ[ε]/(ε²)`, `α = a + bε`; `A = ℂ`, `α = a + bi` | `λ = 2`, `L = ℝ`: trace `2a = 2 · a`; `λ = 1`, `L = ℂ`: trace `2a = Tr_(ℂ/ℝ)(α)`; separability holds over `ℝ` | formula as quoted in the route holds; proof ends on printed p. 6 | none |
| 4.2, third Check (reworded attribution only) | `x⁸ + (6/25)x⁶ + (17/625)x⁴ + (8/15625)x²` | `= x²·g(x²)`, `15625·g(t/25) = t³ + 6t² + 17t + 8`, discriminant `−3200 ≠ 0`, constant `8 ≠ 0`: squarefree part is `x·g(x²)`, as stated | Check true | none |
| 2.2, 2.3 statements (cited by the changed text, unchanged) | elaborated signatures | `[IsAlgClosed K]`, `[Module.Finite K (MvPolynomial σ K ⧸ I)]` present in both; product is `(X − C (f a)) ^ pointMultiplicity I a`, monic | README and Lean agree | none |

- Source locators checked against the text: 7 in Cox2020 (Theorem 1.1 and Theorem 1.2 with (1.2), printed p. 1, Cox2020 lines 22–40; (1.3), p. 2, line 48; Theorem 4.1 and its proof, p. 6, lines 255–285; Corollary 4.2, p. 7, line 295; Theorem 5.1, p. 8, line 395, proof p. 9, line 400; Theorem 5.3, pp. 9–10, line 446). Of the seeded sample, 2.2, 2.3, 3.1 and 4.2 fall in the change; the other targets are untouched.
- Library declarations: the change names none. The elaborated types of the four affected theorems were compared with their README statements (table).
- Cross-roadmap citations: the changed passages cite no other roadmap, so there is no supplier-citation table. GroebnerEliminationAndBezout (open) cites 2.3 here "over an algebraically closed field", which the unchanged statement still is.
- Record: no layer, heading, item or Lean declaration removed, renumbered or retitled; `Suggested.lean` is identical to `main`.
- Overlap check: read GroebnerEliminationAndBezout, GroebnerGeometry, MultivariateSignDetermination; nothing shared by the change (it adds no object; GroebnerEliminationAndBezout cites 1.1–2.3 here as their owner). The two other open pull requests that change this folder merge cleanly with this head.
- Dependency check: `depcheck: 35 roadmaps, 145 edges, 0 problem(s)`; no UPWARD or CYCLE line. Outside this folder the pull request changes only `TauCetiRoadmap/GroebnerGeometry/`, its own.
- Elaboration: `Suggested.lean` elaborates with `sorry` as the only warning (12 warnings). The automatic checks all passed on this head.
- The pull request's text: its sentence on this folder (Cox's base field and closure in §§2.2–2.3, the determinant sign, the proof page of the trace formula, the page of the eliminant) agrees with the head; the title holds.

Source independence: changed passages only; 4 changed passages compared with 1 source (Cox2020), none shared; largest share of the changed locators Cox2020, 5 of 7; Sturmfels (2002) could not be read; no layer added, removed or reordered, so the arrangement was not compared.

Research link: Layers 2 and 3 are the eigenvalue theorem, Stickelberger's characteristic-polynomial formula and the trace-form count of real solutions (Scheja–Storch 1988; Pedersen–Roy–Szpirglas, as surveyed by Cox 2020); rests on the README's References and Cox2020 lines 383–397.

## Not verifiable

- Sturmfels (2002), §2.1 and example (2.1), p. 14 (the new locator of the eliminant in 4.2 and in the References), and Theorem 2.6, p. 17 (2.2): no legal copy was read; the preprint address the README gives was not accepted as an author's page. The polynomial's squarefree part was computed independently of the book.

## Source issues

- none

## For the human reviewers

- **Not tested.** The new locator "Sturmfels (2002), §2.1, p. 14" for the degree-8 eliminant (`TauCetiRoadmap/ZeroDimensionalIdeals/README.md`, lines 499 and 754–755) was not read against the book or the cited preprint.
- **Licence.** The README cites Sturmfels's book through `math.berkeley.edu/~bernd/cbms.pdf` (References, line 753); its status as the author's own page could not be settled automatically.
