# Review of PressureLawsAndTaggedPacketsPartIII (pull request #8415 at 16cd648)
**Verdict:** accepted

**Summary.** Accepted: no finding. Every statement of the eleven sections was recomputed or read against the formal library and the manuscript at its locator, the supplier sections were opened and state what is used, the four supplier additions are written and cited, and `Suggested.lean` elaborates with `sorry` as its only warning. There are four small corrections (the Summary says more than is proved about the base roadmap's interfaces, and the description repeats it; one locator; one Check) and one format note, none blocking. One point is left for a human: the licence reading of the prism structure in `Suggested.lean`, which follows the library's field by field.

## C01 — The Summary says that this roadmap proves the interfaces of PressureLawsAndTaggedPackets, but it proves one of them, and the base roadmap describes a Part III with another content

A reader who comes from PressureLawsAndTaggedPackets is told there (its Downstream consumers and its Scope and ownership) that a PressureLawsAndTaggedPacketsPartII would prove the world rules, the tag rule, the pressure laws, harvest, rebates and Gaussian coupons, and that PressureLawsAndTaggedPacketsPartIII "would prove engines (2.10), the coarse input (2.11) and the packet estimates (2.12)". Here the Summary (line 3) says "PressureLawsAndTaggedPackets, whose interfaces it proves", and line 13 "the interfaces proved here". Of that roadmap's interfaces (its §§2.1, 2.5 to 2.13) this one proves §2.1 alone, the world rules and the tag rule, that is WAPI (2.5, 4.9); it proves nothing of §§2.10 to 2.12, and the Conventions even say that an engine here is not the condition Engines of §2.10. So the reader cannot tell which of the two descriptions of "Part III" holds.

The smallest change: in line 3, "whose world rules and tag rule (WAPI, its §2.1) it proves", and in line 13 "the interface proved here"; and in the Boundaries of Scope and ownership, the sentence that PressureLawsAndTaggedPacketsPartII and PressureLawsAndTaggedPacketsPartXI already carry: that the Downstream consumers and the Scope of PressureLawsAndTaggedPackets group the family's parts under other names, and that in the twelve-part numbering followed here Part III holds WAPI, arenas, prisms and layer structures, while engines, the coarse input and the packet estimates belong to the later parts.

## C02 — The description repeats it: "It proves the interfaces that PressureLawsAndTaggedPackets states."

The head proves one interface of that roadmap, WAPI (its §2.1), together with the arena, PrismAPI and Local, which that roadmap does not state. The sentence that would be right: "It proves the world rules and the tag rule (WAPI) that PressureLawsAndTaggedPackets states, and states and proves the arena at a finite place, PrismAPI and Local, which the later parts use." The summary block's "whose interfaces it proves" follows the README's Summary and is right once C01 is made and the block is written anew.

## C03 — The locator of 3.6(b) names two declarations that state only its first clause

In the Locators of 3.6 (line 324), "PL/Split.lean (exists_split_galois, pad_exists_split) for (b)". Both declarations conclude with a prime p > n, an embedding v and a ring map ρ : O_K → ℤ/p with |v(x) − ρ(x)| < 1; neither mentions Frob_v. The second clause of (b), a prime p > n and v with Frob_v = 1 for K Galois, is the declaration exists_frob_trivial of the same file. Add that name, so that "(a)–(d) are proved in the collection's Lean development" can be checked for the whole of (b).

## C04 — The Check of rule (iii) in 2.5 leaves out the empty cell

"For h + q₁d ≤ 0 on U the only depth asked is Deep_k(c, ·) with c ≤ 0" (line 253). Hit quantifies over every cell V ⊆ U and every real c with c ≤ h + q₁d on V (PressureLawsAndTaggedPackets §1.5), and ∅ is a cell: for V = ∅ every real c is admitted, so depths with c > 0 are asked as well. They hold for another reason: e^W_(F,∅) = 0 and Deep_k(c, 0) holds for all c. Say "for nonempty V the depth asked has c ≤ 0 …; for V = ∅ the projection is 0".

## N01 — A line of the module docstring of `Suggested.lean` begins with the word `theorem`

Line 38, "theorem there, and `W(A) ⊗ O_K` needs …", is read by line-based tools as a declaration named `there,`. Rewrapping the sentence so that the line begins with another word avoids it.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| 1.1(a) limsup along a filter | improper l; principal at i₀; point model and zero algebra alternating | n = 0; n = N_(i₀); profile 1, 0, 1, … gives 1 on cofinite, liminf 0, 0 on an ultrafilter of odd numbers | holds | none |
| 1.1(c) compactness | L = ℝ, where 2 has norm 2 | ‖2a‖ = 2‖a‖ against ‖a + a‖ ≤ ‖a‖ forces A = 0; the set is {0} | holds | none |
| 1.1 route, completeness of ∏_l A_i | a filter that is not an ultrafilter | quotient norm of ℓ∞/N_l is inf over S ∈ l of sup_S ‖x_i‖ = limsup; N_l closed | holds; MetricUltraproductsOfNormedRings §1.4 states it for every filter | none |
| 1.1 against V/Profiles.lean | realize_filter, realize_sup, realize_lift, compact | I : Type 1; result realizable in universe max 1 u; same biconditional with 0 ≤ c | agree | none |
| 1.2 tents | band (1, 2), centre 0, size 1; shift δ = 1/2 | tent(0, r) = min(r − 1, 2 − r): 0, 1/2, 0 at 1, 3/2, 2; lo 1, hi 2; shifted lo 2/3, hi 4; (1/2)·log 6 = 0.895880 | agree | none |
| 1.2(b) arena | the 21 clauses against the fields of SPC/Arena.lean | 21 fields; move has two validities; copy has s nonempty, s ⊆ r; add_shift_sensor is ≤ with max(0, log(hi/lo)) | agree | none |
| 1.2 slab Check | slab (1, 2), (a, b) = (1, 0) and (0, 1) | mass 1/1 − 1/2 = 1/2; moment log 2 = 0.693147; a + b·q₁ ≥ 0 on the slab | agree | none |
| 1.3(a)–(c) | constant engine 0; one-point pool; library arena, pool, Row | pair law gives 1·log 2 ≠ 0; cost_P = quote_E; Row = ℕ ⊕ (ℕ ⊕ L ⊕ sequences of splits), infinite | holds; library has Nonempty (Arena C v) from Agree | none |
| 1.3 junk value | infinite quote | bill is toReal of an extended real, 0 at ±∞; info proves quotes real for valid pairs | agree | none |
| 2.4 conventions | D(2) at p = 2, 3; ghosts of ξ, 1 + ϖ, ϖ | −1 and −2; ghost_0(ξ) = 0, norm of p − p^p is 1/p; norms 1 and 1/p | agree | none |
| 2.4(c), (d) | k = 0; ξ at j = 0 and 1; p = 2 | Deep_0 always, (t, 1) unit ideal; hypothesis holds at 0, fails at 1; head(−ξ) = ϖ at p = 2 too | holds; matches deep_ideal, generator, unit_ghost | none |
| 2.5 rule (iii) | V nonempty; V = ∅ | c ≤ 0 gives bound exp(−p^j c) ≥ 1; for ∅, c free and projection 0 | rule holds; the Check's sentence omits ∅ | C04 |
| 2.5 rule (vi) Check | a = 1, p = 2 | shell {1 < q₁ < 2}: mass 1/2, moment log 2 | agree | none |
| 2.11 and PerfectoidQuotients §0.8 | R = ℤ_2, sequence 1, …, 1, 3, 3, …; Frobenius on the lift of p♭ | Δ = 0, 1, −3; Δ² has 1/2 at the jump; ghost_0 of image of φ is p^p | holds; φ goes to φ_1 | none |
| §0.8 surjectivity step | z = Δ(pz) + p^(p−1)·s(z)^p | Δ(pz) = z − p^(p−1)s(z)^p; z ∈ V_m gives p^(p−1)s(z)^p ∈ V_(m+1) as p − 1 ≥ 1 | induction closes | none |
| 3.6(a)–(d′) | ℚ(i) at 2 and 5; π = 1 + i against π = 2 | x² ≡ x and σx ≡ x mod (1 + i): two Frobenius elements; norms 2^(−1/2) and 1/2; ρ_5 = 1/5 | holds | none |
| 3.6(e), (e′) | x³ − x − 1 at 23; ℚ(√−3) at 3; ℚ(i) at 2 | (x − 3)(x − 10)² ≡ x³ − x − 1 mod 23; 1.045165 < 1.567747; 0.549306 equal; 0.693147 > 0.346574 | (e) needs Galois; (e′) holds | none |
| 3.6(b) locator | exists_split_galois, pad_exists_split, exists_frob_trivial | first two have one conclusion, without Frob_v; the third states Frob_v = 1 | locator incomplete | C03 |
| 3.7 mesh and overlaps | p = 3, e = 2, D = 4 | e_jμ: 0.013563, 0.122068, 1.098612, 3.295837; 3^(−1/3) = 0.693361 > 1/3; 1/27 < 1/3 | overlap is e_max, not e_min | none |
| 3.7 consequences | Unram; K = ℚ | Σ_τ c·μ = p^(−j)·0 with μ > 0 gives c = 0; c(j, j′) = e_max(j,j′) | holds | none |
| 3.7 `Prism`, `PrismAPI` (Lean) | fields against README conditions and against the library's WPrism | 30 conditions; eval sends x ⊗ a to ζ_j(x)·v(σa); product of colours is composition; K : Type | agree | none |
| 3.8 `prismAPI` | local fractions with radii 1/(1 + norm of w(x)); one-tactic probe | norm of v(a) − 1 below 1 gives norm 1; other w: below 1; simp, rfl, infer_instance, exact fail | holds; no padding | none |
| 4.9(a) | K = ℚ; trace-dual identity | β(j) = Ξ_j; Σ_τ v(τd_k)·ev_τ(x) = ghost_j(x_k); norm of ζ_j(u)^(e_j) is 1/p | holds | none |
| 4.9(d) WAPI | library's production | takes prismAPI, then wapi_of_prism | agree | none |
| 4.10(a) Local | fields of Sharp/Layers.lean; band 2a < b against p·a ≤ b | 14 clauses; the assembly passes the strict bound to a lemma stated with ≤ | agree | none |
| 4.10(b) Local_p | strictness for m ≥ 2; 𝔽_2[ε]/(ε²); ℚ(i) at 2 | π divides y^m, so y^(p^(fk)), so φ^k(y), so y; ε² = 0 ∈ L_3, ε ∉ L_2; 2 = −i(1 + i)² | holds; level, decode, silence, pad are stated at every p | none |
| Summary, "whose interfaces it proves" | interfaces §§2.1, 2.5–2.13 of the base roadmap against the sections here | only §2.1 is proved here | overclaim in commentary | C01, C02 |

Supplier citations of the `*Needs:*` lines (every section is new):

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | PressureLawsAndTaggedPackets §1.1 | yes, open head | yes | scenes, frames, cells |
| 1.1 | PressureLawsAndTaggedPackets §1.3 | yes | yes | the seven laws, symbols, words; all laws are on cells |
| 1.1 | MetricUltraproductsOfNormedRings §1.2 | yes, open head | yes | norm formula along every filter |
| 1.1 | MetricUltraproductsOfNormedRings §1.4 | yes | yes | complete for complete factors, every filter |
| 1.1 | MetricUltraproductsOfNormedRings §1.5 | yes | yes | induced maps |
| 1.1 | MetricUltraproductsOfNormedRings §2.1 | yes | yes | rings |
| 1.1 | MetricUltraproductsOfNormedRings §2.2 | yes | yes | algebras over a fixed ring, norm of scalars |
| 1.1 | MetricUltraproductsOfNormedRings §2.3 | yes | yes | norm ≤ limsup C_i |
| 1.1 | MetricUltraproductsOfNormedRings §2.5 | yes | yes | ‖1‖ ≤ 1, ultrametric, power-multiplicative, identities |
| 1.1 | MetricUltraproductsOfNormedRings §4.2 | yes | yes | for a proper filter, as used |
| 1.1 | MetricUltraproductsOfNormedRings §4.3 | yes | yes | the argument; 1.1 says its class is not that section's |
| 1.2 | §1.1 | yes | yes | realizable |
| 1.2 | PressureLawsAndTaggedPackets §1.1 | yes | yes | slabs, cells |
| 1.2 | PressureLawsAndTaggedPackets §1.2 | yes | yes | mass, moment |
| 1.2 | PressureLawsAndTaggedPackets §1.3 | yes | yes | words |
| 1.2 | PressureLawsAndTaggedPacketsPartII §1.1 | yes, open head | yes | core, shift, Step |
| 1.2 | PressureLawsAndTaggedPacketsPartII §1.2 | yes | yes | configurations, validity, holding, sensors |
| 1.2 | PressureLawsAndTaggedPacketsPartII §1.3 | yes | yes | costs, C_fin |
| 1.2 | ArithmeticTensorProductFormula §1.1 | yes, open head | yes | Gaussian width |
| 1.3 | PressureLawsAndTaggedPacketsPartII §1.4 | yes | yes | means |
| 1.3 | PressureLawsAndTaggedPacketsPartII §1.5 | yes | yes | engines, tapes, chip agreement |
| 1.3 | PressureLawsAndTaggedPacketsPartII §1.13 | yes | yes | modular prices |
| 1.3 | PressureLawsAndTaggedPacketsPartII §3.11 | yes | yes | clause (c) |
| 2.4 | PressureLawsAndTaggedPackets §§1.3 and 1.4 | yes | yes | W(A), D, Deep, lifted projections |
| 2.5 | PressureLawsAndTaggedPackets §§1.4, 1.5 and 2.1 | yes | yes | rules (i)–(ix) |
| 2.11 | PressureLawsAndTaggedPackets §1.4 | yes | yes | W(A) |
| 2.11 | PerfectoidQuotients §0.8 | yes, this pull request | yes | injective ghost map, relation, image |
| 3.6 | IdelicReciprocityCountsAndCyclotomicClassGroups §1.2 | yes, main | yes | clause (e) |
| 3.7 | PressureLawsAndTaggedPackets §1.4 | yes | yes | A_inf |
| 4.9 | PressureLawsAndTaggedPackets §§1.4, 1.5 and 2.1 | yes | yes | branch, Tag, Carries, tag rule |
| 4.10 | PressureLawsAndTaggedPackets §§1.4, 1.5 and 2.1 | yes | yes | signal, Quiet, Tag, forward |

Downstream use: PrismAPI (3.7, 3.8), 6 clauses: Galois number field → Mathlib `NumberField`, `IsGalois`; v : K → ℂ_p → Mathlib `PadicComplex`; A_inf → `IsAinf` with PressureLawsAndTaggedPackets §1.4; R ⊗ O_K → Mathlib `TensorProduct`; Frob_v, Unram, diffLog → Conventions and `Suggested.lean`; the conditions → 3.7. Stated in Lean.

Downstream use: WAPI (4.9(d)), 4 clauses: scene and prime → PressureLawsAndTaggedPackets §1.1; worlds → its §1.5; world rules → its §2.1, proved in 2.5; tag rule → its §2.1, proved in 4.9(b) with 3.8. Not statable: the carriers are another roadmap's.

Downstream use: Arenas from modular prices (1.3(c)), 4 clauses: modular prices → PressureLawsAndTaggedPacketsPartII §1.13; costs → its §1.3; chip agreement → its §§1.5 and 3.11(c); arena → 1.2(b), built in 1.3(a).

Downstream use: Local (4.10(a)), 5 clauses: Galois K, π, r → 3.6(d); forward world → PressureLawsAndTaggedPackets §1.5; W(A) ⊗ O_K and signal → its §1.4; Quiet, Tag → its §1.5; layer structure → 4.10.

- Source locators: 15 of OAI26RHE read at their printed pages (118, 187 to 198, 233, 246), all correct; 34 files of OAI26lib opened at commit 25d68c0 and over 100 cited declaration names found in them.
- Library declarations at the pin: 17 names of Mathlib located and 8 statements read (among them `IsArithFrobAt.exists_of_isInvariant`, `AlgHom.IsArithFrobAt.eq_of_isUnramifiedAt`, `NumberField.not_dvd_discr_iff_isUnramifiedIn`, `pow_sub_one_dvd_differentIdeal`, `WittVector.fontaineTheta`, `isCompact_iff_ultrafilter_le_nhds`) and 2 of Tau Ceti (`Ideal.orderOf_eq_inertiaDeg_of_isArithFrobAt`, `NumberField.Chebotarev.infinite_frobeniusPrimeSet_inter_setOf_inertiaDeg_eq_one`, whose statement is the one the contract gives).
- Cross-roadmap citations resolved: 47 sections of 16 roadmaps (4 at open heads, the rest on main or in this pull request); none missing.
- Supplier additions read: PerfectoidQuotients §0.8, PerfectoidSpaces §§P1.34 and P1.35, RelativeFarguesFontaine §3.10, each at the end of its layer with the old text untouched; their Checks recomputed (ℤ_2; p·[t^(1/p)]; ℚ(i) at 2, 3, 5); the declaration of P1.34 elaborates.
- Dependency check: `depcheck: 106 roadmaps, 481 edges, 0 problem(s)`. Section check: `0 finding(s)`. The roadmap is not in the merge order yet and is placed after PressureLawsAndTaggedPacketsPartII.
- Elaboration of `Suggested.lean`: `declaration uses sorry` at `prismAPI`, nothing else; 17 elaborated signatures compared with the README, no binder lost; no `set_option`, no sorried data; the probe statement of 3.6(a) and (e) elaborates with the file's definitions.
- Filed text: 10 sections compared, with the conventions and the five additions (board issue 40895); departures: none. Beyond the filed text: 1.3(a) and (c), 2.11 as a section, 3.6(d′) and (e′), 4.10(b); the filed need "Part I §13" of §6 is carried as the Mathlib and Tau Ceti declarations.
- Core key: `topic = "math.NT"`, `core = true`; right for number theory.

Overlap check: read PressureLawsAndTaggedPackets, PressureLawsAndTaggedPacketsPartII, PressureLawsAndTaggedPacketsPartXI, PressureLawsAndTaggedPacketsPartXII and NumberFieldArithmetic (completed); nothing shared. Signal models over ℂ_p, W(A), worlds and WAPI as statements: PressureLawsAndTaggedPackets, cited; the instance of WAPI, arenas, prisms, layer structures: this roadmap, and Parts II and XI say so; exact exponents of the different: NumberFieldArithmetic Layer 6, of which 3.6(e′) uses only Mathlib's inequality.

Source independence: 21 passages compared with 2 sources (the 15 locators of OAI26RHE and six passages of 1.1, 2.4, 2.11, 3.8, 4.9, 4.10 against OAI26RHE 3.4.12, 3.4.14, 3.4.16, Definitions 3.76 and 3.117 and the library's docstrings), none shared beyond formulas; largest share OAI26lib, 142 of 153 locators; contents compared with OAI26lib's folders and with OAI26RHE 3.4.10–3.4.17: independent (the folder W is divided between Layers 2 and 4, Layer 3 joins three folders, 2.11 and 3.6 have no counterpart; the order is forced by the needs of 1.3, 2.5, 3.8, 4.9).

Research link: the targets are inputs of the packet estimates in OpenAI's preprint on the Riemann hypothesis for elliptic curves over ℚ (2026, §§3.4.10–3.4.17) and its Lean library; 2.11 ties the ghost ring to Fontaine's A_inf and θ (Bhatt–Morrow–Scholze, Lemmas 3.2–3.4, as PerfectoidQuotients cites them). Rests on the README and both sources.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published and personal mathematics and of fit for OAI26lib (openai/math, unrefereed, read at 25d68c0), which carries arenas, the world rules, PrismAPI and Local at 2; the maintainers ruled this pull request, with layers at every prime, in scope. Field: number theory. No author matches the pull request's.

## Not verifiable

- OAI26lib WBase.lean and W/Digit.lean: the sources service returned no readable text for them. The definitions of W, D and A_inf were checked through PressureLawsAndTaggedPackets §1.4 and through the statements of W/Adic.lean, W/Depth.lean and W/Xi.lean that use them; the declarations of W/Digit.lean named in 2.5 were not seen.
- The files of OAI26lib that the routes of 1.3, 2.5 and 3.8 name for single steps (among them V/Prices, V/Mix, V/Mesh, V/Charge, V/Bit, W/Transport, W/Carry, W/Shell, SD/Base, SD/Surface, SD/Strand, SD/Marker, SD/Nodes, Over/Embeddings) were not opened: the statements they lead to were read in V/Arena.lean, W/Rules.lean and SD/Prism.lean.
- LeanSearch was not available, so the search of the pinned libraries for existing forms of the 17 declarations was by name and by object only (none found).

## Source issues

- none

## For the human reviewers

- Licence: `PrismData`, `Prism` and `PrismAPI` of `TauCetiRoadmap/PressureLawsAndTaggedPacketsPartIII/Suggested.lean` agree field by field, in names and statements, with `PrismRaw`, `WPrism` and `PrismAPI` of openai/math, lean/OAI/NumberTheory/RankCircuits/Prism.lean; `Unram`, `frobeniusAt`, `diffLog` with Place/Frobenius.lean.
- Not tested: of the source with the largest share, OAI26lib, the files WBase.lean and W/Digit.lean could not be read.
