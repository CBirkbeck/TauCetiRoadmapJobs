# Review of EndoscopicTransferAndUnitaryTraceComparison (pull request #4856 at 34bb553)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 199 changed lines since `6efc72c`. The change only adds text: eight new units (§§2.17–2.21, 3.20, 6.30, 12.23), a sentence naming their consumers, one supplier contract and one reference. I checked each unit's statement, Checks and proof route against the sections it cites, the two source locators it gives, its supplier citations and the consumers that cite it. No finding: every statement and Check I computed holds. There are five small corrections (two of them about untouched text) and one format note, none blocking. One licence question is left for the human reviewers.

## C01 — §§2.17 and 2.18 restate published results but cite no source, although one is at hand for each

A reader checking these two units has only the proof sketches to go on. The compact-closure statement of §2.17 appears, without proof, in Hansen 2026, §2.3, p. 10, a paper the README already lists. The finiteness in §2.18 appears in the proof of Lemma 3.1.1 of Hansen–Kaletha–Weinstein (arXiv v4, p. 16), also already in the README. That proof puts the tori in bijection with all of `H¹(F, N(T,G))`, whereas §2.18 correctly uses the kernel of `H¹(F, N) → H¹(F, G)` (see Source issues), so it supports the finiteness only. Adding the two locators, with that qualification on the second, would be enough.

## C02 — The scope paragraph on orbital integrals still lists only the earlier additional targets

Under Scope and ownership (line 5629), the sentence "The additional targets are disconnected-centralizer normalization, stable transport, Lie-algebra descent and the explicit averaged/elliptic Euler–Poincaré formulas" leaves out the new orbital-integral targets. They are the relative compactness of orbital supports on tori (§2.17), inversion (§2.19), the invariant quotient `I(G)` (§2.20), and parabolic descent with the cuspidal criterion (§2.21). A reader who uses this sentence to see what the roadmap owns beyond AutomorphicSpectralTheory §6.9 would miss them. Adding them to the list fixes it.

## C03 — The scope paragraph on Hecke characters names an owner for character extension that states none, and is narrower than §6.30

Line 5615 says that AdelicAlgebraicGroups AA.2 owns "continuous central-character extension" and that Layer 6 "retains only the chosen CM extension character's ramification set and parity adapter". AdelicAlgebraicGroups states no theorem that extends characters from a closed subgroup, either on main or at this head. Its Layer 2 has none, and its new §4.15 assumes that the set of characters with a given central restriction is nonempty. §6.30 and its new supplier contract use LocallyCompactAbelianGroups §1.4, which does state that every continuous character of a closed subgroup extends. §6.30 also covers every CM extension `K/K⁺` with prescribed odd archimedean exponents, not only the chosen character. The paragraph would agree with the new text if it named LocallyCompactAbelianGroups §1.4 as the owner and added §6.30's minimally ramified extensions to what Layer 6 keeps.

## C04 — Untouched text: §6.3 takes the character extension from AdelicAlgebraicGroups §2.4, a section on gauge forms

In the route of §6.3 (line 2163), "Take the extension and its restriction identity from AdelicAlgebraicGroups §2.4" points to "Gauge forms and Tamagawa normalization". That section extends no characters. §6.3's Needs line cites §2.1 instead, and §2.1 has no extension theorem either. LocallyCompactAbelianGroups §1.4, which §6.30 now cites, is the right pointer. This belongs in a separate pull request.

## C05 — Untouched text: §7.10a and a supplier contract name `TauCeti.EtaleDuality.CohCorr`, which exists nowhere

§7.10a (line 3030) and the supplier contract at line 5698 present `TauCeti.EtaleDuality.CohCorr` and `TauCeti.EtaleDuality.CohCorr.rgammac` as the supplied API of EtaleDualityAndPerverseSheaves §6.2. Neither name occurs in the pinned Tau Ceti, or in that roadmap's README or `Suggested.lean` on main. A reader who looks them up finds nothing. Citing EtaleDualityAndPerverseSheaves §6.2 by section, or by the declarations it actually names, would fix it. This belongs in a separate pull request.

## N01 — Some new dependencies are missing from the dependency lists

