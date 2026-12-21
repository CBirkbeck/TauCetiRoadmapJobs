# Review of LanglandsParametersAndPacketsDictionary (pull request #7668 at 0a7a197)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 231 changed lines since `8c9484b`. Accepted, with no finding. I recomputed every statement and Check of the new §§3.1a, 3.1b and 3.3a: `α_φ² = 1`, the independence of `i`, of `j` and of the representative, the Weyl-orbit, real-relation and functoriality claims, and the `GL₁`, `GL₂`, `U(1)` and norm-one-torus values. All of them agree with Buzzard–Gee §2.3, Lemma 2.3.2 and Conjecture 3.2.1, and with AutomorphicFormsOnReductiveGroups §§2.5 and 5.1. The five fingerprint changes are correctly recorded as editorial. There are three small corrections: the open #7670 adds the same involution to this README as §3.4, and the description states no order between the two; §3.3a re-derives complex conjugation at a real place instead of citing ArithmeticGaloisRepresentations §4.1; and an untouched double definition of the conjugate-self-dual sign. There are also two format notes. None of these blocks. One question is left for the human reviewers: which of #7668 and #7670 keeps the definition.

## C01 — The open #7670 adds a §3.4 to this README that defines the same objects as §§3.1a–3.1b, and the description states no order between the two pull requests

If both merge as they stand, the README defines real L-algebraicity and the involution twice, under §3.1b and under §3.4. At the head of #7670, §3.4 (README line 767) calls a real parameter L-algebraic when an algebraic `A : S_ℂ → Ĝ_ℂ` gives `r(z) = (A(z, z̄), 1)` (line 771). That `A` is the Λ of §3.1a's fourth bullet. It then defines `α = A(i,i) J` (line 778), which is §3.1b's `α_φ`, because `A` restricted to the two factors is `(λ_σ^φ, λ_τ^φ)`. #7670's new roadmap GaloisParametersForLAlgebraicRepresentations cites "LanglandsParametersAndPacketsDictionary §3.4" in its §§4.1–4.2. It also builds the localization at a real place in its §1.2 (line 31), which is §3.3a's `loc_ε`. In its §4.2 (line 132) it defines real matching by `ρ_v(c)` being conjugate to `ι(α_φ)`, which is §3.3a's predicate. The two heads conflict in this README. The description calls the change a "Supplier addition" but names no consumer; the one open consumer cites #7670's §3.4. The repair is to name #7670 in the description and say which pull request is rebased on the other. The second to merge keeps one definition and turns the other into a citation. If this pull request merges first, #7670's §3.4 becomes a pointer to §§3.1a–3.1b and its §4.2 cites §3.3a.

## C02 — §3.3a re-derives complex conjugation at a real place, which ArithmeticGaloisRepresentations §4.1 on main already states, and does not cite it

Lines 925–927 say that, since `ε(K^sep)` is the algebraic closure of `ℚ`, "there is a unique `c_ε ∈ Γ_K` with `ε ∘ c_ε = c ∘ ε` … of order 2". Line 933 adds `c_{ε∘γ} = γ⁻¹ c_ε γ`. ArithmeticGaloisRepresentations §4.1 defines exactly this, as `GaloisRep.IsComplexConjugation`: `ι ∘ c = conj ∘ ι` for an embedding above v, of order 2, one conjugacy class, with `c_{ι∘σ} = σ⁻¹ c_ι σ`. So the roadmap restates a fact another roadmap owns. The definitions agree, so no stated result changes. Cite §4.1 at that sentence, on §3.3a's *Needs:* line and in the supplier contracts. ArithmeticGaloisRepresentations precedes this roadmap in the merge order and cites nothing of it, so the new edge makes no cycle.

## C03 — Untouched text: §6.2 and AutomorphicLFunctionsAndLocalFactors §AL.4.2.5 are both on main, define conjugate self-duality of sign b by the same law, and §6.2 does not cite §AL.4.2.5

