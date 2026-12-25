# Review of SchemeAndStackFoundations (pull request #8224 at 0e20112)
**Verdict:** accepted

**Summary.** An incremental re-review of the 31 lines changed since `c434c44`, all in the routes, the *Needs:* line and one Check of §§2.26 and 3.9, together with the pull request's title and description. The previous review had no finding; its five small corrections are all repaired, and the three new sentences that name Tau Ceti's locally free cases and §3.3's twist formula are true as checked at the pin and by computation. Accepted, with no small correction and three format notes (two carried over), none blocking; nothing is left for a human to decide.

## N01 — The title of §2.26 says "flat along a multiple divisor", and the text never ties the phrase to its condition

Carried from the previous review, unchanged at this head (README line 6696). The condition (the kernel of `x^b` is `x^a·M` for `a + b = n`) holds for every flat `O_(nD)`-module and for some that are not flat (`k[x,y]/(x², y)` over `k[x,y]/(x²)`); one clause saying which flatness the title means would settle it.

## N02 — `## Downstream consumers` does not name the roadmap the two sections serve

Carried from the previous review, unchanged at this head. A line "TwistedBundlesAndHermitianPencilsPartIV uses §2.26 in its 1.1, 5.3 and 8.3 and §3.9 in its 5.2" would keep that list a full record.

## N03 — The new sentence on §3.3's twist formula in the route of §3.9 (1) leaves `deg D` unread

"once the degree is unfolded" (line 7285) gives `χ(M ⊗ A) = χ(M) + r·deg D` from `deg E = χ(E) − r·χ(O_X)`; it is clause (1) for `n = 1` only when `deg D` is read as `dim_k Γ(D, O_D)`, which §3.3's `_twist` bullet does not say. Adding "with `deg D = dim_k Γ(Z, O_Z)`" would close the sentence.

## Previous findings

The previous review (of `c434c44`) had no finding. Its small corrections and format notes at this head:

- C01 — repaired: the description now has a paragraph on §2.26, naming #7673, #7685, #7710 and #8015 before this pull request and #8268 and #8864 after, and the citations that move.
- C02 — repaired: the description says that on the rebase onto #7685 §2.26 takes one sentence naming *thickDivisor_filtration* as its vector-bundle case and §3.9 (1) cites *eulerChar_sub_of_finiteSupport*.
- C03 — repaired: the routes of §2.26 and §3.9 (3) name the Tau Ceti locally free cases, and §3.9 (1) names §3.3's twist formula.
- C04 — repaired: "*Needs:* §§2.6, 2.26 and 3.3", and the route of (1) cites §2.26 for the cokernel.
- C05 — repaired: "one rational point `x`".
- N01, N02 — not repaired: written again above.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 2.26 route, new sentence (Tau Ceti case of *Restriction*) | `X = 𝔸¹`, `A = O`, `s = t`, `M = O^r`; `s` a zero divisor (`k[t]/t²`, `s = t`) | ideal `(t) ≅ A⁻¹` via `s`; `0 → M ⊗ (t) → M → M/tM → 0` exact; in the second, `A⁻¹ → I_Z` has kernel `(t)`, so "`s` a nonzerodivisor of `O_X`" is needed and is stated | true; pinned theorem takes `[E.IsLocallyFree] [E.IsFiniteType]`, any ideal | none |
| 3.9 (1) route, new sentence (§3.3 twist, `n = 1`) | `ℙ¹`, `M = O(a)^r`, `A = O(1)`; `A = O(2)` | `deg`: `χ(M ⊗ A) − rχ(O) = (ra + r + r) − r`, `deg M + r·1 = ra + r`; both `ra + r`; `O(2)`: `ra + 2r` both sides, `dim Γ(Z, O_Z) = 2` | true with `deg D = dim_k Γ(Z, O_Z)`; `A = O(Z)` sign right (`s : O → A` vanishes on `Z`) | N03 |
| 3.9 (3) route, new sentence (Tau Ceti case) | `ℙ¹`, `A = O(1)`, `M = O(1)`; `M = O ⊕ k(z)` | `I = M ⊗ A⁻¹ = O`, `H¹ = 0`, `k² → k` onto; for the non-free `M`, `M ⊗ A⁻¹ → M` has kernel `k(z)`, so `I ≠ M ⊗ A⁻¹`: the restriction "for `M` finite locally free" is needed and stated | true; pinned hypothesis is `Subsingleton (Cohomology (E ⊗ I.sheaf) 1)` | none |
| 3.9 *Needs:* line | §2.26 needs §0.4 only; §3.9 in Layer 3 | no path from §2.26 back to §3.9 | no cycle; section check 0 findings | none |
| 3.9 Check 4 | rational `x`, `l = 2`; point of degree `d` | `dim O_x/(u²) = 2`; `2d` at degree `d`, so "rational" makes the value exact; `h⁰(O(1)) = 2 ≯ 2` | true | none |

