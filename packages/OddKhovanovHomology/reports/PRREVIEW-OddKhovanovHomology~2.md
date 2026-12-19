# Review of OddKhovanovHomology (pull request #7187 at ce43b34)
**Verdict:** accepted

**Summary.** Accepted: no finding. All six findings of the previous review are repaired at this head, and the full pass over the mathematics, the suppliers and the Lean file found nothing false. There is one small correction (the non-isomorphism of §6.3 is proved for graded algebras only) and no format note. One fact is left for the human reviewers: the functoriality layer rests on a preprint without a journal reference.

## C01 — The argument of §6.3 separates `Hⁿ ⊗ ℤ[i]` from `OH^n_τ` as graded algebras only

The last bullet of §6.3 (lines 747–751) calls the three algebras "pairwise non-isomorphic" and separates the first two by their centres "in quantum degree `−2`". An isomorphism that does not preserve the grading need not carry the degree `−2` part of one centre to that of the other, so the comparison rules out graded isomorphisms and no others. Naisse–Vaz, Proposition 5.21, argues the same way, through the graded rank of the centre.

Say "pairwise non-isomorphic as graded algebras". For `n = 2` the ungraded statement also follows, from total ranks: the centre of `H²` has rank `6`, and that of `OH²_τ` has rank `3` (rank `1` in degree `0`, none in degree `−2`, and the two top-degree elements of `a(OH)a` and `b(OH)b`, which every off-diagonal element annihilates for degree reasons). If the ungraded statement is wanted for all `n`, it needs an invariant of that kind.

## Previous review's findings

- R01 (splitting fails for the empty diagram): repaired. §4.4 now reads "For a diagram `D` with at least one component, prove `C_odd(D) ≅ C°(D)⟨1⟩ ⊕ C°(D)⟨−1⟩`"; the Summary and §5.2 carry the same hypothesis, and the empty diagram is a Check (rank `1` against `2`).
- R02 (framed link in `Σ(L₀)`): repaired. §8.2 now applies the spectral sequence "to the framed link in `Σ(L)` with one component for each crossing, whose surgeries `Σ(L)(I)` … are the branched double covers of the complete resolutions", as in Ozsváth–Szabó, proof of Theorem 6.3.
- R03 (second 2-handle map): repaired. §8.2 now says the map "sends `ξ · Θ` to `ξ ∧ [K″]` times a generator of the target", which is Ozsváth–Szabó, Proposition 6.1.
- R04 (even quasi-alternating headline absent from Lean): repaired. `determinant`, `IsQuasiAlternating` and `free_reducedKhovanovHomology_of_isQuasiAlternating` are declared and elaborate; §5.3 states the same theorem.
- R05 (unowned facts about `Hⁿ`): repaired by the new §6.4, which states associativity and the central element `Σ_a x_{a,k}` with routes, and says they "belong with Khovanov's arc algebra, in Layer 2 of the KhovanovArcAlgebras roadmap". Both routes were checked (table below).
- R06 (torsion Check on `T(2, m)`): repaired. The Check now reads "`ℤ/2` summands for `m ≥ 3` and is free for `m = 1` (the unknot) and `m = 2`", which is the table of KhovanovHomology §6.4.
- C01–C06, N01, N02: all applied (one description of the arrow bit; "`A` and `Y`" in §2.3; the case `m = 1`; the Layer 6 reason in the docstring; the one-tactic declarations removed; the Lubawski–Putyra title; no pull-request numbers; no declaration without a docstring).
- The earlier question on the contraction order in §6.1 is settled in the README's favour: the band joining the two copies of an inner arc of `b` crosses the copies of the arc surrounding it until that arc is contracted, so the outer arc must come first, and the choice of Naisse–Vaz, Remark 3.1, does that.

## Verified sound

