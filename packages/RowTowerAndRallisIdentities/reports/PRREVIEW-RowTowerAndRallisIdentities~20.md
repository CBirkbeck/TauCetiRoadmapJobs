# Review of RowTowerAndRallisIdentities (pull request #3027 at 61d121e)
Folder: `TauCetiRoadmap/RiemannHypothesisForDirichletLFunctions/RowTowerAndRallisIdentities/`
**Verdict:** accepted

**Summary.** An incremental re-review of the 14 lines changed since `f0da4ff`; no statement changed and no finding remains, so the folder is accepted. The three passages on VonNeumannAlgebras V9.IntegrableDiscreteSeries now describe it as it is stated, for every unimodular locally compact group, and the route of 5.3 (iv) now cites FiniteReductiveGroups §5.2, which is where the label of a series is defined. One small correction: the `*Needs:*` line of 5.3 does not list that §5.2. Three format notes, two of them carried over. For the human reviewers: Barnes (1980) is still unread.

## C01 — The route of 5.3 (iv) now takes the block sizes of a series from FiniteReductiveGroups §5.2, which the `*Needs:*` line of 5.3 does not list.

An implementer who reads the needs of 5.3 to see what must exist before (iv) can be proved would not find the section its route cites. The route says "for the series of `𝔣_v` the block sizes are the degrees of the irreducible factors (FiniteReductiveGroups §5.2)" (line 645); the `*Needs:*` line of 5.3 lists "FiniteReductiveGroups §§1.2, 1.3, 1.4, 2.2, 2.7, 5.7, 6.3" (line 659). The citation itself is right: FiniteReductiveGroups §5.2 defines a character to have label `m` when it is a constituent of a product `σ_{θ_1} × ⋯ × σ_{θ_r}` of cuspidal characters with `m(O) = #{i : θ_i ∈ O}`, the label being `∏_O P_O^{m(O)}`, so the block of `θ_i` has size `|O|`, the degree of `P_O`. No order changes, since FiniteReductiveGroups §5.7 already needs its §5.2.

Smallest change: "FiniteReductiveGroups §§1.2, 1.3, 1.4, 2.2, 2.7, 5.2, 5.7, 6.3" in the `*Needs:*` line of 5.3.

## N01 — "*Sources:* ingredients (Rallis; Hecke)" in 5.6 (line 960) and "*Sources:* ingredients (Shimura; …)" in 5.11 (line 2291) keep the word "ingredients" from the tag they replace; "*Sources:* (…), for the ingredients" would read like the other sections.

## N02 — Several Origin labels that call a statement published or adapted name a work without a theorem or section number: Wallach (1984) and DeGeorge–Wallach (1978) in 5.3, J.-S. Li (1990) in 5.2, J.-S. Li (1992) in 5.5–5.7 and 5.8g, and Shimura, Deligne, Milne and Harris in 5.10a. A number for each, as 5.2a gives for Barnes and 5.3 for Muić, would let a reader check the attribution.

## N03 — The contract under "From FiniteReductiveGroups" now lists 5.2 twice: "5.2, 5.5 (cuspidal characters, Green's parametrisation), 5.2, 5.7 (labels and series idempotents; …)" (line 2537). Both glosses are true of §5.2; "5.2 (cuspidal characters; the label of a character), 5.5 (Green's parametrisation), 5.7 (…)" would name it once.

## Previous findings

The previous review raised no finding (no R-numbered remark). Its small correction and two format notes, at this head:

- C01 (V9.IntegrableDiscreteSeries described as second-countable) — repaired: Origin of 5.2a "for every unimodular locally compact group, and this section is its case of a second-countable group"; "second-countable" dropped from the `*Corollary of:*` parenthesis and from the contract line.
- N01 — not repaired: N01 above.
- N02 — not repaired: N02 above.