§6.2 (lines 1244–1247) defines the sign for representations of `L_E × SL₂(ℂ)` by `B(v, u) = b·B(u, ρ(s²)v)`. §AL.4.2.5 defines it for Weil–Deligne representations of E by `B(y, x) = b·B(x, s²y)`. These are one notion in the two forms that §3.2 identifies. A sentence in §6.2 saying that §AL.4.2.5 states it in the Weil–Deligne form would leave one definition and a comparison. This is for a separate pull request.

## N01 — §3.1a's `U(1)` Check uses `j² = −1` ("`a θ(a) = 1 = φ̂(−1)`", line 779), but §3.1a's *Needs:* line (lines 755–760) names only `j_mul_includeComplex_mul_inv_j`; add `TauCeti.ClassFieldTheory.WeilGroupReal.j_sq`, as §3.1b's line does.

## N02 — The overview's layer guide still reads "Layer 3 defines L-parameters in both forms and the coefficient-general parameters" (line 35); it could also mention the exponents and L-/C-algebraicity of archimedean parameters and the complex-conjugation class.

## Previous findings

The previous report was of an earlier pull request on this roadmap (at 695983c), whose text is now on main.

- R01 — still repaired: §4.1 reads "For `n ≥ 2` the principal parameter is" discrete and not supercuspidal (line 1026).
- C01 — it concerned that pull request's description. Its plan, that the second of §6.2 and §AL.4.2.5 to merge would add a citing sentence to §6.2, was not carried out now that both are on main: see C03.
- N01 — still repaired: §6.2's *Needs:* lists "§0.1 (the Artin map, through which `χ_κ` is read on `W_E`)" (line 1266).
- N02 — still repaired: GanGrossPrasadUnitaryGroups §3.1 stands under the narrower forms (line 1595).
- D01 — settled: ReductiveGroups §9D.10, *Inner twists over an arbitrary field*, is on main.

## Verified sound

