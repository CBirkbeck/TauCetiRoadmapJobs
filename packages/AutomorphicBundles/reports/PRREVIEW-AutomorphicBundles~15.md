# Review of AutomorphicBundles (pull request #5133 at 9b1c071)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 445 changed lines since `46f53a0`. It checked the four new sections (11.22, 12.24–12.26), the new scope and supplier-contract lines, and the repairs of the previous review: both earlier findings are repaired (the finiteness of the cusp set now rests on AdelicAlgebraicGroups §§3.1 and 3.4, and 12.25 states how its module differs from that of IntegralIwasawaTheory §9.3), and the mathematics of the changed text holds on every instance computed. No finding remains; three small corrections (two about the pull request's text and its order against another open pull request, one in untouched text) and one format note do not block. Two points are left for the human reviewers.

## C01 — The description still describes the head before the last repair: one existing line is now changed in its middle, and three newly cited sections are not listed

The description says "No existing line is changed in its middle" and, under "A roadmap cited at a section it did not cite before", lists only A6.39 → AlgebraicVectorBundles §3.2. At this head the Dependencies line of Layer 12 (line 5636) reads "AdelicAlgebraicGroups §§3.1, 3.4, 4.5" where `main` has "AdelicAlgebraicGroups §4.5", a change inside the line; and 12.25 now cites AdelicAlgebraicGroups §3.1 and §3.4 (finiteness of the cusp set) and IntegralIwasawaTheory §9.3 (the comparison of constant-term modules), none of which this README cited before.

The text that would be right: "No existing line is changed in its middle except the Dependencies line of AutomorphicBundles Layer 12, which gains two section numbers", and one more note: "AutomorphicBundles 12.25 cites AdelicAlgebraicGroups §§3.1 and 3.4 and IntegralIwasawaTheory §9.3, sections it did not cite before; both roadmaps are on `main` and earlier in the merge order."

## C02 — This head no longer merges with the open pull request #3027 (RiemannHypothesisForDirichletLFunctions), and the description states no order between the two

The description says the new text sits "away from existing text", which was true before the repair. The repair appends a sentence to the last line of the AdelicAlgebraicGroups entry of the supplier contracts (lines 5893–5899), and #3027, at its head `447e487`, adds the entries for ArakelovGeometryAndAbelianHeights and CharacteristicClasses directly after that same line; a trial merge of the two heads reports one content conflict, in that hunk only (the head before the repair merged cleanly). The resolution keeps both sides unchanged. One sentence in the description saying which of the two is rebased on the other would settle it.

## C03 — Untouched text: the Downstream consumers paragraph (lines 5698–5702) names IntegralIwasawaTheory among the roadmaps that use Layers 11–12, but it uses none of them

IntegralIwasawaTheory on `main` does not mention AutomorphicBundles, and 12.25 now says that its §9.3 works "on its own Hilbert cusp geometry". Taking it out of that list, or describing it there as a neighbour with its own Hilbert forms, would make the sentence agree with 12.25. This is for a separate pull request.

## N01 — Untouched text: the PadicPeriodRings range at lines 2606 and 5926 is wider than PadicHodgeTheory §0.1 names

"§§1.1–1.9, 2.1–2.8, 3.1–3.3" could read "§§1.1–1.9, 2.1, 2.5, 2.8, 3.1–3.3", as two earlier reviews noted. Either form is acceptable.

## Previous findings

