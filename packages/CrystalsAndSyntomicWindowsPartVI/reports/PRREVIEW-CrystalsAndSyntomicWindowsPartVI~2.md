# Review of CrystalsAndSyntomicWindowsPartVI (pull request #9837 at 9fd16aa)
**Verdict:** accepted

**Summary.** Accepted: no findings. The head is the one the previous review read, so its four small corrections and its format note are all still open; the whole roadmap was reviewed again, and every statement, Check and route held on the instances computed, every formal-library and manuscript locator is at its place, every supplier section cited exists and states what is used, and `Suggested.lean` elaborates with `sorry` as its only warning and no padding. There are four small corrections (one of them narrower than last time) and one format note, none blocking. One licence question is left for the human reviewers.

## C01 — The Summary calls "one primary part finite implies the formula" a named input of DivisorClassesOnSurfacesOverFiniteFields, which that roadmap proves

A reader who follows the chain to the end-goal roadmap looks for this statement among its named inputs and does not find it there. The opening (lines 5–7) says: "One of those inputs, that the formula follows once one primary part of `Ш` is finite, has a formal proof whose step at the characteristic rests on the syntomic window comparison stated here".

At the head of DivisorClassesOnSurfacesOverFiniteFields, §10.7 lists three statements and says "Prove (a) and (c). (b), the second joint of the formal route, is a named input". The statement in question is (a), which that roadmap derives from the theorem of Kato and Trihan; its Summary says it asserts no joint "other than the first of those two, which the theorem of Kato and Trihan gives". Its named inputs are `(P_L)`, (R) and the second joint.

A wording the files support: "Its formal route passes through the statement that the formula follows once one primary part of `Ш` is finite (DivisorClassesOnSurfacesOverFiniteFields §10.7(a), which that roadmap also derives from the theorem of Kato and Trihan); the formal library's proof of it rests, at the characteristic, on the syntomic window comparison stated here." The description carries the same claim in its summary block ("one input rests at p on this comparison") and in its prose ("One of those inputs is that the formula follows…"); both would follow.

## C02 — The Summary names the last map of the local resolution "the connection minus Verschiebung"; it is the connection minus `1 − V·σ`

In the headline bullet on the local resolution (line 31) the third map is "the connection minus Verschiebung". In 2.3(c) and 2.4(e) it is `(a, b) ↦ ∇̄a − bot̄ b` with `bot̄ x = x − V·σ(x)`, and the sequence is a complex only with that map: by law (L6) of CrystalsAndSyntomicWindowsPartIV §3.4(e), `∇(d q) = θ(q) − V(σ∘θ(q)) = bot(θ q)`. Read literally as `∇̄a − V·σ(b)`, the composite with `(d̄, θ̄)` is `θ̄q − 2V·σ(θ̄q)`, not zero. "and the connection minus `x ↦ x − V·σ(x)`" would be right.

## C03 — Three supplier sections are cited by layer and title although they carry ids at the heads that add them

A reader following "SchemeAndStackFoundations Layer 2 (its section on Godement cochains on the small étale site)" lands in a layer that on main ends at §2.26 and lacks the statement. At the head of the pull request that adds RankGapsOnThickCrosses the two sections are SchemeAndStackFoundations §2.27 (*Étale direct images along integral morphisms*, with `finite_pushforward_stalk`) and §2.28 (*Godement cochains on the small étale site*, with `etaleGodement_cohomology`, `etaleGodement_functorial`, `etaleGodement_structureSheaf`). The section on Lang's theorem over strictly henselian rings is ReductiveGroupsPartII §RG2.3.11 at the head of CrystalsAndSyntomicWindowsPartII, which itself cites it by that id (its 2.4 Dependencies).

The *Needs:* lines of 1.1 (510–511), 2.2 (660–661), 2.4 (837–838), 3.5 (993) and 3.7 (1280–1281), and the contract entries (1540–1545, 1556–1559), could cite SchemeAndStackFoundations §§2.27 and 2.28 and ReductiveGroupsPartII §RG2.3.11; the titles can stay in the Conventions for the reader.

## C04 — The description says everything not on main and not in its merge order is a consumer, but two prerequisites are neither

