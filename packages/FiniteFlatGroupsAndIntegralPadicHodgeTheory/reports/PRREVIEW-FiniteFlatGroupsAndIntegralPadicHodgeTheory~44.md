# Review of FiniteFlatGroupsAndIntegralPadicHodgeTheory (pull request #6719 at e7aaa7a)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 508 changed lines since `5f5a1c8`. This folder's change is already on `main`. #6292, of which this pull request is part 5, merged as `7c87638`, and `main`'s README for this folder is this head's README plus two sentences. A trial merge of the head into `main` conflicts at exactly those two sentences, and resolving them in `main`'s favour leaves this folder with no change (R01, P1). I also checked the four new sections (§§R07.1.42–R07.1.44, R07.2.30), the R07.2.23 edit and the added supplier, scope and reference lines: their statements, Checks and constructions, every supplier citation, the Kim and Hamacher locators and the three Tau Ceti declarations they name. I found no mathematical defect in them, so the text `main` now carries for these sections stands as written. There is one small correction (the description), no format note, and nothing left for a human to decide.

## R01 (P1) — The pull request's change to this folder is already on `main`, and the head now conflicts with `main` there

As it stands this part cannot merge, and if it did it would add nothing to this folder. Part 5 of #6292 assumed #6292 would stay open. Instead #6292 merged into `main` on 2026-12-16 as `7c87638` ("… 63 sections in seventeen roadmaps (#6292)"). That commit put §§R07.1.42, R07.1.43, R07.1.44 and R07.2.30, the §R07.2.23 citation and every supplier-contract, scope and reference line of this diff onto `main`. Comparing `main` (`fd432a3`) with this head, this folder's README differs in only two places, both sentences that `main` has and the head lacks. One is "PELModuliPartII §0.1 applies this to the relative dual of its biformal strict formal `O`-modules", at the end of the `K^×`-multiplier paragraph of §R07.1.43 (head line 2483). The other is the sentence assigning the Lie algebra of a group scheme to ReductiveGroups Layer 2 and JetSchemesAndArcSpaces §5.2, and that of an analytic group to AdicSpacesPartII §R1.10, in "Not built here" (head line 9735). I ran `git merge-tree` with `main` and this head in a scratch clone. It reports a content conflict in this README at exactly these two places, and the side taken from `main` is `main`'s file. The same trial merge also conflicts in the AbelianSchemesAndArithmeticModuli and ArakelovGeometryAndAbelianHeights READMEs, which have reviews of their own.

There are two ways forward, and the author decides between them. One is to close this part. The other is to merge `main` into the branch, taking `main`'s side in both conflicts, after which this folder carries no change. The mathematics needs no repair either way.

## C01 — The description says #6292 stays open, but it has merged

The description says "#6292 stays open meanwhile; once this part is merged and `main` is merged there, it no longer carries these hunks", and that this part "can merge as soon as it is approved". The opposite has happened: #6292 is on `main` and carries these hunks. If the pull request is kept, the description should say that #6292 has merged and that this folder's change is already on `main`, for example: "#6292 has merged; the hunks of this part are on `main`, and after merging `main` this part changes nothing in FiniteFlatGroupsAndIntegralPadicHodgeTheory."

## Verified sound

