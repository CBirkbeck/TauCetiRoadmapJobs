# Review of LanglandsParametersAndPacketsDictionary (pull request #6318 at 1664d81)

**Verdict:** needs changes

**Summary.** One finding blocks: the new section AutomorphicLFunctionsAndLocalFactors §AL.4.1.3 states the meromorphic continuation and boundary nonvanishing of the Asai L-functions as a target but takes it "from the sources", through a theory (Langlands–Shahidi for a unitary group) that no section reachable from that roadmap provides; the sign of a conjugate self-dual cuspidal representation, and with it §7.2, rests on it. The roadmap's own statements, the fifteen sampled locators and the second addition (ReductiveGroups §9D.10) were recomputed and hold. The head is the one the previous review read, so its six small corrections all still stand; they are repeated below with two format notes. One point is left for the human reviewers.

## R01 (P2) — Part (ii) of the new §AL.4.1.3 (continuation of the Asai L-functions and their nonvanishing on Re(s) = 1) has no owner: its only route is a theory that AutomorphicLFunctionsAndLocalFactors cannot reach

An implementer of §AL.4.1.3 cannot prove (ii) from anything its *Needs:* line lists, and (iii), the dichotomy that defines "conjugate orthogonal" and "conjugate symplectic", is derived from (ii); §7.2 of this roadmap then defines the parity of every unitary parameter by (iii).

