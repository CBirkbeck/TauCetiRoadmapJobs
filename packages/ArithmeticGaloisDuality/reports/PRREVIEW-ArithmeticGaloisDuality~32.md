# Review of ArithmeticGaloisDuality (pull request #6704 at 9c74256)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 91 changed lines since `2eed295`. The folder's text is the one the previous review read; §D7.6a (limits, duality, structure and the end of the lattice sequence for the `Ш` kernels of a `ℤ_p`-lattice), its two Checks, its three source locators and the five sections it cites were checked again from the texts, and nothing in it is false or unsupported. Accepted with no finding, one small correction (the description does not say that a family roadmap on `main` states and claims the same duality until the originating pull request merges) and two format notes. One fact is left for the human reviewers.

## C01 — The description lists two statements that `main` will hold twice until #3027 merges, and omits the third: the duality of §D7.6a

A reader of the description learns that LengthBoundsInPadicFamilies §1.7a and BernoulliBoundsForClassGroupEigenspaces 9.8 (a) overlap sections added here "until that change merges", and would conclude that these are the only such cases. HeckeIdealsAndTaylorWilesRelations on `main` is a third. Its 10.1 defines `Ш²_S(F, T)` by the same kernel and states, in its (a)–(c), the limits (for `Σ = S`), the perfect pairing `Ш¹_S(F, T^D) × Ш²_S(F, T) → ℚ_p/ℤ_p` with real places included, and the finite generation, which are (a)–(c) of §D7.6a; its text says these are "statements of this roadmap" and its ownership paragraph says "It owns 3.13a, 4.2a, 9.9 and 10.1". The scope paragraph of this README now claims "the `Ш` kernels with lattice and divisible coefficients and their duality" (line 7570). At the head of #3027 the family roadmap's 10.1 carries a line `*Corollary of:* ArithmeticGaloisDuality §D7.6a` and keeps as its own the kernels with `Σ ≠ S`, the lengths and the functoriality; none of that is in this pull request.

The owner is ArithmeticGaloisDuality (the family roadmap says its Layer 10 extends it), so nothing in §D7.6a changes. The description would be right with one more sentence beside the two it has, for example: "HeckeIdealsAndTaylorWilesRelations states on `main`, in its 10.1 (a)–(c), the duality of the `Ш` kernels of a lattice and claims 10.1 in its ownership paragraph; the case `Σ = S` is ArithmeticGaloisDuality §D7.6a. #3027 makes 10.1 a corollary of §D7.6a; until that change merges, both roadmaps state it." Carrying #3027's `*Corollary of:*` line and ownership sentence for 10.1 into this pull request would also do.

## N01 — In the source list of §D7.6a (line 6230), Milne's Theorem 4.10 (a) is cited at p. 56; the theorem opens on printed p. 56 but part (a) is on printed p. 57. "pp. 56–57" would be exact.

## N02 — Untouched text: Layer D7, *Module-derived limits and the explicit tower API* and its echoes (lines 4623–4624, 4646, 7685–7686, 7928) name `Tower.toModuleFunctor`, `Tower.limComparison` and `Tower.limOneComparison` without their namespace; at the pin they are `TauCeti.CompactCoefficients.Tower.*` (file `TauCeti/Algebra/Category/ModuleCat/Tower/AddCommGroup.lean`).

## Previous findings

The previous review had no finding and no small correction; its two format notes:

- N01, not repaired: "Theorem 4.10 (a), p. 56" still stands at line 6230 (changed text); written again above as N01.
- N02, not repaired: the three tower names still lack their namespace (untouched text the change does not affect); written again above as N02.

<details><summary>What was checked</summary>

The worker's automatic checks all passed at this head; their one note is about the form of the import header and is not a remark. The elaboration of `Suggested.lean` (unchanged by this pull request) gives 12 `sorry` warnings and no other message. The dependency check shows no upward or cyclic edge. Since the head the previous review read, the pull request changed only another of its own folders; this folder's text is the same, and it was reviewed again from the sources rather than carried over. The pull request changes nothing outside its own roadmap folders. §D7.6a is also at the head of the originating pull request, with the same heading and id; the description says this part merges first. Nekovář, Proposition 5.4.3 (i) was read only as Lim's introduction quotes it, which is how §D7.6a cites it.

