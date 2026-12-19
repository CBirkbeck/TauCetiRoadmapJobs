# Review of UnstableMotivicHomotopyTheory (pull request #7211 at ae008d8)
**Verdict:** needs changes

**Summary.** Changes are needed, for one finding. All seven findings of the previous review are repaired, and the mathematics I recomputed holds. What remains is a question of ownership: the pointed `𝔸¹`-homotopy category and the infinite Grassmannian are constructed both here and in SchemeKTheoryOperations §6.9, and this README still says that SchemeKTheoryOperations takes them from here, which it no longer does. There are two small corrections and one format note, none blocking. One point about the merge order is left for a human.

## R01 (P2) — `H•(S)` and `Gr(n, ∞)` have two owners, and the Downstream consumers sentence about SchemeKTheoryOperations is false

An implementer cannot tell which roadmap builds the pointed `𝔸¹`-homotopy category over a regular base. The Downstream consumers paragraph (lines 1430–1431) says: "The SchemeKTheoryOperations roadmap uses `H•(S)` of §2.3 and the Grassmannians of §4.3 for the representability of algebraic K-theory." At this head SchemeKTheoryOperations does not name this roadmap anywhere. Its §6.9 (README line 2682), which is on main in the same words apart from the finite-dimension hypothesis, says "construct the pointed A¹-homotopy category, infinite Grassmannian and Morel–Voevodsky K-representability on Sm/S as named preliminary targets here" and "No later motivic roadmap is a prerequisite". It cannot cite this roadmap: this roadmap needs MotivesAndAlgebraicCycles, which consumes SchemeKTheoryOperations §§7.1–7.2. The open MotivicHomotopyAndCobordismDictionary agrees (the last Check of its §3.2): "SchemeKTheoryOperations §6.9 is the narrower owner."

The scope section here claims "the categories `H_s`, `H(S)`, `H•(S)`" (line 1441) and the models of §4.3. It hands SchemeKTheoryOperations only "Representability of algebraic K-theory by `ℤ × Gr` and operations on K-theory" (lines 1472–1473). So over a regular Noetherian separated base of finite Krull dimension the same category and the same Grassmannian are owned twice, and the relation between the two constructions is stated nowhere.

The smallest repair is in two places:

- Replace the consumer sentence by one that is true, for example that SchemeKTheoryOperations §6.9 constructs `H•(S)` and the infinite Grassmannian itself over regular bases and takes nothing from this roadmap.
- Add to the scope list that SchemeKTheoryOperations §6.9 is the owner of that construction over a regular Noetherian separated base of finite Krull dimension; that its category, the localization of pointed simplicial Nisnevich sheaves at the `𝔸¹`-weak equivalences, is `H•(S)` of §2.3 by §2.1 target 3; that its Grassmannian is `Gr(n, ∞)` of §4.3 target 2; and that this roadmap states the construction for every Noetherian `S` of finite Krull dimension and for presheaves and radditive presheaves, which §6.9 does not.

## C01 — The proof of §4.2 target 3 describes the free locus of `GL_n` and `𝔾_m` only for the tautological representation, while the target allows any closed embedding `ρ`

The target (lines 1072–1073) takes "one of `GL_n`, `𝔾_m`, `μ_ℓ` … with a closed embedding `ρ : G → GL_n`". The proof (lines 1082–1083) then says "For `GL_n`, `𝔾_m` and `μ_ℓ` the open set is the set of spanning `m`-tuples, respectively of non-zero vectors". For `ρ : 𝔾_m → GL_2`, `t ↦ diag(t, t²)`, the vector `(0, 1)` is non-zero and has stabilizer `μ_2`, so the free locus is `{x ≠ 0}`, not the non-zero vectors. The conclusion is unaffected: torsors under `GL_n` and `𝔾_m` over a henselian local scheme are trivial, and for a closed embedding into `GL_N` the tuple of the `N` basis vectors has stabilizer `ker ρ = 1`, so the free locus has a rational point for `m ≥ N`.

Say "in their tautological representations" in that sentence, and add the basis-tuple argument for another `ρ`. (`μ_ℓ` with any `ρ` is already covered by the finite étale count.)

## C02 — `metadata.toml` lacks `core = true`

The file has only `topic = "math.AG"`. The roadmap is algebraic geometry and homotopy theory, which the repository's README counts as core, and the neighbouring MotivesAndAlgebraicCycles and SchemeKTheoryOperations carry the key. Without it the roadmap is passed over by workers that choose only core roadmaps.

