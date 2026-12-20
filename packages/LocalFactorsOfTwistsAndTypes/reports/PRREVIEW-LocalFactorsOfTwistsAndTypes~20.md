# Review of LocalFactorsOfTwistsAndTypes (pull request #7284 at 0aacbae)
Folder: `TauCetiRoadmap/RiemannHypothesisForDirichletLFunctions/LocalFactorsOfTwistsAndTypes/`
**Verdict:** accepted

**Summary.** A review of the change against `main`: 10 changed lines since `7bd4391`. The change replaces five citations of AutomorphicLFunctionsAndLocalFactors Layer AL.4 (in 7.1, the Dependencies of Layer 7, the scope paragraph and the supplier contracts) by §§AL.4.1.1 and AL.4.1.2; both sections were opened at this head and state what 7.1 and 7.2 use, and the two statements were recomputed against them. Accepted with no finding; one small correction (the description states no order against #3027, whose head conflicts in this README) and one format note on untouched text, neither blocking. Nothing is left for a human to decide.

## C01 — The description states no order against #3027, whose head conflicts in this README

A maintainer who merges one of the two cannot tell from either text which is rebased. A trial merge of this head with the head of #3027 (RiemannHypothesisForDirichletLFunctions: published theory to the general roadmaps) reports a content conflict in `TauCetiRoadmap/RiemannHypothesisForDirichletLFunctions/LocalFactorsOfTwistsAndTypes/README.md`: the README at that head still has "AutomorphicLFunctionsAndLocalFactors Layer AL.4" in the three places this change narrows (7.1's route and `*Needs:*`, the Dependencies of Layer 7). A sentence in the description would settle it, for example: "#3027 changes the same lines of several of these READMEs; whichever merges second is rebased and keeps the section citations."

## N01 — Untouched text: `README.md`, route of 4.1 (line 448) and References (line 953), Zelevinsky's paragraph 3.1 is cited without a section sign

In "Theorems 4.2, 6.1, 9.3 and 9.7, 3.1, Propositions …" the bare "3.1" reads as a Theorem 3.1; line 448 itself treats 3.1 as a paragraph ("3.1, pp. 180–181") beside Proposition 3.4. "§3.1" in both places would avoid the misreading. For a separate pull request.

## Previous findings

- The previous review of this folder (at `5004c1e`, in another pull request) had no finding and no small correction. Of its two format notes, the first stands as N01 (untouched text); the second, on the wording "proved by Lemme 3.5" in 6.4, lies in untouched text and was not re-read against Henniart this round, so it is not raised again.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result | Change |
|---|---|---|---|---|
| 7.1 local formula, with the Euler factor of §AL.4.1.1 (`P = ∏(1 − α_i T)` for the standard `r`) | `n = 1`; `n = 2`, `μ = 1`, split `v` | `n = 1`: parameter `μ̃(ϖ)`, shift `(1+1)/2 − 1 = 0`, both sides `L(z, μ̃χ)`. `n = 2`: `α = (q^{1/2}, q^{−1/2})`, `∏(1 − α_i χ(ϖ) q^{−z})⁻¹ = L(z − ½, χ) L(z + ½, χ)`; formula: shifts `+½, −½` | agree | none |
| 7.1 global product, with §AL.4.1.2 (partial product over `v ∉ S`) | wrong shift `(n − 1)/2 − i`, `n = 1` | gives `L(z − 1)`, against `L(z)` from the parameter | the stated shift is the one the parameter gives | none |
| 7.2 (iii), with §AL.4.1.2 (bound `q_v^a`, `Σ q_v^{−σ} < ∞` for `σ > 1`) | `a = κ = (n − 1)/2`; trivial representation of `GL_n` | abscissa `κ + 1 = (n + 1)/2`; trivial: factors `L(z + (n−1)/2 − i)`, `0 ≤ i < n`, extremal `ζ`-factor at `z − (n−1)/2` converges iff `Re z > (n+1)/2` | agree; bound sharp | none |
| 7.2 (ii), unit of the bound | trivial representation of `U(2)`, inert place | parameter `(q_w^{1/2}, q_w^{−1/2}) = (q_v, q_v⁻¹)`; bound `q_w^{(n−1)/2} = q_v`, attained; `q_v^{1/2}` would fail | agree | none |
| Scope paragraph: "Satake Euler products with their convergence (§§AL.4.1.1 and AL.4.1.2)" | the headings at this head | AL.4.1.1 "The unramified L-group Euler factor"; AL.4.1.2 "Convergence of partial automorphic Euler products" | true | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 7.1 | AutomorphicLFunctionsAndLocalFactors §AL.4.1.1 | yes, at this head | yes: `L(s,t,r) = P_{t,r}(q^{−s})⁻¹`, `P = ∏(1 − α_i T)` for `GL_n` standard | the Satake Euler factor the route inserts the parameter in |
| 7.1 | AutomorphicLFunctionsAndLocalFactors §AL.4.1.2 | yes | yes: `L^S(s,π,r) = ∏_{v∉S} P_{t_v,r}(q_v^{−s})⁻¹` and its convergence | the partial product of the global clause |
| 7.1 | AutomorphicLFunctionsAndLocalFactorsPartII §§2.3, 3.4 | yes (headings 2.3, 3.4) | yes: unramified unitary doubling formula; unitary standard `L`-function from doubling | unchanged citation |
| 7.1 | SmoothRepresentationsOfLocalGroups §§SR.4.2–SR.4.4 | yes | yes: spherical parameters, `GL_n`, unramified unitary groups | unchanged citation |
| 7.1 | MetaplecticAutomorphicForms §6.10a | yes ("Standard doubling factors and global product") | yes | unchanged citation |
| Layer 7 Dependencies | AutomorphicLFunctionsAndLocalFactors §§AL.4.1.1 and AL.4.1.2 | yes | yes, as above; 7.2's route names §AL.4.1.2 for `Σ_w q_w^{−σ} < ∞` | agrees with the `*Needs:*` of 7.1 and 7.2 |
| Layer 7 Dependencies | HermitianFormsAndLattices §§2.1, 4.2; SmoothRepresentationsOfLocalGroupsPartII §§0.3–0.4; SmoothRepresentationsOfLocalGroups §SR.4.1 | yes (headings 2.1, 4.2; 0.3, 0.4; SR.4.1) | yes | unchanged citations |

- Source locators checked against the text: none; the changed lines hold supplier citations only, and the one source locator beside them (Harris–Kudla–Sweet §6, in 7.1) could not be read (below).
- Library declarations opened: none needed; `Suggested.lean` is unchanged (four declarations).
- Cross-roadmap citations resolved: 11 sections in 6 roadmaps, each at this head (AutomorphicLFunctionsAndLocalFactors, its Part II and MetaplecticAutomorphicForms as this pull request leaves them).
- Base against head: 7 layers, none removed, retitled or added; no heading and no Lean declaration removed or added; 5 lines replaced in `README.md`. Outside the folder the pull request changes 33 `README.md` files, all in roadmap folders that are its own.
- Automatic checks: all passed. Dependency check: `depcheck: 52 roadmaps, 180 edges, 0 problem(s)`, no UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against 7bd439154ab7 (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration: `lake env lean` on `Suggested.lean` gives one warning, `declaration uses 'sorry'` at line 123.
- Seeded sample: 7.1 and 7.2 lie in changed or affected passages and are the rows above; the other sampled targets lie in untouched, unaffected text.
- Pull request's text: the title and the first bullet ("Replace whole-layer and multi-layer citations … with the specific results each roadmap uses") describe this folder's change exactly; the other bullets concern other folders. `metadata.toml` of the family has `core = true`.

Overlap check: read SmoothRepresentationsOfLocalGroups, AutomorphicLFunctionsAndLocalFactors and BaseChangeAndGaloisRepresentationsForUnitaryGroups (with ThetaKernelsForUnitaryDualPairs and FiniteReductiveGroups by their headings); nothing shared: the change moves no ownership, and Satake Euler factors and their convergence stay with AutomorphicLFunctionsAndLocalFactors §§AL.4.1.1–AL.4.1.2. #3027 changes the same README and conflicts (C01).

Source independence: changed passages only; the 5 changed lines are supplier citations with no prose taken from a source, so 0 passages compared with 0 sources; no source locator added or changed; arrangement not compared, the change adds, removes and reorders no layer. Harris–Kudla–Sweet 1996 could not be read.

Research link: Layers 4 and 6 state the Zelevinsky classification (Zelevinsky 1980), the local converse theorem (Henniart 1993; Jacquet–Liu 2018; Chai 2019) and the characterisation of the local Langlands correspondence for `GL_n` by `ε`-factors of pairs (Henniart 1993, 2002); rests on the README.

Scope: mainstream mathematics — a revision that adds no section, target or source, only narrower supplier citations; the roadmap's targets are stated in Zelevinsky, Ann. Sci. É.N.S. 13 (1980), and Henniart, Invent. Math. 113 (Springer, 1993), venues read on the Numdam title page and the GDZ record at the previous review; Tadić, Ann. Sci. É.N.S. 19 (1986), likewise.

## Not verifiable

- Harris–Kudla–Sweet, J. Amer. Math. Soc. 9 (1996), §6 (cited in 7.1, untouched text beside the changed `*Needs:*` line): the DOI's landing page at the publisher refused the request (HTTP 403) and no other legal copy was found.

## Source issues

- none

## For the human reviewers

- none