The description says: "Roadmaps on main are cited by name; everything else named in the README is a consumer, not a prerequisite." Two roadmaps on which *Needs:* lines and Dependencies paragraphs rest are neither on main nor in the merge-order paragraph: CrystalsAndSyntomicWindows (§§1.1, 2.3, 3.4; now an open pull request of its own, which the task list still gives as "no pull request yet") and AbelianDualityAndLiftingPartII (§§1.1, 1.2, 3.5; no pull request yet, and in neither list). A sentence that would be right: "CrystalsAndSyntomicWindows and AbelianDualityAndLiftingPartII are prerequisites as well and must reach main first; everything else named in the README is a consumer."

(The previous review also named CrystalsAndSyntomicWindowsPartII and RankGapsOnThickCrosses here; both are in the merge-order paragraph, so the sentence is not wrong about them.)

## N01 — The *Needs:* lines name the family's suppliers without section ids

The *Needs:* lines of 1.1, 2.2, 2.3, 2.4, 3.6 and 3.7 refer to "the sections of … that the Dependencies of this layer list for this section". The Dependencies paragraphs do give every id and clause, so nothing is unowned, but the ids could stand on the *Needs:* lines themselves (for instance `CrystalsAndSyntomicWindowsPartIV §§2.3 and 3.4` on 2.3), so that each section's needs can be read without the layer's closing paragraph.

## Verified sound

