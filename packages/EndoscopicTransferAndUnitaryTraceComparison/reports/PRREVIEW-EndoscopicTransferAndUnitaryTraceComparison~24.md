# Review of EndoscopicTransferAndUnitaryTraceComparison (pull request #4856 at 70e094a)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 199 changed lines since `6efc72c`. The change only adds text: eight new units (§§2.17–2.21, 3.20, 6.30, 12.23), a sentence naming their consumers, one supplier contract and one reference; the folder is identical to the head the previous review read. I recomputed every statement, Check and proof step of the new units, read the two cited sources at their locators, and resolved the supplier citations. No finding. There are six small corrections (two about untouched text) and one format note, none blocking; five of the corrections and the note were raised last round and are not yet applied. One licence question is left for the human reviewers.

## C01 — §§2.17 and 2.18 restate published results but give no locator, although the README already lists a source for each

A reader checking these two units has only the proof sketches. The compact-closure statement of §2.17 is asserted (without proof) in Hansen 2026, §2.3, p. 10. The finiteness of §2.18 is in the proof of Lemma 3.1.1 of Hansen–Kaletha–Weinstein (arXiv v4, p. 16). That proof identifies the classes of tori with all of `H¹(F, N(T,G))`, whereas §2.18 correctly takes the kernel of `H¹(F, N) → H¹(F, G)` (see Source issues), so it supports the finiteness only. Adding the two locators, with that qualification on the second, would be enough.

## C02 — The source cited for §12.23 takes the quotient by `p^ℤ`, not by `ϖ_E^ℤ`

§12.23 (line 5088) cites Colmez–Dospinescu–Nizioł §4.3.3, p. 48 for the descent of `M_LT,m/ϖ_E^ℤ` to `E`. That passage divides by `p^ℤ`, with `p` in the centre of `D×`, and says the quotient is defined over the base field. For `E = ℚ_p` and `ϖ_E = p` the two quotients are the same; for ramified `E` they differ (`p = uϖ_E^e` gives `2e` height classes, and the unit `u` moves the level structure). The statement for general `ϖ_E` rests on the route §12.23 gives, which I checked, not on the source. Saying after the locator that the source treats the quotient by `p^ℤ`, the case `E = ℚ_p`, `ϖ_E = p`, would make the citation exact.

## C03 — The scope paragraph on orbital integrals still lists only the earlier additional targets

Under Scope and ownership (line 5629), "The additional targets are disconnected-centralizer normalization, stable transport, Lie-algebra descent and the explicit averaged/elliptic Euler–Poincaré formulas" omits what the change adds beyond AutomorphicSpectralTheory §6.9: relative compactness of orbital supports on tori (§2.17), inversion (§2.19), the invariant quotient `I(G)` (§2.20) and parabolic descent with the cuspidal criterion (§2.21). A reader using this sentence to see what the roadmap owns would miss them. Add them to the list.

## C04 — The scope paragraph on Hecke characters names an owner for character extension that states none, and is narrower than §6.30

Line 5615 says AdelicAlgebraicGroups AA.2 owns "continuous central-character extension" and that Layer 6 "retains only the chosen CM extension character's ramification set and parity adapter". AdelicAlgebraicGroups has no theorem extending characters from a closed subgroup, on main or at this head (its §2.1 and §2.4 contain none, and its §4.15 concerns characters with a given central restriction). §6.30 and the new supplier contract use LocallyCompactAbelianGroups §1.4, which does state that every continuous character of a closed subgroup extends. §6.30 also treats every CM extension `K/K⁺` with prescribed odd archimedean exponents, not only the chosen character. Naming LocallyCompactAbelianGroups §1.4 as the owner and adding §6.30's minimally ramified extensions to what Layer 6 keeps would make the paragraph agree with the new text.

## C05 — Untouched text: §6.3 takes the character extension from AdelicAlgebraicGroups §2.4, a section on gauge forms

In the route of §6.3 (line 2163), "Take the extension and its restriction identity from AdelicAlgebraicGroups §2.4" points at "Gauge forms and Tamagawa normalization", which extends no characters; the Needs line cites §2.1, which has no extension theorem either. LocallyCompactAbelianGroups §1.4, which §6.30 now cites, is the right pointer. For a separate pull request.

