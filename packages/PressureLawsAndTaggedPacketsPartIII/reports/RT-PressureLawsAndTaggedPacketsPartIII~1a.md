<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/44011#issuecomment-8007126405 -->
Red team round 1 pass a (claude) of 0468b27

Verdict: needs_changes

> [!WARNING]
> **Possibly out of scope.** Number theory; published-mathematics test fails for one headline: layer structures at every prime (4.10(b)) are the roadmap's own extension, the development (github.com/openai/math, lean/OAI/NumberTheory/RankCircuits, read at commit 25d68c0) assembling Local at 2 only. Everything else is carried by that unrefereed development and its preprint, in scope by the maintainers' decision 1; no refereed source found for any headline; no cited author matches the pull request's.
>
> A maintainer decides whether this roadmap belongs in the project. This is not a finding and does not change the verdict.

**Source independence:** 26 passages compared with 2 sources, none shared; largest share OAI26lib, 151 of 179 locators; contents compared with OAI26lib (its folders Virtual, Spectrum, W, Place, Spindle, Sharp): independent, the folder W being divided between Layers 2 and 4 and Layer 3 joining three folders, in the order the needs of 2.5 and 4.9 force.

**Research link:** Part of the formal route to the Riemann hypothesis for elliptic L-functions of OpenAI (2026, unrefereed), per the README's Summary; 2.11 ties its ghost ring to Fontaine's A_inf and Witt vectors of tilts, which OAI26RHE 3.4.14 refers to Fontaine and Bhatt–Morrow–Scholze.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) In the unit added to RelativeFarguesFontaine (§3.10), the factor on which `ev_(j,κ)` does not vanish is named as that of the residue embedding κ induces; for `j` not divisible by `f_𝔭` it is another factor

   An implementer who follows the second bullet of `additions/branch-kernels-of-ainf-tensor-ok.md` ("the factor of the prime `𝔭_κ` … and of the residue embedding that `κ` induces") proves a false statement as soon as `f_𝔭 > 1` and `j ≠ 0`, and the route's next step ("on the factor `(𝔭,τ)` of `κ`, `E(c) ∈ ker θ_j`") fails on that factor.

   The computation. The factor `(𝔭, τ)` is the quotient `x ⊗ a ↦ x·W(τ)(a)` for `a ∈ W(k_𝔭)`. `ev_(j,κ)(x ⊗ a) = θ(φ_p^j x)·κ(a)` passes to that quotient exactly when `θ(φ_p^j(W(τ)(a))) = κ(a)` on `W(k_𝔭)`; since `φ_p^j ∘ W(τ) = W(τ∘Frob^j)`, this says `τ∘Frob^j = κ̄`, with `κ̄` the residue embedding of `κ`. So the factor is `(𝔭_κ, κ̄∘Frob^(−j))`. Instance: `K = ℚ(ω)`, `ω² + ω + 1 = 0`, `p = 2` (inert, `e = 1`, `f = 2`), so `A_inf ⊗ O_K = A_inf × A_inf`, indexed by `τ₁` and `τ₂ = τ₁∘Frob`; let `κ₁`, `κ₂` induce `τ₁`, `τ₂`. For `j = 1`, `ev_(1,κ₁)` is nonzero on the factor `τ₂` (where `τ₂∘Frob = τ₁ = κ̄₁`) and zero on the factor `τ₁`, the one the unit names. The unit's own Checks use `ℚ` and `ℚ(i)` at 2 and 5, all with `f = 1`, where the two factors coincide. The same bullet's closing clause ("preceded by the map that `φ_p^j` induces") is the correct description: `φ_p^j ⊗ id` carries the factor `κ̄∘Frob^(−j)` onto the factor `κ̄`, where `θ_E` then acts. The filed text (board issue 40895, §4, addition (v)) names no factor, so the slip is the unit's own.

   Smallest repair: in the second bullet write "the factor of the prime `𝔭_κ` and of the residue embedding `κ̄∘Frob^(−j)`, `κ̄` the embedding of residue fields that `κ` induces (for `j = 0`, or `f_𝔭 | j`, the factor of `κ̄` itself)", and in the route "on the factor of `κ` just named". Add the Check `K = ℚ(ω)`, `p = 2`, `j = 1` above. The third bullet, the count of the maps (`e_𝔭` per factor for each fixed `j`) and the contract line under RelativeFarguesFontaine in the README are unaffected.

