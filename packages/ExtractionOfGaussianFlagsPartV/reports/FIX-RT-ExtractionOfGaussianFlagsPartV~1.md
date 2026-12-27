# FIX-RT-ExtractionOfGaussianFlagsPartV~1

Neither review raises a finding (no R or F items): both accept the roadmap. Review a lists two small corrections (C01, C02) and four format notes (N01–N04); review b lists two small corrections (C01, C02) and two format notes (N01, N02). All were checked against the formal library at commit 25d68c0 (the cached files of `lean/OAI/NumberTheory/EllipticRank/XTR`), the sibling roadmaps and Cha06. Every one is applied except b/N01. That note's own condition does not hold yet, so its section below is headed "disputed". The overlapping items a/N01 and b/C01 are settled once.

## RT-ExtractionOfGaussianFlagsPartV~1b/N01 (note) — disputed

The note asks to write the HyperfiniteLengthCategories ids with section signs *when those five roadmaps are in the content repository (on main or as open pull requests)*. That condition does not hold. The worker's citation scan of this README reports, for each of HyperfiniteLengthCategories and its Parts II, III, IV and VI, "no roadmap … on main or in an open pull request", and the list of open roadmap pull requests given to this job names none of them. These five suppliers exist only as accepted board designs. The section check cannot resolve a signed citation of a roadmap it cannot find, so signing the ids now would turn 0 findings into UNRESOLVED lines. The bare form stays, as the Conventions explain (README, "Citations of the family's suppliers"). The note applies once those roadmaps reach the content repository. Nothing changed.

## Small corrections and format notes applied

