# Review of IntegralRepresentationsOfGeneralLinearGroups (pull request #3298 at 6ebb936)
Folder: `TauCetiRoadmap/ShortGRH/IntegralRepresentationsOfGeneralLinearGroups/`
**Verdict:** needs changes

**Summary.** A review of the change against `main`: 751 changed lines since `30bd232`. I checked the new Layer 7 (7.1–7.9) and the new **In standard terms** paragraphs of Layers 1–6 statement by statement, with computed instances. I also checked every cross-roadmap section they cite, on main and, for FiniteReductiveGroups and IntegralWeylModulesOfGeneralLinearGroups, at the open head that revises them, and the two literature locators I could read (Tadić 1986, Casselman 1980). No statement of the change is false. The one finding concerns ownership: 7.6 (a) restates, as this roadmap's own, the isomorphism between pro-`p` Iwahori-fixed vectors and the `𝒯₁`-invariants of the Jacquet module for every smooth representation. LocalFactorsOfTwistsAndTypes §2.1 (b), (d) on main already states this. There are also one small correction (literature attributions in the Origin lines of Layer 7 without locators) and two format notes, none blocking. One question goes to the human reviewers: the source with the largest share of the locators, Green (1955), could not be read.

## R01 (P2) — 7.6 (a) restates, without citing it, a theorem that LocalFactorsOfTwistsAndTypes §2.1 (b), (d) on main already states

Two roadmaps on main would own the same theorem. The reader of 7.6 is told that the smooth case is new here: the Origin (lines 1819–1823) says the comparison of Iwahori-fixed vectors with the Jacquet module holds "here for every smooth representation by 6.4 (b)". Statement (a) (line 1857) then states "`pr_𝒩` maps `V^{I₁}` bijectively onto `(V_𝒩)^{𝒯₁}`" with a proof route of its own. The *Needs:* line (1872) and the paragraph "Results taken from other roadmaps" (line 2032) do not name LocalFactorsOfTwistsAndTypes.

LocalFactorsOfTwistsAndTypes §2.1 (on main) states this result for every smooth representation of a connected reductive group: (b) the projection `π^J → (π_N)^{M_{x,0+}}` is onto, and (d) it is an isomorphism, with `J = G_{x,0+}(N ∩ G_{x,0})`. Its displayed special case is `G = GL_n`, `x` the vertex fixed by `GL_n(𝒪)` and `P` standard, giving `(π^{K₁})^{N(k)} ≅ (π_N)^{M∩K₁}`. For `P = ℬ` this is exactly 7.6 (a):
- `J = K₁·(𝒩 ∩ GL_N(𝒪))` is the set of integral matrices that are upper unitriangular modulo `𝔭`, which is `I₁` of 6.1 (a);
- `M_{x,0+} = 𝒯 ∩ K₁ = 𝒯₁`.

Its route also uses the same input, `jacquet-lemma-smooth` of SmoothRepresentationsOfLocalGroups §SR.2a.1, and its §2.1 (c) (invertibility of `1_{JzJ}` for strongly positive `z`) is what 6.4 (b) provides here. The citation creates no cycle: LocalFactorsOfTwistsAndTypes cites no ShortGRH roadmap, and this README already cites its §§3.2, 3.4 and 7.2.

The smallest repair:
- Cite LocalFactorsOfTwistsAndTypes §2.1 (b), (d) for the bijection, in its case `G = GL_N`, `x` the vertex fixed by `GL_N(𝒪)`, `P = ℬ`, where `J = I₁` and `M_{x,0+} = 𝒯₁`. Do this in the Origin of 7.6 (in place of "here for every smooth representation by 6.4 (b)"), in its *Needs:* line, and in the list of general roadmaps on line 2032.
- Keep as this roadmap's own the clauses that are new: `pr_𝒩(U_t x) = ρ_𝒩(t)·pr_𝒩(x)`, the Hecke-operator correspondence, the characterisation of Iwahori eigenvectors, and (b), (c).
- The route through 6.4 (b) may stay as a second proof. The sentence of 6.4 **In standard terms** that rests on it remains true.

## C01 — The Origin lines of 7.4, 7.5, 7.6 and 7.8 attribute results to works without a theorem or page

These attributions have no locator, so a reader cannot find the result in the cited work:
- Carter (1985) for the product of the Steinberg character with a torus character (line 1734);
- Shintani, J. Math. Soc. Japan 28 (1976), for the norm map and the lift (line 1769);
- Casselman, Compositio 40 (1980), for the comparison of Iwahori-fixed vectors with the Jacquet module (line 1821);
- Tadić, Ann. ENS 19 (1986), and Bernstein, LNM 1041 (1984), for the unitary dual (line 1929).

