# Review of TannakaDualityForStacks (pull request #7182 at 042160b)
**Verdict:** needs changes

**Summary.** Changes are needed, both in §4.2. Its first statement, carried over from spectral stacks to the classical stacks of Convention 5, is false as written: `U ↦ O_U` does not take classical fibre products to tensor products. And the pushforward that defines `O_U` is cited to a supplier section that, in the classical context, gives it only along flat affine morphisms. All eight findings of the previous review are repaired. There are four small corrections and three format notes, none blocking; nothing beyond the usual approval is left for a human to decide.

## R01 (P2) — In the classical setting of Convention 5, `U ↦ O_U` is not symmetric monoidal for fibre products over `X`

§4.2 (lines 563–565) asks to prove that `U ↦ O_U` is "a fully faithful symmetric monoidal functor from the opposite of the category of quasi-affine `X`-stacks, under fibre product over `X`, to commutative algebras in `D(X)`". Convention 5 says every statement is the case of a classical algebraic stack on ordinary rings, so the fibre product is the classical one, and an implementer cannot prove the monoidal clause. Take `X = Spec ℤ` and `U = V = Spec 𝔽_p`, both affine over `X`:

- the fibre product is `Spec(𝔽_p ⊗_ℤ 𝔽_p) = Spec 𝔽_p`, so `O_{U ×_X V} = 𝔽_p`, concentrated in degree 0;
- `O_U ⊗ O_V = 𝔽_p ⊗ᴸ_ℤ 𝔽_p` in `D(ℤ)`, with `H^{−1} = Tor_1^ℤ(𝔽_p, 𝔽_p) = 𝔽_p ≠ 0`.

BHL Theorem 2.3(1) is about spectral stacks, where the fibre product is derived (BHL line 180–189); QuasicoherentSheavesOnPrestacks §4.2 records the same failure for this square in its Checks. Full faithfulness survives (maps of connective algebras into a discrete one are maps of `π₀`), and so does the second half, since open immersions are flat. Smallest repair: "a fully faithful functor …, which carries `U ×_X V` to `O_U ⊗ O_V` whenever `U` and `V` are Tor-independent over `X`, in particular when one of them is flat over `X`"; and add the `𝔽_p` instance as a negative Check.

## R02 (P2) — §4.2 takes `O_U` from a supplier section that, in the classical context, constructs the pushforward only along flat affine morphisms

§4.2's Needs line (line 569) and the supplier contract (lines 749–750, "§4.2 (affine pushforward)") cite QuasicoherentSheavesOnPrestacks §4.2 for the pushforward behind `O_U`. That section reads "Let `f : Y → X` be affine, and in the classical context flat affine", and Convention 5 puts this roadmap in the classical context. So the cited section gives `O_U` neither for a quasi-compact open immersion (flat, not affine), which is the case the second half of §4.2 is about, nor for a non-flat quasi-affine morphism such as a closed immersion, which the first half includes. For flat morphisms representable by qcqs schemes the pushforward is QuasicoherentSheavesOnPrestacks §5.4(b), which §4.2 does not cite; for non-flat quasi-affine morphisms no cited section, on main or at that roadmap's open head, constructs it.

Repair: say in §4.2 what `O_U` is, namely the right adjoint of `f^*` applied to the unit, and cite what provides it: QuasicoherentSheavesOnPrestacks §5.4(b) for the flat case, and for the general quasi-affine case either the adjoint functor theorem with the presentability statement it needs, cited by section, or a target of §4.1 that constructs the pushforward along quasi-affine morphisms of classical stacks through the comparison with connective test rings.

## C01 — The second equivalence of BHL Corollary 3.14 is written with `Fun^L_⊗` on a small category

§4.4 (line 595) writes `Fun^L_⊗(D(X)^c, Perf(S))`. Convention 5 defines `Fun^L_⊗` as colimit-preserving functors and `Fun^{ex}_⊗` as exact functors between small stable categories; `D(X)^c` is small and has no infinite colimits. The source prints the same symbol in the statement (BHL line 619), but its proof (BHL line 624) uses functors preserving finite colimits. Write `Fun^{ex}_⊗(D(X)^c, Perf(S))`.

## C02 — §0.1 cites SchemeAndStackFoundations §1.22 for the right adjoint of `f^*` along every morphism

