# FIX-PKG-GaussianModelsFromPlanarPricesPartII~2

This round repairs the package (`packages/GaussianModelsFromPlanarPricesPartII/README.md` and `Suggested.lean`) after the review REV-PKG-GaussianModelsFromPlanarPricesPartII of 6e54bc9. The review raised one finding (F01, P2), five small corrections (C01–C05) and three format notes (N01–N03). I checked each against the base design, the open heads of the suppliers, the cached AAC26 files and the pinned Tau Ceti, and found each one right. All are applied. No statement in `Suggested.lean` changed. One unused definition was deleted, and three docstrings were corrected or rewrapped.

## F01 (P2) — applied

Old → new (Summary, first paragraph): "subject to renaming invariance, …" → "subject, on nonnegative filtrations, to renaming invariance, …". *Realisation* headline: "a map … that is renaming invariant, …" → "a map … that, on nonnegative filtrations, is renaming invariant, …". The phrase covers every listed clause, (link) and the prime-defect axioms included.

Evidence. The finding is right. Every layer asks for the clauses on nonnegative filtrations only:
- 5.2 says "Each is asked for nonnegative filtrations only, and Θ is unconstrained on other paths";
- (move), (normal), (add) and (prod) each quantify over nonnegative filtrations;
- (link) in 8.1 uses column systems admissible for "nonnegative filtration on I jumping only at E";
- (prime defect) in 11.2 is PD(nonnegative filtrations, icr_Θ, Δ).

The map whose existence 8.2 proves is the step map of 5.1(b), which is const_0 on every other path. I recomputed the reviewer's instance on I = {0}. The path x jumps from ⊥ to π^I at −1 and to ⊤ at 0. Its quantile is −1 on (0, log 2], so ‖x‖² = log 2 ≈ 0.6931 > 0. The unrestricted chain law would ask rank (Θx)_0 = P(pZ ≥ 0) = 1/2, while const_0 has rank 1 at level 0. So the unrestricted Summary claims more than 8.2 proves. With the restriction, the instance lies outside the clause.

Pattern. I searched the README and `Suggested.lean` for every list of the clauses ("renaming invarian", "chain law", "box sums", "disjoint coordinates"). Only the two Summary sentences lacked the restriction. 8.1 and 11.2 refer to 5.2, which carries it. The Downstream consumers and Scope paragraphs already say "for nonnegative filtrations". The docstrings of `SatisfiesModelClauses` and `IsBinaryModel` already carry the restriction and are unchanged.

## C01 (small correction) — applied

Old → new (11.1 statement; 11.2 route): "by the clauses (i) and (ii) of base 6.2" → "(ii) and (iii)"; "(base 6.2, (i) and (ii))" → "(base 6.2, (ii) and (iii))".

Evidence. In base 6.2, (i) says that 𝒦 is closed, (ii) that every member of 𝒦 is positively homogeneous and (iii) that F ∈ 𝒦. Together, (ii) and (iii) give that F is positively homogeneous. (i) and (ii) alone do not: 𝒦 = ∅ is closed and satisfies (ii) vacuously, whatever F is. Pattern: a search for "(i) and (ii)" and "base 6.2" finds no other place that derives homogeneity.

## C02 (small correction) — applied

Old → new (10.1 locator): "CH/EquivPermRangeChainData.lean (…), PV/LogCard.lean." → "CH/EquivPermRangeChainData.lean (the copy over a set of shifts and the spreading condition). The two facts proved here, spreading at rate 0 and the monotonicity in the rate, are this roadmap's, by the route below."

Evidence. In the worker's extraction of AAC26 PV/LogCard.lean, the declarations at lines 18, 26, 32, 47, 51, 56, 74 and 87 are the entry bound, the infinite-place identity, the logarithmic bound, the log-cardinality, its lower bound, a polynomial bound, a strict log bound and an existence statement. None of them is a copy or a spreading statement. CH/EquivPermRangeChainData.lean defines the copy (line 17), the spreading condition (line 20) and its "every flat above f₀" form (line 24). It proves nothing about rate 0 or about monotonicity. The route of 10.1 was already complete. 10.3 keeps PV/LogCard.lean, where it belongs.

## C03 (small correction) — applied

Old → new: `constFiltration` is deleted from `Suggested.lean`, from the list of restated definitions in the Conventions ("Formal statements") and from the "constant filtrations" phrase of the module docstring. const_c stays in the README as the supplier's notion (ContinuousRankLatticesAndFiltrations 3.2).

Evidence. Its only occurrence was its own declaration. Pattern: I counted the occurrences of every declaration name in the code, with comments stripped. Every remaining definition and structure occurs at least twice. Only the four theorems occur once, as headlines should.

## C04 (small correction) — applied

Old → new (Conventions, "Formal statements"; module docstring): "(the companion file of GaussianModelsFromPlanarPrices records the same for its 5.1 and 9.5)" → dropped. The README sentence now names the grouping of legs at one point as that of SpectralPointsOfPlacedTensors 1.1, as the docstring already did.

