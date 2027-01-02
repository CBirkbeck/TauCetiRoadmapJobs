<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/50420#issuecomment-8310693018 -->
Review (claude) of dac81c2

Verdict: accepted

**Source independence:** 12 passages compared with 4 sources, none shared; largest share OAI26SAClib, 71 of 97 locators; contents compared with OAI26SAClib (its fifteen files) and with Section 47 of OAI26SAC1: independent.

**Research link:** the probes, entropy topology and relative cost are Section 47 of OpenAI, Synthetic arithmetic cohomology I (2026), where the cost of a condition defines a length on sheaves for its Riemann–Roch theorem; Synthetic arithmetic cohomology II (2026), Proposition 9.8, compares the entropy sites. Rests on the README and on both texts as read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): headlines (1)–(12) and all central notions are in openai/math (ProbeCore.lean and Probe/, declarations opened), which meets the tests of published mathematics, personal mathematics and importance for these unrefereed sources. Field: mathematics (category and sheaf theory). The rest rests on Mathlib and the Stacks project.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** The design is accepted: no finding. Every statement of the sixteen sections was recomputed on the vector-space probe, the probe of finite abelian groups, the one-object probe and the three-object non-closed ideal, and none failed; every source locator, every library declaration and every formal-library declaration name was opened and found where the text says. There are four small corrections (a hypothesis missing from one Summary sentence, ownership assigned to a roadmap that is not yet filed, one sentence of the comparison with the manuscript that misreports it, one incomplete needs line) and four format notes, none blocking.

## Small corrections

## C01 — The Summary's general form of headline (1) says "a subadditive weight" and omits that the weight vanishes on identities

A reader who meets the Summary cold reads "weight" as any function on arrows, and the sentence is then false. On the category with one object and one arrow, with `w ≡ 1` (subadditive, since `1 ≤ 2`) and `N` all arrows (an ideal whose arrow factors through an object with null identity), the maximal sieve contains the null arrow but has cost `1`, so no sieve covers and the covering sieves are not a topology. The statement the layers make, §2.6(c), is correct: it takes "a weight `w` (§1.2)", and §1.2 requires `w(id) = 0`. In the second bullet of the headline theorems (line 20), write "a subadditive weight vanishing on identities".

## C02 — Three sentences say what EntropyTopologiesAndProbesPartII proves, takes and owns, but that roadmap is not on main, in an open pull request or a package on the board

A reader who follows the name finds nothing, and a roadmap that does not exist owns nothing yet. I searched main, the open roadmap pull requests and the board's packages for the name: it occurs only in this package and, as a name, in the filed texts of three other packages. The sentences are §1.3 ("EntropyTopologiesAndProbesPartII proves that the weighted ultrapowers … are saturated, and states the results on saturated probes", line 210), the Summary ("EntropyTopologiesAndProbesPartII takes …", line 36) and the third bullet of Scope and ownership ("EntropyTopologiesAndProbesPartII owns …", line 1087). The smallest change: "outside this roadmap; planned as EntropyTopologiesAndProbesPartII" in the Scope bullet, and "is planned to prove / to take" in the other two. The filed citation (Part II §3 (2), §§9–13 and 16) stays as it is carried in Downstream consumers. The same holds for LeadingTermsOfLFunctionsOfAbelianVarieties in the first sentence of the Summary ("which … states"): "which … is planned to state".

## C03 — The comparison says the manuscript states that "sheafification preserves entropy, relative cost and the fibre inequality"; the manuscript states the fibre inequality itself, not its preservation

The sentence attributes to SAC I a claim it does not make. Proposition 47.4 says that sheafification preserves reducedness, entropy and relative cost (OAI26SAC1 line 18161), and separately that `δX ≤ δY + δ(X ×_Y ∗)` for a map of reduced presheaves (OAI26SAC1 lines 18167–18171). In the fourth bullet of the comparison (lines 1056–1057), write "that sheafification preserves entropy and relative cost, the fibre inequality `δX ≤ δY + δ(X ×_Y ∗)`, that entropy is additive …".

## C04 — The needs line of §4.14 omits §2.6 and §4.11, which its definition and the route of (a) use directly

The definition of `c_B` is the cost of the sieve of §4.11 (`S(x, B)`), and the route of (a) concludes "so it covers and `x ∈ A` because `A` is closed", which is the definition of a covering sieve in §2.6(a) and the membership criterion for the closure in §4.11. Both are reached through §4.12, so no order changes, but an implementer reading the line alone does not see them. Add §§2.6 and 4.11 to the needs line of §4.14 (line 870) and to the Dependencies paragraph of Layer 4 (line 940).

