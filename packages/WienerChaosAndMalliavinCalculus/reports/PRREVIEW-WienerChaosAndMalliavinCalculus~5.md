# Review of WienerChaosAndMalliavinCalculus (pull request #8629 at 0c36527)
**Verdict:** needs changes

**Summary.** A review of the change against `main`: 37 changed lines since `2c7145c`. The change is the supplier addition §7.4, the Clark–Ocone formula for a Brownian motion in ℝ^d. I checked its statements, proof route, Checks and four StochasticCalculus citations, the README text the addition affects, and the automatic checks, and I elaborated `Suggested.lean`. One finding (P2): the first statement of §7.4 asserts the value of δ(u) and an isometry for it without the generation hypothesis, which the roadmap's own Conventions require for any statement about the value of the divergence; the second statement (the Clark–Ocone formula itself, which the consumer uses) is correct as stated. There are also two small corrections (one on untouched text) and three format notes (two on untouched text), none blocking; nothing is left for a human to decide beyond the unreadable sources.

## R01 (P2) — The first statement of §7.4 gives the value of δ(u) and an isometry for it on an arbitrary probability space, where this roadmap's δ is not unique

The Conventions (README lines 95–99) say that a statement needing a unique value of the divergence assumes `gaussianL2 W P = ⊤`. In `Suggested.lean`, `divergence` is `h.choose` among all divergences, and `IsIsonormal.mem_divergenceDom_iff`, `divergence_smul_const` and `divergence_elementary` (§§5.1–5.3, which the route uses) all take `hgen`. §7.4 does not assume generation. Its second statement ("F ∈ 𝔻¹,² measurable for the Brownian σ-algebra") and its consumer (MathematicalQuantumTheoryDictionary §3.2, any Brownian motion under any `P`) both allow Ω to carry more than B. As written, "δ(u) = Σ_(j=1)^d ∫₀^T u^j_t dB^j_t" and "E[δ(u)δ(v)] = E⟪u, v⟫" are therefore not determined. An instance: let Ω be Wiener space × (ℝ, N(0, 1)), let Z be the second coordinate, and let u = e₁·1_[0,T]. Then B¹_T and B¹_T + Z are both divergences of u, since E[FZ] = E F · E Z = 0 for every F ∈ 𝔻¹,². Their second moments are T and T + 1, while E‖u‖² = T. The README's own Check in Layer 5 (lines 520–523) makes the same point.

The smallest repair keeps the second statement unconditional, which is what the consumer needs. Say in the first statement that the Itô integral Σ_j ∫₀^T u^j_t dB^j_t is *a* divergence of u (*the* divergence when B generates the σ-algebra of Ω up to null sets, `gaussianL2 W P = ⊤`), and that these divergences satisfy E[δ(u)δ(v)] = E⟪u, v⟫. In the route of the second statement, take X = F − E F − Σ_j ∫ u^j dB^j. That X is σ(B)-measurable, so the totality of §1.2 applies to it as the route says. Alternatively, add the generation hypothesis to the first statement alone.

## C01 — The supplier contracts still say that no other section of StochasticCalculus is consumed, but §7.4 consumes its §§5.4 and 6.4

Under "From other roadmaps" (README line 816), the bullet "No other section of StochasticCalculus is consumed" closes a list of §1.3, Layer 3 and §6.1. In "Not owned here" (lines 760–761), "This roadmap consumes §1.3, Layer 3 and §6.1, and only in Layer 7" says the same. The *Needs:* line of §7.4 also cites StochasticCalculus §5.4 (the Doléans exponential) and §6.4 (the vector Brownian predicate), so a reader of the contracts misses two supplier sections. Two list items above the closing bullet would fix the contract list: §5.4, the integral equation of the continuous Doléans exponential, for §7.4; and §6.4, `IsBrownianVector` and the independence of vector increments from the coordinate past, for §7.4. The Layer 3 entry could also name §7.4.

## C02 — Untouched text: §7.2 states the value of δ(u) without the generation hypothesis

README lines 670–672 say "δ(u) is its Itô integral" for every square-integrable adapted process, with no assumption that B generates the σ-algebra. The instance of R01 at d = 1 applies unchanged. A separate change could use the same wording as the repair of R01. Under the Conventions, this is a statement about the value of δ.

## N01 — The second Check of §7.4 recomputes the Itô isometry and cannot fail

For u_t = B²_(t/2)·e₁, the Check computes E δ(u)² by the Itô isometry, which is the identity under test; the trace term of the Skorokhod isometry is also 0 there. A Check that could fail is a non-adapted control. For u = B¹_T·e₁·1_[0,T], §5.2 gives δ(u) = (B¹_T)² − T and E δ(u)² = 2T², whereas E‖u‖² = T². So the isometry needs adaptedness.

## N02 — Untouched text: item 1 of "Completion means" still reads "every real Hilbert space"

README line 740 has "every real Hilbert space". The summary, the Conventions and §1.1 say "real inner product space".

