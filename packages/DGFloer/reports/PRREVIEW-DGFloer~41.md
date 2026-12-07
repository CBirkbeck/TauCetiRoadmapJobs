# Review of DGFloer (pull request #4298 at 4318a83)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 25 changed lines since `0aeccf5`. The three added passages (1.4 mod-2 vanishing, 8.7 the abutment of the spectral sequence, 9.3 the alternative repair of Lemma 4.5) and the four new references were read against the source paper, Goresky–Hingston and Chataur, and against the untouched text they touch (the conventions, the checks of 9.3, the Lemma 4.5 row of the statement table); no stated result changes and nothing added is false, so the change is accepted with no finding. There is one small correction (the Anosov theorem numbers differ between 9.3 and the References), two format notes on untouched text, one question on the Chataur locator, and two points for the human reviewers (statements resting on a private communication; two new references that could not be read).

## C01 — The Anosov locator is "Theorems 2–3" in 9.3 and "Theorems 2–4" in the References

A reader who looks up the alternative repair of Lemma 4.5 cannot tell which theorems of Anosov carry it: 9.3 (`README.md` line 3263) cites "Anosov, Theorems 2–3", the References entry (line 4735) cites "Theorems 2–4" for the same use, and the pull request's description says "Theorems 2–3". Goresky–Hingston, Proposition 2.2, which was read, attributes the equivalence to Anosov without a theorem number, so it does not settle which is meant. Give the same range in both places.

## N01 — Untouched text: 67 source locators in the README are line numbers of a private text extraction

For example "`bdho-cotangent` lines 2956–2967" in 8.7 (`README.md` line 3131), directly before the sentence this change adds. A reader holding the arXiv version cannot resolve them; the statement numbers already beside most of them (here Theorem 3.49(ii), conditions (A) and (B)) suffice. For a separate pull request.

## N02 — Untouched text: five layer headings lack a preceding blank line

`## Layer 0`, `## Layer 4`, `## Layer 7`, `## Layer 9` and `## Layer 10` (`README.md` lines 234, 905, 1753, 3160, 3329) follow the previous paragraph directly. For a separate pull request.

## Questions for the author

- Chataur, "Proposition 2.3.1" (9.3, line 3265, and the References, line 4739): in the arXiv text of the paper (math/0306080, version 2) the number 2.3.1 is a paragraph on the Hilbert manifold structure, stated there for simply connected `M`, and the equivalence of `H¹` loops with continuous loops in the compact-open topology is asserted without proof in the opening of §2.3, before it. Is Proposition 2.3.1 the numbering of the journal version, and does it hold there for a closed manifold with arbitrary fundamental group, as 9.3 would need? The journal version could not be read, so this is not raised as a correction.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| 1.4 mod-2 vanishing, and its new use as the repair of the proof of Theorem 5.15 | `S²`; `M(ℤ/3, 2)`; `Y = Ω₀Q` with `π₂Q = 0`; the class `{G : G ⊗ ℤ/2 = 0}` | `H₂(S²; 𝔽₂) ≠ 0`, `π₂ = ℤ` not 2-divisible; `H̃_* = 0`, doubling bijective on `ℤ/3`; `π_i(Ω₀Q) = π_{i+1}Q`, so `π_ℓ Q ⊗ ℤ/2 = 0` for `ℓ ≥ 3`; `ℚ` in the class, `ℤ ⊂ ℚ` not | holds; it does give the contradiction the source needs, without a Serre class | none |
| 8.7 abutment of the spectral sequence is `SH_*(W; 𝓕)` | `𝓕 = ℤ` in degree 0; `𝓕 = ℤ[1]` on `W = D*S¹`; the source's proof of 3.49(i) | `E²` in row 0, abutment `SH_*(W)` both ways; `E²` in one row `q ≠ 0`, abutment `SH_*(W)` shifted, not `SH_*(W)`; proof takes the colimit of sequences converging to `FH_*(H, J, Ξ; 𝓕)` | the added sentence is right; the printed abutment is a misprint | none |
| 9.3 alternative repair of Lemma 4.5 | Goresky–Hingston §2.1 and Proposition 2.2; the loops `γ_n` of the conventions | Their `Λ` is `H¹` maps `[0, 1] → M`, `A ⊂ Λ` the constant-speed loops, inclusion a homotopy equivalence for every length bound; `γ_n` has energy 1, so no `H¹` limit at the constant loop | consistent with "false on the Moore carrier" and with "not built here" (no `H¹` loop space in the README) | C01 |
| 9.3 Lemma 4.5 part 1 as printed | source statement and proof | part 1 asserts a strong deformation retract onto unit-speed loops, no topology fixed; part 2 is the only part the compact set of Lemma 4.15 needs | untouched text agrees with the change | none |

