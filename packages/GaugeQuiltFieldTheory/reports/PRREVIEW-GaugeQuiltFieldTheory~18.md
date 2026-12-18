# Review of GaugeQuiltFieldTheory (pull request #7146 at f4c3671)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 26 changed lines since `84200f8`. This folder is unchanged since the head the previous review read; what changed is CerfTheory, its new supplier, so every CerfTheory section that §3.1 cites was read again at this head, with the Gay–Kirby and Wehrheim–Woodward locators and the record against the merge base. Each cited section still states what §3.1 uses, under the same hypotheses, and the supply runs one way. Accepted: no finding, one small correction (the previous review's, not repaired: the definition of a generic path is in CerfTheory §2.4, which §3.1 does not cite), no format note, one question for the author, nothing for a human to decide.

## C01 — The generic path that §3.1 uses is defined in CerfTheory §2.4, which §3.1 does not cite

The one-parameter bullet of §3.1 (line 272) cites "CerfTheory §§1.2, 2.3 and 2.5"; the *Needs:* line (line 279) and the CerfTheory supplier contract (line 456) add only §2.2. The bullet's statement uses CerfTheory's notion of a generic path and describes its events (a pair of indices `k`, `k + 1` born or dying, two values crossing with distinct speeds), and the route uses that the critical points continue smoothly between exceptional times, so that separating levels can be chosen.

All of this is CerfTheory §2.4: the definition `IsGenericPath`, its Folds clause and its continuation clause. §2.5 uses "generic path" without defining it. A reader who follows the citations to learn what a generic path is, or which events it allows, does not find it in the sections named. Adding §2.4 to the bullet's parenthesis, to the *Needs:* line and to the supplier contract would close this.

## Questions for the author

- Another open pull request of the same author changes `TauCetiRoadmap/CerfTheory/README.md` from the text on `main`, where CerfTheory still cites GaugeQuiltFieldTheory §3.1 as the owner of the absolute one-parameter theorem and of the connected-level-set theorem (its §§2.3, 2.5 and 3.5 and its scope paragraph on `main`). Once this change is on `main`, any such line surviving a rebase would make the two roadmaps cite each other. Does the rebase drop every one of them? The other head's files were not available to this review, so no trial merge was made.

## Previous findings

- The previous report had no finding. Its small correction C01 (CerfTheory §2.4 not cited) is not repaired: lines 272, 279 and 456 are as they were. It is repeated above and does not block.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §3.1 bullet 1: excellent functions open and dense (CerfTheory §1.2) | `([0,1];{0},{1})`, `f = x`, `f_ε = x + ε` | `f_ε(0) = ε ≠ 0`: not a triad function; openness only inside the triad space, as CerfTheory §1.2 says | agrees | none |
| §3.1 bullet 1: birth, normal form `c + x₁³ + σx₁ + Q_k` (CerfTheory §2.2) | `f_t = 1/2 + (x³ − sx)/(2(1−s))`, `s = 0.12` | crit. pts `±0.2`; at `0.2`: `f″ = 1.2/1.76 = 0.68 > 0`, value `0.4909`; at `−0.2`: value `0.5091`; `σ = −s`, `σ′ < 0` | lower index has lower value; birth sign as CerfTheory Conventions 7 | none |
| §3.1 bullet 1 at `m = 3` | `Q_k`, `k = 0, 1, 2` | `k = 1`: indices 1, 2; `k = 0`: a local minimum, a level gains an `S²` component; `k = 2`: a local maximum | only `k = 1` on connected-level paths; matches one- and two-handle pieces | none |
| §3.1 bullet 1: generic paths dense, open, joining (CerfTheory §2.5) | fixed ends, `U = ∅` | §2.5: approximation with `G = F` for `t ≤ 0`, `t ≥ 1`; openness among paths with given ends; joining by the segment | stated as in the supplier | C01 |
| §3.1 bullet 1: "cross with distinct speeds" | CerfTheory §2.3 transversality, §2.4 definition | `(δ∘F)′(t₀) ≠ 0` iff `∂_t F(t₀,p) ≠ ∂_t F(t₀,q)`; clause of `IsGenericPath` | agrees; the defining section is §2.4 | C01 |
| §3.1 bullet 2: connected level sets (CerfTheory §3.5; Gay–Kirby Thm 1.4) | hypotheses on each side | here: `W` connected, `m ≥ 3`, `V₀, V₁ ≠ ∅`; CerfTheory §3.5: the same; Gay–Kirby: `m > 2`, connected cobordism, `F₀, F₁ ≠ ∅`, no orientation (§4 data (1)) | agree | none |
| §3.1: "every bordism of Layer 0 … applies for `m = 3`" | `Y = [0,1] × T²` | §0.1: `Y` compact connected oriented, ends closed connected surfaces; projection excellent, all levels `T²`; `3 ≥ 3` | true | none |
| §3.1: a generic path "need not keep the level sets connected" | Wehrheim–Woodward, remarks on the proof of Thm 2.2.11 | the remarks say a homotopy between Morse functions with connected fibers need not have connected fibers, and cite Gay–Kirby for one that has | supported | none |
| References: Gay–Kirby Thm 1.4; Cerf Ch. I §3.1 | statement at the locator | Thm 1.4: uniqueness, fiber-connected homotopy for `m > 2`, on p. 3 of arXiv v5 | locators correct | none |

