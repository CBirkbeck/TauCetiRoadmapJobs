# Review of SherringtonKirkpatrickModel (pull request #6866 at afc6d00)
**Verdict:** accepted

**Summary.** Accepted: the small correction of the previous review is repaired in the pull request's description, and the 24 changed lines introduce no defect. The extension of the rate `K/N` in 2.5 to every law of the field, by truncation of the field, is sound, and the reworded Check of 8.2 and the added standing assumptions (`N ≥ 1`, `E|h| < ∞` in the Checks of 1.1, the dependence of `K` on `δ` in 2.6) are correct. There are no findings, no small corrections and no format notes. The two books that carry the locators are paywalled, and two outside Lean repositories are named: both are left to the human reviewers.

## Previous findings

The previous report had no finding (R); its one small correction is accounted for here.

- C01 — repaired: the description now reads "Their theorems hold for all random measures; the model enters only in 3.1 and 3.4 … and Layer 4 uses the Gaussian integration by parts of 1.2", and names or4nge19/SpinGlass.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 2.5, second item: rate `K/N` for every `κ` | `β = 0`, `t = 1/4` in 2.3; general `β < 1/2`, `t = (1 − 4β²)/4` | 2.3 gives `ν((R − q)²) ≤ 4√2/((1 − 4β²)^(3/2) N)`, no dependence on `κ`; at `β = 0`: `5.66/N` against the exact `(1 − q²)/N ≤ 1/N` | holds; `K` depends on `n`, `β` only | none |
| 2.5, route: `rsOverlap` under truncation | `β = 0.4`, `κ = (1 − M⁻²) δ_{0.5} + M⁻² δ_M`, truncated below `M`; `M = 2, 5, 20, 100` | truncated `q_M = 0.17277, 0.21605, 0.22359, 0.22407`; untruncated `0.40493, 0.25663, 0.22613, 0.22417`; limit `0.22409` (the Check of 2.1) | `q_M → q`; uniqueness for `β ≤ 1`, every `κ`, is 2.1 | none |
| 2.5, route: Gibbs averages as `M → ∞` | fixed `N`, `h_i^M = h_i 1{|h_i| ≤ M}` | `h^M = h` once `M ≥ max_i |h_i|`; `(R − q_M)² ≤ 4`; the average is a continuous function of `(H, h)` bounded by `4` | bounded convergence applies; no moment of `κ` used | none |
| 2.5, `*Needs:*` and Layer 2 Dependencies | the route's inputs | 1.1 (symmetry), 2.1 (uniqueness), 2.3 (rate); both lines list `1.1, 2.1, 2.3`; 2.1 needs no section, so no cycle | consistent | none |
| Conventions, `N ≥ 1`, against `replicaMean_exp_overlap_sub_sq_le` (stated for every `N`) | `N = 0` | left side `ν(exp(0)) = 1`, right side `(1 − 2t − 4β²)^(−1/2) ≥ 1` | the Lean statement, wider than the convention, is still true | none |
| 1.1 Checks, `E|h| < ∞` | `N = 1`, `κ` Cauchy | `log cosh h ≥ |h| − log 2`, so `E log cosh h = ∞` and `F_1` is not defined | the added assumption is needed | none |
| 2.6, `K` depends on `δ` | `δ → 0` in the second item | bound on the maximum over `N` sites from `2k`-th moments: `(N · K_k/N^k)^(1/2k) = K N^(−1/2 + 1/2k)`, so `k ≥ 1/(2δ)` and `K` grows with `1/δ` | dependence correctly declared | none |
| 8.2, first Check | `β_l = 0` for `l ≠ 1`; identity with `n` replicas, constant `c` off the diagonal | `R_{l,l} = 1`, `R_{l,l'} → c = E tanh²(h + β_1 z)`; `c^p Ef = (1/n) c^p Ef + ((n − 1)/n) c^p Ef` | true; "for `l ≠ l'`" was needed, the diagonal being `1 ≠ c` | none |

The rows for the statements the change does not touch stand as in the previous review, of `44cf869`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 (Checks label touched; the citation unchanged) | QuantumOptimization §1.1 | on main | yes | "Quadratic functions of bits and of spins" |
| 1.1 (Checks label touched; the citation unchanged) | SimulatedAnnealing §3.1 | on main | yes | "Gibbs measures" |

The `*Needs:*` line the change touches (2.5) cites this roadmap's own §1.1, §2.1 and §2.3 only.

- Source locators checked against the text: 0 (the changed passages cite T only, which could not be read).
- Library declarations opened at the pin: none new; the change names no declaration.
- Cross-roadmap citations resolved: 2, on main.
- Dependency check: `depcheck: 55 roadmaps, 186 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Section check: `sections: 0 finding(s)`.
- Automatic checks: all passed at this head. Elaboration of `Suggested.lean` (unchanged since `df6effd`): `sorry` the only warning (22).
- No file changed outside the folder. The pull request's title and description were read against this head: no sentence contradicted, no change left unstated.

Overlap check: read CurieWeissModel, HopfieldModelThermodynamics, ConstructiveFieldTheoryPhi4, GaussianComparisonInequalities, ExchangeablePartitions; nothing shared (as in the previous review; the change adds no object, and no open pull request changes this roadmap or drops an id it cites).

Source independence: changed passages only: the 5 changed passages are the roadmap's own conventions, a route the README says is proved here, and a Check; none could be compared with T, which is paywalled; largest share P, 47 of 71 locators; contents of P and of T not compared: neither book nor its table of contents could be read. No layer was added, removed or reordered.

Research link: Layers 3–5 are Panchenko's ultrametricity theorem (2013), Layers 6–7 Guerra's bound and Panchenko's proof of the Parisi formula for mixed `p`-spin models, Layer 2 Talagrand's high-temperature theory (2011); from the README's references and from arXiv:1112.1003 and arXiv:1211.1094, which I read.

Scope: mainstream mathematics — Panchenko, The Sherrington–Kirkpatrick Model, Springer Monographs in Mathematics, Springer, 2013; Talagrand, Mean Field Models for Spin Glasses, Springer, 2011; ultrametricity also in Annals of Mathematics 177 (2013), 383–393. Venues verified from the Crossref records of the three DOIs.

## Not verifiable

- Every locator into P (Panchenko's book) and T (Talagrand's volume I): both are paywalled Springer books and no legal copy was found. In the changed passages this covers the sampled targets 2.5 (T, Proposition 1.4.14 and Theorem 1.4.15) and 2.6 (T, Theorems 1.7.1, 1.7.7, 1.7.11 and Corollary 1.7.8); whether T states Theorem 1.4.15 for a random field was not checked, only that the statement for every `κ` follows by the route given.
- The remark in 5.5 that the step at (P, (2.116)) fails when two overlaps are equal, and the formula for `C²` in 2.7 (T, (1.262)): as in the previous reviews.

## Source issues

- none

## For the human reviewers

- Licence: the README section "Related formal work" names the repository `anhhuyalex/LML` (Apache-2.0 by its licence file), owned by the pull request's author, as "a source of code". An earlier review checked that the files it names exist; `Suggested.lean` was not compared with it.
- Licence: the same section names `or4nge19/SpinGlass` (Apache 2.0 by its licence file) for the finite-`N` bound of 6.6. The two theorems named exist there; `Suggested.lean` is unchanged by this revision.
- Not tested: P has 47 of the 71 locators and T the rest; both books are paywalled, so wording and arrangement were compared only with open papers of Panchenko, not with the books.