Evidence. `packages/GaussianModelsFromPlanarPrices/` holds only `design/`, `reports/`, `sources.toml` and `target.md`, with no `Suggested.lean`. No roadmap of that name is on main. SpectralPointsOfPlacedTensors 1.1 ("Grouping along maps of party types", at its open head) defines the grouped tensor σ_*T. That is the operation that putting several legs at one point needs.

## C05 (small correction) — applied

Old → new (10.2 route): "the sum law (base 8.4(b), 2.3(f))" → "the ordinary-sum law (base 2.3(f)), the values of the equality tensors being those of base 8.4(b)". Base 2.3(f) joins the needs lines of 10.2 and 10.3 and the Layer 10 Dependencies. Step 3 of the 10.3 route names the sum law.

Evidence. Base 2.3(f) is the ordinary-sum bound, val(Σ_i T_i; y) ≤ δ(y)·log Σ_i exp(val(T_i; y)/δ(y)). Base 8.4(b) is Φ_F(Δ_V(M); y, 0, 0) = W(y)·log card M. Pattern: the base contract line for 8.1–8.6 said "used in Layer 4, 6.3 and 7.3". It now also names 8.4(b) in 10.2 and 10.3, which already cited it.

## N01 (format note) — applied

Old → new: the docstrings of `IsLabelIncreasing` and `IsTwoSidedFunctional` now open "RealisationOfMatrixRankFunctionals 1.1" and "RealisationOfMatrixRankFunctionals 7.1" instead of "README 1.1" and "README 7.1". At the open head of that roadmap, 1.1 is "Labellings and label-increasing matrices" and 7.1 is "Two-sided functionals". The rest of each docstring is unchanged and was only rewrapped to 100 columns.

## N02 (format note) — applied

Old → new: 9.1 now says that the soft value's quantity G·log Σ_j exp(x_j/G) is the soft maximum at scale 1/G (Tau Ceti `TauCeti.softMaximum`). The 9.1 needs line and the Layer 9 Dependencies name it and `TauCeti.sup'_le_softMaximum`, and a line under "From Tau Ceti" records both.

Evidence at the pin: `TauCeti/Analysis/SpecialFunctions/Log/SoftMaximum.lean`. Line 51 defines `softMaximum β x = log (Σ_i exp(β·x_i)) / β`, which at β = 1/G is G·log Σ_i exp(x_i/G). Line 219, `sup'_le_softMaximum`, says that for β > 0 the largest coordinate is a lower bound. That is the lower bound used in the route of 9.1(b), and the standing G > 0 of Layer 9 meets its hypothesis. I did not list the upper bound `softMaximum_le_sup'_add_log_card_div` (line 235), because no route here uses it.

## N03 (format note) — applied

Old → new: the needs line of 8.2 and the Layer 8 Dependencies sentence for 8.2 gain 6.2. Step 4 of the 8.2 route takes a step-label enlargement over I out of the product enlargement over (I, ∅) "(6.2)". The first Check of 6.2 (I′ = ∅) is that recovery.

## Supplier citations in the changed text

"base" is GaussianModelsFromPlanarPrices. I read it in its accepted design (`packages/GaussianModelsFromPlanarPrices/design/README.md`), the only text of it there is. The other roadmaps were read at the heads of their open pull requests.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 10.2, 10.3 | base 2.3(f) | yes | yes | ordinary sums of one format, at temperature δ(y); δ = W for flats (base 4.3) |
| 10.2, 10.3 | base 8.4(b) | yes | yes | Φ_F(Δ_V(M); y, 0, 0) = W(y)·log card M, the values of equality tensors |
| 11.1, 11.2 | base 6.2 (ii), (iii) | yes | yes | members positively homogeneous; F ∈ 𝒦 |
| 8.2 | 6.2 (this roadmap) | yes | yes | product enlargement contains step-label enlargements; I′ = ∅ Check |
| Conventions (Formal statements) | SpectralPointsOfPlacedTensors 1.1 | yes | yes | grouped tensor σ_*T along a map of party types |
| 9.1 | Tau Ceti `TauCeti.softMaximum`, `TauCeti.sup'_le_softMaximum` | yes (pin, lines 51, 219) | yes | β = 1/G > 0 |