**Summary.** Possibly out of scope: the fourth headline, layer structures at every prime (4.10(b)), is the roadmap's own extension; the formal development assembles it at the prime 2 only. One finding (P2), in the unit the package adds to RelativeFarguesFontaine; three small corrections and two format notes, none blocking. The README's own statements, its Checks and `Suggested.lean` were compared with the formal library at its commit and with the cited suppliers and found to agree; the dependency and section checks report no problem.

## C01 — The route of 1.1 obtains the lift of universe from (b), which as stated takes only functions that are already realizable

In 1.1, "realizable" means realized by an algebra in the universe of the index sets, and (a), (b) take families of realizable functions. The route's last sentence on (b) (line 72, "the lift of universe is (b) for a one-point family") applies (b) to a function realizable only in the lowest universe, which (b) does not admit. The library's statement is wider: its `realize_filter` (Virtual/Profiles.lean) takes functions realizable in any universe `u` and returns one realizable in `max 1 u`, and `realize_lift` is that statement at `u = 0`. Either say in (a) that each `N_i` may be realized by an algebra in the lowest universe or in that of the index sets, or route the lift directly (a reduced product over a one-point index set of an algebra in the lowest universe lies in the higher one). The statement itself is true.

## C02 — "preserve D-fixedness" in 2.4(e) and in the contract for PressureLawsAndTaggedPackets §1.4 does not say what §1.4 proves

PressureLawsAndTaggedPackets §1.4 states: if `e^W_(F,U)x = x`, then `e^W_(F,U)(Dx) = Dx` (D preserves the elements fixed by a lifted projection). "The lifted projections … preserve D-fixedness" (2.4(e), line 211, and line 555) reads as the converse-shaped claim that `e^W` preserves the elements fixed by `D`. Write "and `D` preserves the elements fixed by `e^W_(F,U)`".

## C03 — PressureLawsAndTaggedPackets, at its open head, assigns the world rules and the tag rule to its Part II and engines and packet estimates to its Part III

The Downstream consumers and Scope sections of PressureLawsAndTaggedPackets at its open head say that the planned Part II would prove the world rules, the tag rule and the pressure laws, and the planned Part III engines, the coarse input and packet estimates. This roadmap proves the world rules, the tag rule and WAPI (2.5, 4.9), and PressureLawsAndTaggedPacketsPartII (costs from prices) does not. Nothing in this package is wrong; a reader of the two texts finds two owners named. The repair belongs to PressureLawsAndTaggedPackets (its consumer list), and is recorded here so that it is made when that roadmap is next revised.

## N01 — The title of the unit added to RelativeFarguesFontaine uses "branch", a word RelativeFarguesFontaine does not define

"Branch kernels of `A_inf ⊗ O_K`" takes the consumer's word; in the supplier's vocabulary the unit is about the kernels of the twisted evaluations `θ_j ⊗ κ` on `A_inf ⊗ O_K`. A title in those words would read as part of the supplier.

## N02 — Two forms of one citation in 2.11

The `*Needs:*` line of 2.11 cites "PerfectoidQuotients Layer 0 (its section on the ghost map …)" while the route, the Dependencies paragraph and the contracts cite PerfectoidQuotients §0.8. The earlier repair round explains why (the id is undefined until the unit is applied); once the unit is in PerfectoidQuotients the line should read §0.8. Likewise the Part II ids on the Needs lines of 1.2 and 1.3 may take their section signs once that roadmap is in the tree.