§6.30(c) uses the CM field `F = F⁺F₀` of §1.8, but its Needs line (line 2746) does not list §1.8. Layer 2's Dependencies list (line 1088) does not name ReductiveGroupsPartII §RG2.4.4, which §2.21 needs. Layer 6's Dependencies list (line 2752) does not name LocallyCompactAbelianGroups §1.4, which §6.30 needs.

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| §2.17 compact closure of `T(F)_Ω` | `GL₂(F)` p-adic, `T` diagonal, `Ω=K` | conjugate into `K` ⇒ charpoly in `𝒪[x]`, unit constant term ⇒ `T(F)_K=T(𝒪)`; nonvanishing set `{a≠b}` not closed, closure `T(𝒪)` compact | holds |
| §2.17 Check, unbounded class | `SL₂(ℚ₃)`, `diag(3^m,3^−m)·γ·diag(3^−m,3^m)` | entries `−3^{2m}`, `3^{−2m}`: class unbounded; `T(ℚ₃)` = norm one of unramified `ℚ₃(i)`, compact | holds |
| §2.17 proof, weights generate `X*(T)` | faithful `ρ`, weight sublattice of finite index or lower rank | finite or positive-dimensional common kernel, contradicting faithfulness; so the coordinates of `t` are bounded above and below | holds |
| §2.18 class counts | `GL₂(ℚ_p)` with p odd; p=2; `ℝ` | `1+3=4` (4 square classes); `1+7=8` (8 square classes); 2 (`ℝ×ℝ`, `ℂ`) | holds |
| §2.18 target of class map | `PGL₂(ℚ_p)`, `H¹(F,PGL₂)=ℤ/2` | tori of the quaternion inner form map off the kernel: image is `ker[H¹(N)→H¹(G)]`, not all of `H¹(N)` | holds (README right) |
| §2.18 `H¹(F,W)` finite | cocycle on `Γ_L` a homomorphism, kernel index `≤|W|` | finitely many extensions of `L` of degree `≤|W|`; compositum Galois over `F`; cocycles factor through a finite quotient | holds |
| §2.19 inversion identities | `G=T`, `f(t)=1`, `f(t⁻¹)=0`, `t²≠1` | `SO_t(f^∨)=0=SO_{t⁻¹}(f)`, `SO_{t⁻¹}(f^∨)=1=SO_t(f)`; false rule gives `0=1` | holds |
| §2.19 Check in `SL₂(ℚ₃)` | `γ`, `γ′` conjugate by `diag(3,1)`; `−1=a²+b²` solvable in `ℚ₃` | `O_{γ⁻¹}(f^∨)=0`, `O_{γ′⁻¹}(f^∨)=1`, `SO_{γ⁻¹}(f^∨)=1=SO_γ(f)` | holds |
| §2.20 two spans agree | `λ=vol(K)⁻¹1_{xK}`, `μ=vol(K)⁻¹1_{Kx⁻¹}`, `h` bi-`K`-invariant | `h∗μ(g)=h(gx)`, `λ∗(h∗μ)=h^x`, `(h∗μ)∗λ=h`; `a∗b−b∗a=∫a(y)(b_y−(b_y)^{y⁻¹})dy` | holds |
| §2.20 Check for `GL₁` | Fourier inversion on `F^×` | the three kernels are 0; `I(GL₁)=C_c^∞(F^×)` | holds |
| §2.21(a) Jacobian | roots `α` in `N`, `δ_P=|∏α(γ)|` | `|det(1−Ad γ⁻¹)|_𝔫|=|∏(1−α)|δ_P⁻¹=δ_P^{−1/2}|D^G/D^M|^{1/2}`; descent identity follows | holds |
| §2.21 Check 1, `GL₂`, `f=1_K` | `γ=diag(a,b)`, `|a−b|=q^{−k}` | `n⁻¹γn` has corner `(a−b)x`; `O_γ=q^k=|(a−b)²/ab|^{−1/2}·f^B(γ)` | holds |
| §2.21 Check 2, `PGL₂` | `γ=diag(1,−1)`, odd residue characteristic | `D=4`, a unit; corner `2x`; `O_γ=1=f^B(γ)`; indices 2 and 1, normalized value `1/2` | holds |
| §2.21(b) cuspidal criterion | `G=T`; supercuspidal coefficient on `SL₂` | no proper parabolic, all regular elements elliptic; `∫_N f(xny)dn=0` kills every `f^P` | holds |
| §2.21 Iwasawa for every parabolic | `P=kP′k⁻¹` with `P′` standard | `G=KP₀` gives `g=kp₀`; `gP′g⁻¹=kP′k⁻¹`; `G=P′K` ⇒ `G=PK` | holds |
| §3.20(a) chart rank | `ℙ¹`, `V=O(d)`, `L=O(−n)` | `N=d+n+1=h⁰(O(d+n))`; `N≤0` excludes generation of rank `r≥1` | holds |
| §3.20(b) covering and Check 3 | `ℙ¹`, `V=O(a)⊕O(−a)`, `a≥n+2` | `H¹(O(n−a))≠0`, outside `L=O(−n)` chart; inside `O(−m)` chart for `m≥a` | holds |
| §3.20(b) semistable open in the `L₁` chart | semistable Higgs sheaf of rank `≥1` | torsion part is `θ`-invariant with slope `+∞` ⇒ locally free ⇒ §3.7(a) applies | holds |
| §3.20(c) Check 4 | `V=O((d−1)x)⊕k(x)` | `χ=d+1−g`, rank 1, degree `d`; not locally free | holds |
| §6.30(a) `ω` trivial on `H∩U` | `x=κu`, `u` trivial at archimedean places and above `R` | `κ` real at every complex place; CM conjugation commutes with embeddings ⇒ `κ∈K⁺`; `ω(u)=1` | holds |
| §6.30(b) archimedean exponents | `z∈∏_wℂ^×` in `HU`, `R≠∅` | at `v∈R`: `κ=a_v⁻¹∈K∩K⁺_v=K⁺` ⇒ `z` real; characters of `ℂ^×/ℝ^×` shift exponents by even integers | holds |
| §6.30 Checks | `ℚ(i)` at 2; `F=ℚ(√5,i)` | `ker ω₂|ℤ₂^×=1+4ℤ₂`; 2 inert in `ℚ(√5)`, ramified in `F`, so `2∉Spl`; `|·|^{it}` restricts to `|·|^{2it}` | holds |
| §12.23 heights | `Nrd(ϖ_E)=ϖ_E²=det(ϖ_E I₂)` | height shift 2; classes `ℤ/2`; Frobenius shifts by 1 and swaps them | holds |
| §12.23 descent ring | `B=R_m×R_m`, `φ` swapping factors | `B₀≅R_m^{fg=1}`, an `O_{E₂}`-algebra; `B₀⊗O_Ĕ≅R_m×R_m`; at `m=0`, two discs | holds |
| §12.23 non-effectivity remark | `G_m²` over `F̄_q`, Frobenius twisted by `[[2,1],[1,1]]` | the `ℤ`-action on `X*` does not extend continuously to `Ẑ`; formal model preserved, not effective | holds |