## Supplier citations of the changed passages

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 5.2a (Origin, `*Corollary of:*`) | VonNeumannAlgebras V9.IntegrableDiscreteSeries | yes, Layer 9 of `TauCetiRoadmap/VonNeumannAlgebras/README.md` | yes: unimodular locally compact `G`, `e_π ∈ L¹`; `e_π` a self-adjoint idempotent, `ρ(e_π)` the projection onto the closure of the `Tw` | 5.2a is the second-countable case |
| 5.2a (route, `*Needs:*`) | SmoothRepresentationsOfLocalGroupsPartII §§0.4, 0.5 | yes, "0.4 Positive-type coefficients of unitary representations" and "0.5 The GNS construction for functions of positive type" | yes: §0.4 gives that the coefficient `c(π,v)` of a unitary representation is of positive type; §0.5 gives the cyclic triple `(π_φ, H_φ, ξ_φ)` with `φ = c(π_φ, ξ_φ)`, unique up to unitary equivalence, for a topological group | untouched by the change |
| 5.3 (notation, statement, `*Needs:*`) | ThetaChainsOnDefiniteUnitaryGroups §§2.2, 2.3, 2.3c, 2.4, 2.7, 2.8, 2.9, 2.9a | yes, all eight headings | yes: 2.2 the spaces of the chain; 2.3 (W5); 2.3c `SizeGap`, which implies `h_gap > 16√(2q_S)·r·q_S` and `h_gap > r·p_S·q_S + 1`; 2.4 (b) the characters of the chain; 2.7 `𝔅(r, g_i)`; 2.8 `D*` and `z_{m,u}`; 2.9 the level structure; 2.9a the basis `b′_v` and the type level `(K₂, χ₂)` | the row type level, cited to §2.9 in the notation, is written out in 2.9a, which the needs line lists; untouched by the change |
| 5.3 (`*Needs:*`) | AutomorphicFormsOnReductiveGroups §2.4 | yes, "2.4 Temperedness, discrete series and Langlands quotients" | yes: square-integrable representations of a real group, through `L²` matrix coefficients modulo the split centre, the notion of discrete series 5.3 uses at the real places | untouched by the change |
| 5.3 (route, `*Needs:*`) | DiscreteSeriesCoefficientsAndAutomorphicMetrics §2.4a (d) | yes, "2.4a Lowest-`K`-type coefficients of gapped discrete series of `U(p, q)`", clause (d) | yes: the coefficient is integrable when `h > max(npq + 1, 16√(2q₀)·n·q₀)`; at `n = r`, `q₀ = q_S` these are the two inequalities of the statement of 5.3 | untouched by the change |
| 5.3 (route, `*Needs:*`) | DiscreteSeriesCoefficientsAndAutomorphicMetrics §9.1 | yes, "9.1 Trace class on the cuspidal and discrete spectrum" | yes: trace class of `R(f)` on the discrete spectrum, with the cuspidal clause the route names | untouched by the change |
| 5.3 (statement, `*Needs:*`) | BaseChangeAndGaloisRepresentationsForUnitaryGroups §13.8a | yes, "13.8a Equal cuspidal multiplicities of inner forms in an odd number of variables" | yes: it defines a jointly cuspidal family of types on a set of split places, the sense 5.3 refers to | untouched by the change |
| 5.3 (route, `*Needs:*`) | AutomorphicSpectralTheory 4.5, 4.10 | yes, "4.5 Finite multiplicity in the discrete spectrum" and "4.10 Wallach tempered cuspidality criterion" | yes: finite multiplicity for the finite dimension of the row space, the criterion for its cuspidality | untouched by the change |
| 5.3 (iv), route | FiniteReductiveGroups §5.2 | yes, "5.2 Green's cuspidal characters" | yes: the definition of "has label `m`" through a product of `σ_{θ_i}`, label `∏_O P_O^{m(O)}` | not in the `*Needs:*` line of 5.3: C01 |
| Exact supplier contracts, From FiniteReductiveGroups | FiniteReductiveGroups §§5.2, 5.5, 5.7 | yes, all three | yes | 5.2 named twice: N03 |
| Exact supplier contracts, From TauCetiRoadmap.VonNeumannAlgebras | V9.IntegrableDiscreteSeries | yes | yes, the same hypotheses as the supplier's statement | none |

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result | Change |
|---|---|---|---|---|
| 5.2a `*Corollary of:*` and Origin against V9.IntegrableDiscreteSeries | hypotheses side by side at this head; `𝕋` with `σ = z^n`; an uncountable discrete group | supplier: unimodular locally compact; 5.2a: the same plus second-countable. `𝕋`: `e_σ = z^{−n}`, `ρ(e_σ)` projects onto the `z^n`-part. Uncountable discrete group: supplier only | description now agrees with the supplier; deduction holds | none |
| 5.3 (iv) route: block sizes of the series of `𝔣_v` are the degrees of its irreducible factors (FiniteReductiveGroups §5.2) | `r = 3`: labels `P_1·P_2` (degrees 1, 2), `(X−1)³`, `P_3` irreducible | blocks `(1,2)`: subset sums `{0,1,2,3}`; blocks `(1,1,1)`: `{0,1,2,3}`; block `(3)`: `{0,3}`, so `a = 1, 2` excluded; each equals the multiset of factor degrees | holds; §5.2 is the section that defines the label | C01 (needs line) |
| Contract line "5.2, 5.7 (labels and series idempotents; a squarefree label carries one character, which is generic)" | FiniteReductiveGroups §5.2 last paragraph; §5.7 statement | §5.2: definition of label; §5.7: one label per character, `z_m z_{m′} = 0`, `Σ z_m = 1`, squarefree label has one character, generic | holds | N03 |
| Headlines (1)–(3) | module docstring of `Suggested.lean`; elaboration | none statable at the pins; no declaration, so no one-tactic probe applies | holds | none |

