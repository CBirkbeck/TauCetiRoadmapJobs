# Review of SkeinLasagnaModules (pull request #3777 at 4410b82)

**Verdict:** accepted

**Summary.** Accepted: the one finding of the previous review is repaired, the four *Needs:* lines of §§1.3, 1.4, 2.4 and 7.1 again name the two open suppliers directly before the section sign, and the repair introduced no new problem. The two further changes are sound: §1.3 now asks the diffeomorphisms onto `ℝ³` to agree on closed 3-balls containing the links, which is what the disc theorem gives, and §5.3 states Manolescu–Walker–Wedrich, Theorem 3.10 with its attaching link and its sum over classes, in agreement with the source. There are no small corrections and no format notes; one fact about the sources is left for the human reviewers.

## Previous findings

- R01 — repaired: the lines read "GlNLinkHomologyFunctoriality §§0.2, 6.2–6.3, 7.2–7.3, 8.1, 8.3" (§1.3), "GlNLinkHomologyFunctoriality §§6.2, 7.4, 8.3, 9.1" (§1.4), "GlNLinkHomologyFunctoriality §8.1" (§2.4), "EquivariantKhovanovHomology §§5.3–5.4; EquivariantKhovanovHomology Layer 7" (§7.1).
- C01 — repaired: the description's third paragraph now reads "every cited id exists at their heads, which merge first", which the head bears out.
- N01 — repaired: §5.3 now names the attaching link `K ⊂ ∂W₁`, the spheres `S₁, …, S_p` and the sum `⨁_α S₀^{𝓗,α}(W₁; K, L)` over the classes reducing to `α'`.
- The question on §1.3 — settled: the text now says "agree on closed 3-balls containing the links (the disc theorem of GeometricTopology §3.3)".

## Verified sound

