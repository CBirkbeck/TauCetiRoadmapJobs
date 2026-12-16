# Review of ShimuraCompactifications (pull request #6292 at 3f8e358)

**Verdict:** accepted

**Summary.** An incremental re-review of the 62 lines changed since `87e22a8`: the lettered inputs (a)–(e) of 9.2, the new remark on [Lan12] with its reference entry, and the sentence added to the PELModuliPartII entry of Downstream consumers. No finding: (a)–(e) say what the route of (2)–(4) already listed as part of the target, each was recomputed on the Tate datum, and all five [Lan12] locators hold in the author's copy. One small correction (the remark omits that Lan's isomorphism is onto an open and closed part of the algebraic compactification) and two format notes, none blocking; one point (9.2 (2)–(4) still rest on no published statement) is left for the human reviewers.

## C01 — The remark on [Lan12] in 9.2 does not say that the isomorphism of Theorem 4.1.1 is onto an open and closed part of the algebraic compactification

A reader of the remark (lines 4543–4550) takes the analytic compactification to be isomorphic to the whole complex fibre of the algebraic one. The theorem's target is the toroidal compactification of the open and closed subscheme of the complex fibre of the moduli problem over which the rational homology of the fibres, with its pairing and Hodge structure, is isomorphic to `L ⊗ ℚ` (defined after his Remark 2.5.5, pp. 15–16; [Lan12] lines 921–927 and 2244–2251); the complex fibre can have further components where the Hasse principle fails, which is the case for unitary groups in an even number of variables, the groups of the consumer named here. Adding "onto the union of the components of the algebraic compactification on which the rational homology of the fibres is that of the lattice" after "an isomorphism of algebraic spaces" makes the sentence exact.

## N01 — Layer 9 uses three sections that its *Needs:* line, its Dependencies and the supplier contracts do not name

Carried from the previous review, unchanged: ModularForms §10D (Example of Layer 9, line 4576) has no entry in the supplier contracts; item (a) of 9.2 (line 4493) and its route use the relative torus embeddings of 0.8, and the Check of 9.2 uses 6.12, while the *Needs:* line of 9.2 (line 4552) and the Dependencies of Layer 9 list neither. A contracts line for ModularForms, and "0.8" and "6.12 (Check only)" in the two lists, would do.

## N02 — "are stated in no roadmap" in Downstream consumers dates the text