Earlier remarks at this head (the previous review had no findings): C01 not repaired (lines 5–7 unchanged); C02 not repaired (line 31 unchanged); C03 not repaired (lines 510–511 and the others unchanged); C04 not repaired, and restated above for the two roadmaps it is true of; N01 not repaired.

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 0.8(a) sign of `δ` | `f : 0 → ℤ[0]` | fibre is `ℤ` in degree 1; `δ(1) = (0, −1) = −1`; Tau Ceti lemma gives class of `inr y`, relative second coordinate `−y` | Check true | none |
| 0.8(a) `fibre(u ⫽ n) ≅ (fibre u) ⫽ n` | differentials on `X ⊕ X′ ⊕ Y ⊕ Y′` | `(dx, nx−dx′, ux−dy, ux′−ny+dy′)` against `(dx, ux−dy, nx−dx′, ny−ux′+dy″)`; equal at `y″ = −y′` | holds | none |
| 0.8(b) `Frame.cup_comp_δ` | degrees `i, i+1, i+2, i+3`; one-tactic probe | both sides `Hⁱ(K.ar) → H^(i+3)(F.ar)`; two fibre `δ`, signs `(−1)² = 1`; no tactic closes | true, not padding | none |
| 0.8(c) `Frame.good_iff` | `ℤ`, `ℚ` point frames, `r = φ = id` | `ℤ`: `H²(fibre hs) = ℤ`, `2` not onto, `hs ⫽ 2` not a quasi-isomorphism; `ℚ`: all three groups `0` | both directions | none |
| 0.8(d) two out of three | long exact sequence of the three `fibre hs` | third `Hⁱ` is an extension of a kernel by a cokernel of maps between `n`-invertible objects | true in any abelian category | none |
| 0.8(e) `pointFrame_good_iff` | `ℚ, r = 0, φ = id`; `ℤ/ℓ, r = φ = id` | fibre `hs` is `A → B → B` with `r`, `−(id − φ)`; `ℚ`: `ℚ, ℚ, ℚ` good; `ℤ/ℓ`: `0, 0, ℤ/ℓ`, `ℓ = 0` on it | Checks true | none |
| 0.8(f)(i) `fibre_matches_of_shortExact` | `u = (l, j) : Q → P × Z` | `fibre κ → fibre u` cokernel `fibre(id_Z)`; `fibre(jk) → fibre u` cokernel `fibre(id_P)`; both acyclic | true | none |
| 0.8(f)(ii) `fibre_matches_shift` | degrees `0..4` | `H¹,²,³(fibre α) = ker H¹α, ker H¹γ/im H¹α, coker H¹γ`; `H⁰,¹,²(N)` the same; `0 = 0` elsewhere | true, shift `i − 1` | none |
| 1.1(d) point frame | `W ⫽ n` written out | `B → B × B → B`, `x ↦ ((id−φ)x, nx)`, `(y, x) ↦ ny − (id−φ)x`; composite `0` | route correct | none |
| 1.1(j) boundary Check | `d₀ : 0 → ℤ`, `d′ = id_ℤ`, `d : ℤ → 0` | `∂b = [(0, 1)]`, `δz = [(0, −1)]`, so `−∂b = δz` | Check true | none |
| 2.2(b) `δσ = pσδ` | `ℤ_p[T]`, `σT = T^p`, `δ = d/dT` and `T·d/dT` | `d/dT`: `pT^(p−1)` against `p`; Euler: `pT^p` against `pT^p` | normalisation needed | none |
| 2.2(f) local lifts are Euler lifts | `x = Σ pⁿ[ζₙ]Tⁿ`, `ζₙ` generating `𝔽_(p^(n!))` | fixed by no power of `a`, but periodic modulo each `pⁿ`; CrystalsAndSyntomicWindows §1.1(g) defines periodic that way and proves completeness | `L_c` complete; library `localLift` agrees | none |
| 2.2(h) `EulerLift.exists_indEtale` | zero ring; strict henselisation of `k[T, T⁻¹]` at `T = 1` | zero ring: unit `p`-basis holds, lift `0`; completion `p`-regular: `p x̃_m ∈ p^m T∞ ⟹ x̃_m ∈ p^(m−1)T∞`; local domain of dimension 1 not of finite type | true; no tactic closes | none |
| 2.3(a) `liftP` | split `Q = M ⊕ A` | `liftP_(n+1)(a) = (0, p^(n+1)a)` reduces to `p·(0, pⁿa)`; `liftP(point̄ q) = pⁿ[q]` | Check true | none |
| 2.3(c) square | laws (L4)–(L7) | `∇(Dx − Pσx) = ∇(Dx) − Vσ(∇(Dx)) = bot(left x)` | `right∘top = bot∘left` | none |
| 2.3(d)(1), (2) | `D`, `E` mod `p` | `D ↦ pr_vec`, `E ↦ pr_Lie`; `ν(bot x) = νx − P₁(Lie part of (νx)^(p), 0) = ψ(νx)` | consistent | none |
| 2.4(d) passing to `pⁿ` | `F = 0`, `G = ℤ`, `H = ℤ/p`, `n = 2`, `y = p` | hypothesis holds (`y ∈ pℤ`, `w = y/p`); `p²w = p` unsolvable | injectivity on `H` needed | none |
| 2.4(e) exactness | the four uses of (d) | (i) `f = bot, g = 0`; (iii) `f = 0, g = (d, θ)`; (iv) `f = (d, θ)`, `g∘f = ∇d − bot θ = 0`; end: `(0, b′) ↦ −bot̄ b′ = b` | exact as stated | none |
| 3.5 validity Checks | `Γ(U, ℤ) ⊕ ℤ`; constant `ℤ/p` on `Spec 𝔽_p` | `(0, 1) ↦ 0` section; chart `𝔽_p × 𝔽_p`: sheaf `(ℤ/p)²`, presheaf `ℤ/p` | Checks true | none |
| 3.6(b)(i) | `j > 0`; `j = 0` | `g_k = 0` for `k < j` and for `k > −j`: all `k` when `j > 0`; `j = 0`: constant `1` survives in `H⁰` | `j > 0` needed | none |
| 3.6(b)(iii) | kernel of `read_j` | `g_k` = coefficient `k` of `y_0` (`k < 0`), coefficient `−k` of `y_∞` (`k ≥ 0`); differences vanish below `j` at both ends | window exists, unique | none |
| 3.6(b)(v) rule | `p = 2, n = 1, j = 2, P = −T, D = 0` | rule: `(a_W x(−1), 0, a_W x(0))`; direct: exponents `−1, 1, 3`, same projection; tail term order `≥ (p − 1)j ≥ j` | Check true | none |
| 3.6(d) WinCmp | `I = ∅` | `Slot = 0`, square complex `0`; holds iff `X` acyclic | Check true | none |
| 3.7(e) quantifiers | library class `Comparison` | `∃ C, ∀ n > 0, ∀ j ≥ C·n, ∀ d, Tail → WinCmp(P, V, (p, 1), n, j, geo ⫽ pⁿ, Φ ⫽ pⁿ)` on both sides | README = library | none |
| 3.7(f), (g) constant | `(a, b, n) = (0, 1, 1), (0, 3, 1), (0, 0, 1)` | `C = 4`: `⌊j/2⌋ ≥ 2 ≥ 1`; `C = 5`, `j = 5`: `2 < 3`; `C = 8`: `4 ≥ 3`; `C = 0`: `j = 0`; `C = 1`: depth `0`; library instance `a + 2*b + 2` | side conditions hold | none |
| 3.7 zero group | `A = 0` | `I = ∅`, `geo = 0`, `Slot = 0`, comparison for every `C` | Check true | none |
| Summary, "one of those inputs" | DivisorClassesOnSurfacesOverFiniteFields §10.7 at its head | (a) proved there from Kato–Trihan; named inputs `(P_L)`, (R), (b) | sentence out of date | C01 |
| Summary, third map of the resolution | 2.3(c) with (L6) | `∇̄d̄q = bot̄θ̄q`; with `V·σ` alone composite `θ̄q − 2Vσ(θ̄q)` | misnamed | C02 |
| *Needs:* of 1.1, 2.2, 2.4, 3.5, 3.7 | main and the two heads | main ends at §2.26 and §RG2.3.10; §§2.27, 2.28, §RG2.3.11 at the heads | cite by id | C03 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.2 | at its open head | yes: the sheaf `A_s`, sections, stalks, pull-backs | |
| 1.1 | SchemeAndStackFoundations Layer 2 (Godement section) | §2.28 at the RankGapsOnThickCrosses head | yes: `etaleGodement_cohomology`, `etaleGodement_functorial` | C03 |
| 1.1 | NeronModelsAndHeights §1.1 | at its open head | yes: (a) `G_p`, `L_p`, the two ends | |
| 1.1 | CrystalsAndSyntomicWindows §1.1 | at its open head | yes: (a) returning elements, geometric rings | |
| 1.1 | AbelianDualityAndLifting §1.1 | at its open head | yes: groups over a base | |
| 2.2 | HabiroRings §§0.2, 0.4 | main | yes: étale lift over any quotient; completion with `W_L/IⁿW_L ≅ E/IⁿE` | |
| 2.2 | SchemeAndStackFoundations §2.11 | main | yes: `finite_pushforward_exact` | |
| 2.2 | SchemeAndStackFoundations Layer 2 (direct images) | §2.27 at the RankGapsOnThickCrosses head | yes: `finite_pushforward_stalk` | C03 |
| 2.2 | CrystalsAndSyntomicWindowsPartIII (Conventions) | at its open head | yes: good test rings | |
| 2.2 | CrystalsAndSyntomicWindowsPartII §1.2 | at its open head | yes: (a), (e) stability, *Lifting*, *Laurent examples* | |
| 2.2 | CrystalsAndSyntomicWindowsPartIV §3.4 | at its open head | yes: display over a Frobenius lift | |
| 2.2 | CrystalsAndSyntomicWindows §1.1 | at its open head | yes: (c) `GW`, (h) `G_c`, `ε_∞ = −1`, (i) `L_c` | |
| 2.2 | AbelianDualityAndLiftingPartII §1.1 | board design text | yes: weak completeness | no pull request yet |
| 2.3 | AbelianDualityAndLifting §1.1 | at its open head | yes | |
| 2.3 | AbelianDualityAndLiftingPartII §§1.2, 3.5 | board design text | yes: universal vector extensions in cocycle form; 3.5(e) models | no pull request yet |
| 2.3 | CrystalsAndSyntomicWindowsPartIV §§2.3, 3.4 | at its open head | yes: 2.3(c) models; (L1)–(L7), (D1)–(D4), (M1)–(M3), three-term complex | |
| 2.3 | CrystalsAndSyntomicWindows §2.3 | at its open head | yes: (h) `pc`, (i) `ṽ` | |
| 2.3 | CrystalsAndSyntomicWindowsPartII §§1.1, 2.4 | at its open head | yes: 1.1(e) `dlog`; 2.4 clause (5) | |
| 2.4 | ReductiveGroupsPartII Layer RG2.3 (Lang over strictly henselian rings) | §RG2.3.11 at the CrystalsAndSyntomicWindowsPartII head | yes | C03 |
| 2.4 | CrystalsAndSyntomicWindows §§2.3, 3.4 | at its open head | yes: Artin–Schreier headline (1)–(3) | |
| 2.4 | CrystalsAndSyntomicWindowsPartII §§2.4, 3.5 | at its open head | yes: (Cart); 3.5(e) (RV) | |
| 2.4 | AbelianDualityAndLifting §1.1 | at its open head | yes: dual pairs | |
| 2.4 | AbelianDualityAndLiftingPartII §1.2 | board design text | yes | no pull request yet |
| 3.5 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.2 | at its open head | yes | |
| 3.5 | SchemeAndStackFoundations §2.10 | main | yes: `quasiCoherent_topology_comparison` | |
| 3.5 | SchemeAndStackFoundations Layer 2 (Godement section) | §2.28 at the RankGapsOnThickCrosses head | yes | C03 |
| 3.6 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.2 | at its open head | yes | |
| 3.6 | CrystalsAndSyntomicWindows §1.1 | at its open head | yes: (d), (f), (i), (j) supports, (k)(i)–(iii) with `c·n ≤ j` | |
| 3.7 | SchemeAndStackFoundations §§2.10, 2.11 | main | yes | |
| 3.7 | SchemeAndStackFoundations Layer 2 (direct images) | §2.27 at the RankGapsOnThickCrosses head | yes | C03 |
| 3.7 | AbelianDualityAndLifting §1.1 | at its open head | yes | |
| 3.7 | AbelianDualityAndLiftingPartII §3.5 | board design text | yes | no pull request yet |
| 3.7 | CrystalsAndSyntomicWindows §§1.1, 3.4 | at its open head | yes | |
| 3.7 | CrystalsAndSyntomicWindowsPartII §§2.4, 3.5 | at its open head | yes | |
| 3.7 | CrystalsAndSyntomicWindowsPartIV §3.4 | at its open head | yes: packages | |