## Supplier citations of the Needs lines

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | PressureLawsAndTaggedPackets §§1.1, 1.3 | yes (open head) | yes | scenes, cells; signal models over ℂ_p with the seven laws, symbols, words, the point model |
| 1.1 | MetricUltraproductsOfNormedRings §§1.2, 1.4, 1.5, 2.1, 2.2, 2.3, 2.5, 4.2, 4.3 | yes (open head) | yes | norm formula along every filter; completeness; induced maps; rings, algebras over fixed scalars; contractions; ‖1‖ ≤ 1, ultrametric, power-multiplicative, identities; profile = limsup (proper filter); ultrafilter argument |
| 1.2 | §1.1 (own) | yes | yes | |
| 1.2 | PressureLawsAndTaggedPackets §§1.1, 1.2, 1.3 | yes | yes | slabs, mass = 1/a − 1/b, moment = log(b/a) |
| 1.2 | PressureLawsAndTaggedPacketsPartII 1.1, 1.2, 1.3 | yes (accepted design on the board; not yet a README on main or in an open pull request) | yes | Step, core, shift, site_F; configurations, validity, holding, mask, pull, prod, shift, Mix, sensors with plus/minus; costs with C_fin((p, v)) and the pair law |
| 1.2 | ArithmeticTensorProductFormula §1.1 | yes (open head) | yes | w(S) with the factor √(2π) |
| 1.3 | PressureLawsAndTaggedPacketsPartII 1.4, 1.5, 1.13, 3.11 | yes (design) | yes | means; engines over R at v, tapes, chip agreement for every infinite R, the Check on constant engines; modular prices; 3.11(c) for every ring map v |
| 2.4 | PressureLawsAndTaggedPackets §§1.3, 1.4 | yes | yes | W(A), ghost, D, Teichmüller lifts of p, ξ, Deep_k, lifted projections and their laws |
| 2.5 | PressureLawsAndTaggedPackets §§1.4, 1.5, 2.1 | yes | yes | rules (i)–(ix) as cited |
| 2.11 | PressureLawsAndTaggedPackets §1.4 | yes (open head) | yes | W(A) as the sequences all of whose iterates under (x(j) − x(j − 1)^p)/p have entries of norm at most 1; ghost_j; D; A_inf = W(ℂ_p); Teichmüller elements, a Teichmüller lift ϖ of p with ghost_0(ϖ) = p, and ξ = p − ϖ: what the statement and the route of 2.11 use |
| 2.11 | §2.4 (own) | yes | yes | the algebra A, head, the depth ideal of (c), the generator criterion of (d) |
| 2.11 | PerfectoidQuotients Layer 0 (the added §0.8) | added by this package; 0.7 is the layer's last unit on main, so 0.8 is free | yes | |
| 3.6 | IdelicReciprocityCountsAndCyclotomicClassGroups §§1.2, 8.1 | yes (main, under ShortGRH) | yes | 1.2(e): the prime of an embedding, equivalent valuation; 8.1(c): infinitely many places of prime norm |
| 3.7 | PressureLawsAndTaggedPackets §1.4 | yes | yes | A_inf, ghosts |
| 4.9 | PressureLawsAndTaggedPackets §§1.4, 1.5, 2.1 | yes | yes | branch(v, j), signal, Tag, Carries; the tag rule for Galois K; WAPI |
| 4.10 | PressureLawsAndTaggedPackets §§1.4, 1.5, 2.1 | yes | yes | worlds, forward, Quiet, Tag, signal |
| PerfectoidQuotients §0.8 (added) | PerfectoidQuotients §0.2 | yes (main) | yes | the sharp congruence modulo p^(n+1) and the maps θ_r |
| PerfectoidSpaces §P1.34 (added) | PerfectoidSpaces P1.16 | yes (main) | yes | the label *witt-vectors-of-perfect-plus-ring*, clauses (a), (b); P1.33 is the layer's last unit |
| PerfectoidSpaces §P1.35 (added) | PerfectoidSpaces P1.8, P1.16, P1.17, P1.18 | yes | yes | PreTilt, primitive elements, θ = fontaineTheta, the primitive kernel and *distinguished-element-criterion* |
| RelativeFarguesFontaine §3.10 (added) | RelativeFarguesFontaine §3.1; VectorBundlesAndIsocrystals Layer 0; PerfectoidSpaces P1.18 and the added P1.35 | yes; 3.9 is the layer's last unit | yes | θ_E with principal regular kernel; the coefficient conventions name "Ramified coefficient rings and coefficient changes" |

