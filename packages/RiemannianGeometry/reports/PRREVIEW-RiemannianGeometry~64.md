# Review of RiemannianGeometry (pull request #9035 at 4113bca)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 55 changed lines since `2115292`. The added §1.4 is a supplier addition for RicciFlatManifoldsAndSpecialHolonomyDictionary on the Riemannian holonomy group and the holonomy principle. Each of its statements was checked against SmoothBundlesConnections B3.3, B5.0 and B5.2 and §§1.2–1.3, computing the conjugation, naturality and scaling laws, both directions of the principle and the three Checks; there is no finding. Accepted, with one small correction (a clause on the closure of the holonomy group) and two format notes, none blocking; for the human reviewers there is only the untested largest-share source, which the change does not cite.

## C01 — The cone Check's last clause suggests that stating the holonomy principle for the closure of the group would change it, but it would not

In the third Check of §1.4 (line 558), the cone with irrational β shows that the holonomy group need not be closed, "and the holonomy principle is stated for the group, not its closure". A reader would take this to mean that the closure gives a different, wrong criterion. In fact a tensor fixed by every element of a subgroup of `O(T_x M)` is fixed by every element of its closure, since the action on a tensor space is continuous and fixed sets are closed. On this very cone the dense cyclic group and `SO(2)` both fix exactly the multiples of the area form among 2-forms, and only 0 among vectors. Would "so the holonomy group need not be closed; its closure fixes the same tensors, so the holonomy principle may be read with either" say what is meant?

## N01 — The new section's Tau Ceti input and its consumer are not in the roadmap's lists

§1.4's *Needs:* names Tau Ceti `TauCeti.OrthonormalFrameBundle`, which `### From Tau Ceti` does not list, and `## Downstream consumers` does not name RicciFlatManifoldsAndSpecialHolonomyDictionary, which uses §1.4 in its §§6.1 and 6.2. One line in each list would keep the record complete.

## N02 — Untouched text: R4.10, R5a.4, R5a.5 and R5d cite no source

