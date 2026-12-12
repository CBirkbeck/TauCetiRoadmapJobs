# Review of IntegralIwasawaTheory (pull request #5277 at e299e1e)

**Verdict:** accepted

**Summary.** An incremental re-review of the 46 lines changed since `7dd32de`, together with the pull request's title and description. The change adds three readable source locators to §4.6 and §12.7 and replaces four `sorry` proofs of Layer 0 in `Suggested.lean` by proofs; the locators were read in the sources and support the statements, the file elaborates with `sorry` as its only warning, and no statement changes. The title and description agree with this folder at this head. Accepted, with no small correction and one format note carried from the previous review, not blocking; one source (Brumer 1967) could not be read, which the human reviewers should note.

## N01 — The last Check of §12.7 tests oddness only outside the stated range of n

The fourth Check of §12.7 (line 1991) takes p = 2 and n = 2, which the bound `2≤n≤p−1` already excludes (the range is empty at p = 2). Oddness is used in the second display of `rational_specialValueEuler`; a Check that would test it there: at p = 2, `#H⁰(ℚ,ℚ₂/ℤ₂(n))=2^{2+v₂(n)}` for even n (8 at n = 2, as `w₂(ℚ)=24`), not `2^{1+v₂(n)}`.

## Previous findings

The previous review, of `7dd32de`, had no finding; its two small corrections and its format note are accounted for here.

- C01 — repaired: §4.6 now cites "Sharifi, Theorem 1.5.21 and proof, pp. 35–36" and "Sharifi, Proposition 1.5.20, p. 35"; §12.7 cites "Kolster 2009, Theorem 3.3 and Corollary 3.4, p. 15". All three were read at their locators.
- C02 — repaired: the description now says "Seven existing sentences of suppliers are corrected", in both places, and its note lists seven (one each in four roadmaps, three in CompletedCohomologyAndLocalGlobalCompatibility §5.1).
- N01 — not repaired: the fourth Check of §12.7 still reads "p must be odd. By `dyadic_specialValueEuler` of §12.3, `H²_et(ℤ[1/2],ℤ₂(2))` has order 2"; written again as N01 above.

## Verified sound

The diff changes no statement; the rows are for the statements the changed text cites and for the four Lean proofs it gives.

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §4.6 `imagQuadAbelianLeopoldt` against Sharifi, Theorem 1.5.21 | statement on printed p. 35, proof to p. 36; #G = 2 | source covers every finite abelian extension of an imaginary quadratic field; `A=[[x,−x],[−x,x]]`, rank 1 iff `2x≠0` | locator supports the statement | none |
| §4.6 `imagQuadAbelian_unitRepresentation` against Sharifi, Proposition 1.5.20 | source has `E_F⊗ℚ≅I_G⊗ℚ`; README has `ℚ[G]/ℚ·N_G`; M = k | `ℚ[G]=I_G⊗ℚ⊕ℚN_G`, so both of dimension #G−1; 0 = 0 at M = k | same module; printed p. 35 | none |
| §12.7 `rational_specialValueEuler` against Kolster 2009, Theorem 3.3 and Corollary 3.4 | F = ℚ, χ = 1, E = ℚ(μ_p) of degree p−1 prime to p; (p,n) = (3,2), (691,12) | `v_p(ζ(1−n))+v_p(#H⁰)` = −1+1 = 0 and 1+0 = 1; source hypotheses (order prime to p, parity `(−1)^n`, n ≥ 2) hold | locator supports the display; printed p. 15 | none |
| `layerSubgroup`, proof that it is closed | n = 0; empty index type; infinite index type | range of `x↦x^{p^n}` is the image of a compact group under a continuous map into a Hausdorff group; whole group at n = 0; no finiteness used | proof elaborates | none |
| `layerOpenSubgroup`, proof that it is open | n = 0; finite ι; infinite ι | product of closed balls of radius `p^{−n}` lies in the range, since `‖x‖≤p^{−n}` iff `p^n∣x`; radius 1 at n = 0 gives everything; for infinite ι that product is not a neighbourhood, and `[Finite ι]` is in the signature | proof elaborates | none |
| instance: every layer is abelian Galois | uses `isAbelianGalois` for L/K | an intermediate field of an abelian Galois extension is abelian Galois | proof elaborates | none |
| instance: every layer is finite over K, finite rank | rank 0; n = 0 | `finrank = p^{n·d}` is 1 in both cases, positive always | proof elaborates; the instance now stands after `finrank_layer` with the same type | none |

