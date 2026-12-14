# Review of GaussManinAndKatzPCurvature (pull request #5711 at 5bfe8bd)

**Verdict:** accepted

**Summary.** Accepted: this folder is ready for a human's final approval. The one finding of the previous review is repaired (§3.4(1) now takes the Kodaira–Spencer class and map from PELModuli §M2.10 instead of defining them again), and its six small corrections and one format note are all repaired; the repairs were checked against the cited roadmaps on main and the pinned Tau Ceti and introduce no new problem. There is one small correction, not blocking, and three points remain for the human reviewers.

## C01 — SchemeAndStackFoundations §2.18 is listed in the *Needs* line of §0.1, which does not use what the contract now cites it for

The supplier contract now says "Use §2.18 for the projection formula and Tor-independent base change on the `𝒪_X`-linear graded pieces" (line 1060), which is what §2.18 on main states (`projectionFormula`, `torIndependent_baseChange`). The only *Needs* line that names §2.18 is that of §0.1 (line 181), the exterior de Rham DGA of a ring map and of a scheme morphism, whose statements use neither; the sections that work with the graded pieces `R^qπ_*Ω^j` (§3.1, §4.1) cite §§2.2 and 2.6 only. An implementer of §0.1 is thus held behind derived categories of quasi-coherent complexes for nothing. The citation would move from the *Needs* line of §0.1 to the section that uses the projection formula on graded pieces, or be dropped from §0.1 if §2.6 already covers those uses.

## Previous findings

- R01 — repaired: §3.4(1) reads "Take from *PELModuli* §M2.10 the **Kodaira–Spencer class** `ρ_π` …"; the *Needs* line adds "PELModuli §M2.10"; a `From PELModuli` contract and the scope sentence ("§M2.10 owns the Kodaira–Spencer class and map") follow.
- C01 — repaired: §2.1 opens with "Cited from Tau Ceti (not targets here; SchemeAndStackFoundations §0.29)", naming eight declarations, all found at the pin, and lists the four statements that remain targets.
- C02 — repaired: §0.4(3) cites `Derivation.pow_add_iterate_eq_of_unit` with `a = −x^{−1}D(x)`, `b = −x^{−1}D^p(x)`; §0.4(2) says PCurvature §0.3 calls `pPow_smul` Hochschild's formula and "it is not the identity (3) below".
- C03 — repaired: scope now says "*AbelianSchemesAndArithmeticModuli* §A4.3 retains the Gauss–Manin connection on `H^1_{dR}(A/S)` … the case `m = 1` of §3.2 and §3.4(2)".
- C04 — repaired: the contract reads "Use §2.18 for the projection formula and Tor-independent base change on the `𝒪_X`-linear graded pieces" (the *Needs* line that carries the citation: C01 above).
- C05 — repaired: the description and the PCurvature text now give "Katz 1970, Corollary 7.5" for the nilpotence of Gauss–Manin `p`-curvature, which is what §4.3(4) states.
- C06 — repaired: the description lists `README.md`, `metadata.toml`, `Suggested.lean`, counts 23 sections, and states that the degeneration theorem is cited from ComplexComparisonPartII §C5.3.
- N01 — repaired: the Provenance paragraph ends "a statement read there is compared with the target here before it is used"; the sentence on agreeing adaptation with maintainers is gone.

## Verified sound

Incremental re-review of the 62 lines changed since `a6cab54`.

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| §0.4(3) unit form as `Derivation.pow_add_iterate_eq_of_unit` | `a = −u⁻¹D(u)`, `b = −u⁻¹D^p(u)`; `p = 2` | hypotheses: `D u + a·u = D u − D u = 0`, `D^p u + b·u = 0`; conclusion `a^p + D^{p−1}a = b` gives `D^{p−1}(u⁻¹Du) − u⁻¹D^pu = (−1)^p(u⁻¹Du)^p = −(u⁻¹Du)^p` in char `p` (also `p = 2`) | equals the README's unit form | none |
| §0.4(2) "not the identity (3)" | `Derivation.pPow_smul` vs (3.5.2.6) | `(gD)^p = g^pD^p + (gD)^{p−1}(g)D` is an operator identity in `g, D`; (3) is an identity in `B` for one element `x` | distinct statements; clause true | none |
| §2.1 cited declarations | eight names at the pin | `relativeFrobenius`, `relativeFrobenius_naturality`, `isPullback_frobeniusTwistMap`, `isPullback_relativeFrobenius` (`Relative.lean`); `isUniversalHomeomorphism_relativeFrobenius`; `isIso_relativeFrobenius`, `isPullback_relativeFrobenius_of_etale` (`Etale.lean`); `finrank_…_of_smoothOfRelativeDimension` (`Smooth.lean`, rank `p^n`) | all exist, all listed in §0.29 except the étale pullback square, which is in the library | none |
| §2.1 remaining targets | against the eight declarations | `σ^*Ω^q ≅ Ω^q_{X^{(p)}/S}`, linearity of `d`, `ker d`, rank of `F_*Ω^q`: none concerns only `𝒪_X`; no pinned declaration states them (no de Rham complex of a scheme at the pin) | genuinely targets | none |
| §3.4(1) class taken from PELModuli §M2.10 | hypotheses on each side | §M2.10: any smooth `X → S` over `U`, sequence `0 → f^*Ω¹_{S/U} → Ω¹_{X/U} → Ω¹_{X/S} → 0`; §3.4: `π` smooth qcqs, `g` smooth, same sequence | §M2.10 covers the use; one owner | none |
| Scope: §A4.3 is the case `m = 1` | abelian scheme `A → S`, `S` smooth over a field `k` | `π` proper smooth, `g` smooth, `T = Spec k`: inside the hypotheses of §3.2 and §3.4(2); §A4.3 states integrability and Griffiths transversality | consistent | none |
| Contract: §2.18 | SchemeAndStackFoundations §2.18 on main | has `projectionFormula` and `torIndependent_baseChange`; no cotangent object | contract now true | C01 (the *Needs* line) |