## N01 — The descent spectral sequence of §1.2 target 4 (lines 560–563) still has no locator, and "the usual fringe conventions" are not stated

Brown–Gersten, already in the references, has it.

## Verified sound

The previous review's findings at this head:

| previous | passage at this head | result |
|---|---|---|
| R01 Milnor sequence | §5.3 target 7 (lines 1317–1325) states `0 → lim¹ H̃^{p−1,q}(X_m) → H̃^{p,q}(X_∞) → lim H̃^{p,q}(X_m) → 0`; §5.4 targets 2 and 8 cite it | repaired |
| R02 `S¹_t` Check | "`S¹_s`-suspension, as `H̃^{p+n,q}(S^n_s ∧ X_+)` with `n ≥ q − p`" (line 1282) | repaired |
| R03 `𝔽₂` Check | "`Hom_{H(S)}(𝔾_m, 𝔾_m) = O(𝔾_{m,S})^×`, which contains the distinct units `1` and `t`" (line 743); §2.3 Check likewise | repaired |
| R04 Bousfield localization | §0.5 targets 1–4 and 7 cite BousfieldLocalization §§1.1.1–1.1.3, 2.1.1, 2.1.3, 2.2.1, 2.2.3; the proof is gone | repaired |
| R05 MotivicHomotopyAndCobordismDictionary | scope bullet, lines 1457–1465 | repaired |
| R06 SchemeAndStackFoundations §5.13 | §2.1 and §4.3 cite §§2.3, 2.6, 4.14 and the Tau Ceti declarations | repaired |
| R07 mapping space | §0.1 target 2 takes Mathlib's `enrichedHom` | repaired |
| C01–C05, N01, N02 | docstring, Dold–Kan name, Grassmannian provider, diagonal lemma, `Sm/k`, Barwick title, §2.4 title | all applied |
| N03 locators | §3.2 targets 3–5 and §5.2 targets 2, 5, 7 now have routes or locators; §1.2 target 4 has none | partly (N01) |

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §0.1 Checks 2–3 | `C = BG`, `G ≠ 1` | `pt` not free, so `∅ → pt` mono and not a cofibration; `Map(h, h) = G` | holds | none |
| §0.2 Check 2 | `C = BG` | `L_n pt = G^{n+1}`, `|G|^n` copies of `h` | holds | none |
| §0.3 Check 2 | `h_a ⨿ h_b` at `c ⨿ c`, `A = |Hom(c,a)|`, `B = |Hom(c,b)|` | `A² + B²` against `(A + B)²`; difference `2AB` | holds | none |
| §0.4 Check 1 | isomorphisms; `Δ[1] → Δ[0]` | conditions 2–4 hold; homotopy equivalence, not an isomorphism | holds | none |
| §0.5 target 2, second sentence | `N = L_{Σ′}M′` | composite derived functor sends `Σ` into `Σ′`, inverted in `L_{Σ′}M′`; BousfieldLocalization §2.2.1 applies | holds | none |
| §0.5 Checks | `Σ = {∅ → h_c}`; `{0 → 1}`, `Σ = {h_0 → h_1}`; `Z(1) = ∅`, `Z(0) = pt` | local iff `Z(c) ≃ pt`; local iff `Z(1) ≃ Z(0)`; `Z` fibrant, not local, `pt` local | holds | none |
| §1.1 Check 3 | `t ↦ t²` on `𝔸¹ − {0, −1}` | fibre over `1` is `{1}`; `W = 𝔸¹ − {0, ±1}`; with `V = 𝔸¹ − 0` the fibre is `{±1}` | holds | none |
| §1.2 Check 1 | constant Kan `K` | squares are pullbacks of identities; `F(∅) = K` | holds | none |
| §2.1 Check 2 | `S = Spec 𝔽₂` | `O(S)^× = {1}`; `O(𝔾_{m,S})^× ∋ 1, t` | holds | none |
| §2.3 target 5, Checks | `n = 1, 2` | `𝔸¹ − 0 = S^{1,1}`; `𝔸² − 0 ≅ S^{3,2}`; `π_0^{𝔸¹}(S¹_t)(𝔾_m) ∋ 1 ≠ t`, `π_0^{𝔸¹}(S¹_s) = pt` | holds | none |
| §2.4 Check 2 | `Z = ∅`; `X = S` | `X ⨿_X S = S`, `i_*` of the sheaf on `Sm/∅` terminal; `S ⨿_U U = S`, `i_*(Z)` terminal | holds | none |
| §3.1 Check 2 | `O(1)` on `ℙⁿ` | total space `ℙ^{n+1} − pt`; `Th ≅ ℙ^{n+1}/𝔸^{n+1}` | holds | none |
| §3.2 purity (headline) | `Z = X`; zero section | `X_+ = Th(0)`; deformation space `E × 𝔸¹`; MV99 lines 2432–2451 | holds | none |
| §3.3 target 3, Checks | `𝔸ⁿ ⊃ 0`, `n = 1`; divisor | corners `pt, T, pt, T`; blow-up of a divisor is the identity | holds | none |
| §4.2 target 3 (headline) | finite étale `G` of order `g` over `𝔽_q`; swap on `𝔸²` over `𝔽₂` twisted | complement ≤ `g q^{(n−1)m}` of `q^{nm}`; twisted form `𝔽₄`, fixed locus `𝔽₂`, 2 free rational points | holds | none |
| §4.2 target 3, proof sentence | `𝔾_m → GL_2`, `t ↦ diag(t, t²)` | stabilizer of `(0, 1)` is `μ_2`; free locus `{x ≠ 0}` | sentence true only for tautological `ρ` | C01 |
| §4.2 Check 3 | `𝔾_m ⊂ 𝔸¹` constant | `O(𝔸² − 0)^× = k^×`, so every map to `𝔾_m` is constant | holds | none |
| §4.3 target 5 | `ℤ/ℓ ⊂ Σ_ℓ` | degree `ℓ!/ℓ = (ℓ − 1)!` | holds | none |
| §5.2 targets 3–5 (headline) | `q = 0`; weight 1 | `H^{0,0} = R^{π_0}`; `O^× = H^{1,1}`, `Pic = H^{2,1}`; HW19 lines 8617–8630, 8644–8650, 8766–8777 | holds | none |
| §5.2 Check 3 | `p < q`, `n` suspensions | `S¹_s`: `(p + n, q)`, in range for `n ≥ q − p`; `S¹_t`: `p − q` unchanged | holds | none |
| §5.3 target 7 | `X_m = ℙ^m_+`; constant sequence | restrictions onto (`σ ↦ σ`), `lim¹ = 0`; constant: `lim¹ = 0`, `lim = H̃(X_0)`; VOE03 lines 595–605 | holds | none |
| §5.3 Check 3 | `a, b ∈ H^{1,1}(k)` | sign `(−1)^{1·1}`: `ab = −ba` | holds | none |
| §5.4 target 8, Check 3 | `ℤ` coefficients, `i ≥ 1` | `H^{2i,i}(ℙ^∞) = ℤσ^i`, `H^{2i−1,i−1}(ℙ^∞) = 0` (needs `2i−1−2j ≤ i−1−j`, so `j ≥ i`, while `j ≤ i − 1`); cokernel of `ℓ` is `ℤ/ℓ` | holds | none |
| §5.4 Examples | hypersurface of degree `m` | `N = O(m)|_Z`, `c_1 = −mσ` with `σ = c_1(O(−1))` | holds | none |
| Downstream consumers, scope | SchemeKTheoryOperations §6.9 at this head and on main | "construct the pointed A¹-homotopy category … here"; no citation of this roadmap | two owners, false sentence | R01 |
| `exists_projective_modelCategory` | `exact ⟨inferInstance, rfl, rfl⟩`, `simp`, `infer_instance` | all fail | not one tactic | none |
| `exists_radditive_reflection`, `radditive` | `exact ⟨_, ⟨reflectorAdjunction _⟩⟩`, `simp`; `yoneda.obj c` | fail; `radditive C (yoneda.obj c)` by `infer_instance` | not one tactic | none |
| `Sm`, `essentiallySmall_sm` | `infer_instance`, `simp`, small-and-locally-small lemma | fail (`Small (Sm S)` not found) | not one tactic; more general than the README (any `S`) | none |

