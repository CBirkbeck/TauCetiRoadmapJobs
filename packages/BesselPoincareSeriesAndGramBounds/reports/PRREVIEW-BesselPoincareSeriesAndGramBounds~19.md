# Review of BesselPoincareSeriesAndGramBounds (pull request #3027 at 61d121e)
Folder: `TauCetiRoadmap/RiemannHypothesisForDirichletLFunctions/BesselPoincareSeriesAndGramBounds/`
**Verdict:** accepted

**Summary.** An incremental re-review of the 6 lines changed since `f0da4ff`: the Origin label of 5.16 now says "implied constants", which repairs the previous small correction, and the supplier contract for FiniteReductiveGroups now names §5.2, where this head of the pull request moves the definition of the label of a character. Both changes are true; no statement, locator, Check or Lean line changes. Accepted, with one small correction and one format note, none blocking; the standing and licence of the formal proof remain for the human reviewers.

## C01 — The contract now names FiniteReductiveGroups §5.2 as used in 5.22 and 5.23, and their `*Needs:*` lines and the Dependencies paragraph do not

The definition of the label of an irreducible character of `GL_n(𝔽_q)` now stands in FiniteReductiveGroups §5.2 (it was in §5.7, which keeps the uniqueness of the label and the idempotents `z_m`). The contract line (line 2657) follows: "§§5.2, 5.7, §5.8 (a), (c): labels and series idempotents … Used in 5.22, 5.23". But the `*Needs:*` line of 5.22 (lines 2443–2445) still reads "§5.7, §5.8 (a), (c)", that of 5.23 (line 2543) "FiniteReductiveGroups §§5.7, 5.8", and the Dependencies paragraph (line 2589) "FiniteReductiveGroups §§2.2, 2.4–2.7, 5.7, 5.8". Both sections state their results for "a label `𝔣`" and for squarefree labels, so a reader who follows the needs lines no longer reaches the definition directly. Add §5.2 to these three lines. Nothing becomes false: §5.7 itself needs §5.2, and the supplier is the same.

## N01 — Six `*Sources:*` lines keep the words "ingredients" and "frameworks" from the former tags

Carried from the previous three reviews: lines 957, 1240, 1349, 1398, 1603 and 1699 (for example "*Sources:* ingredients (Gelfand–Graev multiplicity one)"). Drop the leftover word, or fold the parenthesis into the Origin label.

## Questions for the author

- 5.22 (a): the list of this roadmap's own statements gives `wt_v(𝔣) ≤ ∏_j(1 + g^{−d_j})·wt_GG(𝔣)` and the form of [FormalProof] as `(1 + 1/g)^r·wt_GG(𝔣)`, while the Method label of FiniteReductiveGroups §5.8 credits the formal proof with `Σ_j c_jq^{−j} ≤ ∏_l(1 + q^{−d_l})`. Which of the two does the formal proof have? Both are true and nothing uses either; the passage is untouched by this change and I did not look for the declaration.

## Previous findings

- The previous review, of `f0da4ff`, raised no finding (no R-numbered remark). Its small correction, format note and question:
- C01 — repaired: the Origin label of 5.16 now reads "for a fixed group and with implied constants that depend on the group in a way not made explicit", the wording proposed.
- N01 — not repaired: line 957 still reads "*Sources:* ingredients (Gelfand–Graev multiplicity one)", and likewise five other lines; written again above.
- The question on 5.22 (a) — open, written again above.

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| Contract: FiniteReductiveGroups §5.2 holds the label | `GL₂(𝔽_q)`: `St ⊂ σ_1 × σ_1`; a cuspidal `σ_θ`, `θ` of degree 2 | labels `(X − 1)²` and the irreducible quadratic `P_O`; definition read at §5.2 of this head, absent from §5.7 | contract true |
| Contract: §5.7 holds the series idempotents | `z_m z_{m′} = 0`, `Σ_m z_m = 1`; `Π_𝔣` of 5.22 at the other type prime | `Σ_𝔣 Π_𝔣 = 1`, as the route of 5.22 (b) uses | "labels and series idempotents" = §§5.2, 5.7 |
| 5.22 (a) with §5.8 (c), on the labels of §5.2 | `k = 1`, `r = 2`: irreducible label (`c₀ = 1, c₁ = 0`); split squarefree label (`c₁ = 2`) | `(1 − 1/g)c₀ + c₁/g`: `1 − 1/g` and `1 + 1/g`; upper bound `(1 + 1/g)² ≥ 1 + 1/g` | agrees with the Checks of 5.22 and of the layer's Examples |
| 5.16 Origin, "implied constants" | Shin–Templier Remarks 9.18, 9.21; Dalal Theorem 9.1.1, as read for the previous review | exponents explicit (saving exponent `1` in Dalal); only the `O(·)` constant is inexplicit | the new wording says exactly this |

