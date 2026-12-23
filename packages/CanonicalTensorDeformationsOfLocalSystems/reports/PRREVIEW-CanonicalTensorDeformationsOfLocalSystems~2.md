# Review of CanonicalTensorDeformationsOfLocalSystems (pull request #6771 at c2b4caa)

**Verdict:** needs changes

**Summary.** Needs changes, for one finding that is a two-line edit: the needs lines of §0.1 and §0.2 list the SmoothBundlesConnections sections in a form the repository's tools read as ambiguous, so those supplier edges are not secured. Both findings of the previous review are repaired, and the mathematics checked against Godfard, Simpson (1992 and 2011) and Wu–Zhang is stated correctly, including the new construction of the projective hypercover in §3.1. Five small corrections and two format notes, none blocking; nothing is left for a human to decide.

## R01 (P2) — The needs lines of §0.1 and §0.2 list sections of SmoothBundlesConnections after a bare opener, so all but the first are read as ambiguous

The merge order and the section schedule are built from these lines. In "*Needs:* SmoothBundlesConnections B3.3,B4.1,B5.2;" (§0.1, line 77) and "SmoothBundlesConnections B2.2,B3.3,B4.1;" (§0.2, line 198) only the first id is read as a certain citation. I ran the content repository's citation reader on this README: it records `B4.1` and `B5.2` of line 77, and `B3.3` and `B4.1` of line 198, as members of a list after a bare opener, the form it drops whenever the citing roadmap defines an id of the same spelling. They resolve today only because no section here has such an id; the lists after `§§` in the same README (`ComplexKahlerGeometry §§5.4,5.7,5.10,6.1`) are read as certain.

Smallest change: write `SmoothBundlesConnections §§B3.3, B4.1 and B5.2` in line 77 and `SmoothBundlesConnections §§B2.2, B3.3 and B4.1` in line 198 (I checked that the reader then records every id as certain). The same list in the prose of §0.1, line 58, would read better in that form too.

## C01 — The Summary names the result this roadmap serves only in its fourth sentence, and not by the roadmap that states it

The roadmap is a supplier: its Summary says it "is the analytic foundation for the geometric braided-functor proof of braid semisimplicity". A reader placing the roadmap needs that first, with the name of the consumer. The opening two sentences would say that the end goal is the semisimplicity of the braid and mapping class group representations of braided and modular fusion categories (Godfard), stated by GeometricBraidedFunctorsAndSemisimplicity, which consumes §§2.1–2.2, 3.1–3.2 and 4.1 directly; what the roadmap builds then follows.

## C02 — Half of the coefficient Kähler identities of §1.1 are already a target of ComplexKahlerGeometry §6.1, which §1.1 does not cite

§1.1 asks to prove "the integration-by-parts identities for ∂_H and ∂̄_H separately", and the supplier contract describes §6.1 as "scalar Kähler identities". ComplexKahlerGeometry §6.1 also states, for a Hermitian holomorphic bundle `E` over a Kähler manifold, the twisted identities `[Λ,∂̄_E]=−i(D'_E)*` and their adjoints. After §0.2, `∂̄_H` is a holomorphic structure with Chern connection `∂_H+∂̄_H` for `H`, so this is exactly the `∂_H`, `∂̄_H` half; only the wedge and contraction identities for `θ` and `θ†` are new. Cite §6.1 for that half, add it to the needs line of §1.1 (line 269), and say "scalar and twisted Kähler identities" in the contract (line 500).

## C03 — The finite direct sum of bundles with connection, which §0.1 owns as an adapter, is general bundle theory

SmoothBundlesConnections B3.3 states dual, tensor, exterior and Hom connections, and nowhere states the direct sum (I searched its README for it). §0.1 takes "the finite-direct-sum connection and its local-system comparison" as its own. A text on connections would state the direct sum beside the tensor product, so it belongs at the end of Layer B3 of SmoothBundlesConnections, which this pull request already extends; or §0.1 would say in one sentence that the statement belongs there.

## C04 — `metadata.toml` has no `core = true`

The file holds `topic = "math.DG"` alone. The roadmap is differential and algebraic geometry, and its two main suppliers (SmoothBundlesConnections, ComplexKahlerGeometry) carry `core = true` on main; without the key the roadmap is passed over by workers that choose core roadmaps. Add the line after the topic.

## C05 — The contract for the restriction lemma leaves open in which group the index is taken