- R01 (finiteness of `Cusp(U)` uncited): repaired. 12.25 now derives it "from AdelicAlgebraicGroups §§3.1 and 3.4": the finite part of the Iwasawa decomposition, finitely many cosets of `GL₂(Ô_F) ∩ U`, class-number finiteness for `B`, and the index `2^{[F:ℚ]}` of `B(F)_+`. Both sections are in the *Needs:* line, Layer 12's Dependencies and the supplier contracts. Each step was recomputed (table below).
- R02 (second owner of a Hilbert constant-term module): repaired. 12.25 has the paragraph "IntegralIwasawaTheory §9.3 (*Integral cusp-constant lifting*) defines a different module, `C_{p,k}(ψ, B)`…", the scope list narrows its own claim to "prime-to-`p` level for weights `(k, m)`", and "It leaves to other roadmaps" names §9.3 as the owner of the parallel-weight module with diamond characters. The stated relation was checked against §9.3 on `main`.
- C01 (7.1 missing from the *Needs:* line): repaired; "7.1 (`ramifiedHilbertOpenSplittingModel`: the lines `ω_θ`, `δ_θ` and their compatibility with prime-to-`p` level maps)" is there.
- C02 (untouched Downstream consumers paragraph): not repaired, untouched text; carried as C03.
- N01 (side of the `Δ`-action): repaired; "on the right, `c ↦ cδ`" and "on the left on `C_{k,m}(U′; R)`", with the composition check stated.
- N02 (untouched PadicPeriodRings range): not repaired, untouched text; carried as N01.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result |
|---|---|---|---|
| 12.25 finiteness: every cusp is `B(F)_+bk_iU` | `g=bk`, `k=k_iu`, `u∈GL₂(Ô_F)∩U` | `gU=bk_iU`; `bvk_iU=bk_i(k_i⁻¹vk_i)U=bk_iU` for `v∈V_i` | holds |
| 12.25 finiteness: index of `B(F)_+` | `det:B(F)→F^×` onto; sign map onto `{±1}^d` | index `=|F^×/F^×_+|=2^d`; `B(F)bV=⋃_r B(F)_+rbV` over `2^d` coset representatives | holds |
| 12.25 finiteness: inputs | AdelicAlgebraicGroups §3.1 at `GL₂`, `K_v=GL₂(O_v)`; §3.4 at `G=B` | `G(𝔸)=P(𝔸)K` projects to `GL₂(A_f)=B(A_f)GL₂(Ô_F)`; `B(F)\B(A_f)/V` finite, any linear algebraic group | holds |
| 12.25 relation to IntegralIwasawaTheory §9.3 | `B` flat, `ε_c≠1`; `B=O/I_c`, `I_c≠O`; `ε_c=1` | `I_c≠0`, `B[I_c]=0`; `(O/I_c)[I_c]=O/I_c≠0`; `I_c=0`, full line `D⊗B` | holds |
| 12.25 `C_c(B)=D⊗B[I_c]` | `I_c=0`, `O`, `ϖ^rO` | `D⊗B`; `0`; `D⊗B[ϖ^r]` | holds |
| 12.25 Check `p=2`, `ε` image `{±1}` | `B=O`, `O/2O`; odd `p` | `I=2O`: `O[2]=0`, `(O/2)[2]=O/2`, base change not onto; odd `p`: `I=O`, both `0` | holds |
| 12.25 Check `(k,m)=(0,0)` | `ε=χ_0χ_0` | `ε=1`, `I_c=0`, `C_c(B)=B` | holds |
| 12.25 `const_mul` | `s+s′=0` in `N⁻¹Λ_+∪{0}` | only `s=s′=0`; constant of product `=ab` | holds |
| 12.25 sides of the `Δ`-action | `δ,δ′∈Δ`, non-abelian allowed | `(cδ)δ′=c(δδ′)`; `(δ(δ′x))_c` and `((δδ′)x)_c` both from `x_{cδδ′}`; pullbacks `ρ*_{δδ′}=ρ*_δρ*_{δ′}` | holds |
| 12.25 Check, `p∣|Δ_c|`, `σ_c` trivial, `R=O/ϖ` | `I_c=0`, `ϖ^r`, `O` | `C_c(R)=R`, `R[ϖ^r]=R`, `0`; norm on orbit `=|Δ_c|·(…)=0` | holds |
| 12.25 flat base change, not reduction | `R→R′` flat; `O→O/ϖ`, `I_c=ϖ^r` | `R[a]⊗R′=R′[a]`; `C(O)=0`, `C(O/ϖ)≠0` | holds |
| 12.24 universal-coefficient sequence | `0→Z→P⁰→I→0`, `0→I→P¹→Q→0`; `d=n` on `ℤ` | `Tor₁(I,B)=Tor₂(Q,B)`; `κ/im(Z⊗B)=ker(I⊗B→P¹⊗B)=Tor₁(Q,B)`; `κ(B)=B[n]` | holds |
| 12.24 dévissage | prime filtration step; f.g. submodules; Dedekind `R⊂Frac R`; `d=p`, `η=0` | `η_{B′}`, `η_{B″}` injective ⇒ `η_B`; `G(B_i)↪G(B)`; `F(R)↪F(Frac R)`; `η_ℚ` injective, `η_{𝔽_p}` not | holds |
| 12.24 Checks | `B=ℚ,𝔽_ℓ,ℤ/n`; `P⁰=⊕_ℕℤ`, `B=∏ℤ`; `C_p` on `𝔽_p` | `0`; `𝔽_ℓ` iff `ℓ∣n`; `0→ℤ/n` not onto; `(e_i)_i` missed; `N_1V=pV=0≠V` | holds |
| 12.24 eigenpart as `κ_{d_ψ}`; link to 12.6–12.8 | `d_ψ:P⁰→P¹×∏_S P⁰`; 12.6, 12.7, 12.8 read | kernel `={dx=0, sx=ψ(s)x}`; finite product of flats flat; 12.6–12.8 use exactly left exactness, prime filtration, f.g. submodules | holds |
| 11.22 products | `M=0`; `M=M′=R/p`; frame `e` of a line bundle; `Λ_U(R)` | `0`; `R/p⊗R/p=R/p`; swap fixes `e⊗e`; `χ_{n+n′}=χ_nχ_{n′}`, `χ_{−n}=χ_n⁻¹` | holds |
| 11.22 Check, flat `R≠0` | `O→R` | flat nonzero over a DVR ⇒ `O↪R`; trivial `χ_{k+2m}` on a finite-index unit group forces `k+2m` parallel | holds |
| 12.26 presentation | affine smooth `V₀`, affine `V₁` étale over `V₀×_XV₀` | `Γ(V_i,E⊗M)=Γ(V_i,E)⊗M`; both `R`-flat; over Dedekind `R`, `Tor₂=0`, sequence ends in `Tor₁(Q,M)` | holds |
| 12.26 action and Checks | `δ,δ′` normalizing `K′`; `K′=K`; weight 0, characteristic dividing `|Δ|` | `K′δK′·K′δ′K′=K′δδ′K′`; `Δ=1`; `N_1(1)=|Δ|·1=0`; invariants `=` 12.13's `Γ(X_{K′},E⊗M)^Γ` | holds |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 11.22 | ShimuraCompactifications §4.10 | yes (`main`; section unchanged here) | yes: refinement isomorphisms for `E ⊗_B M`, every `M` | |
| 11.22 | SchemeAndStackFoundations §1.22 | yes (`main`) | yes: quasi-coherent modules on stacks through presentations | |
| 12.24 | SchemeAndStackFoundations §2.23a | yes (added by this pull request) | yes: eigenparts as `⨅ g, eigenspace`, generating-set test, flat base change for finitely generated `G` | |
| 12.25 | AdelicAlgebraicGroups §3.1 | yes (`main`), item *Adelic Iwasawa decomposition and integration formula* | yes: `G(𝔸_F)=P(𝔸_F)K`, with `GL₂`, upper Borel, `K_v=GL₂(𝒪_v)` named | finite part is the projection |
| 12.25 | AdelicAlgebraicGroups §3.4 | yes (`main`), item *Finiteness of class numbers* | yes: every linear algebraic group, every compact open `U ⊂ G(𝔸_{F,f})` | applied to `B` |
| 12.25 (prose, scope) | IntegralIwasawaTheory §9.3 | yes (`main`), *Integral cusp-constant lifting* | yes: `C_{p,k}(ψ,B)`, narrow ray characters, admissible `p`-unramified cusps, admissibility = trivial action | comparison only, not a need |
| 12.26 | ShimuraCompactifications §7.3 | yes (`main`) | yes: smooth separated of finite type, algebraic space at neat level | |
| 12.26 | ShimuraCompactifications §4.3 | yes (`main`) | yes: `ToroidalHeckeSpan`, used through 12.11 | |
| 12.26 | SchemeAndStackFoundations §1.22 | yes (`main`) | yes | |
| supplier contracts | AdelicAlgebraicGroups §§3.1, 3.4; SchemeAndStackFoundations §2.23a | yes | yes, as above | |