This point is carried from the previous review and lies outside this change. These four sections (README lines 2288, 2755, 2852 and 3432) still carry no locator into the literature. A locator for the standard notions would let a reader compare their generality and conventions with a text.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result |
|---|---|---|---|
| §1.4 definition: holonomy h of frame u gives transport `u h u⁻¹` | SmoothBundlesConnections convention `τ_γ(p)=p·hol_p(γ)`; frame change u ↦ ua | `u(ξ)` goes to `(u·h)(ξ)=u(hξ)`; `(ua)(a⁻¹ha)(ua)⁻¹ = u h u⁻¹` | agrees with B5.2's Check `hol_(pg)=g⁻¹hol_p g` |
| §1.4 base points and frames | path c from x to y, loop σ at y; `T_(γ then η)=T_η∘T_γ` | `c·σ·c̄` gives `P_c⁻¹P_σP_c ∈ Hol_x`, so `Hol_y=P_c Hol_x P_c⁻¹`; frame change gives `a⁻¹(u⁻¹Hol_x u)a` | holds; the class in O(n) is independent of x and u (M connected) |
| §1.4 `Hol⁰_x` normal in `Hol_x` | σ null-homotopic, τ any loop; ℝP² | `τ̄στ` is null-homotopic; ℝP²: SO(2) has index 2 in O(2) | holds |
| §1.4 naturality `Hol_y(f*g)=(d_yf)⁻¹Hol_(f(y))(g)d_yf` | antipodal map of unit S² (f*g=g); z ↦ 2z on ℝ² | S²: conjugating SO(2) by an orientation-reversing isometry gives SO(2) on both sides; ℝ²: f*g=4g, trivial on both sides | holds |
| §1.4 scaling `Hol_x(c²g)=Hol_x(g)` | unit S² against radius 2 (c=2) | a disc of g-area A has 4g-area 4A and K=1/4, angle `(1/4)(4A)=A`: same rotation | holds; the Levi-Civita connection is unchanged (pinned rescaling theorem) |
| §1.4 holonomy principle, parallel ⇒ fixed | area form and metric of S² | ω parallel and `det=1` on SO(2): fixed; g parallel, fixed by all of O(2) | holds |
| §1.4 holonomy principle, fixed ⇒ parallel, uniqueness | ℝP² area form; cone with β=1/2; flat T² | reflection r: `r·ω=−ω`, so no parallel area form; rotation by π: v not fixed but `(−v)⊗(−v)=v⊗v` is, giving a parallel line field and no parallel vector field; T²: constant fields | consistent in both directions |
| Check: flat ℝⁿ and ℝⁿ/ℤⁿ | standard frame | Christoffel symbols 0, transport Id, Hol={1}; constant tensors parallel | true |
| Check: S² and ℝP² | geodesic discs of radius π/3 and π/2 | `A=2π(1−cos r)` = π (rotation by π) and 2π (identity; the equator is a geodesic); ℝP²: Hol=O(2), Hol⁰=SO(2) | true |
| Check: cone `dr²+r²dθ²` (C01) | frame `e_r`, `e_θ=r⁻¹∂_θ`; β=1, β irrational | `∇_(∂θ)e_r=e_θ`, `∇_(∂θ)e_θ=−e_r`: rotation through −2πβ; β=1 gives the identity; irrational β gives a dense cyclic group | true; the group and SO(2) fix the same tensors |
| §1.2 transport characterization, cited by §1.4's route | Nicolaescu §3.3.2 | transport solves `∇_(d/dt)u=0`, equation (3.3.7), printed pp. 103–104 | locator verified (nicolaescu-lectures lines 4604–4660) |
| §1.3 naturality under local isometries, cited | pinned `TauCeti.IsLocalRiemannianIsometry.mfderiv_leviCivitaConnection_mpullback` | `df_x(∇ᴹ_v f*Y)=∇ᴺ_(df_x v)Y` for every local Riemannian isometry | covers a diffeomorphism f with the metric f*g |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.4 | SmoothBundlesConnections B3.3 | yes, on main; same id at the heads of #6771 and #6810, which change that roadmap | yes: the Levi-Civita connection induced from the orthonormal frame bundle; induced tensor connections | the smooth principal structure on `TauCeti.OrthonormalFrameBundle` is B2.5's, a need of B3.3 |
| 1.4 | SmoothBundlesConnections B5.0 | yes | yes: transport smooth in the parameters of smooth families; concatenation and reversal; associated transport against ∇ along curves | — |
| 1.4 | SmoothBundlesConnections B5.2 | yes | yes: based holonomy and its conjugation under change of fibre point; full and restricted holonomy on a connected based manifold | — |

Downstream use: RicciFlatManifoldsAndSpecialHolonomyDictionary §6.1 "holonomy ⊆ G₂ ⇔ g = g_φ with φ torsion-free" and §6.2 (the Diff(M) and ℝ_(>0) actions), 7 clauses: `Hol_x(g) ⊂ O(T_x M)` → §1.4 definition; independence of x and u → §1.4 base points and frames; parallel φ fixed by holonomy → §1.4 principle, forward direction; fixed G₂-form extends uniquely to a parallel 3-form → §1.4 principle, converse direction (3-forms lie in `(T*_x M)^(⊗3)`); transport isometric → SmoothBundlesConnections B3.3; pullback conjugates holonomy → §1.4 naturality; `c²g` → §1.4 scaling. The roadmap's own headline statements are untouched by the change.

