# Review of SchemeAndStackFoundations (pull request #8224 at 0205b7e)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 70 changed lines since `aac8359`. The change adds two sections, §2.26 (the restriction sequence of a section that is regular on a module, and the layers of a module on `nD`) and §3.9 (Riemann–Roch along a divisor, interpolation of germs and surjectivity onto the zero scheme on curves of dimension at most one). Every statement, route and Check in them is true; I checked each against explicit instances and opened the Tau Ceti declarations they cite at the pin. There are no findings. The review is accepted with five small corrections and two format notes, none blocking:
- the id §2.26 is also added by four other open pull requests that merge first;
- one of those, #7685, adds the vector-bundle case of §2.26 to this README;
- the new sections do not name the special cases that already exist;
- §3.9 re-derives §2.26 without citing it;
- one Check needs a rational point.

Nothing is left for a human to decide.

## C01 — Four other open pull requests also add a §2.26 to this README, and all four are placed before this one, so this §2.26 is the one that gets renumbered

Pull requests #7673, #7685, #7710 and #8015 each add a section numbered §2.26 at the end of Layer 2, each on a different subject. This pull request's description places #7710 and #8015 before it in the merge order for this folder, and lists #7673 and #7685 as suppliers that merge first. Whichever pull request merges second renumbers its addition and its citations. Here that is this one: the heading at README line 6696 changes, and so does every citation of §2.26 in TwistedBundlesAndHermitianPencilsPartIV. Those citations are in its 1.1, 5.3 and 8.3, its Dependencies, its opening and its supplier contracts.

## C02 — #7685 adds to this README the vector-bundle case of both statements of §2.26, so once both merge, the roadmap states that case twice

#7685 adds §2.28 of this README (*thickDivisor_filtration*), which covers:
- the sequence `0 → M(−nD) → M → M|_{nD} → 0` for a vector bundle `M` on `X`;
- the filtration of a vector bundle on `nD` with graded pieces `M|_D ⊗ O(−jD)`.

These are §2.26's *Restriction* with `s` the canonical section of `O(nD)`, and its *Layers* combined with the sentence "vector bundles on `nD` satisfy it". #7685's §2.29(b) is the Euler-characteristic step of the route of §3.9(1). Whichever of the two lands second would make its vector-bundle statement a stated consequence of §2.26, with one sentence pointing to it, rather than stating the two side by side. TwistedBundlesAndHermitianPencilsPartIV's supplier contract already describes §2.26 this way; §2.26 itself does not.

## C03 — The new sections generalise statements that already exist for locally free modules, but only clause (1) of §3.9 says so

An implementer who knows the special case can start from it. Three of the new statements have an existing special case that the text does not name:
- §2.26's *Restriction* (line 6698) generalises Tau Ceti's `AlgebraicGeometry.Scheme.IdealSheafData.shortExact_tensor_toPushforwardSubscheme` (`IdealSheaf/TensorSequence.lean`), which covers a finite locally free `E` and any closed subscheme.
- §3.9(3) generalises `AlgebraicGeometry.Scheme.IdealSheafData.surjective_tensorRestriction_of_subsingleton_cohomology_one` in the same file, which covers a finite locally free `E` with `H¹(E ⊗ I) = 0`.
- For `M` locally free and `A = O(Z)`, §3.9(1) is §3.3's `_twist`, `deg E(D) = deg E + r deg D` (Stacks, Lemma 33.44.9 (0AYY)), once the degree is unfolded.

The route of (1) names its Tau Ceti counterpart and says that "here `M` need only be free along `Z`". One clause like that in each of the other three places would be enough.

## C04 — §3.9's route uses §2.26's restriction sequence, but its *Needs:* line does not cite §2.26

The route of (1) (lines 7271–7275) proves that multiplication by `s` is injective with cokernel `(M ⊗ A^j)|_Z`. The route of (3) (line 7280) writes `0 → I → M → M|_Z → 0`. Both are §2.26's *Restriction*, applied to `M ⊗ A^j` and to `M`. The *Needs:* line (line 7282) lists only §§2.6 and 3.3, so a scheduler that reads it does not know §3.9 rests on §2.26. Adding §2.26 to that line would fix this. Layer 3's Dependencies could also take a sentence naming §2.26.

## C05 — The last Check of §3.9 needs `x` to be a rational point

The Check at line 7295 takes "one point `x`" of `ℙ¹` with `u` a uniformiser and `l = 2`, and states `dim O_(ℙ¹,x)/(u²) = 2`. That value holds only for a `k`-rational point. At a closed point of degree `d` the dimension is `2d`; for example, at a point of degree 2 the dimension is 4. The conclusion of the Check still holds there, but the stated value does not. "a rational point `x`" would make the Check exact.

## N01 — The title of §2.26 says "flat along a multiple divisor", but the text never connects that phrase to its condition

