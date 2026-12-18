# Review of GaugeQuiltFieldTheory (pull request #7146 at fa179e2)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 26 changed lines since `84200f8`. The change makes §3.1 consume CerfTheory for the one-parameter Cerf theorem on absolute triads and for its connected-level-set form, where it previously owned both. Every new citation resolves at this head to a section that states what §3.1 uses, with the same hypotheses. The rewritten statements were checked against Gay–Kirby, Cerf and Wehrheim–Woodward, and the dropped hypothesis "oriented" is not needed (Gay–Kirby §4 assumes no orientation). No finding. One small correction: the definition of a generic path is in CerfTheory §2.4, which the text does not cite. No format note, and nothing is left for a human to decide.

## C01 — The generic path that §3.1 uses is defined in CerfTheory §2.4, which §3.1 does not cite

The one-parameter bullet of §3.1 (line 272) cites "CerfTheory §§1.2, 2.3 and 2.5". The *Needs:* line (line 279) and the CerfTheory supplier contract (line 456) add only §2.2. The bullet's statement relies on CerfTheory's notion of a generic path. So does the description of its events: a pair of indices `k`, `k + 1` born or dying, or two values crossing with distinct speeds. The route also uses that notion: between exceptional times the critical points continue smoothly, so separating levels can be chosen.

These are CerfTheory §2.4: the definition `IsGenericPath`, its Folds clause and its continuation clause. §2.5 uses "generic path" but does not define it. A reader who follows the citations to find what a generic path is, or which events it allows, does not find it in the sections named. Adding §2.4 to the bullet's parenthesis, to the *Needs:* line and to the supplier contract would close this. Adding §2.7 too would also work: it is Cerf's isotopy lemma for excellent paths, which gives the "equivalent between consecutive exceptional times" step.

## Previous findings

- The previous report on this folder had no finding. Its one small correction was about the description of a different pull request and does not apply here.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §3.1 bullet 1: excellent functions open and dense (CerfTheory §1.2) | `([0,1];{0},{1})`, `f = x`, `f_ε = x + ε` | `x` excellent; `f_ε(0) = ε ≠ 0`, so `f_ε` lies outside the triad space; openness holds only inside that space, as both texts say | agrees with CerfTheory §1.2 | none |
| §3.1 bullet 1: birth with normal form `c + x₁³ + σx₁ + Q_k` (CerfTheory §2.2) | triad path `f_t = 1/2 + (x³ − sx)/(2(1−s))`, `s = t − 1/2`, at `s = 0.12` | crit. pts `±0.2`; `x=0.2`: `f″=0.68>0`, index 0, value `0.4909`; `x=−0.2`: index 1, value `0.5091`; `σ=−s`, `σ′=−1<0`: birth | lower index has lower value; birth sign as CerfTheory Conv. 7 | none |
| §3.1 bullet 1 at `m = 3` | `Q_k` for `k = 0, 1, 2` | `k=1`: indices 1, 2; `k=0`: a local minimum, so a level has an `S²` component; `k=2`: a local maximum | only `k=1` occurs on connected-level paths, matching WW's 1- and 2-handles | none |
| §3.1 bullet 1: generic paths dense and open, joining (CerfTheory §2.5) | ends fixed vs free | CerfTheory §2.5: dense with `G = F` for `t ≤ 0`, `t ≥ 1`; open among paths with given ends; joining by the segment | stated as in the supplier | C01 (§2.4) |
| §3.1 bullet 2: connected level sets (CerfTheory §3.5, Gay–Kirby Thm 1.4) | hypotheses on each side; orientation | GQFT: connected `W`, `m ≥ 3`, `V₀, V₁ ≠ ∅`; CerfTheory §3.5: same; GK Thm 1.4: `m > 2` with §4 data (1), connected, `F₀, F₁ ≠ ∅`, no orientation | agree; dropping "oriented" supported | none |
| §3.1 "every bordism of Layer 0 … applies for `m = 3`" | §0.1 objects and morphisms; `Y = [0,1] × T²` | §0.1: ends closed connected oriented surfaces, `Y` compact connected oriented 3-manifold; projection is excellent with `T²` levels | true; `3 ≥ 3` | none |
| §3.1 route: WW Morse data meet §3.5's hypotheses | WW Def. 2.2.1(a)(i)–(iv) | (ii) connected levels, (iii) distinct critical values, (iv) `b₀, b_m` regular; `(f − b₀)/(b_m − b₀)` is a triad function | hypotheses met | none |
| §3.1 "a generic path … need not keep the level sets connected" | WW remarks on proof of Thm 2.2.11 | WW states that a homotopy between connected-fiber Morse functions need not have connected fibers | supported | none |
| References: Cerf Ch. I §3.1, p. 24; Gay–Kirby Thm 1.4 | page header, statement | printed p. 24 has the description of the excellent stratum and properties 1°, 2°; GK Thm 1.4 is on p. 3 of arXiv v5 | locators correct | none |

