<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/43597#issuecomment-8000451286 -->
Review (claude) of be8c5d9

Verdict: needs_changes

**Source independence:** 22 passages compared with 16 sources (the 15 sampled statements and the definitions of §1.7, the symbol bullet of §1.9, the zero-section bullet of §1.10, the two planned Layer C0 units, the Shilov Check of §3.5 and the tube form of §4.4), none shared beyond formulas and lists of hypotheses that can be written one way; largest share GS26, 39 of 147 locator mentions; contents compared with GS26 (§§3.1–3.6, 4.1–4.2): independent — Layer 1 runs half-twists, `P*X`, formal operators, then PS04's growth condition and KS12's algebroids, then quantized contact transformations before the modules, which is not the order of GS26's subsections.

**Research link:** the definitions are those in which GS26 (Gunningham–Safronov, 2026), Kus24 (Kusakabe, 2024), BV24 (Bera–Verma, 2024), Kim25 (Kim, 2025), SX25 (Savale–Xiao, 2025), KLMM26 and FdBP24 state their main theorems; README Downstream consumers and the sources' introductions as read.

**Scope:** mainstream mathematics — several complex variables and singularity theory; GS26, KLMM26 (Duke Math. J. 175, 2026), Kus24, FdBP24 (Ann. of Math. 199, 200, 2024), BV24 (Invent. Math. 238, 2024), Kim25, SX25 (Duke 174, 2025); venues from the manifest's DOIs and the texts read, publishers' pages not opened.

1. **F01** (P2) "Coherent module" over the sheaves of operators is cited to a section that defines coherence only for modules over the structure sheaf of a complex analytic space

   Holonomic, regular holonomic, regular-along-`Λ` and simple modules (§§1.7–1.9), and the microlocalization of §1.4, are all defined on a "coherent" module over `Ê_X`, `E_X` or `D_X`, with lattices that are "coherent" submodules over `Ê_X(0)` or `Ê_{Λ/X}`. The only provider named is "ComplexComparisonPartII §C0.1 (coherent modules over sheaves of rings)", on the needs line of §1.7 (line 377), in the Dependencies of Layer 1 and in the supplier contract. An implementer who opens that section finds nothing to write these definitions with, and cannot tell which of two notions is meant.

   How I know. ComplexComparisonPartII §C0.1 on main defines `CoherentAnalyticModule T` as "the full subcategory of Mathlib's `SheafOfModules` over `O_T` on finitely presented objects" for a complex analytic space `T`, and says the finite-presentation form "represents coherent modules when the structure sheaf is coherent". `Ê_X` is a sheaf of noncommutative rings on `P*X`, not the structure sheaf of a complex analytic space, and neither `Ê_X(0)` nor `Ê_{Λ/X}` is. No section of this roadmap defines coherence over a sheaf of rings, and no section states that `Ê_X`, `E_X`, their order-zero subrings or `D_X` are coherent sheaves of rings (I searched the README and the plan for "coherent" and "Noetherian": the word is used, never defined). The two readings, "locally finitely presented" and "locally finitely generated with finitely generated relations for every local map from a finitely presented module", agree only once that coherence theorem is available; for a *submodule* `M₀ ⊆ M` (the lattices of §§1.7 and 1.9) the difference is exactly whether a finitely generated submodule is automatically coherent. The Checks depend on it: "`E/E·x` is regular holonomic with `M₀ = E(0)·u`" needs `E/E·x` and `E(0)·u ≅ E(0)/E(0)x` coherent, which is immediate under the first reading and needs the coherence of `E` and `E(0)` under the second. (I checked `E(0) ∩ E·x = E(0)·x`: `σ_m(Px) = σ_m(P)·x`, so `Px` has the order of `P`.)

   Smallest change. State the notion once, where it is first used (§1.3, or a Conventions item): a module over a sheaf of rings `𝒜` is coherent when it is locally finitely generated and every locally defined map to it from a finitely presented `𝒜`-module has locally finitely generated kernel (KS12 §1.1, printed pp. 12–13, already in the manifest), on Mathlib's `SheafOfModules` over the sheaf of rings with its `IsFiniteType` and `IsFinitePresentation`; and add, as a fact with its source, that `Ê_X`, `E_X`, `Ê_X(0)`, `E_X(0)` and `D_X` are coherent (Noetherian) sheaves of rings, so that finitely presented modules and finitely generated submodules of coherent modules are coherent. Keep ComplexComparisonPartII §C0.1 on the needs lines for what it does provide (the `𝒪`-module case, used in §4.6). Tested on the instance above: with this, `E/E·x`, the cokernel of right multiplication by `x`, is coherent, and so is `M₀ = E(0)·u`.