Line 101–103: "For a morphism `f : X → Y` of algebraic stacks … its right adjoint `f_*` (SchemeAndStackFoundations §1.22)". That section constructs the pushforward for quasi-compact quasi-separated `f` only. For general `f` the adjoint exists because `f^*` is cocontinuous between Grothendieck abelian categories, which is the statement §1.1 takes from HR §3. Would read: "its right adjoint `f_*` (§1.1; SchemeAndStackFoundations §1.22 when `f` is quasi-compact and quasi-separated)".

## C03 — Three Checks speak of `BG` for a flat affine group scheme without finite presentation

The Checks of §0.1 (line 121), §0.4 (line 212) and §2.2 (line 379) take `G` flat and affine over a ring. By Convention 1 an algebraic stack has a smooth atlas, and `BG` has one only when `G` is locally of finite presentation: if `U → BG` is a smooth atlas, the torsor `P = U ×_{BG} Spec R` is smooth over `Spec R`, hence `P → U` is locally of finite presentation, and so is `G` by descent. SchemeAndStackFoundations §1.22a states algebraicity of `BG` for `G` flat and of finite presentation. Add "of finite presentation" in the three places.

## C04 — The description does not say that another open pull request adds a different SchemeAndStackFoundations §1.33

Pull request #6898 adds `### 1.33 Good moduli spaces` at the end of the same layer, and this one adds `### 1.33 Tensor products of quasi-coherent modules on stacks`. The second to merge renumbers its addition and its citations. The description's merge-order block lists #6898 only as "also changed by". A sentence would do: "#6898 also adds a §1.33 to SchemeAndStackFoundations (good moduli spaces); whichever merges second renumbers its section, and this roadmap's citations of §1.33 (§0.1 and its Needs line, the scope paragraph, the supplier contract, the docstring of `Suggested.lean`) follow."

## N01 — Two range citations abbreviate their end

`EnhancedDerivedSheaves §§E5:abstract.1–2, E5:presentability.1–2` (line 553, and lines 757–758) is read with the range ends as a section "2". Write `§§E5:abstract.1–E5:abstract.2, E5:presentability.1–E5:presentability.2`.

## N02 — The Fourier–Mukai Check of §1.2 needs `g ≥ 1`

For `g = 0` the transform is the identity of `D(Spec k)`, which is monoidal. Say "of dimension `g ≥ 1`".

## N03 — A Check comparing §0.4's resolution property with the one SchemeAndStackFoundations defines for schemes

SchemeAndStackFoundations §5.7 defines `Chow.HasResolutionProperty X` for a scheme (every finitely presented module is a quotient of a finite locally free one). On a quasi-compact quasi-separated scheme the two agree: every quasi-coherent sheaf is a quotient of a sum of finitely presented ones, and a finitely presented quotient of a direct sum is a quotient of a finite subsum. A Check saying so would tie the two definitions together.

## Earlier findings