Supplier citations of the changed sections:

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §3.1 | CerfTheory §1.2 | yes, at this head | yes: excellent functions open and dense in the relative triad space; `U = ∅` is the absolute triad | names GaugeQuiltFieldTheory §3.1 as consumer |
| §3.1 | CerfTheory §2.2 | yes | yes: `f_t∘φ_t⁻¹ = c(t) + x₁³ + σ(t)x₁ + Q_k(x′)`, `σ(t₀)=0`, `σ′(t₀)≠0` | smooth chart a target there; `C^(k+1)` from Tau Ceti |
| §3.1 | CerfTheory §2.3 | yes | yes: `ℱ¹` codimension one in `ℱ^(≤1)` by local defining functions, absolute and relative | |
| §3.1 | CerfTheory §2.5 | yes | yes: generic approximation with fixed ends, openness, joining, for `U = ∅` | "generic path" is defined in §2.4 (C01) |
| §3.1 | CerfTheory §3.5 | yes | yes: connected `W`, `m ≥ 3`, `V₀, V₁` nonempty; generic path with connected level sets | route by GK Lemma 4.10, Thm 4.5 kept there |
| §3.1 | GeometricTopology §1.3, §1.3.1 | yes (`main`) | yes: handle attachment; Morse functions on compact manifolds with boundary | unchanged citation in a rewritten line |
| Layer 3 Dependencies | CerfTheory §§2.5, 3.5 | yes | yes | coarse summary of §3.1's *Needs:* |
| Scope; supplier contract | CerfTheory §§1.2, 2.2, 2.3, 2.5, 3.5 | yes | yes | CerfTheory's scope at this head claims exactly these |

- Source locators checked against the text: 9 (WW Definitions 2.2.1, 2.2.2, 2.2.9, Remark 2.2.3, Lemma 2.2.5, Theorems 2.2.11 and 2.2.13 with the remarks on the proof, `ww-coprime` lines 190–461; Gay–Kirby Thm 1.4 and §4 data (1), `gay-kirby-morse2` lines 65–78, 786–788, 1948–1953; Cerf Ch. I §3.1, `cerf-stratification` lines 680–751).
- Seeded sample: §3.1 (changed) and §0.1 (affected by the new sentence on Layer 0 bordisms) checked. The other thirteen sampled targets are in untouched, unaffected text and were not re-read.
- Record against the README at `84200f8`: 6 layers, none removed, retitled or added. §3.1 keeps its id and subject, and both theorem statements stay in it, now as consumed results. On `main`, CerfTheory §2.5's relative theorem with `U = ∅` already restated GQFT §3.1's absolute theorem, so the change removes a double ownership. No `*In Tau Ceti:*` line was touched.
- Cross-roadmap citations resolved: 8 rows (table). No roadmap on `main` other than CerfTheory, and none of the 42 open roadmap folders, cites GaugeQuiltFieldTheory §3.1 for the Cerf theorems. At this head CerfTheory cites neither GQFT nor HeegaardFloer as a supplier. HeegaardFloer F0–F3, still cited by GQFT, are unchanged.
- Dependency check: `depcheck: 40 roadmaps, 134 edges, 0 problem(s)`, with and without `--movable`; no UPWARD, CYCLE or moved line. Both roadmaps are on `main`.
- Automatic checks: all passed; the only note is the bare `import Mathlib`, which is never a finding. Elaboration of `TauCetiRoadmap/GaugeQuiltFieldTheory/Suggested.lean` (unchanged by the pull request): three `sorry` warnings (lines 59, 67, 78), nothing else.
- Changes outside the pull request's own roadmap folders: none.
- Overlap check: read InstantonFloerTheory, FukayaTheory, HeegaardFloer, CerfTheory, DGFloer, WrappedFukayaCategoriesDictionary (also MorseTheory, GeometricTopology). The one shared object is the one-parameter Cerf theorem with its connected-level-set form, owned by CerfTheory. DGFloer's birth/death analysis concerns Floer data paths, a different object.

Downstream-use check: not run (review of the change).

Source independence: 9 passages compared (changed passages only) with 3 sources (`ww-coprime`, `gay-kirby-morse2`, `cerf-stratification`). The longest shared run is 3 words, and no passage follows a source clause by clause. The largest share of the README's source mentions is Wehrheim–Woodward (coprime), about 48 of 80, untouched by the change. The arrangement was not compared: the diff adds, removes and reorders no layer.

Research link: Layers 1–5 plan the Floer field theory of Wehrheim–Woodward (2016/2020) for coprime rank and degree, with the orientations of Wehrheim–Woodward (2015) and the functors of Ma'u–Wehrheim–Woodward (2016). Their rank-two surface moduli feed InstantonFloerTheory toward the Atiyah–Floer statement of Daemi–Fukaya–Lipyanskiy (2021). This line rests on the README's sources and its downstream consumers.

Scope: mainstream mathematics — the change adds no section or target. Headline source: Wehrheim–Woodward, Indiana Univ. Math. J. 69 (2020), per the NSF public-access record. The changed text's sources are Gay–Kirby, Geom. Topol. 19 (2015), per the MSP page, and Cerf, Publ. Math. IHÉS 39 (1970), read on Numdam. No author matches the pull request's author.

## Not verifiable

- The venue of Ma'u–Wehrheim–Woodward was not confirmed; the change does not touch the passages that cite it.

## Source issues

- none

## For the human reviewers

- none