## C06 — Untouched text: §7.10a and a supplier contract name `TauCeti.EtaleDuality.CohCorr`, which exists nowhere

§7.10a (line 3030) and the supplier contract at line 5698 present `TauCeti.EtaleDuality.CohCorr` and `TauCeti.EtaleDuality.CohCorr.rgammac` as the supplied API of EtaleDualityAndPerverseSheaves §6.2. Neither name occurs in the pinned Tau Ceti or in that roadmap's README or `Suggested.lean` on main, so a reader who looks them up finds nothing. Cite §6.2 by section, or by the declarations it does name. For a separate pull request.

## N01 — Some new dependencies are missing from the dependency lists

§6.30(c) uses the CM field `F = F⁺F₀` of §1.8, which its Needs line (line 2746) does not list. Layer 2's Dependencies list does not name ReductiveGroupsPartII §RG2.4.4, which §2.21 needs, and Layer 6's does not name LocallyCompactAbelianGroups §1.4, which §6.30 needs.

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| §2.17 compact closure of `T(F)_Ω` | `GL₂`, diagonal `T`, `Ω=K` | charpoly in `𝒪[x]`, unit constant term ⇒ `T(F)_K=T(𝒪)`; set `{a≠b}` not closed, closure compact | holds |
| §2.17 Check, unbounded class | `SL₂(ℚ₃)`, conjugation by `diag(3^m,3^−m)` | entries `−3^{2m}`, `3^{−2m}`; centralizer = norm-one of unramified `ℚ₃(i)`, compact | holds |
| §2.17 route, weights generate `X*(T)` | faithful `ρ` on `T` | `X*(T)/⟨weights⟩` is the character group of `ker ρ|_T = 1`, so 0 | holds |
| §2.18 class counts (sampled) | `GL₂(ℚ_p)` p odd; p=2; `ℝ`; a torus | `1+3=4`; `1+7=8`; 2; 1 | holds |
| §2.18 target of class map (sampled) | `PGL₂`, `H¹(F,PGL₂)=ℤ/2` | tori of the quaternion form give classes off the kernel; image is `ker[H¹(N)→H¹(G)]` | README right, source wrong |
| §2.18 `H¹(F,W)` finite | cocycle on `Γ_L` | homomorphism, kernel index `≤|W|`; compositum `M` Galois over `F`; `c(στ)=c(σ)` for `τ∈Γ_M` | holds |
| §2.19 inversion | torus, `f(t)=1`, `f(t⁻¹)=0` | `SO_t(f^∨)=0=SO_{t⁻¹}(f)`; false rule gives `0=1` | holds |
| §2.19 Check, `SL₂(ℚ₃)` | `γ′=diag(3,1)γ diag(1/3,1)` | `=[[0,−3],[1/3,0]]`; 3 not a norm from `ℚ₃(i)`; `γ⁻¹=−γ`; sums `0+1=1` | holds |
| §2.20 two spans | `λ=vol(K)⁻¹1_{xK}`, `μ=vol(K)⁻¹1_{Kx⁻¹}` | `h∗μ(g)=h(gx)`; `λ∗(h∗μ)=h^x`; `(h∗μ)∗λ=h`; `(b_y)^{y⁻¹}(g)=b(gy⁻¹)` | holds |
| §2.20 equivalences | routes `(c)⇒(a),(b)`; `(b)⇒(a)`; `(a)⇒(c)` | invariance; §2.16(d); Kazhdan, as Hansen §2.1 lists the four conditions | supported |
| §2.21(a) Jacobian | roots `α` of `N` | `|∏(1−α)(1−α⁻¹)|=|det(1−Ad γ⁻¹)|_𝔫|²δ_P(γ)`; so Jacobian `=δ_P^{−1/2}|D^G/D^M|^{1/2}` | holds |
| §2.21 Check 1 | `GL₂`, `1_K`, `|a−b|=q^{−k}` | corner of `n⁻¹γn` is `(a−b)x`; `O_γ=q^k=|(a−b)²/ab|^{−1/2}·1` | holds |
| §2.21 Check 2 | `PGL₂`, `diag(1,−1)`, odd residue char. | `D=(1−(−1))²=4`, unit; `O_γ=1=f^B(γ)`; indices 2, 1 | holds |
| §2.21(b) | torus; `M=Z_G(A_T)` | no proper parabolic; `A_T⊋A_G` ⇒ `M` proper; converse by density and local constancy | holds |
| §2.21 `G=PK` for all `P` | `P=gP′g⁻¹`, `g=kp₀` | `P=kP′k⁻¹`; `G=P′K` ⇒ `G=PK` | holds |
| §3.20(a) rank of chart | `ℙ¹`, `V=O(d)`, `L=O(−n)` | `N=d+n+1=h⁰(O(d+n))` | holds |
| §3.20 Check 3 | `O(a)⊕O(−a)`, `a≥n+2` | `H¹(O(n−a))≠0` iff `n−a≤−2`; in `O(−m)` chart iff `m≥a` | holds |
| §3.20(b) semistable locus | Higgs sheaf with torsion `T≠0` | `θ(T)⊂T⊗Ω`, `μ(T)=+∞`: destabilizing; so semistable ⇒ locally free, §3.7(a) applies | holds |
| §3.20 Check 4 | `O((d−1)x)⊕k(x)`, `x` rational | rank 1, degree `(d−1)+1=d`, torsion | holds |
| §6.30(a) well defined on `HU` | `x=κu`, `u` trivial at `∞` and above `R` | `κ` real in every embedding ⇒ `κ∈K⁺`; `ω(x)=ω(u)=1` | holds |
| §6.30(b) | `z=κau`, `R≠∅` | at `v∈R`: `κ=a_v⁻¹∈K∩K⁺_v=K⁺`, `z` real; characters of `ℂ^×/ℝ^×` have even exponent | holds |
| §6.30 Checks | `ℚ(i)`; `ℚ(√5,i)`; `|·|^{it}` | norms from `ℤ₂[i]^×` are `1+4ℤ₂`; 2 inert in `ℚ(√5)` (5≡5 mod 8), `e=2` in `F/F⁺`; restriction `|·|^{2it}` | holds |
| §12.23 heights | `Nrd(ϖ_E)=ϖ_E²` | shift 2, classes `ℤ/2`, Frobenius swaps | holds |
| §12.23 descent ring | `B=R_m×R_m`, `φ(a,b)=(σb,σa)` | `(B/J)^{φ=1}≅𝔽_{q²}`; `B₀` local over `O_{E₂}`; base change gives two factors | holds |
| §12.23 against its source | `E=ℚ_p` vs ramified `E` | source quotient by `p^ℤ`; equals `ϖ_E^ℤ` only for `ϖ_E=p`; else `2e` classes | C02 |