"when the subgroup contains a normal subgroup of index nonzero in the field" (lines 535–536): in `Representation.isSemisimpleRepresentation_comp_subtype_of_normal_le` the subgroup `N` is normal in `G`, `N ≤ H`, and the hypothesis is on the index of `N` in `H` (`[NeZero ((N.subgroupOf H).index : k)]`). Over ℂ and for `H` of finite index the normal core gives such an `N`, so §3.2 is unaffected; say "of index in `H` nonzero in the field, `N` normal in `G`".

## N01 — A Check for §2.1 that separates the normalized decomposition from the equations alone

On an elliptic curve take the trivial line with `∇=d+a`, `a` a nonzero harmonic one-form. With `D=d` and `η=a` one has `Dη+η∧η=da=0` and `D′η=∂a=0`, yet the normalized decomposition is `D=∇`, `η=0`, since a rank-one flat bundle is semisimple. Only strict triangularity excludes `(d,a)`; the statement of uniqueness in §2.1 and the Lean docstring would name it.

## N02 — Simpson 1992 is cited by section only

The numbers, checked on the Numdam copy: harmonic metric implies vanishing pseudocurvature, Lemma 1.1 (p. 17); existence and semisimplicity, Theorem 1; `Δ=2Δ′=2Δ″` and the Hodge decompositions, opening of §2 (p. 22); principle of two types, Lemma 2.1 (p. 22); formality, Lemma 2.2; completion and extensions, Lemmas 3.1–3.5.

## Verified sound