## N03 — Untouched text: "(on main)" survives in the supplier contracts

README line 809, "[StochasticCalculus](../StochasticCalculus/README.md) (on main):", describes the repository rather than the mathematics. The link alone would do.

## Verified sound

Previous review (of an earlier pull request on this folder): it had no finding and no small correction. Its two format notes stand in untouched text (README lines 740 and 809) and are repeated above as N02 and N03.

Scope: mainstream mathematics — the Malliavin calculus of Nualart (Springer, Probability and Its Applications, 2006) and Nourdin–Peccati (Cambridge Tracts in Mathematics 192, CUP, 2012), venues verified on the publishers' listings; the added §7.4, the d-dimensional Clark–Ocone formula, goes back to Ocone (Stochastics 12, 1984, 161–185; bibliographic listing, text not read).

Step 0 for the addition: field probability; §7.4 is the ℝ^d form of §§7.2–7.3 and a standard result of the subject, not a lemma of the contributor's devising. The authors cited (Nualart, Nourdin, Peccati, Nualart, Bogachev, Da Prato, Ocone) do not include the pull request's author. The lowest rung is Mathlib's `IsGaussianProcess`, `HasLaw` and `Polynomial.hermite`, plus Tau Ceti's Gaussian Hermite basis.

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| 7.4 first: adapted u ∈ Dom δ, δ(u) = Σ∫u^j dB^j | d = 1, T = 1, u ≡ 1 | δ(u) = B₁; E δ² = 1 = E‖u‖² | true when Ω = σ(B) |
| same, trace term on elementary sums | Gᵢ1_(aᵢ,bᵢ]e_jᵢ, overlapping intervals (1,3], (2,4] | factor ⟪DGᵢ, g_k⟫ = 0 whenever aᵢ ≤ a_k (DGᵢ lives in [0, aᵢ]); product 0 | route step holds |
| same, isometry E[δ(u)δ(v)] = E⟪u, v⟫ | Ω = Wiener × (ℝ, N(0,1)), u = e₁1_[0,T] | divergences B¹_T and B¹_T + Z; moments T and T + 1 vs E‖u‖² = T | undetermined: R01 |
| same, adaptedness needed | u = B¹_T e₁1_[0,T] (not adapted) | δ = (B¹_T)² − T, E δ² = 3T² − 2T² + T² = 2T² vs T² | control for N01 |
| 7.4 second: Clark–Ocone in ℝ^d | F = ‖B_T‖² | D^(j)_t F = 2B^j_T, conditional 2B^j_t, E F = dT; Itô gives ‖B_T‖² = dT + 2Σ∫B^j dB^j | agrees |
| same, cross coordinates | d = 2, F = B¹_T B²_T | D^(1) = B²_T, D^(2) = B¹_T; integrands B²_t, B¹_t; E F = 0; d(B¹B²) = B¹dB² + B²dB¹ ([B¹,B²] = 0) | agrees |
| same, degenerate | F constant; T = 0 (H = 0) | DF = 0, F = E F; H = 0 gives 𝔻¹,² = constants | agrees |
| route: Doléans exponential | d = 1, h = 1_[0,T] | 𝓔_T = exp(B_T − T/2), E 𝓔_T = 1; E∫𝓔_t² dt = ∫₀^T e^t dt = e^T − 1 < ∞ | square-integrable, as claimed |
| route: §7.2 not coordinatewise | d = 2, u_t = B²_(t/2)e₁ | B²_(t/2) is 𝓕_t-measurable, independent of σ(B¹), variance t/2 > 0 | claim true |
| 7.4 Check 1 | F = ‖B_T‖² | as above; 2B^j_T not adapted (correlated with future increments) | true |
| 7.4 Check 2 | d = 2, u_t = B²_(t/2)e₁ | ∫₀^T t/2 dt = T²/4 = E‖u‖²; trace term 0 (u² ≡ 0) | true; weak (N01) |
| 5.1 `mem_divergenceDom_iff` (touched by R01) | signature at head | carries `hgen : gaussianL2 W P = ⊤`; `divergence` is `h.choose` | uniqueness needs generation |
| 7.2 (C02) | same Ω × ℝ instance, d = 1 | B_T and B_T + Z both divergences of 1_[0,T] | value not determined |
| Supplier list line 816 (C01) | §7.4 *Needs:* | cites StochasticCalculus §§5.4, 6.4; list names §1.3, Layer 3, §6.1 only | out of date |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 7.4 | StochasticCalculus §3.2 | yes, "simple-process completion" (main) | yes | Itô integral on any filtration for which B is Brownian; `itoIntegral_isometry` for each coordinate |
| 7.4 | StochasticCalculus §3.3 | yes, "integral process" | yes | continuity and linearity of the integral process; identifies the deterministic Gaussian map of §1.3 with the integral |
| 7.4 | StochasticCalculus §5.4 | yes, "stochastic exponentials" | yes | integral equation of exp(M − M₀ − ½[M]) and L² criteria; [M] = ∫‖h‖² comes from Layer 4, which Layer 5 needs |
| 7.4 | StochasticCalculus §6.4 | yes, "spatial behavior" | yes | `IsBrownianVector`; vector increments independent of the coordinate paths up to time s |