The sentence added to the PELModuliPartII entry (lines 4632–4634) is true of the repository today (no roadmap identifies those cusp labels with Lan's), but a reader a year on cannot tell whether it still holds. "the identifications … that this would need are not among that section's inputs" would say the same without a claim about every roadmap.

## Previous findings

- none: the previous report (of `87e22a8`) had no finding. Its one format note, N01, is not repaired: the *Needs:* line of 9.2 still reads "6.3, 6.4, 6.5, 6.6 and 6.8; …" and ModularForms has no contracts entry; it is N01 above.

## Verified sound

Supplier citations of the changed section:

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 9.2 | AbelianSchemesAndArithmeticModuli A2.2, A2.3, A2.5 | yes, lines 909, 951, 1025 | yes: dual and Poincaré bundle, biextension identities, polarizations | unchanged since `87e22a8` |
| 9.2 | AbelianSchemesAndArithmeticModuli A7.8, A7.9 | yes, lines 4549, 4618 | yes: symmetric data and the 1-motive in families; the form `B`, the positive locus and the family of quotients | text of A7.8, A7.9 unchanged; line numbers moved |
| 9.2 | ComplexComparisonPartII C-1.1, C1.9, C4.4 | yes, lines 191, 1166, 1931 | yes: germ rings noetherian with completion; proper coherent GAGA; maps out of proper schemes | supplier unchanged |
| 9.2 | SchemeAndStackFoundations §4.10 | yes, line 7601 | yes: Grothendieck existence | supplier unchanged |
| 9.2 (3), (d) | AlgebraicModuliForArithmeticGeometry Layer 6 | yes, line 8571 | yes: approximation for a noetherian local G-ring, in the ring itself when it is henselian (overview, lines 34–37; 6.0) | (d) supplies exactly the two hypotheses; polynomial equations only, so the analytic case of (4) stays a stated part of the target |

Adversarial table (Tate datum throughout: `A = 0`, `X = Y = ℤ`, `φ = 1`, `τ(1, 1) = q(t)`, over the disc):

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 9.2 (a) | `q = t`; `t = 0` fibre | charts `x_n y_n = t`, `n ∈ ℤ`, holomorphic coefficients; `z`, `zqⁿ` both in `|q|^{1/2} < |z| < |q|^{−1/2}` forces `n = 0` | analytic, action properly discontinuous | none |
| 9.2 (b) | `q = t` over `ℂ[[t]]` | quotient: nodal cubic over `t = 0`, elliptic curve over `t ≠ 0`; `G` = complement of the node; equal off `t = 0` | open subscheme, equal off `D` | none |
| 9.2 (c) | Tate cubic; fibre `ℂ^×` alone | `a₄(q), a₆(q)` convergent for `|q| < 1`: cubic over `ℂ{t}`, smooth locus has fibres `E_q`, `G_m`; non-proper `𝒢^M` alone not algebraic by this argument, hence "complements of closed subspaces" | true as stated | none |
| 9.2 (d) | `ℂ{t}`; `ℚ[t]_(t)` | `z² = 1 + t`: binomial series, radius `1`, solution in `ℂ{t}`; none in `ℚ[t]_(t)` (odd valuation at `t + 1`); `ℂ{t}` a characteristic-zero DVR, completion separable | henselian, G-ring | none |
| 9.2 (e) | `G_m → G_m`; `G_m → G_a`; `G_a → G_a` over `ℂ[ε]` | `Hom = ℤ`, reduction injective; additive Laurent polynomial is `0`; `x ↦ εx` nonzero with reduction `0` | true for semi-abelian, fails with a unipotent part, as the stated reason says | none |
| 9.2, remark on [Lan12] | Theorem 4.1.1; Remarks 4.1.2, 2.5.5; Condition 1.2.5; Theorem 5.3.5 | printed pages 41, 41, 15, 6, 59; neat `H`, smooth data, maximal-order condition, quotient by `H/H′`, canonical extensions: as cited; target is the `L ⊗ ℚ` part | locators hold; C01 | add the clause of C01 |

The rows for the untouched statements stand as in the previous review, of `87e22a8`.

- Source locators checked against the text: 5, all in [Lan12] (author copy), all correct, pages read from the running heads.
- Seeded sample: none of the fifteen targets lies in the changed passages or is cited by them.
- Library declarations: the change names none.
- Cross-roadmap citations resolved: 10 sections in 5 rows; PELModuliPartII §10.2(i) (lines 2119–2128) cites §9.2, §9.2(2) and §9.2(4) and does not cite [Lan12], as the new sentence says; a search of every roadmap, open and on main, finds Lan's adelic cusp labels named only in this sentence.
- Record: no layer, heading or declaration removed since `87e22a8`; the 18 deleted lines are the paragraph of the route that (a)–(e) and the shortened closing sentences replace, with every input kept.
- Automatic checks: all passed on this head; the direction of supply covered 37 roadmaps and 156 edges with 0 problems (`depcheck: 37 roadmaps, 156 edges, 0 problem(s)`), no upward citation and no cycle. Elaboration: `declaration uses 'sorry'` at line 46 the only warning; `Suggested.lean` is unchanged.
- Pull request text: the paragraph on Layer 9 names the five lettered items, the sixth input left to (4), and the remark citing Theorem 4.1.1, Remark 4.1.2 and Theorem 5.3.5; it agrees with the head.
- Overlap check: read AutomorphicBundles, PerfectoidShimuraVarieties, HodgeTateAndCanonicalSubgroups; nothing shared. Another open pull request (#4856) changes this README and conflicts; the description states which is rebased, so no remark.

Source independence: changed passages only. 1 passage (the remark on [Lan12], five locators) compared with 1 source, none shared: the remark describes the statements in its own words; (a)–(e) cite no source. Largest share [Dimitrov], 54 of about 155 citations by key; no layer added, removed or reordered, so the arrangement was not compared again.

Research link: Layer 9 ties Mumford's construction (Faltings–Chai 1990, Lan 2013; 6.5) to Deligne's complex 1-motives (AbelianSchemesAndArithmeticModuli Layer A7), giving the complex boundary charts that PELModuliPartII §10.2 uses for the toroidal compactifications of unitary Shimura varieties (Howard; Bruinier–Howard–Kudla–Rapoport–Yang); Lan 2012 is the published comparison at the level of whole compactifications. Rests on the README (Layer 9, Downstream consumers) and [Lan12].

## Not verifiable

- 9.2 (2)–(4) and its items (a)–(e): no source locator; read for consistency and on the Tate datum only. [Lan12] Remark 4.2.1 says its comparison is separate from the question of an analytic analogue of the Mumford family, so it does not supply them.
- [Lan] and Faltings–Chai locators in untouched text: not read, as in the previous review.

## Source issues

- none

## For the human reviewers

- Not tested: 9.2 (2)–(4), with the inputs (a)–(e), cite no source; the README now cites [Lan12] Theorem 4.1.1 only as a remark and says PELModuliPartII §10.2(i) is not reached through it. `TauCetiRoadmap/ShimuraCompactifications/README.md`, lines 4460–4550, 4632–4634.