## Adversarial pass on the changed text

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| Summary, model clauses (F01) | reviewer's x on I = {0} with jumps at −1 and 0; the one-step path F(π_({0})) | ‖x‖² = log 2 = 0.6931, chain law would ask rank 1/2, const_0 gives 1; one-step path: rank (Θx)_0 = 1/2 (5.1, Checks), inside the clause | unrestricted claim false, restricted claim is 5.2/8.2 | applied |
| *Realisation* headline (F01) | same two paths; (link) with ρ empty | as above; (link) left side 0 = icr for ρ empty (8.1) | consistent with 8.1, 8.2 | applied |
| 11.1, 11.2, homogeneity (C01) | ({F}, F) with F homogeneous; 𝒦 = ∅ | (ii)+(iii) give F homogeneous; 𝒦 = ∅ is closed and (ii) holds vacuously, so (i)+(ii) leave F unconstrained | only (ii)+(iii) suffice | applied |
| 10.1, rate 0 (C02) | one-leg tensor with q = 3 letters, W(k) = 1; one-point B | copy value W(k)·log 3 = 1.0986 ≥ 0 = G′(T); one point: copy = T, 0 ≤ 0 | holds | locator only |
| 10.1, monotonicity (C02) | c = log 3, c′ = 0, W(k) = 1; W(k) = 0 | c′·W = 0 ≤ 1.0986 = c·W; both 0 | holds | locator only |
| 10.2 route, sum law (C05) | T₁ = T₂ = Δ_V(2) at two points at distance 1, δ = 1 | val(2Δ) = val(Δ) = log 2 = 0.6931 ≤ log(2e^(log 2)) = log 4 = 1.3863 | holds | applied |
| 10.2 route, 8.4(b) (C05) | Δ_V(2) at two points at distance 1, W = 1 | Φ_F = 1·log 2 = 0.6931, the value of the second Check of 10.2 | consistent | applied |
| 9.1, soft maximum (N02) | x = (0, 0), G = 1; T = (2), ℓ = 2, one term; G = 2 | softMaximum 1 (0, 0) = log 2 = 0.6931 = the Check's G·log 2; one term x = (−1): value −1 = −ν₂(2); 2·log(e^0 + e^0) = 1.3863 = softMaximum (1/2) (0, 0) | identification exact at β = 1/G | applied |
| 9.1(b), lower bound (N02) | x_j = val(t_j) − m_j with val ≥ 0; m = (0, 0) | softMaximum ≥ max_j x_j ≥ max_j(−m_j) = 0, and log 2 ≥ 0 | holds (β = 1/G > 0) | applied |
| 8.2, needs 6.2 (N03) | product enlargement over (I, ∅) | (agree): r″((pr x, pr zero), …) = r(x + zero, …) = r(x, …) | step-label enlargement recovered | applied |
| `Suggested.lean` after C03, N01 | 60 `#check @` types against the 61 recorded before | 60 identical, only `constFiltration` gone | no binder lost, no statement changed | applied |

## Checks run

- `lake env lean packages/GaussianModelsFromPlanarPricesPartII/Suggested.lean` from the content checkout at the pins: four warnings, each "declaration uses `sorry`" (the four theorems, now at lines 618, 636, 669 and 736), and no error, in 2.7 s. No `TauCeti.*` module needed building.
- `#check @name` for all 60 declarations, run in one scratch copy of the file. I compared each elaborated type with the recorded signature list after normalising whitespace. All 60 are identical to the types before this round, and `constFiltration` is the only declaration gone. So no section binder is lost, and each README statement still matches its Lean form, since no statement changed.
- Direction check (the brief's command):

      depcheck: 42 roadmaps, 142 edges, 0 problem(s)

  There is no UPWARD, CYCLE or `moved:` line. The extra edge, 142 against 141, is the citation of SpectralPointsOfPlacedTensors 1.1 in the Conventions (C04). That roadmap is earlier in the merge order.
- Full gate on a scratch copy of the three package files: every check is 0 (set_option, latex, tex, sorry-data, readme-ids-missing, statement-hygiene, imports, layer-ids, target-ids, depcheck, metadata and the rest), except `git=1` ("not a git repository"). That failure comes from the scratch copy, which is not a repository.
- `roadmaps resolve` on the edited README: no cross-roadmap citation and no Lean name found nowhere. I checked the two new Tau Ceti names by hand at the pin (file and lines under N02).
- Sources: no new fetch, and no change to `sources.toml`. C02 was settled on the worker's cached extractions of AAC26 at commit 91ea0fd (PV/LogCard.lean, CH/EquivPermRangeChainData.lean). No text is missing, so no `needs-references.toml` was written.
- `additions.json` stays `{"additions": []}`, and `design/plan.json` is unchanged: there is no gap.
- Gate failures listed in the brief: none.

## Ownership against open pull requests

This round adds no construction. Its new inputs are two base sections already cited elsewhere in the README (2.3(f), 6.2), one internal section (6.2 in 8.2), a Tau Ceti declaration at the pin and a prose pointer to SpectralPointsOfPlacedTensors 1.1. The only shared object is still the binary model with its clauses, which EntropyProfilesAndGaussianModelsPartII 3.1 also states. The Scope section records it, and this round leaves it unchanged.

## For the maintainer

- No id, section number or name that another roadmap could cite changed, apart from the deletion of `constFiltration`, which no statement used. Its fully qualified name was this roadmap's own, and no roadmap cites it.
- The opening overview grew by six words (F01).
- No passage of the review was suspicious.