- Source locators checked against a text: 0; the four new sections cite no source and derive their statements from cited sections and declarations.
- Library declarations confirmed at the pins: 15 Tau Ceti (`TensorKer.lean`, `LinearCharacter/Eigenspace.lean`, `Invariants.lean`, `BaseChange.lean` with `[Monoid.FG G]`, `GroupAlgebra/CharIdempotent.lean`) and 6 Mathlib (`LinearMap.tensorKer`, `tensorKerEquiv` in `RingTheory/Flat/Equalizer.lean`; `Module.Flat.lTensor_exact`; `TensorProduct.directLimitLeft`; `IsNoetherianRing.induction_on_isQuotientEquivQuotientPrime`; `ShortComplex.mono_τ₂_of_exact_of_mono`).
- Cross-roadmap citations resolved: 8 sections in 4 roadmaps (table above); internal sections 0.4, 5.10, 7.1–7.5, 11.15, 11.20, 12.6–12.9, 12.11–12.13, 12.16, 12.17, 12.19 exist under those ids; 7.2, 12.6–12.8 and 12.13 read for what the new text takes from them.
- The README at the merge base against the head: 442 lines added, 3 changed (each by an appended sentence or added section numbers); 13 layers, none removed, retitled or added; four headings added; no Lean declaration changed; no file changed outside the four folders of this pull request.
- Automatic checks: all passed. Dependency check: `depcheck: 34 roadmaps, 178 edges, 0 problem(s)`, no UPWARD or CYCLE line; AdelicAlgebraicGroups (56th) and IntegralIwasawaTheory (31st) precede AutomorphicBundles (194th) and are on `main`.
- Elaboration of `Suggested.lean` (unchanged by this pull request): one warning, `declaration uses sorry` at line 79. One-tactic probe and `#check` comparison not repeated: no declaration changed.
- Headline theorems and downstream use: not re-run; this is a review of a change that adds README sections "specified in the README only" and alters no headline or Lean statement.
- Trial merge with the three other open pull requests that change this roadmap: #3027 conflicts in one hunk (C02); the other two were reported as merging cleanly and were not re-run.