The rows for the untouched statements stand as in the previous review, of `f0da4ff`.

- Source locators checked against the text: none new; the changed passages cite Barnes (1980) only through the supplier (see Not verifiable). The seeded sample falls in the changed passages at 5.2a and 5.3, both covered above.
- Cross-roadmap citations resolved at this head: VonNeumannAlgebras V9.IntegrableDiscreteSeries (statement and its source parenthesis); FiniteReductiveGroups §§5.2, 5.7 and its Conventions (labelled form).
- Library declarations opened: none needed (`Suggested.lean` declares nothing; the diff names no library declaration).
- Dependency check: `depcheck: 37 roadmaps, 180 edges, 0 problem(s)`; no upward or cyclic line.
- Elaboration of `Suggested.lean`: no message, exit 0. The `#check` comparison of signatures does not apply: the file has no declaration.
- The automatic checks, run again: every text check 0; the only count is the 131 paths outside this folder, all in the folders and family indexes the pull request owns.
- Changes outside `TauCetiRoadmap/` against `main`: none. Merge-base comparison: 0 headings and 0 layers removed or retitled.
- Overlap check: read ThetaChainsOnDefiniteUnitaryGroups, SeesawForThetaChains, GluedTargetAndDivisionInequality (as in the previous review; the diff adds no object); the projector of 5.2a is owned by VonNeumannAlgebras V9.IntegrableDiscreteSeries, cited; nothing else shared.

Source independence: changed passages only; 4 passages compared with 2 texts (VonNeumannAlgebras V9 and FiniteReductiveGroups §§5.2, 5.7 as the cited supplier texts), none shared; largest share [FormalProof], 94 of about 116 locators; arrangement not compared (no layer added, removed or reordered).

Research link: 5.5–5.7 and 5.8g are cases of the Rallis inner product formula (Rallis 1984; J.-S. Li 1992; Gan, Qiu and Takeda 2014) and 5.2 of the tower property (Rallis 1984; Wu 2013), for the unitary theta chains of Alpöge's formal proof of GRH for Dirichlet L-functions (2026). Rests on the README's Origin labels and GanQiuTakeda14 §§1.7, 11.4.

## Not verifiable

- Barnes (1980), Lemma 1 and Proposition 1 (5.2a): not in the sources cache; cited through a publisher DOI, and no legal copy was looked for beyond it. That Barnes proves the theorem for every unimodular locally compact group is taken from the supplier's own source parenthesis.
- J.-S. Li (1992): cited by work only, with no locator (untouched this round).
- The pull request's description is cut short where it was read and does not name this folder in the part read; nothing in that part is contradicted by the change.

## Source issues

- none

## For the human reviewers

- The two recorded decisions concern sections that leave a family roadmap; this folder removes none, so neither was needed here.
- Licence: Barnes (1980), Proc. Edinburgh Math. Soc. 23, backs 5.2a and VonNeumannAlgebras V9.IntegrableDiscreteSeries; no legal copy was read, so Lemma 1 and Proposition 1 are unchecked.
- Not tested: the source with the largest share of locators is [FormalProof], an unrefereed Lean formalisation announced 2026-11-20 and published without a licence; none of its files is touched by this round's change.