</details>

## Verified sound

| Statement | Instances tried | Computed: one side | Computed: other side | Result |
|---|---|---|---|---|
| (a) `Ш¹_S(F,W) = colim Ш¹_S(F,W[pⁿ])`, `Ш²_S(F,T) = lim Ш²_S(F,T/pⁿ)` | `S` finite; real place at `p = 2` | filtered colim exact, finite `⊕_{v∈S}` commutes; transition maps need not be injective | `lim¹` of finite `H¹(T/pⁿ)` is 0, so `H²(T)=lim H²(T/pⁿ)`; `H²(ℝ,T)=T^σ/NT` likewise; `ker` commutes with `lim` | holds |
| (b) `Ш²_S(F,T) ≅ Ш¹_S(F,T^D)^*` | `M = T^D[pⁿ]`, `M^D = T/pⁿT` | `Hom(T/pⁿ, μ_{pⁿ}) = Hom(T,ℚ_p/ℤ_p)(1)[pⁿ] = T^D[pⁿ]`; inclusion dual to projection | `(colim Ш¹(T^D[pⁿ]))^* = lim Ш¹(T^D[pⁿ])^* = lim Ш²(T/pⁿ)` by R02.4.3 (a) and `⟨f_*a,b⟩=⟨a,f^D_*b⟩` | holds |
| (b) against Milne 4.10 (a) | which factor carries `Ш¹` | Milne: `Ш¹_S(K,M) × Ш²_S(K,M^D)` (MilneADT lines 2142–2144) | README: `Ш¹` on `T^D[pⁿ]`, `Ш²` on `T/pⁿT` | agree |
| (c) structure, finiteness | `R = ℤ_p`, `E = ℚ_p/ℤ_p` | `Ш²(T) ⊆ H²(G_S,T)`, f.g.; `Ш¹(W) ⊆ H¹(G_S,W)`, cofinitely generated | dual of f.g. is cofinite type; finite ↔ finite under (b) | holds |
| (d) end of lattice sequence | `F = ℚ`, `p = 3`, `S = {3,61,∞}`, `T = ℤ₃(1)` | ranks: `H²(G_S,ℤ₃(1))` 1 (`#S_f − 1`), local `1 + 1 + 0`, `H⁰(ℚ₃/ℤ₃)^* = ℤ₃` rank 1 | `0 − 1 + 2 − 1 = 0`, with `Ш² = 0` from Check 2 | exact, consistent |
| (d) general | limit of last rows for `T/pⁿT` | finite groups, `lim` exact; `P²` finite level `= ⊕ H²(F_v,M)`, `Ĥ² = H²` at real places | `lim H⁰(T^D[pⁿ])^* = (colim H⁰(T^D[pⁿ]))^* = H⁰(T^D)^*` | holds |
| Check 1 (`p = 2`, real place) | `T = ℤ₂(e+1)`, `e` even, odd | `T^D = ℚ₂/ℤ₂(−e)`, conjugation `(−1)^e`; even: `ker N = A[2]`, `(σ−1)A = 0`, so `ℤ/2` | odd: `N = 0`, `(σ−1)A = 2A = A`, so `0` | true |
| Check 2 (cube modulo 61) | `3` modulo `61` | `3⁴ = 81 ≡ 20`, `3⁵ ≡ 60 ≡ −1`, `3¹⁰ ≡ 1`, `3²⁰ ≡ 1`; `61 ≡ 1 mod 3` | cubic character: `χ(3) = 1`, unramified at 3, so trivial at 3; ramified at 61 | true |
| Check 2 (`Ш¹_S(ℚ,ℚ₃/ℤ₃) = 0`) | `S = {3,61,∞}` | trivial at each `v ∈ S`, unramified outside `S` | everywhere unramified character of `G_ℚ` is trivial | true |
| Seeded: *Restricted products of local cohomology and `Ш^r_S`* (cited by §D7.6a) | Milne I §4 | `P^r_S` MilneADT line 2087, Lemma 4.8 line 2096, both printed p. 55; `P^r = ⊕` for `r ≠ 0,1` line 2094 | README: restricted product, `β^r`, `Ш^r_S = ker β^r`, Tate groups at archimedean places | agree |
| Seeded: *Poitou–Tate duality and the nine-term exact sequence* (cited) | Milne Thm 4.10 | theorem opens line 2139 (printed p. 56), parts (a)–(c) and the sequence lines 2142–2156 (p. 57); alternative for first half line 2326 (p. 62) | README (a)–(c), order of `M` a unit in `R_{K,S}`, `S` possibly infinite | agree |
| Seeded: *Finiteness of Galois cohomology with restricted ramification* (cited) | Milne Cor. 4.15 | MilneADT line 2330, printed p. 62: `S` finite, order a unit | README the same; `T/pⁿT` qualifies since `S ⊇ S_p` | agree |
| N01: Milne Theorem 4.10 (a) | page | head of theorem line 2139, printed p. 56 | part (a) line 2142, printed p. 57 (line 2141) | off by one |
| Lim, Theorem 4.2.6 | bounded complexes, `p = 2` | Lim2012 lines 1293–1294: the morphism of triangles is an isomorphism; line 26: the case without "`p` odd" is this theorem | README: duality for complexes with compact support, (b) its statement on kernels | supports |
| Nekovář 5.4.3 (i) as Lim quotes it | — | Lim2012 line 47 attributes the introduction's theorem to that proposition | README says "as quoted in the introduction of Lim's paper" | agree |
| Kolster–Movahhedi §1, p. 41 | `T = ℤ_p(i)`, `i ≥ 2` | KM2000 lines 234–238 (printed p. 41, §1 opens line 108): wild kernel as kernel on `H²`, sequence ending in dual of `H⁰(F, ℚ_p/ℤ_p(1−i))` | hypothesis "p odd or `√−1 ∈ F`" line 128 (p. 38); `T^D = ℚ_p/ℤ_p(1−i)` | agree |
| C01: family 10.1 on `main` against §D7.6a | (a)–(c) on each side | HeckeIdealsAndTaylorWilesRelations README on `main`, lines 663, 674–681, 695, 772 | this README lines 6183–6200, 7570; at the head of #3027 the family's 10.1 has `*Corollary of:*` §D7.6a | same statements, two claims between the merges |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §D7.6a | DerivedModuleAlgebra §1.M.1 | yes, on `main` (*Matlis duality for arithmetic coefficients*) | yes | complete Noetherian local `R` with finite residue field; `R = ℤ_p`, hull `ℚ_p/ℤ_p`; f.g. ↔ cofinite type, biduality on both |
| §D7.6a | §R02.4.3 *Poitou–Tate duality and the nine-term exact sequence* | yes, line 3062 | yes | part (a), the last row of (b), naturality in `M` |
| §D7.6a | Layer R02.4 *Restricted products of local cohomology and `Ш^r_S`* | yes, line 2853 | yes | `Ш^r_S = ker β^r`, `P² = ⊕` for finite `M` |
| §D7.6a | Layer R02.4 *Finiteness of Galois cohomology with restricted ramification* | yes, line 3242 | yes | `S` finite, order a unit in `R_{K,S}` |
| §D7.6a | §D7.6 *Poitou–Tate for lattices and rational coefficients* | yes, line 5970 | yes | the setting, the Milnor sequence with vanishing `lim¹`, the lattice sequence |

