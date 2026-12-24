# Review of HyperbolicGroups (pull request #6802 at fcd0495)
**Verdict:** accepted

**Summary.** Accepted: no finding, no small correction and no format note. This is an incremental re-review of the 108 lines changed since `b1012cc`: the five small corrections of the previous review are all repaired, and the rewritten proof sketches of §§2.3, 3.1 and 6.2 and the three edge cases (`t ≥ 0` in §1.2, `a ≤ b` in §5.1, `m = max 1 k` in §5.2) were recomputed step by step and hold. The branch now contains `main`, every supplier citation resolves, and the file elaborates with `sorry` as the only warning. Four questions stay with the human reviewers: two overlaps with open roadmaps, the reuse of names from Mathlib pull requests, and the unsourced constant of §2.3.

## Previous findings

The previous review had no finding; its five small corrections are accounted for here.

- C01 — repaired: Scope and ownership, "Left to PolyhedralAndCubicalComplexesDictionary": "For a connected simple graph the realization of §2.1 is isometric to it. §2.1 gives the metric by an explicit formula and proves what those sections do not prove".
- C02 — repaired: Neighbours: "**HopfRinow**, a completed roadmap, owns in its Layer 4 the geodesic segments and geodesic spaces that Tau Ceti has".
- C03 — repaired: "Left to CoarseGeometryOfGroupsDictionary" now lists "The Gromov boundary … (its §§3.2, 4.3), quasiconvex subgroups (its §4.2) and relatively hyperbolic groups (its §6.2)"; the sentence on a future boundary roadmap is gone.
- C04 — repaired: §4.2 needs "QuasiIsometries §§2.2, 4.3, 5.2"; the Layer 4 Dependencies and the supplier contracts list §2.2 as well.
- C05 — repaired: the branch contains `main`; the check of the needs, section by section, reports no line.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| §1.2 Euclidean Check, now with `t ≥ 0` | `w=0, x=(t,0), y=(t,t), z=(0,t)`; `t < 0` | `(x∣y)_w = (t + √2t − t)/2 = t/√2`; `(x∣z)_w = (2t − √2t)/2`; for `t < 0` norms are `∣t∣`, so the sign was needed | True | none |
| §2.1 same-edge distance `∣s − s'∣` | One edge, `p` at `1/4`, `q` at `3/4`; opposite orientations | Common orientation: `1/2`; via endpoints: `1/4 + 1 + 1/4`; mixed orientations would give `∣1/4 − 1/4∣ = 0`, wrong | Clause needed and right | none |
| §2.3 inequality for `M` | `M xy` least; orbit of `xy` under `x↔w`, `y↔z` | Orbit `xy, wy, xz, wz`: all four factors; `M xw ≤ 2 max(M xy, M yw) = 2 M yw`, `M yz ≤ 2 M xz`; `M pr ≤ 2 max` since `∣Δre∣` adds | `4·M xz·M yw` bound holds; `log 24` unchanged | none |
| §3.1 Morse sketch | Conventions' lower bound; endpoint case; point at `2D` | Steps `≤ c·d + c·b + 1`; halvings `⌈log₂ n⌉ ≤ log₂ n + 1`; side geodesics at `≥ 2D − D = D` from `p`; members `≤ D+2D+2D+D = 6D` apart; `D ≤ 2δ + δ(log₂ n + 1) + (c+b)` | Sketch closes, `n` linear in `D` | none |
| §5.1 `a ≤ b` | `a > b`, `c` constant | `Set.Icc a b` empty, predicate vacuous, `c a = c b`, `a ≠ b`: false without the hypothesis; Lean has `hab : a ≤ b` | README now equals Lean | none |
| §5.2 `ℤ²` Check | `k = 0, 1, 3` | `k = 0`: `m = 1`, word `a b a⁻¹ b⁻¹` nonempty, product `1`; subword of length `≤ k ≤ m` meets at most two blocks (three need `m + 2`), so is `aⁱbʲ`-shaped, geodesic | True | none |
| §6.2 centralizer sketch | `h` commuting with `g`; both ends `±N` | `dist(g^N, h g^N) = ∣g⁻ᴺ h gᴺ∣ = ∣h∣`; `q` to end geodesic `≥ ∣g^N∣ − R − ∣h∣ > 2δ`; `∣g⁻ᴺ∣ = ∣g^N∣`; `h` to `⟨g⟩`: `R + 2δ + R` | Bound independent of `h`; finite index follows | none |
| §4.2 geometric actions with QuasiIsometries §2.2 | Geodesic space | §2.2 there: geodesic space is `(r, r⁻¹, 1)`-coarsely geodesic, the hypothesis of its §4.3 | Chain complete | none |