- Source locators checked against the text: OAI26lib, all 255 declaration names of the eight locator blocks found in their files (the sample 0.8, 1.1, 2.2, 2.3, 2.4, 3.5, 3.6, 3.7 is every section); the class `Comparison` (OAI26lib line 27–37), the instance's constant and its Kato–Trihan docstring read. OAI26TCD: §1.1 p. 2 (line 50), §13.2 p. 63 (line 3134), Definition 13.6 p. 65 (line 3215), §13.3.1 pp. 68–69 (lines 3399, 3432), §13.4 pp. 69–70 (lines 3447, 3467), [39] p. 77 (line 3845). Stacks: Definition 13.9.1.
- Library declarations opened at the pins: the 15 Tau Ceti names and 5 Mathlib names of the *Needs:* lines located in their files (for instance the cocone connecting-map lemma in `TauCeti/Algebra/Homology/HomotopyCategory/MappingCocone/ShortExact.lean`, whose docstring gives the class of `inr b`); the pins have no étale Godement cochains or universal vector extensions.
- Cross-roadmap citations resolved: 35 rows above and the six comparison citations (SelmerIwasawaCohomology §2.21, ArithmeticGaloisDuality §D7.7, PurityForFlatCohomology §2.1, DivisorClassesOnSurfacesOverFiniteFields §5.3, SchemeAndStackFoundations §§2.2, 2.6, NeronModelsAndSemistableAbelianVarietiesPartII §1.9, GaloisActionOnEtaleCohomology's added section), each found.
- Automatic checks as run here: dependency check `depcheck: 163 roadmaps, 1089 edges, 0 problem(s)`; section check `0 finding(s)`, reading DivisorClassesOnSurfacesOverFiniteFieldsPartIII at its open head; elaboration exits 0 with seven `sorry` warnings (lines 158, 170, 177, 200, 217, 239, 316) and nothing else; no change outside the folder.
- Signatures and padding: the elaborated types of all 21 declarations compared with the README, no lost binder, same generality; a probe replacing each `sorry` by `rfl`, `simp`, `infer_instance`, `trivial`, `simp_all` or a reflexive isomorphism closes none of the seven theorems.
- Filed text: 7 sections compared; departures: none. The citations follow the suppliers' renumbered sections (the family's §N is the section with minor id N), and the remark ending §4(e) of the filed text of board issue 45406 is carried as an earlier repair corrected it.
- Overlap check: read AbelianDualityOnToriPartII, AbelianDualityOnTori, CrystalsAndSyntomicWindowsPartIV, CrystalsAndSyntomicWindowsPartII, CrystalsAndSyntomicWindowsPartIII (the lists on main were empty); pockets, frames and conditions are owned here and both AbelianDualityOnTori parts cite 1.1 for them; models and packages are Part IV's, unit `p`-bases, (Cart) and (RV) Part II's, good test rings Part III's; nothing else shared ("Weil complex" and "lift torsor" on main name other objects).
- `metadata.toml`: `topic = "math.AG"`, `core = true`, right for arithmetic geometry.