| statement | instances tried | values computed | result |
|---|---|---|---|
| §3.1a exponents and Weyl orbit | `GL₂`, `D₃(0)`, two conjugations into T̂ | `(λ_σ, λ_τ) = ((1,−1),(−1,1))` or `((−1,1),(1,−1))`; the swap w carries one to the other; B–G p. 11 has the same orbit | agrees |
| §3.1a both conditions well defined; they coincide iff δ is integral | `GL₂`, `SL₂`, `PGL₂` | `GL₂`: `δ=(½,−½)`; `(1,0)` is L only, `(½,−½)` is C only. `SL₂`: `δ` is integral, so they coincide. `PGL₂` weight 2: `λ_σ=δ`, C not L (B–G p. 13) | agrees |
| §3.1a real relation `(θλ_σ, θλ_τ) ~ (λ_τ, λ_σ)` | `U(1)`, `θ=−1`, `W=1` | forces `λ_τ=−λ_σ`; `φ_n=(n,−n)` satisfies it; without θ, `λ_σ=λ_τ` excludes `n≠0`; equivalent to B–G's `(cλ_τ, cλ_σ)` form | agrees |
| §3.1a `U(1)` integrality and non-example | `z/|z|` | `aθ(a)=1=φ̂(−1)=(−1)^{2λ_σ}`, so `λ_σ∈ℤ`; `z/|z|` has `(½,−½)` and `φ̂(−1)=−1≠1`, so no parameter | agrees |
| §3.1a L-algebraic ⇔ algebraic Λ, and uniqueness | `GL₁`, `s=½`, `s=1`; density | `|z|=z^{½}z̄^{½}` has no algebraic Λ and `½∉ℤ`; `s=1` gives `Λ(x,y)=xy`; `P(a+ib,a−ib)=0` on `ℝ²∖0` forces `P=0` | agrees |
| §3.1a functoriality; C-algebraicity not functorial | `GL₂→GL₃`, `diag(g,1)` | exponent `(½,−½,0)`, `δ₃=(1,0,−1)`; `(−½,−½,1)∉ℤ³` and `(½,−½,0)∉ℤ³`: neither L nor C | agrees |
| §3.1a `GLₙ` comparison | AutomorphicFormsOnReductiveGroups §§2.5, 5.1; `D_k(0)` | `(p_i)` is the infinitesimal character; `ρ=((n+1)/2−i)`; `((k−1)/2,−(k−1)/2)` is L iff k is odd, matching §5.1's Check | agrees |
| §3.1a `GL₁`/`GL₂` Checks | `|·|^s sgn^ε`, `D_k`, trivial rep, `|det|^{½}` | `(s,s)`; `diag(z^m z̄^{−m}, z^{−m} z̄^m)`, `m=(k−1)/2`; `(½,−½)` twice; `(1,0)` twice. B–G p. 14 gives the same | agrees |
| §3.1b `α_φ` over c, `α_φ²=1` | general; `GL₂` k=2, k=3 | `b·Ad(a)θ(b)·aθ(a)=λ_σ(−1)²λ_τ(−1)²=1`; `[[0,−i],[i,0]]²=I`; `[[0,1],[1,0]]²=I` | agrees |
| §3.1b independence of i; conjugate to `λ_σ(−1)φ̄(j)` and `λ_τ(−1)φ̄(j)` | `t=λ_σ(s)λ_τ(r)`; `GL₂` k=2 | `tαt⁻¹=λ_σ(sir⁻¹)λ_τ(ris⁻¹)φ̄(j)`; the `−i` version `[[0,i],[−i,0]]` is `diag(−1,1)·α·diag(−1,1)` | agrees |
| §3.1b independence of j | `uj`, `|u|=1`; `GL₁ |·|` | `(uj)²=−|u|²`; `u=w/w̄` gives `uj=wjw⁻¹`; `φ(uj)=|N(uj)|=1`, so `α=−1` for every u | agrees |
| §3.1b `GL₁` Check | `s∈ℤ`; the norm; `ᴸG` itself | `α=i^{2s}(−1)^ε=(−1)^{s+ε}`; for `|·|`, `φ̄(j)=1` and `α=−1`; `(1,j)²=(1,−1)≠1` | agrees |
| §3.1b `GL₂` Check | induced-rep basis; even-k twist | `j e₁=e₂`, `j e₂=(−1)^{k−1}e₁`; exponents `(k/2,1−k/2)`, product `iI`; `α` has trace 0, det −1 | agrees |
| §3.1b `U(1)` Check | `(a,c)` | `(a,c)²=(aa⁻¹,1)=1`; `t(a,c)t⁻¹=(t²a,c)`; squares fill `ℂˣ`, so one class, that of `(1,c)` | agrees |
| §3.3a predicate invariance | `f:Λ→Λ'`; zero ring | `x~ι(α)` gives `f(x)~fι(α)`; for `Λ=0`, `Ĝ(0)=1` and only `(1,c)` exists (degenerate, harmless) | agrees |
| §3.3a independence of ε (C02) | `ρ(γ)=(h,γ)` | `c_{εγ}=γ⁻¹c_εγ`; `(1,γ)ρ(γ)⁻¹=(h⁻¹,1)`; so `loc_{εγ}ρ(c_{εγ})=loc_ε(h)⁻¹·loc_ερ(c_ε)·loc_ε(h)`; ArithmeticGaloisRepresentations §4.1 has the same law | agrees |
| §3.3a `GL₂` Check | `ι(α)=[[0,−u],[u,0]]`, `u²=−1` | char poly `x²−1`, eigenvectors `(1,u)`, `(1,−u)`; char Λ is 0 because ι is injective | agrees |
| §3.3a norm-one tori Check | `ℚ(i)`, `ℚ(√2)` | `ℚ(i)`: θ is inversion, `(a,c)²=1` for every a. `ℚ(√2)`: `(a,c)²=(a²,1)`, `a=±1`, prescribed iff `a=(−1)^{s+η}` | agrees |
| C01: #7670's §3.4 `α=A(i,i)J` | `A=Λ` of §3.1a | `A(i,i)=λ_σ^φ(i)λ_τ^φ(i)`, so its `α` equals §3.1b's `α_φ` | same object |
| C03: §6.2 against §AL.4.2.5 | the symmetry laws | `B(v,u)=b·B(u,ρ(s²)v)` against `B(y,x)=b·B(x,s²y)`: same law | same notion |
| Fingerprints (5 recorded editorial) | §§3.1–3.3 at base and head | bodies have 0 changed lines; only Layer 3's Dependencies paragraph changed; nothing more is required | editorial correct |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 3.1a | AutomorphicFormsOnReductiveGroups §2.4 | on main | yes: `IrrAdmissible(G)` | |
| 3.1a | AutomorphicFormsOnReductiveGroups §2.5 | on main | yes: `z^p z̄^q` in polar coordinates, `recGL` semisimple continuous, `(p_i)` the infinitesimal character, `(q_i)` a permutation | |
| 3.1a | AutomorphicFormsOnReductiveGroups §5.1 | on main | yes: `IsLAlgebraic` (`μ∈X*`), `IsCAlgebraic` (`μ−ρ∈X*`), both embeddings for complex groups | also cites B–G Defs 2.3.1, 2.3.3 |
| 3.1a | ReductiveGroupsPartII §RG2.5.1 | on main | yes: *dual-based-root-datum*, *langlands-dual-group*, *galois-action-on-dual-group* | labels found |
| 3.1a | ReductiveGroups §§4.1, 4.2, 4.3 | on main | yes: Jordan decomposition, diagonalizable groups, tori | |
| 3.1a | ReductiveGroups §7.1 | on main | yes: maximal tori conjugate over `k̄`, no smoothness or connectedness assumed | covers the centralizer step |
| 3.1a | ReductiveGroups §7.2 | on main | yes: `N(T)/T` acts as the Weyl group | |
| 3.3a | ReductiveGroupsPartII §RG2.5.2 | on main | yes: *l-group* finite form over any commutative R with `mapCoeff`; *l-group-change-of-pinning* | |
| 3.3a | ReductiveGroups §7.2 | on main | yes: absolute root datum with Galois action, compatible with field extension | |
| Scope, contracts | AutomorphicFormsOnReductiveGroups §5.1 (`IsLAlgebraicGL`, `IsCAlgebraicGL`) | on main | yes: integral entries; entries in `(n−1)/2+ℤ` | narrower form |