The rows for untouched statements stand as in the previous review, of `b1012cc`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.2 | CoarseGeometryOfGroupsDictionary §1.4 | main | yes | word metric on a type synonym |
| 1.2 | CoarseGeometryOfGroupsDictionary §3.1 | main | yes | four-point condition |
| 2.1 | CoarseGeometryOfGroupsDictionary §1.2 | main | yes | `D`-dense image |
| 2.3 | CoarseGeometryOfGroupsDictionary §3.1 | main | yes | distance form |
| 3.1 | CoarseGeometryOfGroupsDictionary §1.3 | main | yes | quasi-geodesics on a closed interval |
| 4.2 | CoarseGeometryOfGroupsDictionary §1.2 | main | yes | two forms of a quasi-isometry |
| 4.2 | CoarseGeometryOfGroupsDictionary §1.4 | main | yes | quasi-isometric groups |
| 4.2 | CoarseGeometryOfGroupsDictionary §2.1 | main | yes | cobounded actions |
| 4.2 | CoarseGeometryOfGroupsDictionary §2.2 | main | yes | metrically proper actions |
| 4.2 | QuasiIsometries §2.2 | open head `8f33da8` | yes | geodesic space is `(r, r⁻¹, 1)`-coarsely geodesic |
| 4.2 | QuasiIsometries §4.3 | open head `8f33da8` | yes | Milnor–Schwarz for coarsely geodesic spaces |
| 4.2 | QuasiIsometries §5.2 | open head `8f33da8` | yes | finite index, finite kernel |
| 5.2 | CoarseGeometryOfGroupsDictionary §1.4 | main | yes | Cayley-graph distance |
| 6.2 | CoarseGeometryOfGroupsDictionary §1.3 | main | yes | piecewise constant extension of a discrete `(L, C)`-quasi-geodesic is `(L, C + L)` |
| 6.2 | CoarseGeometryOfGroupsDictionary §1.4 | main | yes | finite balls |

