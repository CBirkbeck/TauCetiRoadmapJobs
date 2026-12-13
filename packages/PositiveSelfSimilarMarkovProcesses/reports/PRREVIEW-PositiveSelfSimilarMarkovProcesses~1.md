# Review of PositiveSelfSimilarMarkovProcesses (pull request #5684 at 38a0106)

**Verdict:** accepted

**Summary.** Accepted: no statement of the README or of `Suggested.lean` was found false, vacuous or unsupported. The separation theorem, the clock calculus, the time-change theorem, the trichotomy, the correspondence and the four applications were each recomputed on degenerate instances (zero path, zero driver, pure drift, pure killing, infinite clock) and agree with every Check. There are two small corrections and two format notes, none blocking. Five of the eleven cited texts could not be read (Lamperti, Kyprianou, Volkonskii, Blumenthal–Getoor, the Rivero notes); this and the status of two hosts are left to the human reviewers.

## C01 — The continuity theorem of [GH] is Theorem 3.4 in the version the reference entry points to, not Theorem 3.5

A reader who follows the [GH] entry opens arXiv v1 (the entry's first link and the source of the locator "Proposition 3.3(5), pp. 16–17") and finds no Theorem 3.5 on continuity there: in v1 the continuity of the time change is Theorem 3.4 (p. 17), and "3.5" is a remark. The route paragraph of §6.3 (line 590) cites "[GH, Theorem 3.5]", which is the journal numbering mentioned only in the second half of the entry. Writing "[GH, journal version, Theorem 3.5; Theorem 3.4 in v1]" in §6.3 would make the citation findable in either text.

## C02 — "The prototype" in the SkorokhodSpace contract refers to nothing the README names

In the supplier contracts (line 695), "The prototype specializes the shift of §1.5 to real paths via `Cadlag.ofFun`" has no referent: the README defines no prototype. What is meant is the definition `shift` of `Suggested.lean`. Saying so ("`shift` in Suggested.lean specializes …") is enough.

## N01 — The mathematics is written with TeX delimiters throughout

The README uses `$…$` and `$$…$$` in every section, from the first line of the Summary on, with TeX-only commands such as `\mathcal`, `\int` and `\mathbf1` in over a hundred places. The house style is Unicode in prose with ASCII in code spans, and indented code blocks for displays; the page otherwise renders raw TeX on the project site.

## N02 — The module docstring of `Suggested.lean` pins a commit hash

"at roadmap revision fda68af93" (line 23) will not mean anything to a later reader; "the triplet of `TauCeti.LevyTriplet` at the pin" says the same without a revision.

## Questions for the author

- [R] could not be opened. The entry places Theorems 2.1, 2.4 and 3.1 on pp. 7–9 and the proof of Theorem 2.4, with equations (3.13)–(3.15), on pp. 10–11, that is, after Theorem 3.1 and with section-3 equation numbers. Is that the numbering of the notes?
- §1.2 says the classical treatments [L, §§2–3] and [K, §13.3.1] "use path regularity" at the step the separation theorem supplies. Neither text could be read here. Is the hypothesis meant quasi-left continuity (Kyprianou's standard-process assumption), and at which numbered statement does each use it?

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 1.1 lifetime, `entrance_le`, regular ⇔ ζ | path 1−t on [0,1), then 1; zero path; e^{−s} | σ_n = 1−1/(n+1), X_{σ_n} = 1/(n+1), η = 1, not regular; zero path η = 0 regular; e^{−s}: η = ∞ regular | agrees with Check | none |
| 1.2 `regular_ae` | a = 0, a < 0; x = 0; path with left zero then jump | P_x(Z>ε) ≤ P_1(Z>(n+1)ε) → 0 from restart at σ_n and Z∘S = cZ; x = 0 gives η = 0 | true for all real a | none |
| 2.1 `inverse_spec`, `inverse_clock`, `substitution` | w = 2·1_{[0,3)}, b = −1; zero path | L = 3/2, U(3/2) = ∞ (non-strict inverse 3); both sides of substitution ∫₀³ f(s)/2 ds; zero path L = 0 | agrees with Check | none |
| 2.2 `raw_cadlag_iff`, `change_spec`, `change_left_limit` | e^{−s} with unit plateaus on [n, n+2^{−n}), b = 1; b < 0 with η = ∞ | L ≤ 2 finite, no limit at ∞, raw not càdlàg; b < 0, η = ∞, L < ∞ forces no finite limit | iff holds both ways | none |
| 2.3 `clocks_add`, scaling, `inverse_restart` | w = e^{−s}, b = 1, c = −1; w = 2·1_{[0,3)}, b = −1, c = 1 | F₁w = (1−t)₊, L₁ = 1; F₋₁F₁w: U = 1−e^{−t}, value e^{−t} = w; second: back to 2·1_{[0,3)}; C_b(S w,u) = d^{a+b}C_b(w,u d^{−a}) | true | none |
| 3.1 `lift_stopping` | T(Y) = ∞; T(Y) ≥ L finite | {S<s} = {T(Y) < C_b(X,s)} by left continuity of C; S = ∞ iff T(Y) ≥ L in both cases | consistent | none |
| 3.2 `change_absorbed`, `raw_restart` | x = 0; T(Y) = L < ∞ | x = 0: both sides 0 or zero path; at T(Y) = L shifted output is zero path = law from state 0; (∞).toNNReal = 0 would give w(0) = x | agrees with Check | none |
| 4.1 `geometric_family` | ξ = 0, k > 0; k = 0; x = 0 | path x until e; rate-0 exponential measure has mass 0 (density 0), δ_∞ used instead; scale 0 c multiplies by c | true | none |
| 4.2 `perpetual_criterion` | ξ = 0; ξ_s = −s; band count | I = ∞, no drift; I = 1/a, drift; counted times within L of each other since band width 1 < 2, so E occupation ≤ L/p | true; BY Thm 1 | none |
| 4.3 `forward`, `terminal_value` | ξ_s = −s, k = 0; ξ = 0, k = 0; ξ = 0, k > 0; x = 0 | X = (x^a − at)₊^{1/a}, ζ = x^a/a, left limit 0; ζ = ∞; P(ζ>t) = exp(−kt/x^a), left limit x > 0 | table and Checks agree | none |
| 5.1 `log_restart` | u = 0; scaling S_{a,c} | R₋ₐ(S_{a,c}w,t) = c·R₋ₐ(w,t): time factor c^{−(a−a)} = 1; ν₀ = δ₀ since Y₀ = 1, E > 0 | true | none |
| 5.2 `recover_log` | constant size killed at rate k/x^a | E = x^{−a}ζ ~ Exp(k); ν_u = e^{−ku}δ₀; p multiplicative, p(0) = 1, right-continuous ⇒ e^{−ku} | unique (Q,k) | none |
| 5.3 `reciprocal_law`, `correspondence` | zero driver; (Q,k) ≠ (Q′,k′) | F₋ₐ of constant-until-ζ path is x until E; different pairs give different ν_u, so ∃! holds; x = 0 by absorption | true | none |
| 6.1 `change_power` | a = 3/2, b = 1/2, constant size 4; x = 0 | weight 4^{−1} = 1/4 per unit; raw(b−a)(F_a Z) = raw b Z by additivity; zero path both sides 0; BCK (21) is this identity | agrees with Check and BCK | none |
| 6.2 `occupation` | r = a; r = 0; ξ_s = −s, x = a = 1, r = 2; zero driver k = 0 | E ζ; E e = 1/k (∞ at k = 0); ∫₀¹(1−t)dt = 1/2 = −1/Ψ(2), Ψ(2) = −2; ∞ = ∞ | true; BBCK 3.4(i) with q = r, α = −a | none |
| 6.3 `change_limit`, `change_limit_jump` | b = 1, w = e^{−s}, w_n spiking at n; b = −1, plateau n^{−2} on [1,1+1/n) | all terminal clocks 1, F w_n jumps to 1 at 1−e^{−n} where F w = e^{−n}; changed lifetimes 1+n, sup distance n^{−2} | both Checks true; tail bound forces b > 0 when L < ∞ | none |
| 6.4 `stopped_generator` | g = z e^{−z²}, Brownian driver; ξ = 0, k > 0; ξ_s = −s, a = 1, k = 0 | g″(0) = 0, f′(1) = 1, f″(1) = −1; both sides −g(log x)(1−e^{−λt}), λ = k x^{−a}; both sides g(log(1−s)) − g(0) | true; truncation matches the pin | none |
| C01 [GH] numbering | v1 text | Proposition 3.3 item 5 on pp. 16–17 (GH lines 733–791); continuity theorem numbered 3.4 (GH line 793) | locator in §3.2 right, in §6.3 journal-only | C01 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | SkorokhodSpace §§1.4–1.5 | yes | yes | joint evaluation, generation by a dense set of times, shift measurable |
| 1.1 | StochasticCalculus §0.4 | yes | yes | entry into an open set; the complete-basis debut route there concerns exits, not used here |
| 2.1 | StochasticCalculus §7.1 | yes | yes | strict inverse and substitution; a one-point space is a usual basis |
| 2.2 | SkorokhodSpace §1.2 | yes | yes | Polishness for complete separable E |
| 2.2 | SkorokhodSpace §1.4 | yes | yes | evaluations Borel, dense-coordinate generation |
| 3.1 | StochasticCalculus §0.4 | yes | yes | stopped σ-algebras, evaluation on {τ<∞} |
| 4.1 | SkorokhodSpace §1.4 | yes | yes | separating π-system of coordinates |
| 4.2 | LevyProcesses §5.1 | yes | yes | every path right-continuous, increments independent of F_s, τ < ∞ a.s.; README applies it at S∧n |
| 4.2 | SkorokhodSpace §1.4 | yes | yes | |
| 5.2 | SkorokhodSpace §4.4 | yes | yes | existence and uniqueness of the Lévy law on D from an infinitely divisible time-one law |
| 6.3 | SkorokhodSpace §§1.1–1.2 | yes | yes | convergence criterion with sup_t and sup_{t≤T}; `Matches` restates it |
| 6.4 | LevyProcesses §5.2 | yes | yes | uniform generator limit on Schwartz functions, same truncation |
| 6.4 | StochasticCalculus §0.4 | yes | yes | exit from [l,r] is entry into the open complement |
| 6.4 | StochasticCalculus §2.3 | yes | yes | bounded-time sampling of a right-continuous martingale |

- Source locators checked against the text: 9 in 6 sources (BY Theorem 1 and p. 191; GH v1 Proposition 3.3(5); BCK §2.6 (20)–(21) and index p. 2; BBCK §2.1 (3)–(4) and Lemma 3.4(i); KSV §2 (2.3)–(2.4); VA Theorems 2.1–2.2), all correct.
- Library declarations opened at the pin: 20, among them `TauCeti.Cadlag` and `Cadlag.ofFun` (Probability/Process/SkorokhodSpace/Basic.lean:42, 90, junk value at 98), `IsLevyProcess` (Probability/LevyProcesses/Basic.lean:65, probability measure at 73), `LevyTriplet.exponent` with truncation 1_{|x|≤1} (Probability/InfinitelyDivisible/Exponent.lean:65–68, 176), `HasLevyTriplet` (same file, 208), Mathlib `IsCadlag` (Topology/Order/Cadlag.lean:234), `Filtration.rightCont` (Probability/Process/Filtration.lean:271).
- Cross-roadmap citations resolved: 14 on main, all present and stating what is used; no Lean name of the README is undeclared.
- Elaboration: `Suggested.lean` elaborates with `sorry` as its only warning; no `set_option`, no sorried data (30 definitions with bodies, 32 theorems).
- One-tactic probe (`rfl`, `infer_instance`, `simp`) on all 32 theorems: none closes.
- Section binders: the eight theorems under `include hQ` keep `IsLevyProcess (fun t z => z t) Q` in their elaborated types; nothing dropped.
- Automatic checks: only the two TeX-form checks failed (N01); dependency check output `depcheck: 35 roadmaps, 146 edges, 0 problem(s)`; no change outside the folder.
- Pull request text: 17 sections, 32 theorems and 30 other declarations, three suppliers on the base, no supplier file changed: all agree with the head.

Downstream use: Lamperti correspondence (`correspondence`, from the Summary), 6 clauses: càdlàg carrier → `TauCeti.Cadlag`; absorbed strong Markov family → §1.1 `Absorbed`; scaling at power a → §1.2 `Scales`; Lévy law on D → `TauCeti.IsLevyProcess`; independent killing → §4.1 `killLaw`; clock transform → §2.2 `change`.
Downstream use: change of power between peeling and height time, BCK (21) (from the Summary and the Check of 6.1), 4 clauses: common driver → §4.1 `geom`; the two processes → §4.3 `lamperti`/`change`; clock ∫ ds/X → §2.1 `clock (-1)`; identity → §6.1 `change_power` with §2.1 `inverse_clock`. A scratch statement of the implicit form at a = 3/2, b = 1/2 elaborated with no further hypothesis.
Downstream use: stopped generator (`stopped_generator`), 5 clauses: triplet → `TauCeti.HasLevyTriplet`; Schwartz test → Mathlib `SchwartzMap`; exit time → §6.4 `exitTime`; operator → `interiorGenerator` (LevyProcesses §5.2 formula); law → §4.3 `lamperti`.

Overlap check: read StableSupremumLadder, SpectrallyPositiveLevyProcesses, StableHeightProcess, LevyProcesses, BranchingRandomWalks (open); nothing shared. SpectrallyPositiveLevyProcesses owns splitting of a Lévy path at an exponential time, not killing of a multiplicative path; SkorokhodSpace §3.3 owns composition with finite clocks only. No roadmap on main or open states a self-similar Markov process, a power clock or Lamperti's representation.

Source independence: 11 passages compared with 6 sources, none shared; largest share L, 3 of 16 locators, not readable; contents compared with BY and KSV: independent; contents of L and K not compared.

Research link: The correspondence is Lamperti (1972); the change of power is the relation between peeling and height time in Bertoin–Curien–Kortchemski (v2, §2.6), the occupation formula is Bertoin–Budd–Curien–Kortchemski Lemma 3.4(i), the generator is Kim–Song–Vondraček (2.4). Rests on the README's references and the texts read.

## Not verifiable

- [L] Lamperti 1972 (§§2–3, Theorem 4.1, (5.5), (6.5)): Springer page is paywalled; no open copy.
- [K] Kyprianou 2014 (§13.3.1, Theorem 13.1(ii)): Springer chapter is paywalled.
- [V] Volkonskii 1958 (Theorem 2 and corollary, p. 311): the SIAM page refused access.
- [BG] Blumenthal–Getoor 1968 (Lemma V.2.2, Exercise V.2.11): no legal copy found; the link is a Google Books record.
- [R] Rivero's Kyoto notes (Theorem 2.4, (3.13)–(3.15)): the host is a department file store, not an author's page, so it was not read.
- [GH] journal version (Remark 3.4, Theorem 3.5): the journal's host could not be read; only arXiv v1 was.
- The sentence of §3.2 that the bounded-speed corollary in [V] assumes an infinite total clock, and the sentence of §1.2 on what [L] and [K] assume.

## Source issues

- **Error** in KSV at §2.1, trichotomy item (1), p. 6 (arXiv v3): the source says an infinite lifetime from every start comes with the driver having upper limit +∞; it should be that the driver does not drift to −∞, since the zero driver gives a constant process with infinite lifetime; affects a stated result.

## For the human reviewers

- **Not tested.** [L] carries the largest share of the locators (3 of 16) and could not be read; wording and arrangement were not compared with it, nor with [K] §13.3.
- **Licence.** [R] is unpublished lecture notes (Rivero, written up by K. Noba) linked from a Kyoto University department file path (README line 724); the host could not be classified as an author's page.
- **Licence.** [BG] is linked through a Google Books record (README line 729); no open text of the 1968 book was found.
