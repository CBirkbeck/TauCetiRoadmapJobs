# Review of WrappedFukayaCategoriesDictionary (pull request #9900 at 2e9f21d)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 15 changed lines since `faf3c6c`. Accepted: the rewritten first Check of §2.3 is correct. I recomputed, by hand and numerically, both restricted two-forms on the closed page, the bound `3s² − 6s − 1 ≤ −1`, the value `2 dx₁ ∧ dy₁` at the pole and the outward Liouville field `−3 ∂_φ`, and compared the Check with the definition it tests (GPS24a §1.1, GPS20 Definition 2.14) and with the third Check's orientations. The `strengthened` record is right, every automatic check passes and `Suggested.lean` (untouched) elaborates with `sorry` warnings only. No findings, no small corrections, one optional format note; nothing is left for a human to decide.

## N01 — The truncated disc of the first Check of §2.3 could cite GPS20 Example 2.19

GPS20 Example 2.19 takes as Liouville hypersurface a page minus a neighbourhood `B × D²_δ` of the binding, which on `P` is a disc of the Check's kind. A parenthetical `(GPS20 Example 2.19)` after the sentence on the disc (line 460) would tell the reader that the source, too, uses the truncated page. Optional.

## Previous review

- The previous review read this same head and had no findings; its one format note is N01 above, still open and still optional.
- The remarks it carried on untouched text (§5.4's map `ko → ku`, the question on §10.2) lie outside the change and are not raised again here.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| `z₁` is a chart of the interior of `P` only | boundary point `(1, 0)`, `t = √(1 − r²)` | `dt/dr = −r/t → −∞` as `t → 0`; `dz₁` has rank 1 on `T P` at `t = 0`, rank 2 for `t > 0` | holds | none |
| disc `{|z₁| ≤ ρ}` is a Liouville hypersurface for `α` | `ρ = ½`; `ρ → 1`; `ρ = 0` | `α| = ½r² dθ₁`, `dα = r dr ∧ dθ₁`, `Z = ½r∂_r`, `dr(Z) = ρ/2 > 0`; `ρ = 0` (a point) excluded by `0 < ρ` | holds | none |
| `dα|_P = −cos φ sin φ dφ ∧ dθ₁`, zero on `∂P` | `α|_P = ½cos²φ dθ₁`; `φ = 0`; `r = cos φ` | derivative of `½cos²φ` is `−cos φ sin φ`; `0` at `φ = 0`; equals `r dr ∧ dθ₁ = dx₁ ∧ dy₁` inside | holds | none |
| Reeb field tangent to `P` along `∂P` | `R = 2(∂_(θ₁) + ∂_(θ₂))` on `z₂ = 0` | `α(R) = cos²φ + sin²φ = 1`; `∂_(θ₂) = 0` at `z₂ = 0`, so `R = 2∂_(θ₁)`, tangent to `∂P` | holds | none |
| `(3 − x₂)α` is a contact form of the same structure | `x₂ ∈ [−1, 1]` on `S³` | factor in `[2, 4]`, positive | holds | none |
| `d((3 − x₂)α)|_P = ½(3s² − 6s − 1) cos φ dφ ∧ dθ₁` | `f = ½(3 − s)cos²φ` at `φ = 0, 0.3, 0.7, 1.2, 1.5` | `f′`: `−0.5000, −1.1995, −1.3845, −0.7222, −0.1415`; formula: the same five values | holds | none |
| `3s² − 6s − 1 ≤ −1` on `[0, 1]` | `s = 0`, `s = 1`, derivative | `−1`, `−4`; `6s − 6 ≤ 0`, so decreasing from `−1` | holds | none |
| at the pole the form is `2 dx₁ ∧ dy₁` | `cos φ dφ ∧ dθ₁ = −(1/s) dx₁ ∧ dy₁`, `s = 1` | `½ · (−4) · (−1) = 2` | holds | none |
| Liouville field `−3∂_φ` on `∂P`, outward | `Z = (f/f′)∂_φ` at `φ = 0`; `P = {φ ≥ 0}` | `f(0) = 3/2`, `f′(0) = −½`, ratio `−3` (numerically `−3.0000`); `−∂_φ` leaves `P` | holds | none |
| agreement with the third Check's orientations | `(1, 0)`: `(∂_(θ₁), ∂_φ) = (∂_(y₁), ∂_(x₂))`; the pole | rescaled form: `−½ dφ ∧ dθ₁ = +½` on `(∂_(y₁), ∂_(x₂))`; `+2` on `(∂_(x₁), ∂_(y₁))`: positive on the oriented page | holds | none |
| the Check against the definition opening §2.3 | GPS24a §1.1 (form on `∂∞X̄`); GPS20 Def. 2.14 (form near `F₀`) | `(3 − x₂)α` is defined on all of `S³`: both readings met; `α` itself fails since `dα|_(∂P) = 0` | holds | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §2.3 | ContactGeometry Layer 2 | yes, on `main` | yes | Reeb dynamics, with the Reeb field under rescaling (§2.1): the Check's Reeb tangency and the rescaled form |
| §2.3 | ContactGeometry §5.4 | yes, on `main` | yes | strict Legendrian neighbourhoods, for the second Check (unchanged) |

- Source locators read at the text: 4 (GPS24a §1.1, GPS24a line 250–253; GPS20 Definition 2.14, line 563–568; Definition 2.17, line 596–605; Example 2.19, line 619–627). No target of the seeded sample lies in the changed or affected text, and the changed passage has no locator flagged unverified.
- Affected text: the definitions of §2.3 are unchanged; the third Check, which shares the open book, agrees with the new first Check (row above). No roadmap on `main` cites this roadmap's §2.3 or Layer 2.
- Elaboration of `Suggested.lean` (untouched): five `sorry` warnings, nothing else. No statement is added or changed, so no one-tactic probe was due.
- Automatic checks, run again at this head: all pass, 0 supplier gaps; `depcheck: 168 roadmaps, 1152 edges, 0 problem(s)`; `sections: 0 finding(s) against faf3c6c9239e`.
- Record: same 10 layers and headings at the merge base and the head; no Lean declaration removed, added or restated. Outside the folder only the pull request's own record file changed. It classifies §2.3 as `strengthened` and the check reads it so: correct, the Check asserts three statements where it asserted one (and no longer the false one).
- Pull-request text against the head: title and description agree with the diff and with the recomputation (including `½r∂_r = −½cot φ ∂_φ`, unbounded at `∂P`). The other open pull request that touches this roadmap's folder merges cleanly with this one.
- Filed text: none found.

Overlap check: read SymplecticContactAndFloerTopologyDictionary, ContactGeometry, DGFloer, CotangentLagrangian, FukayaTheory, SeveralComplexVariablesDictionary; nothing shared. The change adds no object.

Source independence: changed passages only: 1 passage (the first Check of §2.3) compared with 2 sources (GPS20 Definitions 2.14, 2.17 and Example 2.19; GPS24a §1.1), none shared; the Check is a computation the sources do not contain. Largest share GPS24a, as in the previous report (83 of 321 source-key mentions); contents not compared, since no layer is added, removed or reordered.

Research link: §2.3's Liouville hypersurfaces, Liouville pairs and open books are the stops of the partially wrapped Fukaya categories of Ganatra–Pardon–Shende (2020, 2024), whose sectorial descent, with Nadler–Shende (2020) and Côté–Kuo–Nadler–Shende (2022), the roadmap gives the vocabulary for; rests on the README's Summary and GPS20 §2, GPS24a §1.1 as read.

Scope: mainstream mathematics — corrects a Check, adds no target; headline sources GPS20 (Publ. Math. IHÉS 131, 2020), GPS24a (J. Amer. Math. Soc. 37, 2024), GPS24b (Ann. of Math. 199, 2024), Eli18 (Proc. Sympos. Pure Math. 99, 2018), KS90 (Springer Grundlehren 292, 1990); venues read in GPS20, GPS24a, CKNS and Gui23 bibliographies.

## Not verifiable

- KS90: settled as uncertified, no legal copy; the change touches none of its locators.

## Filed text

Filed text: none found.

## Source issues

- none

## For the human reviewers

- none