Two of these I checked in the text:
- The classification used in 7.8 is Tadić 1986, Theorem D, pp. 338–339 (Tadic1986 lines 162–173). That theorem lists exactly the blocks `u(δ, n)` and `ν^α u(δ, n) × ν^{−α} u(δ, n)`, `0 < α < 1/2`, that 7.8 uses.
- The comparison cited in 7.6 is Casselman 1980, Propositions 2.4 and 2.5, pp. 395–396 (Casselman1980 lines 294–316), stated there for admissible representations.

Adding these locators, and the theorem numbers meant in Carter and Shintani, would make the Origin lines checkable.

## N01 — Layer 7 fixes two normalisations that no Check pins

The sign in 7.4 (a) and the factor `q^{(N−1)/2}` in 7.7 (b) each have an evident wrong variant. Two one-line Checks would pin them:
- At `n = 2`, `μ(1) = q = St_2(1)`, and at a regular elliptic element `μ = −1 = St_2`. The sign `(−1)^{n−1}` would give `−q`.
- For the trivial representation of `GL_2(F)`, `P_x = X² − (q + 1)X + q = (X − 1)(X − q)`. Its Satake parameter is `(q^{1/2}, q^{−1/2})`, so the roots are that parameter times `q^{1/2}`, not the parameter itself.

## N02 — Untouched text: three sentences narrate the library's history and name declarations absent at the pin

The sentences beginning "On Tau Ceti's main branch, later than the revision pinned here" (1.2, line 261; 2.3, line 491; 6.8, line 1547) describe a state of the library rather than a fact at the pin. The declarations they name (`TauCeti.pluckerBasisSubalgebra`, `TauCeti.weylForm`, `TauCeti.weylForm_apply_self_pos`, `TauCeti.weylForm_rationalWeylRep_apply`, `TauCeti.glnHeckePolynomial`) do not occur in the pinned Tau Ceti. A separate pull request could drop them or restate them once the pin moves.

## Verified sound