## Format notes

## N01 — The formal library's declaration names are in code font like Mathlib's (`Kit.quiet_term`, `Probe.loss_id`, `cost`, `top`, `h`, `assoc`, `desc`, `ext`, `gc`, …), so a reader cannot tell a name of the source from a name of the pinned libraries or of this roadmap; writing them in italics, or always after the file name as now but without code font, would separate them.

## N02 — §3.9(b) puts `I` in a universe `v` and `C` in `max u v`, while the Conventions fix `C` in the universe `u`; one choice of letters (for instance "`I` in a universe at most `u`") would agree with the Conventions.

## N03 — The list of Probe/Capacity.lean declarations in §4.14 gives `mem_iff_cost` and `cost_eq_zero` but not `h_eq_zero`, the declaration that is headline (4) itself (it is in that file); adding it gives (4) its exact locator.

## N04 — The Homonyms convention could also name the ring-theoretic "probe" of CrystalsAndSyntomicWindowsPartVI §2.2(a) (an open roadmap), which is a third, unrelated use of the word.

## Verified sound

**Principles.** No route-specific shortcut (the topology and the abelian subcategory are stated in general form beside the probe case, §§2.6(c) and 3.10(c); §§4.11–4.13 on any site); no re-planned roadmap; no roadmap supplier, so no upward or cyclic supply; no algorithm; no Lean file at this stage. The plan has 5 layers, 16 targets, 34 Checks (counted in the README: 2, 2, 2, 3, 2, 3, 2, 2, 1, 1, 2, 1, 2, 3, 3, 3), `gaps` empty, `suppliers` empty.

**Sources (all 16 sampled targets).** OAI26SAC1: Definition 47.1 begins on printed p. 354 and ends on p. 355 (lines 18121–18131); the vector-space remark is on p. 355 (lines 18135–18136); Definitions 47.2 and 47.3 on p. 355 (lines 18137–18151); the remark that a cost-zero sieve of vector spaces contains a surjection, p. 355 (lines 18152–18153); Proposition 47.4, pp. 355–356 (lines 18160–18184), with the abelian category on p. 356 (line 18172) and the product rule in its proof on p. 356 (lines 18185–18188). OAI26SAC2: Definitions 9.5 and 9.7 on p. 50 (lines 2443, 2461); Proposition 9.8 on p. 51 with the loss `δU` of a zero arrow in its proof (line 2499); Definition 9.9 on p. 52 (line 2561). Stacks: Lemma 10.1 (00W2) p. 16, Lemmas 11.2 and 11.3 (00WN, 086K) p. 21, Lemma 47.9 (00Z7) p. 106, Section 49 (00ZG) and Theorem 49.3 (00ZJ) pp. 110–111; each states what it is cited for (47.9(1): an intersection of topologies is a topology). OAI26SAClib: I read ProbeCore.lean from the cache and the fourteen files of Probe/ at the manifest's commit through the sources service (the manifest is unchanged). All 136 declaration names I looked up (every name the README attributes to these files) exist in the file named. The statements I opened agree with the README: `Kit` (K1)–(K6), `Kit.RealDim` (D1)–(D5), `Probe` (L1)–(L3) with `loss_pair : loss (pair f g) = loss f + loss (ι f ≫ g)`, `Probe.Saturated` (S1), (S2) with the composition orders of §1.3, `Loc` (i), (ii), `top`, `h_eq_zero`, `h_triangle`, `h_image`, `cost_lower`, `h_lower`, `h_prod`, `h_shear`, `h_add_le_sub`, `h_add_top`, `cost_silent_comp`, `cost_silent`.