Downstream use: ExcursionOperatorsAndSpectralActionPartII, compact support on elliptic tori, 3 clauses: `f∈C_c^∞(G(E))` → §2.1; elliptic maximal torus → §1.3, ReductiveGroups Layer 7; compact closure of the nonvanishing set → §2.17.
Downstream use: IgusaVarietiesAndTorsionConcentrationPartII, choice of `ϖ`, 3 clauses: extension of `ω_{F₀/ℚ}` → §6.3; `Ram_ℚ(ϖ)=S₀` with any odd `m` → §6.30(a)–(c); bound by `Spl_{F/F⁺}∩S` → §6.30(c), §1.8.
Downstream use: CountingBundlesAndHallAlgebrasOfCurves, canonical Higgs stack, 2 clauses: stack over every field → §3.20(a)–(c); comparison with the Hitchin stack → §3.20(d), §3.6.
Downstream use: ScholzeFunctorAndModpCohomologyOfTheLubinTateTower, `LT^(p)_{n,K}` for `F=ℚ_p`, 2 clauses: central quotient descended to `E` → §12.23; base change to finite `K` → §12.23.

- Previous review: it had no finding; its five small corrections and one format note are not applied (the folder is unchanged since the head it read) and are C01, C03–C06 and N01 here.
- Base against head: 0 layers or items removed or retitled; 199 insertions, 0 deletions; the head merges cleanly with current main; every changed file lies in one of the pull request's 37 roadmap folders.
- Source locators read in the text: 4. Hansen 2026 §2.1 pp. 4–5 (lines 181–211) for §§2.20–2.21; Hansen §2.3 p. 10 (line 486) for §2.17; Colmez–Dospinescu–Nizioł §4.3.3 p. 48 (lines 2020–2023) for §12.23; Hansen–Kaletha–Weinstein arXiv v4, proof of Lemma 3.1.1, p. 16 (lines 589–593) for §2.18.
- Supplier citations resolved on main: 11 (ReductiveGroups Layer 7; ReductiveGroupsPartII §RG2.4.4; SmoothRepresentationsOfLocalGroups §§SR.2.2, SR.3a.2; AlgebraicModuliForArithmeticGeometry §1.3; AlgebraicCurves Layer 4; LocallyCompactAbelianGroups §1.4; GlobalNumberFields Layers 8, 9; ClassFieldTheory Layers 7, 11).
- Internal sections read for the new units: §§1.2, 2.1, 3.7, 6.3 in full; headings of §§1.1, 1.3, 1.8, 1.14, 2.4, 2.11, 2.16, 3.6, 10.2, 12.3, 12.7, 12.14, 12.19 confirmed.
- Dependency check: `depcheck: 47 roadmaps, 201 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed. `Suggested.lean` is unchanged, declares nothing (its docstring says why no headline is statable), and elaborates with no error or warning; there was no declaration to pass to `#check` or to the one-tactic probe.
- Pull request text: the description names the eight new sections, the new supplier LocallyCompactAbelianGroups, Kazhdan's theorem as a cited target, and the order against the open revision that adds another §2.17; nothing in it is contradicted by the head.

