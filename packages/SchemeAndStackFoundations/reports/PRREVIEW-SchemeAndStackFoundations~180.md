# Review of SchemeAndStackFoundations (pull request #7710 at ba2c7a7)
**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of the 49 lines changed since `8de18a3` found no finding, no small correction and no format note. The previous finding is repaired: §0.32 now attributes the power-series freeness and its coefficient identity to the pinned Tau Ceti, keeps as the target of (i) only the named monomial basis, and cites the Frobenius freeness in (iv); the four newly named declarations exist at the pin with the hypotheses the text gives. The Stacks tags added to §2.26 match the lemmas. Nothing is left for a human to decide.

## Deferred findings

- D01 — stands

## Previous findings

- R01 — repaired: the opening of §0.32 reads "For power series in finitely many variables Tau Ceti has the freeness: `MvPowerSeries.free_expand` …"; (i) ends "`MvPowerSeries.free_expand` is the freeness without this basis"; (iv) cites `MvPowerSeries.free_frobenius`; the *Needs:* line lists all four names.
- N01 — repaired: the route of §2.26 reads "Stacks, Lemmas 47.10.3 (0956), 47.9.7 (0AM0)".

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §0.32 (i) linear bijection `(g_β) ↦ Σ_β x^β·g_β(x^R)` | `A = ℤ`, `m = 1`, `R = 2`, `f = 1+x+x²+x³`; `m = 2`, `R = 2`, `f = x₁x₂³`; `R = 1` | `g_0 = g_1 = 1+y`; `(1,3) = 2·(0,1) + (1,1)`, so `g_(1,1) = y₂`, the other three `0`, rank `4 = 2²`; `R = 1`: only `β = 0`, the identity | true; agrees with `coeff_sum_monomial_mul_expand` (coefficient at `Rμ+ν` is that of `g_ν` at `μ`) | none |
| §0.32 opening: library statements as described | `free_expand`, `free_frobenius`, `frobenius_eq_map_comp_expand` at the pin | `free_expand`: `[CommRing R] [Finite σ]`, `p ≠ 0`, conclusion `RingHom.Free`; `free_frobenius`: `[ExpChar R p] [PerfectRing R p]`; Frobenius `= map(frobenius) ∘ expand p` | text matches each | none |
| §0.32 (iv) `R`-th power map for `R = p^e` | `k = 𝔽₄`, `p = 2`, `e = 2`, `a·u`; `k = 𝔽_p(s)` | twice the identity: `a·u ↦ a²u² ↦ a⁴u⁴ = (a·u)⁴`; non-perfect: `s·u^p` is in `k[[u^p]]`, not a `p`-th power | true; perfect hypothesis needed and stated | none |
| §2.26 flat excision step, with tags | `O_{X,s} → Ô_s` | 0AM0: flat `A → B` with `A/I ≅ B/IB` gives the comparison of `RΓ_Z`; 0956: over a Noetherian ring the extended Čech complex computes `RΓ_I = RΓ_Z` | both support the step | none |

The rows for the untouched statements stand as in the previous review, of `8de18a3`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §0.32 | SchemeAndStackFoundations §0.8 | yes | yes | étale coordinates at a smooth point; unchanged since the previous review |
| §2.26 | SchemeAndStackFoundations §2.6 | yes | yes | unchanged since the previous review |
| §2.26 | SchemeAndStackFoundations §2.7 | yes | yes | localisation triangle, excision, flat excision; unchanged |

- Library declarations opened at the pin (4): Tau Ceti `RingTheory/MvPowerSeries/Frobenius.lean` (`MvPowerSeries.frobenius_eq_map_comp_expand`, `MvPowerSeries.free_expand`, `MvPowerSeries.free_frobenius`) and `RingTheory/MvPowerSeries/Expand.lean` (`MvPowerSeries.coeff_sum_monomial_mul_expand`). All four are in namespace `MvPowerSeries`, as the *Needs:* line writes them.
- Source locators checked (2): Stacks Lemma 47.9.7 is tag 0AM0 and Lemma 47.10.3 is tag 0956 in the chapter on dualizing complexes as now numbered (chapter text lines 714 and 827). An older printing of the whole book numbers 0956 as Lemma 47.10.2; the tag fixes the statement.
- Seeded sample: none of the fifteen sampled targets lies in the changed passages; §2.7, which the changed line of §2.26 cites, was read for that citation only. The README flags no locator as unverified in the changed text.
- Dependency check output: `depcheck: 130 roadmaps, 638 edges, 0 problem(s)`. Section check output: `sections: 0 finding(s) against 23bf05930741 (CYCLE, UNRESOLVED and HELD block)`. The automatic checks all passed at this head.
- Elaboration: `lake env lean` of `Suggested.lean` (unchanged by the pull request) ends with 66 `sorry` warnings and nothing else. The change touches no Lean declaration.
- Record: against the merge base the folder has 213 insertions and 0 deletions; no heading is removed; no fingerprint of an existing unit changes; nothing outside the pull request's two folders changes.
- Overlap check: read RankGapsOnThickCrosses, ResolutionInPositiveCharacteristic, TwistedBundlesAndHermitianPencils and DivisorClassesOnSurfacesOverFiniteFields at their open heads (other subjects under the same new ids, D01), and PurityForFlatCohomology, VirtualFundamentalClassPartII, EtaleCohomologyFoundations on main; the list by results is empty; nothing shared.
- Pull request text: title and description read against this head; the sentence on supplier additions ("new sections at the end of a layer, cited from this roadmap; nothing else in those folders changes") holds, and the shared-folder order is stated. Filed text: none found.

Source independence: changed passages only. The changed sentences of §0.32 were compared with the module and declaration docstrings of the two Tau Ceti files above, and the changed line of §2.26 with Stacks Lemmas 47.9.7 and 47.10.3; none shared beyond formulas and declaration names. No layer is added, removed or reordered, so the arrangement was not compared.

Research link: README overview: this roadmap is the scheme and cohomology base of the arithmetic roadmaps. The three sections serve RankGapsOnThickCrossesPartII's principal law (Laurent jets on thickened curves), on its route to the Tate conjecture for divisors over finite fields. §2.26 is local cohomology (Stacks §§47.9–47.10), and §0.32 (iv) is Cohen's structure theorem at smooth rational points.

Scope: mainstream mathematics — standard scheme theory and commutative algebra. The roadmap's refereed base text is EGA IV₃ (Publ. Math. IHÉS 28, 1966, pp. 5–255, read on Numdam). The added sections derive from Stacks Lemmas 47.9.1, 47.9.7 and 47.10.3 (read in the book) and from Cohen's structure theorem.

## Not verifiable

- nothing in the changed passages

## Filed text

Filed text: none found.

## Source issues

- none

## For the human reviewers

- none