Downstream use: ExcursionOperatorsAndSpectralActionPartII, compact torus support, 3 clauses: `f∈C_c^∞(G(E))` → §2.1; elliptic maximal torus `T` → §1.3, ReductiveGroups Layer 7; compact closure of the nonvanishing set → §2.17.
Downstream use: IgusaVarietiesAndTorsionConcentrationPartII, Case 2 choice of `ϖ`, 3 clauses: extension of `ω_{F₀/ℚ}` → §6.3; `Ram_ℚ(ϖ)=S₀` with any odd `m` → §6.30(a)–(c); the `Spl_{F/F⁺}∩S` bound → §6.30(c), §1.8.
Downstream use: CountingBundlesAndHallAlgebrasOfCurves §7.3, the canonical `GL_r` Higgs bundle stack, 2 clauses: stack over every field → §3.20(c); comparison with the Hitchin stack over finite `k` with `char k ∤ r!` → §3.20(d), §3.6.
Downstream use: ScholzeFunctorAndModpCohomologyOfTheLubinTateTower, `LT^(p)_{n,K}` for `n≥0`, 2 clauses: quotient by the centre of `D^×` descended to `E` → §12.23; base change to finite `K` → §12.23.

- Base against head: 0 layers or items removed or retitled; 199 insertions and no deletions; the head merges cleanly with current main; no file outside the pull request's roadmap folders changes.
- Source locators checked in the text: 3 (Hansen 2026 §2.1, pp. 4–5, lines 181–215, for §§2.20–2.21; Colmez–Dospinescu–Nizioł §4.3.3, p. 48, lines 2020–2023, for §12.23). 2 more were read for C01 (Hansen 2026 §2.3, p. 10, line 486; Hansen–Kaletha–Weinstein proof of Lemma 3.1.1, p. 16, lines 589–593).
- Supplier citations resolved on main: 10. They are ReductiveGroups Layer 7; ReductiveGroupsPartII §RG2.4.4 (Iwasawa for every parabolic containing the minimal one); SmoothRepresentationsOfLocalGroups §§SR.2.2 and SR.3a.2; AlgebraicModuliForArithmeticGeometry §1.3; AlgebraicCurves Layer 4; LocallyCompactAbelianGroups §1.4; GlobalNumberFields Layers 8–9 (Completed); ClassFieldTheory Layers 7 and 11.
- Internal sections read for the new units: 20. They are §§1.1, 1.2, 1.3, 1.8, 1.14, 2.1, 2.4, 2.11, 2.16, 3.6, 3.7, 6.3, 8.9 (same normalized constant term as §2.21), 10.2, 12.2, 12.3, 12.7, 12.11, 12.14 and 12.19.
- Consumers: all four named in the new Downstream sentence cite the new ids at this head.
- Automatic checks: all passed. The dependency check reports 48 roadmaps, 204 edges and 0 problems, with no UPWARD or CYCLE line.
- Elaboration: `Suggested.lean` is unchanged by the pull request and has no declarations. It elaborates without errors or warnings, so the step of checking each declaration with `#check @name` had nothing to examine.
- Ownership: Kazhdan density, finiteness of torus classes, Higgs-sheaf stacks, extensions of the CM character and Lubin–Tate quotient descent were searched across main and all open roadmap heads. No second owner was found.

