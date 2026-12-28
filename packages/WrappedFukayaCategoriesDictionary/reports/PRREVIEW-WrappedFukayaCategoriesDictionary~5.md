# Review of WrappedFukayaCategoriesDictionary (pull request #9900 at 2e9f21d)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 15 changed lines since `faf3c6c`. Accepted: the new first Check of §2.3 is correct. I recomputed both restricted forms on the closed page, the bound `3s² − 6s − 1 ≤ −1`, the value `2 dx₁ ∧ dy₁` at the pole and the outward field `−3 ∂_φ`, and checked them against the third Check's orientations and against the sources of the definition (GPS24a §1.1, GPS20 Definition 2.14). The `strengthened` record is right, every automatic check passes, and `Suggested.lean` (untouched) elaborates with only `sorry` warnings. There are no findings and no small corrections, one optional format note, and nothing left for a human to decide.

## N01 — The truncated disc of the first Check of §2.3 could cite GPS20 Example 2.19

GPS20 Example 2.19 takes as its Liouville hypersurface a page minus a neighbourhood `B × D²_δ` of the binding, for an open book in the normal form of Definition 2.17. On `P` that is the disc of the Check, with `ρ = √(1 − δ²)`. A parenthetical `(GPS20 Example 2.19)` after the disc's sentence (line 460) would show the reader that the source also uses the truncated page, not the closed one. This is optional.

## Previous review

- The previous review, of another pull request on this roadmap, had no findings.
- Its C01, on the Lyu15 locators, is repaired on `main`. §7.1 (line 1197) now says that "for one-object categories, that is `A∞`-algebras, they are the morphisms with two arguments of Lyu15 §0.25", and the DGAInfinity contract (line 1999) says the same.
- Its C02 concerned that pull request's description and does not apply here.
- D01 stands, in untouched text. §5.4 (line 870) still builds `c : ko → ku`, and GeneralizedCohomology at this head still does not state it.
- The question on §10.2 (NS20 Lemma 9.1 and the stable range of §5.4) stands, in untouched text.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| `z₁` is a chart of the interior of `P` only | binding point `(1, 0)`, where `T P = ⟨∂_(y₁), ∂_(x₂)⟩` | `dz₁(∂_(x₂)) = 0`: rank 1 at `t = 0`, rank 2 for `t > 0` | holds | none |
| disc `{|z₁| ≤ ρ}` is a Liouville hypersurface for `α` | `ρ = ½`; `ρ = 0` | `α| = ½r² dθ₁`, `dα = dx₁ ∧ dy₁`, `Z = ½r∂_r`, `dr(Z) = ¼ > 0`; `ρ = 0` gives a point, which `0 < ρ` excludes | holds | none |
| `dα|_P = −cos φ sin φ dφ ∧ dθ₁`, zero on `∂P` | numerical pullback at `φ = 0, 0.3, 0.7, 1.2, 1.5` | `0, −0.2823, −0.4927, −0.3377, −0.0706` from both the pullback and the formula | holds | none |
| Reeb field tangent to `P` along `∂P` | `R = 2(∂_(θ₁) + ∂_(θ₂))`; point `(0.6, 0.8)` | `α(R) = 1.000`; on `z₂ = 0`, `R = 2∂_(θ₁)`, tangent to `∂P` | holds | none |
| `(3 − x₂)α` is a contact form for the same structure | `|x₂| ≤ 1` on `S³` | the factor lies in `[2, 4]`, so it is positive | holds | none |
| `d((3 − x₂)α)|_P = ½(3s² − 6s − 1) cos φ dφ ∧ dθ₁` | `φ = 0, 0.3, 0.7, 1.2, 1.5` | `−0.5000, −1.1995, −1.3845, −0.7222, −0.1415` from both; by hand, `d/dφ[(3 − s)cos²φ] = cos φ(3s² − 6s − 1)` | holds | none |
| `3s² − 6s − 1 ≤ −1` on `[0, 1]` | `s = 0, 1`; derivative | values `−1`, `−4`; `6s − 6 ≤ 0`; sampled maximum `−1` | holds | none |
| the rescaled form is `2 dx₁ ∧ dy₁` at the pole | chart `z₁`, `t = √(1 − |z₁|²)`, at `z₁ = 0` | `(3 − 1) dx₁ ∧ dy₁ + df ∧ ½r² dθ₁`, last term `0` at `r = 0`; numerically `2.0000` | holds | none |
| Liouville field `−3∂_φ` on `∂P`, outward | `f = ½(3 − s)cos²φ`, `Z = (f/f′)∂_φ` at `φ = 0` | `f(0) = 3/2`, `f′(0) = −½`, so `Z = −3∂_φ`; numerically `−3.0000`; `P = {φ ≥ 0}`, so outward | holds | none |
| agreement with the third Check's orientations | `(1, 0)`: `(∂_(θ₁), ∂_φ) = (∂_(y₁), ∂_(x₂))`; pole `(∂_(x₁), ∂_(y₁))` | the rescaled form gives `+½` on `(∂_(y₁), ∂_(x₂))` and `+2` at the pole: positive on the oriented page | holds | none |
| the Check's conclusion against the definition opening §2.3 | GPS20 Def. 2.14 (form near `F₀`); GPS24a §1.1 (form on `∂∞X̄`) | `(3 − x₂)α` is defined on all of `S³`, so both readings are met | holds | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §2.3 | ContactGeometry Layer 2 | yes, unchanged from `main` | yes | the Reeb field (`α(R) = 1`, `ι_R dα = 0`) and its rescaling law (§2.1): the new Check's Reeb tangency and the positive multiple `(3 − x₂)α` |
| §2.3 | ContactGeometry §5.4 | yes | yes | strict Legendrian neighbourhoods, for the second Check (unchanged) |