- Source locators checked against the text: 8 (Milne `P^r_S` and Lemma 4.8, Theorem 4.10, end of its proof, Corollary 4.15; Lim Theorem 4.2.6 and the introduction; Kolster–Movahhedi pp. 38 and 41).
- Library declarations opened: `TauCeti.CompactCoefficients.Tower.toModuleFunctor` and `.limOneComparison` (`TauCeti/Algebra/Category/ModuleCat/Tower/AddCommGroup.lean`).
- Cross-roadmap citations resolved: 1 outward (DerivedModuleAlgebra §1.M.1 on `main`), 4 internal; inward, HeckeIdealsAndTaylorWilesRelations 10.1 read on `main` and at the head of #3027.
- Record of layers: 8 layers at the merge base, the same ids and titles at the head; one heading added (§D7.6a), none removed; the 3 deleted lines are two sentences rewritten with every earlier item kept; Lean declarations unchanged.
- Dependency check: `depcheck: 39 roadmaps, 147 edges, 0 problem(s)`.
- Elaboration of `TauCetiRoadmap/ArithmeticGaloisDuality/Suggested.lean`: 12 `sorry` warnings, no other message; the file is unchanged, so no signature was compared again; §D7.6a adds no headline (the overview is unchanged, and the module docstring already names lattice Poitou–Tate as not statable at the pins).
- Changes outside the folder: none beyond the pull request's own roadmap folders.
- The pull request's text: the bullet "ArithmeticGaloisDuality §D7.6a: Poitou–Tate duality for the `Ш` kernels of a lattice" and "It cites nothing outside main and itself" agree with the head; the omission is C01.