The rows for untouched statements stand as in the previous review, of `f0da4ff`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Exact supplier contracts (used in 5.22, 5.23) | FiniteReductiveGroups §5.2 | yes, at this head | yes: an irreducible character has label `m` if it is a constituent of a product of cuspidal characters with `m(O) = #{i : θ_i ∈ O}` | moved there from §5.7 by this pull request, text unchanged; C01 |
| Exact supplier contracts (used in 5.22, 5.23) | FiniteReductiveGroups §5.7 | yes | yes: one label per character, the idempotents `z_m` and their laws | unchanged but for the moved sentence |
| Exact supplier contracts (used in 5.22, 5.23) | FiniteReductiveGroups §5.8 (a), (c) | yes | yes: the weight `wt(m)`; the shares in the Bessel-type induced representations | untouched |
| 5.16 | RowTowerAndRallisIdentities §5.3 | yes | yes for the chain instance: (i) gives the finite-rank projection `R(e_𝒟 ⊗ 𝟙_{(P,χ_P)})` on `U(Y_0)`, its cuspidal range and the bijection with intertwiners | stated there for `U(Y_0)`, `⊗𝒟_τ` and the levels of the chain; for a general `(V, π_∞, ϕ)` route (a) repeats its argument from §2.4a, §4.5 and §9.1 below; untouched |
| 5.16 | ThetaChainsOnDefiniteUnitaryGroups §2.3 | yes | yes: (W5) row gap `e′_0 ≥ Sc + h_gap`, `e′_{i+1} − e′_i ≥ h_gap`; (W6) entries in `[−b², b²]` | the size `≤ b²` of the statement is (W6) |
| 5.16 | ThetaChainsOnDefiniteUnitaryGroups §2.3c | yes | yes: `SizeGap`, `h_gap ≥ C_gap·r^{19}f⁵·log(b·rd_E)`, and the gaps of the row parameter | exponents `19`, `5` agree with the chain instance |
| 5.16 | ThetaChainsOnDefiniteUnitaryGroups §2.9 | yes | yes: the level structure, every place above `g₀g₁` split in `E`, hyperspecial levels elsewhere | `K₂` itself is defined in §2.9a, which is also listed |
| 5.16 | ThetaChainsOnDefiniteUnitaryGroups §2.9a | yes | yes: `K(g)_v`, the row type level `(K₂, χ₂)`, `K₂(v)` the elements of the stabiliser unipotent modulo `g` for the Bessel flag | gives "supported on elements unipotent modulo `g₀`" |
| 5.16 | AutomorphicSpectralTheory §4.5 | yes | yes: at fixed level, finite `K_∞`-type set and infinitesimal character the subspace of `L²_disc` is finite dimensional | connected reductive group over a number field; covers `U(V)` |
| 5.16 | DiscreteSeriesCoefficientsAndAutomorphicMetrics §9.1 | yes | yes: `R(f)` is trace class on `L²_cusp` and on `L²_disc` for `f ∈ C_c^∞(G(𝔸)¹)` | as cited ("trace class") |
| 5.16 | DiscreteSeriesCoefficientsAndAutomorphicMetrics §2.4a (c) | yes | yes: the coefficient `⟨σ(g)u, v⟩` has absolute value `≤ exp(−(h/8)·min(d², d/√(2q₀)))` for unit vectors, under `h ≥ 120·n·q₀^{3/2}`, `q₀ = min(p, q)` | `q₀ = q_V` since `q_V² ≤ n`; same constants as route (e) |
| 5.16 | SlopesOfHermitianVectorBundles §3.2 | yes | yes: existence and uniqueness of the Harder–Narasimhan flag of a Hermitian vector bundle over a ring of integers | the canonical filtration of `Λ_x` in route (b) |
| 5.16 | HermitianFormsAndLattices §6.0b | yes | yes: `τ(U(V)) = 2` and the equality of Tamagawa numbers of the group and of the stabiliser of a vector | for `vol([U(V)])` and the unfolding of route (c) |
| 5.16 | HermitianFormsAndLattices §5.5 | yes | yes: mass as a weighted class count and as an adelic volume, for totally definite `V` | used for the mass ratios of route (c) with §6.4 |
| 5.16 | HermitianFormsAndLattices §6.4 | yes | yes: ratio between consecutive ranks, `d^{(2n−1)/2}((n−1)!/(2π)^n)^{[F:ℚ]} L(n, η^n)` (`d` the absolute discriminant of `F`) in the unramified unimodular case, also for covolumes in equal signature | the factors `L(M, η^M)` of `κ(E; p, q; j)` |
| 5.16 | HermitianFormsAndLattices §6.5 | yes | yes: Weil's form of Siegel's theorem for every space and, in (d), the covolumes of stabilisers, a flag included | the flag measures of routes (c), (d) |
| 5.16 | AdelicAlgebraicGroups §3.1 | yes | yes: Iwasawa integration, `∫_K∫_M∫_N f(nmk)δ_P(m)^{−1}` is the Haar measure of `G(𝔸)` for a standard parabolic `P = N ⋊ M` | as cited |
| 5.16 | AdelicAlgebraicGroups §3.4 | yes | yes: adelic Siegel sets and reduction, and `G(F)\G(𝔸)` of finite volume iff `X*_F(G°) = 0` | `U(V)` has no nontrivial `F`-rational character: covered |
| 5.16 | GeometryOfNumbersAndQuadraticArithmetic §4.4.14 | yes | yes: `1/2 ≤ μ(L)·λ_1(L*) ≤ n` for a full Euclidean lattice of rank `n ≥ 1` | gives `μ ≤ N/κ ≤ N²/(2κ)` for `N ≥ 2`; `N = 1`: `1/(2κ)`, the lower bound attained |
| 5.16 | AnalyticNumberTheoryPartI §2.15 | yes | yes: `κ_K ≤ (e·log D_K/(2(d−1)))^{d−1}` for degree `d > 1` | `d = 2f`, `log D_E = 2f·log rd_E`: `(e·log rd_E·f/(2f−1))^{2f−1} ≤ (e·log rd_E)^{2f−1}` |
| 5.16 (Check) | ShimuraVarieties §7.0h | yes | yes: Clozel's `liminf m/[Γ_0 : Γ_i] > 0` along a congruence tower with a fixed supercuspidal place, `G` simply connected and almost simple | the Check's description of it is accurate |