Downstream use: syntomic window comparison 3.7(e), (g), 12 clauses: prime → Mathlib; `A`, `B` over `Spec G` → AbelianDualityAndLifting §1.1(a), NeronModelsAndHeights §1.1(a); dual pair → AbelianDualityAndLifting §1.1(b); `U` → AbelianDualityAndLiftingPartII §1.2(c); `m` over `GW` → AbelianDualityAndLiftingPartII §3.5(e), CrystalsAndSyntomicWindows §1.1(c); `c`, `P`, `V` → CrystalsAndSyntomicWindowsPartIV §3.4(e); condition `d` → 1.1(g); Tail → 3.7(a) on 2.3(a), (c) and CrystalsAndSyntomicWindows §1.1(k); WinCmp → 3.6(d), 2.3(b); coefficient sequences and supports → CrystalsAndSyntomicWindows §1.1(d), (j); `geo ⫽ pⁿ`, `Φ ⫽ pⁿ` → 1.1(h), 0.8(a), SchemeAndStackFoundations §2.28; `C = a + 2b + 2` before `n, j, d` → 3.7(f). Not statable at the pins (no universal vector extensions, models, packages or étale Godement cochains), as the docstring says.

Downstream use: local syntomic resolution 2.4(e), 8 clauses: Euler lift → 2.2(b); strictly henselian → Tau Ceti `TauCeti.IsStrictlyHenselianLocalRing`; (Cart) → CrystalsAndSyntomicWindowsPartII §2.4; Artin–Schreier → CrystalsAndSyntomicWindows §3.4; (RV) → CrystalsAndSyntomicWindowsPartII §3.5(e); dual pair → AbelianDualityAndLifting §1.1(b); `Q̄`, `M̄`, `liftP`, `d̄`, `θ̄`, `∇̄`, `bot̄` → 2.3(a), (c) on CrystalsAndSyntomicWindowsPartIV §3.4(e); `ψ` onto → ReductiveGroupsPartII §RG2.3.11. Not statable at the pins, as the docstring says.