**Library at the pins.** All 104 Mathlib and Tau Ceti names of the README resolve. Opened in particular: the instance `Abelian P.FullSubcategory` of Mathlib/CategoryTheory/Abelian/Subcategory.lean, under exactly `ContainsZero`, `IsClosedUnderKernels`, `IsClosedUnderCokernels`, `IsClosedUnderFiniteProducts`; `GrothendieckTopology.mem_sInf` and the complete lattice (Sites/Grothendieck.lean); `Filter.ofCardinalInter` and `mem_ofCardinalInter` with hypothesis `2 < c` (Order/Filter/CardinalInter.lean); `Frame (range n)` (Order/Nucleus.lean); `Sublocale.carrier.instFrame`; `Regular.exists_inf_pullback_eq_exists_inf`; `Sheaf.isLocallySurjective_iff_epi'` (needs `Balanced (Sheaf J A)`, which holds for abelian groups); `Sheaf.image`, `Sheaf.toImage`, `Sheaf.imageι`; `ENNReal.iInf_add`, `ENNReal.ofReal_add` (nonnegative arguments) in Mathlib/Basic/ENNReal. Tau Ceti: `Presheaf.surjective_app_of_isLocallySurjective` and `Presheaf.injective_app_of_isLocallyInjective` take the hypothesis `∀ S ∈ J X, S = ⊤`, as §3.8(b) uses them; `isIso_homMk_sheafifyLift`; `Subfunctor.mem_sheafify_iff`, `Subfunctor.mem_sieveOfSection_iff`. No `Regular` instance for sheaves of sets, no frame on subfunctors, no Lawvere metric, no probe or directed excess exists in either library, so §§2.4(b), 4.11(a) and 4.11(c) restate nothing.