**Summary.** All fourteen remarks of the first review are repaired, and the repaired passages survive recomputation: the zero-section description of the WKB operators, the order `1/2` of the delta module, the microlocal definition of holonomic `D_X`-modules and the `eˣ` Check are all right. One point still has to be settled before the design is accepted: Layer 1 defines its module classes on "coherent" modules over `Ê_X`, `E_X`, `Ê_X(0)`, `Ê_{Λ/X}` and `D_X`, and the section it cites for coherence treats only modules over the structure sheaf of a complex analytic space, so the central carrier of §§1.4 and 1.7–1.9 has no definition. There are five small corrections and one format note, none blocking.

## C01 — The route for the independence of the geometric genus starts from a step nothing provides

In §4.6 (lines 1126–1130) the independence of `p_g` from the resolution is argued by "two resolutions are dominated by a third" and then PP16 Proposition 3.12. The second step has its locator; the first has neither a source nor a provider, and the planned unit on germs does not give it: the closure of the graph of `Ṽ₁ ⇢ Ṽ₂` is singular along a compact set over `x`, not at a point. A route that the suppliers do support: normalize the graph closure (ComplexComparisonPartII §C0.6 constructs the finite analytic normalization), observe that a normal surface has isolated singular points, and resolve those germs with the planned unit. Say which route is meant and list its input on the needs line, or give a source for the domination.

## C02 — The comparison with algebraic holonomic modules in §1.7 is argued through an analytic characteristic variety that the roadmap does not define