| Statement | Instances tried | Values computed (one side / other) | Result |
|---|---|---|---|
| 7.1 (a) model = `V_{λ_κ+e}` | `N = 2`, one column of height 1; one row of length `a` | char `x_0 + x_1 = s_{(1)}`; one row: `Sym^a` (1.3 (f)) = `V_{(a,0)}` | holds |
| 7.1 (b), (d) form, hook number | `κ` one column of height 2 in `N = 3`; one row `a` | `‖Δ_2‖²_F = 1 + 1 = 2` = hooks of `(1,1)`; `a!` = hooks of `(a)`; `⟨ev_{y_p}, ev_{y_p}⟩_G = 1` (2.4 (d)) | holds |
| 7.1 (c) `P_κ` isometry | 2.2 (a) | `⟨P ξ, P η⟩_F = H·ξᵀGη`; `⟨·,·⟩_λ = ⟨·,·⟩_F/H` with conjugate first slot gives `ξ*Gη` | holds |
| 7.2 (a), (b) ring map, restriction | `GL_2(𝔽_q)` at `1`; block matrix | `Ind_{1,1}(1⊗1)(1) = q + 1` = number of lines; `[[a,x],[0,b]] = diag(a,b)·u`, `u` runs over `𝒰` once | holds |
| 7.3 (a) `C_η = −R_{T_{(n)}}` | `n = 1`; `n = 2` at `1` and at elliptic `g` | `n=1`: `−θ̃` both sides; `1`: `−(q+1)+2q = q−1` vs `−R_T(1) = q−1`; elliptic: `−(θ(z)+θ(z^q))` both | holds |
| 7.3 (c) degree of `Ξ_c` | `r = 2`, `c` irreducible; `c = (X−a)(X−b)` | `(q−1)(q²−1)/(q²−1) = q−1` (cuspidal); `(q−1)(q²−1)/(q−1)² = q+1` (principal series) | holds |
| 7.4 (a) `μ = (−1)^n St_n` | `n = 1`; `n = 2` at `1`, at elliptic | `μ = −1` vs `−1`; `μ(1) = q` vs `St_2(1) = q`; `μ = −1` vs `St_2 = Ind_B1 − 1 = −1` | holds |
| 7.4 (b) `St_n` at `z` | `GL_2`, `d = 1`, `Q = q²` | `(−1)^2·(−1) = −1` vs `ε_Gε_C·\|C\|_p = −1` | holds |
| 7.4 (c) `R_T·St` | `m = 1`; `m = 2` at `1` | `θ̃ = Ind θ̃`; `−(q−1)·q` vs `(−1)^1·\|GL_2\|/(q²−1) = −q(q−1)` | holds |
| 7.5 (a), (b) norm, descent | `(δσ)^{ord σ}` in `GL ⋊ Γ`; induced trivial character | `δσ(δ)⋯σ^{m−1}(δ)` = `Nm_σ(δ)`; induced = `\|Γ\|` on `GL_m(k′)`, `0` off it, so `A′ ↦ A′ + \|Γ\|𝟙` | holds |
| 7.5 (c) prime degree, `ε = +1` | `l ∤ m`, `Q′ = q^{lm}`; `m = 1` | exponent `j(q^{lm}−1)/(q^m−1)` gives `θ_P∘N`; `m = 1`: `Ψ(δσ) = χ(N δ)`, `A = 1`, `ε = 1` as FiniteReductiveGroups §5.11 (d) | holds |
| 7.6 (a) Hecke vs `ρ_𝒩` | `GL_2`, `t = diag(ϖ, 1)` | `[𝒩₀ : t𝒩₀t⁻¹] = q` vs `δ_ℬ(t)⁻¹ = q`; `t⁻¹𝒩̄₁t`: entry `ϖ·n` ∈ `𝔭` | holds; R01 is ownership |
| 7.6 (c) `ξ_θ` vs normalised | `N = 2` | `δ_ℬ^{1/2}·\|t_0t_1\|^{1/2} = \|t_0\|^{1}\|t_1\|^{0}` = `ξ_θ` exponents `N−1−i` | holds |
| 7.7 (a) Satake on exponents | `GL_2`, `T_1`, `T_2` | `q^{1/2}e_1(q^{−1/2}y) = e_1(y)`; `q^{0}e_2(q^{−1/2}y) = q^{−1}e_2(y)`; 6.5 (b): `q^0`, `q^{−1}` | holds |
| 7.7 (b) Hecke polynomial | trivial rep of `GL_2(F)` | `t_1 = q+1`, `t_2 = 1`: `P = (X−1)(X−q)`; parameter `(q^{1/2}, q^{−1/2})`·`q^{1/2}` = `(q, 1)` | holds |
| 7.7 (c) spherical in every subrep | `GL_2`, normalised `Ind(\|·\|^{−1/2}, \|·\|^{1/2})`, and reversed | `\|θ_0\| = q ≥ \|θ_1\| = 1`: socle trivial, spherical; reversed: socle `St`, excluded by order | holds |
| 7.8 (b) strings | trivial `GL_2`; unitary `GL_1`; `\|·\|^s × \|·\|^{−s}` | top `q`, `\|c\|² = q² = q^{N+m−2}`; `1 = q^0`; tops `q^{1/2±s}`, product `q²` | holds; Tadić Theorem D |
| 7.8 (c) ⇒ 6.8 (a), (b) | trivial `GL_2` | `c = q`: `P(q²) ≠ 0`, `q² > q^0`; `c = 1`, `k = 2`: roots `1, q` | holds |
| 7.9 (a) interlacing | `n` one row, `n⁺` two rows, `κ(1) = a` | `ν = (a+e, e)`, `μ = (e + κ′(1))`; `a+e ≥ e+κ′(1) ≥ e` | holds |
| 3.1 **In standard terms** | `N = 3`, `κ(1) = 1` | `λ_{κ′} = (1,1,0)` = `D − λ_κ(N−1−i)`; weight `(0,0,−1) = −w₀(1,0,0)` | holds |
| 5.3 **In standard terms** (b) | `r = 1` | `1/(q−1)` vs `(1 − 1/q)/q`; general: `q^{−r}∏(1−q^{−j}) ≥ (1 − r/q)q^{−r}` | holds |
| 5.4 **In standard terms** | `σ` a generator | `det Nm_σ(δ) = ∏σ^i(det δ) = N_{k′/k}(det δ)`; `θ_x^{(q^l)} = θ_x^{(q)}∘N` | holds |
| 6.4 **In standard terms** | `pr_𝒩∘U_t = ρ_𝒩(t)∘pr_𝒩` | `U_t` injective ⟺ `pr_𝒩` injective on `V^{I₁}` (`ρ_𝒩(t)` invertible) | holds |
| R01: LocalFactorsOfTwistsAndTypes §2.1 (d) | `GL_N`, vertex of `GL_N(𝒪)`, `P = ℬ` | `J = K₁(𝒩 ∩ GL_N(𝒪)) = I₁`, `M_{x,0+} = 𝒯₁`: same map as 7.6 (a) | duplicate |
| Headline theorems | `Suggested.lean` (unchanged) | declares nothing; Layer 7 needs the ring `𝓗(k)`, Jacquet modules of `GL_N(F)`, the model: none at the pins | consistent |

