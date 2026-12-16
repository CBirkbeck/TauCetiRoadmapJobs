# Review of ArithmeticGaloisDuality (pull request #6704 at 8118a5d)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 91 changed lines since `2eed295`. The change adds one section, §D7.6a (Poitou–Tate duality for the `Ш` kernels of a `ℤ_p`-lattice: limits, duality, structure and the end of the lattice sequence), and adds a clause for it to the Layer D7 overview, the scope paragraph and the references. Each of (a)–(d) and both Checks was recomputed, the Milne, Lim and Kolster–Movahhedi locators were read at the cited places, and every section §D7.6a cites was opened. Accepted with no finding and no small correction. There are two format notes, both carried over from the review of the same text in the originating pull request: a page off by one in §D7.6a, and one note on untouched text. Nothing is left for a human to decide.

## N01 — In the source list of §D7.6a (line 6230), Milne's Theorem 4.10 (a) is cited at p. 56; the theorem opens on printed p. 56 but part (a) is on printed p. 57. "p. 57" or "pp. 56–57" would be exact.

## N02 — Untouched text: Layer D7, *Module-derived limits and the explicit tower API* and its echoes (lines 4623–4624, 4646, 7685–7686, 7928), name `Tower.toModuleFunctor`, `Tower.limComparison` and `Tower.limOneComparison` without their namespace; at the pin they are `TauCeti.CompactCoefficients.Tower.*` (file `TauCeti/Algebra/Category/ModuleCat/Tower/AddCommGroup.lean`), and the neighbouring lines give full names.

## Previous findings

The previous review (of the same §D7.6a text in the originating pull request) had no finding and no small correction; its two format notes:

- N01, not repaired: "Theorem 4.10 (a), p. 56" still stands at line 6230 (changed text); written again above as N01.
- N02, not repaired: the three tower names still lack their namespace (untouched text, not affected by the change); written again above as N02, titled as a remark on untouched text.

<details><summary>What was checked</summary>

The worker's automatic checks all passed at this head; the only note is about form (a bare `import Mathlib`), which is not a remark. The elaboration of `Suggested.lean` (unchanged by this pull request) gives 12 `sorry` warnings and no other message. The dependency check shows no upward or cyclic edge. The pull request changes nothing outside its own roadmap folders. §D7.6a at this head is word for word the text at the head of the originating pull request, which also changes this roadmap; the description gives the merge order (this part first). Nekovář, Proposition 5.4.3 (i) was read only as Lim's introduction quotes it, which is how §D7.6a cites it.

</details>

## Verified sound