| Statement | Instances tried | Values computed (README at this head / source or supplier) | Result | Change |
|---|---|---|---|---|
| §5.3, Theorem 3.10 as restated (lines 691–699) | each clause against Manolescu–Walker–Wedrich, arXiv:2206.04616v2, Theorem 3.10, p. 14–15 (MWW23 lines 677–696) | README: `W₁ = ♮ᵐ(S¹ × B³)`, two-handles along `K`, three-handles along `S₁…S_p`, four-handles; `α' ∈ H₂^L(W₄) ≅ H₂^L(W₂)/([S_j])`; quotient of `⨁_α` cabled modules / source: the same four bullets, the same index set `⟨α'⟩`, relations (14)–(15) | agrees | none |
| §5.3, "`η` is determined by `α` because `H₂(W₁) = 0`" | `W₁ = ♮ᵐ(S¹ × B³)`; `m = 0` (`B⁴`) | two classes of `H₂(W₁, K ∪ L)` with the same boundary differ by the image of `H₂(W₁)`; `H₂(♮ᵐ S¹ × B³) = 0` for every `m ≥ 0`, so `η` is unique / source writes `H₂^L(W₂) ⊆ ℤⁿ` (line 690) | true | none |
| §5.3, relations for a general `𝓗` | `𝓗 = KhR_N`; no three-handle (`p = 0`) | for `KhR_N` the coequalizer relation `Ψ_{Δ+} = Ψ_{Δ−}` on `v ⊗ Xⁿ` becomes the source's (14)–(15) by §5.2's neck cutting (source proof, lines 697–704); `p = 0`: quotient by nothing, the two-handle formula of §5.2 with `S₀(W₄) = S₀(W₂)` by §4.2 | consistent with §§4.2, 5.2 | none |
| §5.3, `H₂^L(W₄) ≅ H₂^L(W₂)/([S₁], …, [S_p])` | `S² × D²` plus a three-handle along `S² × {p}`, giving `B⁴` (§5.3's own example, Example 3.8) | `H₂^∅(W₂) = ℤ`, `[S]` a generator, quotient one class / `H₂(B⁴) = 0`, one class | agrees | none |
| §1.3, `ι` and `μ` through diffeomorphisms agreeing on closed 3-balls containing the links | compared with §1.4's own choice (line 328) and GeometricTopology §3.3 on main | README: agreement on a closed ball containing the link / GeometricTopology §3.3, disc theorem for arbitrary centres: two orientation-preserving embeddings of a closed ball are ambient isotopic, which gives exactly this agreement | supported | none |
| *Needs:* of §§1.3, 1.4, 2.4, 7.1 | compared with the wording of `4e7df65`, which the section reader was shown to read in the previous review | same citations, name directly before `§`, `§§` or `Layer`; §7.1 now repeats the name before `Layer 7` / at `4e7df65`: identical apart from line breaks and that repetition | edges restored | none |

The rows for the untouched statements stand as in the previous review, of `3e1bb09`.

- The change: 26 lines of the README (four *Needs:* lines, one clause of §1.3, the statement of Theorem 3.10 in §5.3); `Suggested.lean` and `metadata.toml` (`core = true`) unchanged. It adds no section, target or source. Of the seeded sample, §1.3 falls in a changed passage (the clause above) and §§2.4, 7.1 by their *Needs:* lines.
- Source locators checked against the text: 3 (Manolescu–Walker–Wedrich Theorem 3.10, Definition 3.1 with sequence (8), Theorem 3.2), all as cited.
- Cross-roadmap citations: the 14 supplier headings of the four lines were resolved at heads `06b9950` and `3948207` in the previous review and those heads are unchanged; GeometricTopology §3.3 opened on main.
- Dependency check: `depcheck: 63 roadmaps, 227 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Section check: `sections: 0 finding(s)`, the citations of GlNLinkHomologyFunctoriality and EquivariantKhovanovHomology read against the heads of the open pull requests that add them.
- Automatic checks: all passed. Elaboration: `lake env lean` on `Suggested.lean` gives no message; the file declares nothing, so there is no `#check` comparison and no one-tactic probe.
- Nothing changed outside the folder. Title and description against this head: they agree (new roadmap, two open suppliers, nine on main named, the *Needs:* lines as the third paragraph describes them).
- Overlap check: read GlNLinkHomologyFunctoriality, AnnularKhovanovHomology (open), SurfacesInFourManifolds, KnottedSurfaceMovies, EquivariantGlNLinkHomology (main) as in the previous reviews, whose result stands since no owned object changed: tangles rel boundary points are KnottedSurfaceMovies §§1.1, 1.3 (cited), filtered movie maps GlNLinkHomologyFunctoriality §9.1 (cited); the lasagna operad, modules and blob complex are this roadmap's only.

Source independence: changed passages only; 2 passages (the clause of §1.3, the statement of Theorem 3.10 in §5.3) compared with 1 source, none shared beyond the hypotheses the theorem forces. Largest share Ren–Willis, about 30 of about 110 named citations; no layer added, removed or reordered, so the arrangement stands as compared earlier: independent.

Research link: Layers 2–5 build the skein lasagna modules of Morrison–Walker–Wedrich (2022) with the handle formulas of Manolescu–Neithalath (2022) and Manolescu–Walker–Wedrich (2023); Layer 7 is the Lee module and lasagna `s`-invariants with which Ren–Willis (2024 preprint) detect an exotic pair of knot traces. Rests on the README overview and Ren–Willis §1.

Scope: mainstream mathematics — Morrison–Walker–Wedrich, Geom. Topol. 26 (2022); Manolescu–Neithalath, J. reine angew. Math. (2022); Manolescu–Walker–Wedrich, Adv. Math. 425 (2023); venues from the arXiv record and Crossref. Layer 7 rests on the Ren–Willis preprint, counted together with these. The author coauthored the first, which is refereed.

## Not verifiable

- Numbering in the journal versions of the sources: not read; the README cites the arXiv versions explicitly.

## Source issues

- **Misprint** in Morrison–Walker–Wedrich, arXiv:1907.12194v3, at Definition 5.3, p. 22: the source says the surface of a filling of `W` is properly embedded in `X` minus the balls; it should be `W` minus the balls; affects nothing.

## For the human reviewers

- Ren–Willis (arXiv:2402.10452v3), the source with the largest share of locators (about 30 of about 110), and Morrison–Walker–Wedrich, *Invariants of surfaces* (arXiv:2401.06600v3), are cited in README References as arXiv preprints only; the other sources carry journal references.
