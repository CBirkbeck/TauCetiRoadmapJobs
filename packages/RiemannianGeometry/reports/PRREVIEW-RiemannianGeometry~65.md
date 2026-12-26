# Review of RiemannianGeometry (pull request #9035 at b358030)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 55 changed lines since `2115292`. The change is the new §1.4 (the Riemannian holonomy group and the holonomy principle), a supplier addition for RicciFlatManifoldsAndSpecialHolonomyDictionary; its definition, the conjugation, naturality and scaling laws, both directions of the holonomy principle and the three Checks were recomputed and its three supplier citations opened, and there is no finding. Accepted, with one small correction (the closing clause of the cone Check) and two format notes, none blocking; for the human reviewers there is only the untested largest-share source, which the added section does not cite.

## C01 — The cone Check's last clause suggests that the holonomy principle would differ for the closure of the group, and it would not

In the third Check of §1.4 (line 558) the cone with irrational β shows that the holonomy group need not be closed, "and the holonomy principle is stated for the group, not its closure". A reader takes this to mean that the closure would give another criterion. It gives the same one: the action of `O(T_x M)` on a tensor space is continuous, so the fixed set of a subgroup is the fixed set of its closure. On this cone the dense cyclic group and `SO(2)` both fix only 0 among vectors and exactly the multiples of the area form among 2-forms. Would "so the holonomy group need not be closed; its closure fixes the same tensors" say what is meant? The previous review raised this point; the text is unchanged.

## N01 — The new section's Tau Ceti input and its consumer are not in the roadmap's lists

§1.4's *Needs:* line names Tau Ceti `TauCeti.OrthonormalFrameBundle`, which `### From Tau Ceti` does not list, and `## Downstream consumers` does not name RicciFlatManifoldsAndSpecialHolonomyDictionary, which uses §1.4 in its §§6.1 and 6.2. One line in each list would keep the record complete.

## N02 — Untouched text: R4.10, R5a.4, R5a.5 and R5d cite no source

Carried from the earlier reviews and outside this change: these four sections (README lines 2288 and 3432 for R4.10 and R5d) carry no locator into the literature. A locator for the standard notions would let a reader compare generality and conventions with a text.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result |
|---|---|---|---|
| §1.4 definition: holonomy h of frame u gives `u h u⁻¹` | supplier convention `τ_γ(p)=p·hol_p(γ)`; frame u ↦ ua | `u(ξ)` ↦ `(u·h)(ξ)=u(hξ)`; `(ua)(a⁻¹ha)(ua)⁻¹=u h u⁻¹` | agrees with B5.2's Check `hol_(pg)=g⁻¹hol_p g` |
| §1.4 base points and frames | path c from x to y, loop σ at y; frame `P_c∘u` at y | `c·σ·c̄` gives `P_c⁻¹P_σP_c ∈ Hol_x`, so `Hol_y=P_c Hol_x P_c⁻¹`; matrix groups at (x,u) and (y,P_c u) equal; frame change gives `a⁻¹(·)a` | holds; class in O(n) independent of x, u |
| §1.4 `Hol⁰_x` normal in `Hol_x` | τ any loop, σ null-homotopic; ℝP²; n=1 | `τ̄στ` null-homotopic; ℝP²: SO(2) of index 2 in O(2); n=1: both trivial in O(1) | holds |
| §1.4 naturality `Hol_y(f*g)=(d_yf)⁻¹Hol_(f(y))(g)d_yf` | f=identity; antipodal map of S²; z ↦ 2z on ℝ² | identity: equal; S²: conjugate of SO(2) by a reflection is SO(2), both sides SO(2); ℝ²: f*g=4g, trivial both sides | holds |
| §1.4 scaling `Hol_x(c²g)=Hol_x(g)` | S² of radius 1 against radius 2 (c=2) | disc of g-area A has area 4A and K=1/4: angle A on both sides; `O(T_x M)` is the same group for g and c²g | holds |
| §1.4 principle, parallel ⇒ fixed | g and area form on S² | g fixed by all of O(2); ω fixed by SO(2) (det 1) | holds |
| §1.4 principle, fixed ⇒ parallel, unique | ℝP²; cone β=1/2; flat torus; point (n=0) | reflection sends ω to −ω: no parallel area form; rotation by π: v not fixed, v⊗v fixed (parallel line field, no parallel vector field); torus: every tensor extends constantly | both directions consistent |
| Check: flat ℝⁿ, ℝⁿ/ℤⁿ | standard frame | Christoffel symbols 0, transport Id, Hol trivial | true |
| Check: S², ℝP² | geodesic discs r=π/3, π/2, π | `A=2π(1−cos r)`=π, 2π, 4π: rotation by π, identity (equator geodesic), identity; all angles in [0,4π] occur, so Hol=SO(2); ℝP²: O(2), SO(2) | true |
| Check: cone `dr²+r²dθ²` (C01) | frame `e_r`, `e_θ=r⁻¹∂_θ`; β=1, 1/2, irrational | `∇_(∂θ)e_r=e_θ`, `∇_(∂θ)e_θ=−e_r`: rotation by 2πβ up to sign; β=1 identity (punctured plane); irrational: dense infinite cyclic; flat so Hol⁰ trivial | true; group and closure fix the same tensors |
| §1.2 transport characterization (cited by §1.4) | Nicolaescu §3.3.2 | transport defined by the linear system (3.3.7), §3.3.2 beginning on printed p. 103 | locator verified (nicolaescu-lectures lines 4604–4636) |
| §1.3 naturality and scaling (cited by §1.4) | §1.3 text, lines 269–290 | names `TauCeti.IsLocalRiemannianIsometry.mfderiv_leviCivitaConnection_mpullback` and `…leviCivitaConnection_rescale_const_apply`; a diffeomorphism with f*g is a local isometry | covers the use |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.4 | SmoothBundlesConnections B3.3 | yes, on main and unchanged by this pull request | yes: Levi-Civita as the connection induced from the orthonormal frame bundle; induced tensor connections; invariant tensors parallel | — |
| 1.4 | SmoothBundlesConnections B5.0 | yes | yes: lifts of piecewise C¹ paths, concatenation and reversal, smooth dependence on parameters of smooth families, associated transport against ∇ along curves | — |
| 1.4 | SmoothBundlesConnections B5.2 | yes | yes: based holonomy, conjugation under change of fibre point, full and restricted holonomy on connected based M; closedness not asserted | matches the cone Check |