The previous AI review of this folder covered pull request #6636. Its R01 concerned that pull request's rewrite of the `*Needs:*` line of §R07.4.3, and its C01 concerned its rewrite of §R07.1.26. This head has `main`'s text at both places: §R07.4.3 cites "LocalFieldsRamification Layer 3", and the quoted declarations are absent. This change neither touches nor affects either passage, so neither finding applies here.

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| R01: folder vs `main` | `main` `fd432a3` vs head; trial merge | folder diff: 2 hunks, both sentences `main` has; merge: 2 conflicts at head lines 2483, 9735; `main` side = `main`'s README | already on `main` | R01 |
| §R07.1.42 height a power of `p` | `[p]` on `μ_{p^∞} × ℚ_p/ℤ_p` | `ker = μ_p × ℤ/p`, rank `p²`, `ht = 2 = h(G)`; `rk(ker)·rk(G_n/ker) = p^{nh}` forces `p`-powers | holds | none |
| §R07.1.42 inverse up to `p^n`, height of `g` | `f = (p,1)`, `n = 1` | `g = (1,p)`; `g∘f = f∘g = p`; `ht(g) = 1 = 1·2 − 1` | holds | none |
| §R07.1.42 `ht(ρ^D) = ht(ρ)` | `ρ = (p,1)` | kernel `μ_p`, dual kernel `ℤ/p`; heights `1 = 1`; `ker f^D ⊆ H^D_n` from `g^D∘f^D = p^n` | holds | none |
| §R07.1.42 converse (flatness route) | Tau Ceti hypotheses at pin | `Flat.of_flat_fiber`: f.p. `B`-module, `R`-flat, flat fibres ⇒ `B`-flat; `of_faithfullyFlat_of_flat`: `FaithfullyFlat S M`, `Flat R M` ⇒ `Flat R S` | route closes | none |
| §R07.1.42 Check, Zariski-local denominators | `S = ⨿_n Spec k`, `ρ = p^{−n}` on component `n` | heights `−n`, unbounded; not in `(∏ℤ_p)⊗ℚ`; A6.26 requires one global denominator | holds | none |
| §R07.1.42 Check, abelian isogeny | `[p]` on `E` (rank `p²`); `[ℓ]`, `ℓ ≠ p` | `m = 2`, height `2`; `m = 0`, height `0`, automorphism of `E[p^∞]` | holds | none |
| §R07.1.42 Check, `End⁰` over `𝔽̄_p` | `μ_{p^∞} × ℚ_p/ℤ_p` | `Hom(ℚ_p/ℤ_p, μ_{p^∞}) = lim μ_{p^n}(𝔽̄_p) = 0`; `ht(a,b) = v_p(a)+v_p(b)`; `(p,1)`, `(1,p)` height `1` | holds | none |
| §R07.1.43 every polarisation alternating | `p = 2`; `p = 3` | `e_n(x,x) = e_{n+1}(x′,x′)² = 1`; `ζ² = 1`, `ζ ∈ μ_{3^n}` ⇒ `ζ = 1` | holds | none |
| §R07.1.43 level relation `e_n(jx′,jy′) = e_{n+1}(x′,y′)^p` | pairing `ζ^{a′}ζ′^{−a}` | `(ζ^p)^{a′}(ζ′^p)^{−a} = (ζ^{a′}ζ′^{−a})^p`, with `j = p`: `ζ ↦ ζ^p`, `a ↦ a mod p^n` | holds | none |
| §R07.1.43 `a^{††} = a`, hermitian identity | `λ^D = −λκ^{−1}`, `(λ^{−1})^D = −κλ^{−1}` | `λ^{−1}(−λκ^{−1})a^{DD}(−κλ^{−1})λ = κ^{−1}a^{DD}κ = a`; `(x^†y)^† = y^†x` likewise | holds | none |
| §R07.1.43 Check, Rosati on `μ × ℚ_p/ℤ_p` | `a = (α,β)` | `e(ax,y) = ζ^{αs′}ζ′^{−βs} = e(x,(β,α)y)`; `(a,b)^†(a,b) = ab`; symmetric pairing gives `λ^D = λ ≠ −λ` (`2λ ≠ 0`) | holds | none |
| §R07.1.43 Check, multiplier not locally constant | `A` = locally constant `ℤ_p → k`, `c = 1+px` | `|Spec A| = ℤ_p`; `c mod p^n` depends on `x mod p^{n−1}`; `e(ρx,ρy) = e(x,y)^c` | holds | none |
| §R07.1.43 Check, abelian scheme | `E`, `O(p·0)`, `λ = [p]`, `d = p` | A2.5: kernel rank `d²`; height `2 = 2v_p(d)`; A3.5: exchanged pairing inverse, so `λ^D = −λ` | holds | none |
| §R07.1.43 Check, no quasi-polarisation | `μ_{p^∞}`, `μ_{p^∞}²`, characteristic `p` | duals étale; `Hom(μ_{p^∞}, ℚ_p/ℤ_p) = 0` ⇒ `Hom⁰(G,G^D) = 0` | holds | none |
| §R07.1.43 Check, `p = 2` truncated | `(ℤ/2)²` over `ℤ[1/2]` | `V(2) = ∅`, so the level-one Frobenius condition is vacuous; `λ^Dκ = λ = −λ`; `⟨(1,0),λ(1,0)⟩ = −1` | holds | none |
| §R07.1.43 `K^×`-multipliers | `λ ∘ ι_X(c)` | `ι_{X^D}(c)λ^Dκ = −ι_{X^D}(c)λ = −λι_X(c)`, using `λ` `O`-linear and `ι_X(a)^D = ι_{X^D}(a)` | holds | none |
| §R07.1.44 `Lie(μ_{p^∞})` rank 1 | `p^n = 0` on `T` | `(1+εa)^{p^n} = 1+p^nεa = 1`; `Lie(ℚ_p/ℤ_p) = 0`; product rank `1 = dim` | holds | none |
| §R07.1.44 level independence | `ker(G_m(T[ε]) → G_m(T))`, `m ≥ n` | an `O(T)`-module killed by `p^n = 0`, so it lies in `G_n(T[ε])` | holds | none |
| §R07.1.44 Check, `Lie(F_G) = 0` | `𝔽_p`-algebra base | `d(f^p) = 0`; `V∘F = p` ⇒ `Lie(V)Lie(F) = p = 0` | holds | none |
| §R07.1.44 Check, elliptic | ordinary; supersingular | rank `1` (from `μ_{p^∞}`); connected, height `2`, dimension `1`: rank `1` | holds | none |
| §R07.2.30 `Φ` on `D ⊗ D^∨` | `t = d ⊗ ξ` | `Φ(σ*t)(x) = (σ*ξ)(Vx)F(σ*d) = (F∘σ*t∘V)(x)`; identity: `FV = p = p^{n_j}` with `n_j = 1` | holds | none |
| §R07.2.30 Check, `μ_{p^∞}`, `ℚ_p/ℤ_p` | `e^{⊗m}⊗(e^∨)^{⊗n}` | `μ`: factor `p^m`, invariant iff `m = n`, in `Fil^{m−n}`; `ℚ_p/ℤ_p`: factor `p^n`, always invariant, `Fil⁰` | holds | none |
| §R07.2.30 Check, perfect-field tensors are `D(a)` | `Fσ*tV = pt`, `M` torsion-free | multiplying by `F` on the right gives `Fσ*t = tF`; on the left by `V` gives `σ*tV = Vt`; preserves `VM/pM` | holds | none |
| §R07.2.30 Check, lifts over `W₂(k)` | odd `p`, `G = μ_{p^∞} × ℚ_p/ℤ_p` | lines `W₂(e₁+ce₂)`, `c ∈ pW₂`; `D(1,0)(e₁+ce₂) = e₁` lies on the line iff `c = 0`; `γ_m(p) ≡ 0 mod p²`, `m ≥ 2` | holds | none |
| §R07.2.30 Check, type not étale-local at `W(k)` | `s = x²+y²`, `t = x²+uy²`, `u` non-square | discriminants `1`, `u`: no `ℤ_p`-isometry; `(x, √u·y)` over `ℤ_p[√u]`, étale since `2` is a unit | holds | none |
| §R07.2.30 Check, empty family; Hodge type | `μ_{p^∞}`, `ℚ_p/ℤ_p`; weights | `ω = D`: type `μ(a) = a`; `ω = 0`: trivial type; `Λ` weights `{0,1}`, `Λ^∨` weights `{0,−1}`; `s_α` weight `0` ⇒ `Fil⁰` | holds | none |
| §R07.2.30 point over `W(k)`, `𝒢` smooth | `k` algebraically closed | torsor over `W_n(k)` smooth; has a `k`-point; lifts `W_{n−1} → W_n`; limit gives `W(k)`; `𝒢(W(k))` simply transitive | holds | none |
| §R07.2.30 GSpin type | `Λ = C(L)^∨` | `GL(C^∨) ≅ GL(C)` via `g ↦ (g^∨)^{−1}`; stabiliser is the contragredient `GSpin(L)`; `D^∨` is locally `C(L) ⊗ O_T` | holds | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §R07.1.42 | ModularCurves §0.2 | yes, on `main` | yes | Deligne's theorem (rank kills), Cartier duality |
| §R07.1.42 | ModularCurves §0.3 | yes, on `main` | yes | fppf quotients and torsors |
| §R07.1.42 | ModularCurves §0.10 | yes, on `main` | yes | quotient by a finite locally free subgroup, exact |
| §R07.1.42 (Checks, prose) | AbelianSchemesAndArithmeticModuli §§A3.1, A6.26 | yes, at this head and on `main` | yes | isogeny kernels and ranks; one global denominator |
| §R07.1.42 (prose) | PELModuli §M1.1; HilbertModularVarietiesAndShimuraCurves §R18.5.4 | yes, on `main` | yes | abelian quasi-isogenies; relative height (pointers to consumers, not needs) |
| §R07.1.43 | AbelianSchemesAndArithmeticModuli §A4.5a | yes | yes | `TruncatedBT`, Cartier dual, biduality |
| §R07.1.43 | ModularCurves §0.2 | yes, on `main` | yes | Cartier duality and its pairing |
| §R07.1.43 (Checks, prose) | AbelianSchemesAndArithmeticModuli §§A2.5, A3.5, A3.7, A4.12, A6.43 | yes | yes | degree `d` with kernel rank `d²`; inverse pairing; alternating; `p > 2`; Rosati |
| §R07.1.44 | AbelianSchemesAndArithmeticModuli §A4.5a | yes | yes | truncation in `TruncatedBT` |
| §R07.1.44 | AbelianSchemesAndArithmeticModuli §A4.CR.7.2 | yes | yes | `ω_G` independent of level `n ≥ N`, locally free |
| §R07.1.44 (prose) | §A1.3; ReductiveGroups Layer 2; JetSchemesAndArcSpaces §5.2; §R18.5.4 | yes, on `main` | yes | `Lie(A/S) = ω_A^∨`; Lie algebra and `Ad`; `Lie(G) = 𝕍(ω_G)`; strict action |
| §R07.2.30 | AbelianSchemesAndArithmeticModuli §A4.CR.7.2 | yes | yes | crystal, `F`, `V`, big base-compatible site, Hodge filtration, Grothendieck–Messing |
| §R07.2.30 | CrystallineCohomology §CR.1.2 | yes, on `main` | yes | tensor products, duals, `Isoc = Crys ⊗ ℚ`, `F`-crystals |
| §R07.2.30 | SchemeAndStackFoundations §2.3 | yes, on `main` | yes | torsors under a sheaf of groups |
| §R07.2.23 (changed) | §R07.1.43 | yes, this folder | yes | principal quasi-polarisations of level 1, `p > 2` |
| §R07.2.23 (changed) | AbelianSchemesAndArithmeticModuli §§A4.5a, A4.CR.7.2 | yes, at this head and on `main` | yes | `TruncatedBT` with height, base change, Cartier duality and truncation (A4.5a names R07.2.23 as extending it); Grothendieck–Messing: lifts along a nilpotent PD thickening ↔ lifts of the Hodge filtration |

