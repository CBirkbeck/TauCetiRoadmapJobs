# Review of FiniteGroupDoubleSubcategories (pull request #6847 at 7b31adc)
**Verdict:** accepted

**Summary.** Accepted: the one finding of the review of 4176a8a is repaired. `isInvariantBicharacter_inverseTranspose` now carries the 3-cocycle equation, the normalization, normality of both subgroups and their elementwise centralization, and with these hypotheses the identity it rests on holds on every group and cocycle tested here. The small correction and the two format notes of that review are repaired too. There is one format note, not blocking, and one fact for the human reviewers: nine supplier citations resolve only once the open revision of BraidedFusionAndModularData is on main.

## N01 — The page range in 1.1 is that of the lemma with its proof, not of its statement

The paragraph added to 1.1 (line 69) says of [NNW] Lemma 5.6(iii) "Its statement on pp. 18–19 gives only commutation". The statement of the lemma is on printed p. 18; its proof runs onto p. 19. "Its statement on p. 18" would be exact.

## Previous findings

- R01 — repaired: the signature now has `hκ` (the 3-cocycle equation), `hκ1 : ∀ g l, κ g 1 l = 1`, `[K.Normal] [H.Normal]` and `hcomm`; the C₂ example of the earlier review violates `hκ1`; 1.1 states the same hypotheses.
- C01 — repaired: `metadata.toml` reads `topic = "math.QA"` then `core = true`.
- N01 — repaired: the `*Needs:*` line of 6.1 reads "InductionRestriction Layer 2 and InductionRestriction §§7.2–7.4".
- N02 — repaired: 3.1 cites "[NNW] … Proposition 6.5" and 1.3 "the proof of Proposition 5.7"; both read in arXiv v2 (pp. 24–25 and p. 19) and carry the statements cited.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| `isInvariantBicharacter_inverseTranspose` (1.1), laws 1 and 2 | exchange of roles for `B′(h,a)=B(a,h)⁻¹` | law 1 of `B′` is law 2 of `B` inverted; law 2 of `B′` is law 1 of `B` inverted; no hypothesis on `κ` used | hold | none |
| the same, law 3 | reduces to `E_(xax⁻¹)(x, x⁻¹hx)·E_h(x,a)=1`, `E_a(x,h)=β_a(x,h)β_a(xh,x⁻¹)/β_a(x,x⁻¹)`; random normalized coboundaries on S₃, D₄, Q₈, A₄; nontrivial classes on ℤ/2, ℤ/4, ℤ/6; sign pull-backs on S₃, D₄ | all normal centralizing pairs: 168/168, 1416/1416, 1416/1416, 588/588, 18/18, 196/196, 864/864, 168/168, 1416/1416; 0 cocycle violations | holds | none |
| normalization `κ(g,1,l)=1` in the signature | cocycle equation at `g₂=1` and at `g₃=1` | gives `κ(1,g,l)=1` and `κ(g,l,1)=1`; middle normalization suffices | consistent with "normalized" in the README | none |
| 1.1: "Commutation of `a` and `h` alone is insufficient" | same identity over all commuting pairs `(a,h)` | S₃: 96 hold, 12 fail; A₄: 432 hold, 144 fail; D₄, Q₈ and cyclic: none fail | true | none |
| 1.1: normality gives commuting conjugates | `a∈K` normal, `h∈H`, `K`, `H` centralizing | `xax⁻¹∈K`, so it commutes with `h` | true | none |
| docstring of `beta` | `β_a` on `C_G(a)` against the Conventions | twisted law `β_a(x,y)β_a(xy,z)=β_a(x,yz)β_(x⁻¹ax)(y,z)` reduces to the 2-cocycle law when `x⁻¹ax=a` | agrees | none |

The rows for the untouched statements stand as in the previous review, of `4176a8a`.

Supplier citations of the changed sections.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | CohomologyOfGroups §6.1 | yes (main) | yes | normalized cochains |
| 1.3 | BraidedFusionAndModularData §4.2 | open revision only | yes | `D″=D`, `FPdim(D)FPdim(D′)=FPdim(C)` for nondegenerate `C`; read at that head |
| 1.3 | InductionRestriction §§7.2–7.4 | yes (main) | yes | |
| 3.1 | BraidedFusionAndModularData §0.1 | yes (main) | yes | |
| 3.1 | PivotalSpherical §§10.1, 11.5 | yes (main) | yes | |
| 6.1 | InductionRestriction Layer 2 | yes (main) | yes | Frobenius reciprocity |
| 6.1 | InductionRestriction §§7.2–7.4 | yes (main) | yes | |