Comparison-only citations (2.11, 3.6, 3.8; no route uses them), each opened: PerfectoidSpaces §§P1.7, P1.16, P1.18, P1.33; PrismaticCohomology §0.65 (a bold label); AInfCohomology §§AI.0.1 (ker(θ∘φ^(−1))), AI.0.2; PrismaticCohomologyPartIII §7.12; ArithmeticGaloisRepresentations §2.1; AdelicAlgebraicGroups §4.1; IrreducibilityCriteriaAndPrimeDivisors §6.2; RamificationOfCompleteDiscretelyValuedFields §3a.1; IdelicReciprocityCountsAndCyclotomicClassGroups §1.1 items 2, 3. All exist under the cited ids.

## The adversarial pass

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| Conventions, D and φ_i | x = 2, p = 2, 3; ϖ | D(2) = (2 − 4)/2 = −1; (2 − 8)/3 = −2; ghost_0(φ_1ϖ) = p^p | agree | none |
| Conventions, `IsAinf` | 0, ϖ, constant 1/p | D^n(0) = 0; D(ϖ) = 0, entries of norm p^(−p^j) ≤ 1; ‖1/p‖ = p > 1 | agree | none |
| Conventions, tents | band (1, 2), c = 0, s = 1, h = 0 | tent = min(r − 1, 2 − r): 0, 1/2, 0 at 1, 3/2, 2; −1/2 at 1/2 and 5/2; lo = 1, hi = 2; sign-reversed variant −r − 2 < 0 | agree; ≥ 0 exactly on [lo, hi] | none |
| 1.1(a) | improper filter; principal; alternating point/zero models | condition reads c ≥ 0, n = 0; n = N_(i₀); limsup 1, liminf 0, 0 on an ultrafilter of odds | agree | none |
| 1.1(b) lift | one-point family of a universe-0 realizable function | (b) as stated does not admit it; library takes any universe | route step | C01 |
| 1.1 Check, |2| > 1 | ℝ | ‖2a‖ = 2‖a‖ ≤ ‖a‖ forces a = 0 | agree | none |
| 1.2 clauses (21) | each against the library's structure Arena | same hypotheses, signs and constants; add_shift at δ = 1/2: lo = 2/3, hi = 4, (1/2)log 6 = 0.895880; slab (1, 2): 1/2, 0.693147 | agree | none |
| 1.3 pools, (a)–(c) | one-point pool; constant engines +∞ and 0 | cost_P = quote_E; +∞ not real at the empty tape; 0 contradicts pair = log 2 | agree with Part II 1.3, 1.5 | none |
| 2.4(c) | h ≤ 0; k = 0; Teichmüller x; x = p; k = 3 through digits | both sides hold for h ≤ 0; head(Dx) = [x_1]; at k = 3 the correction term has head of norm ≤ e^(−h(p−i)/p − hi/p) = e^(−h) | iff holds | none |
| 2.4(d) | ξ at j = 0, 1; t = pξ; unit criterion on 1 + ϖ, ϖ | |ghost_0 head(−ξ)| = 1/p; ghost_1(ξ) = p − p^p ≠ 0; |1 + p| = 1; |ϖ| ghosts 1/p, p^(−1/p) | agree | none |
| 2.11 | A = 0; φ versus φ_1; Θ(φ^(−1)δx) | both rings 0; θ_j(φx) = ghost_j(φ_1Θx); (θ_j x − θ_(j−1)(x)^p)/p | agree | none |
| §0.8 (added) | R = ℤ_2, sequence 1 then 3; Δ(pz); zero ring | Δ: 0, 1, −3; second iterate 1/2 at j₀; Δ(pz) = z − p^(p−1)s(z)^p | agree | none |
| §P1.34 (added) | x = p[t^(1/p)], a = t, k = 2; k = 0; a = 0; a a unit | coordinates (0, t), digits (0, t^(1/p)); unit ideal; p^kW(P); unit ideal | agree; Lean digits = Frobenius^(−n) of coeff n | none |
| §P1.35 (added) | ξ, pξ, [p♭]ξ; (i, j) = (1, 0); R = O_C⟨T⟩ | |θ[t_0]| = |p|, 0, |p|²; ξ − ξ_1 = unit·[p♭]^(1/p); T has no p-th root mod p | agree | none |
| §3.10 (added) | K = ℚ, ℚ(i) at 2 and 5; K = ℚ(ω) at 2, j = 1 | π² − 2π + 2 = 0 for π = 1 + i; for ℚ(ω): nonvanishing factor is κ̄∘Frob^(−1), not κ̄ | second bullet false for f > 1, j ≠ 0 | R01 |
| 3.6(e), (e′) | x³ − x − 1 at 23; ℚ(√−3) at 3; ℚ(i) at 2 | (x − 3)(x − 10)² ≡ x³ − x − 24; 1.045165 < 1.567747; 0.549306; 0.693147 | agree | none |
| 3.6(a), (d) | ℚ(i) at 2 and 5 | both automorphisms are Frobenius at 2; π = 1 + i, |π| = 2^(−1/2); π = 5 | agree | none |
| 3.7 definition and consequences | K = ℚ; p = 3, e = 2, D = 4; integrality of the overlap sum | e_jμ = 3^(−j)log 3: 0.013563, 0.122068, 1.098612, 3.295837; 3^(−1/3) = 0.693361 > 1/3, 1/27 < 1/3; Σc = e_j·v_p(disc)/n_K is an integer (v_p(disc) = f g d) | agree; field for field with the library's WPrism | none |
| 3.8 route | step 2–4 norms | ρ_p^e·1 = 1/p; |ghost_(−D)(s)| = e^(−μ); ζ_j(u^(p^(D−j))) = ghost_0(s) | consistent | none |
| 4.9(a) | K = ℚ; A = 0; products of powers | reduces to 2.4(d); trivial; eval_k(β(i)) a nonzero scalar, a unit of A | agree | none |
| 4.10 | ℚ at 2; ℚ(i) at 2; 𝔽_2[ε]/(ε²); p-form versus 2-form | 2 = −i(1 + i)² ∈ L_2, not L_3; ε ∈ L_1, ε² = 0, ε ∉ L_2; ≤ gives < | agree; library lemmas (decode, silence, pad with ≤) are at every p | none |
| `Suggested.lean`, 17 declarations | each elaborated type against its README statement and the library's declaration | `diffLog` parses as (−log‖disc‖)/n; `c_frob` uses composition; `PrismAPI` quantifies K : Type | agree; no binder lost | none |