- Source locators checked against the text: 3 (Kim, *Rapoport–Zink spaces of Hodge type*, Definition 2.3.1, pp. 8–9, arXiv v6; Hamacher 2017, Definition 2.8 and Remark 2.9, p. 6, and Definition 2.10 and Remark 2.11, p. 7, arXiv v3). Each supports the use. None of the 15 seeded targets lies in the changed or affected text, and the README flags no locator as unverified.
- Library declarations opened at the pin (Tau Ceti `f98bd9c`): `Module.Flat.of_flat_fiber` (`RingTheory/Flat/Fiber/Basic.lean`), `Module.Flat.of_faithfullyFlat_of_flat` (`RingTheory/Flat/Tower.lean`), `TauCeti.Comodule.isInternal_weightSpace` (`Algebra/Coalgebra/Comodule/MonoidAlgebra/Basic.lean`). Each matches the README's description.
- Cross-roadmap citations resolved: 25 (table above), plus PELModuliPartII §0.1 on `main`, which already cites §R07.1.43's duality axioms. Those axioms match R07.1.43's list, including `(κ_X)^D ∘ κ_{X^D} = id`.
- Record: the merge base and the head have the same 7 layers. The change removes and renumbers no heading or item, and every new id is new.
- Overlaps: #5417 and #6636 also change this roadmap, and each merges cleanly with this head. No id this README cites is dropped, and no id this pull request drops is cited elsewhere.
- Dependency check: `depcheck: 36 roadmaps, 143 edges, 0 problem(s)`, with no UPWARD or CYCLE line. All automatic checks passed. No change outside the four folders of the pull request.
- Elaboration of `Suggested.lean`, which the pull request does not change: 7 warnings, each `declaration uses sorry`, and no error. The one signature flagged as having lost binders is `BreuilKisin.frob`. It is the Witt Frobenius, defined for every field, and the structure that uses it carries `[CharP k p] [PerfectRing k p]` itself, so nothing changes.
- Downstream use: not run, since this is a review of a change and adds no headline or `Suggested.lean` declaration.

