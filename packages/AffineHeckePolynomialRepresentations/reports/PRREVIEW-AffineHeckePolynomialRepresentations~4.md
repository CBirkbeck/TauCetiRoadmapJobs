# Review of AffineHeckePolynomialRepresentations (pull request #4804 at e469814)

**Verdict:** accepted

**Summary.** Accepted: this is an incremental re-review of the 77 lines changed since `6fec9e8`, and no finding was made. The three small corrections of the previous review are repaired: the intertwiners now live in the localization at the central element `Δ = ∏_{j≠k}(1 − X_j/X_k)`, the Laurent extension is specified as the localization at `∏_j X_j`, and the independence of `F` has a checkable conclusion; each was recomputed and is correct. The new citation of Kato 1981 was read at its locator and supports the text. There is one small correction and one format note, neither blocking. Macdonald's book still could not be read legally, so its locators, including the new (4.2.10), are unverified; that and the credit line are left to the human reviewers.

## C01 — Section 2.2 now uses §2.1, which its *Needs* line does not list

The new text of 2.2 (lines 134–135) localizes `A_N` at `Δ` and says "It is central by §2.1", so the construction of the intertwiners depends on the centre theorem of 2.1; the *Needs* line of 2.2 (line 156) still reads "§§1.2–1.3; native tensor products / scalar extension". An implementer planning from the *Needs* lines would start 2.2 without the one input that makes the localization a ring. Adding "§2.1 (centrality of `Δ`)" to that line settles it. (The dependency is real and creates no cycle: 2.1 needs only §§1.1–1.3.)

## N01 — The credit line is left without its heading, and two sentences still describe the state of the library

Removing the heading "Credits" left its sentence (lines 192–193) as a loose paragraph at the end of the References; it also names only Macdonald, while the description credits Kato as well. In the ownership section, "still needs construction at the pinned library" and "specify pending proofs" (lines 168–171) describe a moment in time; "is not a declaration of the pinned library" would say the same timelessly.

## Previous findings

The previous report had no finding (R); its small corrections and format notes are accounted for here.

- C01 (localization for the intertwiners) — repaired: "set `Δ=∏_{j≠k}(1-X_j/X_k)` and localize the whole algebra at this symmetric Laurent polynomial. It is central by §2.1." The repair introduced C01 above.
- C02 (field and Laurent form) — repaired: "states the polynomial version over a field … Construct its Laurent extension by localizing the polynomial ring at `detX=∏_j X_j`"; the docstring says the same.
- C03 (independence of `F`) — repaired: "sending every extended-affine basis vector `T_w` to the vector with the same label w in `ℤ^N ⋊ S_N`".
- N01 (locators for 2.1 and 2.2) — repaired: Macdonald (4.2.10) for 2.1 (unverified), Kato 1981 Theorems 2.1–2.2, p. 935, for 2.2 (verified).
- N02 (closing sections narrate) — partly repaired: both headings are gone and the content moved to the ownership section; see N01 above.
- N03 (typography) — repaired: "Mathematics 157", "Chapters 2–4"; no line of `Suggested.lean` exceeds 100 characters.
- N04 (summary states no theorem) — repaired: the Summary states the relations over every commutative ring, the centre over `ℚ(v)`, and irreducibility for ratios outside `{1,t,t⁻¹}`.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 2.2 central localization at `Δ` | N = 1, 2; general N | N = 1: empty product, `Δ = 1`. N = 2: `Δ = (1−r)(1−r⁻¹) = −(1−r)²/r`, fixed by `s_1`. General: `S_N` permutes ordered pairs `(j,k)`. | symmetric, hence central by 2.1; `1 − r_i` is the factor `(j,k) = (i,i+1)`, so a unit after localizing | C01 |
| 2.2 `Φ_i` in that localization | `Φ_i = c_i s_i` in the polynomial model, `c_i = (t r_i − 1)/(r_i − 1)` | `c_i·s_i(c_i) = (t r_i −1)(r_i − t)/(r_i − 1)²`; denominators divide a power of `Δ` | equals the README; all `Φ_i` and their products lie in one ring | none |
| 1.3 Laurent extension at `detX` | `g = X_1⋯X_N`, any `f`; N = 1 | `T_i(gf) = t g f + c_i(g·s_i f − g f) = g·T_i f` since `s_i g = g`; N = 1: no operator, `R[X_1^{±1}]` | `detX` commutes with each `T_i`; polynomial ring localized at `detX` is the Laurent ring | none |
| 1.1 independence of `F` | two fields `F`, `F′` | both quotients indexed by `ℤ^N ⋊ S_N` with the same length, simple reflections and length-zero subgroup; relations depend only on these | label-preserving isomorphism is well defined | none |
| 2.2 criterion against Kato 1981 | Theorem 2.1 (regular), Theorem 2.2 (general) | regular = trivial stabiliser = `ξ_i ≠ ξ_j`; `e_α(λ) = 1 − q_α λ(t_α)⁻¹` nonzero for `λ` and `λ⁻¹` ⇔ ratio `≠ t^{±1}` | README's locus `{1,t,t⁻¹}` is Kato's regular case; README states sufficiency only | none |
| Summary, irreducibility sentence | against 2.2 | same hypothesis (pairwise ratios outside `{1,t,t⁻¹}`), same field `ℚ(v)` | agrees | none |