Dependency check: `depcheck: 99 roadmaps, 430 edges, 0 problem(s)`. Section check: `sections: 0 finding(s)` (citations of roadmaps not on main read at the open heads of MetricUltraproductsOfNormedRings, PressureLawsAndTaggedPackets and ArithmeticTensorProductFormula).

Headline theorems: compactness of realizable profiles (1.1); arenas from chip agreement (1.3); the world and tag rules with PrismAPI and WAPI (2.5, 3.8, 4.9); layer structures (4.10). Statable at the pins and stated: PrismAPI holds (`prismAPI`). The others are named in the module docstring with the carriers they lack (scenes, signal models, W(A) as a ring, worlds, configurations and costs); none is statable without a long encoding. No declaration is padding: every definition is used by `prismAPI`.

## Questions for the author

- `IsFrobeniusAt`, `frobeniusAt` and `Node` take `[Field K]` alone and use `K ≃ₐ[ℚ] K`. At the pin, `DivisionRing.toRatAlgebra` (Mathlib, Algebra/Algebra/Rat.lean) is declared under `[CharZero R]`. The elaborated signatures list only `Field K`, so an instance was found; I could not run Lean to see which. If the file elaborates only by an instance that a later pin drops, `[CharZero K]` or `[NumberField K]` in these three signatures is the safe form.
- PerfectoidSpaces' sections carry signatures and P1.34 has one; P1.35 has none. Is P1.35(a) not statable at the pins (the map `O_C♭ → R♭` of tilts), or was it left out?

## Verified sound