The rows of the previous review for the untouched statements stand as in the previous review, of `a6cab54`.

Citations of other roadmaps in the changed sections:

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 0.4 | PCurvature §§0.3, 1.4 | yes | yes | `pPow_smul` (§0.3); `add_mulLeft_pow_char`, `pow_add_iterate_eq_of_unit` (§1.4), all at the pin |
| 2.1 | SchemeAndStackFoundations §§0.8, 0.29 | yes | yes | §0.29 lists the relative Frobenius declarations cited |
| 3.4 | PELModuli §M2.10 | yes | yes | class and map of any smooth morphism; on main and earlier in the merge order |
| scope | AbelianSchemesAndArithmeticModuli §A4.3 | yes | yes | prose placement, not a supplier |
| contracts | SchemeAndStackFoundations §2.18 | yes | yes | see C01 for where it is needed |

- Source locators checked against the text: none new; the diff adds no source locator (the sampled sections are untouched except 0.4, 2.1 and 3.4, whose changes are citations of the library and of other roadmaps).
- Library declarations opened at the pin: 9 (`Derivation.pow_add_iterate_eq_of_unit` in `TauCeti/RingTheory/Derivation/PCurvature/RankOne.lean`, and the eight Frobenius declarations in `TauCeti/AlgebraicGeometry/Frobenius/`).
- Cross-roadmap citations resolved on main: the 5 rows above.
- Dependency check: `depcheck: 24 roadmaps, 106 edges, 0 problem(s)`; no upward or cyclic edge; the roadmap is not in the merge order yet and is placed after its last supplier.
- Elaboration: `Suggested.lean` elaborates with no message (exit 0); it is unchanged and declares nothing, so the one-tactic and `#check` passes had nothing to run on. Headlines (Cartier isomorphism §2.2(3), Gauss–Manin connection §3.2, nilpotence bound §4.3(4), Katz's formula §5.2) remain not statable and named in the docstring.
- Pull request text: title and description agree with this head (three files, 23 sections, Corollary 7.5, PELModuli §M2.10, §A4.3, §C5.3). The other change of the pull request is the PCurvature README, which is its own and reviewed separately.
- Overlap check: read PCurvature, CrystallineCohomology, ComplexComparisonPartII (main), and PELModuli, AbelianSchemesAndArithmeticModuli, SchemeAndStackFoundations for the changed passages; the Kodaira–Spencer class is PELModuli §M2.10's and is now cited; the `p`-th power identities are PCurvature's and are cited; the relative Hodge theorem is ComplexComparisonPartII §C5.3's and is cited; nothing else shared. No open pull request changes this roadmap or drops an id it cites; the open revisions of these roadmaps were not read further.
- Source independence: changed passages only; 6 changed passages compared with Kat72 and Kat70 as the previous review read them, none shared (the changes are citations and ownership sentences); largest share Kat72, 69 of 125 in-text citations; no layer added, removed or reordered, so the arrangement stands as compared before: independent.
- Research link: Layer 5 is Katz's theorem (Katz 1972, Theorem 3.2) and its use in his proof of the Grothendieck conjecture for Picard–Fuchs equations (§5); Lam–Litt 2025 (Theorem 4.2.1) and Barz 2026 restate and extend it; Layer 4 gives Wedhorn's de Rham `F`-zips. Rests on the README and on Kat72, LL25, Bar26 as read in the previous review.

## Not verifiable

- [KO68], [Wed08], [DI87, Theorem 1.2], [Kat70Err], [Stx]: as in the previous review (no legal readable copy, or not opened); the change touches no statement that rests on them.
- The count "95 dependency edges" in the description comes from a script of the repository that was not run here.

Automatic checks set aside as false positives: the 466 reports of TeX-style subscripts and superscripts outside code are all inside inline code spans that wrap over a line end; with multi-line code spans removed, none remains. The report that the roadmap is not in the merge order is expected for a new roadmap. The report of a change outside the folder is the PCurvature README, which is this pull request's own and has its own review.

## Source issues

- **Error** in Kat72 at Theorem 3.2, p. 40 (and Theorem 3.3, p. 44): the source says the lower arrow is `(−1)^{b+1}` times the Kodaira–Spencer cup product; it should be `−1` times the graded Gauss–Manin map for every `b`, as (3.4.1.5), (3.4.2.4) and (3.5.0.3) give; affects a stated result.
- **Error** in Kat70 at (5.3.0) and (5.4.0), p. 192: the source says the correction term of `(gD)^p` is `+g·D^{p−1}(g^{p−1})·D`; it should carry a minus sign, as `p = 3`, `g = x`, `D = d/dx` shows (`xD` against `−xD`); affects a stated result.

## For the human reviewers

- **Licence.** The `F`-zip definition, the definition of "ordinary" and the de Rham `F`-zip of §4.4(2) agree formula for formula with Ren26 Definitions 3.1–3.2 and Example 3.3; the README attributes them to Wed08, which could not be read.
- **Licence.** The link for [Wed08] in the References is a copy on the page of the volume's editor, not the author's; the links for [Kat72] and [Kat70Err] are on a page whose address shows only the author's initials.
- **Licence.** The Provenance section maps §2.2, §3.1 and §3.2 to AI-written code of AxiomMath's Apache-2.0 *Stacks Project in Lean*; `Suggested.lean` declares nothing, so nothing is adapted.
