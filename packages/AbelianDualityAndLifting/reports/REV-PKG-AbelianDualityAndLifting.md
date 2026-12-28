<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/48261#issuecomment-8139696511 -->
Review (claude) of 738bf9c

Verdict: needs_changes

**Source independence:** 16 passages compared with 4 sources (EGA4-4, Stacks, OAI26TCD, OAI26lib), none shared; largest share OAI26lib, 117 of 126 locators; contents compared with OAI26lib: independent at the level of layers (the library is a file tree with no table of contents; the three layers are the roadmap's), while §§1.2–3.7 each carry one specification class of the library, as the filed text asks, in an order the needs lines force (§1.2 and §2.3 before §2.4; §2.4 before §§3.5, 3.6, 3.7). SGA7VII could not be read.

**Research link:** §§2.4 and 3.5–3.7 state the duality, Frobenius–Verschiebung and biextension statements that the formal development OAI26lib (OpenAI, 2026) uses on its route to the Birch–Swinnerton-Dyer formula over function fields, whose manuscript OAI26TCD (OpenAI, 2026) uses the dual and the Poincaré biextension as known in Proposition 13.2 and §13.2.2; rests on the README's provenance section and both texts.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the test of published mathematics for OAI26lib, the unrefereed OpenAI collection that carries the headline classes (read at commit 25d68c0). Field: algebraic geometry of abelian schemes. No cited author matches the roadmap's author. Fit: every headline elaborates against Tau Ceti's `AbelianVariety` and `AbelianScheme`.

**For the human reviewers:** this review raises 4 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The new section AbelianSchemesAndArithmeticModuli §A3.14 cites SchemeAndStackFoundations §1.15 for descent of a line bundle along a torsor, and that section states no descent

   An implementer of §A3.14 who follows its needs line finds the definition of torsors and of torsor classes, and nothing that lets a character of `H` descend the trivial bundle along `f : A → B`, which is the converse half of the bijection the section claims; the scheduling built from the needs line also misses the section that does the work. The sentence is in `additions/line-bundles-trivial-pullback-characters.md`, in the proof: "descent along torsors is SchemeAndStackFoundations §1.15", and the needs line repeats `SchemeAndStackFoundations §1.15` alone. I opened SchemeAndStackFoundations on main: §1.15 ("Torsors, torsor classes and the multiplicative group") defines `IsTorsor`, its API (`Torsor.trivial_iff_section`, `Torsor.hom_isIso`, `Torsor.baseChange`, `Torsor.toSheafTorsor`), `torsorClasses` and `Gm S`; the words "descent" and "descend" do not occur in it. Effective descent of quasi-coherent modules along an fpqc covering is §1.1 of the same roadmap (`qcoh_fpqc_descent`), and AbelianSchemesAndArithmeticModuli §A7.2 itself cites "§§1.1, 1.15 and 1.16 (descent along an étale trivialization, torsors, pushforward of torsors)" with that division of labour.

   The smallest change: in the proof of §A3.14 write "`f` is an fppf covering, so a descent datum on `O_A` is effective (SchemeAndStackFoundations §1.1, `qcoh_fpqc_descent`); `f` is an `H`-torsor in the sense of SchemeAndStackFoundations §1.15", and make the needs line `A0.3, A3.1, A3.5; SchemeAndStackFoundations §§1.1 and 1.15`. Tested on the instance that shows the gap: for `f = [2]` on an elliptic curve the four characters of `E[2]` give four descent data on `O_E`, and it is §1.1, not §1.15, that turns them into the four bundles `O([t] − [0])` of the section's own Check. The filed text (Addition 3 (i), board issue 45396) writes "(SSF §1.15)" after "the `H`-torsor `f`", where it names the torsor; the unit turned that into a claim about descent.

**Summary.** The package is mathematically sound as far as I could compute: `Suggested.lean` elaborates with `sorry` as the only warning, none of its eight theorems closes in one tactic, every sampled locator holds, every cited library declaration exists at the pins, and the filed text is carried without departure. One finding blocks: the section the package adds to AbelianSchemesAndArithmeticModuli as §A3.14 rests its descent step on a section of SchemeAndStackFoundations that does not state descent. There are two small corrections and two format notes, none blocking.

## C01 — The needs lines cite the eight added sections by layer and description, while the prose and the supplier contracts cite them by id

In the `*Needs:*` lines of §§1.1, 2.3, 2.4, 3.5, 3.6 and 3.7 and in the three Dependencies paragraphs, the sections this package adds appear as "SchemeAndStackFoundations Layer 3 (its section on tangent modules …)", "GroupSchemesOverABase Layer 5 (its section on multiplication by an invertible integer)", "AbelianSchemesAndArithmeticModuli Layer A2 (its section on the duality locus)", and so on, although each unit now carries its id (`additions.json`: A1.10, A2.11, A2.12, A3.14, A7.10, 6.19, 5.6, 3.15) and the text two lines above cites `§3.15`, `§5.6`, `§A2.11`. A reader of the needs line sees a dependency on a whole layer where one section is used, and the two ways of citing the same section do not match. Write the ids on those lines (`SchemeAndStackFoundations §3.15`; `GroupSchemesOverABase §§4.9 and 5.6`; `AbelianSchemesAndArithmeticModuli §§… and A2.11`; `ShimuraCompactifications §§6.18 and 6.19`), as the package stage asks of every supplier section.

## C02 — Clause (a) of §3.5 is stated for `n ≥ 0` and cited to a section stated for `n ≥ 1`

§3.5 opens with "`n ≥ 0`" (line 624) and carries (a) as "Cited: ShimuraCompactifications §6.19"; the unit `additions/iterated-frobenius-verschiebung.md` is stated "for `n ≥ 1`". The case `n = 0` is true and trivial (`F_S^0 = id`, `F_c` is the isomorphism `G ≅ H` given by `c`, `V_c` its inverse, `[p⁰] = 1`; the first Check of §3.5 says as much), and the two Lean statements of §3.5 quantify over every `n : ℕ`. One clause in the route of (a) closes it: "for `n = 0`, `F_c` is an isomorphism and `V_c` its inverse".

## N01 — Two entries of the sources manifest

The `locator` of `OAI26lib` in `sources.toml` ends its list with "and the files named in the filed Source lines", which a reader of the manifest cannot resolve; the README's section on provenance names the files, and the locator can say "the files named in the README's section on provenance". The `venue` of `SGA7VII` reads "Lecture Notes in Mathematics" without the volume; the README has 288.

## N02 — Sources the added units cite that the supplier's reference list lacks

The units for §A1.10 and §A2.12 cite EGA IV₄ (Corollaires 17.9.5 and 18.12.6), the Stacks project (Tag 054F) and SGA 7 I, Exposé VII, with the locators this README's References give. The References of AbelianSchemesAndArithmeticModuli on main have a Stacks entry without that tag and no entry for EGA IV₄ or SGA 7 I; the port adds them to that list when it applies the units.

## Questions for the author

- In §A2.12 (1), "exactly one biextension structure with a given unit at the origin": is the unit a frame of `L` at `(0, 0)` that both partial laws are required to induce? I read it so, and with that reading the uniqueness argument (units of `X ×_S X ×_S Y` come from `S`) goes through; one clause saying what the unit is would settle it.
- The check of the needs of sections could not be run here (see Not verifiable). Does the author's own run of it on this README show no cycle?

## Adversarial table

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §1.1 (b) `IsBiadditive` | `P = pr₁^*O(0)` on `E × E`; `P = 0`; `G = S` | `P(id, 0) = O(0) ≠ 0`, so fails; `0 = 0 + 0` holds; on `G = S`, `(m × 1)^*P = P`, `p₁₃^*P + p₂₃^*P = 2P`, so `P = 0` | definition excludes the non-additive model; Check true | none |
| §1.1 (c) `P(nx, y) = n·P(x, y)` | `n = 0, −1, 2` with `P(0, y) = 0` | `n = 0`: `0 = 0`; `n = 2`: `P(x + x, y) = 2P(x, y)`; `n = −1`: `P(x, y) + P(−x, y) = P(0, y) = 0` | true | none |
| §1.1 (e) kernel clause | `E`, `f = g = [2]`, `j : E[2] → E` | `Q(2x, jh) = P(x, 2jh) = P(x, 0) = 0` | true | none |
| §1.1 (f) isomorphism criterion | `i = [2]` on `E` | `(1 × [2])^*P = 2P`; classified map `[2]`, kernel of order `4` | not representing, as stated | none |
| §1.1 (g) scalar action, additivity | `𝔾_m`; `μ_p`, char `p`; `[2] + [3]` | `(1 + bε)(1 + b′ε) = 1 + (b + b′)ε`; `a·(1 + bε) = 1 + abε`; `(1 + bε)^p = 1 + pbε = 1`; `(1 + 2bε)(1 + 3bε) = 1 + 5bε` | true; direction pinned | none |
| §1.2 `h¹(A, O_A) = dim A` (`finrank_cohomology_one_eq_dim`) | `Spec k`; `E`; `E₁ × E₂`; `E × α_p`; `𝔾_a` | `0 = 0`; `1 = 1`; `2 = 2`; Künneth `1·p + 1·0 = p > 1 = rdim`; `0 < 1` | true; both negative controls fail on the side stated | none |
| §2.3 (finiteness / surjectivity criteria) | `x ↦ (x, 0) : E → E × E`; `pr : E × E → E` | finite, `dim B = 2 > 1`, not surjective; surjective, `dim A = 2 > 1`, fibres of dimension `1` | hypotheses needed, as the Check says | none |
| §2.3 (quasi-inverse), (residue degree), (degree of a composite) | Frobenius `F : E → E^(p)`; `[2] ∘ [3]` | `V ∘ F = [p]`, `n = p`, no `g` with `g ∘ F = 1`; `[K(E) : k·K(E)^p] = p = deg F`; `36 = 4 · 9` | true | none |
| §2.3 (étale multiplication), GroupSchemesOverABase §5.6 | `[2]` on `𝔾_a/𝔽₂`; `[n]` on `𝔾_m/ℤ[1/n]`; `[2]` on `ℤ/2` over `ℤ[1/2]` | zero map, differential `0`; differential `n`, a unit; each copy of the base maps isomorphically to the zero section | true; invertibility needed; connected fibres not needed | none |
| §2.4 (polar), sign (`exists_polarisation`) | `E`, `L = O(0)` | `t_a^*O(0) = O([−a])`, so `φ(a) = O([−a] − [0])`; with `a ↦ O([a] − [0])` the right side becomes that of `−L`, degree `−1` | convention pinned; agrees with AbelianSchemesAndArithmeticModuli §A2.3 Check 1 | none |
| §2.4 (diagonal) | `E`, `L = O(0)` | `[2]^*L − 2L`: degree `4 − 2 = 2`; `L + [−1]^*L = 2·O(0)`: degree `2` | true | none |
| §2.4 (cube) | `x = y = id`, `L = O([a])`, `2a ≠ 0` | cube with `(x, y, −y)`: `[2]^*L = 3L + [−1]^*L`; parallelogram law would give `[2]^*L = 4L`, i.e. `O([−a]) = O([a])`, false | true; differs from `LineBundleClass.ParallelogramLaw` as stated | none |
| §2.4 (universal), `IsUniversalPairing` | `Q = pr₂^*M`; `P ↦ 2P` on `E × E`; `A = Spec k` | `Q(0, y) = y^*M ≠ 0`, not biadditive; `(1 × g)^*(2P) = P` needs `[2] ∘ g = 1`, none; for `A = Spec k` only `Q = 0`, so `Hom(B, D)` is a point for all `B`, `D = Spec k` | definition separates duality from isogeny; degenerate case consistent | none |
| §2.4 (characterisation) | `P` universal and biadditive, `(D′, P′)` a dual | `(1 × hg)^*P = P` gives `hg = 1` by uniqueness, likewise `gh = 1` | true; biadditivity of `P` is used and is in every Lean hypothesis | none |
| §2.4 (torsion) | `E`, `t ∈ E[2]`, char `≠ 2` | `2·O([t] − [0]) = 0`; point `−t = t`, `2t = 0` | true | none |
| §2.4 (descent) (`isUniversalPairing_of_baseChange`) | `K = k`; `P = 2P₀` on `E × E` | identity; `c_P = [2]` stays of degree `4` over `K`, so the hypothesis fails and nothing is claimed | true | none |
| §3.5 (a), ShimuraCompactifications §6.19 | `n = 0`; `𝔾_m`; `𝔾_a`; `α_p` | `F = V = 1`; `F = (z ↦ z^{pⁿ})`, `V = id`, `VF = [pⁿ]`; `V = 0 = [pⁿ]`; `F = 0 = [p]`, every `V` works | true; uniqueness needs smoothness; `n = 0` outside the cited range | C02 |
| §3.5 (b′) (`exists_verschiebung_adjunction`) | `n = 0`; `E × E` over `𝔽_p`, `P` Poincaré, `y′ = F y` | both sides `P`; left `P(x, VFy) = P(x, py) = p·P(x, y)`, right `P′(Fx, Fy) = Frob^*P(x, y) = p·P(x, y)` | true on the image of the epimorphism `1 × F` | none |
| §3.5 (c′), (d) (`exists_verschiebung_isogeny`) | `g = 0`; `n = 0`; elliptic, `n = 1` | rank `p⁰ = 1`, `V = id`; rank `1`; `deg V = p`, `deg F · deg V = p² = deg [p]` | true | none |
| §3.6 row extension, sign | frames `v` of `L_y` under `v ↦ tv`; `y` of order `3` | weight-one functions `F(tv) = tF(v)` are linear forms, sections of `L_y⁻¹ = L_{−y}`: `E_{−y}`; under `φ ↦ φ ∘ g⁻¹`, `F = s/v`, sections of `L_y`: `E_y`; `−y ≠ y` | true; agrees with AbelianSchemesAndArithmeticModuli §A7.2 | none |
| §3.6 (e), AbelianSchemesAndArithmeticModuli §A7.10 | push-out `(𝔾_m × A)/{(c(h), −h)}`; `n = 1` | weight one: `tφ(a) = t·c(h)·φ(a − h)`, so `φ(v + h) = c(h)φ(v)`, `β(∂c) = c`; `s(h) = (1, h) ∼ (c(h), 0)`; (divide) at `y`: `−y = nz′`, `z = −z′`; (realize): `y = −∂c`, `E_{−y} = E_{∂c}`; `n = 1`: `z = y`, `y = 0` | true; signs consistent across §3.6, §A7.2, §A3.5 | none |
| AbelianSchemesAndArithmeticModuli §A2.12 (1) | `X = Y = ℤ` constant, unit `u ≠ 1`; `Y = 𝔾_m`, trivial biextension | `(m, n) ↦ u^{mn}` bilinear, `1` at origin, not `1`; splittings `y ↦ (y^a, y)`, `a ∈ ℤ` | uniqueness needs abelian schemes, resp. `Hom(Y, 𝔾_m) = 0`, as stated | none |
| AbelianSchemesAndArithmeticModuli §A3.14 | `f = id`; `[2]` on `E`; Frobenius of a supersingular `E` over `k[t]/(t²)` | `H = 0`; four characters, four bundles; `h ↦ 1 + th`: `(1 + th)(1 + th′) = 1 + t(h + h′)` | statement true; its descent step cites the wrong section | R01 |
| §3.7 (b), §A1.10, §A2.11 (`isClopen_dualityLocus`) | `[p]` on `𝔾_a/ℤ_(p)`; `E/ℤ_(p)` with `P` transported by `[p]`; two copies of `Spec ℤ_(p)`; `S = ∅`; `[2]` on `E ⊔ pt` over two points | iso on generic fibre only (not proper); `deg = p²` on both fibres, locus `∅`; locus the first copy; `∅`; locus the second point | open and closed in each proper case; properness needed | none |
| §A1.10 closedness | DVR `R`, `f_η` an isomorphism | inverse extends by §A1.8 (2), composites identity by uniqueness, `f_s` an isomorphism | true | none |
| SchemeAndStackFoundations §3.15 | `GL₂`; `𝔾_m` | `(I + εM)(I + εN) = I + ε(M + N)` in either order; `a·(1 + bε) = 1 + abε` | kernel commutative for non-commutative `G`; action pinned | none |

## Supplier citations

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | DivisorClassesOnSurfacesOverFiniteFieldsPartII §§1.1 and 1.2 | yes, at its open head | yes | `Lie`, representing predicate, (c) (i)–(v), (d) |
| 1.1 | DivisorClassesOnSurfacesOverFiniteFields §§10.1 and 10.4 | yes, at its open head | yes | projective morphisms; abelian varieties, `Dual(D, L)` |
| 1.1 | AbelianSchemesAndArithmeticModuli §§A0.1, A0.3, A1.2, A2.2 and A2.10 | yes, main | yes | points API and field equivalence in A0.1; (Rig) is A0.3 (1) |
| 1.1 | JacobianChallenge §§E.2 and E.4 | yes, main | yes | projectivity; `(f × 1)^*P_B ≅ (1 × f^∨)^*P_A` |
| 1.1 | FunctorOfPoints §§4.4 and 5.1 | yes, main | yes | |
| 1.1 | SchemeAndStackFoundations Layer 3 (§3.15, added) | unit in this package | yes | C01 |
| 1.2 | DivisorClassesOnSurfacesOverFiniteFieldsPartII §§1.2, 2.3 and 2.4 | yes | yes | `exists_represents`; `Lie(D) ≅ H¹(X, O_X)` |
| 1.2 | AbelianSchemesAndArithmeticModuli §§A2.1 and A2.2 | yes | yes | `Pic⁰` smooth of the relative dimension of `A` |
| 2.3 | AbelianSchemesAndArithmeticModuli §§A3.1, A3.2, A6.1 and A6.3 | yes | yes | |
| 2.3 | GroupSchemesOverABase §4.9 | yes | yes | `exists_flat_closedImmersion_factorization` |
| 2.3 | GroupSchemesOverABase Layer 5 (§5.6, added) | unit in this package | yes | C01 |
| 2.3 | ModularCurves §§0.2 and 0.10 | yes | yes | killed by the rank |
| 2.3 | JacobianChallenge §E.7 | yes | yes | |
| 2.4 | DivisorClassesOnSurfacesOverFiniteFieldsPartII §§1.2, 2.3, 2.4 and 3.6 | yes | yes | 3.6 (b) for finite homomorphisms |
| 2.4 | DivisorClassesOnSurfacesOverFiniteFields §10.4 | yes | yes | |
| 2.4 | AbelianSchemesAndArithmeticModuli §§A1.1, A1.5, A2.1, A2.2, A2.3, A2.4, A2.5, A2.10, A3.2, A6.5 and A6.16 | yes | yes | `[2]^*L ≅ L³ ⊗ [−1]^*L` in A1.5; `NS` torsion-free in A6.16 |
| 2.4 | AbelianSchemesAndArithmeticModuli Layer A2 (§A2.11, added) | unit in this package | yes | C01 |
| 2.4 | JacobianChallenge §§E.1, E.2, E.3 and E.5 | yes | yes | |
| 3.5 | AbelianSchemesAndArithmeticModuli §§A0.3, A2.2, A3.5 and A6.1 | yes | yes | `deg f^∨ = deg f` in A6.1 |
| 3.5 | AbelianSchemesAndArithmeticModuli Layer A3 (§A3.14, added) | unit in this package | yes | C01 |
| 3.5 | ShimuraCompactifications §6.18 | yes | yes | |
| 3.5 | ShimuraCompactifications Layer 6 (§6.19, added) | unit in this package | yes for `n ≥ 1` | C01, C02 |
| 3.5 | HodgeTateAndCanonicalSubgroups §0.27 | yes | yes | `V_A = (F_{A^∨})^∨`, agreement with §6.18 |
| 3.6 | AbelianSchemesAndArithmeticModuli §§A0.3, A1.2, A2.2, A2.3, A3.5 and A7.2 | yes | yes | sign of A7.2 recomputed |
| 3.6 | AbelianSchemesAndArithmeticModuli Layers A2 and A7 (§§A2.12 and A7.10, added) | units in this package | yes | C01 |
| 3.7 | DivisorClassesOnSurfacesOverFiniteFieldsPartII §1.2 | yes | yes | (c) (v) |
| 3.7 | AbelianSchemesAndArithmeticModuli Layer A2 (§A2.11, added) | unit in this package | yes | C01 |
| A1.10 (added) | SchemeAndStackFoundations §0.9 | yes | yes | `noetherian_approximation` |
| A2.12 (added) | SchemeAndStackFoundations §1.15 | yes | yes | torsors |
| A3.14 (added) | SchemeAndStackFoundations §1.15 | yes | no | R01: descent is §1.1 |
| A7.10 (added) | SchemeAndStackFoundations §§2.9 and 2.9a | yes | yes | sheaf `𝔾_m`; `HasExt` on the big fppf site |
| 5.6 (added) | SchemeAndStackFoundations §§3.8 and 4.1 | yes | yes | `invariant_differentials`, `smooth_lifting_torsor`, `etale_iff_formallyEtale` |

The citations of the added units to their own roadmap (A0.3, A1.1, A1.2, A1.8, A2.2, A2.3, A3.1, A3.5, A7.2 in AbelianSchemesAndArithmeticModuli; 6.18 in ShimuraCompactifications; §3.8 in SchemeAndStackFoundations) were opened as well and state what is used; A1.8 (2) is the Dedekind case used over a discrete valuation ring.

## Verified sound

- **Principles.** No `set_option`, no sorry'd data (the five definitions have real bodies), no computational algorithm, no upward or cyclic supply, no re-planned roadmap: the dual abelian scheme, isogenies, Cartier-dual kernels and extensions by tori are cited from AbelianSchemesAndArithmeticModuli, the representing predicate from DivisorClassesOnSurfacesOverFiniteFieldsPartII.
- **Elaboration.** `lake env lean` on `packages/AbelianDualityAndLifting/Suggested.lean`: eight warnings "declaration uses `sorry`", nothing else. The Lean unit `additions/isomorphism-locus-open-closed.lean`, appended to the end of `TauCetiRoadmap/AbelianSchemesAndArithmeticModuli/Suggested.lean`, elaborates with `sorry` as its only new warning.
- **Padding probe.** Each of the 8 theorems tried with `first | rfl | infer_instance | (simp; done) | (exact?; done)`: none closes. No padding.
- **Signatures.** The elaborated types of the 13 declarations compared with the README statements: each theorem keeps its instance binders (`IsCommMonObj A.toOver`, `IsCommMonObj D.toOver`, `SmoothOfRelativeDimension g A.toOver.hom`, `Algebra k K`), and the generality is the README's (every scheme `S`, every `n : ℕ`, one universe).
- **Headline theorems.** From the Summary: the dual (`exists_dual`, `isUniversalPairing_swap`, `exists_polarisation`, `isUniversalPairing_of_baseChange`), `h¹(A, O_A) = dim A` (`finrank_cohomology_one_eq_dim`), openness of duality (`isClopen_dualityLocus`), Frobenius and Verschiebung (`exists_verschiebung_adjunction`, `exists_verschiebung_isogeny`) are stated; the extension criteria are named in the module docstring as not statable (no biextension or row-extension carrier at the pins), and so are §2.4 (comparison) and the last clause of §1.1 (e) (no dual abelian scheme at the pins: `TauCeti/AlgebraicGeometry/AbelianScheme/` has no dual). Both reasons hold at the pins.
- **Names.** All 13 backticked names the README gives as its own are declared in `Suggested.lean`. All 66 cited Mathlib and Tau Ceti names exist at the pins (53 by `#check`, 13 read in their source files at the pin where no object file was at hand), among them `TauCeti.GroupScheme.finrank_hom_hom_left` and `TauCeti.GroupScheme.degree_comp` (`TauCeti/AlgebraicGeometry/GroupScheme/Degree.lean`, for every target, as §2.3 says), `TauCeti.AlgebraicGeometry.LineBundleClass.ParallelogramLaw` (`LineBundle/GroupPairing.lean`: `(x + y)^*c + (x − y)^*c + 2·0^*c = 2(x^*c + y^*c)`, as the Check of §2.4 reads it), `AlgebraicGeometry.Scheme.Modules.frameTorsor` (`LineBundle/FrameTorsor.lean`: `g • φ = φ ∘ g⁻¹`, as the Check of §3.6 says), `CategoryTheory.Abelian.Ext` (the derived-category `Ext`).
- **Additions.** Eight units, one for each planned statement; ids A1.10, A2.11, A2.12, A3.14, A7.10 follow the last units A1.9, A2.10, A3.13, A7.9 of their layers, 6.19 follows 6.18, 5.6 follows 5.5, and 3.15 lies past the ids 3.9–3.14 that SchemeAndStackFoundations writes as source numbers. Each is in its supplier's form (a `###` heading, a `*Needs:*` line, no record line, no gap). None is stated already: no roadmap on main defines a biextension as an object (16 READMEs mention the word, none defines it), none states an isomorphism locus or a duality locus, GroupSchemesOverABase has no étaleness of `[n]`, SchemeAndStackFoundations no tangent module of a group scheme, and no open revision of AbelianSchemesAndArithmeticModuli adds these ids.
- **Dependency check.** Output: `depcheck: 179 roadmaps, 1073 edges, 0 problem(s)`. Every supplier is on main or earlier in the merge order (DivisorClassesOnSurfacesOverFiniteFields, its Part II and ResolutionInPositiveCharacteristic are open new roadmaps earlier in the order).
- **Overlap.** No open pull request changes this roadmap, drops an id it cites, or adds an id it adds. Overlap check: read DivisorClassesOnSurfacesOverFiniteFieldsPartII, AbelianSchemesAndArithmeticModuli, TateShafarevichFiniteness, ModularCurves; shared objects and owners: the representing predicate and the Lie algebra over a field (DivisorClassesOnSurfacesOverFiniteFieldsPartII, cited here), the dual abelian scheme, Poincaré bundle, isogenies and Weil pairings (AbelianSchemesAndArithmeticModuli, cited here), the Picard dual of an elliptic curve (ModularCurves, not used here); nothing owned twice.
- **Process residue.** No machine path, pull-request number, date of work, LaTeX delimiter or HTML anchor in the README, the Lean file or the units. `metadata.toml` has `core = true` for an algebraic-geometry roadmap.
- Downstream use: every abelian variety has a dual (`exists_dual`, the filed headline), 5 clauses: abelian variety → Tau Ceti `AbelianVariety`; class on `A × D` → `LineBundleClass (A.toOver ⊗ D.toOver).left`; biadditive → `IsBiadditive` (§1.1 (b)); universal → `IsUniversalPairing` (§2.4); `dim D = dim A` → `AbelianVariety.dim`.
- Downstream use: dual pairs over a base for the planned second part (§§1.1 (b), 2.4 (pair)), 4 clauses: abelian schemes → Tau Ceti `AbelianScheme`; fibres → `fibreAt`; base-changed class → `pairingBaseChange`; duality on fibres → `IsUniversalPairing`. Probe written against the file: `theorem probe_pair (P) (hP : IsBiadditive P) (hu : IsUniversalPairing P) : IsDualPair (AbelianScheme.ofAbelianVariety A) (AbelianScheme.ofAbelianVariety D) P` and the row-injectivity statement on `𝟙_ (Over (Spec (.of k))) ⟶ D.toOver` both elaborate with no further hypothesis.
- Downstream use: openness of duality (§3.7 (b)), 4 clauses: residue fibres → Mathlib `Scheme.fromSpecResidueField` with `fibreAt`; locus → a set of points of `S`; open and closed → `IsClopen`; dual pair after base change → `IsDualPair` with `AbelianScheme.baseChange`.
- Filed text: 7 numbered sections, 8 additions and the paragraphs on scope, statuses, instance arguments, conventions and the manuscript compared (board issue 45396); departures: none. The sixteen statements of the filed §4 and the fourteen of the filed §3 are all present with their hypotheses; every status is as filed; citations follow the filed text to the names the board gave (the filed DIV-II §§1, 2, 3, 4, 6 are DivisorClassesOnSurfacesOverFiniteFieldsPartII §§1.1, 1.2, 2.3, 2.4, 3.6; the top's §§1(a), 3(b), 5(b) are DivisorClassesOnSurfacesOverFiniteFields §§10.1, 10.4, 10.6; ResolutionInPositiveCharacteristic §3 is its §8.1). Where the README is more general than the filed text (every base in place of a locally Noetherian one in §2.3 (étale multiplication), (fibrewise criterion), §2.4 (multiplication), §3.6; abelian schemes of AbelianSchemesAndArithmeticModuli §A0.1 in place of the projective ones; integers in place of naturals), it names the filed form as the special case, and §§3.5 and 3.7 keep the filed clauses (b), (c), (a) beside the general (b′), (c′), (b). Beyond the filed text and true: closedness of the two loci, §2.4 (characterisation), the Checks, the Lean file.

Source independence: 16 passages compared with 4 sources (EGA4-4, Stacks, OAI26TCD, OAI26lib), none shared; largest share OAI26lib, 117 of 126 locators; contents compared with OAI26lib: independent at the level of layers (the library is a file tree with no table of contents; the three layers are the roadmap's), while §§1.2–3.7 each carry one specification class of the library, as the filed text asks, in an order the needs lines force (§1.2 and §2.3 before §2.4; §2.4 before §§3.5, 3.6, 3.7). SGA7VII could not be read.

Research link: §§2.4 and 3.5–3.7 state the duality, Frobenius–Verschiebung and biextension statements that the formal development OAI26lib (OpenAI, 2026) uses on its route to the Birch–Swinnerton-Dyer formula over function fields, whose manuscript OAI26TCD (OpenAI, 2026) uses the dual and the Poincaré biextension as known in Proposition 13.2 and §13.2.2; rests on the README's provenance section and both texts.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the test of published mathematics for OAI26lib, the unrefereed OpenAI collection that carries the headline classes (read at commit 25d68c0). Field: algebraic geometry of abelian schemes. No cited author matches the roadmap's author. Fit: every headline elaborates against Tau Ceti's `AbelianVariety` and `AbelianScheme`.

## Not verifiable

- SGA7VII (SGA 7 I, Exposé VII): paywalled and recorded as uncertified; the one sentence of §A2.12 that cites it, for biextensions of sheaves of groups, was not checked against the text.
- OAI26lib beyond seven files: I read `DualSpec.lean`, `IsogenySpec.lean`, `PairSpec.lean`, `ExtensionSpec.lean`, `FrobSpec.lean`, `VerschSpec.lean` and `InfinitesimalLifting/HopSpec.lean` at commit 25d68c0 and they bear out §§1.2, 2.3, 2.4, 3.5 (b), (c), 3.6 (e) and 3.7 (a) field by field (sixteen fields of `DualTheory`, fourteen of `IsogenyTheory`). The files behind §1.1, §3.5 (a), §3.6 (a)–(d), the instances and the closed terms of the assembly file were not opened; the statuses that rest on them stay as filed.
- The check of the needs of sections did not run: it reported "the check itself failed … nothing was checked, and this is not a finding against the roadmap". No cycle was found by reading the needs lines (§1.1; §1.2 → §1.1; §2.3 → §1.1; §2.4 → §§1.1, 1.2, 2.3; §§3.5, 3.7 → §§1.1, 2.3, 2.4; §3.6 → §§1.1, 2.4).
- Ten Tau Ceti modules had no object file (`AbelianScheme/Isogeny`, `AbelianVariety/Image`, `AbelianVariety/FaithfullyFlat`, `AbelianVariety/Isogeny/Dimension`, `Frobenius/Product`, `LineBundle/FrameTorsor`, `FunctorOfPoints/Infinitesimal/TangentSpace`, the two elliptic-curve files, `AbelianScheme/BaseChange`); their declarations were read in the source files at the pin, not elaborated.

Automatic checks set aside as false positives: the six cross-roadmap citations reported as found nowhere (AbelianSchemesAndArithmeticModuli §§A1.10, A2.11, A2.12, A3.14, A7.10 and SchemeAndStackFoundations §3.15) are the sections this package adds, present as units under `additions/`.

## Source issues

- none

## For the human reviewers

- Licence: OAI26lib and OAI26TCD are read from raw files of github.com/openai/math, recorded as an author's page; the manifest gives Apache-2.0 with the copyright placeholder unfilled (`sources.toml`, `version_note`).
- Licence: §§2.3 and 2.4 list the same fourteen and sixteen statements, in the same order, as the fields of the classes `IsogenyTheory` and `DualTheory` of OAI26lib (`IsogenySpec.lean`, `DualSpec.lean`), restated in prose, as the filed text specifies.
- Licence: `exists_dual` in `Suggested.lean` shares its name with the field `DualTheory.exists_dual` of OAI26lib; binders and statement differ (Tau Ceti carriers, universality in place of the library's duality predicate).
- Not tested: SGA7VII (Springer LNM 288) could not be read; it carries no headline, only the attribution of the notion of biextension in §A2.12.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "738bf9c866fe7b6be15b9204ea320cb5eb9e404e", "job": "REV-PKG-AbelianDualityAndLifting", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x29"} -->
