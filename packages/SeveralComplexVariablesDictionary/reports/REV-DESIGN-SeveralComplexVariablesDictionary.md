<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/43597#issuecomment-7991958474 -->
Review (claude) of 377cb21

Verdict: needs_changes

**Source independence:** 21 passages compared with 12 sources (the 15 sampled statements and six further passages: the definitions of §1.5, §1.7, §2.2, §3.5, the remark on signs in §3.6 and the route of §4.6's independence), none shared beyond formulas and lists of hypotheses that can be written one way; largest share GS26, 40 of 149 locator mentions; contents compared with GS26 (§§1.1–1.2, 3.1–3.6, 4.1–4.2): independent — the sections of Layer 1 stand in another order than GS26's subsections (half-twists first, quantized contact transformations before the modules), and §§1.4 and 1.5 are drawn from PS04 and KS12.

**Research link:** the definitions are those in which GS26 (Gunningham–Safronov, 2026), Kus24 (Kusakabe, 2024), BV24 (Bera–Verma, 2024), Kim25, SX25 (Savale–Xiao, 2025), KLMM26 and FdBP24 state their main theorems; README Downstream consumers and the sources' introductions as read.

**Scope:** mainstream mathematics — several complex variables and singularity theory; GS26, KLMM26 (Duke Math. J. 175, 2026), Kus24, FdBP24 (Ann. of Math. 199, 200, 2024), BV24 (Invent. Math. 238, 2024), Kim25, SX25 (Duke 174, 2025); venues from the manifest's DOIs, arXiv texts read, publishers' pages not opened.

1. **F01** (P1) The restriction of `Ŵ_X` to the zero section is a proper subalgebra of `D_X((ℏ))`, not `D_X((ℏ))`

   In the third bullet of §1.10 (line 444) the roadmap states "The restriction of `Ŵ_X` to the zero section is `D_X((ℏ))`". An implementer asked to prove this isomorphism would be proving something false, and a consumer who used it would get operators that are not WKB operators.

   How I know. By PS04 (8.3) and (8.5) (PS04 lines 788–808) a section of the WKB sheaf has total symbol `Σ_{j ≤ m} p̃_j(x; u) τ^j` with `u = ξ/τ` and each `p̃_j` holomorphic in `u`; the same holds formally for `Ŵ_X`, by Definition 8.1(iii). Expanding `p̃_j = Σ_a f_{j,a}(x) u^a` near `u = 0` and using `u^a τ^j = ℏ^{a−j} ∂_x^a`, the coefficient of `ℏ^k` is `Σ_{a ≤ k+m} f_{a−k,a}(x) ∂_x^a`: a differential operator of order at most `k + m`. So the germs of `Ŵ_X` along the zero section do embed in `D_X((ℏ))`, but only as the series `Σ_{k ≥ −m} ℏ^k P_k` with `ord P_k ≤ k + m` for some `m` (and with each `p̃_j` convergent in `u`). On `X = ℂ` the element `Σ_{k ≥ 0} ℏ^k ∂_x^{2k}` of `D_ℂ((ℏ))` has total symbol `Σ_k u^{2k} τ^k`, with terms of every positive order `k`, so it is not a formal microdifferential operator at all; and `Σ_k (k!)² ℏ^k ∂_x^k`, of order `0`, has `p̃_0 = Σ (k!)² u^k`, which converges nowhere. The roadmap's sentence is GS26 Example 4.2 as printed (GS26 line 1627); the source's statement is loose (see Source issues).

   Smallest change: replace the bullet by the true statement, for instance "Along the zero section `Ŵ_X` is the subalgebra of `D_X((ℏ))` of the series `Σ_k ℏ^k P_k` with `ord P_k ≤ k + m` for some `m` whose symbols `Σ_a f_{a−j,a}(x) u^a` converge near `u = 0` for every `j`; it contains `D_X[ℏ, ℏ⁻¹]` (PS04 (8.3)–(8.5); compare GS26 Example 4.2)", and add the first instance above as a negative Check. Tested: `Σ ℏ^k ∂_x^{2k}` is excluded (order of `P_k` is `2k > k + m`), `ℏ∂_x` and `x` are included with `m = 0`.

2. **F02** (P2) The order of a simple generator in §1.9 is defined through "the symbol of `u`", which the roadmap does not define

   In §1.9 (lines 412–414) the order of a simple generator is "the eigenvalue `λ ∈ ℂ` with which `θ′` of §1.8 acts on the symbol of `u`". No section defines the symbol of a simple generator, so the definition, and with it "the order of `M` along `Λ`" (one of the filed definitions, and the invariant by which GS26 Remark 3.11 classifies simple modules), cannot be written down from the roadmap.

   How I know. The symbol is a construction of its own in the sources: DS07 Definition 4.3 (DS07 lines 456–480) defines `σ_Λ(u)` as the class, modulo locally constant scalars, of a half-form annihilated by the transport operators `L(P)` of the operators `P` with `P u = 0` (DS07 (4.3)–(4.4)), and GS26 §3.4 (GS26 lines 1369–1393) obtains it from the rank one local system `Hom(μ_Λ^{dR}(M), K^{1/2})`. Neither construction is in §1.8 or §1.9; the word "symbol" occurs in §1.9 only in this sentence and in "principal symbols".

   Smallest change, either of: (a) define the order with what §1.8 already has: for a simple generator `u`, the order is the `λ` with `(θ′ − λ) u ∈ Ê_{Λ/X}(−1) u`, that is `ord_Λ(u) = {λ}` in the notation of §1.8, and state as a fact that it is the degree of homogeneity of the symbol of DS07 Definition 4.3; or (b) define the symbol `σ_Λ(u)` in §1.9 for half-twisted modules as DS07 Definition 4.3 does and keep the sentence. Under (a) the existing bullet is the test: for `P ∈ Ê_X(m)` with symbol nowhere zero on `Λ̃`, `[θ′, P] ≡ m P` modulo lower order, so `P u` has order `λ + m`, as stated. A Check with a computed value would then pin the normalization: for `u` the class of `1` in `E/E·x` on `ℂ`, `x ∂_x u = −u` (the roadmap's own computation in §1.7), and the half-twist shifts this by a constant that the Check should state.

3. **F03** (P2) Holonomic and regular holonomic `D_X`-modules on a complex manifold, and their V-filtration along a submanifold, are used in §§1.4, 1.7 and 1.8 but nothing provides them

   Three statements compare the microlocal notions with `D`-module notions on a complex manifold `X`: the last sentence of §1.4 (lines 237–239) and the second bullet of §1.7 (lines 343–345), "a coherent `D_X`-module is holonomic, respectively regular holonomic, exactly when its formal microlocalization is", and the second bullet of §1.8 (lines 384–388), which relates `gr_Z^k M` for "the V-filtration of a `D_X`-module along `Z`" to `gr_Λ^k M̃`. In each, one side of the statement has no definition, so the statement cannot be stated.

   How I know. §1.1 defines `D_X` on a complex manifold but no characteristic variety, good filtration or regularity. The suppliers named are algebraic or narrower: SpringerResolutionAndCharacteristicCycles §§8.1 and 9.4 work on "a smooth separated finite-type k-scheme" (their opening sentences), and its regular holonomic modules are §9.7, which is not cited; MixedHodgeModulesAndIrregularHodgeTheory §4.2 constructs the rational, increasing filtration `V_α` "along the smooth hypersurface `x = 0`" for modules "with quasi-unipotent monodromy". The filtration that GS26 (5) uses (GS26 lines 1207–1222 and 1280–1292) is along a submanifold `Z` of any codimension, is decreasing, is indexed by `Re ord_Z(u) ≥ k − 1` with complex orders, and is defined for every regular holonomic module; for `Z` a point of `ℂ²` (codimension `2`, so `α = 2`) the supplier's section says nothing. I searched the roadmaps on main for analytic regular holonomic `D`-modules and found only algebraic ones (Springer §9.7, MixedHodgeModulesAndIrregularHodgeTheory's algebraic Riemann–Hilbert statement).

   Smallest change. For the first two statements: say that on a complex manifold this is the definition (a coherent `D_X`-module is holonomic, respectively regular holonomic, when its formal microlocalization is so in the sense of §1.7 — for `n ≥ 1`; `𝒪_X`, with zero microlocalization, is holonomic), and keep as the stated fact the agreement with SpringerResolutionAndCharacteristicCycles §§9.4 and 9.7 for the analytification of an algebraic module. For the third: define in §1.8 the canonical V-filtration `V_Z^k M` of a regular holonomic `D_X`-module along a submanifold (the Euler operator `θ`, the polynomial `b_u`, `V_Z^k M = {u : Re ord_Z(u) ≥ k − 1}`, GS26 §3.2), then state (5); the comparison with MixedHodgeModulesAndIrregularHodgeTheory §4.2 is then a separate sentence restricted to a smooth hypersurface and quasi-unipotent monodromy, with the dictionary between the two indexings. Alternatively drop the bullet of §1.8: nothing else uses it.

**Summary.** The design is careful and almost everything I recomputed is right, but three points must be repaired before it is accepted: one stated fact of §1.10 is false (the restriction of the WKB operators to the zero section is not all of `D_X((ℏ))`), the order of a simple module in §1.9 is defined through an object the roadmap never defines, and three comparison statements of Layer 1 use notions of analytic `D`-modules that no section and no supplier provides. There are nine small corrections and two format notes, none blocking. All fifteen sampled targets were read against their sources at the locators; every locator resolves.

## C01 — The Check of §4.1 on units cites a section that does not give the curve it uses

The third Check of §4.1 (lines 944–947) takes "a curve of critical points of `uf` through `0` (curve selection, ComplexComparisonPartII §C-1.5)". That section states the curve criterion for an inequality `|f| ≤ C|g|` (its parts (a) and (b)); it does not say that a positive-dimensional analytic germ contains a curve, and (b) produces a curve along which the `g_j` are small against `f`, not one inside `{g = 0}`. The Check is true; the route needs another input. One that is already a supplier: DonaldsonThomasTheoryDictionary §0.3 proves that a holomorphic function is locally constant on its reduced critical locus, so `uf = 0` on `Crit(uf)` near `0`, hence `f = 0` and `u df = d(uf) − f du = 0` there, and `Crit(uf) ⊆ Crit(f) = {0}`. The local parametrization of ComplexKahlerGeometry §3.4 would also do. Change the citation on the Check, the `*Needs:*` line and the layer's Dependencies.

## C02 — The last Check of §4.6 cites the definition of the exchange map where it uses its invertibility

"`R¹` analytifies to the sheaf above (ComplexComparisonPartII §C0.5)" (line 1087) uses that `(R¹g_*𝒪)^an → R¹g^an_*𝒪` is an isomorphism for the proper map `g`. §C0.5 defines the map and says that its invertibility for proper morphisms is `properSchemeGagaPushforward`, which is proved in §C1.9. Cite §C1.9 beside §C0.5 on the Check, the `*Needs:*` line and the Dependencies.

## C03 — §1.4 states a fact in terms of §1.7, which needs §1.4

The sentence "a `D_X`-module is holonomic, or regular holonomic, exactly when its formal microlocalization is, in the sense of §1.7" (lines 238–239) uses a later section that itself needs §1.4, and the `*Needs:*` line of §1.4 lists only §1.3. The statement is made again in §1.7, where it belongs; delete it from §1.4 (the definition of the microlocalization stays).

## C04 — Regular holonomic `D`-modules are §9.7 of the supplier, not §§8.1–8.6 and 9.4

Scope and ownership (lines 1145–1147) places "holonomic and regular holonomic `D`-modules" in SpringerResolutionAndCharacteristicCycles §§8.1–8.6 and 9.4. Regular holonomic modules are its §9.7. Add §9.7 there and in the supplier contract (with R03).

## C05 — The planned resolution unit: its place, its self-containment and what it may rest on

Three points on the entry under "From TauCetiRoadmap.ResolutionOfSingularitiesCharacteristicZero" (lines 1258–1264), all for the package to follow. (i) "At the end of Layer 7, next to … §7.8": the last unit of that layer on main is §7.15, so the new unit follows §7.15. (ii) The description says "a resolution … in the sense of §4.6", a section of this roadmap; a unit of the supplier cannot cite its consumer, so the definition in the parenthesis has to be the unit's own text. (iii) ComplexComparisonPartII consumes ResolutionOfSingularitiesCharacteristicZero §§1.3, 6.2 and 6.4 (its §C-1.4) and stands after it in the merge order, so the new unit cannot rest on ComplexComparisonPartII §C-1.1; it can rest on Tau Ceti's `TauCeti.ComplexAnalyticSpace` directly. If the route needs analytic blow-ups or the excellence of `ℂ{x}/I` from a roadmap, the unit belongs in ComplexComparisonPartII instead, with ResolutionOfSingularitiesCharacteristicZero §7.5 as its supplier; say in the plan entry which. I found no roadmap that already states the theorem (SingularHermitianMetricsAndL2Methods §6.3 and ComplexComparisonPartII §C5.4h carry out the same transport for principalization inside their own proofs).

## C06 — The tube form of §4.4 restricts to the open ball a map already taken on the open ball

"`f` restricted to `B_ε ∩ f⁻¹(∂D_δ)` is a smooth locally trivial fibration …, isomorphic to Milnor's form after restriction to the open ball" (lines 1015–1017): by Conventions 8 `B_ε` is open, so there is nothing left to restrict. The theorem (Sea19 Theorem 4.2 and the two paragraphs after it) is that the tube in the closed ball is a bundle with compact fibres, and that its restriction to the open ball is isomorphic to Milnor's fibration. Write `B̄_ε` in the first clause.

## C07 — "All brackets vanish" on the Levi-flat hypersurface is true only of the coordinate frame

In the third Check of §3.7 (lines 901–902), sections of `T^{1,0}X` are `f ∂_{z₁}`, and `[z̄₁ ∂_{z₁}, ∂_{z̄₁}] = −∂_{z₁} ≠ 0`. What gives infinite type is that every bracket of sections of `T^{1,0}X ⊕ T^{0,1}X` is again a section of it, so `H^j = HX` for all `j`. Say that.

## C08 — GS26 Remark 3.1 does not state the growth condition

§1.4 (lines 231–233) cites "GS26 §3.1, Remark 3.1" for the Sato–Kawai–Kashiwara estimate. That remark (GS26 lines 1189–1190) only says that the non-formal sheaf exists and that `Ê_X` is its completion; the estimate is PS04 (5.3) (PS04 lines 490–495), which the roadmap cites next. Attach GS26 Remark 3.1 to the completion statement only.

## C09 — ComplexKahlerGeometry §3.4 does not treat normality

The `*Needs:*` line of §4.6 cites that section for "normal analytic germs". It has reduced analytic subsets, dimension and regular and singular loci, and no normality. §4.6 in fact defines normality itself, by the local ring being an integrally closed domain; drop "normal" from the parenthesis and name Mathlib's `IsIntegrallyClosed` for the stalk.

## N01 — `TauCeti.manifoldLeviForm`

§3.6 reads the Levi form "in a chart" through `TauCeti.leviForm`; the pinned library also has `TauCeti.manifoldLeviForm` (ComplexComparisonPartII §C5.4a names both), which states the same thing on the manifold.

## N02 — A long line

Line 39 of the overview runs past the wrap of its paragraph.

## Questions for the author

- §4.3, independence of the diffeomorphism type for an arbitrary germ, not only an isolated critical point: PP16 §4.1 states it for an isolated critical point, and Sea19 after Theorem 4.2 says that the fibres of the two fibrations are diffeomorphic for a fixed `ε`. Which source gives independence of `ε` and of the chart in the non-isolated case? I could not find it at the two locators.
- §2.5 requires `m ≥ 1` and §2.6 allows `m = n = 0`; is the asymmetry intended? (The equivalence in the third Check of §2.6 survives it: for `m = n = 0` the datum is already holomorphic.)

## Verified sound

**Mechanical checks.** The dependency check reports: the roadmap is not in the merge order yet and is checked as if placed after DonaldsonThomasTheoryDictionary; `depcheck: 93 roadmaps, 394 edges, 0 problem(s)`; no UPWARD or CYCLE line. The section check reports `sections: 0 finding(s)`, with the citations of DonaldsonThomasTheoryDictionary read at the head of the open pull request that adds it. The README has no gap token, no "must provide" line, no machine path and no pull-request number. The three `gap:` prerequisites of the plan (targets 2.1, 2.2, 2.6 and 4.6) are each declared by a `gaps` entry; plan: 4 layers, 31 targets.

**Sources, the seeded sample (15 targets), each read at its locator.**
- 1.4: PS04 (5.1), (5.3) (lines 466–495), invertibility criterion (line 486); GS26 Remarks 3.1, 3.4 (lines 1189, 1205). Supported (C08 for one attribution).
- 1.6: GS26 Definitions 3.12–3.13 (lines 1438–1454), §3.6 (lines 1570–1580, 1605–1609); PS04 Definition 5.2, Lemma 5.3(iii), Theorem 6.1 (lines 535–555, 631–638); DS07 Definition 5.1, Theorem 5.2 (lines 515–544). Supported.
- 1.8: GS26 §3.2, Definition 3.6, (5), Proposition 3.14 (lines 1239–1292, 1462); the filtration `Re ord ≤ α − k`, `α = codim Z/2 + 1` and `k ≤ 0` as stated. Supported.
- 1.9: GS26 Definitions 3.8–3.9 and §3.4 (lines 1362–1393); DS07 Definition 4.1, Remark 4.2, Definition 4.3 (lines 396–480). Supported (R02).
- 1.10: GS26 §4.1, Example 4.2, Remark 4.3 (lines 1613–1653); PS04 Definition 8.1, Lemma 8.5, Theorem 9.1 (lines 765–771, 843, 968). Supported except the bullet of R01.
- 2.6: Kus24 §2, the paragraph after Definition 2.2 (lines 180–189); Definition 3.1 (lines 208–212). Supported.
- 2.8: BV24 §1, (1.1) (lines 25–31). Supported (the source takes `k ≥ 2`).
- 3.1: Dem20 §1.A, (1.1′′), Definition 1.3, (1.4) (lines 347–394). Supported.
- 3.3: MilSVI §1 (irreducibility, line 385) and Theorem 1.25 (line 893). Supported.
- 3.4: Kim25 Lemma 2.2 (line 331); FKW24 Corollary 3.3.19 (lines 1498–1510). Supported.
- 3.5: CJ21 §2 (lines 91–107); Kim25 §2.1 (lines 180–185). Supported.
- 3.6: SX25 §2, (2.1) (lines 97–110). Supported; the sign remark of the roadmap is right (table).
- 3.7: SX25 (2.2) and the lines after it (lines 111–124). Supported.
- 4.1: KLMM26 §1.1 (lines 112–121); PP16 Definitions 2.1–2.2, Proposition 2.10 (lines 218–227, 327). Supported.
- 4.3: Sea19 Theorems 4.1–4.2 and Example 6.1 with the paragraphs after (lines 444–473, 603–632); PP16 §4.1 (lines 1620–1638); FT24 (67) (line 1099). Supported (first question above).
Also read outside the sample: KS12 §2.1, Example 2.1.2, Proposition 2.1.3 with its paracompactness, (2.1.2), (2.1.4) (lines 1612–1694), for §1.5; Sea19 Theorems 3.1–3.2 for §4.2; PP16 Theorem 2.40 and the paragraph after it for §4.6.

**Adversarial table.**

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Conventions 3, 5, 6, 7 | `{ξ, x}`; `∂_x ∘ x`; `[∂_z, z∂_z]`; `ρ(0, 1/2)` | `1`; symbol `xξ + 1`; `∂_z`; `artanh(1/2) = (log 3)/2`, and `TauCeti.hyperbolicDist` is `artanh` of the pseudo-hyperbolic expression | true | none |
| 1.1 adjoint | `(x∂_x)*`, twice; `[∂_x, x²]`; translation `T` | `−x∂_x − 1`, then `x∂_x`; `2x = {ξ, x²}`, order `0 = 1 + 0 − 1`; `[T, x] = T` | true | none |
| 1.2 | `n = 0, 1, 2`; `K_{Λ̃}` of a conormal | empty; `P*ℂ ≅ ℂ`; `(dy − p dx) ∧ dx ∧ dp = dy∧dx∧dp`; `K_{Λ̃\|X} = π*(K_Z ⊗ K_X⁻¹)^{⊗2}` from `K_{N*} = π*(K_Z ⊗ det N)` | true | none |
| 1.4 growth | `Σ (j!)² ξ^{−j}`; `Σ ξ^{−j}/j!` | `(j!)² R^{−j} ≤ C^{j+1} j!` fails; `r^{−j}/j! ≤ C^{j+1} j!` with `C = max(1, 1/r)` | true | C08 |
| 1.6 | conjugation by invertible `Q ∈ Ê(0)` | graded map is the identity, the algebra map is not | true | none |
| 1.7 | `E/E·x`; `E/E(x∂_x − λ)`; `Ê_X`, `n = 1` | `I_Λ ∋ b(x) x∂_x + Q`, `x∂_x u = −u`; `σ₁ = xξ` vanishes on `x = 0`; support of dimension `1 ≠ 0` | true | R03 for the `D`-module bullet |
| 1.8 | `Λ = P*_0 ℂⁿ`; `n = 1` | weight `n` of `dξ ⊗ dx⁻¹`; Euler eigenvalue `1/2` on `(dξ)^{1/2}`; `θ′` unique modulo `Ê_{Λ/X}(−1)` since `Ê_{Λ/X}(0) = Ê_{Λ/X}` | true | R03 for bullet 2 |
| 1.9 | `E/E·x²` | `D/Dx² ≅ (D/Dx)²` (the classes of `δ′`-type and `δ`-type generators), rank `2` | true | R02 |
| 1.10 | `[ℏ∂_x, x]`; `ℏ*`; `Σ ℏ^k ∂_x^{2k}` | `ℏ`; `−ℏ`; symbol `Σ u^{2k} τ^k` of unbounded order | bullet 3 false | R01 |
| 2.1, 2.2 | half-plane `∂_z`; `ℂ`; bounded domain | real flow `z + t` stays, `z − is` leaves; complete fields `(az + b)∂_z`; orbits bounded entire, so `V = 0` | true | none |
| 2.5 | disc, `K = D̄(0, 1/2)`; `Y = ∅`; dimension `0` | `sup_K \|z − c\| ≥ 1/2`; vacuous with `K ≠ ∅`; constant on connected `K` | true | none |
| 2.6 | `Y → pt` both ways; `m = n = 0`; `Y = ∅` | entire approximants restrict; nearest-point retraction onto `K + B̄_η` gives a continuous map holomorphic near `K`; datum already holomorphic; vacuous on both sides | true | none |
| 2.7, 2.8 | shift; `n/(n+1)`; union of `Fₙ⁻¹(B(0, r))` | `Fₙ = G_{n−1} ∘ f₁`; `∏ = 1/(N+1)`; `‖F_{n+k}(z)‖ ≤ B^k r`, so the sets increase and exhaust the basin | true | none |
| 3.1 | disc; `ℂ`; bidisc; two points | `ρ ≤ d_Δ ≤ ρ`; `ρ(0, 1/R) → 0`; `φ(ζ) = (b/a)ζ`, `\|b\| ≤ \|a\|`; `∞` | true | none |
| 3.2, 3.3 | linearization `h = (id + ds ∘ s)/2`; punctured disc; isotropy | `h ∘ s = ds ∘ h`, `dh = id`; only `z ↦ −z`, no fixed point; `dim U(2) = 4 ≠ 2` | true | none |
| 3.4 | `D_{n,n}`; `𝔹²`; dimension `0` | `(W − W*)/2i = (1 − Z*)⁻¹(1 − Z*Z)(1 − Z)⁻¹`; cones in `ℝ²` without lines are sectors `< π`; `{0}` is a cone without lines | true | none |
| 3.5 | polydisc; ball; `ℂ⁰` | `\|1 + āⱼzⱼ\|/2 = 1` iff `zⱼ = aⱼ`; `⟨z, p⟩ = 1` iff `z = p`; `∂D = ∅`, `∂A = {0}` | true | none |
| 3.6 sign | `ρ = Re z₂ + \|z₁\|²`, `L = ∂_{z₁} − 2z̄₁∂_{z₂}` | `∂ρ(L) = 0`; `[L, L̄] = 2(∂_{z₂} − ∂_{z̄₂})`; `∂ρ([L, L̄]) = 1 = ρ_{11̄}`; in general `∂ρ([L, L̄]) = −d∂ρ(L, L̄) = ∂∂̄ρ(L, L̄)` | true, sign `+` | none |
| 3.7 | `Re z₂ + \|z₁\|^{2k}`; Levi-flat; `n = 1` | `[L, L̄] = 2k²\|z₁\|^{2(k−1)}(∂_{z₂} − ∂_{z̄₂})`, first nonzero at length `2 + 2(k−1) = 2k`; `[z̄₁∂_{z₁}, ∂_{z̄₁}] = −∂_{z₁}` | type true | C07 |
| 4.1 | `z^k`, `n = 0`; `z₀²`, `n ≥ 1`; unit multiple | reduced only for `k = 1`; critical locus a hyperplane; `Crit(uf) ⊆ {uf = 0}` then `u df = 0` | true | C01 |
| 4.2 | cusp; `A₁` | `r⁶ + r⁴ = ε²`; `\|a\| = \|b\| = 1/√2`, `a ⊥ b` | true | none |
| 4.3 | regular point; `z^k`; `Σ zᵢ²`, `n = 0, 1` | ball, `χ = 1`; `k` points; `2` points, `χ = 2`; annulus, `χ = 0` | true | question |
| 4.6 | cone over a cubic | `H¹(E, 𝒪(k)) = 0` for `k ≥ 1`, degree `3k > 0`; `p_g = 1` | true | C02, C09 |

**Library names opened at the pins.** Tau Ceti: `holomorphicStructureSheaf` (Geometry/Manifold/Complex/StructureSheaf/Basic.lean), `ComplexAnalyticSpace` (Geometry/ComplexAnalyticSpace/Basic.lean) and `ofManifold` (…/Manifold.lean), `IsCompleteVectorField` (Geometry/Manifold/Flow/Complete.lean; its definition is that the flow domain is everything), `lieExp` (Geometry/Lie/Exponential/Basic.lean, for a real Lie group, Hausdorff), `IsPolynomiallyConvex` (Analysis/Complex/PolynomialHull/Basic.lean), `hyperbolicDist` and `hyperbolicDist_map_le` (Analysis/Complex/Conformal/Hyperbolic/Distance.lean; a total function on `ℂ`, meaningful on the disc), `leviForm` (Analysis/Complex/LeviForm/Basic.lean), `eulerChar` for a space with `FiniteCWType` (AlgebraicTopology/Cellular/EulerCharacteristic/FiniteCWType.lean). Mathlib: `VectorField.mlieBracket`, `Manifold.IsSubmersion`, `IsMIntegralCurve`, `Complex.eqOn_of_isPreconnected_of_isMaxOn_norm`, `Differentiable.apply_eq_apply_of_bounded`, `CategoryTheory.Pseudofunctor.IsStack`, `ConvexCone`, `ContinuousMap.compactOpen`, `Bundle.Trivialization`. All exist under the names the README uses.

**Supplier citations resolved** (on main unless said): ComplexManifolds §§1.1, 7.1, 7.3, 7.5 and Milestone 2; ComplexKahlerGeometry §§1.2, 1.3, 3.4, 4.1; ComplexComparisonPartII §§C-1.1, C-1.3, C-1.5, C0.1, C0.5 and Layers C-1, C0; ResolutionOfSingularitiesCharacteristicZero Layer 7, §§7.5, 7.8; WrappedFukayaCategoriesDictionary §10.3 (complex contact manifolds of dimension `2n − 1`, symplectization `(TV/H)^∨ ∖ 0`, the `P*X` Check, as used); DonaldsonThomasTheoryDictionary §0.3 (at the head of the open pull request that adds it: the Milnor fibre with independence of the homotopy type, as used); SpringerResolutionAndCharacteristicCycles §§8.1, 9.4; MixedHodgeModulesAndIrregularHodgeTheory §4.2; SchemeAndStackFoundations §5.4 (`ℙ(E) = Proj Sym E^∨`, so `ℙ(Ω¹) = Proj Sym T_X`, as the Check says); RealAnalyticGeometry §3.1 (Oka–Weil for `O(X)`-convex compacts); BallQuotientsAndComplexHyperbolicLattices §2.1 (Cartan's uniqueness theorem and the biholomorphisms of the ball); ContactGeometry §1.2; AlgebraicTopology §7.1; JetSchemesAndArcSpaces §7.4 (rational singularities, under its "Canonical and rational singularities"); Completed/ConformalMapping §2.1. Each states what is used, except as C01, C02, C04, C09 and R03 say.

**Planned additions.** Holomorphic vector fields and submersions (ComplexComparisonPartII Layer C-1): general, the layer exists, nothing on main or in an open roadmap states it (holomorphic vector fields occur only in particular constructions of ComplexManifolds, ComplexKahlerGeometry and ComplexCurveModuli), listed under its supplier. Coherence of higher direct images (Layer C0): general, not stated on main (ComplexComparisonPartII has Remmert's theorem in §C4.1 and proper GAGA in §C1.9, not Grauert's theorem), listed. Resolution of analytic germs: general, not stated elsewhere, listed; see C05. Recomputed Checks of the first: `[z∂_z, z²∂_z] = z²∂_z`; `(2x∂_x + 3y∂_y)(y² − x³) = 6(y² − x³)`.

**Duplication and ownership.** By object, on main and at the open heads: Kobayashi pseudodistance (used, not defined, in BallQuotientsAndComplexHyperbolicLattices and EntireCurvesAndGeneralTypePartIV), Shilov boundary (only the non-archimedean one of the adic-space roadmaps; BanachAlgebras has Šilov's idempotent theorem only), Oka manifolds, sprays, density property, tube type, Kohn type, Milnor fibration, embedded topological type, basins: no other owner. Microdifferential operators: SheafConvolutionOnAbelianVarieties asks SpringerResolutionAndCharacteristicCycles for microdifferential operators on `T*X` of a smooth complex variety (an inherited gap of that roadmap); this roadmap's §§1.3–1.4 are the analytic objects and do not take that ownership, but the port should let that roadmap know.

Overlap check: read SteinFunctionAlgebras, WrappedFukayaCategoriesDictionary, ContactGeometry, SymplecticContactAndFloerTopologyDictionary, BallQuotientsAndComplexHyperbolicLattices, ComplexComparisonPartII, MixedHodgeModulesAndIrregularHodgeTheory; shared objects: complex contact manifolds and `P*X` — owner WrappedFukayaCategoriesDictionary §10.3, cited; the ball and Cartan's theorem — owner BallQuotientsAndComplexHyperbolicLattices, cited; Stein manifolds and Oka–Weil — owners SteinFunctionAlgebras and RealAnalyticGeometry, cited; nothing owned twice.

**Completeness and organisation.** Every section has a `*Needs:*` line and every layer its Dependencies; the four layers are named by their mathematics; the layer order is free (the layers are independent but for §4.2 using §3.6) and inside Layer 1 the order is forced by the needs lines.

Downstream use: a simple `Ê_Y`-module of order `λ` along a Legendrian (GS26 Theorem 3.16 and Remark 3.11), 7 clauses: complex contact manifold → WrappedFukayaCategoriesDictionary §10.3; Legendrian `Λ` → §1.2; the algebroid `Ê_Y` → §§1.5–1.6; coherent module → §1.5 and ComplexComparisonPartII §C0.1; regular along `Λ` → §1.9; `μ^{dR}` of rank one → §1.8; order → §1.9, no provider for the symbol (R02).
Downstream use: a holomorphic submersion with the fibred density property and its Oka property (Kus24 Theorem 4.2), 6 clauses: reduced complex spaces → Tau Ceti `TauCeti.ComplexAnalyticSpace`; submersion, vertical fields and their topology → the planned section of ComplexComparisonPartII Layer C-1; `ℂ`-complete → §2.1; density → §2.2; Oka property → §2.6; Oka manifold → §2.5.
Downstream use: the geometric genus of a normal surface singularity (KLMM26 §2.2.1), 5 clauses: normal germ → §4.6 with Mathlib's integral closedness (C09); resolution → §4.6 and the planned resolution unit; `R¹π_*` → ComplexComparisonPartII §C0.1 and Mathlib's derived functors; finiteness → the planned Grauert section; independence → §4.6's target.

Source independence: 21 passages compared with 12 sources (the 15 sampled statements and six further passages: the definitions of §1.5, §1.7, §2.2, §3.5, the remark on signs in §3.6 and the route of §4.6's independence), none shared beyond formulas and lists of hypotheses that can be written one way; largest share GS26, 40 of 149 locator mentions; contents compared with GS26 (§§1.1–1.2, 3.1–3.6, 4.1–4.2): independent — the sections of Layer 1 stand in another order than GS26's subsections (half-twists first, quantized contact transformations before the modules), and §§1.4 and 1.5 are drawn from PS04 and KS12.

Research link: the definitions are those in which GS26 (Gunningham–Safronov, 2026), Kus24 (Kusakabe, 2024), BV24 (Bera–Verma, 2024), Kim25, SX25 (Savale–Xiao, 2025), KLMM26 and FdBP24 state their main theorems; README Downstream consumers and the sources' introductions as read.

Scope: mainstream mathematics — several complex variables and singularity theory; GS26, KLMM26 (Duke Math. J. 175, 2026), Kus24, FdBP24 (Ann. of Math. 199, 200, 2024), BV24 (Invent. Math. 238, 2024), Kim25, SX25 (Duke 174, 2025); venues from the manifest's DOIs, arXiv texts read, publishers' pages not opened.

Filed text: 29 sections compared (the 29 filed definitions, with the rules and the "Builds on" list); departures: none. The filed citations that name a supplier lacking the notion follow the notion to where it is: the holomorphic symplectization to WrappedFukayaCategoriesDictionary §10.3 (ContactGeometry §4.1 is real), the Shilov boundary to §3.5 here (BanachAlgebras has no Shilov boundary), the Milnor fibre to DonaldsonThomasTheoryDictionary §0.3 (cited: that section gives independence of the homotopy type; §4.3 adds the diffeomorphism type and finite CW type). The filed sentence that the Shilov boundary "lies in `∂D`" is false for `D = {0} ⊆ ℂ⁰` (`∂D = ∅`, `∂A = {0}`); the design carries it with `n ≥ 1`, which I confirm is right and count as no departure. The bullet of R01 and the second bullet of §1.8 are additions beyond the filed text.

## Not verifiable

- BG77 and GR84 are recorded as uncertified and were not read; nothing in a finding rests on them.
- The Remark of EntireCurvesAndGeneralType §1.2, named under Downstream consumers: that roadmap is a package on the board with no README yet; I could read only the citation of the Remark in EntireCurvesAndGeneralTypePartIV. It is a consumer, not a supplier.
- Not in the sample and not read at their locators: FL11, FK22, AAF16, CNPP06, SY25, FdBP24; PP16 Definitions 2.19, 2.32, 3.23, 3.31–3.32, Propositions 3.12, 5.11; Kus24 Definition 1.1.
- Venues were not opened at the publishers' pages (Scope line).
- This lane does not elaborate Lean; a design has no Lean file.

## Source issues

- **Error** in GS26 at Example 4.2, printed page 36: the source says the restriction of the formal WKB operators to the zero section is isomorphic to `D_X((ℏ))`; it should be the subalgebra of series `Σ ℏ^k P_k` with `ord P_k ≤ k + m` and convergent symbols; affects a stated result.
- **Misprint** in SX25 at (2.1), printed page 3: the source says the Levi form `∂∂̄ρ(U, V̄)` equals `−∂ρ([U, V̄])`; it should be `+∂ρ([U, V̄])`, as `ρ = Re z₂ + |z₁|²` shows; affects nothing.
- **Misprint** in Dem20 at (1.1′), printed page 7: the source says the length of a chain indexed from `0` to `k` is the sum of the distances from index `1`; it should start at index `0`; affects nothing.
- **Misprint** in Sea19 at Theorem 4.2, printed page 13: the source says the tube is cut out in the open ball and then calls its fibres compact; it should be the closed ball; affects nothing.

## For the human reviewers

- none

<!-- tauceti-roadmap-review {"agent": "claude", "head": "377cb2186418b412d78d9f458e0a5030a7de94e2", "job": "REV-DESIGN-SeveralComplexVariablesDictionary", "model": "fable", "supplier_gaps": "add", "worker": "chris-x27"} -->
