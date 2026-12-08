# Review of TwoKacMoodyAlgebras (pull request #4043 at e658392)

**Verdict:** accepted

**Summary.** Accepted: the previous review had no findings, and its small correction and both format notes are repaired. The 27 changed lines (the conversion factor and the corrected sign in the Convention of 5.3, the comparison with Liu–Mazel-Gee–Reutter–Stroppel–Wedrich restricted to the labels `(1, 1)`, the new paragraph on differentials, one dependency line and one reference) agree with EquivariantGlNLinkHomology §§2.2 and 3.3 at its open head and with Rose–Wedrich and Ehrig–Tubbenhauer–Wedrich, which I read at the cited places; the factor was recomputed. There are no small corrections and no format notes. One fact is left for the human reviewers: the comparison of differentials in 5.3 is now declared to have no proof in the literature and is planned as the roadmap's own.

## Previous findings

- The previous report, of `4a3384e`, had no finding (no R01).
- C01 — repaired: "for the labels `(1, 1)`, of the Rouquier complexes of Liu–Mazel-Gee–Reutter–Stroppel–Wedrich, Definition 2.2.3: `F(σᵢ⁻¹)` for the positive crossing and `F(σᵢ)` for the negative one" (5.3, Convention), as EquivariantGlNLinkHomology §3.3 has it.
- N01 — repaired: the dependency line of Layer 4 reads "4.1, Layer 3; KLRAlgebras §§6.1–6.2; QuantumEnvelopingAlgebras §5.3"; §5.3 of that roadmap on main defines the modified algebra and its integral form.
- N02 — repaired: the factor is written with `μ = min(aᵢ, aᵢ₊₁)`.
- The question on the differentials of 5.3 — answered in the text: the new paragraph says which sources stop where and gives the roadmap's own route; see the bullet for the human reviewers.

## Verified sound