The rows of the previous review for untouched statements stand as in that review, of `7dd32de`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §12.7 | ProfiniteCohomology Layer 6 | yes, on main | yes: §6.3 gives `cor∘res=(G:U)` in degrees 0, 1, 2; §6.4 gives `res∘cor` as the sum of conjugates | unchanged by this diff |
| §4.6 | no other roadmap (§§2.2, 4.1–4.3, Mathlib, Tau Ceti) | — | — | unchanged by this diff |

- Source locators checked against the text: 3 (Sharifi line 1027, Proposition 1.5.20, and line 1036, Theorem 1.5.21, under the running head of printed p. 35, proof ending at line 1065 on printed p. 36; Kolster 2009 lines 410 and 422, Theorem 3.3 and Corollary 3.4, under the running head of printed p. 15).
- Elaboration: `Suggested.lean` elaborates with 16 warnings, all `declaration uses sorry` (20 at the previous head; the four that stood in proofs of a definition's or instance's proposition are gone); no `set_option`; no declaration added, removed or restated.
- Automatic checks: all passed at this head; the bare `import Mathlib` is noted there as form only.
- Dependency check: `depcheck: 35 roadmaps, 152 edges, 0 problem(s)`.
- Record: no heading, layer or item removed or retitled against the merge base (13 layers, 2 headings added, §4.6 and §12.7).
- Changes outside the folder: the pull request changes 26 files against its merge base, all in the 23 folders it owns (23 README files, 3 Lean files), as the description says.
- Description against this head: §§4.6 and 12.7 in the table of new units, the Layer 4 Dependencies sentence, the two consumer entries, and the four Layer 0 proofs (closed by compactness of the range, open in finite rank, the two instances from `isAbelianGalois` and `finrank_layer`) all agree with the folder; 31 units in 15 suppliers and 8 consumer roadmaps agree with its table and with the list of folders.
- Overlaps: no id cited here is dropped or defined only by an open revision; the open pull requests that also change this folder merge cleanly with this one.

Overlap check: read EulerSystemsCyclotomicMainConjecture, CyclotomicClassGroupsAndStickelberger and SelmerIwasawaCohomology; nothing shared (as in the previous review; the change adds no object).

Source independence: changed passages only; 3 added citations compared with 2 sources (Sharifi pp. 35–36, Kolster 2009 p. 15), no wording added and none shared; largest share in the changed passages Sharifi, 2 of 3 locators; no layer is added, removed or reordered, so no arrangement was compared.

Research link: §4.6 is Brumer's 1967 theorem, used through Billot 1986 in the inert anticyclotomic CM main conjecture (InertAnticyclotomicCMMainConjecture §4.3). §12.7 is the odd part of the cohomological Lichtenbaum formula for ℚ (Kolster 2009, Corollary 3.4), used for Feng–Galatius–Venkatesh, Theorem 8.1 (ArithmeticKTheoryPartII §8.6). Rests on the README's consumer lines, Sharifi p. 35 and Kolster p. 15.

## Not verifiable

- Brumer, Mathematika 14 (1967), 121–124: paywalled, no legal copy in the sources cache. What §4.6 takes from it was confirmed in Sharifi, Theorem 1.5.21 and its proof, which attributes it to Brumer and which §4.6 now cites beside it.
- The part of the description after the point where its quotation is cut was not read.

## Source issues

- none

## For the human reviewers

- **Not tested.** Brumer 1967, cited in README §4.6 (line 789), could not be read (paywalled). The statement and the wording of §4.6 were compared with Sharifi, Theorem 1.5.21 and proof (pp. 35–36), now cited beside it.
- **Licence.** Kolster 2009, read to check §12.7, is hosted on the Maine–Québec conference site (`maine-quebec.mat.ulaval.ca`), not on the author's own page; the README's reference list (line 2090) labels the link "Author notes".