- **a/C01 (rank distance has no library declaration `rd`).** Verified: LB/Projector.lean declares `gap` (= a.leak b + b.leak a) in `namespace Cut`, with gap_nonneg, gap_inf, gap_sup and gap_wall (OAI26lib, Lab/Projector.lean lines 107–124). `rd` does not occur in that file. Changes: the 3.12 locator "LB/Projector.lean (the declaration of rd)" → "(Cut.gap, Cut.gap_nonneg, Cut.gap_inf, Cut.gap_sup, Cut.gap_wall)"; in 3.22, "and the declaration of rd" → "Cut.gap"; and a new row in the table "One word, one object": "the rank distance leak(a, b) + leak(b, a) of dim (3.12) | rd | gap".
- **a/N01, b/C01 (namespaces).** Verified the `namespace` lines of all 41 cached files: Dither files open XTR.Dither; Lab files and Lookup/Activate.lean open XTR.Lab; Lookup/Local.lean and the first block of Lookup/Rep.lean (echo, echo_off, echo_at) open XTR.Local; the other Lookup files open XTR.Lookup. The structure Lab of Lab/Base.lean and Rep.lean's declarations from Patch to scripts sit directly under XTR, and Taylor.lean opens OAI.NumberTheory.RankCircuits.Normal. The Conventions sentence "relative to the namespace OAI.NumberTheory.RankCircuits.XTR (Taylor.lean: …Normal)" now gives that list, under "relative to the namespace in which their file declares them".
- **b/C02 (prof(X, 0) = 0 is no library declaration).** Verified: DI/Corner.lean has `jump` (the increment), `final_rank` (through X m = dim X) and `fan_last`, and no statement about `through X 0`; Dither/Rank.lean has none either. The filed §6(a) lacks the clause. Changes: the exceptions in the Conventions now include "the clause prof(X, 0) = 0 of 2.6(a)" in both of their sentences; the 2.6 Status reads "T1; the clause prof(X, 0) = 0 of (a) written here"; and the 2.6 locator now also names jump, final_rank and fan_last, the declarations behind (a). The clause itself is true: fill(0) = ⊤, so D(X, ⊤) = 0.
- **a/C02 (the RandomMatrices unit at the generality of its route).** Verified. Write vⱼ = E[ξⱼ² | Fⱼ₋₁] and let σⱼ ≥ 0 be arbitrary constants. The second-order terms of step j then differ by ½E[hⱼ″(Sⱼ₋₁)(vⱼ − σⱼ²)], at most (α/2)E|vⱼ − σⱼ²| in absolute value, and every other step of the route is unchanged. The unit `additions/martingale-difference-replacement.md` now states, for square-integrable martingale differences and any constants σⱼ ≥ 0: |Eφ(S) − Eφ(sZ)| ≤ (α/2)Σⱼ E|vⱼ − σⱼ²| + Σⱼ E min(αξⱼ², κ|ξⱼ|³/6) + Σⱼ E min(ασⱼ²Z², κσⱼ³|Z|³/6). It then keeps the filed constant-variance statement and its third-moment corollary as the case vⱼ = σⱼ², word for word in substance. The route records the second-order difference, and a new Check shows the first sum is needed. The title changed from "… of constant conditional variance" to "Replacement for martingale differences against Gaussians" (`additions.json` follows; slug, supplier, layer and id 2.7 unchanged). The README's descriptions of the unit follow: the 4.24 Comparison, Scope and ownership, and the RandomMatrices contract. The Chatterjee comparison now says "of constant conditional variances σ_j² as in RandomMatrices §2.7". It adds that for other conditional variances, Cha06's second-moment term ½·E|E[ξ_j² | ξ_1, …, ξ_(j−1)] − σ_j²|·sup|φ″| is at most the j-th term of the first sum, by conditional Jensen (Cha06 Theorem 1.1, Cha06 lines 56–67: B_i conditions on X_1, …, X_(i−1)).
- **a/N02 (needs items not named in their routes).** The 1.1 route now says the network of ControlledPermutationNetworks §5.3 is "built by the halving of ControlledPermutationNetworks §5.1". That is §5.3's own route (it needs §§5.1 and 5.2, open head 43db53a). The 1.3 route now says "for |I| ≥ 1, ControlledPermutationNetworks §7.4 states this fixed sequence, of length (2|I| − 1)(m + 1)(2m + 1) ≤ L before padding". §7.4 is the fixed sequence on D ∪ I for |I| ≥ 1, by §7.3 for the same addresses. The 3.12 route says that clause (iii) of ExtractionOfGaussianFlagsPartIV §0.21 gets modularity "there by ContinuousRankLatticesAndFiltrationsPartIII §3.2 and ContinuousRankLatticesAndFiltrationsPartIII §3.1(a), read by HyperfiniteLengthCategoriesPartIII §0.21 for the strictly increasing valuation of the quotient". This matches the route of §0.21 at head 82f4fb3, which needs those two sections.
- **a/N03 (one function, two Lean names).** Verified at the open head 33b19a5 of ExtractionOfGaussianFlags: `gaussOwe σ a = ∫ max (σ * x + a) 0 ∂gaussianReal 0 1` (the body of `owe`) and `gaussTail σ a = √(∫ max (σ * x + a) 0 ^ 2 ∂gaussianReal 0 1)`. So `hingeSq s x = gaussTail s x ^ 2`, the integral being nonnegative. The docstrings of `owe` and `hingeSq` now name `gaussOwe` and "the square of `gaussTail`" in the Lean file of that roadmap. No binder or statement changed.
- **a/N04.** Scope and ownership: "is a section of RandomMatrices written with this roadmap" → "is a section of RandomMatrices".
- **b/N02 (direct uses missing from needs lines).** Verified each use in the statements: 3.18 uses whole rays and tame whole curves (3.14) and builds a calibrated system (3.13); 3.20 uses opposed beams (3.13) in its route; 3.21 uses high(R, k) (3.15) and wholeness (3.14); and 3.22 uses whole rays (3.14). The *Needs:* lines and the Dependencies bullets now read: 3.18 §§3.12, 3.13, 3.14, 3.15 and 3.16; 3.20 adds 3.13; 3.21 adds 3.14 and 3.15; and 3.22 adds 3.14. All are earlier sections of the same layer, so no cycle is possible, and the section check confirms 0 findings.

## Adversarial pass (new and changed statements)