| Statement | Instances tried | Values computed, each side | Result |
|---|---|---|---|
| 5.3 Convention, conversion factor (changed) | general `k`, `μ`; `(1, 1)`; `N = 3`, `(2, 1)` | Supplier §2.2 positive term `k`: `q^(k + μ(N−μ))`; §3.3: `q^(k−μ)`; quotient `q^(−μ(N−μ+1))`. `(1,1)`: `q^(N−1) → q^(−1)`, factor `q^(−N)`. `N=3, μ=1`: `q^(k+2)·q^(−3) = q^(k−1)` | sound |
| 5.3 Convention, negative factor (changed) | `(1, 1)` | §2.2: `q^(−N)` web in `−1`, `q^(1−N)` smoothing in `0`; times `q^N`: `q^0`, `q^1`, §3.3's negative generator | sound |
| 5.3 Convention, sign of `x` in (3-2) (added) | positive `1`-labelled curl, foam degrees of ETW Def. 2.12–2.13 | Printed `−x`: `q^(1−N)[N]` against `q^(2−N)[N−1]` leaves `q^(2−2N)`; with `+x`: `q^(N−1)[N]` against `q^N[N−1]` leaves `q^0`, as their Remark 3.8 needs | sound; source misprint |
| 5.3 Convention, Liu et al. Def. 2.2.3 (changed) | `(1, 1)` | `F(σ⁻¹)`: degrees `−1, 0` = fork-compatible positive; `F(σ)`: `0, 1` = negative (previous review's reading of their (2.6); supplier §3.3 agrees) | sound |
| 5.3 Differentials, order exchange (added) | weight `μ = sᵢa`, `λ = aᵢ − aᵢ₊₁ ≥ 0` | `E^(λ+s)F^(s)1_μ ≅ ⊕_j [λ+s−s+⟨hᵢ,μ⟩ choose j] F^(s−j)E^(λ+s−j)`; `⟨hᵢ,μ⟩ = −λ`, so the binomial is `[0 choose j]`: only `j = 0` | sound: termwise isomorphic |
| 5.3 Differentials, rescaling (added) | a complex with one term per degree, `d′_k = u_k d_k`, `u_k` units | `φ_0 = 1`, `φ_(k+1) = u_k φ_k` gives `φ d = d′ φ`; over `Λ_N = ℤ[e₁,…,e_N]` units are `±1` | sound, given the unit claim (a target) |
| 5.3 Differentials, shape of the Rickard differential (added) | README 3.4 against Rose–Wedrich (2.12)–(2.13) | 3.4: split both divided powers, then the counit `FE ⇒ 1`; Rose–Wedrich: splitters composed with a thickness-`1` cap | agree |
| Layer 4 dependency line (changed) | QuantumEnvelopingAlgebras on main | §5.3 "The modified algebra and its Frobenius map" defines `U̇` and `U̇_𝒜` by the divided powers `Eᵢ^(n)1_λ`, `Fᵢ^(n)1_λ` | resolves |

The rows for untouched statements stand as in the previous review, of `4a3384e`.

- Source locators checked against the text this round: 7, in 2 arXiv texts (Rose–Wedrich (2.10)–(2.13), Example 52, Remark 56, at RW15 lines 572–597, 3142, 3242–3254; Ehrig–Tubbenhauer–Wedrich Def. 3.3, (3-2), Figure 6, Remark 3.8, Def. 2.12–2.13, at ETW17 lines 1026–1074, 1115, 505–527). Of the seeded sample only 5.3 falls in the changed passages.
- Library declarations opened at the pins: none; `Suggested.lean` is unchanged.
- Cross-roadmap citations resolved: 3 (EquivariantGlNLinkHomology §2.2 and §3.3 at its open head, which now print the factor `q^(∓min(N − min + 1))` and the corrected sign; QuantumEnvelopingAlgebras §5.3 on main). EquivariantGlNLinkHomology's scope names this roadmap as consumer of §§2.2 and 3.3; no object changes owner.
- Elaboration: `lake env lean` on `Suggested.lean` gives the `sorry` warning of `drinfeld_presentation` only.
- Automatic checks: all passed. Dependency check: `depcheck: 45 roadmaps, 195 edges, 0 problem(s)`; no UPWARD or CYCLE line. Nothing changed outside the folder.
- Pull request text read against this head: no sentence contradicted; the change adds no supplier (QuantumEnvelopingAlgebras and EquivariantGlNLinkHomology were suppliers already) and removes nothing.
- Overlap check: read EquivariantGlNLinkHomology (open) for the changed passages; KLRAlgebras, KacMoodyPartII, Foams (main), TensorProductAlgebrasAndKnotHomology, AnnularKhovanovHomology, SpidersAndWebs (open) as in the previous review; nothing shared.
- Source independence: changed passages only; 3 passages compared with 2 sources, none shared; largest share Brundan, about 32 of about 200 locators; the diff adds, removes or reorders no layer, so the contents were not compared again.
- Research link: Layers 1–4 are the categorified quantum groups of Rouquier (2008), Khovanov–Lauda (2010) and Brundan (2016) that Webster (2017) builds knot invariants on; Layers 5–6 are the skew Howe and trace theorems of Queffelec–Rose (2016) and Beliakova–Habiro–Lauda–Webster (2017) used by Queffelec–Rose–Sartori (2018) for annular link homology. Rests on the README and on these texts as read.

## Not verifiable

- Rose–Wedrich was read in arXiv v1; the numbers (2.10)–(2.13), Example 52 and Remark 56 were not compared with the Geometry & Topology version.
- The pictures of Rose–Wedrich Example 52 and of Ehrig–Tubbenhauer–Wedrich Figure 6 are not in the text extraction; that Example 52 shows a ladder complex with differentials `d_k` was read from its labels and caption only.
- "No source proves the comparison of differentials": a claim about the literature; I checked only the three sources the paragraph names, each of which stops where the paragraph says.

## Source issues

- **Misprint** in Ehrig–Tubbenhauer–Wedrich, *Functoriality of colored link homologies* at Definition 3.3, display (3-2) (arXiv v2, p. 19): the source says the term `k` of the positive crossing complex carries the quantum shift `k − x`, `x = b(N − b)`; it should be `k + x`, since with the foam degrees of its Definitions 2.12–2.13 a positive `1`-labelled curl otherwise shifts by `q^(2−2N)`, against Remark 3.8; affects a stated result.

## For the human reviewers

- 5.3 (the paragraph "Differentials") states that no source proves the comparison of differentials for all labels over `Λ_N`, and plans the proof as the roadmap's own route; Rose–Wedrich Example 52 displays the complex without proof.