Downstream use: Clark–Ocone at d = 3 for F = αI_T^ε (MathematicalQuantumTheoryDictionary §3.2), 5 clauses: 3-dimensional Brownian motion under arbitrary P → StochasticCalculus §6.4 (Tau Ceti `TauCeti.Probability.IsBrownian` in the consumer's Lean); isonormal W on L²([0,T]; ℝ³) → setup of §7.4 (StochasticCalculus §§3.3, 6.4); F ∈ 𝔻¹,² → §4.2 (the consumer's own route); representation F = E F + ∫ρ·dB → second statement of §7.4, valid without generation; adapted square-integrable ρ → conditional expectation in §7.4 (Jensen: E‖ρ‖² ≤ E‖DF‖²).

Overlap check: read MalliavinSteinAndFourthMoment, OrnsteinUhlenbeckSemigroup, KPZUniversalityClassDictionary and StochasticCalculus (main), and MathematicalQuantumTheoryDictionary (this pull request); I searched every open head for Clark–Ocone and for Skorokhod–Itô identification, and only this roadmap and its consumer match. The d-dimensional Clark–Ocone formula and the identification of Skorokhod and Itô integrals belong to this roadmap. The L¹ Skorokhod and Walsh integrals of space-time white noise belong to KPZUniversalityClassDictionary §§5.2–5.3 (a different object; it cites §5.1 here). The vector Brownian predicate and the Doléans exponential belong to StochasticCalculus (cited). Nothing has two owners. The open #6810 leaves this README unchanged and merges cleanly.

Source independence: changed passages only; 4 passages of §7.4 (statement, route, two Checks), none carrying a source locator, so 0 compared with sources; none of the five cited books is readable. Largest share Nualart 2006, about half of the locators; contents not compared. No layer added, removed or reordered.

Research link: §7.4 is the d-dimensional Clark–Ocone formula (Ocone 1984). MathematicalQuantumTheoryDictionary §3.2 uses it at d = 3, following Bley–Thomas, to prove exponential integrability of the polaron's retarded Coulomb interaction. Layers 4–6 feed the Malliavin–Stein method of Nourdin–Peccati (2012). Rests on the README and the consumer's README.

- Source locators checked against the text: 0. §7.4 carries none, and its derivation from §§1.2, 4.2, 5.1–5.3 and StochasticCalculus §§3.2, 3.3, 5.4, 6.4 was checked step by step (table). The other sampled sections (§§1.2–7.2) lie outside the change.
- Library declarations opened at the pin and the head: `divergence`, `IsDivergence`, `divergenceDom`, `IsIsonormal.mem_divergenceDom_iff`, `divergence_smul_const`, `divergence_elementary`, `gaussianL2` (`Suggested.lean`, Layer 5 and Layer 1).
- Cross-roadmap citations resolved: 4 (StochasticCalculus §§3.2, 3.3, 5.4, 6.4 on main, unchanged since the merge base), plus the consumer's 3 citations of §7.4.
- Dependency check: `depcheck: 119 roadmaps, 542 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Section check: `sections: 0 finding(s) against 2c7145c1eba5`.
- Elaboration of `Suggested.lean` (unchanged by this pull request): exit 0, 45 `sorry` warnings and nothing else beyond the `#check` output; no `set_option`.
- Placement of the addition: at the end of Layer 7, after the last unit (§7.3) and before "Downstream consumers"; 37 insertions, 0 deletions; no existing id renumbered; no list line added; no record line, gap or HTML comment.
- `metadata.toml`: `topic = "math.PR"`, `core = true`; unchanged.
- Filed text: none found.

## Not verifiable

- Nualart 2006, Nourdin–Peccati 2012, Nualart–Nualart 2018, Bogachev 1998, Da Prato 2014: no legal copy found (publishers' paywalls, nothing in the sources cache). The sampled locators of the untouched sections were not checked against the texts.
- Ocone 1984 (Stochastics 12, 161–185): only the bibliographic record was read; the d-dimensional statement in the text was not checked.

Automatic checks set aside as false positives: the section comment "Supplier names used in the README" at the end of `Suggested.lean` has no declaration under it because it introduces the `#check` lines that pin library names, which is an allowed use. My re-run of the checks also counted the three files of the new MathematicalQuantumTheoryDictionary folder as changes outside the folder; that folder is the pull request's own new roadmap.

## Source issues

- none

## Filed text

Filed text: none found.

## For the human reviewers

- Not tested: Nualart 2006 carries about half of the README's locators; neither its text nor its table of contents could be read legally, so wording and arrangement were not compared with it (the added §7.4 cites no source).
