# Review of FiniteGroupLatticeAnyons (pull request #6729 at d9e233c)

**Verdict:** needs changes

**Summary.** Needs changes, for one mathematical point: section 3.1 defines τ as a functional on the ribbon algebra, and for that object the integral identities it is asked to satisfy are false; the source's τ is an element of the ribbon algebra. Every other formula, count and locator sampled agrees with Kitaev's text and with the suppliers on main. There are three small corrections (the two Lean theorems close by `simp`, the module docstring names no headline theorem, two `*Needs:*` lines credit Mathlib with things it lacks) and one format note. Two points are left for the human reviewers.

## R01 (P2) — The τ of 3.1 is written as a functional on the ribbon algebra, and that functional satisfies no integral identity

An implementer who builds what line 258–259 says gets an object for which the next target ("their integral identities") is false and the cleanup expansion (49)–(50) cannot be written.

The text reads "the dual functional τ(F^(h,g))=|G|⁻¹δ_(g,1), their integral identities". In [K] (47), τ is an element of the ribbon algebra, `τ = |G|⁻¹ Σ_h F^(h,1)`; the numbers `|G|⁻¹δ_(1,g)` are its coefficients on the basis `F^(h,g)`, equivalently its values on `D_(h,g)` under the pairing of F with D. That element is a two-sided integral: by (25), `F^(h',g')·τ = δ_(g',1) τ`, which is (48). The functional on F with values `|G|⁻¹δ_(g,1)` is instead `|G|⁻¹` times the counit of F, (28). With 2.2's coproduct, `(id⊗τ)Δ(F^(h,g)) = |G|⁻¹F^(h,g)`, whereas an integral would give `τ(F^(h,g))·1 = |G|⁻¹δ_(g,1)Σ_k F^(1,k)`; for G = C₂ and (h,g) = (1,1) the two sides are `½F^(1,1)` and `½(F^(1,1)+F^(1,s))`. The functional on F that is an integral is evaluation against C, with values `|G|⁻¹δ_(h,1)`, by (45).

Smallest change: "the dual element `τ=|G|⁻¹Σ_h F^(h,1)` of the ribbon algebra (as a functional on the local algebra, `τ(D_(h,g))=|G|⁻¹δ_(g,1)`)".

## C01 — Both theorems of `Suggested.lean` close in one tactic and repeat the Check of 4.2

`magneticBraid_preservesProduct` closes with `simp [magneticBraid]` and `magneticBraid_yangBaxter` with `simp [braidLeft, braidRight, mul_assoc]` (elaborated on a copy at the pins). They hold in every group by unfolding, they are the general form of the Check of 4.2 (product preservation and Yang–Baxter on the 216 triples of S₃), and they mention none of the roadmap's objects (no lattice, Hamiltonian, ribbon or module). As acceptance tests they ask an implementer for nothing. Either mark them in their docstrings as sanity checks on the convention (58), or leave them to the README Check.

## C02 — The module docstring of `Suggested.lean` does not say which headline theorems are not statable, or what each lacks

The README's headlines are: the orbit basis and dimension of the ground space (1.1), the two-site and n-site bases with Gram matrix `|G|⁻¹δδ` (3.1), the sector decomposition with its commutant (3.2), and the identification of ribbon interchange with `c_K` (4.2). None is stated in the Lean file. That is right at the pins, since no finite cellulation carrier, no finite-group double and no ribbon operator exists there, but the docstring only says that these are "construction targets in the README". Name the four theorems and, for each, the missing carrier.

## C03 — Two `*Needs:*` lines credit Mathlib with objects the pinned Mathlib does not have

The `*Needs:*` of 4.2 (line 369) lists "Mathlib … native braid-group presentations". The pinned Mathlib has no braid group; the pinned Tau Ceti has one, `TauCeti.BraidGroup` with the Artin presentation `TauCeti.BraidWordGroup` (`TauCeti/KnotTheory/BraidWord/Group.lean`). Cite that. The `*Needs:*` of 2.1 and 3.2 (lines 203, 308) list Mathlib "matrix coefficients" of representations, which the pinned Mathlib also lacks; 2.1 itself says the matrix-coefficient API is built there, so 3.2 should cite §2.1 for it and 2.1 should drop it from the Mathlib list.

## N01 — Lean form