Supplier citations of the changed sections:

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §3.1 | CerfTheory §1.2 | yes, at this head | yes: excellent functions open and dense in the relative triad space; `U = ∅` is the absolute triad | names this §3.1 as consumer |
| §3.1 | CerfTheory §2.2 | yes | yes: `f_t∘φ_t⁻¹ = c(t) + x₁³ + σ(t)x₁ + Q_k(x′)`, `σ(t₀) = 0`, `σ′(t₀) ≠ 0` | statement unchanged since the last head; only its route was reworded |
| §3.1 | CerfTheory §2.3 | yes | yes: `ℱ¹` of codimension one in `ℱ^(≤1)` by local defining functions; transversality as distinct speeds | |
| §3.1 | CerfTheory §2.5 | yes | yes: generic approximation with fixed ends, openness, joining, for `U = ∅` | "generic path" is defined in §2.4 (C01) |
| §3.1 | CerfTheory §3.5 | yes | yes: connected `W`, `m ≥ 3`, `V₀, V₁` nonempty; generic path with connected level sets | route by Gay–Kirby Lemma 4.10 and Thm 4.5 kept there |
| §3.1 | GeometricTopology §1.3, §1.3.1 | yes (`main`) | yes: handle attachment; Morse functions on compact manifolds with boundary | unchanged citation in a rewritten line |
| Layer 3 Dependencies | CerfTheory §§2.5, 3.5 | yes | yes | coarse summary of §3.1's *Needs:* |
| Scope; supplier contract | CerfTheory §§1.2, 2.2, 2.3, 2.5, 3.5 | yes | yes | CerfTheory's downstream paragraph at this head names the same sections |

- Source locators checked against the text: 5 (Gay–Kirby Thm 1.4 and §4 data (1), `gay-kirby-morse2` lines 74–78 and 786–788; Wehrheim–Woodward Remark 2.2.3, Lemma 2.2.5, Thm 2.2.11 with its remarks, `ww-coprime` lines 233, 265, 383–400).
- Seeded sample: §3.1 (changed) and §0.1 (used by the new sentence on Layer 0 bordisms) checked; the other thirteen sampled targets lie in untouched, unaffected text and were not read again.
- Record against the README at `84200f8`: 6 layers, none removed, retitled or added; §3.1 keeps its id and subject and both theorem statements stay in it, as results consumed from the roadmap that now owns them. No `*In Tau Ceti:*` line touched; `Suggested.lean` unchanged.
- Cross-roadmap citations resolved: 8 rows (table). At this head CerfTheory, HeegaardFloer and MorseNovikov name this roadmap only as a consumer; no other roadmap on `main` cites §3.1 for the Cerf theorems.
- Dependency check: `depcheck: 44 roadmaps, 153 edges, 0 problem(s)`; no UPWARD, CYCLE or moved line.
- Automatic checks: all passed; the one note is the bare `import Mathlib`, never a finding. Elaboration of `TauCetiRoadmap/GaugeQuiltFieldTheory/Suggested.lean`: three `sorry` warnings (lines 59, 67, 78), nothing else. The head merges cleanly with `main`.
- Changes outside the pull request's own four roadmap folders: none. The title and description agree with this folder's change at this head.
- Overlap check: read InstantonFloerTheory, FukayaTheory, HeegaardFloer, CerfTheory, WrappedFukayaCategoriesDictionary; the one shared object is the one-parameter Cerf theorem with its connected-level-set form, owned by CerfTheory.

Downstream-use check: not run (review of the change).

Source independence: 5 passages compared (changed passages only) with 2 sources (`ww-coprime`, `gay-kirby-morse2`); the longest shared run is 3 words and no passage follows a source clause by clause. The largest share of the README's source locators is Wehrheim–Woodward (coprime), untouched by the change. The arrangement was not compared: the diff adds, removes and reorders no layer.

Research link: Layers 1–5 plan the Floer field theory of Wehrheim–Woodward (2016/2020) for coprime rank and degree, with the orientations of Wehrheim–Woodward (2015) and the functors of Ma'u–Wehrheim–Woodward (2016). Their rank-two surface moduli feed InstantonFloerTheory toward the Atiyah–Floer statement of Daemi–Fukaya–Lipyanskiy (2021). This line rests on the README's sources and its downstream consumers.

Scope: mainstream mathematics — the change adds no section or target. Headline source: Wehrheim–Woodward, Indiana Univ. Math. J. 69 (2020), per the NSF public-access record. The changed text's sources are Gay–Kirby, Geom. Topol. 19 (2015), per the MSP page, and Cerf, Publ. Math. IHÉS 39 (1970), read on Numdam. No author matches the pull request's author.

## Not verifiable

- The head of the other open pull request that changes CerfTheory: its files were not among those given, so its interaction with this change is a question above.
- The printed page 24 of Cerf's Chapter I, §3.1 was not read again this round; the reference entry that carries it is reworded only in its closing clause.

## Source issues

- none

## For the human reviewers

- none