| Statement | Instances tried | Computed: one side | Computed: other side | Result |
|---|---|---|---|---|
| (a) `Ш¹_S(F,W) = colim Ш¹_S(F,W[pⁿ])`, `Ш²_S(F,T) = lim Ш²_S(F,T/pⁿ)` | `S` finite; real place `p = 2`; kernels vs limits | colim exact, finite `⊕_{v∈S}` commutes; `lim` left exact, so `ker` commutes | `H²(T) = lim H²(T/pⁿ)`: `lim¹ H¹(T/pⁿ)=0` (finite); `Ĥ²(ℝ,T)=lim Ĥ²(ℝ,T/2ⁿ)` likewise | holds |
| (b) `Ш²_S(F,T) ≅ Ш¹_S(F,T^D)^*` | `T^D[pⁿ] = Hom(T/pⁿ, μ_{pⁿ})`; dual of inclusion | `(colim Ш¹(T^D[pⁿ]))^* = lim Ш¹(T^D[pⁿ])^*` | `= lim Ш²(T/pⁿ)` by R02.4.3 (a) and naturality `⟨f_*a,b⟩=⟨a,f^D_*b⟩` | holds |
| (b) read off the lattice sequence | exactness at `H¹(T^D)^*`, `H²(T)` | `Ш²(T) = im(H¹(T^D)^* → H²(T)) = coker(P¹(T) → H¹(T^D)^*)` | `= (ker(H¹(T^D) → P¹(T^D)))^* = Ш¹(T^D)^*` | agree |
| (b) unbounded exponent is real | `F = ℚ`, `T = T_pE`, rank `E(ℚ) = 2`, `p` odd | `E(ℚ)⊗ℚ_p/ℤ_p = (ℚ_p/ℤ_p)² → E(ℚ_p)⊗ℚ_p/ℤ_p = ℚ_p/ℤ_p` | kernel ⊇ `ℚ_p/ℤ_p` lies in `Ш¹_S(ℚ,E[p^∞])`; so `Ш²_S(ℚ,T_pE)` has positive rank | the Matlis remark is needed |
| (c) structure, finiteness | `H¹(W)[p]` vs `H¹(W[p])` | `0 → H⁰(W)/p → H¹(W[p]) → H¹(W)[p] → 0`, finite | `Ш²(T) ⊆ H²(T)`, compact with `H²(T)/p ↪ H²(T/p)` finite ⇒ f.g. | holds |
| (d) end of lattice sequence | `F = ℚ`, `p = 3`, `S = {3,61,∞}`, `T = ℤ₃(1)` | `H²(G_S,ℤ₃(1)) ≅ T₃Br(ℤ_S) = ℤ₃` (Cl trivial) | `→ ℤ₃ ⊕ ℤ₃ ⊕ 0 → H⁰(ℚ₃/ℤ₃)^* = ℤ₃ → 0`, kernel `0` | exact, matches Check |
| Check 1 (`p = 2` real place) | `e` even / odd, `T = ℤ₂(e+1)` | `T^D = ℚ₂/ℤ₂(−e)`; even: `ker N = A[2]`, `(σ−1)A = 0` → `ℤ/2` | odd: `N = 0`, `(σ−1)A = 2A = A` → `0` | true |
| Check 2 (`3²⁰ ≡ 1 mod 61`) | cubic character of conductor 61 | `3⁵ = 243 ≡ −1`, so `3¹⁰ ≡ 1`, `3²⁰ ≡ 1 (mod 61)`: 3 is a cube | χ(Frob₃)=1, trivial at ∞ (order 3); ramified at 61, so not in `Ш¹_S` | true |
| Check 2 (`Ш¹_S(ℚ,ℚ₃/ℤ₃)=0`) | `S = {3,61,∞}` | locally trivial at `S`, unramified outside `S` | unramified everywhere ⇒ trivial (Minkowski) | true |
| Seeded: *Restricted products of local cohomology and `Ш^r_S`* (cited by §D7.6a) | Milne I §4, `P^r_S` and Lemma 4.8, p. 55 | MilneADT line 2087 (`P^r_S`), line 2096 (Lemma 4.8), printed p. 55 (line 2070) | README: p. 55; Tate groups at archimedean places, as §D7.6a uses | agree |
| R02.4 *Finiteness ... restricted ramification* (cited) | Milne Cor. 4.15, p. 62 | MilneADT line 2330, printed p. 62 (line 2321) | README: Corollary 4.15, p. 62; `#M` unit in `R_{K,S}`: `T/pⁿ`, `S ⊇ S_p` | agree |
| N01: Milne Theorem 4.10 (a) | page check | theorem opens MilneADT line 2139, printed p. 56 | part (a) line 2142, printed p. 57 (line 2141) | off by one |
| Lim Theorem 4.2.6 | setting `Λ = ℤ_p`, `M = T` compact | Lim2012 lines 1293–1300: triangles isomorphic for bounded complexes in `C_{Λ,G_{F,S}}` | intro line 26: covers `p = 2` with real places; lines 448–450 compact `Λ`-modules | supports (b), (d) |
| Kolster–Movahhedi §1, p. 41 | `T = ℤ_p(i)`, `i ≥ 2` | KM2000 line 234: `WK^ét = ker(H²(O_S,ℤ_p(i)) → ⊕H²(F_v,ℤ_p(i)))`; lines 237–238 sequence | p. 38 (line 128): `K^ét = H²` needs `p` odd or `√−1 ∈ F`, as README says | agree |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §D7.6a | DerivedModuleAlgebra §1.M.1 | yes, on `main` (heading *Matlis duality for arithmetic coefficients*) | yes | complete Noetherian local `R`, finite residue field; `R = ℤ_p`, `E = ℚ_p/ℤ_p`; f.g. ↔ cofinite type, biduality |
| §D7.6a | §R02.4.3 *Poitou–Tate duality and the nine-term exact sequence* | yes, line 3062 | yes | part (a) for finite `M` with `#M` a unit in `R_{K,S}`; naturality in `M` stated |
| §D7.6a | R02.4 *Restricted products of local cohomology and `Ш^r_S`* | yes, line 2853 | yes | `Ш^r_S = ker β^r`, Tate groups at archimedean places; finite `S` ⇒ `P^r_S` finite |
| §D7.6a | R02.4 *Finiteness of Galois cohomology with restricted ramification* | yes, line 3242 | yes | finite `S`, `#M` a unit; `T/pⁿT` qualifies since `S ⊇ S_p` |
| §D7.6a | §D7.6 *Poitou–Tate for lattices and rational coefficients* | yes, line 5970 | yes | setting `F, S, T, V, W, T^D`; Milnor sequence with `lim¹ = 0`; lattice sequence |