- Source locators read at the text this round: none new; the repaired sentence was compared with the readings of Shin–Templier and Dalal recorded for the previous review.
- Cross-roadmap citations resolved: 21 (table above): 3 in FiniteReductiveGroups and the 18 of 5.16, each opened at this head; the other roadmaps of the family that cite the label (RowTowerAndRallisIdentities, ThetaChainsOnDefiniteUnitaryGroups, CongruenceModulesOfThetaLifts) cite §5.2 at this head.
- Seeded sample within the changed passages: 5.16 (the Origin label only); 5.23 is touched through the contract line (C01); the other sampled targets are unchanged.
- Record against the merge base: one layer at both ends; 0 headings removed, 2 added (5.16a, 5.16b); no heading and no Lean declaration changed since `f0da4ff`.
- The pull request's text: its sentences on this roadmap (the exponent `11q_V`, the inputs of 5.16a) hold at this head; the change adds or drops no supplier, section or declaration of this folder. Nothing to correct here.
- Automatic checks: all passed in the worker's run. Dependency check, run again: `depcheck: 37 roadmaps, 171 edges, 0 problem(s)`; no UPWARD or CYCLE line. Elaboration: `lake env lean` on `Suggested.lean` exits 0 with no message; the file is unchanged, declares nothing and names the three headlines (5.15a, 5.16, 5.20–5.21) as not statable, so there is no one-tactic probe to run.

Overlap check: read RowTowerAndRallisIdentities, SeesawForThetaChains, ThetaChainsAndFrobeniusPrimeSums and ThetaChainsOnDefiniteUnitaryGroups (main), as recorded in the previous review and not read again; nothing shared. The change adds no object; the label is owned by FiniteReductiveGroups §5.2 and cited. No other open pull request changes this roadmap or drops an id it cites.

Source independence: changed passages only; 2 passages (the Origin sentence of 5.16 and the contract line) compared with 2 sources (Shin–Templier, Dalal), none shared; largest share [FormalProof], Lean-file locators, about four fifths of all; contents not compared, since no layer is added, removed or reordered.

Research link: 5.13c–5.13d make explicit, for gapped discrete series, the archimedean uniqueness and existence of Bessel models (Jiang–Sun–Zhu 2010, Sun–Zhu 2012, Beuzart-Plessis 2020, Xue 2023, He 2017); 5.16 is a uniform limit multiplicity (DeGeorge–Wallach 1978, Savin 1989, Shin–Templier 2016, Dalal 2022); the Gram bounds feed Alpöge's formal proof of GRH for Dirichlet L-functions (2026). README References and the sources read.

## Not verifiable

- Jacquet and Ye (1999), Petersson (1930) and Muić (2009): as in the previous reviews, not opened (untouched by this change).
- The published versions of Shin–Templier and Dalal: read only in the arXiv versions whose numbering the README cites, for the previous review; not opened again.

## Source issues

- none

## For the human reviewers

- Scope: 18 of the 31 sections are labelled particular to [FormalProof], and every Method label describes it. It is a Lean formalisation announced on 20 November 2026 (README References), not a refereed publication.
- Licence: the family index says the formal proof was published without a licence. The Method labels paraphrase its arguments section by section (README 5.13a–5.23); the credits also name the theorems that prove each cited statement.
- Not tested: [FormalProof], the source with the largest share of locators, is Lean code; the wording and arrangement checks were not run against it.
- Decisions of the human reviewers: neither is engaged by this folder; no section leaves it and none is renumbered.