- Source locators: no locator changed; druțuKapovich18, Theorem 11.40 (line 17303 of its text) reread beside the new sketch of §3.1: the source argues by ultralimits, the sketch by halving a chain, nothing shared.
- Scope-and-ownership citations resolved: CoarseGeometryOfGroupsDictionary §§3.2, 4.2, 4.3, 6.2 on main; PolyhedralAndCubicalComplexesDictionary §§2.2, 4.1, 7.3 at its open head `03c1044`; HopfRinow Layer 4 ("Metric geodesic-space API") under `Completed/`.
- Dependency check: `depcheck: 122 roadmaps, 552 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Section check: `sections: 0 finding(s)`; QuasiIsometries and DehnFunctions read at their open heads `8f33da8` and `b68c4b5`.
- Lean: `Suggested.lean` is unchanged since `b1012cc`; direct elaboration passes with 22 `sorry` warnings and nothing else; `IsLocalGeodesic.eq_of_apply_eq` carries `hab : a ≤ b`, as §5.1 now says.
- Pull-request text: title and description agree with this head (suppliers and sections named match the needs lines, §1.3 of the dictionary and §2.2 of QuasiIsometries included); nothing outside the folder changes; `metadata.toml` has `core = true`.
- Filed text: none found.

Overlap check: read QuasiIsometries, GromovHyperbolicGroups, DehnFunctions, EndsOfGroups, GrowthOfGroups, CoarseGeometryOfGroupsDictionary, AsymptoticDimension, ThompsonGroupF and PolyhedralAndCubicalComplexesDictionary, as in the previous review; the change moves no ownership. The four-point condition, slim triangles, the definition of a hyperbolic group, boundaries, quasiconvex subgroups and relative hyperbolicity: the dictionary, cited here. The Milnor–Schwarz lemma: QuasiIsometries. Area and Dehn functions: DehnFunctions. One-dimensional cube complexes: PolyhedralAndCubicalComplexesDictionary, with the realization of §2.1 said to be isometric to them (the human reviewers). The Morse lemma, local geodesics, Dehn presentations and centralizers: also stated by GromovHyperbolicGroups (the human reviewers).

Source independence: changed passages only: 3 passages (the sketches of §§2.3, 3.1, 6.2) compared with 1 source (druțuKapovich18, the only one readable), none shared; largest share bridsonHaefliger99, 7 of 15 locators, unreadable here; no layer added, removed or reordered, so the arrangement was not compared again.

Research link: The headlines are the basic theory of hyperbolic groups of Gromov (1987), as in Bridson–Haefliger (1999) and Druțu–Kapovich (2018, read). They are used by AsymptoticDimension §4.3 on main for finite asymptotic dimension and by GrowthOfGroups for rational growth series. Rests on the README's consumers, on those roadmaps, and on Druțu–Kapovich.

Scope: mainstream mathematics — geometric group theory; headlines in Druțu–Kapovich, *Geometric Group Theory*, AMS Colloquium Publications 63 (2018; authors' file read: Theorem 11.40, Corollary 11.43, Lemma 11.150), Bridson–Haefliger (Springer, 1999), Clay–Margalit (Princeton University Press, 2017), Gromov (MSRI Publ. 8, Springer, 1987); the last three venues as the README gives them, texts unreadable here.

## Filed text

Filed text: none found.

## Not verifiable

- clayMargalit17, Office Hour 9 (§§9.2, 9.4, cited at the sketches of §§3.1 and 6.2): no legal copy; the sketches were checked as mathematics, not against these locators.
- bridsonHaefliger99 (Theorem III.H.1.7 at §3.1, Theorem III.H.1.13 at §5.1): no legal copy; the statements are corroborated by druțuKapovich18, Theorems 11.40 and 11.45.

Automatic checks set aside as false positives: the scan of names in code font — the two names it reports as undeclared here, the one-base-point theorem and the `3δ` theorem, are names of the dictionary's §§3.1 and 3.3, given under "From CoarseGeometryOfGroupsDictionary" with the word "there", not claims about this roadmap's Lean file.

## Source issues

- none

## For the human reviewers

- GromovHyperbolicGroups (open pull request #7168) states the Morse lemma, quasi-isometry invariance, local geodesics, Dehn presentations, the word problem and centralizers as well, and claims them; neither roadmap cites the other and no order between the two is stated.
- PolyhedralAndCubicalComplexesDictionary (open pull request #6414) builds unit-edge graphs as one-dimensional cube complexes; §2.1 here builds the realization of a simple graph itself, and Scope and ownership now says the two are isometric and that the later layers use §2.1.
- Licence: `Suggested.lean` takes the form and names of the definitions of Mathlib pull requests 43723 and 44339 (README References: H. L. Su, K. Hristova), and the README names `lean-coarse-geometry` (D. Kaysin) for §§2.2 and 3.1; neither is a pinned library.
- §2.3: the constant `Real.log 24` and its proof come from no source, as the description says; this review recomputed the argument, with the symmetry step now written out, and found it valid.
- Not tested: the tables of contents of Bridson–Haefliger (largest share of the locators, 7 of 15) and of *Office Hours* could not be read; wording and arrangement were not compared with them.