**Adversarial pass.** V is the vector-space probe (`loss = dim coker`), F the probe of finite abelian groups (`loss = log |coker|`), O the one-object probe, T the category `W → V → U` with `N = {h, h∘g}`.

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| §1.1(b) closedness ⇔ (K6) | T; V | T: `Z(id_U) = V` via `h` (monic, `h∘g` factors uniquely), `id_V ∉ N`, so (K6) fails and `h` factors through no N-trivial object; V: `qX = 0` | holds, both directions | none |
| §1.1(c), (d) | V | `ι_f∘a = 0 ⇔ a = 0` (`ι_f` injective); N-monic = injective: `f(v) = 0`, `a : 1 ↦ v` nonzero with `f∘a = 0` | holds | none |
| §1.1(e) N-kernel = pullback of `ι_Y` | general; zero morphisms | cone over `(f, ι_Y)` = arrow `g` with `f∘g` null (the second leg is unique, `ι_Y` monic); with `N = 0`: kernel fork | holds | none |
| §1.2 (L3), convention witness | V: `f = g = id_k`; general `f, g` in V; O | `coker⟨id, id⟩` has dimension 1 = 0 + `loss(0 → k)` = 0 + 1; in general both sides are `dim X + dim Y − dim A + dim(ker f ∩ ker g)`; O: 0 = 0 | holds; the variant `loss f + loss g` gives 0 ≠ 1 | none |
| §1.2 weighted categories | `e` iso of weight 0 both ways | `w(e∘f) ≤ w(f)`, `w(f) = w(e⁻¹∘e∘f) ≤ w(e∘f)` | holds | none |
| §1.3 saturation | O; V | O: `T_n = 1`, `p_n = id`, `loss = 0 ≤ B`; V with `X_n = k`: `dim T_0 = dim T_n + n` for all `n`, impossible | Checks true; orders `g_n∘f_n = g_(n+1)`, `f_n∘p_(n+1) = p_n` agree with `Probe.Saturated` | none |
| §2.4(b) Lawvere metric, excess | `A = ∅`; `B = ∅`; V arrows into `k` | `H(∅, B) = 0`, `d(x, ∅) = ∞`, all three bounds hold with `∞`; `d(id_k, 0_k) = 1`, `d(0_k, id_k) = ∞`; `d(f, p) = inf{loss g : p(f∘g)} = cost(f*p)` | holds; asymmetric | none |
| §2.4(c) | derived from (b) | `cost p = d(id, p) ≤ d(id, q) + H(q, p) ≤ cost q + r` | holds | none |
| §2.5(g), (h), (i) | null `f = b∘a` through N-trivial `Q`; `I = ∅`, finite | (g)(i): `p(b)`, so `b*q` local, `a` null, so `q(b∘a)`; (g)(ii): §2.4(c) with `r = 0`; (h): on the sieve where `p` persists `f*(p∧q) = f*q`; `I = ∅`: empty conjunction is the full condition, local by (a); `κ⁺ = 1` | holds | none |
| §2.6 (1), `J_P` as an infimum | V; F; O | V: cost 0 ⇒ an arrow of loss 0 (integers) ⇒ a surjection ⇒ `id` in the sieve: chaotic; zero-map sieve on `U` has cost `dim U`; F: sieve of `ℤ/4 → ℤ/2` contains the zero maps and a surjection after every pullback, and not `id` (maps `ℤ/2 → ℤ/4` land in `2ℤ/4ℤ`); O: only the maximal sieve | holds; the topology of covering sieves lies in the family and below each member, so it is the infimum | none |
| §2.6(c) general form, and its negative control | T with weight 0; one arrow with `w ≡ 1` | T: `{h, h∘g}` covers `U`; `R = {h∘g}`: `h*R = {g}` covers `V` (no null arrow into `V`), `(h∘g)*R` maximal, `h ∉ R`: transitivity fails; `w ≡ 1`: maximal sieve has cost 1 | closedness and `w(id) = 0` are both needed; §2.6(c) has both | C01 (Summary) |
| §2.7 (2), reduced sheaves | matching family on a covering sieve; F: `Hom(−, ℤ/2)`; V: constant `ℤ`; O | (glue) with `p_f(y)`: `f ∈ S ∧ y = x_f` is stable, single-valued, locally solvable; `Hom(−, ℤ/2)` descends along a surjection (coequaliser of its kernel pair) and vanishes at 0; constant `ℤ` has value `ℤ` at 0; O: only reduced sheaf is 0 | holds | none |
| §3.8(c) quotient | F: `X = Hom(−, ℤ/4)`, `k` = maps into `2ℤ/4ℤ` | `(X/k)(ℤ/2) = 0` since `Hom(ℤ/2, ℤ/4) = k(ℤ/2)`; quotient sheaf has `Hom(ℤ/2, ℤ/2) = ℤ/2`; "`x|a ∈ k` local" holds on null `a` because `k = X` on N-trivial objects | holds | none |
| §3.9 | `I = ∅`; N-trivial `U` | empty product has value 0 everywhere: zero object; presheaf colimit of zero groups at `U` is 0 | holds | none |
| §3.10 (3), (b), (c) | F: reduction mod 2; V | epi (locally surjective) with image missing `id_(ℤ/2)` over `ℤ/2`; kernel ≅ `Hom(−, ℤ/2)`; V: chaotic, epi = sectionwise surjective | holds; "epi iff surjective on sections" fails in F as the Check says | none |
| §4.11(a), (b) | presheaf not a sheaf; `cl ∅`; F | idempotence from `f*S(x, G) = S(x|f, G)` and transitivity, with no sheaf hypothesis; `S(x, φ⁻¹B) = S(φx, B)`; F: presheaf image of reduction omits `id_(ℤ/2)`, closure is everything | holds | none |
| §4.12 | empty join; `φ⁻¹{0}` in F | `{0}` closed by separatedness; `φ⁻¹{0}` = maps into `2ℤ/4ℤ ≠ {0}`; `a ≤ g(f(a)) = g(b)` | holds; only nonempty joins claimed for `φ⁻¹` | none |
| §4.13(b) projection formula | groups with the chaotic topology; `A = ∅` | `φ(z) = φ(u)v ⇒ z = u·(u⁻¹z)`, `φ(u⁻¹z) = v`; both sides `cl ∅` when `A` is empty; `B` trivial: `H ⊔ ker` | holds | none |
| §4.13(c), (d) | empty index category; `I = ∅`; V: two lines | lifts through monic components form a cone (cancel `m_k`); empty product is the terminal object = top; `Hom(−, L₁) + Hom(−, L₂) = Hom(−, k²)`, meet `{0}` | holds | none |
| §4.14 (4) | V: lines `L₁ ≠ L₂`; `A ≤ B` | `H(Hom(−, L₁), Hom(−, L₂)) = 1` (a nonzero `x` restricts into `L₂` only along arrows into `ker x`, loss ≥ 1); `A ≤ B` gives 0; converse through `c_B(x|f) = 0` for all `f` and reducedness | holds, both directions | none |
| §4.14 (5), (6), (c) | `B = X`; `φ = −id`; empty family | `H(A, B⊓C) ≤ H(A, A⊓B) + H(A⊓B, C) ≤ H(A, B) + H(A, C)`; `d(Fx, Fx′) = d(x, GFx′) ≤ d(x, x′) + d(Fx′, Fx′)`; `H({0}, B) = 0` | holds | none |
| §4.14 entropy | V: `Hom(−, kᵐ)`; F: `Hom(−, ℤ/2)` | `c_{0}(x) = rank x`, sup = `m`; index of `ker x` is 2, entropy `log 2` | holds | none |
| §4.15 (7), (8) | V: `Hom(−, k) × Hom(−, k)` | `loss⟨f, g⟩ = loss f + loss(g∘ι_f)`; `x|(f∘ι_f) = 0` by reducedness, so `y|(g∘ι_f) ∈ j⁻¹C`; entropy `2 = 1 + 1` (a maximum would give 1) | holds | none |
| §4.15 (9), (10) | V: `X = Hom(−, k²)`, `B = Hom(−, L)`, `C = {0}` | `(pr₁)_*D ≤ C − B` from `a = (a + b) − b`; `j⁻¹D = B ⊓ C`; `H(X, B) = 1`, `H(B, 0) = 1`, `ent X = 2`: `1 + 1 = 2`, equality | holds | none |
| §5.16(a), (11) | V; F; general | `λ⟨f, g⟩` and `λ(f) + λ(g∘ι_f)` both equal `δX + δY − δA + δZ(g∘ι_f)`; `λ(g∘f) ≤ λ f + λ g` ⇔ `δZ(g∘f) ≤ δZ(g) + δZ(f)`; zero map `k → 0`: `λ = 0 − 1 + 1 = 0`, the variant `δY − δX` gives −1 | holds | none |
| §5.16 (12) | V: `f = 0 : k² → k`; `f = id_(k²)` | `λ(ι_f) = δX − δZ(f)` attains; `δY = λ(f∘a) ≤ λ a + λ f` gives the bound; values `2 − 2 = 0` and `2 − 0 = 2` | holds | none |
| Summary, headline bullets | against §§2.6, 3.10, 4.14, 4.15, 5.16 | each formula is the layer's with the letters renamed (`H(A × A′, B × B′)` is (8)) | agree, except the weight | C01 |

