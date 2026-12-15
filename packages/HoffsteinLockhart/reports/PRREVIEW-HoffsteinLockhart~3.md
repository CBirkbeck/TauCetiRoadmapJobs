# Review of HoffsteinLockhart (pull request #6279 at 74c8d1a)

**Verdict:** accepted

**Summary.** Accepted: this is an incremental re-review of the 109 lines changed since `1792790`, and both findings of the previous review are repaired without a new problem. Section 1.1 now derives `a(1) ≠ 0`, the eigenvalue equations for every `Tₙ`, multiplicativity and the prime-power recurrence from the level-one newform basis of the pinned Tau Ceti, and `Suggested.lean` states the homogeneous bound with `√log(3k)` and one absolute constant. There are no small corrections and no format notes; two licence questions about the new reference links are left to the human reviewers.

## Previous findings

- R01 — repaired: "Choose a newform g indexing a nonzero coordinate of f in `TauCeti.levelOneNewformBasis`. By `TauCeti.levelOneNewformBasis_mem_of_forall_prime` the corresponding basis vector b(g) lies in ℂf." The nine declarations are listed under "From Tau Ceti".
- R02 — repaired: `theorem hoffstein_lockhart_level_one_log : ∃ C : ℝ, 0 < C ∧ ∀ k : ℤ, 12 ≤ k → ∀ f : CuspForm 𝒮ℒ k, …`, with right side `C * √(peterssonInnerFd f f).re * √(log (3k))`; §4.1 links its first display to it.
- C01 — repaired: the module docstring reads "The residue identity in §2.2, the zero-free disc in §3.3 and the lower bound at one used in §4.1 all require the finite adjoint L-function A₁ of §1.3."
- C02 — repaired: `Even k`, `f ≠ 0` and the unit-norm hypothesis are gone; `12 ≤ k` stays and §4.1 says "The zero form satisfies the inequality trivially, and a nonzero level-one cusp form has even weight."
- N01 — repaired: the identity `λ(pʲ) = ∑_{r=0}^j αₚ^(j−2r)` of §1.2 is now an indented display.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.1 `a(1) ≠ 0` and `Tₙ f = (a(n)/a(1)) f` | `f ≠ 0` with coordinate at `g`; `W = ℂf`; `b(g) = c f` | `W` stable under each `Tₚ` by the prime equation; `b(g) ∈ W`; first coefficients `1 = c·a(1)`; `Tₙ b(g) = a_g(n) b(g)`, `a_g(n) = a(n)/a(1)` | holds | none |
| 1.1 recurrence and multiplicativity | level `N = 1`; `χ` on `(ZMod 1)ˣ`; divide by `p^((j+2)(k−1)/2)` | `χ(p) = 1`; `a(p^(j+2)) = a(p)a(p^(j+1)) − p^(k−1)a(p^j)` becomes `λ(p^(j+2)) = λ(p)λ(p^(j+1)) − λ(p^j)`; `j = 0`: `λ(p²) = λ(p)² − 1` | holds | none |
| 1.1 divisor-sum identity | coefficient `m` of `Tₙ f` two ways; `m = n = p` | `(a(n)/a(1))a(m) = ∑ d^(k−1)a(mn/d²)`; `d^(k−1)(mn/d²)^((k−1)/2) = (mn)^((k−1)/2)`; `m=n=p`: `λ(p)² = λ(p²) + 1` | holds | none |
| 4.1 homogeneous bound and unit-norm consequence | `f ↦ cf`; `N(f) = 1` | both sides scale by `|c|`; `|a(1)|²Γ(k)(4π)^(−k) = (π/2)N²/A₁(1) ≪ N²L`; `√log(3k) ≪_ε k^ε` | holds | none |
| `hoffstein_lockhart_level_one_log` | `f = 0`; `k` odd; `k = 12`; `m = 0`; `k.toNat` | `0 ≤ C·0·√log(3k)`; odd `k` forces `f = 0`; `log 36 > 0`; `a·0 = 0 + p^(k−1)·0`; `(k.toNat − 1)! = Γ(k)` for `k ≥ 12` | elaborates, true, equals §4.1 | none |

The rows for the untouched statements (§§1.2, 1.3, 2.1, 2.2, 3.1, 3.2, 3.3) stand as in the previous review, of `1792790`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 4.1 | ModularityAndLanglandsExtensions §4.41 | yes, on main | yes | "The two analytic mass estimates": full level, trivial central character, finite-place Ramanujan, `k_i ≥ T^ν`, lower bound for `L₁ = L(1, Sym²π)` |
| 1.2 | GL2AutomorphicRepresentationsAndTransfer §R16.6.1 | yes, on main | yes | "Primitive newforms and holomorphic cuspidal classes", `N>0`, `k≥2`, `χ(−1)=(−1)^k`: conductor `N`, central character of `χ`, `π∞=D_k`, `α_p+β_p=a_p p^{−(k−1)/2}`, `α_pβ_p=χ(p)`; at `N=1`, `χ=1` the roots are `α_p, α_p⁻¹` |
| 1.2 | AutomorphicFormsOnReductiveGroups §5.2 | yes, on main | yes | Check on `D_k(μ)` with coefficient `V_(a,b)`: `a−b=k−2`, `a+b=−μ`; `D_k(2−k)` pairs with `Sym^{k−2}` for every `k≥2` |
| 1.2 | AutomorphicFormsOnReductiveGroups §§7.2–7.3 | yes, on main | yes | §7.2: a newform of weight `k≥2` has infinity component `D_k(0)`; §7.3: the cohomological twist is the unitary one twisted by the `(2−k)/2` power of the absolute determinant, so the unitary one is its twist by the `w/2` power, `w=k−2`; at `Δ`, `p=2`: `32·(−3/4)=−24` |
| 1.2 | AutomorphicGaloisRepresentations §4.2 | yes, on main | yes | "Hilbert Ramanujan–Petersson": for regular cohomological cuspidal `π`, the twist of `π` by the `w/2` power of the absolute determinant is tempered at every finite place; `F` totally real of any degree, `F=ℚ` with type `(k,k−2)` included (its Checks at `F = ℚ`) |

