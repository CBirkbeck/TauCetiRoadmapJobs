# Review of CrystalsAndSyntomicWindowsPartVI (pull request #9837 at 9fd16aa)
**Verdict:** accepted

**Summary.** Accepted: no findings. The statements, Checks and routes held on every instance computed, the formal-library and manuscript locators hold, every supplier section cited exists and states what is used, and `Suggested.lean` elaborates with only `sorry` warnings and no padding. There are four small corrections: an out-of-date description of what DivisorClassesOnSurfacesOverFiniteFields takes as named inputs; a misnamed map in the Summary; three supplier sections cited by layer rather than by the ids they carry; and a false sentence about prerequisites in the description. There is also one format note. One licence question is left for the human reviewers.

## C01 — The Summary calls "one primary part finite implies the formula" a named input of DivisorClassesOnSurfacesOverFiniteFields, which that roadmap now asserts itself

A reader who follows the chain to the end-goal roadmap will look for this statement among its named inputs and not find it there. The README's opening (lines 5–7) says: "One of those inputs, that the formula follows once one primary part of `Ш` is finite, has a formal proof whose step at the characteristic rests on the syntomic window comparison stated here".

At the head of DivisorClassesOnSurfacesOverFiniteFields (#8015) this statement is the first of the two joints of the formal route, §10.7(a). That roadmap asserts it and derives it from the theorem of Kato and Trihan (its §5.3(a)). Its summary says that it asserts no joint statement "other than the first of those two". Its named inputs are `(P_L)`, (R) and the second joint, §10.7(b).

Suggested wording: "Its formal route passes through the statement that the formula follows once one primary part of `Ш` is finite, the first joint of DivisorClassesOnSurfacesOverFiniteFields §10.7, which that roadmap also derives from the theorem of Kato and Trihan; the formal library's proof of it rests, at the characteristic, on the syntomic window comparison stated here." The description repeats the same claim twice: "one input rests at p on this comparison" in its summary block, and "One of those inputs is that the formula follows…" in its prose. Both would follow the same rewording.

## C02 — The Summary names the last map of the local resolution "the connection minus Verschiebung", but it is the connection minus `1 − V·σ`

In the headline bullet on the local resolution (line 31), the third map is described as "the connection minus Verschiebung". In 2.3(c) and 2.4(e) the map is `(a, b) ↦ ∇̄a − bot̄ b`, where `bot̄ x = x − V·σ(x)`. The resolution is a complex only with that map: by (L6) of CrystalsAndSyntomicWindowsPartIV §3.4(e), `∇(d q) = θ(q) − V(σ∘θ(q)) = bot(θ q)`. Read as `∇̄a − V·σ(b)`, the composite with `(d̄, θ̄)` would be `θ̄ q − 2V·σ(θ̄ q)`, which is not zero. Would "and the connection minus `x ↦ x − V·σ(x)`" be acceptable?

## C03 — Three supplier sections are cited by layer and description, although they carry ids at the heads of the pull requests that add them

A reader or tool following the citation "SchemeAndStackFoundations Layer 2 (its section on Godement cochains on the small étale site)" lands on a layer on main that lacks the statement.

- That section is SchemeAndStackFoundations §2.28 at the head of #7685 (RankGapsOnThickCrosses). The section on étale direct images along integral morphisms is §2.27 there.
- The section on Lang's theorem over a strictly henselian ring, which CrystalsAndSyntomicWindowsPartII adds, is ReductiveGroupsPartII §RG2.3.11 at the head of #9836. Main's Layer RG2.3 ends at §RG2.3.10.

On the *Needs:* lines of 1.1 (lines 510–511), 2.2 (660–661), 2.4 (837–838), 3.5 (993) and 3.7 (1280–1281), the tools read only "SchemeAndStackFoundations Layer 2" and "ReductiveGroupsPartII Layer RG2.3". They therefore record no edge to #7685, and the description's merge-order paragraph does not name it. Citing SchemeAndStackFoundations §§2.27 and 2.28 and ReductiveGroupsPartII §RG2.3.11 on those lines, and in the matching contract entries (lines 1540–1545, 1554–1559), would fix this. The titles can stay in the prose of the Conventions.

## C04 — The description says that everything not on main is a consumer, but four prerequisites are neither on main nor in its merge order

The description says: "Roadmaps on main are cited by name; everything else named in the README is a consumer, not a prerequisite." The head's *Needs:* lines and Dependencies paragraphs rest on four roadmaps that are not on main, and the merge-order paragraph lists none of them:

- CrystalsAndSyntomicWindows and AbelianDualityAndLiftingPartII, which are not yet pull requests;
- CrystalsAndSyntomicWindowsPartII (#9836);
- RankGapsOnThickCrosses (#7685), through the two SchemeAndStackFoundations sections it adds (C03).

A correct sentence would name these four as prerequisites that must reach main first, each with its status.

## N01 — The *Needs:* lines name six family suppliers without section ids, so the section check resolves none of those citations

The Conventions (line 123) and the *Needs:* lines of 1.1, 2.2, 2.3, 2.4, 3.6 and 3.7 refer to "the sections of … that the Dependencies of this layer list". Four of these suppliers are open pull requests: CrystalsAndSyntomicWindowsPartII, CrystalsAndSyntomicWindowsPartIV, AbelianDualityAndLifting and NeronModelsAndHeights. For those, the ids the Dependencies paragraphs already give (for instance CrystalsAndSyntomicWindowsPartIV §§2.3, 3.4) could stand on the *Needs:* lines themselves.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 0.8(a) sign of `δ` | `f : 0 → ℤ[0]` | fibre `ℤ` in degree 1; `δ(1) = (0, −1)`, i.e. `−1`; convention `y ↦ (0, y)` gives `+1` | matches Tau Ceti's cocone lemma | none |
| 0.8(a) `fibre(u ⫽ n) ≅ (fibre u) ⫽ n` | component differentials | `(dx, nx−dx′, ux−dy, ux′−ny+dy′)` vs `(dx, ux−dy, nx−dx′, ny−ux′+dy″)`; agree at `y″ = −y′` | holds | none |
| 0.8(a) `∂δ = −δ∂_Y` | lift `b` of cycle `c`, `db = e` | `∂δ[c] = [(0, e)]`, `δ∂_Y[c] = [(0, −e)]` | holds; two fibre `δ` in cupMod, sign squared is `1` | none |
| 0.8(b) `Frame.cup_comp_δ` | degrees `i, i+1, i+2, i+3`; one-tactic probe | both sides `Hⁱ(K.ar) → H^(i+3)(F.ar)`; no tactic closes it | true, not padding | none |
| 0.8(c) `Frame.good_iff` | point frames `ℤ`, `ℚ` with `r = φ = id` | `ℤ`: `H²(fibre hs) = ℤ`, `2` not onto, not good; `ℚ`: all zero, good | both directions hold | none |
| 0.8(d) two out of three, third case | long exact sequence of fibres of `hs` | `Hⁱ(fib K)` extends `ker(H^(i+1)F→H^(i+1)G)` by `coker(HⁱF→HⁱG)`; class closed under these | true in any abelian category | none |
| 0.8(e) `pointFrame_good_iff` | `ℚ`, `r = 0`, `φ = id`; `ℤ/ℓ`, `r = φ = id` | `ℚ`: `ker r`, `H¹`, `coker` all `ℚ`, good; `ℤ/ℓ`: `ℓ·id = 0` on `coker`, not good | Checks correct | none |
| 0.8(f)(i) `fibre_matches_of_shortExact` | `ℤ → ℤ² → ℤ` with `(k, l) = (incl₁, pr₂)` and `(incl₂, pr₁)` | first: `κ = jk = 0`, `H⁰ = H¹ = ℤ` both sides; second: both identities, acyclic | matches | none |
| 0.8(f)(ii) `fibre_matches_shift` | `Z = M = ℤ` in degree 1, `B = T = 0`, endomorphisms `2` | `H²(fibre α) = ℤ`; `N = ℤ` in degree 1, `H¹(N) = ℤ`, both `·2` | matches with shift `i − 1` | none |
| 1.1(j) boundary sign Check | `d₀ : 0 → ℤ`, `d′ = id`, `d : ℤ → 0` | `∂b = [(0, 1)]`; `y = z = 1`; `δz = [(0, −1)] = −∂b` | Check correct | none |
| 1.1(g) sound conditions | `arᵥ = 0`, `geoᵥ = A(tipᵍᵥ)` | image `0` must equal `ker(id − φ)` | sound only if invariants vanish, as stated | none |
| 2.2(b) `δσ = pσδ` | `ℤ_p[T]`, `δ = d/dT` vs `T·d/dT` | `d/dT`: `pT^(p−1)` vs `p`; Euler: `pT^p = pT^p` | Euler normalisation needed, as stated | none |
| 2.2(f) sign at `∞` | `δ_∞(t⁻¹)` with `ε_∞ = ∓1` | `ε = −1`: `t⁻¹ = ι_∞(δT)`; `ε = +1`: `−t⁻¹` | agrees with CrystalsAndSyntomicWindows §1.1(h) | none |
| 2.2(h) `EulerLift.exists_indEtale` | strict henselisation of `k[T,T⁻¹]` at `T = 1`; zero algebra | dimension-one local domain, not of finite type, not étale; zero ring: `T = 0` lift exists | true; route's completion is `p`-regular | none |
| 2.3(a) `liftP` | split `Q = M ⊕ A` | `liftP_(n+1)(a)` reduces to `(0, p^(n+1)a) = p·liftP_n(a)` | Check correct | none |
| 2.3(b) square complex | `T = B = ℤ`, all arrows `id` | `ℤ → ℤ² → ℤ` exact; `(y, z) ↦ y + z` gives composite `2x` | Check correct | none |
| 2.4(d) passing to `pⁿ` | `F = 0`, `G = ℤ`, `H = ℤ/p`, `n = 2`, `y = p` | hypothesis holds; `p²w = p` has no solution | injectivity on `H` needed, as stated | none |
| 2.4(e) first map | `n = 0`; `A(X.r) = 0` | `n = 0`: `M̄ = 0`, `Q̄ = A`, `liftP = point̄⁻¹`; `A = 0`: `Q̄ = M̄` | as stated | none |
| 3.5 validity Checks | `Γ(U, ℤ) ⊕ ℤ`; constant `ℤ/p` on `Spec 𝔽_p` | `(0, 1) ↦ 0`; on `𝔽_p × 𝔽_p`: sheaf `(ℤ/p)²`, presheaf `ℤ/p` | Checks correct | none |
| 3.6(b)(i)–(iii) window | `n = j = 1`; `j = 0`, `n > 0` | `Slot = k^I`, window = constant terms' difference; `j = 0`: `(1, (1, 1)) ≠ 0` in `H⁰` | `j > 0` needed, as stated | none |
| 3.6(b)(v) rule | `p = 2`, `n = 1`, `j = 2`, `P = −T`, `D = 0` | rule `(a_W x(−1), 0, a_W x(0))`; direct exponents `−1, 1, 3` agree; `φ_W` differs off `𝔽_4` | Check correct | none |
| 3.6(d) WinCmp | `I = ∅` | `Slot = 0`; holds iff `X` acyclic | Check correct | none |
| 3.7(e)–(g) constant | `a = 0`, `b = 1` or `3`, `n = 1` | `C = 4`: `⌊j/2⌋ ≥ 2 ≥ 1`; `C = 5` allows `j = 5`, `2 < 3`; `C = 8`: `4 ≥ 3` | side conditions verified; library instance uses `a + 2b + 2` | none |
| 3.7 degrees | `T, M, B` concentrated in degree 1 | `H¹,²,³(fib α) = ker H¹α, H¹Z/im, coker H¹γ = H⁰,¹,²(N)` | shift by one confirmed | none |
| 3.7(e) quantifiers | library class `Comparison` | `∃C ∀n>0 ∀j≥Cn ∀d, Tail → WinCmp(P, V, weights, geo⫽pⁿ, Φ⫽pⁿ)` | README matches the library | none |
| Summary, "one of those inputs" | DivisorClassesOnSurfacesOverFiniteFields at #8015, summary and §10.7 | first joint asserted there (Kato–Trihan); named inputs are `(P_L)`, (R), second joint | sentence out of date | C01 |
| Summary, third map of resolution | 2.3(c) with (L6) | `∇̄d̄q = bot̄θ̄q`, `bot̄ = 1 − V·σ`; `∇̄a − V·σ(b)` gives `θ̄q − 2V·σ(θ̄q)` | misnamed | C02 |
| *Needs:* of 1.1, 2.2, 2.4, 3.5, 3.7 | main, #7685, #9836 | §§2.27, 2.28 and §RG2.3.11 exist only at those heads; main ends at §2.26 and §RG2.3.10 | cite by id | C03 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.2 | at #8864 | yes: (a) sections and stalks, (c) pull-backs; base locally noetherian | |
| 1.1 | SchemeAndStackFoundations Layer 2 (Godement section) | §2.28 at #7685 | yes: cohomology, strict functoriality, structure sheaf | C03 |
| 1.1 | NeronModelsAndHeights §1.1 | at #9780 | yes: (a) `G_p`, `L_p`, end maps | |
| 1.1 | CrystalsAndSyntomicWindows §1.1 | board text | yes: (a) `Gᵍ`, `ℓ`, `c`, `φ` | not on main, no pull request |
| 1.1 | AbelianDualityAndLifting §1.1 | at #9810 | yes: (a) groups over a base | |
| 2.2 | HabiroRings §§0.2, 0.4 | main | yes: étale lift over any quotient; completion of a lift | |
| 2.2 | SchemeAndStackFoundations §2.11 | main | yes: `finite_pushforward_exact` | |
| 2.2 | SchemeAndStackFoundations Layer 2 (direct images) | §2.27 at #7685 | yes: `finite_pushforward_stalk` | C03 |
| 2.2 | CrystalsAndSyntomicWindowsPartIII (Conventions) | at #9802 | yes: good test rings | |
| 2.2 | CrystalsAndSyntomicWindowsPartII §1.2 | at #9836 | yes: (a), (b), (e), *Lifting*, *Laurent examples* | |
| 2.2 | CrystalsAndSyntomicWindowsPartIV §3.4 | at #9807 | yes: (d) `P` and `d` over a Frobenius lift | |
| 2.2 | CrystalsAndSyntomicWindows §1.1 | board text | yes: (c) `GW`, (h) `G_c`, (i) `L_c` | |
| 2.2 | AbelianDualityAndLiftingPartII §1.1 | board design text | yes: (a), (a)(i) weak completeness, `1 − pa` units | |
| 2.3 | AbelianDualityAndLifting §1.1 | at #9810 | yes: (a) points | |
| 2.3 | AbelianDualityAndLiftingPartII §§1.2, 3.5 | board design text | yes: 1.2(c) universal vector extension; 3.5(e) models | |
| 2.3 | CrystalsAndSyntomicWindowsPartIV §§2.3, 3.4 | at #9807 | yes: 2.3(c) `Idx = n ⊔ n`; 3.4(e) laws (L1)–(L7), (D1)–(D4), (M1)–(M3), `V = PE` | |
| 2.3 | CrystalsAndSyntomicWindows §2.3 | board text | yes: (h) `pc`, (i) `ṽ` | |
| 2.3 | CrystalsAndSyntomicWindowsPartII §§1.1, 2.4 | at #9836 | yes: 1.1(e) `dlog`; 2.4 clause (5) | |
| 2.4 | ReductiveGroupsPartII Layer RG2.3 (Addition 3) | §RG2.3.11 at #9836 | yes: Lang over strictly henselian rings, `𝔾_aⁿ` case | C03 |
| 2.4 | CrystalsAndSyntomicWindows §§2.3, 3.4 | board text | yes: `pc`, `ṽ`; Artin–Schreier (1)–(3) | |
| 2.4 | CrystalsAndSyntomicWindowsPartII §§2.4, 3.5 | at #9836 | yes: (Cart) with no class; (RV), unconditional by its 2.8 | |
| 2.4 | AbelianDualityAndLifting §1.1 | at #9810 | yes: (b) dual pairs | |
| 2.4 | AbelianDualityAndLiftingPartII §1.2 | board design text | yes: (c) forces `A` abelian scheme | |
| 3.5 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.2 | at #8864 | yes | |
| 3.5 | SchemeAndStackFoundations §2.10 | main | yes: `quasiCoherent_topology_comparison` | |
| 3.5 | SchemeAndStackFoundations Layer 2 (Godement section) | §2.28 at #7685 | yes | C03 |
| 3.6 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.2 | at #8864 | yes: (a) stalks over strict localisations | |
| 3.6 | CrystalsAndSyntomicWindows §1.1 | board text | yes: (d), (f), (i), (j) supports, (k) tails, projection, rule | |
| 3.7 | SchemeAndStackFoundations §§2.10, 2.11 | main | yes | |
| 3.7 | SchemeAndStackFoundations Layer 2 (direct images) | §2.27 at #7685 | yes | C03 |
| 3.7 | AbelianDualityAndLifting §1.1 | at #9810 | yes: (b); its §3.5(c) degree of `V` also present | |
| 3.7 | AbelianDualityAndLiftingPartII §3.5 | board design text | yes: (e) | |
| 3.7 | CrystalsAndSyntomicWindows §§1.1, 3.4 | board text | yes: (d), (j); Artin–Schreier | |
| 3.7 | CrystalsAndSyntomicWindowsPartII §§2.4, 3.5 | at #9836 | yes: (Cart), (RV) | |
| 3.7 | CrystalsAndSyntomicWindowsPartIV §3.4 | at #9807 | yes: (e) packages | |

- Source locators checked against the text:
  - OAI26lib: the eight status blocks, about 200 declaration names across 30 cached files, all present.
  - OAI26TCD: §1.1 p. 2, §13.2 p. 63, Definition 13.6 p. 65, §13.3.1 pp. 68–69, §13.4 pp. 69–70, [39] p. 77.
  - Stacks: Definition 13.9.1 (014E).
- Library declarations:
  - Every Mathlib and Tau Ceti name the README cites, with the docstring's carriers, was `#check`ed at the pins in one test file with no error.
  - Three Tau Ceti names whose modules are unbuilt were read in source: the cocone connecting-map lemma (`liftCycles_homologyπ_shiftMap_triangle_mor₃`), `prodModelIsoMappingCocone` and `ofFrobeniusLift`.
  - The pins have no étale Godement cochains and no universal vector extensions, as the docstring says.
- Cross-roadmap citations resolved: 35 rows above, against main, #7685, #8864, #9780, #9802, #9807, #9810, #9836 and two board texts.
- Automatic checks, as run here:
  - The dependency check prints `depcheck: 162 roadmaps, 1083 edges, 0 problem(s)`.
  - The section check prints `0 finding(s)`; it reads DivisorClassesOnSurfacesOverFiniteFieldsPartIII at #8864.
  - `lake env lean` on `Suggested.lean` exits 0 in 7 s, with seven `sorry` warnings (lines 158, 170, 177, 200, 217, 239, 316) and nothing else.
- Signatures and padding:
  - `#check @` was run on all 21 declarations and compared with the README: no lost binder, and the same generality as the README.
  - Padding probe: `rfl`, `simp`, `infer_instance`, `trivial`, `simp_all` and `aesop`, each required to close the goal, close none of the seven theorems.
- Filed text: 7 sections compared; departures: none. The remark ending §4(e) is carried as an earlier repair corrected it; the citations follow renumbered supplier sections.
- Overlap check: read AbelianDualityOnToriPartII, AbelianDualityOnTori, CrystalsAndSyntomicWindowsPartIV, CrystalsAndSyntomicWindowsPartII and CrystalsAndSyntomicWindowsPartIII; the lists on main were empty.
  - Frames, pockets, conditions and the compact frame are owned here; both AbelianDualityOnTori parts cite 1.1.
  - Models, packages and the display matrix are owned by Part IV; unit `p`-bases, *Lifting*, (Cart) and (RV) by Part II; good test rings by Part III.
  - Searching the open heads and main for Euler lifts, dossiers, lift torsors, presheaves on charts, tail sides and Weil complexes found no second owner.

Downstream use: syntomic window comparison 3.7(e), 13 clauses:
- prime `p` → Mathlib `Nat.Prime`;
- `A`, `B` over `Spec G` → AbelianDualityAndLifting §1.1(a), NeronModelsAndHeights §1.1(a);
- dual pair → AbelianDualityAndLifting §1.1(b);
- `U` → AbelianDualityAndLiftingPartII §1.2(c);
- `m` over `GW` → AbelianDualityAndLiftingPartII §3.5(e), CrystalsAndSyntomicWindows §1.1(c);
- `I` → CrystalsAndSyntomicWindowsPartIV §2.3(c);
- `c` → CrystalsAndSyntomicWindowsPartIV §3.4(e);
- condition → 1.1(g);
- Tail → 3.7(a) with 2.2(f), 2.3(a), (c), CrystalsAndSyntomicWindows §1.1(k);
- WinCmp → 3.6(d), 2.3(b), CrystalsAndSyntomicWindows §1.1(f);
- coefficient sequences → CrystalsAndSyntomicWindows §1.1(d), CrystalsAndSyntomicWindowsPartIV §3.4(d);
- `geo ⫽ pⁿ`, `Φ ⫽ pⁿ` → 1.1(h), 0.8(a), SchemeAndStackFoundations §2.28, DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.2;
- `C` before `n, j, d` → 3.7(f).

Not statable at the pins (universal vector extensions, étale Godement cochains), as the docstring says.

Downstream use: local syntomic resolution 2.4(e), 9 clauses:
- Euler lift → 2.2(b);
- strictly henselian → Tau Ceti `TauCeti.IsStrictlyHenselianLocalRing`;
- (Cart) → CrystalsAndSyntomicWindowsPartII §2.4;
- Artin–Schreier → CrystalsAndSyntomicWindows §3.4;
- (RV) → CrystalsAndSyntomicWindowsPartII §3.5(e);
- dual pair → AbelianDualityAndLifting §1.1(b);
- `Q̄`, `M̄`, `liftP`, `d̄`, `θ̄` → 2.3(a), (c) on CrystalsAndSyntomicWindowsPartIV §3.4(e);
- `∇̄`, `bot̄` → 2.3(c);
- `ψ` onto → ReductiveGroupsPartII §RG2.3.11.

Downstream use: `Frame.cup_comp_δ` 0.8(b), 7 clauses, stated and elaborated:
- abelian category → Mathlib;
- frames and their maps → `Frame`, `Frame.Hom`;
- short exactness on `ar`, `geo` → Mathlib `ShortComplex.ShortExact`;
- goodness → `Frame.Good` on Tau Ceti `mapOfHomotopy`;
- cup → `Frame.cup`, `Frame.cupMod`, `fibreδ` on Mathlib `mappingCocone.triangle`;
- `∂` → Mathlib `ShortExact.δ`;
- degrees → the hypotheses `i + 1 = i′`, `i + 2 = j`, `j + 1 = j′`.

Source independence: 13 passages compared with 3 sources (OAI26lib docstrings and structures, OAI26TCD §§1.1, 13.3.1, 13.4 and Definition 13.6, Stacks 014E). Nothing is shared beyond an attributed seven-word report of a library docstring. Largest share: OAI26lib, 8 of 15 locator groups. Contents compared with OAI26lib's folder and file organisation and the proof outline in its `Comparison.lean` docstring: independent. Layer 0 has no counterpart there, and the order of 2.3–3.7 is forced by their *Needs:* lines.

Research link: 3.7(e) is the formal library's replacement (OpenAI 2026, OAI26lib `Comparison.lean` docstring) for the syntomic comparison step of Kato and Trihan (Invent. Math. 153, 2003). That work gives the rank and leading-coefficient formulas over global function fields once one primary part of `Ш` is finite. This rests on README 3.7 and OAI26TCD §1.1 and §13.2.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the publication, personal-mathematics and importance tests here. The comparison, resolution, window, frames and Euler lifts are carried by OAI26lib (github.com/openai/math, not refereed). The field is arithmetic geometry. No cited author or owner matches the pull request's author.

## Not verifiable

- CrystalsAndSyntomicWindows: neither on main nor an open pull request; its citations were checked against its accepted text on the board.
- AbelianDualityAndLiftingPartII: neither on main nor an open pull request; its citations were checked against its design text on the board, because its package text lives on its own board pull request.
- KT03, p. 541: paywalled and recorded as uncertified; cited as OAI26TCD §1.1 cites it, and not opened.

## Source issues

- none

## For the human reviewers

- Licence: `Suggested.lean`'s `Frame` (fields `ar`, `geo`, `Φ`, `res`, `comm`) matches OAI26lib `SelmerComplexes/Frame.lean`'s `Frame` field for field. `EulerLift` follows the fields of `SyntomicCohomology/EulerLift.lean`. Both files are in a repository licensed Apache-2.0 (`lean/LICENSE`).