How I know. The hypotheses paragraph of §AL.4.1.3 (`TauCetiRoadmap/AutomorphicLFunctionsAndLocalFactors/README.md`, line 2124) says: "Part (ii) is taken from the sources: it is the Langlands–Shahidi theory of the Siegel parabolic subgroup of the quasi-split unitary group in `2m` variables". Its *Needs:* line (line 2134) lists AL.4.1.1, AL.4.1.2, AL.3.3.8, AL.3.6.1, AL.3.6.3 and ReductiveGroupsPartII RG2.5.2: Satake factors, partial Euler products and Rankin–Selberg theory of `GL_n`. None of them has an Eisenstein series on a unitary group. The roadmap on main that has Eisenstein series, constant terms and intertwining operators on reductive groups is AutomorphicSpectralTheory (§§1.2–1.15a; its §2.8 normalizes this very Siegel-Levi operator with the factor `Asai⊗ξ^m`), and it comes after AutomorphicLFunctionsAndLocalFactors in the merge order and consumes it (the latter's "Downstream consumers", line 2326), so §AL.4.1.3 cannot cite it. The cited source does not prove (ii) either: Flicker, p. 297, refers for the continuation and for the absence of zeros on the edge to Shahidi's Theorems 4.1 and 5.1 (flicker-twisted-tensors lines 129–132), and proves his own Theorem only when every archimedean place of F splits in E (lines 102–103). The supplier contract of this roadmap repeats the sentence (README lines 1301–1306). For comparison, EndoscopicTransferAndUnitaryTraceComparison §11.0f, which uses the same method for the exterior square, lists AutomorphicSpectralTheory §§1.2–1.15a in its *Needs:*.

Smallest change: give (ii) an owner, in one of two ways. (a) Keep in §AL.4.1.3 the Asai factors, the factorization (i) and the Checks, which need only AL.4.1.1–AL.4.1.2, and state (ii) and (iii) where the Eisenstein series of the Siegel parabolic is available: in §7.2 of this roadmap, which is later than AutomorphicSpectralTheory, with a *Needs:* line naming the sections of that roadmap the route uses (and a section added there for what it lacks). (b) Keep everything in §AL.4.1.3 and replace the route by one that roadmap owns. Note that (iii) needs less than (ii): if each `L^S(s,μ,As^±)` is meromorphic near `s = 1` with at most a simple pole there, the orders `(a, b)` at `s = 1` satisfy `a + b = −1` and `a, b ≥ −1`, so `(a, b)` is `(−1, 0)` or `(0, −1)`, and exactly one function has a pole, with no nonvanishing input. A Rankin–Selberg integral against the mirabolic Eisenstein series of AL.3.5 is the route of Flicker's Theorem; the section would then say what covers the archimedean places that do not split, which Flicker excludes.

## C01 — ReductiveGroups §9D.10 is added both here and by #3027

Both pull requests add a section numbered §9D.10 to `TauCetiRoadmap/ReductiveGroups/README.md` (here "Inner twists over an arbitrary field", after §9D.9). The second to merge renumbers its addition and its citations; for this pull request those are the heading and the nine citations of §9D.10 in this roadmap's README (lines 232, 236, 245, 278, 282, 449, 545, 1189 and 1268).

## C02 — The merge-order block of the description states a dependence on #3027 that the head does not have

The generated block `<!-- merge-order -->` says: "It cites roadmaps on main by the numbering of open pull requests that revise them, which must merge first: #3027". Every ReductiveGroups section the README cites is on main (§§3.1, 3.3, 3.5, 4.1, 4.3, 7.1–7.3, 9B.6, 9D.1) except §9D.10, which this pull request adds itself. The only relation to #3027 is the shared number of C01. The right text: #3027 also adds a ReductiveGroups §9D.10, and whichever merges second renumbers its addition.

## C03 — The description describes a Lean file the head does not have

The description says "the Lean states only real-bodied definitions and theorems statable against the pinned Mathlib and Tau Ceti" and "the targeted Lake build succeeds with `sorry` as the only warning". At the head `Suggested.lean` declares nothing: its namespace is empty, its docstring says why none of the three headlines is statable, and it elaborates with no warning at all. The right text: `Suggested.lean` declares nothing, says in its docstring what each headline lacks, and elaborates without warnings.

## C04 — The cited pages are those of the arXiv versions, and the References do not say so

The References (lines 1367–1390) give a journal and an arXiv version for Kaletha's two papers, Gan–Gross–Prasad, Mok and Hansen–Kaletha–Weinstein; only the Gross–Reeder entry says which pagination is meant. The pages cited are the arXiv ones: Kaletha's Theorem 3.1 is on p. 10 and Corollary 5.4 on p. 34 of arXiv v5 (kaletha-rigid lines 493 and 1601), while the Annals article occupies pp. 559–632; Mok's Theorem 2.5.4 is on p. 36 of arXiv v5 (mok-unitary line 1493). The source line of §AL.4.1.3 cites "Mem. Amer. Math. Soc. 235 (2015) … pp. 35–36" with these arXiv pages. Smallest change: add "page numbers are those of the arXiv version" to the five entries, and cite Mok in §AL.4.1.3 by the arXiv version.

## C05 — §4.1 gives no locator for the group `π₀(S_φ)` of pure inner twists

Line 781 cites "(1.1), p. 1, p. 2, and §5.4, p. 41" of Kaletha for the four groups. (1.1) is the group of (a), and p. 2 introduces pure inner twists without the group; `π₀(S_φ)` appears in diagram (1.2) on p. 3 (kaletha-rigid lines 102–108), which §5.3 already cites. Add "(1.2), p. 3".

## C06 — §7.2 gives no locator for Mok's definition of `Ψ₂`

Line 1079 supports "The discrete parameters `Ψ₂(G)` are the elliptic ones in `Ψ(G)`" by Mok's Definitions 2.4.3 and 2.4.5, pp. 23–24, which define the L-homomorphism attached to a parameter and the set `Ψ(U_{E/F}(N), ξ)`. `Ψ₂` is Definition 2.4.7, p. 25 (mok-unitary lines 1019–1021). Add it to the locator.

## N01 — Two page numbers are off by one page

In §1.4, Kottwitz's Proposition 10.4 with its proof is on p. 50 alone (kottwitz-bg-all-fields lines 2303–2318; p. 51 opens §11), not "pp. 50–51". In §1.2, "§5.1, p. 28" of Kaletha covers isomorphisms of twists and Fact 5.1; pure twists are named on p. 29 (kaletha-rigid line 1381).

## N02 — The superscript in `Hom(μ_n, Z)^{N_{E/F}}` of §1.6 is not explained

The second bullet of §1.6 (line 405) writes the superscript `N_{E/F}` and only says that the norm "is defined". Kaletha's (3.3) means the kernel of the norm; a reader may take it for the invariants or the image. Say "the kernel of the norm `N_{E/F}` on `Hom(μ_n, Z)`"; the Check below it already computes with that reading.

## Verified sound

| target | README claim | other side (computed, or source read) | verdict |
|---|---|---|---|
| §0.1 and Conventions (sample) | `‖Art(x)‖ = \|x\|⁻¹`; arithmetic Frobenius has norm q | degree of `weilArtinMap x` = normalized valuation; idele 2: `2·1·½ = 1`; Haines p. 9: `\|w\| = q^{val w}`, `val(Φ_geom) = −1` | agrees |
| §0.2 (sample) | `Ad(d(w)) e = ‖w‖ e` | `diag(a, a⁻¹) e diag(a⁻¹, a) = a²e`; `q = 3`: `3e`, opposite choice `e/3`; Haines §5.1, p. 10, same embedding | agrees |
| §0.3 (sample) | transition maps have finite kernel; `U(1)` not a direct product | kernel is `Gal(K'/K)`; `(1,j)(z,1)(1,j)⁻¹ = (z⁻¹,1)`; Kaletha §2, p. 9 | agrees |
| §0.4 | independence of K | a unipotent element of finite order over ℂ is 1; `(1,w)` has finite-order image | agrees |
| §1.1 (sample) | equivalent twists can give different `Ψ₀` | `G_m`: identity `+1`, inversion `−1`; `GL₃`: `(a,b,c) ↦ (−c,−b,−a)`; Kaletha p. 2 | agrees |
| §1.2 (sample) | isomorphism condition; `PGL₂` forms pure | `ψ₂⁻¹σ(ψ₂) = Ad(g z₁(σ) σ(g)⁻¹)`; `H¹(F, PGL₂) = Br(F)[2] = ℤ/2`; Kaletha pp. 2, 28; GGP p. 30 | agrees |
| §1.3 | conjugators in `G(F̆)`; unipotent b has no triple | `N(gσ(g)⁻¹) = 1 ≠ 4ⁿ`; `bⁿ = [[1,n],[0,1]]` not central; `(O ⊗ F̆)^σ = O` gives descent | agrees |
| §1.4 (sample) | `B(ℝ, G_m)`: only even m; `GL₂` class with `J_b = ℍˣ` | `x(j)·conj(x(j)) = \|a\|² > 0 = (−1)^m`; `J² = −I = ν(−1)`; Kottwitz §§2.3–2.7 pp. 8–9, Prop. 10.4 p. 50, §13.4 p. 66 | agrees (N01) |
| §1.5 (sample) | classes are `B(F,G)_basic`; automorphisms are `J_b(F)` | `{g : gJ = J·conj(g)} = ℍˣ`; Kottwitz §2.6, p. 9; Kaletha isocrystals p. 12 is p-adic, as the README says | agrees |
| §1.6 (headline, sample) | `H¹(Γ,u) = 0`; `H²(Γ,u)` is `ℤ̂`, `ℤ/2`, 0 | invariants of `X^*(u_{E,n})`: `a·N` with `a[E:F] ≡ 0 (n)`, order `(n,[E:F])`; ℝ: `(n,2)`; ℂ: `u = 1`; Kaletha Thm 3.1, p. 10 | agrees |
| §1.7 (sample) | split torus trivial; three classes for `SL₂/ℝ`, `Z = μ₂` | `ℤ/m → H²(μ_m) → Br` injective; fibres `1 + 2`; Kaletha (3.5), Fact 3.4, Prop. 3.5–3.6, Cor. 3.8 and remark, pp. 13–15 | agrees |
| §1.8 (sample) | left kernel is the image of `H¹(F, G_sc)` | `SU(2)`, `Z = 1`: 2 classes, `π₀(Z(Ĝ)^Γ) = 1`; `U(1)`: `N(z) = z·z⁻¹ = 1`, `Z⁺ = {±1}`; Kaletha Prop. 5.3 p. 33 | README right; see Source issues |
| §2.2 (sample) | unique standard `P_J`, J Galois-stable | `(g,w)P̂_J(g,w)⁻¹ = g P̂_{wJ} g⁻¹` forces `wJ = J`, `g ∈ P̂_J`; `U(3)`: J is ∅ or `{α₁,α₂}` | computation agrees; Borel unread |
| §2.3–2.4 | `D^×`: only `ᴸG` relevant | split torus of `D^×` central, no proper F-parabolic; Arthur, *Unipotent*, pp. 37–38; Haines p. 9 | agrees |
| §3.2 (headline) | `ρ(w) = φ(w,d(w))`, `Ad(ρ(w))N = ‖w‖N` | `Ad(φ(w))Ad(φ(d(w)))dφ(e) = ‖w‖N`; Gross–Reeder Lemma 2.1 p. 9 (`N ∈ 𝔥(q⁻¹)` for geometric Fr), Prop. 2.2 p. 10; `special n` exponents `i − (n−1)/2` | agrees |
| §4.1 (C05) | `S♮_φ = S_φ/(S_φ ∩ Ĝ_der)°`; `Q₈`; `GL₂`: `π₀(S⁺) = μ₂` | `x⁻¹Ad(φ(w))x` in a finite kernel, 1 at `x = 1`; `4·1² + 2² = 8`; preimage of scalars is `μ₂ × ℂˣ` | README right; see Source issues |
| §4.2 (headline, sample) | essentially tempered iff a central twist is tempered | polar splitting of `(Ĝ/Ĝ_der)(ℂ)` is Γ-equivariant; `Ĝ → Ĝ_ad × Ĝ/Ĝ_der` has finite kernel; `GL₂`: `diag(‖w‖^{2s},1)` unbounded | agrees; Arthur outline p. 3 |
| §5.1 (sample) | Whittaker data of `SL₂` are `Fˣ/Fˣ²` | `diag(t,t⁻¹)` sends a to `t²a`: 4, 2, 1 classes; stabilizer `t² = 1`; GGP pp. 30–31; Kaletha p. 41 | agrees |
| §5.3 | type (b) bijective over ℝ; packets 4 and 1 | `U(1,1)`: `2 + 1 + 1 = 4 = \|(ℤ/2)²\|`; `SL₂/ℝ`, `Z = μ₂`: `2 + 1 + 1 = \|μ₄\|`; GGP desideratum (2), p. 31; Kaletha (1.2) p. 3, (5.7) p. 41 | agrees |
| §6.1 (sample) | `φ_ψ(x) = ψ(x, d(w))`; no relevance | `ν_n(d(w)) = diag(‖w‖^{(n−1)/2−j})`; Arthur, *Unipotent*, pp. 25–26 (printed), outline pp. 3 and 5 | agrees |
| §6.2 (sample) | `s_ψ` central; `O_{2n}`-classes for `SO_{2n}` | `ψ(1,−1)` commutes with the image; `SO₂`: `χ ⊕ χ⁻¹`, swapped by `O₂`; Arthur outline pp. 2–4; GGP Thm 8.1 p. 26 | agrees |
| §7.1 | strings peeled from the top exponent | exponents `{e, …, −e}` have length `2e + 1`; unitary μ and `μ\|det\|^s`, s real, force `s = 0` | agrees |
| §7.2 (C06) | parity `type·(−1)^{b−1}`; unitary parity of Ĝ is `(−1)^{N−1}κ` | `SO₃`: `χ ⊠ ν₁` has sign `+1 ≠ −1`, so even multiplicity; Mok Rem. 2.4.6 p. 24, Thm 2.5.4(a) p. 36: `η = (−1)^{N−1}κ` | agrees |
| §7.3 | `\|·\|^{it}` localizes to `‖·‖^{−it}` everywhere | finite: `q^{−it} = ‖Fr‖^{−it}`; SR.5.2 sends uniformizers to arithmetic Frobenius; `recGL` pulls back along the norm | agrees |
| §AL.4.1.3 (R01) | inert Asai factors; product is Rankin–Selberg; twist exchanges signs | `e_i⊗e_j ↦ ±α_j e_j⊗e_i`, block polynomial `1 − α_iα_jX²`; product `∏_{i,j}(1 − α_iα_jX²)`; `χ_w(ϖ_v) = −1` inert, `χ_wχ_w̄(ϖ_v) = 1` split | (i), (iii) hold; (ii) unowned |
| §9D.10 (C01) | composition cocycle; quasi-split form unique up to inner | `(ηψ)⁻¹σ(ηψ) = Int(ψ⁻¹(c_η))·Int(c_ψ)`; kernel of `H¹(G*_ad) → H¹(Aut G*)` is the image of `Out(G*)(F)`, trivial by the F-pinning | agrees |

- Source locators checked against the text: 15 sampled targets and 8 further ones, in kaletha-rigid, kaletha-rigid-isocrystals, kottwitz-bg-all-fields, haines-stable-bernstein, gross-reeder, ggp, mok-unitary, arthur-unipotent-conjectures, arthur-endoscopic-classification (the outline) and flicker-twisted-tensors. All hold except the two page slips of N01 and the two missing locators of C05 and C06.
- Library declarations opened at the pin: 26 Tau Ceti names (for example `weilDegreeAbelianization_weilArtinMap` in `NumberTheory/ClassFieldTheory/WeilGroup/ArtinMap.lean`, `WeilGroupReal.norm` with `norm j = −1`, `WeilDeligneParameter.conj_N`, `WeilDeligneParameter.special`, `IsBoundedParameter`) and Mathlib's `TopologicalAbelianization`; the pinned Tau Ceti has no L-group, dual group or inner twist.
- Cross-roadmap citations resolved: every row of the table below, on main or in this pull request.
- Lean: `Suggested.lean` elaborates with no error and no warning; no declaration, no `sorry`, no `set_option`. There is nothing for the one-tactic probe or for a signature comparison.
- Dependency check: `depcheck: 25 roadmaps, 109 edges, 0 problem(s)`. Outside the roadmap folder the diff touches only the two supplier READMEs (20 and 65 added lines, no line changed or removed).
- Automatic checks of the worker: all passed at this head.
- Previous review: no finding; its six small corrections are unrepaired because the head is unchanged (C01–C06 above).

Downstream use: Hansen–Kaletha–Weinstein's Kottwitz conjecture (named in "Downstream consumers"), 6 clauses: basic b and `G_b` → §1.3; discrete φ → §§3.1, 4.1; `ρ ∈ Π_φ(G_b)` → §5.2; `S_φ`-representation attached to (π, ρ) → §5.3(c) with §4.1 (`S♮_φ = S_φ` for discrete φ); refined correspondence → §5.3 as data; shtuka cohomology and `r_μ` → not this roadmap (ReductiveGroups Layer 10 for `r_μ`).

Downstream use: Mok's global classification for `U_{E/F}(N)` (the statement Jiang–Zhang-type consumers need), 5 clauses: `Ψ₂(U_{E/F}(N), ξ_{χ_κ})` → §7.2; the sign of a constituent → AutomorphicLFunctionsAndLocalFactors §AL.4.1.3(iii), whose input (ii) has no provider (R01); `ψ_v` → §7.3; local packets and pairings → EndoscopicTransferAndUnitaryTraceComparison §11.0d; the multiplicity formula → §11.0e there.

Downstream use in Lean: the three headlines need the dual group with its Galois action or the group u; neither exists at the pins, so no probe statement can be written, and the docstring's reasons are right.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions | ReductiveGroupsPartII §RG2.5.1, §RG2.5.2 (*l-group*, `WeilLGroup`) | on main | yes | `WeilLGroup` is `Ĝ(R) ⋊ W` |
| Conventions | LanglandsParameterStacks §0.1 | on main | yes: sections ↔ crossed cocycles | — |
| Conventions | SmoothRepresentationsOfLocalGroups SR.0.4 | on main | yes (heading read) | — |
| Conventions | AutomorphicFormsOnReductiveGroups §2.4 | on main | yes (heading read) | — |
| 0.1 | ClassFieldTheory Layer 9 | on main | yes: the local Weil group | — |
| 0.3 | ReductiveGroupsPartII §RG2.5.1 (*langlands-dual-group*, *galois-action-on-dual-group*, `galoisActionOnPoints_finite`), §RG2.5.2 (*l-group*) | on main | yes | — |
| 0.4 | ReductiveGroups §4.1 | on main | yes: Jordan decomposition | — |
| Layer 0 Examples | ReductiveGroupsPartII §RG2.5.1 (`galoisAction_unitary`) | on main | yes | Check only |
| 1.1 | ReductiveGroups §9D.10 | added here | yes | number shared with #3027 (C01) |
| 1.1 | ReductiveGroups §7.2 | on main | yes: root datum | — |
| 1.1 | ReductiveGroupsPartII §RG2.5.1 (*dual-based-root-datum*), §RG2.5.2 (*l-group-change-of-pinning*) | on main | yes | — |
| 1.2 | EndoscopicTransferAndUnitaryTraceComparison §1.1 | on main | yes: `H¹` of a profinite group on a discrete group, twisting | no characteristic hypothesis in this part |
| 1.2 | ReductiveGroups §9D.10 | added here | yes: classes in `H¹(F, G_ad)` as Galois cocycles | — |
| 1.3 | BunGAndNewtonStrata §0.6, §1.11, §1.12, §1.13, §1.18, §1.44 | on main | yes: `B(G)`; `B(G)_basic ≅ π₁(G)_Γ`; decent representatives; `J_b`; basic; surjectivity for a torus centre | — |
| 1.3 | ReductiveGroupsPartII §RG2.1.1 (*steinberg-quasi-split*) | on main | yes: `H¹(L, H) = 1`, imperfect L included | — |
| 1.4 | EndoscopicTransferAndUnitaryTraceComparison §1.1, §1.2 | on main | yes: Tate–Nakayama over ℝ and ℂ | characteristic 0, which ℝ has |
| 1.4 | ReductiveGroupsPartII §RG2.1.5 | on main | yes: `π₁(G) = X_*(T)/Q^∨` | — |
| 1.4 | ReductiveGroups §4.3 | on main | yes: tori | — |
| 1.6 | ArithmeticGaloisDuality §R02.1.2, §R02.1.5, §R02.4.2 | on main | yes: cochains into inverse limits; extensions and `H²`; real and complex local terms | — |
| 1.6 | ClassFieldTheory Layers 5 and 8 | on main | yes (headings read) | — |
| 1.6 | ProfiniteCohomology Layer 7 | on main | yes: coinduced modules and Shapiro | — |
| 1.6 | ReductiveGroups §9D.1 | on main | yes: multiplicative type | — |
| 1.7 | EndoscopicTransferAndUnitaryTraceComparison §1.1, §1.9, §1.11 | on main | yes: surjectivity from a fundamental torus is in §1.9(b) | characteristic 0 on both sides |
| 1.7 | ReductiveGroups §9D.10 | added here | yes | — |
| 1.8 | EndoscopicTransferAndUnitaryTraceComparison §1.2, §1.9, §1.11 | on main | yes: §1.11 gives over ℝ the fibre and image the README states for `Z = 1` | — |
| 1.8 | ArithmeticGaloisDuality §R02.1.5 | on main | yes: unbalanced products | — |
| 1.8 | ReductiveGroupsPartII §RG2.5.2 (*dual-centre-and-fundamental-group*, *dual-isogenies-and-products*) | on main | yes | — |
| 1.9 | BunGAndNewtonStrata §1.11, §1.18 | on main | yes | — |
| 1.9 | EndoscopicTransferAndUnitaryTraceComparison §1.11 | on main | yes: Kottwitz's map | characteristic 0 only, as the README says |
| 1.9 | ReductiveGroupsPartII §RG2.5.2 (*dual-centre-and-fundamental-group*); ReductiveGroups §9D.1 | on main | yes | — |
| 2.1 | ReductiveGroupsPartII §RG2.5.2 (*l-group-levi-subgroup*, `LLevi`); ReductiveGroups §7.3 | on main | yes | — |
| 2.2 | FlagVarieties §3.1, §3.2 | on main | yes: unique standard representative; `g P_J g⁻¹ = P_J` gives `g ∈ P_J` | — |
| 2.2 | ReductiveGroups §7.3; ReductiveGroupsPartII §RG2.5.1 (*galois-action-on-dual-group*) | on main | yes | — |
| 2.3 | FlagVarieties §2.2, §3.1 | on main | yes | §2.2 on main consumes a gap of its own |
| 2.3 | ReductiveGroups §7.1, §7.2, §7.3 | on main | yes (headings read) | — |
| 2.3 | ModularCurves §0.5 | on main | yes: effective descent | — |
| 3.1 | LanglandsParameterStacks §0.1 | on main | yes | — |
| 3.1 | ExceptionalThetaCorrespondencesForG2 §0.7 | on main | yes: complex parameters of split groups | Check only |
| 3.2 | NilpotentOrbits Layer 2 | on main | yes: §2.1 Jacobson–Morozov in the group | — |
| 3.2 | ReductiveGroupsPartII §RG2.5.2 (*l-group-levi-subgroup*) | on main | yes | — |
| 3.2 | ExceptionalThetaCorrespondencesForG2 §0.7; LanglandsParameterStacks §1.13 | on main | yes: §0.7 has `\|w\| = q^{−deg w}`, as the Check says | Checks only |
| 3.3 | ReductiveGroupsPartII §RG2.5.2 (*l-group*); LanglandsParameterStacks §0.1, §0.2 | on main | yes: §0.2 has the finitely generated `ℤ_ℓ`-submodule description | §0.2 in Checks only |
| 4.1 | ReductiveGroups §§3.1, 3.3, 3.5 | on main | yes (headings read) | — |
| 4.1 | ReductiveGroupsPartII §RG2.5.2 (*dual-centre-and-fundamental-group*, *dual-isogenies-and-products*) | on main | yes | — |
| 4.1 | ExceptionalThetaCorrespondencesForG2 §0.8; ModularityAndLanglandsExtensions §3.13 | on main | yes: raw and fixed-split groups; `(ϱ, χ_ϱ)` | Checks only |
| 4.2 | ReductiveGroupsPartII §RG2.5.2; ReductiveGroups §4.3 | on main | yes | — |
| 4.2 | ExceptionalThetaCorrespondencesForG2 §0.7 | on main | yes: tempered means bounded Weil image | Check only |
| 5.1 | SmoothRepresentationsOfLocalGroups SR.2.3 (*whittaker-functionals*) | on main | yes: generic means nontrivial on every simple root subgroup | — |
| 5.1 | AutomorphicFormsOnReductiveGroups §§2.6–2.7 | on main | yes: `HasWhittakerModel` on globalizations | — |
| 5.1 | ReductiveGroupsPartII §RG2.1.2 | on main | yes (*rational-points-root-datum*) | — |
| 5.2 | SmoothRepresentationsOfLocalGroups SR.0.4; AutomorphicFormsOnReductiveGroups §2.4 | on main | yes (headings read) | — |
| 5.3 | ModularityAndLanglandsExtensions §3.13; ExceptionalThetaCorrespondencesForG2 §0.8 | on main | yes | Checks only |
| 6.1 | SmoothRepresentationsOfLocalGroups SR.5.2; AutomorphicFormsOnReductiveGroups §2.5 | on main | yes: §2.5's Check has `\|·\|^{1/2} ⊕ \|·\|^{−1/2}` | Check only |
| 6.2 | ReductiveGroups §9B.6 | on main | yes: orthogonal groups | — |
| 7.1 | AutomorphicFormsOnReductiveGroups §§3.2, 4.2 | on main | yes (headings read) | — |
| 7.1 | AutomorphicLFunctionsAndLocalFactors §AL.R.4, §AL.3.7.2 | on main | yes (headings read) | — |
| 7.2 | ModularityAndLanglandsExtensions §3.4 | on main | yes: exactly one of the two poles | — |
| 7.2 | ModularityAndLanglandsExtensions §3.8; EndoscopicTransferAndUnitaryTraceComparison §11.0e | on main | yes: discrete parameters, narrower | Checks only |
| 7.2 | AutomorphicLFunctionsAndLocalFactors §AL.4.1.3 | added here | (iii) is stated; its input (ii) is not provided | R01 |
| 7.3 | SmoothRepresentationsOfLocalGroups SR.5.2 | on main | yes: uniformizer to arithmetic Frobenius | — |
| 7.3 | AutomorphicFormsOnReductiveGroups §2.5 | on main | yes: `recGL` commutes with contragredients | — |
| 7.3 | EndoscopicTransferAndUnitaryTraceComparison §§11.0d–11.0e, §§11.0g–11.0h | on main | yes | — |
| AL.4.1.3 | AutomorphicLFunctionsAndLocalFactors §§AL.4.1.1, AL.4.1.2, AL.3.3.8, AL.3.6.1, AL.3.6.3 | on main | yes for (i) and (iii) | nothing for (ii): R01 |
| AL.4.1.3 | ReductiveGroupsPartII §RG2.5.2 (*dual-of-weil-restriction*) | on main | yes | — |
| 9D.10 | ReductiveGroups §§9D.3–9D.5, 9D.8 and Layer 7 | on main | yes (headings read) | — |
| 9D.10 | SchemeAndStackFoundations §§1.13–1.16 | on main | yes: torsors, contracted products and twisting | — |
| 9D.10 | ModularCurves §0.5 | on main | yes | — |

Overlap check: read LocalLanglandsCorrespondenceForG2, EndoscopicTransferAndUnitaryTraceComparison, ExcursionOperatorsAndSpectralActionPartII and GanGrossPrasadUnitaryGroups on main; nothing shared has two owners. Those roadmaps use extended pure inner twists, `S♮_φ`, `Ψ⁺`, relevance and Whittaker data for particular groups without defining them in general; inner twists in characteristic 0 (EndoscopicTransferAndUnitaryTraceComparison §1.6) are a special case of the added ReductiveGroups §9D.10, which the README says; `Ψ₂(G)` of ModularityAndLanglandsExtensions §3.8 is the elliptic part of §7.2's `Ψ(G)`. The open versions of these roadmaps in #4856 and #5417 were not available; ownership against them was not checked.

Source independence: 12 passages compared with 9 sources (§0.2 with Haines pp. 9–10; §1.4 with Kottwitz pp. 8–9; §1.6, §1.7, §1.8 with Kaletha pp. 10–18 and 33–34; §3.2 with Gross–Reeder p. 10; §4.1 with Kaletha isocrystals p. 13; §4.2 and §6.1 with Arthur's outline p. 3 and *Unipotent* pp. 25–26; §5.1 with GGP pp. 30–31; §7.2 with Mok pp. 23–25; §AL.4.1.3 with Flicker p. 297 and Mok pp. 35–36), none shared: the longest common run is about 13 words, the definition of `Z¹(u → W, Z → G)` (kaletha-rigid lines 577–578), which can be written in one way only. Largest share kaletha-rigid, about 35 of 114 page locators; contents compared with kaletha-rigid: independent (only §§1.6–1.8 follow its §§3–4, in the order the dependencies force: u, then the cohomology set, then the duality).

Research link: the vocabulary is that of Kaletha's rigid inner forms (2016) and rigid inner forms vs isocrystals (2018), Kottwitz's B(G) (2014), and the endoscopic classifications of Arthur (2013) and Mok (2015); the README names Hansen–Kaletha–Weinstein (2022), Lust–Stevens (2020) and Jiang–Zhang (2020) as the results later roadmaps would state with it. Rests on the README and the sources read.

## Not verifiable

- Borel, *Automorphic L-functions*: cited by section, no text available; it supports §0.4, §§2.1–2.4, §3.1 and §4.2, and §2.2 rests on it alone (its statement was recomputed).
- Arthur, *The endoscopic classification*, §1.4 of the monograph (§§7.1, 7.2): the monograph was not read; the locators into the outline were.
- Journal paginations of Kaletha, Gan–Gross–Prasad, Mok and Hansen–Kaletha–Weinstein: only the arXiv versions were read, so whether the published Corollary 5.4 of Kaletha reads as the arXiv one was not checked.
- #3027: no copy was available; its §9D.10 is known only from the list of ids that two pull requests add.
- Hansen–Kaletha–Weinstein, Fargues–Scholze, Dillery, Lust–Stevens and Jiang–Zhang: outside the sample, not opened in this round.

## Source issues

- **Error** in kaletha-rigid at Corollary 5.4, p. 34: the source says the left kernel of the pairing on H¹(u→W, Z→G) is trivial for every local field; it should be trivial for p-adic F or tori, and over ℝ equal to the image of H¹(ℝ, G_sc), as for SU(2) with Z = 1; affects a stated result.
- **Error** in kaletha-rigid-isocrystals at §4, p. 13: the source says the quotient of S_φ by the image of [S_φ ∩ Ĝ_sc]° differs from S_φ/[S_φ ∩ Ĝ_der]° when Z(G) is disconnected; it should be that they coincide, the two identity components having the same image; affects nothing.

## For the human reviewers

- ReductiveGroups §9D.10 (added here) states over any field what EndoscopicTransferAndUnitaryTraceComparison §1.6 on main states in characteristic 0 (classes in `H¹(F, G_ad)`, the quasi-split inner form); this README, lines 1189–1190, calls §1.6 a special case.