The rows for the untouched statements (the operator, its quadratic, cross and braid relations, the convention `X_i = θ_(-e_i)`, the centre, the five Lean theorems) stand as in the previous review, of `6fec9e8`; the diff changes no Lean statement (a docstring and one line break only).

- Source locators checked against the text: 2 of 2 new Kato locators (Kato81 lines 222–233: Theorem 2.1, attributed there to Matsumoto, and Theorem 2.2, both under the running head of printed p. 935; setting: complex Hecke algebra of a modified affine Weyl group, irreducible root system, Kato81 lines 76–106). The new Macdonald locator (4.2.10), p. 61, not checked.
- Cross-roadmap citations resolved: SmoothRepresentationsOfLocalGroupsPartII SRU.5.4 on main (unramified-principal-series-irreducibility; it cites the same Kato Theorem 2.2, p. 935); the SR.1.5 and TypeAHeckeAlgebras §1.1 citations are unchanged. DoubleAffineHeckeAlgebras at its open head still consumes §§1.1–1.3 and JackIntegralTransforms §1.3; neither depends on a changed passage.
- Dependency check: `depcheck: 48 roadmaps, 176 edges, 0 problem(s)`; no UPWARD or CYCLE line. Nothing changed outside the folder.
- Elaboration: `Suggested.lean` elaborates with five `sorry` warnings and nothing else; no `set_option`, no sorried data.
- Automatic checks: all passed.
- Pull request text: title and description read against this head; no sentence is contradicted (three files added; the Lean change is documentation and whitespace; suppliers as stated).

Overlap check: read DoubleAffineHeckeAlgebras, MacdonaldPolynomials, JackIntegralTransforms; nothing shared. SmoothRepresentationsOfLocalGroups SR.1.5 owns the generic affine algebra, Bernstein presentation and centre, TypeAHeckeAlgebras §1.1 the finite algebra, SmoothRepresentationsOfLocalGroupsPartII SRU.5.4 the p-adic irreducibility criteria; all three are on main and cited, and the new paragraph of 2.2 says the last is not reproposed.

Source independence: changed passages only; 2 passages (the criterion sentence of 2.2 and of the Summary) compared with 1 source (Kato 1981, Theorems 2.1–2.2), none shared; largest share Macdonald 2003, 7 of 9 locators, text and table of contents not readable; no layer was added, removed or reordered, so the arrangement was not compared again.

Research link: The polynomial representation and intertwiners are the affine-Hecke input to Cherednik's double affine Hecke algebras and Macdonald polynomials (Macdonald 2003, Chapter 4) and rest on the Bernstein presentation (Lusztig 1989, through SmoothRepresentationsOfLocalGroups SR.1.5); DoubleAffineHeckeAlgebras consumes §§1.1–1.3. Rests on the README.

## Not verifiable

- Macdonald, *Affine Hecke Algebras and Orthogonal Polynomials* (2003): (4.2.10), p. 61, newly cited in 2.1, and the locators of 1.2, 1.3, 2.2 and the References: no legal copy was found (the publisher's page is paywalled); numbers, pages and content are unverified.
- The description's statements about an external validation run and its checksums: no evidence available here; the file was elaborated independently for this review.

## Source issues

- none

## For the human reviewers

- Not tested: Macdonald 2003, the source with the largest share of the locators (7 of 9), could not be read; the wording and arrangement checks were not made against it.
- Scope: the last lines of the README attribute the original drafting to a "sol 6.1-assisted" campaign with AI-assisted follow-up; the subject (affine Hecke algebras; Macdonald 2003, Kato 1981) is published, refereed mathematics.
- Licence: Kato 1981 was read in the University of Tokyo repository's scan (the DOI the README gives), which the project's records class as an institutional copy.