| target | instances tried | values computed (roadmap / check) | result |
| --- | --- | --- | --- |
| 1.1 covering ring | `(3,1)`, `(1,0)`, units | `2+π ↦ (3,1)`; `1 ≢ 0`; units `(±1,±1)`, four | true |
| 1.2 `prod_mul_prod` | `l=[s]`, `m=[s]`; `m=[s,t]`; `m=[t]` | `0=0`; `0=0` (repeated generator); `st = p·ts` | true |
| 1.3 split | `s=a+pb` on `a−b`; swap; split∘merge | `−ab+p·ba = −ab+p²ab = 0`; `b+pa = p(a+pb)`; `(1+p)m` | true, needs `p²=1` |
| 1.4 specializations (sample) | `v=Σr_s s` at `p=−1`; label convention | `v² = Σ_{s<t} r_s r_t(st+ts) = 0`; `circleBasis` has `true = X` | true; `[Finite S]` in Lean |
| 2.1 edge maps (sample) | Tau Ceti declarations | merge/split dichotomy, circle maps, `smoothingTurn` exist at the pin | true |
| 2.2 face scalar | two disjoint splits; ladybug | `s_a s_b = π s_b s_a`; `(1+π)m`, `π(1+π)=1+π` | true |
| 2.3 cocycle | sign conventions at `π=−1` | `−σ = 1` on `A`, `Y`; `−1` on `C`, `X` = ORS type `Y` (proof of Lemma 1.2) | true |
| 2.4 sign assignments (sample) | two crossings, `σ=π`; `π=1` | `1 ≠ −π`; `−π·1 = −π·1·1`; cube sign: one edge of four | true; MW Lemmas 2, 5 read |
| 2.5 unified complex (sample) | positive kink; other resolution order | kernel of merge `a−b`, `ab` in degrees `0, −2`, shifted to `±1`; a split would give `4, 2` | true |
| 2.6 pullback | kernel of `toEven` | `(1−π)ℤ_π ≅ ℤ` with `π = −1`; pairs `(0, 2y)` | true |
| 3.4 smooth links (sample) | KhovanovHomology §§4.3, 4.6, 8.6, 8.8 | headings: move dictionary, smooth links, relative Reidemeister, reparametrizing | true |
| 3.5 types `X`, `Y` (sample) | MW Theorem 2, Lemma 13, introduction | homotopy equivalent, equal ranks, Smith form ⇒ isomorphic; ORS proof called incorrect | true |
| 4.1 coefficients (sample) | UCT in cochain form | `Hⁱ(C⊗𝔽₂) = Hⁱ⊗𝔽₂ ⊕ Tor(Hⁱ⁺¹, 𝔽₂)` | true |
| 4.2 Euler characteristic (sample) | trefoil; Tau Ceti statement | `q+q³+q⁵−q⁹ = (q+q⁻¹)(q²+q⁶−q⁸)`; hypothesis `0 < componentCount` | true |
| 4.4 reduced theories | marked split; unlink; empty | `(a+pb)a = ab`, `(a+pb)b = b·pa`; `(0,±1)` → `2,0,0,−2`; rank `1` vs `2` | true with the new hypothesis |
| 4.5 mirror | dual complex | free `(i,j)→(−i,−j)`; torsion at `k` → `1−k` | true |
| 4.6 reversal (sample) | `n₋+2l`, `n₊−2l` | `i−2l`, `j−2l−4l = j−6l`; Putyra (60) in his indexing | true |
| 5.1 small links (sample) | trefoil, Hopf, `𝔽₂` | reduced `(0,2),(2,6),(3,8)` → six; even over `𝔽₂`: `4 + 2 = 6` in the same bidegrees | true |
| 5.2 determinant | `q=−i`; loop value at `T=i`; reorientation | `(−1)^i(−i)^j = i^{−δ}`; `−(i+i⁻¹)=0`, unlink `0`; crossing weights of norm `1` | true |
| 5.3 quasi-alternating (sample) | OSz Definition 3.1; `m=1,2`; KhovanovHomology §6.4 | `det ≠ 0` in the definition; `2 = 1+1`; torsion rows need `r ≥ 1`, so `m ≥ 3` | true |
| 5.4 `T(3,4)` (sample) | ORS §5; `δ`; `Δ(−1)` | odd `δ = 6,6,6`; even adds `6, 4`: sum `−3`; `(t⁸+t⁴+1)/(t²+t+1)` at `−1` is `3` | true |
| 6.2 arc algebra | degrees with `⟨−n⟩`; `n=1` | `(x−n)+(y−n)` ↦ `x+y−n−n`; `1_a` in `0`; `ℤ[x]/(x²)` | true |
| 6.3 quasi-associativity (sample) | NV 5.2–5.21; centre in degree `−2` | `φ_C = ψ_C/2` on `Gⁿ×ℤ₂`; `2 z_a ∧ x = 0` forces `z_a = 0` for `n ≥ 2` | true; graded only (C01) |
| 6.4 arc algebra facts | saddles of `C_bba`; degree | each saddle joins an untouched circle: merge; `n−2−n = −2`; commutative at `p=1` | true |
| 7.2 functoriality (sample) | MW Theorems 1, 5, Corollary 1, Lemma 14; Putyra 12.1 | scalars `±1, ±π`; target category modulo them | true |
| 7.3 handle | split then merge | `(1+π)m`: `0` at `−1`, `2X` at `1` | true |
| 8.1 branched covers (sample) | OSz Proposition 2.1; GeometricTopology §§1.4, 4.4, 5.1, 5.2 | three fillings of one manifold; `H₁` of order `det` | true |
| 8.2 spectral sequence | OSz Theorems 1.1, 4.1, 6.3, Proposition 6.1, Corollary 1.2 | ambient `Σ(L)`; `ξ·Θ ↦ π(ξ)·Θ′` and `ξ∧[K″]·Θ″`; `rk HF̂ ≤ rk Kh̃` | true |
| Headline: unified complex | Lean docstring | no face classification at the pin | not statable, named |
| Headline: QA even (Lean) | parse; empty code; planarity | `A ∧ (Σ = det) ∧ ∃ r`; class has no empty code; `hD'`, `hD` in constructors | matches §5.3 |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 2.1 | KhovanovHomology §1.5 | yes | yes | adjacent states, merges and splits |
| 2.2 | KhovanovHomology §§1.6, 1.8, 8.2–8.3 | yes | yes | disc/band models, local planar calculus, complement regions, orientation bits of crossing-free circles |
| 2.3 | KhovanovHomology §1.8 | yes | yes | local planar calculus; the three-crossing cases are classified here |
| 3.2 | KhovanovHomology §§1.3, 1.8, 4.2, 4.4 | yes | yes | words of moves, local configurations, planar move relation on `IsReidemeisterMove`, cancellation and cone patterns |
| 3.3 | KhovanovHomology §4.2 | yes | yes | planar-restricted move relation, planarity of every generator |
| 3.4 | KhovanovHomology §§4.3, 4.6, 8.6, 8.8 | yes | yes | §4.6 gives the route (§8.6 relative labelled Reidemeister theorem, §4.3 dictionary, §8.8 reparametrization) for `SmoothLinkEmbedding` |
| 3.5 | KhovanovHomology §6.1 | yes | yes | integral differentials and Smith normal form |
| 4.1 | KhovanovHomology §5.2 | yes | yes | universal coefficients for bounded finite free complexes |
| 4.3 | KhovanovHomology §§1.7, 5.1 | yes | yes | vertex resolutions `D₀`, `D₁`; decomposition of the cube into its faces at `c` |
| 4.4 | KhovanovHomology §§5.7–5.8, 6.1 | yes | yes | action at a mark, reduced complex, Smith normal form |
| 4.5 | KhovanovHomology §5.4 | yes | yes | mirror as finite free graded dual, both degrees reversed |
| 4.6 | KhovanovHomology §5.5 | yes | yes | integer diagram linking count and its law under orientation reversal |
| 5.1 | KhovanovHomology §§6.1–6.3 | yes | yes | Smith normal form, the fixed small-link codes, trefoil and Hopf values with the `ℤ/2` in `Kh^{3,7}` |
| 5.3 | KhovanovHomology §§1.7, 5.1, 5.8–5.9, 6.4 | yes | yes | vertex resolution, skein, `0 → C̃⟨−1⟩ → C → C̃⟨1⟩ → 0`, based invariance, `T(2, m)` table |
| 5.4 | KhovanovHomology §6.1 | yes | yes | Smith normal form of integral differentials |
| 6.1 | TemperleyLieb §§2.1, 3.3 | yes | yes | §2.1: composition with its closed circles; §3.3: reflection involutions |
| 6.1 | KhovanovHomology §1.8 | yes | yes | planar merge-or-split dichotomy; cup/cap Check |
| 6.3, 6.4 | none (own §6.4) | — | — | KhovanovArcAlgebras is named as the owner, not consumed |
| 7.1 | KhovanovHomology §§7.1–7.5 | yes | yes | collared link cobordisms, local events and movies, movie presentation theorem |
| 7.2 | KhovanovHomology §§7.5, 7.8 | yes | yes | Carter–Saito movie moves; quotient of the homotopy category by a common sign and the projective functor |
| 8.1 | GeometricTopology §§1.4, 4.4, 5.1–5.2 | yes | yes | connected sum, determinant as order of `H₁` of the double branched cover, link exteriors, Dehn filling |
| 8.2 | HeegaardFloer §§6.8–6.9, 7.3, 8.2 | yes | yes | §6.9: triangles, surgery triangles, `#^r(S¹×S²)`; R2a: polygon arrows, hypercube differential |

