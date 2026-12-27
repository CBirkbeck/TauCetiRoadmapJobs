# Review of LocalFactorsOfTwistsAndTypes (pull request #7284 at 26b4db1)
Folder: `TauCetiRoadmap/RiemannHypothesisForDirichletLFunctions/LocalFactorsOfTwistsAndTypes/`
**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since `0aacbae`, so this round checked the pull request's title and description against the head, the supplier sections the folder's five changed lines cite (two of those suppliers were edited since), and the automatic checks. The description now states the order against #3027, which settles the previous small correction; the cited sections §§AL.4.1.1 and AL.4.1.2 still state what 7.1 and 7.2 use. Accepted with no finding and no small correction; one format note on untouched text, not blocking. Nothing is left for a human to decide.

## N01 — Untouched text: `README.md`, route of 4.1 (line 448) and References (line 953), Zelevinsky's paragraph 3.1 is cited without a section sign

In "Theorems 4.2, 6.1, 9.3 and 9.7, 3.1, Propositions …" the bare "3.1" reads as a Theorem 3.1, while line 448 treats 3.1 as a paragraph ("3.1, pp. 180–181") beside Proposition 3.4. "§3.1" in both places would avoid the misreading. For a separate pull request.

## Previous findings

- The previous review (at `0aacbae`) had no finding. Its small correction C01 (no stated order against #3027) is repaired: the description's "Merge order" section says #3027 and this pull request merge in any order, the second rebasing and keeping both sets of edits. Its format note N01 lies in untouched text and stands as N01.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result | Change |
|---|---|---|---|---|
| 7.1 local formula, against the Euler factor of §AL.4.1.1 as it reads at this head (`P = ∏(1 − α_i T)` for `GL_n` standard) | `n = 1`; `n = 2` and `n = 3`, `μ = 1`, `T = χ(ϖ) q^{−z}` | `n = 1`: shift `(1+1)/2 − 1 = 0`, both sides `L(z, μ̃χ)`. `n = 2`: `α = (q^{1/2}, q^{−1/2})` gives `L(z − ½, χ) L(z + ½, χ)`; formula shifts `+½, −½`. `n = 3`: `α = (q, 1, q⁻¹)`; shifts `+1, 0, −1` | agree | none |
| 7.2 (iii), against §AL.4.1.2 at this head (eigenvalue bound `q_v^a`, `Σ q_v^{−σ} < ∞` for `σ > 1`) | `a = (n − 1)/2`; trivial representation of `GL_2` | abscissa `a + 1 = (n + 1)/2`; `n = 2`: extremal factor `ζ(z − ½)` converges iff `Re z > 3/2 = (n+1)/2` | agree | none |

The rows of the previous review, of `0aacbae`, stand for the untouched statements.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 7.1 | AutomorphicLFunctionsAndLocalFactors §AL.4.1.1 | yes, at this head | yes: `L(s,t,r) = P_{t,r}(q^{−s})⁻¹`, `P = ∏(1 − α_i T)` for `GL_n` standard | heading and statement unchanged since `0aacbae` |
| 7.1 | AutomorphicLFunctionsAndLocalFactors §AL.4.1.2 | yes | yes: `L^S(s,π,r) = ∏_{v∉S} P_{t_v,r}(q_v^{−s})⁻¹`, absolutely convergent | unchanged since `0aacbae` |
| 7.1 | AutomorphicLFunctionsAndLocalFactorsPartII §§2.3, 3.4 | yes (headings 2.3, 3.4) | yes | that README changed since `0aacbae` in §7 and its supplier lists, not in 2.3 or 3.4 |
| 7.1 | SmoothRepresentationsOfLocalGroups §§SR.4.2–SR.4.4 | yes | yes | README unchanged since `0aacbae` |
| 7.1 | MetaplecticAutomorphicForms §6.10a | yes ("Standard doubling factors and global product") | yes | the changes to that README since `0aacbae` do not touch 6.10a |
| Layer 7 Dependencies | AutomorphicLFunctionsAndLocalFactors §§AL.4.1.1 and AL.4.1.2 | yes | yes, as above | agrees with the `*Needs:*` of 7.1 and 7.2 |
| Layer 7 Dependencies | HermitianFormsAndLattices §§2.1, 4.2; SmoothRepresentationsOfLocalGroupsPartII §§0.3–0.4; SmoothRepresentationsOfLocalGroups §SR.4.1 | yes | yes | unchanged citations |

- Source locators checked against the text: none; the folder did not change, and its changed lines against the base hold supplier citations only.
- Library declarations opened: none needed; `Suggested.lean` is unchanged (four declarations).
- Cross-roadmap citations resolved: 11 sections in 6 roadmaps, each at this head.
- Base against head: 7 layers, none removed, retitled or added; no heading and no Lean declaration removed or added; 5 lines replaced in `README.md`. Outside the folder the pull request changes 34 `README.md` files, all in roadmap folders that are its own, and its fingerprint-change record.
- Automatic checks: all passed. Dependency check: `depcheck: 169 roadmaps, 956 edges, 0 problem(s)`, no UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against c1c913c51960 (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration: `lake env lean` on `Suggested.lean` gives one warning, `declaration uses 'sorry'` at line 123.
- Pull request's text: the title and the first bullet ("Narrow prerequisite citations to `AL.0`–`AL.5` to the sections used by each proof … Some supplier summaries still cite whole layers") describe this folder's change; the README still names Layers AL.2–AL.4 only in its Conventions and layer introductions, not on a `*Needs:*` line. The merge-order section names #3027; §AL.3.9.7 is "The Rankin–Selberg analytic card" at this head, as it says. The family's `metadata.toml` has `core = true`.
- Filed text: none found.

Overlap check: read SmoothRepresentationsOfLocalGroups, AutomorphicLFunctionsAndLocalFactors and BaseChangeAndGaloisRepresentationsForUnitaryGroups; nothing shared: the change moves no ownership, and Satake Euler factors and their convergence stay with AutomorphicLFunctionsAndLocalFactors §§AL.4.1.1–AL.4.1.2. #3027 changes the same README and conflicts; the description states the order. #6810 merges cleanly.

Source independence: changed passages only; the folder has no changed passage since `0aacbae`, and its 5 lines changed against the base are supplier citations with no prose taken from a source, so 0 passages compared with 0 sources; arrangement not compared, the change adds, removes and reorders no layer.

Research link: Layers 4 and 6 state the Zelevinsky classification (Zelevinsky 1980), the local converse theorem (Henniart 1993; Jacquet–Liu 2018; Chai 2019) and the characterisation of the local Langlands correspondence for `GL_n` by `ε`-factors of pairs (Henniart 1993, 2002); rests on the README.

Scope: mainstream mathematics — a revision that adds no section, target or source, only narrower supplier citations; the roadmap's targets are stated in Zelevinsky, Ann. Sci. É.N.S. 13 (1980), and Henniart, Invent. Math. 113 (Springer, 1993), venues read on the Numdam title page and the GDZ record at the previous review; Tadić, Ann. Sci. É.N.S. 19 (1986), likewise.

## Filed text

Filed text: none found.

## Not verifiable

- The fingerprint changes: the report of them could not be made this round, so the kind the pull request's record gives this roadmap's change (`editorial`) was not checked against it.
- Harris–Kudla–Sweet, J. Amer. Math. Soc. 9 (1996), §6 (cited in 7.1, untouched text): not read; the publisher's page refused the request at the previous review and no other legal copy was found.

## Source issues

- none

## For the human reviewers

- none