Rows for untouched statements stand as in the previous review, of `c434c44`.

§§2.26 and 3.9 cite no other roadmap (their *Needs:* lines name §0.4 and §§2.6, 2.26 and 3.3 of this roadmap and two Tau Ceti declarations), so there is no table of supplier citations.

- Library declarations opened at the pin: `AlgebraicGeometry.Scheme.IdealSheafData.shortExact_tensor_toPushforwardSubscheme` and `AlgebraicGeometry.Scheme.IdealSheafData.surjective_tensorRestriction_of_subsingleton_cohomology_one` (`TauCeti/AlgebraicGeometry/IdealSheaf/TensorSequence.lean`), both for a finite locally free module and an arbitrary ideal sheaf; `FiniteLocallyFreeSheaf.FixedRank.vectorBundleDegree` (`TauCeti/AlgebraicGeometry/VectorBundle/Degree.lean`), `χ(E) − r·χ(O_X)`, as §3.3 states it. Each is the locally free case; none states the new sections.
- Sources: the changed text carries 0 source locators; the seeded sample does not meet the changed passages.
- Cross-roadmap: the description's six other §2.26 and two other §3.9 read at the heads of #7673, #7685, #7710, #8015, #8268, #8864 (titles as the description gives them; #7685's *thickDivisor_filtration* and *eulerChar_sub_of_finiteSupport* are in its §§2.28 and 2.29); the citations of SchemeAndStackFoundations §§2.26 and 3.9 in TwistedBundlesAndHermitianPencilsPartIV stand in its 1.1, 5.2, 5.3, 8.3, Dependencies, consumers, scope and supplier contracts.
- Pull request text: the title and description read against this head and the change against the base (79 lines added, 0 removed, headings §2.26 and §3.9 added, no declaration changed); no sentence is contradicted, and the supplier-addition paragraph lists every change outside the new roadmap's folder (diffstat: four supplier READMEs).
- Automatic checks, run again: `depcheck: 135 roadmaps, 690 edges, 0 problem(s)`; `sections: 0 finding(s) against aac8359da2ed (CYCLE, UNRESOLVED and HELD block)`; the worker's checks all passed; no supplier gap; nothing changed outside the pull request's own folders.
- Elaboration: `lake env lean` on `TauCetiRoadmap/SchemeAndStackFoundations/Suggested.lean` exits 0 with 66 warnings, all `declaration uses sorry`; the change touches no Lean statement and adds no backticked name of the roadmap's own (the three names added are Tau Ceti declarations).
- Record: against the merge base no layer, section, Check or heading is removed or renumbered; §2.26 follows §2.25 and §3.9 follows §3.8.
- Filed text: none found.

Overlap check: read PurityForFlatCohomology, EtaleCohomologyFoundations and VirtualFundamentalClassPartII (as in the previous review; the change adds no object); nothing shared. The vector-bundle filtration on `nD` is also added by #7685 to this same roadmap, so its owner is this roadmap either way, and the description states the order.

Source independence: changed passages only; 3 added sentences compared with the docstrings of the Tau Ceti module they name and with §3.3 of this README, none shared; 0 locators in the changed text; contents not compared, no layer added, removed or reordered.

Research link: §§2.26 and 3.9 are the layer and Euler-characteristic computations on thickened curves that TwistedBundlesAndHermitianPencilsPartIV uses towards the Tate conjecture for divisors on surfaces over finite fields; §3.9(1) extends Stacks, Lemma 33.44.9. Rests on the README and on Stacks §33.44.

Scope: mainstream mathematics — the change adds two standard sections on coherent cohomology and curves; Stacks project, Lemma 33.44.9 (0AYY) and Definition 31.14.1 (01WR), read at the tags, state the vector-bundle form of §3.9(1) and the divisors of §2.26. No cited author is the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- Fingerprint changes: the worker's fingerprint report could not be made, and the pull request has no record file under `goals/fingerprint-changes/`; whether the two added sections need one was not determined here.

## Source issues

- none

## For the human reviewers

- none