- Source locators checked against the text: 3 ([NNW] Lemma 5.6 with its proof, pp. 18–19; Proposition 5.7, p. 19; Proposition 6.5, pp. 24–25), in arXiv v2; Definition 5.4 read beside the three laws of `IsInvariantBicharacter`.
- Library declarations: none new; the changed signature uses only `Subgroup.Normal`, `Group` and `ℂˣ`.
- Cross-roadmap citations resolved: the 7 of the table; §§4.2, 4.4, 4.5 and 4.6 of BraidedFusionAndModularData exist under those ids at the head of its open revision.
- Dependency check: `depcheck: 95 roadmaps, 411 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Section check: nine `UNRESOLVED` lines, `BraidedFusionAndModularData §4.2: not in the README` at lines 58, 90, 116, 136 and 208, §4.4 at 208, §4.5 at 219 and 225, §4.6 at 219; no CYCLE, HELD, NO-NEEDS or UNSECTIONED line. The same nine as at `4176a8a`, in lines this change does not touch.
- Elaboration: `Suggested.lean` elaborates with `sorry` as its only warnings (two); `#check` types compared with 1.1: the hypotheses named there are all binders of the theorem.
- Changes outside the folder: the InductionRestriction addition and its fingerprint record only (five files, +517/−2, as the description says).
- Filed text: none found.
- The pull request's text against this head: the counts (26 targets, seven layers, five files, +517/−2), the head named and the hypotheses of the repaired statement agree with it; no sentence is contradicted.

Overlap check: read SemisimpleCentralDoubleQuotients, FusionArithmeticAndLifting, ConcreteFusionCategories; nothing shared (as at `4176a8a`; the change adds no object).

Source independence: changed passages only; 3 passages compared with 1 source (NNW: the paragraph added to 1.1 and the two docstrings, beside Definition 5.4 and Lemma 5.6), none shared; largest share NNW, 65 of 72 locators; the arrangement was not compared again, no layer being added, removed or reordered.

Research link: Layers 1–3 are the classification and prime criterion of Naidu–Nikshych–Witherspoon (2009), answering Müger's (2003) prime-factorization question for twisted doubles; Layer 5 is their characterization of braided group-theoretical categories; Layer 6 specializes Gelaki–Nikshych (2008). Rests on the README's sources, read.

Scope: mainstream mathematics — headline targets are in Naidu–Nikshych–Witherspoon, International Mathematics Research Notices 2009 (venue verified in Crossref, DOI 10.1093/imrn/rnp084), and Gelaki–Nikshych, Adv. Math. 217 (2008) (from the former's bibliography); no cited work is by the pull request's author; suppliers are roadmaps on main.

## Filed text

Filed text: none found.

## Not verifiable

- [Z], [GN] and [EGNO]: not opened at this head; the change touches no passage cited to them.
- The gap in [NNW] Lemma 2.1 recorded by the review of `4176a8a` was not checked again.
- The identity behind the repaired statement was tested numerically on the groups of the table, not proved in Lean.

Automatic checks set aside as false positives: the section check: its nine unresolved citations are of §§4.2, 4.4, 4.5 and 4.6 of BraidedFusionAndModularData, which exist under those ids, with the statements used, at the head of the open revision of that roadmap by the same author; the description lists that revision as merging first, and the check reads the roadmap only as it is on main.

## Source issues

- **Gap** in NNW at Lemma 5.6(iii), p. 18: the source says the conjugation identity between β_k and β_h holds whenever h and k commute; it should assume every conjugate of k commutes with h (it fails for 6 triples on S₃ with a coboundary cocycle), as for normal centralizing K, H; affects nothing.

## For the human reviewers

- Nine `*Needs:*` citations (README lines 58, 90, 116, 136, 208, 219, 225) are of BraidedFusionAndModularData §§4.2, 4.4–4.6, which only the open revision listed under "Depends on" defines; the roadmap cannot be scheduled until that revision is on main.