- Source locators checked against the text: 7 (Milne Theorem 4.10, Lemma 4.8 with `P^r_S`, Corollary 4.15; Lim Theorem 4.2.6 and the introduction's quotation of Nekovář; Kolster–Movahhedi pp. 38 and 41).
- Library declarations opened: `TauCeti.CompactCoefficients.Tower.toModuleFunctor`, `.limComparison`, `.limOneComparison` (`TauCeti/Algebra/Category/ModuleCat/Tower/AddCommGroup.lean`); the leads of the signature scan on `Suggested.lean` (carriers `maxUnramifiedOutside`, `galoisGroupS`, `GlobalFunctionField.Completion`, and `tate_vanishing`) read: a carrier whose body does not use `[NumberField K]` loses nothing by dropping it, and `tate_vanishing` stays true without the scalar tower (`F` is still finite over `𝔽_q(t)`).
- Cross-roadmap citations resolved: 1 (DerivedModuleAlgebra §1.M.1 on `main`), plus 4 internal citations.
- Record of layers: 8 layers at the merge base, the same ids and titles at the head; one heading added (§D7.6a), none removed; the 3 deleted lines are two sentences rewritten with every earlier item kept; Lean declarations unchanged.
- Dependency check: `depcheck: 38 roadmaps, 154 edges, 0 problem(s)`.
- Elaboration of `TauCetiRoadmap/ArithmeticGaloisDuality/Suggested.lean`: 12 `sorry` warnings, no other message; the file is unchanged, and §D7.6a adds no headline (the overview is unchanged; the module docstring already names lattice Poitou–Tate as not statable at the pins).
- Changes outside the folder: none beyond the pull request's own roadmap folders.
- The pull request's text: the bullet "ArithmeticGaloisDuality §D7.6a: Poitou–Tate duality for the `Ш` kernels of a lattice" and "It cites nothing outside main and itself" agree with the head (its one outside citation, DerivedModuleAlgebra §1.M.1, is on `main`).

Downstream use: `Ш²_S(F,T) ≅ Ш¹_S(F,T^D)^*` for a lattice `T` over a number field, 6 clauses: number field `F`, finite `S ⊇ S_p ∪ S_∞` → §D7.6 setting; continuous `H²(G_{F,S},T)` and local `Ĥ²` → §D7.6 and the modified groups of R02.3; `Ш¹` of discrete `T^D` → definition in §D7.6a with R02.4 *Restricted products*; finite-level pairing → §R02.4.3 (a); passage to limits → §D7.6 Milnor sequence and (a); biduality on f.g./cofinite modules → DerivedModuleAlgebra §1.M.1.

Overlap check: read SelmerIwasawaCohomology, ArithmeticGaloisRepresentations, InverseGaloisAndArithmeticFundamentalGroups. SelmerIwasawaCohomology owns Poitou–Tate for Selmer groups (§§2.19–2.20) and says it consumes ArithmeticGaloisDuality's duality without restating it; the other two only consume Layer R02.4. Two objects are shared with roadmaps outside those lists. First, the `Ш²` kernel of `ℤ_p(i)`, `p` odd, which IntegralIwasawaTheory §10.5a (same pull request, earlier in the merge order) defines and pairs with `Ш¹` through its own §2.0: the general statement's owner is ArithmeticGaloisDuality §D7.6a, and IntegralIwasawaTheory, being earlier, rightly derives its special case from its own §2.0. Second, ArithmeticKTheory §6.9's `cohomologicalWildKernel` (later in the order), a specialisation through SelmerIwasawaCohomology. No open pull request drops or alone defines an id this README cites; the pull request marking the core roadmaps merges cleanly with this one.

Source independence: changed passages only; 5 passages compared with 3 sources (MilneADT, Lim2012, KolsterMovahhedi2000), longest shared run 3 words ("kernels of localisation", with Lim's introduction); none shared beyond that. The changed passage has 4 locators, one each for MilneADT, Lim2012, Nekovář and KolsterMovahhedi2000. The README-wide share was not recounted and the contents were not compared, since the change adds, removes and reorders no layer.

Research link: §D7.6a is the kernel form of Poitou–Tate duality for `ℤ_p`-lattices: Tate's finite-level theorem (Milne 2006, I.4.10) passed to the limit, read off the derived duality of Nekovář (2006) and Lim (2012); for `T = ℤ_p(i)` its sequence (d) is the étale wild kernel sequence of Kolster–Movahhedi (2000). Rests on README §D7.6a and the three texts read.

## Not verifiable

- Nekovář, *Selmer complexes*, Proposition 5.4.3 (i): not opened; read only as Lim's introduction quotes it (Lim2012 line 47), which is how §D7.6a cites it.
- The numbering of the published version of Lim's paper against arXiv v3, which the README links: only arXiv v3 was read.

## Source issues

- none

## For the human reviewers

- none