Overlap check: read PadicHodgeTheory, BreuilKisinModules, PadicDifferentialEquationsAndRigidCohomology and LocalGaloisDeformationRings, and searched every roadmap on `main` and at the open heads for quasi-isogenies, quasi-polarisations, Rosati involutions and crystalline Tate tensors of `p`-divisible groups. Nothing is shared. The abelian-scheme analogues belong to AbelianSchemesAndArithmeticModuli §§A6.26, A6.27, A6.43 and PELModuli §M1.1, and the relative dual of strict formal modules to PELModuliPartII §0.1, as the Scope says. HeckeStacksAndLocalShtukasPartII only lists Hamacher among its references.

Source independence: changed passages only. I compared 6 passages with 2 sources: R07.1.42's definitions and its height against Kim Definition 2.3.1; R07.2.30's tensor definition, its Hodge-filtration remark and its type against Hamacher Definition 2.8, Remark 2.9, Definition 2.10 and Remark 2.11; and R07.2.30's last Check against Kim Lemma 2.2.10. They share at most three consecutive words, all forced terms ("locally constant function", "μ factors through"). The largest share of the changed locators is Hamacher's, 2 of 3. I did not compare the arrangement, since the diff adds, removes and reorders no layer.

Research link: the roadmap plans finite flat group schemes and Dieudonné, Fontaine–Laffaille and Breuil–Kisin theory, used in modularity lifting (Kisin 2006, Raynaud 1974). The changed sections supply the quasi-isogenies, quasi-polarisations and crystalline Tate tensors of Rapoport–Zink spaces of Hodge type (Kim, arXiv v6, §2.3) and of Hamacher 2017, §2.2. This rests on the README's purpose, its references and the two sources as read.

## Not verifiable

- none

## Source issues

- **Misprint** in Hamacher2016AlmostProduct at Remark 2.11, p. 7: the source says the second condition "is satisfied if for a unique conjugacy class if" the base is connected, with a doubled conditional; it should be "is satisfied for a unique conjugacy class if `S` is connected"; affects nothing.
- **Misprint** in Hamacher2016AlmostProduct at §2.2, paragraph before Definition 2.8, p. 6: the verb describing what the Frobenius induces is misspelt ("isnduces"); it should be "induces"; affects nothing.

## For the human reviewers

- none