- Literature locators checked in the text: 3 (Tadić 1986, Theorem D; Casselman 1980, Propositions 2.4, 2.5), with 2 sources.
- Cross-roadmap sections resolved on main: 34. These are ClassicalGroups §§0.4, 3.3, 4.1–4.3, 6.1; CompactGroups §4.1; ReductiveGroups Layer 7c; SmoothRepresentationsOfLocalGroups §§SR.0.3, SR.2.1–SR.2.3, SR.2a.1, SR.3a.1, SR.3.3, SR.4.1–SR.4.3, with 13 anchors; SmoothRepresentationsOfLocalGroupsPartII §4.1; AutomorphicSpectralTheory §7.0b; FiniteReductiveGroups §§5.2, 5.4, 5.6 (b), 5.11 and its labels; IntegralWeylModulesOfGeneralLinearGroups Conventions, §§0.1, 3.1, 3.2; LocalFactorsOfTwistsAndTypes §§2.1, 3.4, 7.2.
- Open head of the pull request that revises FiniteReductiveGroups and IntegralWeylModulesOfGeneralLinearGroups: same numbers and subjects for every cited section.
- Inbound citations of Layer 7: AdelicUnitaryGroupsAndAlgebraicModularForms §8.6 cites 7.1 (c) correctly. No section of Layers 1–6 needs Layer 7.
- Library declarations: none new in the change. The five Tau Ceti names of N02 are absent from the pinned Tau Ceti.
- Automatic checks: all passed. Dependency check: `depcheck: 45 roadmaps, 390 edges, 0 problem(s)`.
- Elaboration of `Suggested.lean` (unchanged, no declarations): `lake env lean`, exit 0, no output. There were no declarations, so no `#check` comparison was needed.
- Changes outside the folder: none (the pull request touches only the 22 READMEs it names).
- Overlap check: read FiniteReductiveGroups and IntegralWeylModulesOfGeneralLinearGroups (main and the open revision), DeligneLusztigTheory (open), DeterminantsOfThetaLiftChains (main), LocalFactorsOfTwistsAndTypes and BaseChangeAndGaloisRepresentationsForUnitaryGroups (main). The only shared object is the Iwahori–Jacquet bijection of 7.6 (a), whose owner is LocalFactorsOfTwistsAndTypes §2.1 (R01).

Source independence: changed passages only. 11 passages were compared with 2 sources (Tadic1986 Theorem D, Casselman1980 Propositions 2.4–2.5) and with the 5 supplier roadmaps they paraphrase, by 8-word shingles: nothing is shared beyond titles and section headings. The largest share is Green (1955), 7 of about 57 literature locators, and its text could not be read. The added Layer 7 follows this roadmap's own layers (7.1 ↔ Layers 1–2, 7.9 ↔ 3.4, 7.2–7.5 ↔ Layers 4–5, 7.6–7.8 ↔ Layer 6), not a source's contents.
Research link: Layer 7 identifies the route's objects with Green's characters of `GL_n(𝔽_q)` (Green 1955), Shintani descent (Shintani 1976), Casselman's Iwahori–Jacquet comparison (Casselman 1980) and Tadić's unitary dual (Tadić 1986). These are the standard inputs that the family's proof of GRH for Dirichlet L-functions uses through Layers 1–6. This rests on the README summary and on Tadic1986 and Casselman1980.

## Not verifiable

- Green (1955), Trans. AMS 80, Theorems 2, 9, 12–14 (7.3 Origin): the publisher's host is in no licence class of the sources service; not read.
- Goodman and Wallach (2009), Theorem 8.1.1 (7.9 Origin): a book with no legal open copy.
- Fulton and Harris (1991), §15.5 (3.2 **In standard terms**): a book with no legal open copy.
- Carter (1985), Shintani (1976), Bernstein (1984) in the Origin lines of 7.4, 7.5, 7.8: no locator to check (C01).
- Sampled targets 2.5, 5.2 and 6.2 lie in untouched, unaffected text and were not re-checked.

## Source issues

- none

## For the human reviewers

- Not tested: Green (1955), the source with the largest share of the locators (7 of about 57), could not be read (Trans. AMS host in no licence class). Wording and arrangement were not compared with it; Layer 7 follows the roadmap's own layers.