- Source locators checked against the text: Buzzard–Gee §2.3, p. 11 (buzzard-gee lines 486–540); Definition 2.3.1, p. 12 (line 578); Definition 2.3.3, p. 13 (line 624); Lemma 2.3.2 with its proof, pp. 12–13 (lines 591–603); and Conjecture 3.2.1, p. 18 (lines 878–890), for the downstream use. All of them hold, at arXiv 1009.0785v3 as the README cites it.
- Library declarations opened at the pin: `TauCeti.ClassFieldTheory.WeilGroupReal.j_sq` (`j ^ 2 = includeComplex (-1)`) and `TauCeti.ClassFieldTheory.WeilGroupReal.j_mul_includeComplex_mul_inv_j` (`j z j⁻¹ = star z`), both in `TauCeti/NumberTheory/ClassFieldTheory/WeilGroup/Archimedean/Basic.lean`.
- Cross-roadmap citations resolved at main c1c913c: the ten rows above, plus ArithmeticGaloisRepresentations §4.1 (C02) and §AL.4.2.5 (C03).
- Automatic checks, run again at this head: every scanner reports 0 (gate OK). Dependency check: `depcheck: 66 roadmaps, 243 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 8c9484b1fba1 (CYCLE, UNRESOLVED and HELD block)`. Supplier-gap check: no gap. Nothing changes outside the folder except the pull request's own fingerprint record.
- Lean: `Suggested.lean` is unchanged, declares nothing, and elaborates with no error and no warning. There is nothing to probe with one tactic and no signature to compare. The new sections need Ĝ, which the pins lack, so no new statement is statable.
- Downstream use: the real-place condition of Buzzard–Gee Conjecture 3.2.1, that `ρ(c_v)` is `Ĝ(ℚ̄_p)`-conjugate to `ι(α_v)`, has 8 clauses: number field and group → given; Galois parameter → §3.3; complex conjugation at v → §3.3a (ArithmeticGaloisRepresentations §4.1, C02); ι → §3.3a; parameter of `π_v` → §5.2 assignment as data (`recGL` for `GLₙ`); L-algebraicity → §3.1a; `α_v` → §3.1b; localization and conjugacy → §3.3a `loc_ε`. Every clause is provided.
- Filed text: none found.