- Downstream use: unified complex with its even and odd specializations, 9 clauses: code → Tau Ceti `OrientedPDCode`, `IsPlanar`; arrows → Conventions 4, §2.1; vertices → §1.2 on `ResolvedCircle`; edges → §§1.3, 2.1; `σ_Y` → §2.2; `ε` → §§2.3–2.4; complex → §2.5; even → `khovanovComplex`, `resolutionCubeBaseChangeIso`; pullback → §§1.1, 2.6.
- Downstream use: Reidemeister invariance, 4 clauses: `ReidemeisterEquiv` → Tau Ceti; local maps → §3.2; sign extension → §2.4; `HomotopyEquiv` → Mathlib.
- Downstream use: quasi-alternating freeness, 6 clauses: class → `IsQuasiAlternating` (`unknot`, `ReidemeisterEquiv`, `resolveCrossing`); determinant → `determinant` on `jonesPolynomial`; `Kh̃_odd` → §4.4; skein → §4.3; coefficients → §4.1; even half → `reducedKhovanovComplex`, stated in Lean.
- Source locators checked against the text this round: about 40, in Ozsváth–Szabó (9), Naisse–Vaz (12), Migdail–Wehrli (8), Ozsváth–Rasmussen–Szabó (7), Putyra (2), Manolescu–Ozsváth (2).
- Library declarations opened at the pins: the 36 Tau Ceti names of the supplier contract found; statements read for `jonesPolynomial` (variable `T = t^(1/2)`, empty code `1`), `khovanovEulerChar_eq_mul_eval₂_jonesPolynomial`, `reducedKhovanovComplex`, `IsReidemeisterMove`, `circleBasis`; Mathlib `Module.Basis.ExteriorAlgebra`, `AdjoinRoot.powerBasis'`.
- Cross-roadmap citations: all resolve on main; sections read this round: KhovanovHomology §§5.5, 5.8, 5.9, 6.4 and the openings of §§1.8, 5.1; HeegaardFloer §§6.9, 8.2 (R2a); GeometricTopology §4.4. KhovanovArcAlgebras read at its open head (§§2.3, 2.6 hold the two facts of §6.4).
- Elaboration: `Suggested.lean` elaborates with `sorry` the only warning (8 theorems). `#check` of the declarations matches the README's generality. One-tactic probe (`simp`, `rfl`, `infer_instance`, `intro; simp_all`): none of the 8 closes.
- Dependency check: `depcheck: 47 roadmaps, 154 edges, 0 problem(s)`.
- Automatic checks: all passed. No change outside the folder.
- Overlap check: read KhovanovHomology (main), KhovanovArcAlgebras, AnnularKhovanovHomology, EquivariantKhovanovHomology, GlNLinkHomologyFunctoriality, KnottedSurfaceMovies; the only shared object is Khovanov's arc algebra `Hⁿ`, owner KhovanovArcAlgebras (still a pull request, so §6.4 states the two facts used and names it). Quasi-alternating links, the determinant of a PD-code and odd Khovanov homology are owned nowhere else.