Overlap check: read ShimuraCompactifications, PerfectoidShimuraVarieties, HodgeTateAndCanonicalSubgroups; shared: Hilbert `q`-expansions and constant terms, owned by ShimuraCompactifications Layer 8 in the tame setting and by this roadmap (12.17–12.19, 12.25) at prime-to-`p` level with weights `(k, m)`, as the scope states; nothing else shared. By object, IntegralIwasawaTheory §9.3 owns `C_{p,k}(ψ, B)`, and the head now cites it and narrows its own claim.

Source independence: changed passages only; 0 source passages compared, as the new sections cite no source; 6 passages compared with the texts they name (AdelicAlgebraicGroups §§3.1, 3.4, IntegralIwasawaTheory §9.3, SchemeAndStackFoundations §2.23a, two Tau Ceti module docstrings): none shared beyond formulas and declaration names; largest share of locators in the changed text: none; arrangement not compared, since no layer is added, removed or reordered.

Research link: the roadmap builds automorphic vector bundles and integral classical forms on Shimura varieties (Milne90, LanPEL, Diamond21–22); the new constant-term and level-eigenpart sections are inputs for group-ring-valued Hilbert forms (Silliman 2020, as cited by SchemeAndStackFoundations §2.23b and IntegralIwasawaTheory §9.3). Rests on the README's summary and references and on those two sections.

## Not verifiable

- The fifteen seeded targets: none lies in a changed or affected passage. 12.5 and 12.8 are named by 12.24 only as an instance of its dévissage; their sources ([LanPEL], Stacks) are not among the cached texts, and this review fetches nothing for untouched text.
- 7.5's coefficient relation, from which 12.25 takes `ε_c̃` ([Diamond21], equations (18), (20)–(23)): Diamond21 is not among the cached texts.
- The description's tool counts (84 dependencies dropped for cycles, 29 components, 470 unresolved references): not reproduced.

## Source issues

- none

## For the human reviewers

- The description says the twelve sections were chosen by surveying an external Lean development on Hilbert modular forms (a public GitHub pull request). This folder adds README prose only and no Lean declaration, so nothing could be compared with it.
- IntegralIwasawaTheory (31st in the merge order) owns a Hilbert cusp geometry and constant-term lifting (§9.3) ahead of this roadmap (194th); the head keeps both modules and states their relation in 12.25. Whether one geometry should serve both is a question of ordering the two roadmaps.