Overlap check: read AutomorphicSpectralTheory, IgusaVarietiesAndTorsionConcentration and AutomorphicGaloisRepresentationsPartII; nothing shared. AutomorphicSpectralTheory §6.9 owns `O_γ`, which §§2.17–2.21 consume without restating it. The consumers of the new units cite them and own none of them.

Source independence: 5 passages compared with 3 sources (changed passages only): §2.20 and §2.21 against Hansen 2026 §2.1, §2.17 against Hansen 2026 §2.3, §2.18 against Hansen–Kaletha–Weinstein Lemma 3.1.1, and §12.23 against Colmez–Dospinescu–Nizioł §4.3.3. None shares wording beyond standard terms. In the changed text Hansen 2026 has the largest share, 2 of 3 locators. The arrangement was not compared, because no layer is added, removed or reordered.

Research link: the README's headline theorems are Ngô's fundamental lemma (Publ. IHÉS 2010), the stable–twisted trace comparison for unitary similitude groups of Shin (2011) and Caraiani–Scholze, and Scholze's trace characterization of the local Langlands correspondence for `GL_n`. The new §§2.17–2.21 are the harmonic-analysis inputs of Hansen (Forum Math. Pi 2026). This rests on the README summary and its references.

## Not verifiable

- The seeded sample (§§1.11, 2.7, 3.3, 3.16a, 4.6, 4.8, 6.2, 6.24, 8.20, 8.21, 9.1, 10.11, 10.24, 11.0a, 12.12) lies entirely in untouched text. Under the rules for a review of a change it was not re-verified.
- Possible textual conflicts in this README with the heads of #4186, #4189, #4349, #4355, #4396, #4628 and #4629 were not checked, because those heads were not available here. The head of #4172 merges cleanly with this README.

## Source issues

- **Misprint** in Hansen 2026 (Forum Math. Pi 14, e10) at §2.1, p. 5: the source says the constant-term map may use any open compact subgroup `K` with normalized Haar measure; it should be a maximal compact `K` with `G(E)=P(E)K`, for instance a special one; affects nothing.
- **Error** in Hansen–Kaletha–Weinstein, On the Kottwitz conjecture for local shtuka spaces (arXiv v4) at proof of Lemma 3.1.1, p. 16: the source says `H¹(F, N(T,G))` is in bijection with the classes of rational maximal tori; it should be the kernel of `H¹(F, N(T,G)) → H¹(F, G)`; affects nothing.

## For the human reviewers

- Licence: the two sources the new text cites, Hansen 2026 and Colmez–Dospinescu–Nizioł 2023 (both Forum of Mathematics, Pi), were read from cached cambridge.org copies. The sources service gives www.cambridge.org no licence class, and the roadmap's `sources.toml` records neither work.