Overlap check: I read LocalLanglandsCorrespondenceForG2, GanGrossPrasadUnitaryGroups, EndoscopicTransferAndUnitaryTraceComparison and TwistedAutomorphicDescents on main, and #7670 (its revision of this README and GaloisParametersForLAlgebraicRepresentations). The main roadmaps share nothing with the change. With #7670 there are shared objects whose owner is not yet settled: real L-algebraicity and the involution (§§3.1a–3.1b here, §3.4 there, in the same roadmap), and the real-place predicate and localization (§3.3a here, GaloisParametersForLAlgebraicRepresentations §§1.2, 4.2 there); see C01. Complex conjugation at a real place is owned by ArithmeticGaloisRepresentations §4.1 (C02). The representation-side L-/C-algebraicity stays with AutomorphicFormsOnReductiveGroups §5.1, and the parameter side is this roadmap's, as its Scope section says.

Source independence: changed passages only. I compared 8 passages with 1 source (Buzzard–Gee pp. 11–14 and 18: the exponent definition, the well-definedness argument, the two definitions, Lemma 2.3.2 and its proof, the `GL₂` examples, the real relation, the real-place bullet of Conjecture 3.2.1). Nothing is shared beyond formulae; the two `GL₂` examples from B–G p. 14 are recomputed facts in the roadmap's own words. Largest share in the folder: kaletha-rigid, as before. Contents were not compared, because the diff adds, removes and reorders no layer.

Research link: the new sections are the archimedean algebraicity notions and the complex-conjugation involution of Buzzard–Gee (2014), Definitions 2.3.1, 2.3.3 and Lemma 2.3.2, which their Conjectures 3.2.1–3.2.2 use at real places. The rest of the roadmap is the vocabulary of Kaletha (2016, 2018), Kottwitz (2014), Gan–Gross–Prasad (2012), Arthur (2013) and Mok (2015). This rests on the README and on the source as read.

Scope: mainstream mathematics — the added sections state Buzzard–Gee's L-/C-algebraicity of archimedean parameters and their complex-conjugation involution (Definitions 2.3.1, 2.3.3, Lemma 2.3.2), published in *Automorphic Forms and Galois Representations*, Cambridge University Press, 2014 (publisher's page, verified); the pull request's author is not an author of the source.

## Filed text

Filed text: none found.

## Not verifiable

- I did not read the Cambridge University Press printing of Buzzard–Gee; the README cites arXiv 1009.0785v3, whose numbering and printed pages I checked.
- Borel, *Automorphic L-functions*, and the locators into Arthur's outline: untouched by this change, and not read, as before.

## Source issues

- none

## For the human reviewers

- #7670 (another author) adds §3.4 to this README with the same real L-algebraicity and involution as §§3.1a–3.1b. Its new GaloisParametersForLAlgebraicRepresentations §§1.2, 4.2 builds what §3.3a defines. Which text keeps each definition is a decision between the two pull requests.