**Duplication and ownership.** Searched main and the open roadmap pull requests by object for Lawvere metrics, the directed Hausdorff excess, frames of subsheaves, nuclei, regularity of sheaves of sets and weighted categories: the only hit is InjectiveMetricSpacesAndTightSpans, which names the directed tight span of a Lawvere metric space as "not treated here". No other open pull request changes this roadmap and it cites no roadmap section as a supplier; SNumbers SN-D01 and `ContinuousLinearMap.entropyNumber`, named as unrelated, exist on main and at the pin.

Overlap check: read InfinityTopoi, LogicFibrations, FunctorOfPoints, EnrichedBousfieldLocalization, CrystalsAndSyntomicWindowsPartVI, DiamondsAndVStacks, AlgebraicModuliForArithmeticGeometry; nothing shared (LogicFibrations uses Mathlib's regular categories and does not state that sheaves of sets are regular; the "probes" and "frames" of CrystalsAndSyntomicWindowsPartVI are ring-theoretic objects, N04).

**Supplier order.** No roadmap supplier; every needs line cites this roadmap's sections and pinned declarations only. Output of the dependency check:

    candidate: EntropyTopologiesAndProbes is not in the merge order yet; checked as if placed after InterpolationAtRetainedPlacesPartV (the intake inserts it when its design is accepted)
    depcheck: 159 roadmaps, 1111 edges, 0 problem(s)

Output of the section check:

    sections: 0 finding(s) against c36cd47df887 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

The order of the layers is forced by the needs lines (1.1 → 1.2 → 2.4 → 2.5 → 2.6 → 2.7 → 3.8 → 3.9 → 3.10; 4.11 → 4.12 → 4.13; 4.14 and 4.15 after 4.12 and 4.13), except the place of §5.16, which needs only §§1.1, 1.2 and 2.4 and stands last by the roadmap's own choice.

**Downstream use.** The statements are those the filed text says this part supplies to the second part.

- Downstream use: headline (1), 5 clauses: probe → §1.2 (kit §1.1, loss); null arrow → §1.1 (K4); cost of a pulled-back sieve → §2.4 and Mathlib `Sieve.pullback`; covering sieve → §2.6(a); Grothendieck topology `J_P` → Mathlib `GrothendieckTopology` with its `sInf`.
- Downstream use: headline (3), 4 clauses: sheaf of abelian groups for `J_P` → Mathlib `Sheaf` with `AddCommGrpCat`; N-trivial object → §1.1; reduced full subcategory → §2.7(b), Mathlib `ObjectProperty.FullSubcategory`; abelian → Mathlib `Abelian`, by the instance of Abelian/Subcategory.lean.
- Downstream use: headlines (8) and (10), 7 clauses: reduced sheaf → §2.7(b); pointed subsheaf → §4.12 (closed subfunctors containing the zero sections, Mathlib `Subfunctor.sheafify`); product of sheaves and of pointed subsheaves → §§3.9(b), 4.13(c); difference `A − B` → §4.13(a); `c_B` → §§2.4, 4.14; `H` → §4.14; entropy → §4.14.
- Downstream use: saturation, 2 clauses: (S1) → §1.3 with the chosen products of §1.1 (K3); (S2) → §1.3 with the loss of §1.2.

No Lean file exists at the design stage and this lane does not elaborate, so no trial statement was written against the carriers.

**Copyright.** Twelve passages compared: Definitions 47.1, 47.2, 47.3, the statement of Proposition 47.4, the remark after Definition 47.3 and the opening of the proof (OAI26SAC1) against §§1.1, 2.6(a), 4.14, the comparison, the Check of §2.6 and §5.16; Definition 9.7 and the proof of Proposition 9.8 (OAI26SAC2) against the Summary and §5.16; Lemmas 47.9, 11.2–11.3 and 10.1 (Stacks) against §§2.6(a), 4.11(c) and 3.9; the docstrings of ProbeCore.lean against §§1.1 and 1.2. The longest shared run is the name of an object ("a skeleton of the category of finite-dimensional vector spaces over a", 11 words); no sentence is reproduced. The formal library's files do not map one to one onto the sections (real dimensions are split off ProbeCore.lean into Layer 5, §4.11 has no file, §§3.8, 3.9 and 4.12–4.13 each draw on two or three files), and Section 47 of OAI26SAC1 puts the dimension first where the roadmap puts it last.

Source independence: 12 passages compared with 4 sources, none shared; largest share OAI26SAClib, 71 of 97 locators; contents compared with OAI26SAClib (its fifteen files) and with Section 47 of OAI26SAC1: independent.

Research link: the probes, entropy topology and relative cost are Section 47 of OpenAI, Synthetic arithmetic cohomology I (2026), where the cost of a condition defines a length on sheaves for its Riemann–Roch theorem; Synthetic arithmetic cohomology II (2026), Proposition 9.8, compares the entropy sites. Rests on the README and on both texts as read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): headlines (1)–(12) and all central notions are in openai/math (ProbeCore.lean and Probe/, declarations opened), which meets the tests of published mathematics, personal mathematics and importance for these unrefereed sources. Field: mathematics (category and sheaf theory). The rest rests on Mathlib and the Stacks project.

