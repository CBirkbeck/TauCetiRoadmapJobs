# Review of PositivityOfUniversalPairings (pull request #7249 at b076030)
**Verdict:** accepted

**Summary.** Accepted: this head repairs all five findings of the previous review, and the full review found no new one. The mixed pairs with one side `T² × I` or `K̃` now have a statement and a route in §8.3, which I recomputed; the false identification in §14.2 is replaced by a correct handle slide; the `sorry`'d bordism block is gone from the Lean file; CerfTheory §3.2a replaces HomotopySpheres; and the copied sentence is rewritten. There are two small corrections and one format note, none blocking, and one question. The human reviewers are left to weigh how far Theorem A's plan rests on arguments that no refereed source contains.

## C01 — §8.3 lets the two end identifications of `T² × [0, 1]` differ by any `φ ∈ GL(2, ℤ)`, but its case list covers only `SL(2, ℤ)`

A reader checking that the first family is exhaustive finds no case for `φ = diag(1, −1)` or the swap `[[0, 1], [1, 0]]`: neither is `±I`, of order 3, 4 or 6, parabolic, nor an orientation-preserving Anosov map (line 753). These cannot occur. Two elements of the oriented `Ṁ(S)` differ by an orientation-preserving identification, so `φ ∈ SL(2, ℤ)`, and there the list (`I`, `−I`, orders 3, 4, 6, parabolic of either trace sign, hyperbolic) is complete. Writing `φ ∈ SL(2, ℤ)` fixes it. The same applies to the identifications of `∂K̃` in the second family.

## C02 — `metadata.toml` does not say that the roadmap is core

The file holds only `topic = "math.GT"`. The roadmap is geometric topology, a core area, and the neighbouring roadmaps on main (GeometricTopology, GraphManifolds, FourManifolds) carry `core = true` after the topic. Without the key, workers that choose core roadmaps pass this one over. Add the line `core = true`.

## N01 — One sentence of §12.3 narrates

"Every step on which the proof of Theorem A rests now has an argument" (line 1508) reads as a report on an earlier state of the text. "Every step … has an argument, here or in a supplier" says the same without the "now".

## Questions for the author

- §10.2 asserts that every reflection preserving the fibre induces the same identification `r_*(b_i) ≡ −b_{r(i)}` modulo `f`. What is the argument or the source? I could not derive it from SeifertFiberedSpaces §§5.3–5.5, and the pairwise weighting rests on it.

## Verified sound

Repair of the previous review's findings, at this head:

- R01 (the `sorry`'d bordism block): repaired. `Suggested.lean` now ends after `isPositive_multisetGluingData`; no `def` or `instance` has body `sorry`; the module docstring lists §§3.1, 3.2, 12.3, 14.4 as not statable, with the missing carrier.
- R02 (mixed pairs): repaired. §8.3, lines 772–790, "Prove also that `c_S♯(AB) < c_S♯(BB)` for the *mixed pairs*"; §8.4 line 815 and §12.2 line 1461 refer to it. Recomputed below.
- R03 (§14.2): repaired. Lines 1628–1634: for `r ≥ 2` one twisted 2-handle is slid over another; `r = 1` by the four sign changes.
- R04 (HomotopySpheres): repaired. Lines 1638, 1652, 1658 and the contract cite CerfTheory §3.2a, which states creation and cancellation and the handle slide.
- R05 (copied sentence): repaired. Lines 1427–1429 are in the roadmap's words; the longest run shared with CFW line 3163 is under eight words.
- C01–C10, N01, N02: all applied (FKNSWW §1, equations (4) and (5); §14.5 without quotation marks; §12.1 without "omits"; items 2, 5 and 6; §11.1 cites SeifertFiberedSpaces §5.4; Downstream consumers; `real_inner_le_norm`; §8.5's conclusion; the docstring; the description; no pull-request number; Lean names in §§1.1–1.4).

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| 1.1 pairing and `comap` | `X = {a, b}`, `y₀`, `y₁`; injection `f`, map `g` | `⟨a−b, a−b⟩ = 2y₀ − 2y₁`; `g_*⟨v, v⟩' = ⟨f_*v, f_*v⟩`, so `v = 0` | true | none |
| 1.2 diagonal dominance (headline) | partial order, support `{a, b}` | every maximal gluing is a double; coefficient `Σ ‖v_a‖² > 0` | true | none |
| 1.3 `desc_lt_max` | `R_A={3}`, `R_B={2}`, pairs `(10,10,10)`, `(0,1,0)`; `a=5,b=0,c=4`, `R_B={9}` | `(10,3,2,0) < (10,3,3,0)`; `(9,4) < (9,9,0)` | true | none |
| 1.3 averaging | `X={2,2}`, `Y={0,0}`, `Z={2,0}`; `X=∅`, `Y={1,1}` | `(2,0) < (2,2)`; `(1) < (1,1)` as a prefix | true | none |
| 1.4 monoid with involution | orbit `{p, q}`, exponents `(a_p, a_q)`, `(b_p, b_q)`; orbit absent from `b` | mixed `δ = −abs((a_p−a_q)−(b_p−b_q))`, doubles `δ = 0`; `(0,0)` tail entries drop without changing the order | true | none |
| 3.2 knots, spheres | block `p` of spheres; trefoil | `Â_p # B̂_p‾ # (abs(p)−1) S¹×S²`; ρ-orbit of size 2 | true | none |
| 7.1 counterexample | `P=L(7,1)`, `R=L(5,1)` | `c_κ(AB) = ((2,−2),(1,−1),(1,−1))`, `c_κ(AA) = ((2,0),(2,0))` | true | none |
| 7.2 CFW Claim subcase | `R_A={3}`, `R_B={2}` | `p_BB=(10,2,2,1) < p_AB=(10,3,2,0) < p_AA=(10,3,3,0)` | CFW step false, Claim holds | none |
| 8.3 mixed pairs | `A = T²×I` or `K̃`; `B` with `s > 0`; `B` with `s = 0` | `Σ−χ°`: `s` against `2s`; `t_HH`: `t+1` or `t` against `2t + abs(π₀S)` | true | none |
| 8.3 Euclidean families | `φ = −U_n`; order 3; Anosov; `diag(1,−1)` | Klein bottle base, `o = 0`; `eg = 0`; `Σeg = 0` against `2`; no case for `det = −1` | true on `SL(2,ℤ)` | C01 |
| 8.4 last Check | `G` genus 2, twist on separating `γ` | `Σ−χ°` `2 = 1+1`; `Σeg` `4 = 2+2`; `−t_SS` `−1` against `0`; `n` 2 against 1 | true | none |
| 8.5 first Check | `Z` over `D(2,3)` | `Σ−χ° = 2(½+⅔) = 7/3` on all three; `t_SH` 1 against 2 | true | none |
| 8.5 `I`-bundle Check | nonseparating `γ`; two separating curves | `Δ(n−t_SS) = 0 − ½`, `ΔΣeg = −1`; `n − t_SS`: `5−4`, `3−2`; `t_SS` 4 against 2 | true | none |
| 9.1 cusp term | `⟨1, s+iH⟩` | `Θ = √H Σ e^{−πH(k²+n²)} cos 2πnks ≤ g(H)`; `d log g/du = φ(e^u) − φ(e^{−u})` | true | none |
| 9.2 count `q` | `a`, `b`, `j` | `2f_A+a`, `2f_B+b` against `f_A+f_B+j`, `j ≤ min(a,b)` | true | none |
| 10.1 vector spaces | kernels mod `m` | intersection over `m ≥ 2` trivial | true | none |
| 10.2 block positivity | reflections preserving `f` | identification `x_{r(i)} ≡ −x_i` not derived by me | open | question |
| 10.3 middle third | CFW Lemma 6.13 statement | positivity on `Y` for every `m`, as cited | matches source | none |
| 11.2 gluing number | fibre slip `t` | change `−L t`, `L > 0`, injective in `t`; CFW say "exactly the integer" | true | none |
| 11.3 Lemma 6.22 | `O=0`, `O'=−I`, `x=−y` | `⟨x,O'y⟩ = ‖x‖² > 0 = max` | CFW false, fix true | none |
| 12.1 reflections | `U_n P U_n⁻¹`, `P=diag(1,−1)`, `[[1,0],[2k,−1]]` | `[[1,−2n],[0,−1]]`; upper right `−2n(1+kn)`; `U_nPU_n = P` | true | none |
| 13.1 involutions | four-holed disc, `θ_h`, `θ_v` | `b_θ = 1 + 2 = 3` for both; hole pairings differ | valid | none |
| 14.1 exotic pair | `K3#ℂP²‾`, `3ℂP²#20ℂP²‾` | rank 23, σ `−17`, `b₂⁺ = 3`; `b₂⁻(Q) = 20` | true | none |
| 14.2 odd forms | twisted + twisted handle; `⟨1⟩⊕⟨−1⟩` | framings add to `0` in `ℤ/2`; `a²−b²=1` gives `(±1,0)`: four automorphisms | true | none |
| 14.3 TQFT theorem (headline) | `e^{iασ}` on `ℂP²`, `ℂP²‾` | `S⁴−S⁴−S⁴+S⁴ = 0`; `e^{iα} ≠ e^{−iα}` iff `α ∉ πℤ` | true | none |
| Headline: Theorem A (§12.3) | chain §7.2 ← §12.2 ← §§8.3, 8.5, 9.2, 12.1 | every pair of `(PC)` lies in §8.3 or §8.4; Lean: not statable, as the docstring says | covered | none |
| Headline: low dimensions (§3.1) | discs and punctured torus; Klein bottle | `(1,−2)`, `(1,2)`, `(1,0)`; `o`: `(2,1)` against `(2,0)` | true | none |
| Headline: graphs (§4.2 estimate) | `k × k` minor, entries below `1/n!` | `abs(det − 1) ≤ (k!−1)/(n!)² < 1/2` | true | none |
| Headline: dimension four (§14.4) | cork `M`, `M'` of §14.2 | `⟨x,x⟩ = 0`, `x ≠ 0` since `P ≇ Q` | true | none |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 2.1 | TopologicalQuantumFieldTheories §1.4 | yes | yes | `Bord_n^O`, `Bord_n^SO`, dagger |
| 2.2 | TopologicalQuantumFieldTheories §§3.1, 3.2 | yes | yes | Gram form |
| 3.1 | GeometricTopology §1.7 | yes | yes | |
| 3.2 | GeometricTopology §§4.9, 8.1, 8.2 | yes | yes | |
| 5.2 | TopologicalQuantumFieldTheories §§3.2, 8.4, 11.1 | yes | yes | third item; real package; three-dimensional form |
| 5.2 | GeometrizationAndItsConsequences §7.4 | yes | yes | residual finiteness |
| 6.1 | SphereSystemsInThreeManifolds §§1.2, 2.1–2.4, 3.2–3.4 | yes | yes | |
| 6.1, 7.1 | GeometricTopology §§8.1–8.2 | yes | yes | |
| 7.2 | CharacteristicSubmanifoldsOfThreeManifolds §3.1 | yes | yes | Remark 3.21 |
| 7.2 | SphereSystemsInThreeManifolds §2.4 | yes | yes | |
| 8.1 | CharacteristicSubmanifoldsOfThreeManifolds §§4.3, 6.4 | yes | yes | |
| 8.1 | SeifertFiberedSpaces §§3.2, 3.4, 5.1, 5.2 | yes | yes | §5.2 excludes the Hantzsche–Wendt manifold |
| 8.2 | SeifertFiberedSpaces §§1.2, 3.1–3.4 | yes | yes | |
| 8.3 | CharacteristicSubmanifoldsOfThreeManifolds §§6.4, 6.5 | yes | yes | §6.5: recognition of JSJ tori |
| 8.3 | SeifertFiberedSpaces §§1.1, 1.3, 3.3, 3.4, 5.1–5.3 | yes | yes | §1.1 `χ°` and its Checks; §1.3 additivity |
| 8.4 | CharacteristicSubmanifoldsOfThreeManifolds §§4.1, 4.3, 6.2–6.6 | yes | yes | §6.3 embedded simultaneous form; §6.6 even number of circles |
| 8.4 | GeometrizationAndItsConsequences §5.1 | yes | yes | |
| 8.4 | GeometricTopology §8.4 | yes | yes | |
| 8.4 | GeometricTopologyPartII §§8.1, 8.2 | yes | yes | |
| 8.4, 8.5 | SeifertFiberedSpaces §§1.2, 3.1–3.4 | yes | yes | |
| 8.5 | CharacteristicSubmanifoldsOfThreeManifolds §§1.5, 5.2, 8.2 | yes | yes | for the Check |
| 8.5 | GeometrizationAndItsConsequences §5.3 | yes | yes | for the Check |
| 9.1 | GeometricConvergenceOfHyperbolicManifolds §§5.2, 5.3 | yes | yes | items 2, 5, 6 as cited |
| 9.1 | GeometrizationAndItsConsequences §§5.2–5.3 | yes | yes | |
| 9.1 | GeometricTopology §§7.2, 7.3 | yes | yes | |
| 9.2 | ScalarCurvatureAndHyperbolicVolume §§7.5, 8.5, 8.8 | yes | yes | min-volume form in §8.8 |
| 9.2 | GeometrizationAndItsConsequences §§3.4, 5.2, 5.3 | yes | yes | |
| 9.2 | CharacteristicSubmanifoldsOfThreeManifolds §6.3 | yes | yes | |
| 10.1 | GeometricTopology §7.3; GeometricTopologyPartII §8.3 | yes | yes | |
| 10.1, 10.2 | SeifertFiberedSpaces §5.3 | yes | yes | image an extension of signed permutations by the twist group |
| 10.3 | GeometricTopology §7.3; KleinianGroups §2.1 | yes | yes | |
| 11.1 | SeifertFiberedSpaces §5.4 | yes | yes | global form, Lemma 6.16 |
| 11.1 | GraphManifolds §§2.4–2.6 | yes | yes | |
| 11.1 | GeometricTopology §8.5 | yes | yes | |
| 11.2 | SeifertFiberedSpaces §5.5 | yes | yes | `L > 0` |
| 12.1 | CharacteristicSubmanifoldsOfThreeManifolds §6.6 | yes | yes | |
| 13.1 | GeometricTopology §1.7 | yes | yes | |
| 14.1 | FourManifolds §§1.3, 2.4, 6.1, 7.2 | yes | yes | |
| 14.1 | IntegralLattices Layer 6 | yes | yes | item 6A |
| 14.1 | PositiveScalarCurvature §§3.2, 3.3 | yes | yes | |
| 14.1 | SeibergWittenTheory §§5.2, 8.3 | yes | yes | |
| 14.1 | TaubesGromov §§0.2, 9.1 | yes | yes | |
| 14.1 | ComplexKahlerGeometry §§7.2, 7.4 | yes | yes | |
| 14.2 | TopologicalManifolds §3.5 | yes | yes | both Wall items |
| 14.2 | TangentialBordism §8.4 | yes | yes | |
| 14.2 | SurgeryTheory §6.1 | yes | yes | effect of a surgery on `π₁` |
| 14.2 | CerfTheory §3.2a | yes | yes | creation and cancellation; handle slide |
| 14.2, 14.5 | WhiteheadTorsionAndSCobordism §§3.1, 5.1–5.3 | yes | yes | |
| 14.2, 14.3 | FourManifolds §2.4 | yes | yes | |
| 14.3 | FourDimensionalTorusSurgery §4.4 | yes | yes | closed union; the boundary form is this roadmap's target |
| 14.5 | FourManifolds §3.2 | yes | yes | |

- Source locators checked against the text: 58 (CFW 43, FKNSWW 14, FaulhuberSteinerberger 1), covering the fifteen sampled sections; the README flags no locator as unverified.
- Library declarations opened at the pins: Tau Ceti `TauCeti.BoundaryPushout.isManifold` (Geometry/Manifold/Gluing/Boundary/Basic.lean), `TauCeti.SmoothLinkEmbedding.SmoothAmbientIsotopic` (KnotTheory/SmoothLink/Isotopy.lean), `TauCeti.Manifold.Orientation`, `TauCeti.dirichletDomain`, and the six further names of the Tau Ceti contract; Mathlib `real_inner_le_norm`, `Matrix.PosSemidef.fromBlocks₁₁`, `Matrix.det_fromBlocks₁₁`, `Matrix.PosDef.det_pos`, `Graph`. All present. Mathlib has no Sylvester criterion, so §4.2 duplicates nothing.
- Cross-roadmap citations resolved: 83 section ids in 23 roadmaps, on main or at the heads of the open pull requests; all found.
- Elaboration: `lake env lean` on `Suggested.lean` gives five `sorry` warnings and nothing else. The eleven elaborated types match the README's statements; no binder is lost.
- One-tactic probe (`simp`, `rfl`, `exact?`, `decide`): closes none of the five theorems. No padding.
- Dependency check: `depcheck: 50 roadmaps, 176 edges, 0 problem(s)`. Twelve suppliers are open pull requests that the merge order does not list, so I checked them by hand: none of their READMEs cites this roadmap on a needs line or as a supplier.
- Section check: 73 lines, all `UNRESOLVED … no roadmap has that name`, all for eleven suppliers that are open pull requests (see below). No `CYCLE`, `HELD`, `NO-NEEDS` or `UNSECTIONED` line.
- Pull request text: the title and description agree with the head (new roadmap, the suppliers, what `Suggested.lean` states, the list of source errors).

Downstream use: Theorem A (§12.3, the summary's headline), 6 clauses: closed oriented `S` → TopologicalQuantumFieldTheories §1.4; `Ṁ(S)` → §1.4 morphisms `∅ → S`; gluing → §1.4 dagger; pairing and positivity → §1.1; diagonal dominance of `c` → §7.2 given `(PC)`; `(PC)` → §12.2 via §8.3 (a side `T² × I` or `K̃`) and §§8.5, 9.2, 12.1 (the rest). Lean: not statable, the supplier having no gluing on classes at the pins, as both docstrings say.

Downstream use: non-positivity in dimension four (§14.4), 4 clauses: `Bord_4` → TopologicalQuantumFieldTheories §1.4; exotic pair → §14.1; cork → §14.2 (TopologicalManifolds §3.5, SurgeryTheory §6.1, CerfTheory §3.2a, WhiteheadTorsionAndSCobordism §5.3); lightlike computation → §14.3. Lean: not statable, same carrier.

Downstream use: FKNSWW Theorem 4.1 corrected (§14.3), 4 clauses: unitary TQFT → TopologicalQuantumFieldTheories §3.1; norm identity → §2.2; isomorphic forms → FourManifolds §2.4; additivity with boundary → §14.3's own target.

Overlap check: read CharacteristicSubmanifoldsOfThreeManifolds, SeifertFiberedSpaces, GeometrizationAndItsConsequences, TopologicalQuantumFieldTheories, ScalarCurvatureAndHyperbolicVolume, GraphManifolds, GeometricTopology, KnottedSurfaceMovies; shared objects and owners: bordism categories, TopologicalQuantumFieldTheories §1.4 (cited, no longer copied); fibre slips and Lemma 6.16, SeifertFiberedSpaces §5.4 (cited); the gluing number, SeifertFiberedSpaces §5.5 with the JSJ instance here; Conventions 4.14–4.18 and universal pairings, this roadmap. TopologicalQuantumFieldTheories' scope still says this roadmap owns positivity "in every dimension", while this one plans dimensions at most four and says so.

Source independence: 16 passages compared with 3 sources, none shared; largest share CFW, 88 of about 125 lines with a source citation. Contents compared with CFW §§2–7: Layers 5–12 follow the lexicographic order of the complexity, which the needs force (7.2 ← 5.1, 5.2, 6.1; 9.2 ← 8.4, 8.5; 11.3 ← 10.2, 10.3; 12.2 ← 7.2, 8.3, 11.3, 12.1); the layer scopes are the roadmap's own (Layer 1 added, graphs moved to Layer 4, `c_κ`, `c_S♯`, `Θ` new, CFW §§5.1, 5.3 left to a supplier): independent.

Research link: the headline targets are the positivity theorems of Freedman–Kitaev–Nayak–Slingerland–Walker–Wang (2005), posed to measure what unitary TQFTs can detect, and Calegari–Freedman–Walker's Theorem A (2010); Kreck–Teichner (2008) settle dimensions at least five. Rests on the README's summary and references and on CFW §1 and FKNSWW §1 as read.

Scope: mainstream mathematics — the headline targets are stated in CFW, J. Amer. Math. Soc. 23 (2010) 107–188, and FKNSWW, Geom. Topol. 9 (2005) 2303–2317; venues read from the arXiv journal reference and the printed running heads. No cited author is the pull request's author.

## Not verifiable

- Freedman–Quinn, *Topology of 4-manifolds*, §7.1D (§14.5): a book; no open copy.
- Wall, *On simply-connected 4-manifolds*, Theorem 2, and *Diffeomorphisms of 4-manifolds*, Theorem 2 (§14.2): J. London Math. Soc. 1964, paywalled.
- Myers 1993, Theorem 1.1, and Hatcher's *Notes*, Theorem 2.3: not fetched; cited through suppliers or in a Check.
- CFW's numbering in the published JAMS version: read in arXiv v3. FaulhuberSteinerberger's in J. Math. Anal. Appl.: read in the arXiv version.
- The full routes of §§8.4–8.5, 10.2 and 12.1 were read and their Checks recomputed, but not verified step by step.

Automatic checks set aside as false positives: the 73 unresolved-citation lines of the section check. Each is a needs-line citation of one of eleven suppliers that are still open pull requests (TopologicalQuantumFieldTheories, SphereSystemsInThreeManifolds, CharacteristicSubmanifoldsOfThreeManifolds, SeifertFiberedSpaces, GeometrizationAndItsConsequences, ScalarCurvatureAndHyperbolicVolume, TopologicalManifolds, WhiteheadTorsionAndSCobordism, SurgeryTheory, FourDimensionalTorusSurgery, GeometricTopologyPartII). The check reads a tree that does not contain them. Every cited section exists at its supplier's head, the description lists all eleven as dependencies, and the lines will remain until those pull requests merge.

## Source issues

- **Error** in CFW at Theorem 3.27, p. 18 (arXiv v3): the source says `c₃` of Definition 3.26 satisfies the Lemma Schema; it should be completed by a term recording components up to reversal, since `(L(7,1)#L(5,1)‾)⊔L(5,1)` against `(L(7,1)#L(5,1))⊔L(5,1)‾` ties every term; affects a stated result.
- **Error** in CFW at the proof of Theorem 3.27, Claim, subcase `x_BB > u'_AA`, p. 19 (arXiv v3): the source says `p_BB > p_AB` follows; it should be dropped, since `R_A={3}`, `R_B={2}`, pairs `(10,10,10)`, `(0,1,0)` give `p_BB < p_AB`; affects the proof.
- **Error** in CFW at Lemma 4.22, p. 25 (arXiv v3): the source says `c_S(AB) ≤ max(c_S(AA), c_S(BB))`; it should be restricted or the complexity changed, since a Seifert piece over `D(2,3)` with frontier annuli paired differently gives one JSJ torus against two; affects a stated result.
- **Error** in CFW at Theorem 4.17, p. 23 (arXiv v3): the source says `T² × I` and `T³` are the only exceptions off the exceptional list; it should also exclude the Hantzsche–Wendt manifold; affects a stated result.
- **Gap** in CFW at the proof of Lemma 3.8, p. 11 (arXiv v3): the source says the bundle extended as a product over `S` extends over `B`; it should be the restriction to `S` of the bundle on the component of `B`; affects the proof.
- **Gap** in CFW at §5.3, p. 32 (arXiv v3): the source says Lemma 5.4 applies directly to cusped manifolds; it should be argued anew, since the proof treats every arc as orthogeodesic and cusp-crossing arcs are not; affects the proof.
- **Gap** in CFW at Theorem 5.23, p. 42 (arXiv v3): the source excludes only sphere and torus components of `S`; it should require every component to have negative Euler characteristic, as the volume theorem it uses needs; affects a stated result.
- **Error** in CFW before Lemma 6.18, p. 65 (arXiv v3): the source says a fibre slip changes `gn` by exactly the integer of Lemma 6.16; it should be `−L` times that integer, `L` the fibre pairing; affects the proof.
- **Error** in CFW at Lemma 6.22, p. 67 (arXiv v3): the source says domination gives `⟨x,O'y⟩ < max(⟨x,Ox⟩,⟨y,Oy⟩)`; it should assume `O'` positive semidefinite, since `O=0`, `O'=−I`, `x=−y` fail; affects a stated result.
- **Gap** in CFW at theorem 7.1, sketch, p. 72 (arXiv v3): the source says `b_θ(X)` determines how `θ` propagates over a Seifert piece; it should be argued otherwise, since two involutions of a four-holed disc times a circle with `b_θ=3` differ; affects the proof.
- **Misprint** in FKNSWW at Lemma 2.3, p. 2306: the source takes a maximum in a partially ordered set; it should be "strictly below one of the two doubles"; affects nothing.
- **Gap** in FKNSWW at the proof of Theorem 3.1, p. 2308: the source says the sphere case reduces to Lemma 3.2; it should be argued, since gluing along several spheres creates `S¹ × S²` summands; affects the proof.
- **Error** in FKNSWW at Theorem 4.1, p. 2313: the source says homotopy equivalent simply connected 4-manifolds; it should be an orientation-preserving homotopy equivalence, since `e^{iασ}` separates `ℂP²` and `ℂP²‾`; affects a stated result.
- **Error** in FKNSWW at Theorem 4.2, p. 2313: the source says s-cobordant 4-manifolds; it should be an oriented s-cobordism, since `ℂP² × I` joins `ℂP²` to `ℂP²‾` with unoriented ends; affects a stated result.

## For the human reviewers

- Theorem A's plan rests on about sixteen steps the README marks as having no proof in the literature (listed in §12.3), and on its claim that CFW's Lemma 4.22 and Theorems 3.20 and 3.27 are false as published. No refereed source contains these repairs.
- This review recomputed the counterexamples of §§7.1, 7.2, 8.5 and 11.3, the mixed pairs of §8.3 and the Checks. It did not verify step by step the routes of §§8.4–8.5, 10.2 and 12.1, on which Theorem A rests.
- The complexities `c_κ`, `c_S♯` and the cusp term `Θ` are defined in this roadmap and in no cited source; the headline statements themselves are those of the two refereed papers, with corrected hypotheses in §§9.1, 14.3 and 14.5.