| statement | instances tried | values on each side | result | change |
| --- | --- | --- | --- | --- |
| RandomMatrices §2.7 (added unit), general inequality | n = 1, ξ₁ Rademacher, σ₁ = 0, φ = x² (α = 2, κ = 0) | left \|E ξ₁² − 0\| = 1; right (2/2)·E\|1 − 0\| + E min(2ξ², 0) + 0 = 1 | holds with equality; without the first sum 1 ≤ 0 fails | first sum kept; this instance added as a Check |
| same | φ = x², general vⱼ | left \|Σⱼ E(vⱼ − σⱼ²)\|; right Σⱼ E\|vⱼ − σⱼ²\| (κ = 0 kills the remainders) | holds (triangle inequality) | none |
| same, Taylor remainder | h with \|h″\| ≤ α, h″ κ-Lipschitz | \|R\| ≤ ∫₀^\|y\| 2α(\|y\| − t)dt = αy²; \|R\| ≤ ∫₀^\|y\| κt(\|y\| − t)dt = κ\|y\|³/6 | min(αy², κ\|y\|³/6) as stated | none |
| same, first-order terms | hⱼ′ of linear growth, Sⱼ₋₁, ξⱼ ∈ L² | E[hⱼ′(Sⱼ₋₁)ξⱼ] = E[hⱼ′(Sⱼ₋₁)·E[ξⱼ \| Fⱼ₋₁]] = 0; E[hⱼ′(Sⱼ₋₁)σⱼZⱼ] = 0 by independence | vanish; integrability from square-integrability | none |
| same, constant-variance case (filed) | vⱼ = σⱼ²; ξ₁ = σ₁Z′; Rademacher with cos | first sum 0; left 0; \|cos 1 − e^(−1/2)\| = 0.0662 ≤ 1/6 + 1.59577/6 = 0.4326 | holds, as filed | none |
| 4.24 Comparison, Cha06 clause | constant variances; general vⱼ | A_j = E\|E[ξ_j \| ξ_<j]\| = 0 by the tower property; B_j = E\|E[vⱼ − σⱼ² \| ξ_<j]\| ≤ E\|vⱼ − σⱼ²\|; L₂ = sup\|φ″\| ≤ α | ½B_jL₂ ≤ (α/2)E\|vⱼ − σⱼ²\| | sentence as written |
| Conventions, namespaces | 41 cached files | namespace lines as listed above; e.g. Cut.gap at XTR.Lab.Cut.gap, Stable.rank at XTR.Dither.Stable.rank, small_menu at XTR.Local.small_menu, Scripts at XTR.Scripts, taylor at …RankCircuits.Normal.taylor | sentence agrees with every file | sentence replaced |
| 2.6(a), clause prof(X, 0) = 0 | dim V = 1, m = 2, X = second row | prof(X, 0) = D(X, ⊤) = dim X − dim X = 0 | true; no library declaration | attributed "written here" |
| 1.3 route, §7.4 clause | \|I\| = 1, m = 1; \|I\| = 0 | (2 − 1)·2·3 = 6 ≤ hlength(1, 1) = 4·1·2·3 = 24; at \|I\| = 0 the clause does not apply (§7.4 needs \|I\| ≥ 1), and the route treats that case apart | true | clause scoped to \|I\| ≥ 1 |
| 3.12 route, modularity clause | the quotient of EGF-IV §0.21 | §0.21(iii) shows v̄ strictly increasing, then CRLF-III §3.2 (with §3.1(a)) in Λ/N | matches the cited route | none |

Nothing else changed: no theorem of the README and no Lean binder. The Checks that use the changed unit were recomputed (the four above); no Check of the README uses its general form.

## Supplier citations added or changed

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | ControlledPermutationNetworks §5.1 | open head 43db53a | yes | halving of a permutation of Y × 𝔽₂, by Hall's theorem; §5.3 needs it |
| 1.3 | ControlledPermutationNetworks §7.4 | open head 43db53a | yes | fixed sequence on D ∪ I, \|I\| ≥ 1, length (2\|I\| − 1)(m + 1)(2m + 1) |
| 3.12 | ContinuousRankLatticesAndFiltrationsPartIII §3.1 | open head 941929c | yes | (a): a ≤ b and val(b) ≤ val(a) give a = b |
| 3.12 | ContinuousRankLatticesAndFiltrationsPartIII §3.2 | open head 941929c | yes | a positive valuation makes the lattice modular |
| 3.12 | HyperfiniteLengthCategoriesPartIII 0.21 | accepted board design | yes | the laws of CRLF-III read with values in an ordered group (already on the needs line) |
| 3.18, 3.20, 3.21, 3.22 | §§3.13, 3.14, 3.15 (own) | this README | yes | earlier sections of Layer 3 |
| RandomMatrices §2.7 (unit) | RandomMatrices §0.1 | main | yes | product extensions |
| RandomMatrices §2.7 (unit) | RandomMatrices §2.5 | main | yes | the replacement for independent coordinates (compared) |
| RandomMatrices §2.7 (unit) | MartingaleCentralLimitTheorem §1.1 | main | yes | martingale difference arrays |
| 4.24 | RandomMatrices §2.7 | the unit of this package | yes | comparison only, as before |

