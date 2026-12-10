# Review of AutomorphicBundles (pull request #5133 at d46e653)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 408 changed lines since `46f53a0`. It checked the four new sections (11.22, 12.24–12.26) and the new scope and supplier-contract lines against their supplier citations and the Mathlib and Tau Ceti declarations they name, and their mathematics holds on every instance tried. Two findings block, both in 12.25 and both repaired by a citation and a sentence: the finiteness of the cusp set, which the filtered-colimit property of the constant-term module needs, rests on class-number inputs that no cited section supplies; and IntegralIwasawaTheory §9.3, earlier in the merge order, already defines a Hilbert constant-term module over a different set of cusps, with neither text relating the two. Two small corrections and two format notes do not block, and two points are left for the human reviewers.

## R01 (P2) — The finiteness of the cusp set in 12.25 rests on class-number inputs that no cited section supplies, and the filtered-colimit property of the constant-term module needs it

`C_{k,m}(U; −)` commutes with filtered colimits only because it is a finite product of the functors `C_c`. 12.25's first API bullet relies on this, and 12.24 calls these modules "finite products of such functors". If `Cusp(U)` were infinite, 12.24's own third Check (infinite products) shows that the conclusion fails. The finiteness argument (lines 5423–5426) ends: "which reduces finiteness to double cosets of `B(A_{F,f})`, where strong approximation for the unipotent radical and finiteness of ray class groups apply". The *Needs:* line (lines 5501–5505) cites 7.2–7.5, 11.15, 11.22, 12.17, 12.19, 12.24 and Tau Ceti's `Representation.charEigenspace`. None of these states the Iwasawa decomposition or finiteness of class numbers. 7.2 identifies the cusps with `B(F)_+\GL₂(A_{F,f})/U` but asserts no finiteness. Both inputs are stated on main, in a roadmap this README already cites as a supplier and which comes earlier in the merge order. AdelicAlgebraicGroups §3.4 has *Finiteness of class numbers* for every linear algebraic group, so for the Borel `B`, and *Class numbers of semidirect products* for `B = T ⋉ N`. AdelicAlgebraicGroups §3.1 has the *Adelic Iwasawa factorization*.

The smallest repair is to add "AdelicAlgebraicGroups §3.1 (adelic Iwasawa factorization), §3.4 (finiteness of class numbers, applied to `B`)" to 12.25's *Needs:* line, to the AdelicAlgebraicGroups entry of the supplier contracts and to Layer 12's Dependencies. Alternatively, finiteness could be derived from 7.3's finite-type minimal model, whose boundary consists of copies of `Spec O`, citing 7.3 for it.

## R02 (P2) — 12.25 makes this roadmap a second owner of the constant-term module of Hilbert modular forms beside IntegralIwasawaTheory §9.3, with a different set of cusps, and neither text relates the two