Overlap check: read AutomorphicSpectralTheory, IgusaVarietiesAndTorsionConcentration, AutomorphicGaloisRepresentationsPartII; nothing shared. AutomorphicSpectralTheory §6.9 owns `O_γ`, which §§2.17–2.21 consume; the four consumers cite the new units and own none of them.

Source independence: 5 passages compared with 3 sources (changed passages only): §§2.20, 2.21 and 2.17 against Hansen 2026 §§2.1, 2.3; §2.18 against Hansen–Kaletha–Weinstein Lemma 3.1.1; §12.23 against Colmez–Dospinescu–Nizioł §4.3.3; none shared beyond standard terms. Largest share in the changed text: Hansen 2026, 2 of 3 locators. Contents not compared: no layer is added, removed or reordered.

Research link: the README's headline theorems are Ngô's fundamental lemma (2010), the stable–twisted trace comparison for unitary similitude groups (Shin 2011; Caraiani–Scholze) and Scholze's trace characterization of local Langlands for `GL_n`; the new §§2.17–2.21 are harmonic-analysis inputs of Hansen (2026). Rests on the README summary and references.

## Not verifiable

- Of the seeded sample only §2.18 lies in changed text and was checked. §§1.8, 1.9, 1.13a, 2.3, 2.12, 3.6, 3.12, 6.27, 10.17, 10.18, 10.26, 11.1, 13.2 and 13.4 are untouched and unaffected, and were not re-verified in a review of the change.
- Kazhdan's density theorem itself (Kazhdan 1986, Theorem 0) was not read; §2.20 was checked against Hansen's restatement only.
- Textual conflicts of this README with the other open pull requests that edit it were not recomputed; the description states the order against the one that also adds a §2.17.

## Source issues

- **Misprint** in Hansen 2026 (Forum Math. Pi 14, e10) at §2.1, p. 5: the source says the constant-term map may be formed with any open compact subgroup and normalized measure; it should be a maximal compact subgroup `K` with `G(E) = P(E)K`, such as a special one; affects nothing.
- **Error** in Hansen–Kaletha–Weinstein, On the Kottwitz conjecture for local shtuka spaces (arXiv v4) at proof of Lemma 3.1.1, p. 16: the source says the conjugating element is rational and all of `H¹(F, N(T,G))` classifies rational maximal tori up to conjugacy; it should be a geometric conjugating element and the kernel of `H¹(F, N(T,G)) → H¹(F, G)`; affects nothing.

## For the human reviewers

- Licence: the two sources the new text cites, Hansen 2026 and Colmez–Dospinescu–Nizioł 2023 (both Forum of Mathematics, Pi, open access), were read from cached cambridge.org copies; the roadmap's `sources.toml` records neither work.