- Change: 55 inserted lines in `TauCetiRoadmap/RiemannianGeometry/README.md`, no line removed or altered. The section sits at the end of Layer 1 under the next free id 1.4. No other roadmap cites RiemannianGeometry §1.4 or R1.4 other than the consumer. `Suggested.lean` and `metadata.toml` (`core = true`) are unchanged. No layer, heading or item of the merge-base README is removed or retitled, and no fingerprint changes.
- Source locators: §1.4 cites none. Its routes derive from SmoothBundlesConnections B3.3, B5.0 and B5.2 and §§1.2–1.3. One locator was checked against the text: Nicolaescu §3.3.2, (3.3.7), pp. 103–104, behind §1.2. The README flags no locator as unverified.
- Library declarations opened at the pin: `TauCeti.OrthonormalFrameBundle` (TauCeti/Topology/VectorBundle/OrthonormalFrame/Basic.lean), `Bundle.ContMDiffRiemannianMetric.leviCivitaConnection_rescale_const_apply` (TauCeti/Geometry/Manifold/Riemannian/Scaling.lean), `TauCeti.IsLocalRiemannianIsometry.mfderiv_leviCivitaConnection_mpullback` (TauCeti/Geometry/Manifold/Riemannian/Isometry/LeviCivita.lean) and `Bundle.ContMDiffRiemannianMetric.pullback_inner` (TauCeti/Geometry/Manifold/Riemannian/Pullback/Basic.lean). Neither pinned library has parallel transport or holonomy of a connection.
- Cross-roadmap citations resolved: 3, SmoothBundlesConnections B3.3, B5.0 and B5.2. The content repository's citation reader resolves each to its unit. The consumer's citations of §1.4 (§§6.1 and 6.2, its Dependencies and its supplier contract) ask only for what §1.4 states.
- Dependency check: `depcheck: 135 roadmaps, 671 edges, 0 problem(s)`, with no UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against 211529247972 (CYCLE, UNRESOLVED and HELD block)`.
- Automatic checks: all passed at this head, none set aside, and no supplier gap. Elaboration: `lake env lean` on `TauCetiRoadmap/RiemannianGeometry/Suggested.lean` gives 30 `sorry` warnings and nothing else.
- Previous review (of pull request #6212 at f370337): it had no finding and no small correction. Its format note on R4.10, R5a.4, R5a.5 and R5d is not repaired; that text is untouched and is carried as N02.
- Filed text: none found.

Overlap check: read RiemannianManifoldsWithConvexBoundary, RicciFlow and Surfaces (main), MinimalSurfaces and SemiRiemannianFoundations. Every open head and main was also searched for the holonomy group and the holonomy principle. The one shared object is the holonomy of a principal connection, owned by SmoothBundlesConnections B5.2 and cited by §1.4. The Riemannian holonomy group in `O(T_x M)` and the tensor holonomy principle have no other owner: HyperkahlerAndQuaternionKahlerGeometryDictionary, at the head of its open pull request, only invokes the principle. #6810 also changes this folder; it merges cleanly and adds no id here.

Source independence: changed passages only. 7 passages of §1.4 (the definition, three bullets and three Checks) were compared with 1 source, nicolaescu-lectures §3.3.2 and Definition 3.3.17, the cached text nearest in subject, since §1.4 cites none; nothing is shared. The largest share of the README's locators belongs to milnor-morse-theory (13 mentions, the most of any source; uncertified, text not read). No layer is added, removed or reordered, so the arrangement was not compared.

Research link: §1.4's holonomy principle is the step by which Corti–Haskins–Nordström–Pacini (2015) identify holonomy in G₂ with torsion-free G₂-structures, cited for that by RicciFlatManifoldsAndSpecialHolonomyDictionary §6.1. The roadmap's own headlines include Taimanov's theorem (1992) and the Bochner vanishing that Petersen–Wink (2019) extend. This rests on the READMEs and their sources.

Scope: mainstream mathematics — graduate Riemannian geometry (math.DG). The added §1.4 is the classical theory of holonomy groups (Kobayashi–Nomizu I, Interscience 1963, Ch. II §4, cited so by SmoothBundlesConnections), used by Corti–Haskins–Nordström–Pacini (Duke Math. J. 164, 2015). Venues are as the reference lists record them, not re-opened.

## Filed text

Filed text: none found.

## Not verifiable

- No textbook statement of the holonomy principle was opened (none is in the sources cache, and §1.4 cites none); §1.4 is checked against the sections it cites and by computation.
- milnor-morse-theory, oneill-submersion, lee-irm, fulton-harris: settled as uncertified, text not read; cited only in passages this change does not touch.

## Source issues

- **Misprint** in nicolaescu-lectures at Remark 3.3.16, printed p. 110: the source writes the definite article twice in the sentence calling curvature the holonomy per unit area; it should be a single article; affects nothing.

## For the human reviewers

- **Not tested.** milnor-morse-theory has the largest share of the README's locators and is uncertified (text not read). The passage this pull request adds cites it nowhere, so neither its wording nor the arrangement was compared against it.