Downstream use: `Frame.cup_comp_δ` 0.8(b), 6 clauses, stated and elaborated: abelian category → Mathlib; frames and maps → `Frame`, `Frame.Hom`; short exactness on `ar`, `geo` → Mathlib `ShortComplex.ShortExact`; goodness → `Frame.Good` on Tau Ceti `mapOfHomotopy`; cup → `Frame.cup`, `Frame.cupMod`, `fibreδ`; `∂` and degrees → Mathlib `ShortExact.δ` with `i + 1 = i′`, `i + 2 = j`, `j + 1 = j′`.

Source independence: 12 passages compared with 3 sources (OAI26lib structures and docstrings of `Frame`, `EulerLift`, `Comparison` and the instance; OAI26TCD §§1.1, 13.2, 13.3.1, 13.4 and Definition 13.6; Stacks 014E), none shared beyond an attributed report of one docstring sentence; largest share OAI26lib, 8 of 15 locator groups; contents compared with OAI26lib's folders and the order of its comparison file: independent (Layer 0 has no counterpart there, and the order 2.2 → 2.3 → 2.4 → 3.5 → 3.6 → 3.7 is forced by the *Needs:* lines).

Research link: 3.7(e) is the formal library's replacement (OpenAI 2026, OAI26lib, docstring of the instance) for the syntomic comparison step of Kato and Trihan (Invent. Math. 153, 2003), whose theorem gives the rank and leading-coefficient formulas over global function fields once one primary part of `Ш` is finite; rests on README 3.7 and OAI26TCD §§1.1, 13.2.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the publication, personal-mathematics and importance tests here. The comparison, resolution, window, frames and Euler lifts are carried by OAI26lib (github.com/openai/math, not refereed). The field is arithmetic geometry. No cited author or owner matches the pull request's author.

## Not verifiable

- AbelianDualityAndLiftingPartII is neither on main nor an open pull request; its citations were checked against its design text on the board.
- KT03, p. 541: paywalled and recorded as uncertified; cited as OAI26TCD §1.1 cites it, and not opened.

## Source issues

- none

## For the human reviewers

- Licence: `Suggested.lean`'s `Frame` (fields `ar`, `geo`, `Φ`, `res`, `comm`) matches OAI26lib `SelmerComplexes/Frame.lean` field for field, and `EulerLift` follows the fields of `SyntomicCohomology/EulerLift.lean`; the repository is under Apache-2.0 (`lean/LICENSE`).