Filed text: 17 sections and the preamble compared; departures: none.

## Beyond the filed text

The design adds, beside the filed statements: the general form §2.6(c) of headline (1) and §3.10(c) of headline (3), with the non-example for closedness; the definition of `J_P` as an infimum of topologies, with (1) identifying its covering sieves; invariance of the loss under composition with an isomorphism on both sides; the route of (3) through Mathlib's closure instance (the filed coimage–image route is recorded as the formal library's); the 34 Checks; the Stacks locators; the consumers OperatorCostsGaugesAndLogVolume and PairedComplexesAndTheCapacityDeterminantPartVII. All were checked above and are true. The filed citation of the second part (its §3 (2), §§9–13 and 16) is carried in Downstream consumers.

## Not verifiable

- Elaboration: not available (this lane does not elaborate), and a design has no Lean file.
- The formal library was read as text, not built; that its proofs compile is as the filed text states.
- EntropyTopologiesAndProbesPartII, LeadingTermsOfLFunctionsOfAbelianVarieties, OperatorCostsGaugesAndLogVolume, PairedComplexesAndTheCapacityDeterminantPartVII and the eight further consumers are on neither main, an open pull request nor a package of the board, so what the README says of them could not be compared with a text (C02).
- The library's main branch past the pin: the directories listed for this roadmap (sheafification of module sheaves, pointed homotopy categories, Gromov–Hausdorff examples, pointwise operations) concern other objects by their paths; I did not open them.

## Source issues

- none

## For the human reviewers

- Licence: the three OpenAI sources are read from the repository openai/math (Apache-2.0 by its licence file, copyright placeholder unfilled, as the filed text reports); the manifest classes them as an author's page.
- Licence: at the package stage the signatures for probe kits, probes and saturation will necessarily resemble `BSD.Probe.Kit`, `BSD.Probe` and `Probe.Saturated` of openai/math, lean/OAI/NumberTheory/BirchSwinnertonDyer/BSD/ProbeCore.lean.
- The end goal named in the Summary rests on the filed text alone: the roadmap said to state it is not yet filed.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "dac81c237d5f640d2bd29db6cec1d81d89d703cd", "job": "REV-DESIGN-EntropyTopologiesAndProbes", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x66"} -->
