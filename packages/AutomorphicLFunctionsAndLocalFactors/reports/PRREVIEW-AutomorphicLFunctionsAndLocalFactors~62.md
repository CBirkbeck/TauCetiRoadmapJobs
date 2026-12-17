# Review of AutomorphicLFunctionsAndLocalFactors (pull request #4856 at 1fc8d0f)

**Verdict:** accepted

**Summary.** An incremental re-review of 22 changed lines since `86a2d65`: the new §AL.4.1.3 (Asai factors over a quadratic extension, with the factorization `L^S(s,μ×μ^c)=L^S(s,μ,As^+)·L^S(s,μ,As^−)`) and its reference-list entry. Both reached this branch through the merge of main and are identical to main's text, so the folder's difference from main is what it was (356 insertions, 11 deletions, in `README.md` alone). The section's formulas, its three Checks and its source locator were recomputed and hold. No finding and no small correction; one carried format note. One deferred point stands, and one question stays with the human reviewers (Rudnick–Sarnak 1996 could not be read).

## N01 — Two open pull requests add an §AL.3.9.7 to this README

This pull request adds §AL.3.9.7 as the Rankin–Selberg analytic card, and #3027 adds an §AL.3.9.7 of its own. The second to merge renumbers its addition and its citations. The two pull requests also conflict in this README, so one is rebased on the other before either merges. (Carried.)

## Deferred findings

- D02 — stands

## Questions for the author

- The Source lines of AL.3.3.9 and AL.3.6.4 cite the published article of Rudnick–Sarnak with the locators "Appendix §5.2, (5.4)–(5.14), Lemma 5.1". Are these the numbers of the published version? The article is behind a paywall and I could not read it. (Carried.)

## Previous findings

- none: the previous report, of `86a2d65`, had no finding and no small correction. Its format note N01 and its question are carried above.

## Verified sound

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| AL.4.1.3 | ReductiveGroupsPartII RG2.5.2 | yes, on main and at this head ("the L-group and its functoriality") | yes | defines `^LG(R)=Ĝ(R)⋊Γ` in Galois, finite and Weil forms for every reductive G; the dual group of `Res_(E/F)GL_m` and the swap action are written out in AL.4.1.3 itself |

The other items of the *Needs:* line of AL.4.1.3 are this roadmap's own: AL.4.1.1, AL.4.1.2, AL.3.2.3 and AL.3.3.8 all exist at this head under those titles; AL.3.3.8 gives `q^(−1/2)<|α_i|<q^(1/2)`, the uniform bound AL.4.1.2 assumes.

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| AL.4.1.3, inert Asai factor | `(diag(α),1)⋊Frob_v` on `ℂ^m⊗ℂ^m`, general m | `e_i⊗e_i ↦ ±α_i e_i⊗e_i`; on `⟨e_i⊗e_j, e_j⊗e_i⟩` the matrix is `±[[0,α_i],[α_j,0]]`, reversed char. polynomial `1−α_iα_jX²` | `∏_i(1∓α_iX)∏_(i<j)(1−α_iα_jX²)`, as stated | none |
| AL.4.1.3, factorization at an inert place | general m; `m=1, α=1`; `m=2, α=(2,3)` | `∏_i(1−α_i²X²)∏_(i<j)(1−α_iα_jX²)² = ∏_(i,j)(1−α_iα_jX²)`; `(1−X)(1+X)=1−X²`; `(1−4X²)(1−9X²)(1−6X²)²` | equals the Rankin–Selberg factor at w with `q_w^(−s)=X²`; same sign twice gives `(1−X)^(−2)≠(1−X²)^(−1)` | none |
| AL.4.1.3, factorization at a split place | `v=ww̄`, matrices `A_w`, `A_w̄` | left: `det(1−(A_w⊗A_w̄)X)^(−1)·det(1−(A_w̄⊗A_w)X)^(−1)`; right: `det(1−(A_w⊗A_w̄)X)^(−2)` | equal (the two tensor products are conjugate) | none |
| AL.4.1.3, Check `m=1` | χ a Hecke character; inert v (`ϖ_w=ϖ_v`, `ω(ϖ_v)=−1`), split v | inert: `As^+ = (1−χ(ϖ_v)X)^(−1)`, `As^− = (1+χ(ϖ_v)X)^(−1)`; split: `(1−χ_w(ϖ)χ_w̄(ϖ)X)^(−1)`, `ω=1`; `χ(N z)=χ(z)χ^c(z)=1` | `As^+ = χ|_(𝔸_F^×)`, `As^− = χ|_(𝔸_F^×)ω`; norm-trivial characters of `𝔸_F^×/F^×` are 1 and ω (index 2) | none |
| AL.4.1.3 against AL.4.2.5 (same object, local) | `m=1`, `μ|F^×=1` | AL.4.2.5: `As⁺(μ)=μ|_(F^×)=1`, `As⁻(μ)=η`; AL.4.1.3: `As^+ ↔ χ|_F`, `As^− ↔ χ|_F·ω` | the sign conventions agree | none |

