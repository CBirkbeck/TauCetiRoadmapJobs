# Review of KacMoodyPartII (pull request #3308 at 9d47f32)

**Verdict:** accepted

**Summary.** Accepted: no finding. The material added since the last reviewed head (the identification of the two copies of `f`, the uniqueness of `V(λ)` and the kernel of `U⁻ → V(λ)` in 1.2, Lusztig's form on `V(λ)` in 1.4, the base-`vᵢ` toral binomials of 5.2, the sub-datum item of 5.5, the integral triangular decomposition in 6.3) was recomputed and is sound, and both corrections of the previous review are repaired. There are one small correction (the description was written for an earlier head) and two format notes, none blocking. Four points are left to the human reviewers: the finite-type restriction of the integral statements, a statement that KLRAlgebras' open head still proves in parallel, the new Provenance section, and the texts no AI review could read.

## C01 — The description lists the statements of `Suggested.lean` and the consumers as they were two commits ago

A reader of the description alone does not learn that the head has a second consumer, which also owns part of what an earlier head left unowned, nor that the Lean file has two more theorems. The description says `Suggested.lean` "states the Kashiwara embedding, the simplicity of `V(λ)` and the complete reducibility of `O_int`, the existence and uniqueness of Kashiwara's operators […]"; the head also states `exists_kMinusEquivHalf` (0.1, the two copies of `f`) and `exists_linearEquiv_irreducibleIntegrable` (1.2, uniqueness of `V(λ)`), nine theorems in all. It names only QuantumGroupsAtRootsOfUnity as consumer ("`Downstream consumers` lists the exact items […] can cite"), while the head's Summary, Downstream consumers and Scope name KLRAlgebras as a second consumer (of 0.1, 1.2, 3.2, 5.2, 6.4) and as the owner of the freeness of `f_A` and `V_A(λ)` over `ℤ[v, v⁻¹]` for every symmetrizable datum. It does not mention the section "Provenance: existing formalizations outside Tau Ceti" or the two References added with it (Kashiwara–Saito 1997, `lie-lean`).

Text that would be right: add the two theorems to the list of what `Suggested.lean` states; add one sentence that the roadmap also supplies KLRAlgebras (the items above) and leaves to it the freeness of `f_A` and `V_A(λ)` outside finite type; add one sentence on the Provenance section.

## N01 — Two lines of the README are still broken irregularly

Line 944 (the route of the Weyl-lattice item of 6.3) runs to 118 characters, and in 4.1 the locator "(Joseph 1995, §6.4)" stands alone on line 598 after a short line. This is the format note of the previous review, unchanged.

## N02 — Lusztig's form on `V(λ)` in 1.4 is cited without a place in the book

The new item of 1.4 (line 349) cites "(Lusztig 1993)" with no chapter or section, and the entry for that book in the References lists no passage on the form on `V(λ)`. The adjunction as written is consistent: `Eᵢ ↦ qᵢKᵢFᵢ`, `Fᵢ ↦ qᵢKᵢ⁻¹Eᵢ` respects `[Eᵢ, Fᵢ]` (both products pick up `qᵢ²·qᵢ⁻² = 1`), and the exponent `N(β)` was recomputed (table below). Would the item name the section of the book, and the References list it?

## Questions for the author

- Scope and ownership still says of the integrality over `ℤ[v, v⁻¹]` outside finite type that "the known proofs go through the geometric construction, as far as the sources read here go". The Provenance section now records that the README of `lie-lean` describes Lusztig's canonical bases with integral forms over `ℤ[v, v⁻¹]`. Does that formalization prove the integrality of the canonical basis of `f` outside finite type, and by which route? If it is algebraic, the hedge in Scope is out of date. I could not read Lusztig 1993 or Kashiwara 1991, and of `lie-lean` only its README.

## Previous findings

- C01 (the reason given in 6.3 for `U_A ∩ U⁻ ⊂ U⁻_A`) — repaired. The first item of 6.3 now reads "by the integral triangular decomposition, `U_A` is the `A`-span of the products `xty` […]" and "The linear map `U → U⁻` that applies the counit to the last two factors […] sends `xty` to `ε(t)ε(y)x ∈ U⁻_A`". Each step was checked against QuantumEnvelopingAlgebras 3.1 (generators of `U_A`, stability under `ε`) and against the binomial identity of 5.2.
- C02 (the pointer in the second Check of 6.4) — repaired: "the rank-two weight-zero piece in the Examples of QuantumEnvelopingAlgebras Layer 4", which is where that roadmap has it.
- N01 (two irregular line breaks) — not repaired; raised again as N01.
- First question (the hedge in Scope) — the sentence is unchanged; asked again above with the new evidence.
- Second question (Saito's formula for `Tᵢ^S(fⱼ)`) — settled this round: Kimura2012 lines 901–914 restate Saito's Proposition 1.3.1 with `Tᵢ(eᵢ) = −fᵢtᵢ`, `Tᵢ(fᵢ) = −tᵢ⁻¹eᵢ` and `Tᵢ(fⱼ) = Σ (−1)^r qᵢ^r fᵢ^(r)fⱼfᵢ^(s)`, as in 6.1.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result | Change |
| --- | --- | --- | --- | --- |
| 0.1 Kashiwara's generators, divided powers | `n = 2`; `c(2αᵢ)`; `A₂`, `α₁+α₂` | `(K⁻¹E)² = qᵢ²K⁻²E²`; `(FK)² = qᵢ⁻²F²K²`; `c = 2dᵢ − 4dᵢ`; `c = 2 − 1` | holds; Banff lines 288–290 | none |
| 0.1 two copies of `f` | rank one; empty index set; `q ↦ q⁻¹` on `[n]ᵢ!` | radical `0` both sides; both `K`; `[n]` symmetric; QuantumEnvelopingAlgebras 1.0 states equal radicals | holds | none |
| 0.2 scalar rings | `(1−v²)/(1−v⁴)`; `[2]⁻¹`; non-graded `N` | `1/(1+v²)`, value `1`; `v/(1+v²) ∈ vA₀ ∩ v⁻¹A_∞`; `aₙ = vⁿ` leaves `−v^(k+1)` | holds | none |
| 1.2 `V(λ)`, kernel of `U⁻ → V(λ)` | `EᵢFᵢⁿm` at `n = a+1`; `j ≠ i`; `λ = 0` | `[a+1]ᵢ[0]ᵢ = 0`; `0`; `V(0) = k` | holds; Banff lines 326–337 (§2.4, Theorem 2.1) | none |
| 1.2 uniqueness (README and Lean) | `Vᵢ(l)` component of `u`; non-dominant `λ` | highest vector forces `l = ⟨λ,hᵢ⟩ ≥ 0`, `F^(l+1)u = 0`; excluded by local nilpotence of `Fᵢ` | holds; Lean matches | none |
| 1.4 contravariant form, Lusztig's form | `N(β+αᵢ) − N(β)`; `V(2ω)` | `dᵢ⟨λ,hᵢ⟩ + 2dᵢ − dᵢ − (αᵢ,β)` both sides; `q⁻¹[2]` against `q⁻⁴[2]`, ratio `q³ = q^(2+2−1)` | holds; Kashiwara1993 lines 433–434; Banff lines 1364–1367 | N02 |
| 1.5 signed modules | `τ_σ` on `[E, F]`, `σ(h) = −1`; adjoint `A₁` | `−(K−K⁻¹)/(q−q⁻¹)` both sides; `σ(h) = σ(ϖ)² = 1` | holds; Banff lines 205–210, 310–313 | none |
| 2.1 Kashiwara operators | `Vᵢ(l)`; `V(0)`, weight `−αᵢ` | `u_k ↦ u_(k±1)`; bound `1 ≤ ⟨0,hᵢ⟩ = 0` false, second decomposition excluded | holds; Kashiwara1993 line 246 | none |
| 3.1 `e'ᵢ` and the form | rank one; `A₂` | `e'(θ²) = (1+q⁻²)θ`; `e'₁(θ₂θ₁) = qθ₂`, `e'₁(θ₂θ₁ − qθ₁θ₂) = 0` | holds | none |
| 3.4 uniqueness, branching | `A₂`, `B(ω₁)`, `J = {1}`; `B(n) ⊗ B(1)` | `⟨h₁, ω₁−α₁−α₂⟩ = 1−2+1 = 0`, dims `2+1`; `ε(b₁) = 1 ≤ n` | holds; Banff lines 486–490, 518–537, 925–930 | none |
| 3.5 `*`, `Ψᵢ` | `A₂`; rank one | `(θ₁θ₂)* = θ₂θ₁`; `Ψ(θ^(n)) = u_∞ ⊗ f̃ⁿb`, `ε* = n` | holds; Banff lines 964–971, 987–991, 1018, 1028–1036 | none |
| 4.2 path comparison | `sl₂`, `nω` | `n+1` paths against `n+1` elements `f̃ʲu_λ` | holds; Kashiwara1996 line 143; LenartPostnikov line 1053 | none |
| 4.3 consequences | `A₂` adjoint; heights `0, −1, 1` | `6 + 2 = 8`; minimum `−1`, one `ẽ` reaches endpoint `ω + α = 3ω` | holds | none |
| 5.2 toral binomials | `t = 1`; `(m,n) = (1,1), (1,2)`; `dᵢ = 2`, `⟨μ,hᵢ⟩ = 1` | `[n+c] = v^(−n)[c] + v^c[n]`; `c_1 = [K;0 choose 1]`, `[K;−1 choose 1]`; `1` against `v+v⁻¹` | holds; QuantumEnvelopingAlgebras 3.1 as described | none |
| 5.3 global bases | `V(0)` with `vL(0)`; `A₂`, degree `α₁+α₂` | `A_ℚ ∩ vA₀ ∩ v⁻¹A_∞ = 0`; `{θ₁θ₂, θ₂θ₁}` | holds; Banff lines 1261, 1272, 1292–1294 | none |
| 5.5 properties, kernel over `A_ℚ` | `A₂`, `λ = ω₁`; sub-datum `J` | `f₂u = 0` as `⟨ω₁,h₂⟩ = 0`; words of degree in `ℕJ` use only `J`, radical restricts | holds; Banff lines 1270–1284, 1305–1321; Kashiwara1993 lines 463–476 | none |
| 5.6 almost orthonormality | prefactor; `x = (3θ₁θ₂+4θ₂θ₁)/5`; `r(θ^(2))` | `Π(1−vᵢ⁻²)^(−nᵢ) ∈ 1+v⁻¹A_∞`; `(9+16)/25 = 1`; `(1+vᵢ²)/[2]ᵢ = vᵢ` | holds; control separates | none |
| 6.1 Saito's operators | `Tᵢ^S(fⱼ)`; `Tᵢ^S(Fᵢ)` | Kimura2012 lines 904–911 give the same three formulas; exponent `−2dᵢ` | holds | none |
| 6.2 Saito's PBW theorem | `A₂`, `121` | `e'₁(θ₂θ₁ − vθ₁θ₂) = vθ₂ − vθ₂ = 0`; class `θ₂θ₁` | holds; Kimura2012 lines 1014, 1022–1027 | none |
| 6.3 first item, `U_A ∩ U⁻ = U⁻_A` | toral generators past `Eᵢ^(n)`; counit | shift `c ↦ c + n⟨αᵢ,y⟩` stays in `U_A` by 5.2; `ε(t)ε(y) ∈ A` | holds (previous C01 repaired) | none |
| 6.3 Weyl lattices | `π_λ(b) = 0` | `G(b)` in span of `G(b')` with `εᵢ(b'*) > ⟨λ,hᵢ⟩`, by 5.5 | holds | none |
| 6.4 comparison | `V(2ω)` | `fu₀ = q²Fu₀`, `f^(2)u₀ = q^(−2+4)F^(2)u₀`; pointer now to Layer 4 Examples | holds (previous C02 repaired) | none |
| `exists_kMinusEquivHalf` | `qᵢ = ±1`; one-tactic probe | `[1] = 0/0 = 0`, excluded; `rfl`, `simp`, `AlgEquiv.refl` fail | statable, not padding | none |
| `exists_linearEquiv_irreducibleIntegrable` | `λ` not dominant; probe | first conjunct forces dominance before `toNat`; probe fails | matches 1.2 | none |
| `exists_kashiwaraEmbedding`, `existsUnique_kashiwaraDeriv` | `χ j i`; rank one | `q^(−dⱼaⱼᵢ) = qᵢ^(−aᵢⱼ)`; coefficient `qᵢ⁻²` | match 0.1, 3.1 | none |
| `isSimpleModule_irreducibleIntegrable`, `completeReducibility_Oint` | `q = 1`, characteristic `0` | `(q−q⁻¹)⁻¹ = 0` would give `[E,F] = 0`; excluded by `[1] ≠ 0` | hold | none |
| `existsUnique_kashiwaraOperators`, `existsUnique_crystalBasis_irreducible`, `isBalancedTriple_irreducible` | `V(0)`; `λ = 0` | bound excludes `u₁ = u₀`; `L = A₀u₀`, `E = ℚu₀` | match 2.1, 3.3, 5.3 | none |

- Source locators checked against the text this round: 60 (Banff 40, Kashiwara1993 16, Kashiwara1996 1, LenartPostnikov 1, Kimura2012 2 as restatements of Saito).
- Library declarations opened at the pin: `TauCeti.quantumInteger` (`TauCeti/QuantumGroups/QuantumInteger/Basic.lean` 150), which is `0` at `q = ±1` for `r = 1`; the Mathlib names of 0.2 through the elaboration.
- Cross-roadmap citations resolved: QuantumEnvelopingAlgebras Conventions, 0.3, 1.0 (word reversal and equal radicals for `χ`, `χ⁻¹`, lines 261–262), 1.3, 3.1, 3.2, 4.1 and Layer 4 Examples on main; KLRAlgebras at its open head (Layers 5–6, its contract with this roadmap); QuantumGroupsAtRootsOfUnity at its open head (its citations of 0.1, 1.2, 1.3, 1.5, 5.2, 5.4, 6.3, 6.4 all present).
- Dependency check: `depcheck: 42 roadmaps, 349 edges, 0 problem(s)`; no UPWARD or CYCLE line; no file changed outside the folder.
- Elaboration: `lake env lean` on `Suggested.lean`, nine `sorry` warnings on the nine theorems and nothing else.
- One-tactic probe on a scratch copy for the two theorems added since the previous round: neither closes; the seven others are unchanged since they were probed. Elaborated types read for the 57 declarations: the two binders reported dropped (`DecidableEq ι` on `halfWord`, the lattice instances on `halfToFree`) are unused by those definitions.
- Automatic checks: all passed on this head. The one name reported as found nowhere, `CartanDatum.simpleTorus`, is declared in `Suggested.lean` (line 92).
- Headline theorems: the Kashiwara embedding and the two copies of `f`, simplicity and uniqueness of `V(λ)`, complete reducibility, Kashiwara's operators and derivation, the crystal basis of `V(λ)` and the balanced triple are stated; the tensor product theorem, the signed classification, the crystal basis of `f`, the path comparison, the integrality statements, Saito's theorem with its consequences and the comparison of 6.4 are named in the module docstring with what each lacks.

Overlap check: read KLRAlgebras, QuantumGroupsAtRootsOfUnity, QuantumEnvelopingAlgebras, KacMoody, SchubertGeometry. `V(λ)` with its simplicity and uniqueness, `f_A`, `V_A(λ)` and their stability, `ψ`, `ψ_λ`, the global and canonical bases in finite type: owner KacMoodyPartII, cited by KLRAlgebras and QuantumGroupsAtRootsOfUnity. Freeness of `f_A` and `V_A(λ)` over `A` for every symmetrizable datum: owner KLRAlgebras (its 5.2, 6.2), named so in both texts; this roadmap keeps the finite-type case as a corollary of 6.3 and uses nothing from it. The kernel of `f → V(λ)`, `x ↦ x⁻u_λ`: owner KacMoodyPartII 1.2, the earlier roadmap; KLRAlgebras' open head still proves it in its 6.1 (see the human reviewers' section). Equal radicals for `χ` and `χ⁻¹`: owner QuantumEnvelopingAlgebras 1.0, cited by 0.1. `f`, `U`, `Tᵢ`, `U_A`: owner QuantumEnvelopingAlgebras, restated in the Lean file as carriers only. The path crystal: owner KacMoody.

Source independence: 16 passages compared with 5 sources (Banff, Kashiwara1993, Kashiwara1996, LenartPostnikov, Kimura2012), none shared beyond formulas and standard names; largest share Banff, 60 of 118 locators in the layers; contents compared with Banff: independent (its §7 on abstract crystals is in Layer 0, its §§5, 6, 9–11 are absent, Layers 4 and 6 come from other sources, and the order of Layers 1–3 and 5 is forced by the needs lines 2.3 → 3.3 → 5.3). Saito 1994, Lusztig 1993 and Joseph 1995 could not be read.

Research link: Layers 2–3 and 5 are Kashiwara's crystal and global bases (Kashiwara 1991, 1993); Layer 4 is the path-model comparison (Kashiwara 1996; Joseph 1995); Layer 6 is Saito's PBW theorem (1994) with Lusztig's bar-unitriangularity (Lusztig 1990, 1996; Beck–Nakajima 2004), feeding the canonical bases of QuantumGroupsAtRootsOfUnity and the categorification theorems of KLRAlgebras. Rests on the README and on Banff, Kashiwara1993.

## Not verifiable

- Saito 1994 (6.1–6.2 and the items of 5.5 and 6.3 that cite it): not read directly; Proposition 1.3.1, Proposition 3.4.7, Corollary 3.4.8 and Theorem 4.1.2 were read as restated in Kimura2012 lines 901–914 and 1014–1027.
- Lusztig 1993 (the form on `V(λ)` of 1.4, Corollary 3.1.9, Lemma 24.2.1, §1.2, Chapters 14, 16–19, Proposition 41.1.4), Lusztig 1996 Proposition 1.9, Lusztig 1990 §§2–3: no legal copy.
- Joseph 1995 §6.4 (4.1), Jantzen 1996, Hong–Kang 2002, Kashiwara 1991 and 1994, Grojnowski–Lusztig 1993, Kashiwara–Saito 1997: not read.
- BeckNakajima2004 and Tingley2016 were not opened again this round; the passages of 6.3 that cite them are unchanged since the previous review read them.
- `lie-lean`: its README was read at the default branch and agrees with the Provenance section (licence, Lean and Mathlib `v4.34.1`, the listed counterparts, lattices at `v = ∞` with Lusztig's coproduct); the commit `47d1d28` and the code itself were not read.
- Banff and Kashiwara1993 are OCR texts in which several displayed formulas are illegible (for example (3.1.1), (4.1.2) and Lemma 12.1); those formulas were checked by computation, not against the print.

## Source issues

- none

## For the human reviewers

- Scope: the integral statements over `ℤ[v, v⁻¹]` (canonical basis, Weyl lattices) are targets in finite type only; README lines 1128–1134 say the general proofs are geometric and no roadmap owns them. Whether that restriction is acceptable is yours to decide.
- Coordination: README 1.2 (lines 297–303) now proves that the kernel of `f → V(λ)` is `Σᵢ f θᵢ^(1+⟨λ,hᵢ⟩)` and lists it for KLRAlgebras; the open head of KLRAlgebras (pull request #3242, its 6.1) still proves the same statement itself.
- Licence: the new Provenance section (README lines 1057–1073) describes A. Ellis's `lie-lean` (Apache-2.0) and says nothing is imported from it. `Suggested.lean` was not compared with that repository's code.
- Not tested: the description says no expert in crystal bases has reviewed the roadmap. Layer 4 (Joseph §6.4), 6.1–6.2 (Saito, read only through Kimura2012) and the lemmas taken from Lusztig 1993 and 1996 rest on texts no AI review could read.
- Licence: Banff, Kashiwara1993 and Kashiwara1996 were read from Kashiwara's page on the RIMS server, as the author's own page; the Kashiwara 1996 PDF carries an AMS stamp licensing it to Kyoto University (Kashiwara1996 lines 238–239).