- Declarations read: 17 of `Suggested.lean` and 1 of the added Lean unit. Targets read: 10 sections with 34 lettered clauses, 21 arena clauses, and 4 added units. Checks read: 40 (the README's and the added units'), every numerical one recomputed; none false or vacuous.
- Locators verified: all 13 into OAI26RHE (Definitions 3.12, 3.64, 3.65, 3.76, 3.108, 3.117; 3.4.10 to 3.4.17; the paragraph "Outer limits"), each on its printed page and each supporting what the README says of it; 14 library files opened at the commit (Virtual/Arena, Pool, Profiles; Spectrum/Arena, Test; Prism; Sharp/Layers; W/Layers, Tint, Branch, Xi, Depth; Place/Frobenius; Spindle/Prism) and the declarations named in them found with the stated hypotheses. Library declarations at the pins: 15 Mathlib names and 1 Tau Ceti name of the routes and the units searched for, all found (`IsPowMul` seen in use only; its definition was not opened).
- Sibling citations checked: 31 section citations in 8 roadmaps and the design of Part II (table above). Ownership: no roadmap on main or open states PrismAPI, arenas, layer structures, `diffLog`, Frobenius at an embedding, or the four added statements; the open Parts IX, XI and XII of the family do not restate anything owned here.
- Filed text: 12 sections compared (preamble and notation, §§1–10, the additions (i)–(v) of §4); departures: none. §4(e) is carried as a citation of PressureLawsAndTaggedPackets §1.4 plus the shift identity; the uniqueness and order of Frobenius, filed as an addition carried by Part I, is cited from Mathlib and Tau Ceti, which state it; (iii) is stated for k ∈ ℕ where the filed text has k ≥ 1; 3.6(d′), (e′), 1.3(a), (c) and 4.10(b) are added targets beside the filed ones.

## Not verifiable

- PressureLawsAndTaggedPacketsPartII is an accepted design on the board, not yet a README on main or in an open pull request; its sections were read in the design and may be renumbered when it is packaged.
- Library files not opened: Virtual/Names, Implement, Quote, Logic and the files of the route of 1.3; WBase, WAction; W/Adic, Rules, Transport, Slope, Carry, Digit, Shell, Mesh, Quiet, Tag; Place/Inertia, Split, Weak, Uniformizer; Spindle other than Prism; Over/Embeddings. The description of the row names in 1.3 and the T2 routes of 2.5 and 3.8 rest on them.
- No Lean was run; the elaborated signatures were read, not rebuilt.

## Source issues

- none

Source independence: 26 passages compared with 2 sources, none shared; largest share OAI26lib, 151 of 179 locators; contents compared with OAI26lib (its folders Virtual, Spectrum, W, Place, Spindle, Sharp): independent, the folder W being divided between Layers 2 and 4 and Layer 3 joining three folders, in the order the needs of 2.5 and 4.9 force.

Research link: Part of the formal route to the Riemann hypothesis for elliptic L-functions of OpenAI (2026, unrefereed), per the README's Summary; 2.11 ties its ghost ring to Fontaine's A_inf and Witt vectors of tilts, which OAI26RHE 3.4.14 refers to Fontaine and Bhatt–Morrow–Scholze.

Scope: POSSIBLY OUT OF SCOPE — number theory; published-mathematics test fails for one headline: layer structures at every prime (4.10(b)) are the roadmap's own extension, the development (github.com/openai/math, lean/OAI/NumberTheory/RankCircuits, read at commit 25d68c0) assembling Local at 2 only. Everything else is carried by that unrefereed development and its preprint, in scope by the maintainers' decision 1; no refereed source found for any headline; no cited author matches the pull request's.

## For the human reviewers

- Scope: 4.10(b) (Local_p for every prime, strictness for every m ≥ 2) is written here from the library's lemmas; the library's theorem is at p = 2 (W/Layers.lean, encoderLocal). Decision 1 covers what the development carries.
- Licence: the structures `PrismData` and `Prism` and `PrismAPI` of `Suggested.lean` agree field for field, names included, with PrismRaw, WPrism and PrismAPI of openai/math, lean/OAI/NumberTheory/RankCircuits/Prism.lean (Apache-2.0 per the repository's LICENSE).
- Licence: both sources are an unpublished machine-written preprint and its repository; the manifest classes them as the authors' own pages.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "0468b274e5fe0b8f312683b349fa3600fd0d1ad8", "job": "RT-PressureLawsAndTaggedPacketsPartIII~1a", "model": "fable", "scope": "flagged", "supplier_gaps": "add", "worker": "chris-x27"} -->