The seeded sample (the Check for the theta-Mellin formula, AL.3.5.1) does not fall in the changed passages; the rows for the untouched statements stand as in the previous review, of `86a2d65`.

- The folder's change since `86a2d65`: 22 lines added to `README.md` (§AL.4.1.3 and one reference entry), no line removed, no Lean declaration touched. The same 22 lines stand in main's README (the roadmap LanglandsParametersAndPacketsDictionary, on main, added them and cites §AL.4.1.3); against main the folder still differs by 356 insertions and 11 deletions in `README.md` alone, with 15 headings added and none removed, and no layer removed, retitled or added.
- Source locators read against the text: 1. Mok, arXiv 1206.0882v5, §2.5 ("Statement of main results"), equation (2.5.9), printed p. 35: the factorization of the Rankin–Selberg function of a unitary cuspidal representation of `GL_N(𝔸_E)` with its conjugate into the two Asai functions, as the README cites it.
- The pull request's text against this head: the title's 178 equals the description's 135 + 43; "51 README files and thirteen Lean files" is exact against the merge base, with no file changed outside `TauCetiRoadmap/`. Its sentences about this roadmap describe sections this change does not touch and stand as checked before. §AL.4.1.3 is main's text, not a change of this pull request, so the description owes it no sentence.
- Cross-roadmap citations of the README: none found nowhere; the one of the changed section resolved (table above). No cited id is dropped by an open pull request, none is defined only by an open revision, and this pull request drops none.
- Dependency check: `depcheck: 41 roadmaps, 156 edges, 0 problem(s)`; no UPWARD or CYCLE line. The worker's automatic checks all passed.
- Elaboration: `lake env lean` on `Suggested.lean` gave 14 `sorry` warnings and no error or other warning.
- Deferred findings: the prefix range "§§F.0–F.6" still stands in the old lines D02 names.
- Overlap check: read AutomorphicSpectralTheory, GL2AutomorphicRepresentationsAndTransfer, AutomorphicLFunctionsAndLocalFactorsPartII as in the previous reviews; nothing shared beyond what they record. Within this README, AL.4.1.3 (global partial Euler products at unramified places) and AL.4.2.5 (local Weil–Deligne Asai representations) state different things about the Asai factors and agree where they meet (last row of the table).

Source independence: changed passages only; 3 passages of AL.4.1.3 (the definition, the place-by-place route, the first Check) compared with 1 source (Mok, §2.5 around (2.5.9)), nothing shared beyond the formula: the source states the factorization in one line and gives neither the explicit unramified factors nor the Checks; the arrangement was not compared again, since no layer is added, removed or reordered.

Research link: AL.3's self-pair positivity and prime-twist functional equation are the inputs Luo–Rudnick–Sarnak (1995) use toward Selberg's eigenvalue conjecture; AL.4.2.5–AL.5.3.3 are the Asai factors and Whittaker norms in which Beuzart-Plessis–Chaudouard–Zydor (2020, Theorems 1.1.5.1, 1.1.6.1) state Gan–Gross–Prasad and Ichino–Ikeda for unitary groups. Rests on the sources as read.

Scope: mainstream mathematics — automorphic L-functions of `GL_n`: Luo–Rudnick–Sarnak, Geom. Funct. Anal. 5 (1995), read in the journal's scan; Jacquet, Contemporary Mathematics (AMS), from its running head; Mok's (2.5.9), read in arXiv v5; its Memoirs AMS 235 (2015) venue is from the reference entry, not verified here.

Scope tests for what the change adds: the field is number theory (automorphic representations); the added statement is equation (2.5.9) of Mok's monograph; the authors of the cited works (Mok, Borel) do not match the pull request's author; the factorization is used by the endoscopic classification for unitary groups and by LanglandsParametersAndPacketsDictionary §7.2 on main; its lowest rung is a reversed characteristic polynomial, which Mathlib has (`Matrix.charpolyRev`).

## Not verifiable

- Jacquet–Piatetski-Shapiro–Shalika 1983, Theorem 3.1 (AL.3.3.10): paywalled and settled as cited by its locator alone.
- Rudnick–Sarnak 1996, Appendix §5.2, (5.4)–(5.14), Lemma 5.1 (AL.3.3.9, AL.3.6.4): no legal copy.
- The venue of Mok's monograph (Mem. Amer. Math. Soc. 235 (2015), no. 1108): the arXiv abstract page shows no journal reference and the publisher's page was not opened; the cited arXiv v5 text was read.
- The description is longer than the part quoted to this review: what follows the cut was not read. Its totals for the whole pull request (106 new units in 27 suppliers, 28 consumers) were not recounted beyond the sum of the title; the sentences about the other folders were read only where they name this roadmap's sections.

## Source issues

- none

## For the human reviewers

- Not tested: Rudnick–Sarnak 1996 (README Source lines of AL.3.3.9 and AL.3.6.4, and the reference list) has no legal copy available here; those two units were not compared with its wording or its numbering.