Previous findings at this head: R01 (hypercover without locator or inputs) repaired: "construct a smooth projective scheme Z and a morphism Z→X whose étale locus Z′ still surjects onto X (Simpson 1010.3363v1, Theorem 5.4)", with §§1.20, 1.21, 1.23, 4.12, ResolutionOfSingularitiesCharacteristicZero §5.6 and ToroidalSemistableReduction §7.1 on the needs line and the Chow refinement, root-stack extension and projective resolution as targets. R02 (note files) repaired: the folder holds README, Suggested.lean and metadata.toml; the change-of-metric formulas, the normalization, `D*=i[Λ,D−2D′]` and `Δ_D G=1−P` are in §0.2 and §1.1. C01–C06, N01, N02 repaired (docstring names the four headlines; theorem numbers given; `d` defined; native declarations cited; Riemannian generality; description lists suppliers; names and contracts section).

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 0.1 filtration and triangular form | rank 0; semisimple; direct sums | rank 0 empty; semisimple length 1; direct sum absent from SmoothBundlesConnections | sound | C03 |
| 0.2 `ψ_K`, `∇_K=∇−ψ_K` | rank 1, flat frame | `ψ_K=−½ d log k`; `K(∇_K u,v)+K(u,∇_K v)=dK(u,v)` | sound | none |
| 0.2 change of metric `H=Kf` | rank 1, `f=eᵘ` | `ψ_H=ψ_K−½du`; `∇_H*ψ_H=∇_K*ψ_K+½Δu`, `Δ=div grad`; equals Wu–Zhang (2.14)–(2.15) | sound | none |
| 0.2 normalization, target 2 | trace of `K̂=eᵘK₀` | `tr(∇_K̂*ψ_K̂)=tr(∇_K₀*ψ_K₀)+½ r Δu=0`; `∫tr ∇*ψ=∫d*(tr ψ)=0`; `Kf₁=K̂`, so `∇*ψ=log f₁` | sound | none |
| 0.2 target 5, `Φ` | `x=y`, `x<y`, `x>y` | `lΦ(lx,ly)=(e^{l(y−x)}−1)/(y−x)`: `=l`; `≥l`; `→1/(x−y)` | sound; source misprint | none |
| 0.2 target 7, converse | block form `F⊕F^⊥` | FF block of `∇_H*ψ_H`: `∇_F*ψ_F−½Σβ(eᵢ)β(eᵢ)*`; trace, integrate: `∫|β|²=0` | sound | none |
| 0.2 first variation | `K_t=Ke^{ts}` | `dE=−½∫(δ_K*ψ,s)`, `δ_K*ψ=∇_K*ψ−Σ[ψᵢ,ψᵢ]=∇_K*ψ` | sound | none |
| 0.2 `D′`, `D″`, independence of metric | unitary case; two harmonic metrics | `ψ=0`: `D′=∂`, `D″=∂̄`; flat `g` has `D′g=0` (Simpson Lemma 1.2), so `D′` unchanged | sound | N02 |
| 1.1 Kähler identities | trivial unitary line | `[Λ,∂]=i∂̄*`, `[Λ,∂̄]=−i∂*`; `D*=i[Λ,D″−D′]`, Simpson's `√−1[Λ,Dᶜ]` | sound | C02 |
| 1.1 DD′ lemma (headline) | degrees 0, 1, k | `DD*Gα=i D(Λ(D−2D′)Gα−(D−2D′)ΛGα)=2iDD′ΛGα`; degree 1: `∂∂̄f=0`, `f` constant, `α=0` | sound | none |
| 1.1 zigzag | sign of `DD′` | `DD′=D″D′`, `D′D=D′D″=−D″D′`; three statements of Godfard Lemma 3.3 | sound | none |
| 1.2 twisted differential | `j=0,1` | `Df+ξf−fη`; `Df+ξ∧f+f∧η`; Godfard Def. 3.8 | sound | none |
| 2.1 unique decomposition (headline) | semisimple; rank 1 with harmonic `a` | semisimple: `η=0`; `(d,a)` satisfies both equations, excluded by triangularity only | sound | N01 |
| 2.2 `η_h`, degree ≤ d (headline) | `d=0,1`; `h=0,1`; block (0,d) | `η_h=0`; `hη`; right side of (1) has degree `i+(d−i)=d`; kernel of the system zero by DD′ in degree 1 | sound | none |
| 2.2 Check | Heisenberg form | `dη=−dx∧dy E₁₃`, `η∧η=dx∧dy E₁₃`; curvature `(h²−h)dx∧dy E₁₃` | true | none |
| 3.1 hypercover | Simpson Thm 5.4, Prop 4.4, Lemma 4.3, Lemma 5.7, Thm 5.8 | hypotheses agree; Chow before resolution is a valid reordering (`C` separated, `U` in the regular locus) | sound | none |
| 3.1 descent | Lemmas 5.9, 5.11, 5.12, Remark 5.10 | `Z′×ₓZ→Z` étale and surjective, so the isomorphism extends; `R` gives continuity only | sound | none |
| 3.2 stacks (headline) | Condition 8.1, Lemma 8.2, Thm 8.4, Thm 9.7; Godfard Prop 3.18 | smooth implies unibranched; `d(q*E)≤d(E)`; both pinned lemmas have the needed direction | sound | C05 |
| 4.1 continuity in `h` | constant path; `h=0,1` | identity; transport of `D`, of `∇`; linear ODE with coefficients polynomial in `h` | sound | none |
| `ddprime_green_representative` | by hand; `simp`, `rfl`, `simp_all` | `D(Dstar(Gα))=i(0+2DD′ΛGα)`; none of the three tactics closes it | true; marked sanity check | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.1 | SmoothBundlesConnections B3.3 | yes | tensor, dual, Hom yes; direct sum no | C03, R01 |
| 0.1 | SmoothBundlesConnections B4.1 | yes | yes | R01 |
| 0.1 | SmoothBundlesConnections B5.2 | yes | yes (holonomy, π₁ dictionary, inverse) | R01 |
| 0.1 | ComplexKahlerGeometry §4.4 | yes | yes | |
| 0.2 | SmoothBundlesConnections B2.2, B3.3, B4.1 | yes | yes | R01 |
| 0.2 | ComplexKahlerGeometry §§5.4, 5.7, 5.10, 6.1 | yes | yes | |
| 1.1 | ComplexKahlerGeometry §§5.7, 5.10 | yes | yes; §6.1 twisted identities used, not cited | C02 |
| 3.1 | SchemeAndStackFoundations §§1.18–1.21 | yes | yes (stacks, DM, proper and smooth, root stacks) | |
| 3.1 | SchemeAndStackFoundations §1.23 | yes | yes (`keel_mori`) | |
| 3.1 | SchemeAndStackFoundations §4.12 | yes | scheme `chow_lemma`; refinement owned in §3.1 | |
| 3.1 | ResolutionOfSingularitiesCharacteristicZero §§5.5–5.6 | yes | yes; projectivity owned in §3.1 | |
| 3.1 | ToroidalSemistableReduction §7.1 | yes | yes (regular projective base, `p^*D_i=m_i D′_i`) | |
| 4.1 | SmoothBundlesConnections B5.0 | yes, at this head | yes, by the bullet this pull request adds | |