The namespace is `FiniteGroupLatticeAnyons` (the house form is `TauCetiRoadmap.FiniteGroupLatticeAnyons`); `braidLeft`, `braidRight` and both theorems have no docstring; the README names none of the five declarations, so the prose of 4.2 cannot be matched to them.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Conventions: gauge action and face word | edge v→w, face word from base v | `z↦a_w z a_v⁻¹` is L⁺ at head, L⁻ at tail ([K] after (10)); left face gives T⁻, so `h_m=z⁻¹` along the boundary; word ↦ `a_v h a_v⁻¹` | agrees | none |
| 0.1 cellulations, holonomy | loop edge; edge twice in one face (one-vertex torus) | loop: `z↦gzg⁻¹`; repeated edge: T-product still projects on word = h | agrees | none |
| 0.2 relations, projectors, spectrum | (10), (11), (17) | `A_gB_h=B_(ghg⁻¹)A_g`; `B_1` conjugation-invariant so base-free; spectrum of H in ℕ, gap ≥ 1 | agrees with [K] (9)–(14) | none |
| 1.1 orbit basis and counts | S₃ torus; S₃ genus 2; sphere; abelian | 18 = 6·3 pairs; 8 = 3+2+3 orbits; 486 = 216·(1+1+¼); 116 = 36·29/9; sphere `|G|⁻²·|G|² = 1`; abelian `|G|^(2g)` | agrees | none |
| 1.2 toric code | 2×2 torus (V=4, E=8, F=4) | dim Z¹ = 5 → 32; dim B¹ = 3 → orbits of 8; 4 classes; without flatness 256/4 = 64 terms, norm² 64/8 = 8; [K] (3) has `2^(−(k²−1)/2)`, = 8^(−1/2) at k=2 | agrees | none |
| 2.1 double and modules | (18), (19), (21), (27); S₃, u=(12), v=(13), g=(12) | product, adjoint, counit, coproduct as in [K]; dims 1,1,2,2,2,2,3,3, squares 36; `q_w⁻¹gq_v=(12)∈E`, the printed `q_vq_w⁻¹g=(13)∉E` | agrees; source misprint confirmed | none |
| 2.2 ribbon operators | (24), (26), (51), triangle operators | gluing: `g=g₁g₂`, `h₂=g₁⁻¹hg₁` with `k=g₁` gives the README sum; adjoint `F^(h⁻¹,g)` | agrees | none |
| 3.1 τ | G = C₂, (h,g) = (1,1) | functional reading: `½F^(1,1)` vs `½(F^(1,1)+F^(1,s))`; element reading: `F^(h',g')τ=δ_(g',1)τ` | README's reading fails | R01 |
| 3.1 bases | n = 1, 2; one-site sphere | `G^(V∖s)` transitive on `G^V/G` → dim 1; Gram `|G|⁻¹` consistent with `Σ_g⟨F^(1,g)⟩=1`; `|G|^(2(n−1))` | agrees with (54) | none |
| 3.2 sector decomposition | n = 1, 2, general | n=2: `Σ_d (dim d)² = |G|²`; general: `dim Hom_D(1, D^⊗n) = |G|^(2(n−1))`; n=1: only d = 1 | agrees | none |
| 4.1 `R_K`, `c_K`, centre | `x = B_k`; C₃ labels (1,0), (0,1) | `RΔ(B_k)R⁻¹ = Σ_(ba=k)B_a⊗B_b = Δᵒᵖ(B_k)`; `(Δ⊗id)R=R₁₃R₂₃`; flip∘R gives `h·w⊗v_h`; phase ζ, inverse-transpose 1; G-linear, grade `hk` kept | agrees with (39), (57), Mathlib `HalfBraiding.β : X⊗U≅U⊗X` | none |
| 4.2 magnetic exchange | (a,b), inverse | `(aba⁻¹,a)`; inverse applied: `(b·b⁻¹ab·b⁻¹, b) = (a,b)`; (59) flux 1 | agrees with (58) | none |
| `magneticBraid_preservesProduct`, `magneticBraid_yangBaxter` | one-tactic probe | both close by `simp` with the definitions | padding | C01 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.1 | GeometricTopology §§1.7, 1.7.1 | yes (main) | yes | closed oriented surfaces, genus; polygon/CW model with attaching word |
| 0.1 | QuantumFoundations §6.1 | yes (main) | yes | binary Hilbert tensor product; the finite family over edges is built in 0.1 |
| 1.2 | QuantumErrorCorrection §§1.1–1.2, 2.1–2.3, 3.1–3.3, 4.1–4.2 | yes (main) | yes | on `Fin n → ZMod 2`; the edge reindexing is 1.2's; topological codes are outside that roadmap's scope |
| 2.1 | HopfBraidingAndDoubles §§0.1–0.2, 3.1–3.2 | yes (main) | yes | double on `H⊗H*cop`, any field, any finite-dimensional H |
| 4.1 | HopfBraidingAndDoubles §§1.1–1.2, 3.1–3.2 | yes (main) | yes | braiding `τ∘R` and `Δᵒᵖ=RΔR⁻¹` match `R_K`; inversion adapter `(R_E)₂₁⁻¹` as in §3.1 |
| 4.2 | QuantumFoundations §2.1 | yes (main) | yes | finite outcome laws |