The section's condition is that the kernel of `x^b` on `M` is `x^a·M` whenever `a + b = n`. This is exactly the vanishing of `Tor_1^{O_(nD)}(O_(bD), M)` for `b ≤ n`. So every flat `O_(nD)`-module satisfies it, and so do modules that are not flat over `O_(nD)`, for instance `k[x,y]/(x², y)` with `x` the local equation. One clause saying this would tell the reader what kind of flatness the title means.

## N02 — `## Downstream consumers` does not mention the roadmap these two sections were added for

A line such as "TwistedBundlesAndHermitianPencilsPartIV uses §2.26 in its 1.1, 5.3 and 8.3 and §3.9 in its 5.2" would keep that list a complete record.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 2.26 *Restriction* | `R = k[t]`, `M = R`, `s = t`; `M = k[t]/(t)`, `s = t`; `s` a unit; `M = 0` | `0 → R →t R → k → 0` exact; regularity fails, kernel `k ≠ 0`; `Z = ∅`, cokernel 0; trivial | true, and the regularity hypothesis is needed | C03 |
| 2.26 *Layers*, forward | `R = k[x]`, `n = 3`, `M = R/x³`; `M = k[x,y]/(x², y)`, `n = 2` | kernels of `x`, `x²` are `x²M`, `xM`; layers `k, k, k`; second: `ker x = xM`, layers `k`, `k` | true; the condition is weaker than flatness over `O_(nD)` | N01 |
| 2.26 *Layers*, converse | `M = R/x³ ⊕ R/x`, `n = 3` | `ker x ≠ x²M`; `M/xM = k² → xM/x²M = k` not injective | consistent: both sides fail together | none |
| 2.26 "vector bundles satisfy it", "independent of the equation" | `M = (R/xⁿ)^r`, `x` regular in `R`; `x' = ux` | `ker x^b = x^(n−b)M` since `x^b y = xⁿ z ⇒ y = x^(n−b) z`; units do not change kernels or images | true | none |
| 2.26 Check 1 | `ℙ²`, line `D`, `n = 2` | layers `O_D`, `I/I² = O_D(−1)`; `M = O_D`: `ker x = O_D ≠ 0 = xM` | true | none |
| 2.26 Checks 2–3 | `s = 0`, `M ≠ 0`; `n = 1` | zero map not injective; the condition says only `xM = 0`, one layer `M` | true | none |
| 3.9(1) | `ℙ¹`, `A = O(2)`, `s = x²`, `M = O`; double line `V(x²) ⊂ ℙ²`, `A = O(1)`; `r = 0` skyscraper off `Z`; `Z = ∅` | `2n+1 = 1 + n·1·2`; `χ(O_X(n)) = 2n+1 = 1 + 2n`; constant `1`; `χ(M⊗A^n) = χ(M)` | true | C03 |
| 3.9(1) Checks 1–2 | `ℙ¹`, `O(1)`; `L₁ ∪ L₂`, `M = O_(L₁)` | `χ(O(n)) = 1+n`; rank 1 at `a`, 0 at `b`; actual `1+n`, formula with `r = 1` gives `1+2n` | true | none |
| 3.9(2) | `ℙ¹`, `L = O(2)`, rational `x`, `l = 2`; point of degree 2, `L = O(1)`, `l = 1` | `h⁰ = 3 > 2`, `x₀²` works; `2 ≤ 2` and no linear form vanishes there | true; the strict inequality is needed | none |
| 3.9(2) Checks 3–4 | `u = 0`, `l = 1`; uniformiser, `l = 2` | `O_x` infinite-dimensional, Mathlib `finrank` junk value 0 would make (2) false; `2 ≤ 2`, but `2d` at a point of degree `d` | Check 3 true; Check 4 true only at a rational point | C05 |
| 3.9(3) | `ℙ¹`, `A = O(1)`: `M = O(1)`; `M = O(−1)`; `M = O ⊕ k(z)`, `z ∈ Z` | `H¹(O) = 0`, onto `k`; `H¹(O(−2)) = k`, `0 → k` not onto (hypothesis fails); `H¹ = 0`, `k² → k²` onto | true, also for `M` not free along `Z` | C03, C04 |
| 3.9(3) route | `0 → K → M⊗A⁻¹ → I → 0`, `K` supported on `Z` | `H¹(M⊗A⁻¹) → H¹(I) → H²(K) = 0` (§2.6 `proper_fibreDimension_vanishing` with `d = 1`) | holds | none |
| PartIV 5.2 use of 3.9(1)–(3) | `D` a curve, `s = y` cutting `d` reduced marks, `M` free of rank `r` there; `z` on integral `D` | `Γ(Z,O_Z)` of dimension `d`; dimension `l` at étale marks; `M⊗A⁻¹ = M⊗H^c` acyclic | the clauses as stated cover the uses | none |

§§2.26 and 3.9 cite no other roadmap. Their *Needs:* lines name only §0.4, §§2.6 and 3.3 of this roadmap and two Tau Ceti declarations, so there is no supplier-citation table.