- Source locators read at the text: 4. They are GPS24a §1.1 (Liouville pair, GPS24a line 250–253), GPS20 Definition 2.14 (line 563–568), Definition 2.17 (line 596–605) and Example 2.19 (line 619–627). None of the seeded sample falls in the changed passage, and the changed passage has no locator flagged unverified.
- Venues: GPS20 was read in GPS24a [39] (line 5927); GPS24a and GPS24b in CKNS [11]–[12] (lines 1740–1743); Eli18 in GPS20 [19] (line 4887); KS90 in Gui23 [31] (line 9398). No author of a cited source matches the pull request's author.
- Affected text: inside the README, §2.3 is cited at lines 656, 666, 688, 694, 705, 1270 and 1756, always for its definitions, which are unchanged. No roadmap on `main` or at an open head cites WrappedFukayaCategoriesDictionary §2.3 or Layer 2.
- Elaboration of `Suggested.lean` (untouched): five `sorry` warnings and nothing else. `IsWeinstein` elaborates without `[FiniteDimensional ℝ E]`, but every theorem using it carries that binder, so no statement changes.
- Automatic checks: the gate is OK on every check, with 0 supplier gaps. The dependency check reports `depcheck: 168 roadmaps, 1152 edges, 0 problem(s)` and the section check `sections: 0 finding(s) against faf3c6c9239e`.
- Record: the merge base and the head have the same 10 layers and the same headings, and only the first Check of §2.3 changed. Outside the folder only the record file changed. It says `strengthened` and the check reads it so; that is right, since the Check now asserts three statements where it asserted one.
- Pull-request text, read sentence by sentence against the head: the title and the parts on what was wrong, what changes, and the checks agree with the diff and with my recomputation. One example is the chart field `½ r ∂_r = −½ cot φ ∂_φ`, which is unbounded at `φ = 0`. #6810, the other open pull request listed as changing this roadmap, carries `main`'s text of this README unchanged.
- Filed text: none found.

Overlap check: read SymplecticContactAndFloerTopologyDictionary, ContactGeometry, DGFloer, CotangentLagrangian, FukayaTheory, SeveralComplexVariablesDictionary; nothing shared. The change adds no object, and none of these states open books or Liouville hypersurfaces; SymplecticContactAndFloerTopologyDictionary cites this roadmap's §§1.1, 3.1, 4.1, 6.2, 9.3 and 9.5.

Source independence: changed passages only. One passage (the first Check of §2.3) was compared with 2 sources (GPS20 Definitions 2.14 and 2.17 and Example 2.19; GPS24a §1.1), and no wording is shared: the Check is a computation in the roadmap's own terms. The largest share of citations is GPS24a, 83 of 321 source-key mentions. Contents were not compared again, since no layer is added, removed or reordered.

Research link: §2.3's Liouville hypersurfaces, Liouville pairs and open books are the stops of the partially wrapped Fukaya categories of Ganatra–Pardon–Shende (2020, 2024; GPS20 Definitions 2.14, 2.17, Example 2.19; GPS24a §1.1). The roadmap is the vocabulary of their sectorial descent and of Nadler–Shende (2020) and Côté–Kuo–Nadler–Shende (2022); this rests on the README's Summary and the sources read.

Scope: mainstream mathematics — corrects a Check, adds no target; headline sources GPS20 (Publ. Math. IHÉS 131, 2020), GPS24a (J. Amer. Math. Soc. 37, 2024), GPS24b (Ann. of Math. 199, 2024), Eli18 (Proc. Sympos. Pure Math. 99, 2018), KS90 (Springer Grundlehren 292, 1990); venues read in GPS20, GPS24a, CKNS and Gui23 bibliographies.

## Not verifiable

- KS90: settled as uncertified, with no legal copy; the change does not touch its locators.

## Filed text

Filed text: none found.

## Source issues

- none

## For the human reviewers

- none