- Source locators checked against the text: 34 (Godfard 11, Simpson 2011 14, Wu–Zhang 6, Simpson 1992 3).
- Library declarations opened at the pin: `Representation.isSemisimpleRepresentation_of_comp_subtype` (`TauCeti/RepresentationTheory/Subrepresentation/RelativeMaschke.lean`), `Representation.isSemisimpleRepresentation_comp_subtype_of_normal_le` (`TauCeti/RepresentationTheory/Semisimple/Restriction.lean`), `IsKahler` (used in `TauCeti/Geometry/Manifold/Complex/DegeneratingKahler.lean`).
- Dependency check: `depcheck: 96 roadmaps, 416 edges, 0 problem(s)`. Section check: `sections: 0 finding(s)`. No change outside the two folders and the record file.
- Elaboration: `Suggested.lean` elaborates with `sorry` the only warning; the elaborated type of its one declaration keeps `A` and both instances.
- Headlines: DD′ lemma (§1.1), unique decomposition (§2.1), polynomial family (§2.2), stack descent (§3.2); none statable at the pins (no harmonic-metric operators, no flat-bundle carrier), each named in the module docstring.
- Downstream use: unique decomposition `∇=D+η` (Godfard Cor. 3.15; Summary), 7 clauses: compact Kähler → ComplexKahlerGeometry §6.1; flat connection → SmoothBundlesConnections B3.3, B4.1; semisimple → Conventions, §0.1; `D′` → §0.2; iterated extension → §1.2; `D′η=0` → §2.1; uniqueness, functoriality → §2.1.
- Downstream use: polynomial family (Cor. 3.16), 5 clauses: `H¹_{D′}(End E)` → §1.1; `[η_h]=h[η]` → §2.2; flatness → §2.2; `d` → §2.2; degree ≤ d → §2.2.
- Downstream use: stack version with continuous transport (Prop. 3.18; consumer GeometricBraidedFunctorsAndSemisimplicity), 5 clauses: smooth proper DM stack → SchemeAndStackFoundations §§1.19–1.20; hypercover → §3.1; descent → §3.1; semisimple endpoint → §3.2 and the two pinned declarations; continuity in `h` → §4.1, SmoothBundlesConnections B5.0. Filed text: none found.

Overlap check: read GeometricBraidedFunctorsAndSemisimplicity (open), ComplexKahlerGeometry, HyperkahlerAndQuaternionKahlerGeometryDictionary (open), PainleveEquations, PseudodifferentialOperators, and by object MappingClassGroupsAndCanonicalRepresentations §5.8, HarmonicMapsDictionary (open), SchemeAndStackFoundations §2.16; shared: twisted Kähler identities, owner ComplexKahlerGeometry §6.1 (C02); nothing else.

Source independence: 12 passages compared with 4 sources, none shared; largest share Simpson 2011, 14 of 34 locators; contents compared with Simpson 2011 (its §§4, 5, 8, 9 all fall in §§3.1–3.2) and with Godfard §3 (§1.1 ↔ 3.1, §1.2 ↔ 3.2, Layer 2 ↔ 3.3, §3.2 ↔ 3.4, an order the needs lines of §§1.2, 2.1, 2.2, 3.2 force; Layers 0 and 4 and §3.1 have no counterpart): independent.

Research link: Layers 1–3 are Simpson's formality of the dg-category of semisimple local systems (1992, §§2–3) and its extension to stacks (2011), in the form Godfard (2026, §3) uses to prove semisimplicity of braid and mapping class group representations of fusion categories; README Summary and Godfard §3.

Scope: mainstream mathematics — headline targets in Godfard, J. reine angew. Math. 2026 (journal reference on its arXiv record), and Simpson, Publ. Math. IHÉS 75 (1992), verified on Numdam; Simpson 2011 read on arXiv, venue as the README gives it. No cited author matches the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- Corlette 1988: not read (no legal copy found); the README cites it as background only.
- Raynaud–Gruson, Corollary 5.7.14: not opened; checked only that Simpson's proof of Theorem 5.4 cites it for the statement §3.1 gives.
- The publication of Simpson 2011 in PAMQ 7(4): the arXiv record lists no journal reference and the publisher's page was not read.
- Ownership against open pull requests was checked by searching their heads, not by reading every open folder.

Automatic checks set aside as false positives: none.

## Source issues

- **Misprint** in Wu–Zhang arXiv:2304.10800v1 at equation (2.42), p. 9: the source says the rescaled quotient equals `l` whenever `x ≤ y`; it should be equal to `l` for `x = y` and at least `l` for `x < y`; affects nothing.
- **Gap** in Wu–Zhang arXiv:2304.10800v1 at the proof of Lemma 2.2, p. 9: the source says a smooth function is 1 up to an eigenvalue and 0 immediately above it; it should be a smooth cutoff changing inside the gap to the next eigenvalue; affects nothing.

## For the human reviewers

- none