- Previous review: that report was of pull request #8221 (§1.8) and raised no findings. Its remarks concern text this pull request does not touch.
- Record: the README at `aac8359` against this head has 70 lines added and 0 removed. No layer, section, Check or heading was removed or renumbered. Both new ids are free on main: no heading uses them, and no bare `§2.26` or `§3.9` citation exists. Each section is appended after its layer's last unit.
- Library declarations opened at the pin:
  - Tau Ceti `AlgebraicGeometry.Scheme.IdealSheafData.eulerCharBelow_sub_tensor_sheaf` (`IdealSheaf/RestrictionEulerCharacteristic.lean`), for a finite locally free `E` with finiteness and vanishing hypotheses.
  - `AlgebraicGeometry.Scheme.Modules.eulerCharBelow_tensor_of_finite_support` (`VectorBundle/EulerCharacteristic.lean`), for `X` locally of finite type over `k`, `E` of constant rank, and `M` of finite type with finite support.
  - `shortExact_tensor_toPushforwardSubscheme` and `surjective_tensorRestriction_of_subsingleton_cohomology_one` (`IdealSheaf/TensorSequence.lean`).
  - `Scheme.Modules.eulerCharBelow` and `eulerCharBelow_eq_add` (`Cohomology/EulerCharacteristic.lean`), which supply the additivity of `χ` that the route uses.
- Sources: the new sections cite none, and their derivations are written out in their routes. I read Stacks Section 33.44 at the tag: Lemma 33.44.9 (0AYY) is the vector-bundle form of §3.9(1). I also read Definition 31.14.1 (01WR). The seeded sample (15 targets) lies outside the changed and affected text.
- Automatic checks: all passed at this head.
  - Dependency check: `depcheck: 94 roadmaps, 417 edges, 0 problem(s)`.
  - Section check: `sections: 0 finding(s) against aac8359da2ed (CYCLE, UNRESOLVED and HELD block)`.
  - Supplier-gap check: no gap.
  - Every file changed outside the folder belongs to the pull request's own folders.
- Elaboration: `lake env lean TauCetiRoadmap/SchemeAndStackFoundations/Suggested.lean` exits 0 with 66 warnings, all `declaration uses sorry`. The change adds no Lean declaration and leaves `Suggested.lean` unchanged. Its new sections propose no backticked names.
- Fingerprints: no unit of this folder changes fingerprint.
- Downstream use: TwistedBundlesAndHermitianPencilsPartIV uses the new sections as follows.
  - Its 1.1 layer API (x-flat to order `m` ⇒ `M|_D ⊗ H^(−a) ≅ x^aM/x^(a+1)M`) has 3 clauses: the effective Cartier `D` with local equation `x` → §2.26 hypotheses; the condition → §2.26 *Layers*; the isomorphisms → §2.26 *Layers*.
  - Its 8.3 step (1) has 2 clauses: `t_φ^j` regular on `M` → its torsion-freeness; the exact sequence → §2.26 *Restriction*.
  - Its 5.2 has 3 clauses: (small) → §3.9(1); (lift) → §3.9(2) and (3); `H¹` vanishing → its fit hypothesis.
- Filed text: none found.

Overlap check: I searched the following and found no statement of the restriction sequence of a regular section, the layers of a module on `nD`, Riemann–Roch along a divisor or interpolation of germs:
- open heads: PurityForFlatCohomology (#7897), EtaleCohomologyFoundations (#8113), JacobianChallenge (#8015);
- on main: StackPointsAndResidualGerbes, PurityForFlatCohomology, FunctorOfPoints, plus JacobianChallenge and ModularCurves;
- the results-and-headings list was empty.

The one object shared is the vector-bundle filtration of `nD`. #7685 adds it to this same roadmap (C02), so it has a single owner, this roadmap.

Source independence: changed passages only. I compared 6 passages (the two statements of §2.26 and their route, the statement and route of §3.9, and the Checks) with 1 source, Stacks §33.44 and Definition 31.14.1. Nothing is shared beyond standard terms. The changed text has 0 locators. The arrangement was not compared, since no layer was added, removed or reordered.

Research link: §§2.26 and 3.9 supply the layer and Euler-characteristic computations on thickened curves that TwistedBundlesAndHermitianPencilsPartIV's 1.1, 5.2, 5.3 and 8.3 use. That roadmap's description presents them as serving the Tate conjecture for divisors on surfaces over finite fields. §3.9(1) extends Stacks, Lemma 33.44.9. This rests on the README and on Stacks §33.44.

Scope: mainstream mathematics — the change adds two standard sections on scheme cohomology and curves, which this roadmap's Layers 2–3 subject needs. Stacks Lemma 33.44.9 (0AYY), read at the tag, states the vector-bundle form of §3.9(1). §2.26 is elementary commutative algebra on effective Cartier divisors (Stacks Definition 31.14.1). No cited author is the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