Downstream use: RicciFlatManifoldsAndSpecialHolonomyDictionary §6.1 (holonomy in G₂ against torsion-free G₂-structures) and §6.2 (the actions of diffeomorphisms and scalings), 6 clauses: `Hol_x(g) ⊂ O(T_x M)` → §1.4 definition; independence of x and u → base points and frames; parallel form fixed by holonomy and fixed form extending uniquely → the holonomy principle (3-forms are tensors of type (0,3); transport preserves alternation); pullback by a diffeomorphism → naturality; `c²g` → scaling; transport isometric → SmoothBundlesConnections B3.3. The roadmap's own headline statements are untouched.

- Change: 55 inserted lines in `TauCetiRoadmap/RiemannianGeometry/README.md`, none removed or altered; §1.4 stands after the last unit of Layer 1, before its Examples, under the next free id, with no record line and no gap. `Suggested.lean` and `metadata.toml` (`core = true`) unchanged; no layer or item of the merge-base README removed or retitled; no fingerprint of this folder changes. Nothing changes outside the folders the pull request owns.
- Source locators: §1.4 cites none and derives from its needs; 1 locator checked against the text (Nicolaescu §3.3.2, (3.3.7)), behind §1.2. The sampled targets 1.1–1.3 and 2.1–2.3 lie in untouched text; of them only the passages of §§1.2 and 1.3 that §1.4 cites were read.
- Library at the pin: `TauCeti.OrthonormalFrameBundle` is a structure in `TauCeti/Topology/VectorBundle/OrthonormalFrame/Basic.lean`. Neither pinned library defines the holonomy group of a connection or parallel transport of the Levi-Civita connection (`TauCeti/Geometry/RicciFlow/Transport.lean` is a fibrewise time transport, another object; the circle and flat holonomies under `TauCeti/Geometry` are for line bundles and flat models).
- Cross-roadmap citations resolved: 3 (table above). The consumer's seven citations of RiemannianGeometry §1.4 ask only for what §1.4 states.
- Dependency check: `depcheck: 159 roadmaps, 835 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 211529247972 (CYCLE, UNRESOLVED and HELD block)`.
- Automatic checks: all passed, none set aside, no supplier gap. Elaboration of `TauCetiRoadmap/RiemannianGeometry/Suggested.lean`: 30 `sorry` warnings and nothing else.
- Previous review (at 4113bca): no finding. C01 not repaired (text unchanged; carried as C01); N01 not repaired (carried); N02 untouched text (carried). The folder is unchanged since that head.
- Filed text: none found.

Overlap check: read RiemannianManifoldsWithConvexBoundary, RicciFlow (main), MinimalSurfaces and SemiRiemannianFoundations (open); Surfaces has no folder on main to read. Main and every open head were searched for the holonomy principle: the holonomy of a principal connection is owned by SmoothBundlesConnections B5.2 and cited here; the Riemannian holonomy group in `O(T_x M)` and the tensor holonomy principle have no other owner (HyperkahlerAndQuaternionKahlerGeometryDictionary only invokes the principle). Another open pull request also changes this folder; the two merge cleanly and it adds no id here.

Source independence: changed passages only; 7 passages of §1.4 compared with 1 source (nicolaescu-lectures §§3.3.2 and 3.3.4, Definition 3.3.17, the nearest cached text, since §1.4 cites none), none shared; largest share of the README's locators milnor-morse-theory (uncertified, text not read); no layer added, removed or reordered, so contents not compared.

Research link: §1.4's holonomy principle is the step by which holonomy in G₂ is identified with torsion-free G₂-structures, as RicciFlatManifoldsAndSpecialHolonomyDictionary §6.1 uses it; the roadmap's own headlines include Taimanov's three-geodesics theorem (1992) and the Bochner vanishing that Petersen–Wink (2019) extend. Rests on the READMEs and their source lists.

Scope: mainstream mathematics — graduate Riemannian geometry (math.DG). The added §1.4 is the classical theory of holonomy groups (Kobayashi–Nomizu I, Interscience 1963, Ch. II §4, cited so by SmoothBundlesConnections), used by Corti–Haskins–Nordström–Pacini (Duke Math. J. 164, 2015). Venues are as the reference lists record them, not re-opened.

## Filed text

Filed text: none found.

## Not verifiable

- No textbook statement of the holonomy principle was opened: §1.4 cites none and the cached sources state none; it was checked against the sections it cites and by computation.
- milnor-morse-theory, oneill-submersion, lee-irm, fulton-harris: settled as uncertified, text not read; cited only in passages this change does not touch.

## Source issues

- **Misprint** in nicolaescu-lectures at §3.3.4, the sentence closing the proof before Definition 3.3.17: the source says the definite article twice in calling curvature the amount of holonomy per unit of area; it should be a single article; affects nothing.

## For the human reviewers

- **Not tested.** milnor-morse-theory has the largest share of the README's locators and is uncertified (text not read). The section this pull request adds cites it nowhere, so neither wording nor arrangement was compared against it.
