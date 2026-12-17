# Review of SingularHermitianMetricsAndL2Methods (pull request #6706 at e8bfcaf)
Folder: `TauCetiRoadmap/RiemannHypothesisForDirichletLFunctions/SingularHermitianMetricsAndL2Methods/`
**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of the 37 lines changed since `750d48d` found no finding. The citation of ArakelovGeometryAndAbelianHeights §§5.1a–5.1d is gone from all three places, so Layer 5 is this roadmap's own again, and every qualifier the change adds to a pairing with ComplexComparisonPartII or PDE agrees with the general section as it stands at this head. One small correction (carried over, nothing to change in this folder) and no format notes; nothing is left for a human to decide.

## C01 — ComplexKahlerGeometry §§3.5a and 4.2a, ComplexComparisonPartII §C7.12 and PDE §3.2a, which the scope and contracts cite, are added by #3027 as well

Two open pull requests add these ids to the same roadmaps; the second to merge renumbers its addition and its citations. The description says that #3027 no longer carries these files once this part is merged and `main` is merged there, so nothing in this folder needs to change while that holds.

## Previous findings

- R01 — repaired: no id 5.1a–5.1d occurs in the README (0 occurrences); the Layer 5 bullet ends at "2.5 and 5.3 use its normal-crossings form"; the left-to bullet and the `From TauCetiRoadmap.ArakelovGeometryAndAbelianHeights` subsection are removed; §5.1 (on `main`) stays cited.
- C01 (description silent on this README's revision) — repaired: the description now says "its Scope and ownership and supplier contracts name, section by section, the general sections … No section of the roadmap is removed or renumbered, and its Layer 5 stays its own".
- C02 (four unqualified pairings) — repaired: "3.3 (a), for empty `Z`, on sublevel sets … in §C7.4", "3.8 for smooth `φ` on `Ω ⊂ ℂ^n`", "6.4, 6.5 and 6.6 for plurisubharmonic weights", "0.4 (b) for closed `γ` with continuous local potentials on compact Kähler `X`".
- C03 (two adders of one id) — not repaired, and not repairable in this folder: repeated as C01.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result |
|---|---|---|---|
| Layer 5 bullet, left-to list, contracts: no citation of ArakelovGeometryAndAbelianHeights §§5.1a–5.1d | the README at this head; the supplier at this head | 5.1a–5.1d: 0 occurrences in the README; supplier Layer 5 runs 5.1–5.10; §5.1 cited at one place and present | repaired |
| 0.4 ↔ §C5.4b: "(a), and (b) for closed `γ` with continuous local potentials on compact Kähler `X`" | `γ` continuous non-closed on a compact non-Kähler `X` | 0.4 (b) asserts compactness and the sup–mean bound; §C5.4b (b) first bullet needs Kähler and closed `γ`, second gives `L¹`-boundedness only | qualifier exact |
| 0.5 ↔ §C5.4c: "except its countable unions" | `E_j = {1/j} ⊂ ℂ` | 0.5 gives one `v` on `U′ ⋐ U` with `⋃E_j ⊂ {v = −∞}`; §C5.4c has three bullets (measure zero, analytic sets, extension), no union | qualifier exact |
| 0.3a ↔ PDE §3.4a: "except the mass bound by sphere means in (a) and the bound uniform on compact sets in (b)" | `u = log|z|`, `n = 1`, `r < R` | here `μ(B_r) ≤ (M(R) − M(r))/(c·log(R/r))`: `2π ≤ (log R − log r)/(c log(R/r))`, `c = 1/2π`, equality; PDE: `μ(K) ≤ ‖Δψ‖_∞‖u‖_{L¹}`; (b) there pointwise `limsup` | qualifier exact |
| 2.1 ↔ §C5.4f: "its representatives when `iΘ_h ≥ 0`"; 2.4 "without its clause on curves" | `h` with `iΘ_h ≥ γ`, `γ = −ω`; a compact curve `C ⊂ X` | 2.1 gives a quasi-psh representative for `iΘ_h ≥ γ`; §C5.4f states existence only for `iΘ_h ≥ 0`; §C5.4f (a) has no `∫_{C̃} c₁ = deg(L|_C)` | qualifiers exact |
| 3.2 ↔ §C7.3: "except the clause of (b) for weakly pseudoconvex `X`" | `η + λ` unbounded on weakly pseudoconvex `X` | 3.2 (b) gives `u ∈ L²_loc`; §C7.3 (a)–(c) all assume `η + ϑ` bounded and `u ∈ L²` | qualifier exact |
| 3.3 ↔ §C7.4: "(a), for empty `Z`, on sublevel sets … and for exhaustions strictly plurisubharmonic outside a compact set" | `X = ℙ² ∖ {p}`, `Z = {q}` (3.3 (b)); `Z = ∅` | §C7.4 (i) is `Z = ∅`, (ii) sublevel sets, (iii) strict outside a compact set; the `ℙ² ∖ {p}` case is in no clause and no longer claimed | qualifier exact |
| 3.8 ↔ §C7.2: "for smooth `φ` on `Ω ⊂ ℂ^n`" | `φ = |z|^{5/2}` on `ℂ` | `Δφ = (25/4)|z|^{1/2} ≥ 0`, `C²` not `C³`: in 3.8, outside §C7.2 ("smooth"); Riemann domains only in 3.8 | qualifier exact |
| 6.3 (c) ↔ §C5.4h (b): "without the embedding of `V′` in `V × ℙ^m`" | `g = (z₁, z₂)` at `0 ∈ ℂ²` | blow-up `V′ ⊂ V × ℙ¹`, `(g)·O_{V′} = O(−E)`: 6.3 (c) states the embedding, §C5.4h (b) only "a proper holomorphic map from a complex manifold" | qualifier exact |
| 6.4–6.6 ↔ §§C7.10–C7.12: "for plurisubharmonic weights" | `φ = log|z₁|² − |z|²`, `H = {z₂ = 0}` | `J(φ|_H) = (z₁) = J(φ)·O_H`; `φ` quasi-psh, not psh: in 6.4, outside §C7.10; §§C7.11, C7.12 say "plurisubharmonic" | qualifier exact |
| 7.1 ↔ §C7.13: "except the analytic singularities of `φ_m` in (d)"; 7.3 ↔ §C7.15: "for compact `X`, except the smoothness of `φ_m` off `V(J(mφ))`" | `m → ∞`; `X′ ⋐ X` | §C7.13 (d) is generation of `J(mφ)` only; §C7.15: compact `X`, `φ ≤ φ_m` (implies `φ_m ≥ φ − C/m`), `ν(φ) − 2n/m ≤ ν(φ_m) ≤ ν(φ)` both, no smoothness clause | qualifiers exact |
| PDE contract: §3.4a "the general statement of 0.3a as paired in Scope and ownership above" | the Layer 0 bullet | the bullet carries the two exceptions; §3.2a's statement (a), (b) is unchanged since `750d48d` (only its route for monotone means changed) | consistent |

The rows for the untouched statements stand as in the previous review, of `750d48d`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Scope, Layer 0 bullet | ComplexComparisonPartII §§C5.4a–C5.4d | yes, at this head | yes, with the stated exceptions (0.4 (b), 0.5) | |
| Scope, Layer 0 bullet; PDE contract | PDE §§3.2a, 3.4a | yes, at this head | yes, with the two stated exceptions for 0.3a | §3.2a also added by #3027 (C01) |
| Scope, Layer 2 bullet | ComplexComparisonPartII §C5.4f | yes | yes: definition, representatives for `iΘ_h ≥ 0`, (a)–(d) | |
| Scope, Layer 3 bullet | ComplexComparisonPartII §§C7.1–C7.6 | yes | yes, with the stated restrictions for 3.2, 3.3, 3.8 | |
| Scope, Layer 3 bullet | ComplexKahlerGeometry §§3.5a, 4.2a | yes, at this head | yes (unchanged since the previous review) | also added by #3027 (C01) |
| Scope, Layer 6 bullet | ComplexComparisonPartII §§C5.4g, C5.4h, C7.9–C7.12 | yes | yes, with the stated restrictions for 6.3 (c), 6.4–6.6 | §C7.12 also added by #3027 (C01) |
| Scope, Layer 7 bullet | ComplexComparisonPartII §§C7.13–C7.15, C5.4i, C5.4j | yes | yes, with the stated exceptions for 7.1 (d), 7.3 | |
| Scope, Layer 5 bullet | ArakelovGeometryAndAbelianHeights §5.1 | yes, on `main` and at this head | yes: logarithmic growth | the only remaining citation of that roadmap's Layer 5 |

- Source locators checked against the text (those the changed bullets rest on): GuedjZeriahi2005 Prop. 1.7 on p. 6 of arXiv v2 (line 255); Demailly1982 Théorème 1.5, Remarque 1.6, Proposition 1.6 (lines 282–304, printed pp. 464–465); DemaillyAMAG (15.1) and (15.2), psh weights (lines 7890, 7901). Seeded sample: 0.4, 2.4, 6.3, 6.5, 6.6 and 7.3 fall in changed bullets and are in the table; no section body changed.
- Cross-roadmap citations resolved: 8 groups (table above), all found at this head or on `main`.
- Record: no layer, heading or item removed or retitled against the merge base; one contract subsection (added by this pull request at an earlier head, never on `main`) removed.
- Changes outside the folder since `750d48d`: `TauCetiRoadmap/PDE/README.md` and `TauCetiRoadmap/PDE/Suggested.lean`, a folder that is the pull request's own; the statements of §§3.2a and 3.4a that this roadmap cites are unchanged. No change outside the pull request's own folders (empty diffstat).
- Dependency check: `depcheck: 40 roadmaps, 134 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed at this head. Elaboration of `Suggested.lean`: no output, exit 0; the file is unchanged, declares nothing and has no `set_option`, so there was no signature to compare and nothing to probe with one tactic.
- Overlap check: read ComplexComparisonPartII (this head), HeightsForLogSingularMetrics and ComplexHessianEquations (`main`); general plurisubharmonic, multiplier-ideal and `L²` theory: owner ComplexComparisonPartII, the forms here corollaries with the stated remainders; good forms and metrics (Layer 5): owner this roadmap, now without a second claimant; log-log regularisation (7.7, 7.8): owner this roadmap.
- Source independence: changed passages only; 4 passages compared (the Layer 0, 2–3, 6 and 7 bullets) with 3 sources (GuedjZeriahi2005, Demailly1982, DemaillyAMAG), none shared (the passages hold no source statement); largest share DemaillyAMAG, as in the previous review; no layer added, removed or reordered, so the arrangement was not compared.
- Research link: Layers 3, 4 and 6–8 state the `L²` methods of Hörmander, Skoda (1972), Demailly (1982, 1992), Ohsawa–Takegoshi, Nadel and Guan–Zhou (2015), in the forms that the formal proof of the Riemann hypothesis for Dirichlet L-functions announced in 2026 uses; rests on the README's References ([FormalProof], [Announcement]).

Scope: mainstream mathematics — complex analytic geometry; headline targets in Demailly, Ann. Sci. ÉNS (4) 15 (1982), Skoda, Bull. SMF 100 (1972), Mumford, Invent. Math. 42 (1977) (venues read on the Numdam and GDZ copies), Guan–Zhou (arXiv:1311.3781; Ann. of Math. 2015 by the README); no cited author is the pull request's author; Tau Ceti has `TauCeti.leviForm`.

## Not verifiable

- The journal of Guan–Zhou's strong openness paper (Ann. of Math. 182, 2015) was not read on the publisher's page; the arXiv text v1 was read.
- Ownership against open pull requests was checked for #3027 and the roadmaps named in the overlap line only.

## Source issues

- none

## For the human reviewers

- none
