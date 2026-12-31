# Review of SchemeAndStackFoundations (pull request #7915 at f0368bc)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 100 changed lines since `c2642d6`. The change adds §4.27 (the embedding of a blow-up by generators of its centre) and §4.28 (connectedness of zero schemes of regular sections of ample line bundles) at the end of Layer 4 and touches nothing else in the folder; both sections were read in full, §4.28(a) against Stacks Lemmas 33.48.1–33.48.3 and Proposition 33.45.13, and the eight Tau Ceti declarations they name were opened at the pin. The one small correction of the previous review is repaired, and the repair is correct mathematics. Accepted; one small correction (on the description) and one format note, neither blocking; nothing is left for a human to decide.

## C01 — The description names two other pull requests that add sections at the end of Layer 4, and not the two that add the same numbers

The description says "TwistedBundlesAndHermitianPencilsPartV (#8268) and DivisorClassesOnSurfacesOverFiniteFieldsPartII (#8589) also add sections at the end of SchemeAndStackFoundations Layer 4". At their heads those two add a §4.26, which `main` has since taken. The pull requests whose additions carry the numbers of this one are CrystalsAndSyntomicWindows (#9840), which adds a §4.27 (Jouanolou's device), and AbelianDualityAndLiftingPartII (#9941), which adds §§4.27–4.28 (embedded deformations; smoothness of Hilbert schemes). The description's general sentence already covers them: the second to merge renumbers its addition and its citations. Naming #9840 and #9941 beside the other two would make the paragraph complete.

## N01 — The lists do not mention the new sections

As in the two previous reviews: `## Downstream consumers` names nobody for §§4.27–4.28 (TwistedBundlesAndHermitianPencilsPartII uses §4.27 in its 2.1 and §4.28 in its 2.2), and Layer 4's `### Dependencies` could say that §4.27 uses §§0.3, 0.8 and 4.11 and StableReduction §4.1, and §4.28 uses §§0.8, 2.6 and 4.13.

## Previous findings

- none: the previous report (of `a2ea18b`) had no finding. Its small correction and format note stand as follows.
- C01 (the proof of Lemma 33.48.1 uses asymptotic Riemann–Roch, which no cited section states) — repaired. §4.28(a) now names Proposition 33.45.13 (0BJ8) and replaces it in both lemmas: "Where their proofs call on asymptotic Riemann–Roch … for an integral closed subscheme `Z` of positive dimension, ampleness suffices." Both replacement arguments are correct (rows 1 and 2 of the table), and the *Needs:* line gained `…LineBundleClass.IsAmple.isQuasiAffine_nonvanishingLocus`, which exists at the pin with the statement used.
- N01 (lists do not mention the new sections) — not repaired: written again above as N01.
- The sections are renumbered from §§4.26–4.27 to §§4.27–4.28, `main` having gained a §4.26; apart from the two headings, the eleven lines of the repair and the *Needs:* line, the text of both sections is word for word that of `a2ea18b`. The consumer's citations follow the new numbers.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §4.28(a), replacement in Lemma 33.48.1 | `Z` integral proper, `dim Z > 0`, `σ ∈ Γ(L^{−n})`, `τ ∈ Γ(L^{b})`; `Z = ℙ¹`, `L = 𝒪(1)`; `Z` a point | degree of `σ^b ⊗ τ^n`: `−nb + bn = 0`; nonzero on integral `Z`; `Γ(Z, 𝒪_Z)` a field ⇒ unit ⇒ `Z_τ = Z` quasi-affine ⇒ open in a one-point scheme; `ℙ¹`: `Γ(𝒪(−n)) = 0`; a point: excluded by `dim Z > 0` | holds | none |
| §4.28(a), replacement in Lemma 33.48.2 | `Z ⊆ ℙ^N` integral, `dim Z ≥ 1`; `Z` a line; `k` finite | `R_d` = image of forms of degree `d`; `·x` injective `R_d → R_{d+1}`; `Γ(Z_x, 𝒪) = ⋃ R_d/x^d`; bounded ⇒ finite over `k` ⇒ `dim Z_x = 0 ≠ dim Z`; line: `dim R_d = d + 1`; source needs rank `> N²` for large `d`: follows from monotone and unbounded | holds | none |
| §4.28(a) against source | Stacks Lemmas 33.48.1–33.48.3, Prop. 33.45.13 | 33.48.3: proper, ample, regular section, depth ≥ 2 at closed points, connected ⇒ `Z(s)` connected; Riemann–Roch is invoked once in each of 33.48.1 and 33.48.2, on such a `Z` | matches | none |
| §4.28(b) | `X_k̄` normal connected, `dim ≥ 2`; `ℙ²`, `s = xy` | integral; closed points have local dimension ≥ 2; `(S₂)` ⇒ depth ≥ 2; `IsAmple.pullback` asks an affine morphism, `X_k̄ → X` is one; `Z(xy)` two lines meeting in a point | holds | none |
| §4.28 Checks | `ℙ² ⊔ ℙ²`; curve, degree 2; `ℙ²`, `𝒪(2)`, `xy` | two disjoint lines (not connected); two points with depth 1; connected, two components | each true and separating | none |
| §4.27, first statement | `𝔸²`, origin, `H = 𝒪`, `(x, y)`; `ℙ²`, a point, `H = 𝒪(1)`; change of generator `e ↦ we` | `{xT₁ = yT₀}`, `𝒪(1) = 𝒪(−E)`; `Γ(I) = 0` but `Γ(I(1))` of dimension 2, `𝒪(1) = b^*𝒪(1) ⊗ 𝒪(−E)`; `w^{−j}` in degree `j` is the identity on Proj | holds, text unchanged since `a2ea18b` | none |
| §4.27, second statement | `m = 1`: `𝔸¹`, `(t)`; `m = 2`: `𝔸²`; `Spec k[t, t⁻¹]`, `(t − 1)` | `b` identity, `E = ℙ⁰`; chart `(u, t) ↦ (u, ut)`, fibres a line, a point, empty; units of `k[s]` are constants, `t` is not | holds, text unchanged | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §4.27 | StableReduction §4.1 | yes, on main | yes: the blow-up as relative Proj of the Rees algebra with `𝒪(1)` the ideal of the exceptional divisor | |
| §4.27 | §§0.3, 0.8, 4.11 (own) | yes | yes: a graded map onto in positive degrees gives a closed immersion of relative Proj; étale coordinates; blow-ups as modifications | |
| §4.28 | §§0.8, 2.6, 4.13 (own) | yes | yes: connected normal locally Noetherian ⇒ integral; finiteness of coherent cohomology over a proper base; normal ⇒ `(S₂)` | |

- Source locators checked: 4 of 4 in the change (Stacks Lemmas 33.48.1 (0FD7), 33.48.2 (0FD8), 33.48.3 (0FD9), Proposition 33.45.13 (0BJ8); read in the Varieties chapter of `stacks-project`, fetched from the Stacks project's own site, statements and proofs). No locator is flagged unverified. Seeded sample: none of the 15 sampled targets lies in the changed or affected text.
- Library declarations opened at the Tau Ceti pin (8): `…IdealSheafData.isProjective_blowupToBase` (Blowup/Projective.lean), `…IdealSheafData.isPullback_blowupMap_of_flat` (Blowup/Pullback.lean), `TauCeti.AlgebraicGeometry.etale_coordinateBlowupChartMap` (Blowup/EtaleCoordinates.lean), `…smoothOfRelativeDimension_blowupToBase_comp_of_closedPoint` (Blowup/Point/Smooth.lean), `…exists_blowupExceptionalIsoProjectiveLine_of_closedPoint` (Blowup/Point/ExceptionalCurve.lean), `…LineBundleClass.IsAmple`, `.IsAmple.pullback`, `.IsAmple.isQuasiAffine_nonvanishingLocus` (LineBundle/Ample.lean); each under the name and namespace the README writes.
- Duplication: the pinned Tau Ceti has projectivity of the blow-up of a finite-type ideal, not the embedding by sections of `I·H` with its `𝒪(1)`, and no connectedness statement for zero schemes of ample sections; no other roadmap, on main or open, states Lemma 33.48.3 (searched by tag, lemma number and name) other than this pull request's own consumer, which cites §4.28.
- Cross-roadmap citations resolved: 1 (StableReduction §4.1). TwistedBundlesAndHermitianPencilsPartII cites §4.27 and §4.28 at 8 places and its contract states them as this head does.
- Automatic checks: all passed. Dependency check: `depcheck: 165 roadmaps, 1172 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against c2642d634799 (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration: `lake env lean` on `Suggested.lean` exits 0 with 66 `sorry` warnings and no other message; the change does not touch the file, and adds no declaration, so there is no signature to compare and no padding probe to run.
- Record: against the merge base the folder gains 100 lines and loses none; 0 layers or items removed, 0 ids changed, no fingerprint of an existing unit changes; `core = true` is set; nothing changes outside the four folders of the pull request. Downstream use: not repeated, the change adding no headline and no Lean statement.
- Filed text: none found.

Overlap check: read PurityForFlatCohomology, EtaleCohomologyFoundations, VirtualFundamentalClassPartII, and StableReduction Layer 4; shared: the blow-up as a relative Proj with `𝒪(1) = 𝒪(−E)`, owned by StableReduction §4.1 and cited, not restated. Two open pull requests add other sections under the ids §4.27 and §4.28 (C01): the second to merge renumbers its addition and its citations.

Source independence: changed passages only; 6 passages (the statement and the two replacement arguments of §4.28(a), the route of §4.28(b), the gluing step and the `m = 2` sentence of §4.27) compared with 2 sources (Stacks, Varieties §33.48 and Proposition 33.45.13; the docstrings of the cited Tau Ceti files), none shared; largest share in the change: the Stacks project, 4 of 4 locators; arrangement not compared, the change adding, removing and reordering no layer.

Research link: the roadmap is the scheme-theoretic base of the arithmetic-geometry roadmaps (README Summary). The added classical results (Stacks project, Varieties §33.48; blow-ups as in EGA II) are used by TwistedBundlesAndHermitianPencilsPartII 2.1–2.2 toward the Tate conjecture for divisors on surfaces over finite fields (both READMEs).

Scope: mainstream mathematics — the change adds classical scheme theory to a roadmap on main. §4.28(a) is Stacks Lemma 33.48.3 (0FD9), read in the Varieties chapter. §4.27 rests on EGA II (Publ. Math. IHÉS 8, 1961), Prop. 3.1.8(iii) and §8.1, and on Stacks Lemmas 31.33.13 and 54.3.1.

## Not verifiable

- none

## Source issues

- none

## Filed text

Filed text: none found.

## For the human reviewers

- none