Downstream use: `Ш²_S(F,T) ≅ Ш¹_S(F,T^D)^*` for a lattice `T` over a number field, 6 clauses: number field `F`, finite `S ⊇ S_p ∪ S_∞` and ramification → §D7.6; continuous `H²(G_{F,S},T)` and local `Ĥ²` → §D7.6 and the modified real groups of R02.4.2; `Ш¹` of discrete `T^D` → §D7.6a with *Restricted products*; finite-level pairing → §R02.4.3 (a); passage to limits → §D7.6 Milnor sequence and (a); biduality → DerivedModuleAlgebra §1.M.1.

Overlap check: read SelmerIwasawaCohomology, ArithmeticGaloisRepresentations, InverseGaloisAndArithmeticFundamentalGroups; nothing shared with them (SelmerIwasawaCohomology on `main` has no `Ш²` of a lattice). Outside those lists: the `Ш` kernels of a lattice and their duality are shared with HeckeIdealsAndTaylorWilesRelations 10.1 on `main`, owner ArithmeticGaloisDuality §D7.6a, the family roadmap citing it as a corollary at the head of #3027 (C01); IntegralIwasawaTheory §10.5a (same pull request, earlier in the order) defines the kernels of `ℤ_p(i)` for `S = S_p ∪ S_∞` and pairs them through its own §2.0, a special case that it rightly does not take from here. No open pull request drops or alone defines an id this README cites; the conflicts listed with #3027 are in other folders, and the pull request marking the core roadmaps merges cleanly.

Source independence: changed passages only; 5 passages compared with 3 sources (MilneADT, Lim2012, KolsterMovahhedi2000), longest shared run 3 words; none shared. The changed passage has 4 locators, one each for MilneADT, Lim2012, Nekovář and KolsterMovahhedi2000. The arrangement was not compared, since the change adds, removes and reorders no layer.

Research link: §D7.6a is the kernel form of Poitou–Tate duality for `ℤ_p`-lattices: Tate's finite-level theorem (Milne 2006, I.4.10) passed to the limit, as in the derived duality of Nekovář (2006) and Lim (2012); for `T = ℤ_p(i)`, (d) is the étale wild kernel sequence of Kolster–Movahhedi (2000). Rests on README §D7.6a and the three texts read.

## Not verifiable

- Nekovář, *Selmer complexes*, Proposition 5.4.3 (i): not opened; read only as Lim's introduction quotes it (Lim2012 line 47), which is how §D7.6a cites it.
- The numbering of the published version of Lim's paper against arXiv v3, which the README links: only arXiv v3 was read.

## Source issues

- none

## For the human reviewers

- After this merge and until #3027 merges, `main` states the lattice `Ш` duality twice: ArithmeticGaloisDuality §D7.6a and HeckeIdealsAndTaylorWilesRelations 10.1 (a)–(c), whose ownership paragraph claims 10.1. Whether that interval is acceptable is yours to decide (C01).