An implementer meets two modules called the constant-term module, which differ on torsion coefficients, and nothing says how they compare. IntegralIwasawaTheory on main, §9.3 (README line 1393), says: "Define `C_{p,k}(ψ,B)` as the ψ-eigenmodule of the sum of the weight-k constant lines at admissible p-unramified cusps, with cusp-label identifications and the diamond action above". Its constant-term map is `const_p : M_k(𝔫,ψ,B) → C_{p,k}(ψ,B)`. Admissibility "means that action is trivial" (line 1385), and §9.3 says these lifting inputs are "owned here". IntegralIwasawaTheory is 31st in the merge order and AutomorphicBundles 194th. 12.25 now defines `C_{k,m}(U; B)`, `const_U` and the `ψ`-eigenparts for characters of `U/U′`, and the scope list claims "Hilbert constant-term modules with the total constant term" (lines 5716–5719). At parallel weight and prime-to-`p` level every cusp is `p`-unramified (IntegralIwasawaTheory's own Check), so both modules are built from the constant lines at the cusps. They differ where the stabilizer acts nontrivially. 12.25's second Check (`ε_c` with image `{±1}`, `p = 2`) gives `C_c(O/2O) = D_{k,m,c} ⊗_O O/2O ≠ 0` at a cusp that the sum over admissible cusps omits. On `O`-flat coefficients both are zero at such a cusp. The characters also differ: IntegralIwasawaTheory uses characters of the narrow ray group through the diamond action, and 12.25 uses characters of the level group `U/U′`.

The smallest repair is one sentence in 12.25 that cites IntegralIwasawaTheory §9.3 and states this relation (agreement on flat coefficients at parallel weight and prime-to-`p` level; the extra torsion `D ⊗ B[I_c]` at non-admissible cusps; level-group rather than diamond characters). The same sentence would go in a line under "It leaves to other roadmaps", naming IntegralIwasawaTheory §9.3 as the owner of the parallel-weight, `p`-unramified-cusp module with diamond characters, so that 12.25 owns Diamond's prime-to-`p` splitting setting with weights `(k, m)`.

## C01 — 12.25's *Needs:* line omits 7.1, which its level-group bullet uses for the multiplicativity of the action

The `HilbertConstantTerm.levelGroup` bullet (lines 5483–5485) justifies multiplicativity because "the translations act on the lines of 7.1 through the universal family". The compatibility of `ω_θ` and `δ_θ` with prime-to-`p` level maps is stated in 7.1 (lines 2041–2042), not in 7.2–7.5. Adding "7.1 (the lines and their compatibility with level maps)" to the *Needs:* line (lines 5501–5505) would make it complete.

## C02 — Untouched text: the Downstream consumers paragraph of the README (lines 5674–5678) names IntegralIwasawaTheory among the roadmaps that use Layers 11–12, but it uses none of them

IntegralIwasawaTheory on main cites no section of AutomorphicBundles. It is earlier in the merge order, and its §9.3 builds its own Hilbert cusp geometry and constant terms. Taking it out of that list, or describing it as a neighbour with its own Hilbert forms (§9.3), would make the sentence true. This is for a separate pull request; it bears on R02.

## N01 — In the `HilbertConstantTerm.levelGroup` bullet (line 5485), `B(F)_+gU′ ↦ B(F)_+gδU′` is a right action of `Δ` on `Cusp(U′)`

For non-abelian `Δ`, applying `δ` and then `δ′` gives `gδδ′U′`. Saying "on the right", and that the induced left action on families is `(δx)_c = x_{cδ}` transported, would fix the convention that the equivariance of `const_{U′}` uses.

## N02 — Untouched text: the PadicPeriodRings range at lines 2606 and 5895 is still wider than PadicHodgeTheory §0.1 names

"§§1.1–1.9, 2.1–2.8, 3.1–3.3" could read "§§1.1–1.9, 2.1, 2.5, 2.8, 3.1–3.3", as the previous review noted. Either form is acceptable.

## Previous findings

The previous report on this folder (a review of another pull request, at `4e8b9f1`) raised no finding and no small correction. Its one format note is not repaired: "§0.1 (the Tate–Sen and de Rham-ring input from PadicPeriodRings §§1.1–1.9, 2.1–2.8, 3.1–3.3)" stands at line 2606 and in the supplier row at line 5895. This is untouched text, carried as N02.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result |
|---|---|---|---|
| 11.22 scalar product `AF(k,M)⊗AF(l,M′)→AF(k+l,M⊗M′)` | `M=0`; `M=M′=R/p`; boundary monomials | target `AF(·,0)=0`; `R/p⊗R/p=R/(p)`; `q^a(du/u)^k·q^b(du/u)^l=q^{a+b}(du/u)^{k+l}` | holds |
| 11.22 commutativity of `AF(•,B)` and of the Hilbert algebra | swap on `L⊗L`, `L` invertible, local frame `e` | `σ(e⊗e)=e⊗e`, so `fg=gf` with no sign | holds |
| 11.22 `Λ_U(R)` is a subgroup | `(0,0)`; sums; negatives | `χ_0=1`; `χ_{n+n′}=χ_nχ_{n′}`; `χ_{−n}=χ_n⁻¹` | holds |
| 11.22 Check: flat `R` forces `k+2m` parallel | `R=O`; `R=O/p` (excluded) | `pⁿO≠0`, so parallel by 11.15's dichotomy; parallel+parallel=parallel | holds |
| 11.22 cusp ideal `Esub(W)⊗Ecan(W′)` | 5.10's `Esub=Ecan⊗I_D`; `I_D` invertible | `=Ecan(W⊗W′)⊗I_D=Esub(W⊗W′)`; `I_D⊗M→O⊗M` injective since `O_D` flat | holds |
| 12.24 Check `R=ℤ`, `d=n` | `B=ℚ, 𝔽_ℓ, ℤ/n`; `0→ℤ→ℤ→ℤ/n` | `κ(ℚ)=0`; `κ(𝔽_ℓ)=𝔽_ℓ` iff `ℓ∣n`; `κ(ℤ)=0→κ(ℤ/n)=ℤ/n` not onto | holds |
| 12.24 universal-coefficient sequence | `0→Z→P⁰→I→0`, `0→I→P¹→Q→0`; `d=n` on `ℤ` | `0→Tor₂(Q,B)→Z⊗B→κ_d(B)→Tor₁(Q,B)→0`; `ℤ`: `κ(B)=B[n]=Tor₁(ℤ/n,B)` | holds |
| 12.24 dévissage | prime filtration; Dedekind `R` with `Frac R`; `d=p`, `η=0` | needs only middle exactness of `F` and injectivity of `G` on first term; `F(R)↪F(Frac R)`; `η_ℚ` injective, `η_{𝔽_p}` not | holds |
| 12.24 Check on infinite products | `P⁰=⊕_ℕℤ`, `B=∏ℤ` | image of `⊕_n∏_iℤ` has bounded supports; `(e_i)_i` has unbounded support | holds |
| 12.24 eigenpart as `κ_{d_ψ}` | `d_ψ:P⁰→P¹×∏_S P⁰` | kernel `={x: dx=0, sx=ψ(s)x, s∈S}=κ_d(B)[ψ]`; finite product of flats flat | holds |
| 12.24 norm and idempotent | `C_p` trivial on `𝔽_p`; Tau Ceti `charSum_apply_of_mem` | `V[1]=V`, `N_1V=pV=0`; `charSum` is `Nat.card G •` on `V^χ`, needs `Fintype G` | holds |
| 12.25 `C_c(B)=D⊗B[I_c]` | `I_c=0`, `O`, `ϖ^rO` | `D⊗B`; `0`; `D⊗B[ϖ^r]` | holds |
| 12.25 Check `p=2`, `ε` image `{±1}` | `B=O`, `O/2O`; odd `p` | `I=2O`, `C(O)=0`, `C(O/2)=D⊗O/2`, base change not onto; odd `p`: `I=O`, both `0` | holds |
| 12.25 `ε_c̃` against 7.5 | 7.5's relation at `t=0`; central `γ=diag(u,u)` | `r_0=χ_m(α)χ_{k+m}(δ)r_0`; `ε=χ_{k+2m}(u)=1` under `Λ_U` | holds |
| 12.25 `const_mul` | degrees `s+s′=0` in `N⁻¹Λ_+∪{0}`; `ε` in `(k,m)` | only `s=s′=0`; `ε_{k+k′,m+m′}=ε_{k,m}ε_{k′,m′}` | holds |
| 12.25 finiteness of `Cusp(U)` | Iwasawa; finite index of `U∩GL₂(Ô)`; `B` double cosets | true; inputs named in prose, none cited | R01 |
| 12.25 against IntegralIwasawaTheory §9.3 | cusp with `ε` image `{±1}`, `p=2`, `B=O/2O`; flat `B` | 12.25: `D⊗O/2≠0`; §9.3: cusp not admissible, omitted; flat `B`: both `0` | R02 |
| 12.25 Check, stabilizer order divisible by `p` | `σ_c` trivial, `R=O/ϖ` | invariants contain `C_c(R)≠0` unless `I_c=O`; norm on the orbit `=|Δ_c|·(…)=0` | holds |
| 12.25 direction of the actions | `ρ_δ:g↦gδ` on `Y_{U′}` | `ρ_{δδ′}=ρ_{δ′}∘ρ_δ`, so `ρ*_{δδ′}=ρ*_δρ*_{δ′}` (left); `c↦cδ` right | holds (N01) |
| 12.26 presentation by a flat two-term complex | affine smooth `V₀`, `V₁` étale over `V₀×_XV₀` | `Γ(X,E⊗M)=ker(Γ(V₀,E)⊗M→Γ(V₁,E)⊗M)`; both `R`-flat; qc and separated by ShimuraCompactifications §7.3 | holds |
| 12.26 left action from 12.12 | `δ, δ′` normalizing `K′` | `δK′·δ′K′=δδ′K′`, multiplicity 1, whatever the coset orientation; 12.12 a ring homomorphism | holds |
| 12.26 sequence over a Dedekind `R` | `Tor₂=0` | `0→AF(W,R)⊗M→AF(W,M)→Tor₁(Q,M)→0` | holds |
| 12.26 Checks | `K′=K`; weight 0, residue field of characteristic dividing `|Δ|` | `Δ=1`, `AF[1]=AF`; `N_1(1)=|Δ|·1=0` | holds |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 11.22 | ShimuraCompactifications §4.10 | yes (main, untouched) | yes: refinement isomorphisms for `E⊗_B M`, every `M` | fan compatibility of products |
| 11.22 | SchemeAndStackFoundations §1.22 | yes (main) | yes: quasi-coherent modules on stacks with presentations | tensor of sections used as in 5.10, 11.20 |
| 12.24 | SchemeAndStackFoundations §2.23a | yes (added in this pull request) | yes: kernel form over a finite generating set, left exactness, filtered colimits for finitely generated `G` | |
| 12.26 | ShimuraCompactifications §7.3 | yes (main, untouched) | yes: smooth separated of finite type, algebraic space at neat level | atlas existence |
| 12.26 | ShimuraCompactifications §4.3 | yes (main, untouched) | yes: `ToroidalHeckeSpan`, used through 12.11 | |
| 12.26 | SchemeAndStackFoundations §1.22 | yes (main) | yes: sections through a presentation | |
| supplier row, line 5875 | SchemeAndStackFoundations §2.23a | yes | yes: also `charEigenspaceBaseChangeEquiv` (flat `R′`, finitely generated `G`) | |
| 12.25 (finiteness) | nothing cited | — | — | AdelicAlgebraicGroups §§3.1, 3.4 would supply it (R01) |

- Source locators checked against a text: 0. The four new sections cite no source ("*Source:* none") and derive their statements from cited sections and declarations.
- Library declarations opened at the pins: 15 Tau Ceti (`TensorKer.lean`: `surjective_tensorKer_iff`, `injective_tensorKer_iff`, `bijective_tensorKer_of_flat`; `LinearCharacter/Eigenspace.lean`: `charEigenspace`, `charEigenspace_eq_invariants_charTwist`, `charEigenspace_one`, `charSum`, `charSum_apply_mem`, `charSum_apply_of_mem`, `charSum_comp_charSum`; `Invariants.lean`: `mem_invariants_iff_of_closure_eq_top`; `BaseChange.lean`: `invariantsBaseChangeEquiv`, needs `Monoid.FG`; `GroupAlgebra/CharIdempotent.lean`: `charIdempotent`, `isIdempotentElem_charIdempotent`, `range_asAlgebraHom_charIdempotent`). Also 6 Mathlib declarations: `Module.Flat.lTensor_exact`, `LinearMap.tensorKer`, `LinearMap.tensorKerEquiv`, `TensorProduct.directLimitLeft`, `IsNoetherianRing.induction_on_isQuotientEquivQuotientPrime`, `CategoryTheory.ShortComplex.mono_τ₂_of_exact_of_mono`. All exist, with the hypotheses the README states. Tau Ceti's universal-coefficient files are the cohomological Hom form, not 12.24's Tor form.
- Internal citations of the new sections resolved: 0.4, 5.10, 7.1–7.5, 11.1, 11.15, 11.19, 11.20, 12.2–12.4, 12.6, 12.9, 12.11–12.13, 12.16, 12.17, 12.19. Their API names (`associatedCoefficient_tensor`, `integralLeviCoefficient_sub`, `classicalForms_multiply`, `ramifiedHilbertLine_baseChange`, `HilbertQExpansion.fineLevel`, `ramifiedHilbertFormalDescent_refine`) are present.
- Cross-roadmap citations resolved: 6 sections (ShimuraCompactifications §§4.3, 4.10, 7.3; SchemeAndStackFoundations §§1.22, 2.23a) plus AdelicAlgebraicGroups §§3.1, 3.4 and IntegralIwasawaTheory §9.3 read for R01 and R02.
- The README at the merge base against the head: 408 lines added, 0 removed; 13 layers, none removed, retitled or added; four headings added; no Lean declaration changed; files changed outside the four folders of this pull request: none.
- Automatic checks: all passed (the gate's only note is the bare `import Mathlib`, never a finding). Dependency check: `depcheck: 34 roadmaps, 178 edges, 0 problem(s)`, no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean` (unchanged by this pull request): one warning, `declaration uses sorry` at line 79. Its three elaborated types, in the worker's signature listing, carry every binder of their statements; `#check` was not run again because the file did not change.
- The pull request's text against this head: twelve sections in four roadmaps (2+4+4+2); the four AutomorphicBundles titles match the headings; 0 deletions in this folder; no Lean file changed; the one new citation between the four roadmaps is 12.24 → SchemeAndStackFoundations §2.23a, which does not cite AutomorphicBundles back; the three open pull requests that also change this roadmap (#3027, #4628, #4629) merge cleanly with it. Nothing in the text is contradicted.

Overlap check: read ShimuraCompactifications, PerfectoidShimuraVarieties, HodgeTateAndCanonicalSubgroups. Shared: Hilbert `q`-expansions and their constant terms, owned by ShimuraCompactifications Layer 8 in Dimitrov's tame setting and by this roadmap (12.17–12.19, now 12.25) in Diamond's prime-to-`p` setting, with the division stated in the scope. Nothing else shared. A search by object found IntegralIwasawaTheory §9.3, owner of `C_{p,k}(ψ,B)` (R02). No roadmap on main or in the open pull requests states 12.24's coefficient functor or its Tor sequence (searched "two-term complex", "universal coefficient"), so this roadmap owns it as an API for coefficient change.

Source independence: changed passages only; 0 source passages compared, as the new sections cite no source; 5 passages compared with the Tau Ceti module docstrings they name (TensorKer, LinearCharacter/Eigenspace, BaseChange, Invariants, GroupAlgebra/CharIdempotent) and with SchemeAndStackFoundations §2.23a: no shared run beyond formulas and declaration names; largest share of locators in the changed text: none; arrangement not compared, since no layer is added, removed or reordered.

Research link: the roadmap builds automorphic vector bundles and integral classical forms on Shimura varieties (Milne90, LanPEL, Diamond21–22), used by Caraiani–Scholze (2017) and Boxer–Calegari–Gee–Pilloni (2025); the new constant-term and level-eigenpart sections are inputs for group-ring-valued Hilbert forms (Silliman 2020, cited by SchemeAndStackFoundations §2.23b). Rests on the README's summary and references and on §2.23b.

## Not verifiable

- The fifteen seeded targets: none lies in a changed passage. 12.12 and 12.19, cited by 12.26 and 12.25, were read for what they state (12.12: a ring homomorphism from the Hecke ring; 12.19: the cusp space as the kernel of all constant terms). Their sources ([BCGP] §1.8; [Diamond22] §§6.1, 6.3) are not in the source cache, and this review fetches nothing for untouched text.
- 7.5's coefficient relation, from which 12.25 takes `ε_c̃` ([Diamond21], equations (18), (20)–(23)): not read against Diamond21, which is not in the source cache.
- The description's tool counts (84 dependencies dropped for cycles, 29 components, 470 unresolved references): not reproduced.

## Source issues

- none

## For the human reviewers

- The description says the twelve sections were chosen by surveying an external Lean development on Hilbert modular forms (a public GitHub pull request). This folder adds README prose only and no Lean declaration, so nothing could be compared with it.
- IntegralIwasawaTheory (31st in the merge order) owns Hilbert cusp geometry and constant-term lifting (§9.3, README lines 1385–1393) ahead of this general automorphic-bundle roadmap (194th). R02's repair follows that order. Moving the ownership here would mean reordering the two roadmaps.