- Source locators checked against the text: 10 Source lines of [K] ((1)–(4), (9)–(14), (15)–(16), (17)–(23), (24)–(44), (45)–(54), (55)–(59)), the three EGNO section numbers by heading.
- Library declarations opened at the pins: `CategoryTheory.HalfBraiding`, `Center`, `Center.braiding` (`Mathlib/CategoryTheory/Monoidal/Center.lean`); `TauCeti.QuantumSpin.inclusion`, `inclusion_inclusion`, `commute_inclusion_inclusion` (`TauCeti/Analysis/CStarAlgebra/QuantumSpin/LocalAlgebra.lean`); `TauCeti.BraidWordGroup`. The two commit hashes in the References equal the pins.
- Cross-roadmap citations resolved: 6 (table above), all on main.
- Dependency check: `depcheck: 39 roadmaps, 137 edges, 0 problem(s)`; no UPWARD or CYCLE line. Nothing changes outside the folder.
- Automatic checks: all passed. Elaboration: `sorry` the only warning (two). `#check` of the five declarations: no binder lost.
- Downstream use: ground-space dimension `dim ker H = #(Hom(π₁Σ,G)/G)`, 4 clauses: cellulation → 0.1; H → 0.2; orbit basis → 1.1; presentation of π₁ → 0.1 with GeometricTopology §1.7.1.
- Downstream use: `L(d₁,…,d_n)≅(⊗U_di*)⊗Hom_D(1,⊗U_di)`, 4 clauses: sites and L(M) → 0.1, 3.1; simple D-modules → 2.1 with HopfBraidingAndDoubles §§3.1–3.2; local action and commutant → 3.2; spanning → 3.1 (τ as in R01).
- Downstream use: interchange = `c_K`, 3 clauses: interchange maps → 2.2, 3.1; `c_K` and the centre → 4.1 with Mathlib `Center.braiding`; sector maps → 3.2. The open roadmap TopologicalQuantumOrderAndSpectralStability cites §§0.1–0.2, 1.1–1.2, 2.2, 4.2, all present. Not statable in Lean at the pins (no carrier), so no trial statement was written.

Overlap check: read TopologicalQuantumOrderAndSpectralStability, TopologicalQuantumComputationAndBraidUniversality, HopfBraidingAndDoubles; the two open roadmaps name this one as owner of the lattice model and consume it; the abstract double, its centre equivalence and R-matrix dictionary are owned by HopfBraidingAndDoubles and cited here; nothing has two owners.

Source independence: 14 passages compared with 1 source ([K]), none shared (the README states formulas and targets, the source's sentences do not recur); largest share K, 10 of 10 Source lines; contents compared with K: independent (Layer 1.2 ↔ §§1–2 out of the source's order, 4.1 draws on §5.3 and §6, 3.2 on §4, §5.4 and §6, 0.1 and the topology bridge of 1.1 have no counterpart; the remaining order is forced by the `*Needs:*` lines).

Research link: The targets are the constructions of Kitaev's quantum double model (Kitaev 1997), read at the README's Source lines; the open roadmap TopologicalQuantumOrderAndSpectralStability uses its toric-code case for a stability theorem, per that roadmap's README.

## Not verifiable

- [K2] Appendix E: the text was fetched but not compared; no layer statement cites it.
- [EGNO] §§7.14, 8.5, 8.27.13: section headings confirmed; no layer statement rests on them directly.

## Source issues

- **Misprint** in K at §5.1, the sentence after (23), p. 15: the source says the centralizer element is `q_v (q_(gvg⁻¹))⁻¹ g`; it should be `(q_(gvg⁻¹))⁻¹ g q_v` (for S₃, u=(12), v=(13), g=(12) the printed word is (13), outside the centralizer); affects nothing.
- **Gap** in K at (40), footnote 19, p. 20: the source says its geometric argument for `R̄R=1` is not rigorous and offers direct substitution of (39); it should be read as the direct computation; affects the proof.

## For the human reviewers

- Scope: every layer cites one source, [K] (arXiv quant-ph/9707021); its §5.1 describes itself as general arguments with details to verify. The README cites no refereed rigorous treatment of the ribbon and sector theorems.
- The README's last line and the Lean module docstring carry the author's name and e-mail address and name the AI tools used.