Section 1.1, the other changed section, cites no roadmap; its inputs are pinned declarations. Section 1.2 is unchanged but rests on §1.1, so its citations were resolved as well.

- Source locators checked against the text: 5. Goldfeld–Hoffstein–Lieman, the remark on printed p. 178 (GoldfeldHoffsteinLieman1994 line 69), the lemma on pp. 178–179 (lines 80–110, a count of real zeros, as §3.3 says), the multiplicity argument on pp. 179–180 (lines 122–164); Holowinsky–Soundararajan (2.1) on p. 6 and (2.2) on p. 7 of arXiv v1 (HolowinskySoundararajan2010 lines 273 and 290).
- Library declarations opened at the pin: 13. In `TauCeti/NumberTheory/ModularForms/LevelOne/Eigenbasis.lean`: `TauCeti.levelOneNewformBasis`, `TauCeti.coe_levelOneNewformBasis_apply`, `TauCeti.heckeTCuspLevelOne_levelOneNewformBasis`, `TauCeti.levelOneNewformBasis_mem_of_forall_prime`, `TauCeti.cuspFormGamma1OneEquiv`, `TauCeti.cuspFormCharSpace_one_level_one`, `TauCeti.heckeTCuspLevelOne_cuspFormGamma1OneEquiv`; `TauCeti.cuspFormsNew_one` (`…/Newforms/Basic.lean`); `HeckeRing.GL2.Newform`, its field `isNorm` and `HeckeRing.GL2.Newform.qExpansion_coeff_one` (`…/Newforms/Newform.lean`); `HeckeRing.GL2.EigenformAwayFromLevel.qExpansion_coeff_mul` and `…qExpansion_coeff_prime_pow_add_two` (`…/Newforms/Coefficient.lean`, both with hypothesis `a₁ = 1`, which `g.isNorm` supplies); `TauCeti.subsingleton_cuspForm_levelOne` (`…/LevelOne/Newform.lean`, hypothesis `Odd k ∨ k < 12`).
- Cross-roadmap citations resolved: 5 of 5, on main (one of the changed §4.1, four of §1.2, which depends on the changed §1.1).
- Dependency check: `depcheck: 30 roadmaps, 124 edges, 0 problem(s)`; no UPWARD or CYCLE line. Nothing changes outside the folder.
- Automatic checks: all passed. `Suggested.lean` elaborates with `sorry` as the only warning; the elaborated type of its one declaration was compared with the first display of §4.1 (no binder lost: the file has no `variable`).
- Padding: the one statement needs the lower bound of §4.1 and is closed by no single tactic or library lemma (decided by reading; nothing at the pin bounds the first coefficient by the Petersson norm).
- The pull request's title and description were read against this head: every sentence agrees with it (the newform basis in §1.1, the homogeneous statement in `Suggested.lean`, the unit-norm consequence in §4.1, separate links for the article and the appendix).

Overlap check: read ModularityAndLanglandsExtensionsPartII, ModularForms and LevelOneAutomorphicFormsForClassicalGroups on main; nothing shared. The lower bound for `L(1, Sym²π)`: owner ModularityAndLanglandsExtensions §4.41, cited; the level-one newform basis: the pinned Tau Ceti, cited. The open revisions of those three roadmaps were not among the heads available to read: ownership against them was not checked.

Source independence: changed passages only; 3 passages (§1.1, §4.1, the reference entries) compared with 2 sources (Goldfeld–Hoffstein–Lieman pp. 177–181, Holowinsky–Soundararajan §2), none shared; largest share the Goldfeld–Hoffstein–Lieman appendix, 4 of 13 locators, now read: it has no sections and is used in §3.3 alone, independent. The diff adds, removes and reorders no layer.

Research link: Layer 4 is the holomorphic weight-aspect case of Hoffstein–Lockhart (1994, remark p. 164) with the appendix of Goldfeld–Hoffstein–Lieman, the bound `L(1, sym² f) ≫ 1/log k` that Holowinsky–Soundararajan (2010, (2.2)) and Marshall (2011, (77)) use for mass equidistribution; rests on the README's references and those texts.

## Not verifiable

- Holowinsky–Soundararajan, the printed page 1523 of the Annals version: only arXiv v1 was read; the equation numbers (2.1)–(2.2) and §2 agree with it.
- The new link target for the remark on p. 164 of Hoffstein–Lockhart was not opened (it is not on a page of one of that paper's authors); the locator itself is unchanged and was read by the previous review.
- The oleans of `TauCeti.NumberTheory.ModularForms.LevelOne.Eigenbasis` are not built here; the declarations §1.1 cites were read in the source at the pin, not elaborated.

## Source issues

- none

## For the human reviewers

- Licence: the README's new link for the remark on p. 164 of Hoffstein–Lockhart (reference list, line 421) points at a copy on D. Goldfeld's Columbia page; Goldfeld is an author of the appendix, not of that paper.
- Licence: the two new links for the Goldfeld–Hoffstein–Lieman appendix (lines 424–426) point at a file on an author's page that is a JSTOR download carrying JSTOR's terms-of-use stamp.