Source independence: about 40 locators read and the whole README and Lean file scanned for shared runs of 8 words against 10 sources; the shared runs are titles of cited works and three phrases of at most 10 words (Migdail–Wehrli, introduction and §3.1). Largest share: Ozsváth–Rasmussen–Szabó, 31 of about 110 author citations. Contents compared with ORS §§1–5: Layers 2–5 share its order, which the *Needs:* chain forces (§3.3 ← §2.5; §4.4 ← §§3.3, 4.3; §5.3 ← §§4.1, 4.3–4.4, 5.2), and each layer draws on three or more sources. Independent.

Research link: Layers 2–5 build the odd Khovanov homology of Ozsváth–Rasmussen–Szabó (2013), introduced to lift over `ℤ` the branched double cover spectral sequence of Ozsváth–Szabó (2005) (ORS Conjecture 1.9; Layer 8). Layer 7 is Migdail–Wehrli's (2024) proof of Putyra's functoriality conjecture (2014, Conjecture 12.1). This rests on the sources read.

Scope: mainstream mathematics — the headline targets are in Ozsváth–Rasmussen–Szabó (Algebr. Geom. Topol. 13, 2013), Putyra (Banach Center Publ. 103, 2014), Putyra–Shumakovitch (J. Knot Theory Ramifications 25, 2016), Naisse–Vaz (Fund. Math. 241, 2018) and Ozsváth–Szabó (Adv. Math. 194, 2005), venues as on the arXiv records. Functoriality rests on the Migdail–Wehrli preprint; its notions are refereed (Putyra).

## Not verifiable

- The Migdail–Wehrli venue: arXiv:2410.23455v2 carries no journal reference.
- The Gökova proceedings venue of Manolescu–Ozsváth: only the arXiv text was read.
- Bloom, Scaduto, Naisse–Putyra, Schelstraete–Vaz, Ellis–Lauda, Brundan–Ellis and Grigsby–Wehrli: cited only for scope boundaries; not opened.

## Source issues

- **Misprint** in Naisse–Vaz at Theorem 5.13, p. 29: the source says the twist is defined on `N₂(G² × ℤ)`; it should be `N₂(Gⁿ × ℤ)`, as the proof and Lemma 5.12 use; affects nothing.

## For the human reviewers

- The functoriality headline (Layer 7) and the type `X`/`Y` comparison (§3.5) rest on Migdail–Wehrli, arXiv:2410.23455v2, which has no journal reference. The notions it uses are in Putyra (Banach Center Publ. 103, 2014) and Ozsváth–Rasmussen–Szabó (Algebr. Geom. Topol. 13, 2013).