- Source locators checked against the text this round: 31. MV99 (Numdam): §3.1 Definition 1.13, Remark 1.15, Lemmas 1.17–1.18; §3.2 Examples 2.2–2.4, Proposition 2.17, Theorems 2.21 and 2.23, Propositions 2.24 and 2.29; §4.1 Propositions 1.15–1.16, Lemma 1.18, Proposition 1.20; §4.2 Definitions 2.1 and 2.4, Example 2.2, Proposition 2.3 and 2.6, Remark 2.7, Example 2.10; §4.3 Propositions 3.1, 3.7, 3.8. VOE03 (arXiv v1): Theorems 2.4, 4.1, Proposition 2.7, Lemma 3.6, Corollary 4.4, Proposition 6.1, Corollary 6.2 with its proof, Lemmas 6.3–6.4, (6.2). HW19 (authors' version): Corollary 12.69, 12.69.1–12.69.3, the paragraph after (12.70), Lemma 13.2, Examples 13.2.1–13.2.2. The other locators of the fifteen sampled sections were checked at the previous head and their sentences are unchanged.
- Library declarations opened at the pins: Mathlib `CategoryTheory.SmallObject.relativeCellComplexιObj` (`Mathlib/CategoryTheory/SmallObject/IsCardinalForSmallObjectArgument.lean`), `CategoryTheory.Abelian.DoldKan.equivalence` (`Mathlib/AlgebraicTopology/DoldKan/Equivalence.lean`), `enrichedHom` (`Mathlib/CategoryTheory/Enriched/FunctorCategory.lean`); Tau Ceti `totalSpaceScheme` (`TauCeti/AlgebraicGeometry/VectorBundle/TotalSpace.lean`), `subsingleton_cohomology_succ_of_isAffine` (`TauCeti/AlgebraicGeometry/Cohomology/Affine.lean`), `Module.Grassmannian.scheme` (`TauCeti/AlgebraicGeometry/Grassmannian/Basic.lean`). Tau Ceti's `TauCeti.HomotopyPullback` (`TauCeti/Topology/Homotopy/HomotopyPullback/Basic.lean`) is for topological spaces, so the docstring's "neither library has homotopy pullback squares of simplicial sets" is true.
- Cross-roadmap citations resolved: 44 section citations, in the table below.
- Dependency check: `depcheck: 50 roadmaps, 172 edges, 0 problem(s)`.
- Section check: nine lines of the form `UNRESOLVED: … KanQuillen §1.4.3: no roadmap has that name` (README lines 196 and 344) and `… BousfieldLocalization §1.1.1 … §2.2.3: no roadmap has that name` (lines 434–435); no other line. With the two READMEs of the open ModelCategoryTheory pull request added to a scratch copy of this head, the repository's check gives `0 CYCLE, 0 UNRESOLVED, 0 HELD, 0 NO-NEEDS, 0 UNSECTIONED`.
- Elaboration: `lake env lean` on `Suggested.lean` gives three `sorry` warnings and nothing else. `#check @` of the seven declarations: each keeps `[SmallCategory C]`, and `exists_radditive_reflection` keeps `[HasFiniteCoproducts C]`; each type matches its README statement.
- Other changes of the pull request outside its fifteen roadmap folders: none. No gap token, pull-request number, local path or LaTeX delimiter in the two files.

Downstream use:

- Downstream use: representability of motivic cohomology (§5.2 target 3; MotivicSteenrodOperations), 8 clauses: `k` perfect → Layer 5 convention; `R` → MotivesAndAlgebraicCycles §4.4; `X` in `Sm/k` → Layer 5 opening paragraph, MotivesAndAlgebraicCycles §4.1; `H•(k)` → §2.3 target 1; `X_+` → §0.1 target 8; `K(R(q), p)` → §5.2 target 1, MotivesAndAlgebraicCycles §§4.2, 4.4, Mathlib `CategoryTheory.Abelian.DoldKan.equivalence`; `H^{p,q}(X, R)` → MotivesAndAlgebraicCycles §4.6; naturality → §5.1 targets 1 and 4.
- Downstream use: cohomology of `B_gm μ_ℓ` (§4.3 targets 3–4, §5.4 target 8; MotivicSteenrodOperations), 6 clauses: `B_gm μ_ℓ` → §§4.2 target 3, 4.3 target 3; `O(−ℓ)` on `ℙ^m` → SchemeAndStackFoundations §5.4, Tau Ceti `totalSpaceScheme`; `Th` → §3.1; cofibre sequence → §§3.1 target 4, 4.3 target 4; `e(O(−ℓ)) = ℓσ` → §5.4 targets 1 and 6; `H(ℙ^∞) = H(k)[[σ]]` → §5.4 target 2 with §5.3 target 7.
- Downstream use: homotopy purity (§3.2 target 1), 5 clauses: `S` Noetherian of finite Krull dimension → Conventions; closed immersion in `Sm/S` → Lean `Sm`, Mathlib `IsClosedImmersion`; `N_{X,Z}` → SchemeAndStackFoundations §5.5; `Th` → §3.1; isomorphism in `H•(S)` → §2.3 target 1.
- None of the three is statable at the pins (no declared class of `𝔸¹`-weak equivalences, no `DM_eff`); the module docstring says so, with these reasons.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §0.1 | ModelCategories §§6.1, 6.2, 3.2, 3.3, 4.1 | yes | yes | |
| §0.1, §1.2 | GeneralizedCohomology §§2.1, 2.12 | yes | yes | |
| §0.2, §0.4 | KanQuillen §1.4.3 | yes, open pull request | yes: levelwise weak equivalences of bisimplicial sets give one on diagonals | new Part of ModelCategoryTheory |
| §0.3 | ModelCategories §§5.1, 2.1 | yes | yes | |
| §0.5 | BousfieldLocalization §1.1.1 | yes, open pull request | yes: replacement by cofibrations between cofibrant objects; local equivalence between local objects is a weak equivalence | its local objects need not be fibrant; §0.5 says "fibrant local" |
| §0.5 | BousfieldLocalization §§1.1.2, 1.1.3 | yes | yes: trivial Kan fibration criterion; lifting against pushout-products | |
| §0.5 | BousfieldLocalization §§2.1.1, 2.1.3 | yes | yes: left proper combinatorial simplicial `A`, small set of cofibrations; same hypotheses as target 1 | |
| §0.5 | BousfieldLocalization §§2.2.1, 2.2.3 | yes | yes: any `B` with small colimits; homotopy category | |
| §0.5 | WeakFactorizationSystems §2.1.1 | yes, main | yes: small object argument in a locally presentable category | |
| §0.5 | ModelCategories §§4.1, 3.3, 2.1, 2.2 | yes | yes | |
| §1.1, §1.2 | SchemeAndStackFoundations §§0.12, 2.12, 2.13, 2.14 | yes | yes | |
| §1.3 | ModelCategories §2.2; SchemeAndStackFoundations §2.14; MotivesAndAlgebraicCycles §§4.2, 4.3 | yes | yes | |
| §2.1 | SchemeAndStackFoundations §§2.3, 2.6 | yes | yes: torsor classes; §2.6 names `subsingleton_cohomology_succ_of_isAffine` | |
| §2.4 | ModelCategories §2.1 | yes | yes | |
| §3.1, §5.4 | SchemeAndStackFoundations §5.4 | yes | yes | |
| §3.2, §3.3 | SchemeAndStackFoundations §§5.5, 2.13 | yes | yes | |
| §4.1 | SchemeAndStackFoundations §§1.15, 2.3, 2.14 | yes | yes | |
| §4.2 | SchemeAndStackFoundations §§1.17, 1.15 | yes | yes | |
| §4.3 | SchemeAndStackFoundations §§5.4, 1.15, 4.14 | yes | yes: §4.14 states `Gr(E, d)` over a Noetherian base | |
| §5.1 | MotivesAndAlgebraicCycles §§4.1–4.6, 4.12, 4.13 | yes | yes | |
| §5.2, §5.3 | MotivesAndAlgebraicCycles §§4.4, 4.5, 4.6, 4.9, 4.12 | yes | yes: §4.6 has the unbounded `DM_eff(k, R)` with small coproducts, which §5.3 target 7 uses | |
| §5.4 | MotivesAndAlgebraicCycles §§4.12, 4.13 | yes | yes | |
| scope | MotivicHomotopyAndCobordismDictionary §§3.2, 3.3, Layers 4 and 5 | yes, open pull request | yes: the Robalo comparison is the last Check of its §3.2 | that Check names SchemeKTheoryOperations §6.9 as owner (R01) |
| consumers | SchemeKTheoryOperations | yes | no: §6.9 constructs `H•(S)` itself | R01 |

Overlap check: read BousfieldLocalization, KanQuillen, EnrichedBousfieldLocalization and MotivicHomotopyAndCobordismDictionary (open), ModelCategories, GeneralizedCohomology and SchemeKTheoryOperations (main), StableHomotopyKTheory by search only. Shared objects and owners: left Bousfield localization of simplicial model categories, BousfieldLocalization, cited; the diagonal lemma, KanQuillen §1.4.3, cited; ∞-categorical motivic spaces with spheres, Thom spaces, Grassmannians, rigid schemes, MotivicHomotopyAndCobordismDictionary, settled in the scope section; model-categorical `H•(S)` and `Gr(n, ∞)` over a regular base, SchemeKTheoryOperations §6.9 and this roadmap both (R01); the descent-local projective structure for an arbitrary site of EnrichedBousfieldLocalization §6.6.3 is a different localization (covering sieves) from §1.1's (distinguished squares), and neither roadmap states their comparison.

Source independence: 12 passages compared with 3 sources this round (MV99 Definitions 2.1 and 2.4, Theorem 2.23, §4.1 Lemma 1.18 and Proposition 1.20, Proposition 3.8; VOE03 Corollary 6.2 and proof, Lemmas 6.3–6.4; HW19 12.69.1, 12.69.2, the paragraph after (12.70)), none shared beyond what the mathematics forces; largest share HW19 and MV99, 49 locators each of about 125; contents compared with HW19 Chapter 12 and MV99 §§3–4 at the previous head: independent, the order being forced by the *Needs:* lines (§0.5 needs §0.4 needs §0.3 needs §§0.1–0.2; §2.1 needs §1.3; §4.3 needs §4.2 needs §4.1).

Research link: Layers 0–2 and 5 are the model-categorical foundations that Haesemeyer–Weibel (2019, Chapters 12–13) set up for the proof of the norm residue theorem; Layers 3–4 are Morel–Voevodsky's (1999) purity and classifying-space theorems, which Voevodsky (2003) uses to construct reduced power operations. Rests on the README Summary and on the sources read.

Scope: mainstream mathematics — headline targets in Morel–Voevodsky, Publ. Math. IHÉS 90 (1999); Haesemeyer–Weibel, Princeton University Press (2019); Voevodsky, Publ. Math. IHÉS 98 (2003) and J. K-Theory 5 (2010); venues verified by Crossref DOI records and the Numdam and arXiv texts at the previous head; no source author matches kim-em.

## Not verifiable

- Blander, *Local projective model structures on simplicial presheaves* (K-Theory 24, 2001): paywalled, not read; §1.2 target 6 cites it without a theorem number.
- Quillen, *Homotopical Algebra*, Chapter II §4 (Springer LNM 43), cited in §0.3 target 7: not read, for the same reason.
- Brown–Gersten (Springer LNM 341), the source N01 suggests for §1.2 target 4: not read.
- The numbering of the printed Haesemeyer–Weibel book: only the authors' version of 27 June 2018 was read, whose numbers the README says it uses.

Automatic checks set aside as false positives: the nine unresolved citations of KanQuillen and BousfieldLocalization reported by the section check, because these two Parts are new folders of another author's open pull request, which the description names as merging first, and the citations resolve once their READMEs are present; the report that five declarations lost `[SmallCategory C]`, because the binder is in each elaborated type.

## Source issues

- **Error** in HW19 (authors' version of 27 June 2018) at Lemma 12.50 and Proposition 12.54, pp. 190 and 193: the source says the Nisnevich-local presheaves are the projectively fibrant ones sending upper distinguished squares to homotopy pullbacks; it should also require `F(∅)` contractible, since a constant non-contractible Kan presheaf passes the squares; affects a stated result.
- **Gap** in HW19 at Theorem 12.30, p. 181: the source says preimages of `Δ̄`-closed classes under any functor commuting with filtered colimits are `Δ̄`-closed, without checking finite coproducts; it should assume the functor preserves finite coproducts, or conclude weak `Δ̄`-closure only; affects the proof.
- **Misprint** in MV99 at §4.2, the paragraph defining `U_m` before Definition 2.1, printed p. 133: the source says a point is in the free locus when its orbit map is a closed immersion of `G` into affine space; it should ask for a trivial stabilizer (an immersion), since the orbit of `𝔾_m` on `𝔸^m − 0` is not closed in `𝔸^m`; affects nothing.
- **Misprint** in BAR10 (arXiv v2) at Theorem 2.11, p. 17: the source says the localization exists for every combinatorial `M`; it should be left proper combinatorial `M`, as its 2.8 states and its proof uses; affects nothing.
- **Misprint** in VOE03 (arXiv v1) at the proof of Lemma 4.5, p. 14: the source says the image of `t_L` is `σ + c` and that `σ` restricts to `−[L]` on `ℙ(L)`; it should be `−σ + c` and `+[L]`, by its `(−σ)^d` normalisation; the two slips cancel; affects nothing.

## For the human reviewers

- The description's generated merge-order paragraph says no open pull request must merge before this one, while this folder cites Parts BousfieldLocalization and KanQuillen, which exist only in open pull request #5440; the section check stays red on those nine citations until it merges.