- The seeded sample: none of its fifteen targets lies in a passage the change adds, alters or affects; none was reopened.
- Source locators read at the text: `bdho-cotangent` Theorem 3.49 (lines 2956–2975), Lemma 4.5 and its proof (lines 3137–3170), Theorem 5.15 and its proof (lines 4293–4329); Goresky–Hingston Proposition 2.2 and reference [A] (arXiv 0707.3486 version 1); Chataur §2.3 and 2.3.1 (arXiv math/0306080 version 2). Five locators, three texts.
- Affected untouched passages read: the conventions on unit-speed loops (lines 128–132), the checks of 9.3 (lines 3269–3275), the Lemma 4.5 row of the statement table (line 3906), the checks of 1.4 and of 8.7. None contradicts the change.
- The record: no layer, item, heading or Lean declaration is removed, retitled or added; the 4 deleted lines are rewrapped sentences whose words are all kept.
- Elaboration of `TauCetiRoadmap/DGFloer/Suggested.lean`: seven `sorry` warnings (lines 83, 109, 142, 165, 195, 218, 244), nothing else. The file is unchanged, so the one-tactic probe and the signature comparison were not repeated.
- Dependency check: `depcheck: 51 roadmaps, 251 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line. The change adds no `*Needs:*` entry and no supplier. The automatic checks all pass.
- Nothing changes outside `TauCetiRoadmap/DGFloer/`. The ten other open pull requests that touch this roadmap merge cleanly with this head; no cited id is dropped and none is defined only by an open revision.
- The description read against the head: "+21/−4", the three items by layer and item, and "four references added" all hold; the only discrepancy is the one of C01.

Previous review (of another pull request, at an earlier head): it had no finding. Its format note on the five layer headings is not repaired and lies in untouched text (N02 above); its note on that pull request's generated block does not apply here.

Overlap check: read DGFloerPartII, HeegaardFloer, FukayaTheory, HamiltonianFloerOperations; nothing shared. The change adds no owned object: `H¹` loop spaces and constant-speed loops are named as not built, and no roadmap on main or open plans them or the cited results of Anosov and Dwyer.

Source independence: changed passages only: 4 passages compared with 3 sources (`bdho-cotangent`, Goresky–Hingston, Chataur), none shared beyond what the statement forces; largest share `bdho-cotangent`, as before; the arrangement was not compared, since the change adds, removes and reorders no layer.

Research link: The headline targets are Theorems A, C, J, K, L and M of Barraud–Damian–Humilière–Oancea (2024), built on their DG Morse homology (2023, Birkhäuser 2025), Barraud–Cornea (2007) and Abouzaid's Viterbo theorem; this change records an author's corrections to three statements of that paper. Rests on the README's references and the texts read.

## Not verifiable

- Dwyer, *The centralizer decomposition of BG*, Lemma 6.2: the sentence "This is the statement of Dwyer's Lemma 6.2" (1.4) was not checked; the text resolves only to a paywalled page and no author's copy could be reached.
- Anosov, Theorems 2–4: no legal copy found; the equivalence was checked in Goresky–Hingston, Proposition 2.2, only.
- Chataur, journal version: only the arXiv version was read (see the question).
- The three sentences attributed to "M. Damian (private communication, 2026)": what was communicated cannot be checked; the mathematics each sentence asserts was checked independently (table above).

## Source issues

- **Error** in bdho-cotangent at the proof of Theorem 5.15, printed page 99: the source says the abelian groups `G` with `G ⊗ ℤ/2 = 0` form a class in Serre's sense; it should use another argument, since `ℚ` belongs and its subgroup `ℤ` does not; affects the proof.
- **Gap** in bdho-cotangent at Lemma 4.5(1), printed pages 71–72: the source says the unit-speed loops of length at most `L` are a strong deformation retract, with no topology fixed; it should be restricted to compact families or moved to `H¹` loops of constant speed; affects the proof.
- **Misprint** in bdho-cotangent at Theorem 3.49(ii), printed page 67: the source says the spectral sequence converges to the symplectic homology of `W` without coefficients; it should be `SH_*(W; 𝓕)`; affects nothing.

## For the human reviewers

- Unpublished source: three sentences (`README.md` lines 561, 3132, 3261–3262) cite "M. Damian (private communication, 2026)" by name. Whether a named private communication may be published here, and with whose consent, is not checkable from the files.
- Not tested: Dwyer's Lemma 6.2 and Anosov's Theorems 2–4 (References, lines 4735 and 4741) could not be read; the mathematics they are cited for does not depend on them (1.4 has its own proof, the Anosov route is not used).
- Scope, as before: the source with the largest share of the locators is cited as an arXiv preprint only (References, first entry).