The second bullet of §1.7 (lines 349–352) says that "by GS26 Remark 3.4 the condition on the microlocalization is the classical one, that the characteristic variety have dimension at most `dim Y`, and the characteristic variety of the analytification is the analytification of that of SpringerResolutionAndCharacteristicCycles §8.5". GS26 Remark 3.4 (GS26 line 1205) says only that a `D_X`-module is (regular) holonomic exactly when its microlocalization is; it does not describe the classical condition, and no section here defines a characteristic variety of a `D_X`-module on a complex manifold. The statement itself is true. What the route needs can be said with the objects the roadmap has: the support of `Ê_{Y^an} ⊗ M^an` is the image in `P*Y^an` of the analytification of `Ch(M)` minus the zero section, and a characteristic variety of dimension `dim Y` is Lagrangian off the zero section (involutivity; the supplier's §9.3 gives only the dimension bound), which is what makes that support a Legendrian subvariety in the sense of §1.2. Reword the route in those terms and name a source for the involutivity.

## C03 — The algebraic differential operators belong to ComplexComparisonPartII §C5.1, from which the cited section takes them

§1.1 (lines 126–128, 141–144) and Scope and ownership (lines 1188–1189, 1202–1203) name SpringerResolutionAndCharacteristicCycles §8.1 for the algebraic `D_Y`. That section is "Coherent modules over the supplied differential-operator sheaf" and opens "Use the order-filtered sheaf `D_Y` of ordinary algebraic differential operators of ComplexComparisonPartII C5.1"; ComplexComparisonPartII's own ownership table calls §C5.1 "the single owner" of the order predicate, its commutator and composition laws, and "their analytic comparison" (`DifferentialOperatorAnalytification`). The inductive commutator definition of `D_X(m)` in §1.1 is that predicate for the sections of `𝒪_X`, and the fourth bullet of §1.1 is an instance of that analytic comparison. Add ComplexComparisonPartII §C5.1 to the needs line of §1.1 and to the supplier contract (the filed citation of §8.1 stays beside it), and correct the two ownership sentences.

## C04 — The locators of §4.3 give the independence of the Milnor fibre from `ε` and the chart only for an isolated critical point

§4.3 (lines 1043–1045) states the independence of the diffeomorphism type from `ε`, `δ` and the chart for every germ, citing "Sea19 §4, after Theorem 4.2; PP16 §4.1". PP16 §4.1 (PP16 lines 1620–1638) assumes an isolated critical point; the paragraph after Sea19 Theorem 4.2 (Sea19 lines 464–473) says, for a fixed `ε`, that the fibres of the two fibrations are diffeomorphic. Neither gives independence of `ε` or of the chart when the critical point is not isolated. The first review asked this as a question and the text is unchanged. Add a source that states it for a general germ, or say at which generality each locator applies.

## C05 — The definition of irreducibility is not next to MilSVI Theorem 1.25

§3.3 cites "MilSVI §1, Theorem 1.25 and the discussion before it" for irreducibility. The definition (a hermitian symmetric space that is not a product of two of lower dimension) stands in the paragraph before Example 1.2 (MilSVI line 385, printed p. 9); Theorem 1.25 (printed p. 20) is the classification. Cite the two separately.

## N01 — Three Checks repeat a bullet of their own section

The last Check of §2.7, the third Check of §3.1 and the third Check of §3.5 restate, in the same words, a fact listed just above them, so they test nothing further; a computed instance would (for §2.7, the shift on `fₙ(z) = z/(n+1)`).

## Questions for the author

- §2.5 asks for `m ≥ 1` and §2.6 allows `m = n = 0` (asked in the first review, still open). The third Check of §2.6 survives either way; is the asymmetry meant?
- The repair's report says that GS26 (5), with `θ′` normalized as in §1.9, is off by `codim Z` on the delta module. I did not recompute this, and nothing in the README now uses (5); if a later revision restores that comparison, the normalization should be settled first.

## Verified sound

**Earlier findings, one by one.**

| earlier remark | repaired passage (quoted) | status |
|---|---|---|
| F01, `Ŵ_X` on the zero section | §1.10: "embeds the restriction of `Ŵ_X` to the zero section … in `D_X((ℏ))` … as a subalgebra that contains `D_X[ℏ, ℏ⁻¹]` and, for `n ≥ 1`, is strictly smaller" with the series `Σ_{k ≥ −m} ℏ^k P_k`, `ord P_k ≤ k + m`, and a negative Check | repaired |
| F02, order of a simple generator | §1.9: "the order `ord_Λ(u)` of §1.8 is a single number `λ ∈ ℂ`, that is `(θ′ − λ) u ∈ Ê_{Λ/X}(−1) u`", the bullet defining the transport operator and the symbol, and the Check computing `1/2` | repaired |
| F03, analytic `D`-module notions | §1.7: "a coherent `D_X`-module `M` is called holonomic, respectively regular holonomic, when its formal microlocalization … is"; the comparison kept for holonomicity only; the bullet of §1.8 on V-filtrations is gone | repaired (C02 on the route of the comparison; R01 on "coherent") |
| C01 | §4.1: "`uf` is constant on each irreducible component of its reduced critical locus (DonaldsonThomasTheoryDictionary §0.3)" | repaired |
| C02 | §4.6: "the exchange map of ComplexComparisonPartII §C0.5, an isomorphism for proper maps by ComplexComparisonPartII §C1.9" | repaired |
| C03 | §1.4 ends with the definition of the microlocalization; the sentence on holonomic modules is gone | repaired |
| C04 | Scope: "SpringerResolutionAndCharacteristicCycles §§8.1–8.6, 9.4 and 9.7"; the contract lists §§8.1, 8.5, 9.4, 9.7 | repaired |
| C05 | the germ-resolution unit is planned for ComplexComparisonPartII Layer C0 and states its own notion of resolution; ResolutionOfSingularitiesCharacteristicZero is cited by §7.5 | repaired |
| C06 | §4.4: "`f` restricted to `B̄_ε ∩ f⁻¹(∂D_δ)` … with compact fibres" | repaired |
| C07 | §3.7: "the frame `∂/∂z₁, ∂/∂z̄₁` of `HX ⊗ ℂ` has vanishing brackets … Not every bracket vanishes" | repaired |
| C08 | §1.4: the growth condition cites "PS04 §5, (5.3)"; GS26 Remark 3.1 stands on the completion only | repaired |
| C09 | §4.6: "Mathlib `IsIntegrallyClosed` with `IsDomain`"; the needs line says "analytic germs, singular loci" | repaired |
| N01 | §3.6: "`TauCeti.manifoldLeviForm` of `ρ` at `x`, which is `TauCeti.leviForm` of `ρ` read in a holomorphic chart" | repaired |
| N02 | the overview paragraph is rewrapped | repaired |

The repaired patterns were looked for elsewhere: no other sentence identifies a sheaf of operators with a larger one; "symbol" is now defined before every use in §§1.8–1.10; C03 above is the one further place where a supplier is cited for an object it takes from another.

**Mechanical checks.** The dependency check reports that the roadmap is not in the merge order yet and is checked as if placed after DonaldsonThomasTheoryDictionary, then `depcheck: 96 roadmaps, 418 edges, 0 problem(s)`; no UPWARD or CYCLE line. The section check reads the citations of DonaldsonThomasTheoryDictionary at the head of the open pull request that adds it and reports `sections: 0 finding(s)`. The README has no gap token, no "must provide" line, no machine path, no pull-request number and no TeX delimiter. The plan's three `gaps` entries are each the prerequisite of the targets that use them (2.1, 2.2, 2.6; 4.6). This lane does not elaborate Lean, and a design has no Lean file.

**Sources, the seeded sample (15 targets), each read at its locator.**
- 1.1: GS26 §3.3 and Remark 3.7 (lines 1293–1313: the adjoint, the half-twist, `ξ* = −ξ`, independence of the square root); KS12 Example 2.1.2 (lines 1648–1654). Supported.
- 1.6: GS26 Definitions 3.12–3.13 (lines 1438–1454), §3.6 (lines 1570–1580, 1605–1609); PS04 (5.4), Definition 5.2, Lemma 5.3(iii), Theorem 6.1 (lines 502–555, 631–638); DS07 §5, Definition 5.1, Theorem 5.2 (lines 486–544). Supported.
- 1.8: GS26 §3.2 and Definition 3.6 (lines 1239–1277: the filtration `Ê_{Λ/X}(m)`, `K_{Λ̃|X}`, the embedding, `θ′`, `b_u`, `V_Λ^k`), §3.4 (line 1365), Proposition 3.14, §3.6 (lines 1583–1595). Supported.
- 1.9: GS26 Definitions 3.8–3.9 and the three properties after them (lines 1362–1393); DS07 Definition 4.1, Remark 4.2, the transport operator and (4.3)–(4.5), Definition 4.3 (lines 390–485), with `σ′_{m−1}(P) = p_{m−1} − ½ Σ ∂_{xᵢ}∂_{ξᵢ} p_m` at line 394. Supported.
- 2.1: FK22 §1 (line 126, completeness in complex time); Kus24 §1 (lines 80–82). Supported.
- 2.3: FL11 Definition 5.1 (lines 459–463); Kus24 §1 before Definition 1.1 (lines 38–45). Supported.
- 2.5: Kus24 Definition 1.1 (lines 63–65); FL11, the convex approximation property and Definition 3.4 (lines 202, 297). Supported.
- 3.2: MilSVI §1, "Example: Bounded symmetric domains" (lines 412–416); Kim25 §2.1 (lines 164–185). Supported.
- 3.4: Kim25 Lemma 2.2 (line 331); FKW24 Corollary 3.3.19 (lines 1498–1510). Supported.
- 3.6: SX25 §2, (2.1) (lines 97–110), and (2.2) (lines 111–124) for §3.7; the source's `HX^{j+1} = HX + [HX^j, HX]` and the roadmap's `H^{j+1} = H^j + [H^j, HX]` agree by induction on `H^{j−1} ⊆ H^j`. Supported.
- 4.1: KLMM26 §1.1 (lines 112–121); PP16 Definitions 2.1–2.2, Proposition 2.10 (lines 218–227, 327). Supported.
- 4.2: PP16 Definition 3.23 and the paragraph after it (lines 1116–1128), Proposition 5.11 (lines 2629–2635), §6.1 (lines 2824–2828); Sea19 Theorems 3.1–3.2 (lines 405–438); KLMM26 §2.2.1 (lines 576–582); CNPP06 §1 (lines 25–39). Supported.
- 4.3: Sea19 after Theorem 4.2 and after Example 6.1 (lines 464–473, 610–632); PP16 §4.1 (lines 1620–1638). Supported for an isolated critical point; C04 for the rest.
- 4.4: Sea19 Theorems 4.1–4.2 (lines 444–466); KLMM26 §1.1, (1) (lines 118–125). Supported.
- 4.6: PP16 Definition 2.19, Theorem 2.20, Definition 2.32, Theorem 2.40 and the paragraph after it, Proposition 3.12, Definitions 3.31–3.32 and the lines after (lines 399–424, 585–590, 696–718, 939–944, 1356–1380); KLMM26 §2.2.1 (lines 586–590); SY25 Theorem 0.1 (lines 65–72). Supported; C01 on one step of a route.
Also read for the repaired passages: PS04 Definition 8.1, (8.2)–(8.5), Lemma 8.5 (lines 765–808, 843); GS26 Example 4.2 and Remark 4.3 (lines 1627–1633).

**Adversarial table** (the repaired or added passages, the sampled targets, the facts of the overview, the planned additions).

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| §1.10 zero-section embedding | `f(x) u^a τ^j`; `x`, `ℏ∂_x`, `∂_x`; `n = 0` | `u^a τ^j = ξ^a τ^{j−abs(a)} = ℏ^{abs(a)−j} ∂_x^a`; coefficient of `ℏ^k` has `abs(a) = k + j ≤ k + m`, and `k ≥ −m`; `m = 0, 0, 1`; both sides `ℂ((ℏ))` | true | none |
| §1.10 negative Check | `Σ ℏ^k ∂_x^{2k}`; `Σ (k!)² ℏ^k ∂_x^k` | symbol `Σ u^{2k} τ^k`, unbounded order; `p̃_0 = Σ (k!)² u^k`, radius `0`, with `ord P_k = k ≤ k + 0` | both excluded, for different reasons | none |
| §1.10 Check 1 | embedding `(x, p, t) ↦ [dt − p]` | `(ξ, τ) = (−p, 1)`, symbol of `ℏ∂_x` is `ξ/τ = −p`; GS26's `(x, t, pτ, −τ)` gives the same line | true | none |
| §1.9 order, `E/E·x` | `∂_x x`; `θ′ = −x∂_x − ½`; `∂_x u`; lift `−x∂_x` | subprincipal `1 − ½ = ½`, `H_{xξ} = x∂_x − ξ∂_ξ`, `L = −ξ∂_ξ + ½` kills `g(ξ)(dξ)^{1/2}` iff `ξ g′ = 0`; subprincipal of `θ′` is `−½ + ½ = 0`, `θ′u = u − u/2`; `x∂_x² u = −2∂_x u`, eigenvalue `3/2`; naive lift gives `1` | `1/2`, `3/2 = 1/2 + 1` | none |
| §1.9 order equals degree of the symbol | rank-one module `D/J`, `J` the annihilator of `σ` | `θ′ − λ ∈ J` iff `(θ′ − λ)σ = 0` | the two definitions agree | none |
| §1.7 definition for `D_X`-modules | `n = 0`; `𝒪_X`; `D_ℂ`; `D/D(x²∂_x − 1)` | `P*X` empty; `∂_{x₁}` invertible where `ξ₁ ≠ 0`, microlocalization `0`; support `P*ℂ`, dimension `1 ≠ 0`; `∂_x⁻¹P = x² − 2x∂_x⁻¹ − ∂_x⁻¹ + 2∂_x⁻²`, a double characteristic with a first-order term in `∂_x⁻¹` | holonomic; regular; not holonomic; the irregular point is seen microlocally | none |
| §1.7 Check on `eˣ` | `w = 1/x` | `∂_x = −w²∂_w`, connection form `−dw/w²`; symbol of `∂_x − 1` is `ξ`, invertible on all of `Ṫ*ℂ` | irregular at infinity, microlocally zero | none |
| §1.7 comparison | `dim Ch(M) ≤ n` against Legendrian support | `Ch ∩ 0_Y = supp M` has dimension `≤ n`; the rest is conic of pure dimension `n`; Legendrian needs involutivity | true, route incomplete | C02 |
| §1.1 adjoint | `(x∂_x)*`, twice; term-by-term model on `∂_x x` | `−x∂_x − 1`, then `x∂_x`; model gives `−x∂_x + 1 ≠ −x∂_x` | true | none |
| §1.1 half-twist | two square roots on a ball | differ by a class in `H¹(U, μ₂) = 0`; isomorphism unique up to `±1`, conjugation by `−1` trivial | glues | none |
| §1.6 | `Ad(Q)`, `Q = x + 2` near `x = 0`; `*` on `P*X` | identity on the graded algebra, `Ad(Q)(∂_x) = ∂_x − (x+2)⁻¹ ≠ ∂_x`; `P(x, −ξ)` descends to `P*X` | a transformation over the identity that is not the identity | none |
| §1.8 Checks | `Λ = P*_0 ℂⁿ`; `n = 1` | weight of `dξ₁∧⋯∧dξ_n ⊗ dx⁻¹` is `n`; Lie derivative of `(dξ)^{1/2}` along `ξ∂_ξ` is `½` | true | none |
| §2.1 | `V` and `iV`; half-plane `∂_z`; `cV` | `[V, iV] = 0` and `∂_u Φ(iu, y) = iV`; `z + t` stays, `z − is` leaves at `s = Im z`; `Φ_{cV}(t) = Φ_V(ct)` | true | none |
| §2.3 | `z + v`; `exp(v) g`; rank `0` | fibre differential `id`; `v ↦ v·g`, an isomorphism; onto iff `T_yY = 0` | true | none |
| §2.5 | disc with `K = D̄(0, ½)`; `Y = ∅`; dimension `0`; retract | `max(abs(½ − c), abs(−½ − c)) ≥ ½`; no `f` exists for `K ≠ ∅`, and `K = ∅` would refute; constant on connected `K`; `r ∘ g_k → r ∘ f = f` | true | none |
| §3.2 | linearization; `{0} ⊆ ℂ⁰`; `D_{p,q}` | `h ∘ s = A ∘ h`, `dh_a = id`, so no eigenvalue `+1`; `id` is an involution with isolated fixed point; `1 − ZZ* > 0 ⇔ ‖Z‖ < 1 ⇔ 1 − Z*Z > 0` | true | none |
| §3.4 | `D_{n,n}`; `𝔹²`; dimension `0`; empty cone | `(W − W*)/2i = (1 − Z*)⁻¹(1 − Z*Z)(1 − Z)⁻¹`; cones in `ℝ²` without a line are sectors of angle `< π`; `V = 0`, `C = {0}`; empty tube, not a domain | true | none |
| §3.6 sign | `ρ = Re z₂ + abs(z₁)²`, `L = ∂_{z₁} − 2z̄₁∂_{z₂}` | `∂ρ(L) = z̄₁ − z̄₁ = 0`; `[L, L̄] = 2(∂_{z₂} − ∂_{z̄₂})`; `∂ρ([L, L̄]) = 2·½ = 1 = ρ_{11̄}` | sign `+` | none |
| §3.7 | `Re z₂ + abs(z₁)^{2k}`; Levi-flat | `[L, L̄] = 2k² abs(z₁)^{2(k−1)}(∂_{z₂} − ∂_{z̄₂})`, first nonzero at `0` after `k − 1` further `L` and `L̄`: length `2k`; `[z̄₁∂_{z₁}, ∂_{z̄₁}] = −∂_{z₁}` | true | none |
| §4.1 | `z^k` with `n = 0`; unit multiple; `z₀²`, `n ≥ 1` | isolated critical point, reduced only for `k = 1`; `u df = d(uf) − f du = 0` on `Crit(uf)` near `0`; critical locus a hyperplane | true, `n ≥ 1` needed where stated | none |
| §4.2 | cusp; `A₁`; node; `n = 1` | `t⁶ − t⁶ = 0`, `r⁶ + r⁴ = ε²`; `abs(a) = abs(b) = 1/√2`, `a ⊥ b`; two circles; `ξ = 0` on a 1-manifold | true | none |
| §4.3 | regular point; `z^k`; `Σ zᵢ²`, `n = 0, 1` | `χ = 1`; `k`; `2 = 1 + 1`; `0 = 1 − 1` | true | C04 (locator) |
| §4.4 | `z^k`, `n = 0`; `x² + y²` | `{0 < abs(z) ≤ δ^{1/k}}`, a `k`-fold cover; `abs(u)² + abs(t)²/abs(u)² ≤ 2ε²`, a closed annulus | true | none |
| §4.6 | cone over a cubic; `A₁`; finiteness | `deg 𝒪_E(−kE) = 3k > 0`, so `H¹ = 0` for `k ≥ 1`, `p_g = 1`; `E² = −2`, `p_g = 0`; coherent and supported at `x` | true | C01 |
| overview facts | bidisc; Shilov boundary; Milnor fibre; genus | `φ(ζ) = (b/a)ζ`, `abs(b) ≤ abs(a)`; `abs(1 + āⱼzⱼ)/2 = 1` iff `zⱼ = aⱼ`, and `∂D = ∅` for `n = 0`; `1 + (−1)ⁿ`; `1` and `0` | each is stated in its layer with the same hypotheses | none |
| planned unit, vector fields | `[∂_z, z∂_z]`; `[z∂_z, z²∂_z]`; cusp | `∂_z`; `2z²∂_z − z²∂_z = z²∂_z`; `(2x∂_x + 3y∂_y)(y² − x³) = 6(y² − x³)` | true | none |
| planned unit, germ resolution | smooth germ; node `xy = 0`; `x² = 0` | identity; two disjoint lines, `2 ↔ 2` components; excluded as not reduced | true | none |

**Library names opened at the pins.** Tau Ceti: `TauCeti.manifoldLeviForm` and `manifoldLeviForm_eq_leviForm` (Geometry/Manifold/Complex/LeviForm.lean), `TauCeti.leviForm` (Analysis/Complex/LeviForm/Basic.lean), `TauCeti.IsCompleteVectorField` (Geometry/Manifold/Flow/Complete.lean: the flow domain is everything), `lieExp` (Geometry/Lie/Exponential/Basic.lean, root namespace, as written), `TauCeti.IsPolynomiallyConvex`, `TauCeti.hyperbolicDist`, `TauCeti.hyperbolicDist_map_le`, `TauCeti.holomorphicStructureSheaf`, `TauCeti.ComplexAnalyticSpace.ofManifold`, `TauCeti.eulerChar` (AlgebraicTopology/Cellular/EulerCharacteristic/FiniteCWType.lean). Mathlib: `IsIntegrallyClosed` (RingTheory/IntegralClosure/IntegrallyClosed.lean), `Manifold.IsSubmersion`, `VectorField.mlieBracket`, `IsMIntegralCurve`, `Bundle.Trivialization`, `CategoryTheory.Pseudofunctor.IsStack`, `ContinuousMap.compactOpen`, `Complex.UnitDisc`, `ConvexCone`, `Differentiable.apply_eq_apply_of_bounded`, `Complex.eqOn_of_isPreconnected_of_isMaxOn_norm`, `SheafOfModules.IsFiniteType` and `SheafOfModules.IsFinitePresentation` (for R01). All exist under these names.

**Supplier citations resolved** (on main unless said). SpringerResolutionAndCharacteristicCycles §8.1 (C03), §8.5 (reduced support of `gr_F M`), §9.4 ("holonomic when `dim Ch(M) ≤ n`, with zero holonomic"), §9.7 (logarithmic lattices at the boundary of a projective completion, which is what the `eˣ` Check uses); ComplexComparisonPartII §§C-1.1, C-1.3, C0.1 (R01), C0.2, C0.5 (the exchange map, invertibility deferred), C0.6, C1.9, C5.1, and its Layers C-1 and C0 under the headings the plan names; ResolutionOfSingularitiesCharacteristicZero §7.5; DonaldsonThomasTheoryDictionary §0.3 at the head of the open pull request that adds it (the Milnor fibre with independence of the homotopy type, and local constancy on the reduced critical locus, as used); WrappedFukayaCategoriesDictionary §10.3. The remaining cited sections resolve by the section check and were read in the first round.

**Planned additions.** Each is general, its supplier is on main and has the named layer, the README lists it under ComplexComparisonPartII as a section the package adds, and nothing states it already: Grauert's coherence theorem occurs on main only as a reference of PainleveEquations; holomorphic vector fields occur only inside particular constructions; ComplexComparisonPartII uses holomorphic submersions of manifolds in §C5.2 without defining submersions of complex spaces; no roadmap states the resolution of analytic germs.

**Duplication and ownership**, by object, on main and at the open heads: Kobayashi pseudodistance (used in BallQuotientsAndComplexHyperbolicLattices and EntireCurvesAndGeneralTypePartIV, defined nowhere), Shilov boundary (only the non-archimedean one of the adic-space roadmaps), Oka manifolds, sprays, the density property, tube type, Kohn type, the Milnor fibration, the geometric genus of a surface singularity, microdifferential operators (SheafConvolutionOnAbelianVarieties asks for an algebraic microdifferential localization; this roadmap's objects are analytic): no second owner. The Levi form of a distribution in ContactGeometry is Tau Ceti's bracket form, a different object from the complex Hessian of §3.6.

Overlap check: read SteinFunctionAlgebras, WrappedFukayaCategoriesDictionary, ContactGeometry, SymplecticContactAndFloerTopologyDictionary, BallQuotientsAndComplexHyperbolicLattices, SingularHermitianMetricsAndL2Methods, ComplexComparisonPartII, MixedHodgeModulesAndIrregularHodgeTheory; shared objects: complex contact manifolds and `P*X` — owner WrappedFukayaCategoriesDictionary §10.3, cited; the ball and Cartan's theorem — owner BallQuotientsAndComplexHyperbolicLattices §2.1, cited; algebraic differential operators and their analytification — owner ComplexComparisonPartII §C5.1, cited through another roadmap (C03); nothing owned twice.

**Completeness and organisation.** Every section has a needs line and every layer its Dependencies; the layers are named by their mathematics and the README does not say it follows a source; the only edge between layers is §4.2 on §3.6.

Downstream use: a simple `Ê_Y`-module of order `λ` along a Legendrian (GS26 Theorem 3.16, Remark 3.11), 7 clauses: complex contact manifold → WrappedFukayaCategoriesDictionary §10.3; Legendrian → §1.2; the algebroid → §§1.5–1.6; coherent module over it → no provider (R01); regular along `Λ` → §1.9; `μ^{dR}` of rank one → §1.8; order → §1.9 through `ord_Λ` of §1.8.
Downstream use: a holomorphic submersion with the fibred density property and its Oka property (Kus24 §§2–3), 6 clauses: reduced complex spaces → Tau Ceti `TauCeti.ComplexAnalyticSpace`; submersion, vertical fields, topology → the planned section of ComplexComparisonPartII Layer C-1; `ℂ`-complete → §2.1; density → §2.2; Oka property → §2.6; Oka manifold → §2.5.
Downstream use: the geometric genus of a normal surface singularity (KLMM26 §2.2.1), 5 clauses: normal germ → §4.6 with Mathlib `IsIntegrallyClosed`; resolution → the planned germ-resolution section; `R¹π_*` → ComplexComparisonPartII §C0.1; finiteness → the planned coherence section; independence → the target of §4.6 (C01).

Source independence: 22 passages compared with 16 sources (the 15 sampled statements and the definitions of §1.7, the symbol bullet of §1.9, the zero-section bullet of §1.10, the two planned Layer C0 units, the Shilov Check of §3.5 and the tube form of §4.4), none shared beyond formulas and lists of hypotheses that can be written one way; largest share GS26, 39 of 147 locator mentions; contents compared with GS26 (§§3.1–3.6, 4.1–4.2): independent — Layer 1 runs half-twists, `P*X`, formal operators, then PS04's growth condition and KS12's algebroids, then quantized contact transformations before the modules, which is not the order of GS26's subsections.

Research link: the definitions are those in which GS26 (Gunningham–Safronov, 2026), Kus24 (Kusakabe, 2024), BV24 (Bera–Verma, 2024), Kim25 (Kim, 2025), SX25 (Savale–Xiao, 2025), KLMM26 and FdBP24 state their main theorems; README Downstream consumers and the sources' introductions as read.

Scope: mainstream mathematics — several complex variables and singularity theory; GS26, KLMM26 (Duke Math. J. 175, 2026), Kus24, FdBP24 (Ann. of Math. 199, 200, 2024), BV24 (Invent. Math. 238, 2024), Kim25, SX25 (Duke 174, 2025); venues from the manifest's DOIs and the texts read, publishers' pages not opened.

Filed text: 29 sections compared (the 29 filed definitions of board issue 41464, with its rules and its "Builds on" list); departures: none. The two rows the repair marked `corrected: F03` (the needs of the de Rham microlocalization and the "Builds on" entry for MixedHodgeModulesAndIrregularHodgeTheory §4.2) hold against that finding: the cited filtration is along a hypersurface and is not the one §1.8 defines, and the roadmap is still named in Scope and ownership. The filed Check 3 of Kohn finite type is carried as `corrected: C07`. The Shilov boundary's "lies in `∂D`" is carried with `n ≥ 1`, which the filed "bounded domain in `ℂⁿ`" allows and the instance `D = {0} ⊆ ℂ⁰` requires. The citation that R01 asks to complete is filed as "ComplexComparisonPartII C0 (coherent sheaves)" and stays.

## Not verifiable

- BG77 and GR84 are recorded as uncertified and were not read; no remark rests on them.
- The Remark of EntireCurvesAndGeneralType §1.2, named under Downstream consumers: that roadmap has no README I could read; I saw only the citation of the Remark in EntireCurvesAndGeneralTypePartIV. It is a consumer, not a supplier.
- Outside the sample and not re-read this round: AAF16, BV24, CJ21, Dem20, FdBP24, FT24 beyond its (67); the first review read BV24, Dem20 and CJ21 at their locators.
- Venues were not opened at the publishers' pages.
- No Lean was elaborated: this lane does not elaborate, and a design has no Lean file.

## Source issues

- **Error** in GS26 at Example 4.2, printed page 36: the source says the restriction of the formal WKB operators to the zero section is isomorphic to `D_X((ℏ))`; it should be the subalgebra of series `Σ ℏ^k P_k` with `ord P_k ≤ k + m` and convergent symbols; affects a stated result.
- **Misprint** in SX25 at (2.1): the source says the Levi form `∂∂̄ρ(U, V̄)` equals `−∂ρ([U, V̄])`; it should be `+∂ρ([U, V̄])`, as `ρ = Re z₂ + |z₁|²` shows; affects nothing.
- **Misprint** in Sea19 at Theorem 4.2, printed page 13: the source says the tube is cut out in the open ball and then calls its fibres compact; it should be the closed ball; affects nothing.

## For the human reviewers

- none

<!-- tauceti-roadmap-review {"agent": "claude", "head": "be8c5d9129976304f918f2f3f39f850747370fcc", "job": "REV-DESIGN-SeveralComplexVariablesDictionary~2", "model": "fable", "supplier_gaps": "add", "worker": "chris-l"} -->