## Checks

- `lake env lean packages/ExtractionOfGaussianFlagsPartV/Suggested.lean` (from the content checkout): exit 0, six warnings "declaration uses `sorry`" (lines 80, 125, 137, 165, 172, 178), no error. Only two docstrings changed; every binder and statement is the same as in the elaborated signatures the worker supplied. No new declaration was added, so no `#check` comparison was needed.
- Dependency check: `depcheck: 169 roadmaps, 960 edges, 0 problem(s)`. No UPWARD, CYCLE or `moved:` line.
- Section check: `sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ControlledPermutationNetworks (#8661 at 43db53a); ContinuousRankLatticesAndFiltrationsPartIII (#7443 at 941929c); ExtractionOfGaussianFlagsPartIV (#9337 at 82f4fb3); ExtractionOfGaussianFlags (#9330 at 33b19a5)` and `sections: 0 finding(s) against 432677686cec (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`.
- No gate failures were listed for this round.

## Notes for the maintainer

- The supplier unit RandomMatrices §2.7 has a new title, "Replacement for martingale differences against Gaussians", and a more general statement. The filed constant-variance inequality is kept inside it as a case. Its id (2.7), slug, layer and needs are unchanged, so every citation "RandomMatrices §2.7" stays valid. No other board package or open head cites RandomMatrices §2.7; the open head of ExtractionOfGaussianFlagsPartVI does not mention it.
- No Lean name of `Suggested.lean` changed, and no README section id changed.
- Sources: no new source; Cha06 Theorem 1.1 was reread for the comparison clause (Cha06 lines 56–67).
- Ownership against open work was not re-examined beyond the items above: no new construction was added.

## Beyond the filed text

- RandomMatrices §2.7: the inequality for arbitrary conditional variances (the term (α/2)Σⱼ E|vⱼ − σⱼ²|), placed before the filed constant-variance statement, and the Check "the first sum is needed".
- 4.24 Comparison: the clause bounding Cha06's second-moment term by the first sum of RandomMatrices §2.7.
- Route clauses naming where ControlledPermutationNetworks §§5.1 and 7.4 and ContinuousRankLatticesAndFiltrationsPartIII §§3.1–3.2 enter (1.1, 1.3, 3.12); the direct needs 3.13–3.15 added to 3.18, 3.20, 3.21 and 3.22.
- Conventions: the namespaces of the library's files; the attribution of prof(X, 0) = 0; the table row rd → gap.

## Filed text

| filed section | where | status |
| --- | --- | --- |
| §1 | 1.1 | same (route clause on ControlledPermutationNetworks §5.1 added) |
| §3 | 1.3 | same (route clause on ControlledPermutationNetworks §7.4 added) |
| §6 | 2.6 | same (status line attributes the clause prof(X, 0) = 0, which the filed §6(a) lacks, to this roadmap) |
| §12 | 3.12 | same (route clause on modularity; locator names gap) |
| §18 | 3.18 | same (needs line adds §§3.13, 3.14) |
| §20 | 3.20 | same (needs line adds §3.13) |
| §21 | 3.21 | same (needs line adds §§3.14, 3.15) |
| §22 | 3.22 | same (needs line adds §3.14; locator names gap) |
| §24 (addition to RandomMatrices) | RandomMatrices §2.7, unit `additions/martingale-difference-replacement.md` | same: the filed constant-variance statement and its third-moment corollary are kept, as the case vⱼ = σⱼ² of a more general inequality stated before them in the same unit |