- R01 (projection formula): repaired. "for `f` a quasi-compact open immersion when `G` is flat", with the `k(0)` instance as a negative Check.
- R02 (descent lemma): repaired. "faithfulness, full faithfulness or being an equivalence", as HR Lemma 4.2.
- R03 (étale-local ringed site): repaired. "a `J`-covering family `{V_α → U}` each member of which admits, for some `i`, a factorization", with the `R → R × 0` instance.
- R04 (derived Lurie duality): repaired. New §4.3 states it for geometric stacks; §4.6 cites it.
- R05 (tensor product on `QCoh` of stacks): repaired. SchemeAndStackFoundations §1.33 is added and §0.1 cites it.
- R06 (Checks of §§1.3–1.4): repaired. The ring map `k → R` is now part of the data; "`2 · 5 = 10` functors".
- R07 (Bhatt's theorems in Lean): repaired. `bijective_points_pi` and `algebraization_of_isAdicComplete` are stated and elaborate.
- R08 (HR Theorem 10.2): repaired. "for `X` quasi-compact and quasi-separated with affine stabilizers …".
- C01–C09 and N01–N03: all applied (the consumers' sentences, quasi-compactness in §§4.2 and 4.4, "quasi-geometric" replaced, the pointer in §1.4, the docstring, "complete local", tag 09IY, the class of quotient stacks, the description's suppliers, the three locators, the locator of §0.2, the opposite category in §4.2).

## Verified sound

| statement | instances tried | values computed (README side / source or computed side) | result | change |
|---|---|---|---|---|
| §0.1 projection formula, closed structure, lisse-étale | `j : 𝔸²∖0 → 𝔸²`, `G = k(0)` and `G` flat | `k(0)`: 0 vs `k(0)`, excluded by flatness; flat `G`: colimit of free, both sides `G` | true | C02 (adjoint citation) |
| §0.1 Check `QCoh(BG)` | `G = 𝔾_m` over `ℤ`; `G` flat not finitely presented | graded modules, `p_*O = ℤ[t,t⁻¹]`; `BG` then has no smooth atlas | true for finitely presented `G` | C03 |
| §0.3 diagonal and stabilizer conditions | doubled-origin plane; `BE`; `Bμ_p/𝔽_p`; quasi-separated space | overlap `𝔸²∖0` quasi-affine not affine; `G_x = E`; `μ_p` not étale; diagonal quasi-finite separated | true; HR 4.5, 4.6(i), 4.9 proof, Lurie 3.1, 3.5, 3.6 match | none |
| §0.4 Totaro–Gross, stratification | Gross Theorem A (i)⇔(iii); HR 8.1, 8.2 | hypotheses qcqs, affine stabilizers at closed points; (i)⇒(ii) cited to another paper, as README says | true | N03 |
| §1.1 tameness, `Mod_C(A)` | `Mod_ℤ`, `A = ℚ` | `ℚ ⊗ ℤ/p = 0`; cokernel `ℚ/ℤ` torsion, not flat | true; Lurie 5.4–5.7, 5.9, 5.10, HR 3.5 match | none |
| §1.2 comparison functor, descent lemma | HR Lemma 4.2 last paragraph; `X = Spec ℤ`; Fourier–Mukai, `g = 0, 1` | source: faithful / fully faithful / equivalence; one functor; `g = 0` identity is monoidal | true | N02 |
| §1.3 affine and quasi-affine | `𝔸²_ℚ∖0`, `R = ℤ`; HR 3.6, 4.3, 4.4, BC 2.2.4 | no ring map `ℚ → ℤ`: no functor, though `(1,0)` unimodular | true | none |
| §1.4 localization, gluing, scheme theorem | `ℙ¹/𝔽_4`; doubled-origin line; `X = ∅` | `5 · 2 = 10` morphisms over `ℤ`; cokernels `k` vs `0`; `O_Y = F(0) = 0` forces `Y = ∅` | true; HR 5.1, 5.10, 5.11, BC 3.1.1, 3.4.3–3.4.5 match | none |
| `exists_monoidalIso_pullback` | `X = ∅`; one-tactic probe | `Y = ∅`, `f` exists; probe does not close | true, not padding | none |
| `eq_of_isMonoidal`, `eq_id_of_isMonoidal` | BC 3.1.1 (any transformation, `X` quasi-separated) | same hypotheses in Lean; probe does not close | true, not padding | none |
| §2.1 étale-local ringed site | strictly henselian `R` with `R → R × 0`; `ℤ → ℤ[1/2] × ℤ[1/3]` | section to some `R_i` exists; zero ring maps to no member; no map `ℤ[1/2] → ℤ` | true; agrees with Lurie 4.2 | none |
| §2.2 local and global flatness | `BG`, `G` flat affine finitely presented | atlas `Spec R`: flat comodule iff flat `R`-module | true; Lurie Example 5.8 | C03 |
| §2.3 Lurie 5.11, 5.12 | `BGL_n`, small étale site | rank-`n` bundles ↔ tame functors; groupoid with isomorphisms as source | true | none |
| §2.4 HR 4.8, 4.9, 10.1, 10.2 | `BE`, `p : Spec k → BE` | `Aut(p) = E(k) ≠ 1`, `p^*` equivalence; 10.2 with qcqs and affine stabilizers | true | none |
| §3.1 HR 4.10 | `B(ℤ/p)/𝔽_p`; Schäppi 1.3.2 | resolution property without reductivity; Schäppi: left adjoint tensor functors out of Adams stacks are tame | true | none |
| §3.2 HR 6.1, 6.2 | statement | `Iⁿ = 0`, `X_0` qcqs, affine stabilizers, resolution property ⇒ `X` tensorial | true | none |
| §3.3 HR-MV 1.1, 1.2, A, B; HR 7.1, 7.3 | `A → Â`, `A` Noetherian | flat, isomorphism over `V(I)`: flat Mayer–Vietoris; B(1), B(3), A as stated | true | none |
| §3.4 HR 8.4, 1.1 | clause by clause; `BE` | (i)(a),(b), (ii)(a)–(d) match; `BE` Noetherian, not tensorial | true | none |
| §3.5 HR 1.4, 1.5, §1 "On the applications" | `𝔾_m`, `ℤ_p`; complete local `A` | `ℤ_p^× = lim (ℤ/pⁿ)^×`; three cases of 1.5 as source; complete local is excellent | true | none |
| §4.1 comparison | Stacks 09IY, 09M8; `BΓ/𝔽_p` | Theorem 75.15.4 and Proposition 75.16.1 for qcqs spaces; `O` dualizable, not compact | true | none |
| §4.2 BHL 2.3, 1.10 | `X = Spec ℤ`, `U = V = Spec 𝔽_p`; `j : 𝔸²∖0 → 𝔸²` | `𝔽_p` vs `𝔽_p ⊗ᴸ 𝔽_p` with `H^{−1} = 𝔽_p`; opens flat, second half holds | monoidal clause false classically; `O_U` unsupplied | R01, R02 |
| §4.3 Lurie's derived theorem | BHL 1.2 and Lemma 5.2 | connective and flat objects; README adds quasi-compactness (geometric) | true as cited | none |
| §4.4 BHL 4.1, 3.14, remark on 3.3.11 | qcqs spaces; `[Z/G]` | fpqc-algebraic covered by quasi-compact with quasi-affine diagonal; `D(X)^c` small | true; symbol slip | C01 |
| §4.5 Bhatt 1.5, 1.6, 1.1, 1.3 | `X = ⊔_ℕ Spec ℤ`, `A = ∏ℤ` | image in finitely many components; family of inclusions not hit | true | none |
| `bijective_points_pi` | `ι = ∅`; probe | product is the zero ring, `F(∅)` a point by the sheaf condition, target a point | true, not padding | none |
| `algebraization_of_isAdicComplete` | `n = 0`; `I` not finitely generated; probe | `A/I⁰ = 0`, `x 0` forced; `IsAdicComplete` = Hausdorff and precomplete = `A ≅ lim A/Iⁿ` | true, not padding | none |
| `HasAffineEtaleAtlas`, `HasQuasiCompactDiagonal` | Stacks 03H6, 03BS; `MorphismProperty.presheaf` | quasi-compact iff affine étale cover; diagonal quasi-compact over `ℤ` | intended objects | none |
| §4.6 BHL 5.1, 3.3, 3.13, 1.5 | `BΓ`, `p ∣ |Γ|` | Noetherian, affine diagonal; route through Lemma 5.2 uses §4.3 | true | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §0.1 | SchemeAndStackFoundations §§1.18–1.22 | yes | partly | §1.22 pushforward for qcqs `f` only (C02) |
| §0.1 | SchemeAndStackFoundations §1.33 | yes, this pull request | yes | Grothendieck abelian, symmetric monoidal, strong monoidal pullback |
| §0.2 | SchemeAndStackFoundations §§1.20, 1.22 | yes | yes | |
| §0.3 | SchemeAndStackFoundations §§0.2a, 1.9, 1.19–1.21, 0.21 | yes | yes | |
| §0.3, §2.4 | StackPointsAndResidualGerbes §1.3 | yes, main | yes | automorphism group space |
| §0.4 | SchemeAndStackFoundations §§0.2a, 1.21 | yes | yes | |
| §0.4, §1.4, §3.2 | StackPointsAndResidualGerbes §0.4 | yes | yes | infinitesimal neighbourhoods |
| §1.1 | EnhancedDerivedSheaves §0.3 | yes, main | yes | tensor on ringed sites |
| §1.2 | SchemeAndStackFoundations §§1.1, 1.18 | yes | yes | |
| §1.3 | SchemeAndStackFoundations §§0.2, 0.2a | yes | yes | |
| §1.4 | SchemeAndStackFoundations §§0.2a, 1.22 | yes | yes | |
| §2.1 | SchemeAndStackFoundations §§1.18–1.20 | yes | yes | stackification on a site |
| §2.3 | SchemeAndStackFoundations §1.20 | yes | yes | |
| §3.3 | SchemeAndStackFoundations §§0.12, 0.15, 1.1a, 1.22 | yes | yes | |
| §3.5 | SchemeAndStackFoundations §§1.1, 4.8, 4.10 | yes | yes | |
| §4.1 | QuasicoherentSheavesOnPrestacks §§2.4–2.5, 5.3, 6.2–6.4 | yes, open head | yes | |
| §4.1 | AlgebraicModuliForArithmeticGeometry §7.7 | yes, main | yes | `spaceDQCoh`, `spacePerfect` |
| §4.1 | EnhancedDerivedSheaves §§E5:abstract.1–2, E5:presentability.1–2 | yes | yes | range ends abbreviated (N01) |
| §4.2 | QuasicoherentSheavesOnPrestacks §4.2 | yes | no | classical context: flat affine only (R02) |
| §4.2, §4.3 | EnhancedDerivedSheaves §E5:abstract.2 | yes | yes | commutative algebras |
| §4.3 | QuasicoherentSheavesOnPrestacks §6.2 | yes | yes | t-structure, connective objects |
| §4.4 | QuasicoherentSheavesOnPrestacks §§8.1–8.2 | yes | yes | |
| §4.4 | SchemeAndStackFoundations §1.23 | yes | yes | tame stacks |
| §4.4 | EnhancedDerivedSheaves §§E3.3, E5:abstract.5, E5:presentability.1 | yes | yes | |
| §4.5 | SchemeAndStackFoundations §§1.3–1.10 | yes | yes | |
| §0.4 Check | TannakianCategories §1.1 | yes, main | yes | Dedekind base |
| §3.1 Check | TannakianCategories §1.3 | yes | yes | |
| §4.1, §4.4 Checks | QuasicoherentSheavesOnPrestacks §§8.4, 8.5 | yes | yes | |

- Downstream use: Hall–Rydh's coherent Tannaka duality (§3.4, Summary), 10 clauses: algebraic stack → SchemeAndStackFoundations §1.19; Noetherian → §1.20 there; affine stabilizers → §0.3 with StackPointsAndResidualGerbes §1.3; locally excellent → §0.3 with SchemeAndStackFoundations §0.21; `Coh` and its pullback → §0.2; tensor structure → SchemeAndStackFoundations §1.33; `Hom_{r⊗,≃}` → §1.1, Convention 4; `Hom(T, X)` → Tau Ceti `StackInGroupoids.Hom`; equivalence → §3.4.
- Downstream use: Brandenburg–Chirvasitu (§1.4), 7 clauses: scheme, quasi-compact, quasi-separated → Mathlib `Scheme`, `CompactSpace`, `QuasiSeparatedSpace`; `QCoh` with `⊗` → Tau Ceti `QuasicoherentSheaf`; pullback tensor functor → `QuasicoherentSheaf.pullback`; cocontinuity → `PreservesColimitsOfSize`; monoidal transformations → `NatTrans.IsMonoidal`. Stated in Lean.
- Downstream use: Bhatt's theorems (§4.5), 8 clauses: algebraic space → Tau Ceti `IsAlgebraicSpace`; quasi-compact → `HasAffineEtaleAtlas`; quasi-separated → `HasQuasiCompactDiagonal`; adic completeness → Mathlib `IsAdicComplete`; products → `Pi.evalRingHom`; `D`, `Perf` → QuasicoherentSheavesOnPrestacks §§2.5, 6.3 with §4.1; `Fun^L_⊗`, `Fun^{ex}_⊗` → EnhancedDerivedSheaves E5:abstract; Theorems 1.1 and 1.3 stated in Lean, Theorem 1.5 named in the docstring as not statable.
- Source locators: 82 checked against the texts (HR 31, Lurie 18, BHL 11, BC 6, Bhatt 4, HR-MV 4, Gross 1, Schäppi 1; Stacks tags 0781, 07B1, 09IY, 09M8, 03H6, 03BS on the Stacks site).
- Library declarations opened at the pin: Tau Ceti `SchemePresheaf`, `Spaces.RepresentableDiagonal`, `Spaces.IsAlgebraicSpace` (fppf sheaf, representable diagonal, étale atlas) in `AlgebraicGeometry/AlgebraicSpace/Basic.lean`; Mathlib `MorphismProperty.relative` and `.presheaf` in `CategoryTheory/MorphismProperty/Representable.lean`.
- Cross-roadmap citations: 28 rows resolved, on main and for QuasicoherentSheavesOnPrestacks at its open head. The dependency check printed `depcheck: 47 roadmaps, 156 edges, 0 problem(s)`: no UPWARD or CYCLE line.
- Elaboration: `Suggested.lean` elaborates with five `sorry` warnings and nothing else. `#check @` of the five theorems shows every binder kept. The one-tactic probe (`rfl`, `simp`, `infer_instance`, `aesop`, `ext; simp`) closes none. The worker's automatic checks all passed.
- Overlap check: read QuasicoherentSheavesOnPrestacks, TannakianCategories, SchemeAndStackFoundations (main and the heads of #2450 and #6898), StackPointsAndResidualGerbes, VirtualFundamentalClassPartII; shared: the tensor product on `QCoh` of stacks, owner SchemeAndStackFoundations §1.33 (added here); the `BGL_n` torsor dictionary, owner TannakianCategories §1.3, compared here; compact generation and perfect stacks, owner QuasicoherentSheavesOnPrestacks, cited here; the resolution property, for schemes SchemeAndStackFoundations §5.7 and for stacks this roadmap §0.4 (N03). Ownership against the 49 open heads listed was checked by search for the resolution property, tensorial stacks and Tannaka duality; no second owner.

Source independence: 82 locators and 6 further passages (the Summary, §2.3's route, §3.4's route, §4.1, two docstrings) compared with 8 sources, and an 8-word shared-run scan of both files against all eight texts; longest shared run 16 words, a clause of HR-MV Theorem B(3), the others hypothesis lists of theorems; largest share HR, 40 of 95 locators; contents compared with HR §§3–8 and 10: independent (Layer 3 keeps HR's order of 6.1, 7.3, 8.4 only where §3.4's Needs line forces it; Layer 0 gathers HR 3.3, 4.5–4.6, 8.2 with Gross; Layer 2 is Lurie with HR 4.8–4.9 and 10).

Research link: Layers 1–3 state the Tannaka duality theorems of Brandenburg–Chirvasitu 2014, Lurie 2004 and Hall–Rydh 2019, which Hall–Rydh use for algebraicity of Hom-stacks and Alper–Hall–Rydh for local quotient structure (HR §1, read). Layer 4 states Bhatt 2016 and Bhatt–Halpern-Leistner 2017, used for algebraization of adic points (BHL §1, read).

Scope: mainstream mathematics — headline targets are stated in J. Algebra 399 (2014) 675–692 [BC], Algebra & Number Theory 13 (2019) 1633–1675 [HR], Camb. J. Math. 4 (2016) 403–461 [Bhatt] and Adv. Math. 316 (2017) 576–612 [BHL]; Lurie's preprint theorem is restated as BHL Theorem 1.1. Venues verified in Crossref; no source author matches the pull request's author.

## Not verifiable

- Lurie, DAG VIII, Proposition 3.3.11 and Theorem 3.4.2 (§§4.3–4.4): read only through BHL's citations of them.
- Hall–Rydh, *Algebraic groups and compact generation…*, Proposition 2.6(i) (§0.4): read only through HR's citation.
- Brandenburg's thesis, Proposition 4.7.5 (§0.2): read only through HR's citation.
- Stacks tags 0GR6, 0GR8, 0GR9, 0GRB, 0GRF, 06WV (§0.2 and the supplier addition): not reopened this round; the previous review read them.
- The published numbering of BC, Bhatt, BHL and HR: the README cites the arXiv versions, which were read.

## Source issues

- **Misprint** in BHL at Corollary 3.14 (p. 14): the source writes the functors from compact objects to perfect complexes with the symbol for colimit-preserving functors; it should be the symbol for functors preserving finite colimits, as in its proof; affects nothing.
- **Misprint** in BHL at the proof of Lemma 3.13 (p. 13): the source cites a result of [HP14] with an unresolved locator printed as a question mark; it should name the statement that the connective truncated category is the Ind-completion of its almost perfect objects; affects the proof.

## For the human reviewers

- none
