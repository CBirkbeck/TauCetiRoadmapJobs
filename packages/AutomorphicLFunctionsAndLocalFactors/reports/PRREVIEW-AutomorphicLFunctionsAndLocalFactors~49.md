# Review of AutomorphicLFunctionsAndLocalFactors (pull request #4856 at 53c2e8d)

**Verdict:** accepted

**Summary.** An incremental re-review of the 50 lines changed since `edc08cd`. The two findings that could be settled in this folder are repaired and the repairs are correct: AL.5.1.3 now defines both forms by the regularized expression over `F_S`, and the sign of AL.4.2.5 is written with `s²`; AL.4.2.5 no longer states the epsilon identities, whose remaining part is the deferred point D01. No finding remains; there are no small corrections and one carried format note. One point stays with the human reviewers (Rudnick–Sarnak 1996 could not be read).

## N01 — Two open pull requests add an §AL.3.9.7 to this README

This pull request adds §AL.3.9.7 as the Rankin–Selberg analytic card, and #3027 adds an §AL.3.9.7 for the local converse theorem for `GL(n)`. The second to merge renumbers its addition and its citations. The same holds for AlgebraicModuliForArithmeticGeometry §7.10.3 (with #5289 and #3027) and SmoothRepresentationsOfLocalGroups §SR.5.4 (with #5277). (Carried.)

## Deferred findings

- D01 — stands
- D02 — stands

## Questions for the author

- The Source lines of AL.3.3.9 and AL.3.6.4 cite the published article of Rudnick–Sarnak with the locators "Appendix §5.2, (5.4)–(5.14), Lemma 5.1". Are these the numbers of the published version? The article is behind a paywall and I could not read it. (Carried.)

## Previous findings

- R01 — repaired: "Define the … functional as `(Δ_{GL_m/F}^{S,*})^{−1} L^{S,*}(1, Π_m, As^{(−1)^{m+1}})` times the integral of `W(p)η(det p)^{m+1}` over `N_m(F_S)\P_m(F_S)`"; the unramified local values and independence of S are now the statement.
- R02 — repaired: "`B(τx, sτs⁻¹y) = B(x, y)` for `τ ∈ W_E` and `B(y, x) = b·B(x, s²y)`, for one (equivalently every) `s ∈ W_F \ W_E`", with the character `μ|F^× = η` as a Check.
- R03 — not repaired: deferred (D01). In this folder the unit is now "AL.4.2.5 Conjugate-dual parameters and signed Asai factors" and states no epsilon identity.
- C01 — repaired, as far as the description could be read: it now says "106 new units in 27 supplier roadmaps" and "In GanGrossPrasadUnitaryGroups, all 34 contracts become citations"; its table was not readable (see Not verifiable).
- C02 — repaired: the Summary ends "… and on conjugate-dual parameters and signed Asai factors."
- C03 — repaired: the *Needs:* line of AL.4.2.5 cites ArithmeticGaloisRepresentations §7.1 and §2.5; the Layer AL.4 dependencies and the supplier contracts name §7.1.
- C04 — repaired: AL.5.1.3 lists AL.3.5.2, AL.3.6.3, AL.3.1.4, AL.3.8.3, AL.R.2 and SR.5.2 and says which product the Asai function is; AL.5.3.3 lists AL.3.6.3.
- C05 — repaired: "Gan–Gross–Prasad, §3, pp. 10–11, and §7, Proposition 7.4, pp. 24–25"; Conjecture 24.1 is gone from AL.5.3.3 and from the reference entry.
- N01 — not repaired: nothing in this folder changes it; carried above.
- N02 — repaired: the third Check of AL.3.1.4 is now the case `k=2`, with the value `ζ_F(1)` by which the measure `ζ_F(1)da/|a|` would differ.
- N03 — repaired: "regular characters (those nontrivial on every simple root group, which are exactly the `ψ_t`, `t∈A_k`)".
- N04 — not repaired: deferred (D02).

## Verified sound

Citations of other roadmaps in the changed passages:

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| AL.4.2.5 (*Needs:*) | ArithmeticGaloisRepresentations §7.1 | yes, on `main`: "Tensor induction" for an open subgroup of finite index of any group, and "The Asai representation" with its quadratic twist | yes | used for `W_E ≤ W_F` of index 2 |
| AL.4.2.5 (*Needs:*) | ArithmeticGaloisRepresentations §2.5 | yes, on `main`: "Local factors" (additivity on direct sums) and "Local factors of induced representations" | yes | gives `L_F(Ind(M ⊗ N^c)) = L_E(M ⊗ N^c)` in (1) |
| AL.5.1.3 (statement and *Needs:*) | SmoothRepresentationsOfLocalGroups SR.5.2 *classical-llc-normalization* | yes, on `main`: owns the classical `GL_n` correspondence and its Weil–Deligne parameters | yes | finite places; AL.R.2 at infinite places |
| Layer AL.4 Dependencies, added sentence | ArithmeticGaloisRepresentations §7.1 | yes | yes | names only what AL.4.2.5 uses |
| Layer AL.5 Dependencies, added sentence | SmoothRepresentationsOfLocalGroups SR.5.2 | yes | yes | |
| Exact supplier contracts, two added sentences | SR.5.2; ArithmeticGaloisRepresentations §7.1 | yes | yes | |
| Downstream consumers, changed paragraph | GanGrossPrasadUnitaryGroups Layers 3–6 for AL.4.2.5 | yes: six citing lines in its §§3–6 and supplier list | yes for the Asai factors | a consumer; its wording "epsilon identities" is D01 |

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| AL.4.2.5, sign (repair of R02) and third Check | `μ` of `E^×`, `μ|F^× = η`, `B(x,y)=xy` | invariance: `μ(τ)μ(sτs⁻¹) = η(N τ) = 1`; `1 = b·μ(s²)`, `μ(s²) = η(non-norm) = −1`, so `b = −1`; `As⁺(μ) = η`, `As⁻(μ) = 1` | true; agrees with ggp §3, printed pp. 10–11 (ggp lines 375–382) | none |
| AL.4.2.5 (1), sum, tensor, dual | `dim M = m`, `dim N = n`; split `E`, `M=(M₁,M₂)`, `N=(N₁,N₂)`; `M = 0` | ranks `(m+n)² = m² + n² + 2mn`; `(M₁⊕N₁)⊗(M₂⊕N₂) = M₁M₂ ⊕ N₁N₂ ⊕ M₁N₂ ⊕ N₁M₂`; `Ind(X)⊗η = Ind(X)` since `η|W_E = 1`; `0 = 0` | true for both signs | none |
| AL.4.2.5 (2), adjoint | `m = 1`, `μ|F^× = 1`; split `E`, `M₂ = M₁^∨` | sign `(−1)^0 = +`, `As^{−}(μ) = η` = adjoint of `U(1)`; split: `As^± = M₁ ⊗ M₁^∨` = adjoint of `GL_m` | true (ggp Proposition 7.4, line 913, printed p. 25) | none |
| AL.5.1.3, regularized forms (repair of R01) | `m = 1`, `μ|𝔸_F^× = 1`; general m at `v ∉ S` | `Res ζ_F^S / Res ζ_F^S = 1`, so forms are `W(1)`, `|W(1)|²` for every S; local: `vol(GL_{m−1}(O_v))·L_v(1,As)/L_v(m, ω|F_v^×)` with `ω|𝔸_F^× = η^{m(m+1)} = 1`, i.e. `L_v/∏_{j≤m}ζ_{F_v}(j)` | true; matches bpcz §8.1.2 (lines 4132–4147) and §§2.3.3–2.3.4, printed p. 15 | none |
| AL.5.1.3, norm against AL.3.1.4 | `m = 2`, unramified | `(1−q⁻¹)·L(1,π×π^∨)/ζ(2) = (1−q⁻¹)(1−q⁻²)L = L/Δ_{GL₂,v}` | the two units agree | none |
| AL.3.1.4, new Check `k=2` | `t = diag(t₁,t₂)`, `ψ_t(u_x) = ψ(t₁x/t₂)` | `F(u_x) = φ̂(x)`, `φ(a) = |a|⁻¹W(a)conj W′(a)`; inversion gives `φ(t₁/t₂)`; `|ω(t₂)|² = 1`; `δ_{B₂}(t) = |t₁/t₂|`; other measure: factor `ζ_F(1)` | true, and it now separates the two measures | none |
| AL.5.3.3, renumbered reference | AL.4.2.5(2) | the adjoint item is (2) at this head | reference correct | none |
| AL.3.5.1, Check for the theta-Mellin formula (seeded sample; untouched) | `n=2`, `|det g|=3`, `θ₀=5`, `|a|=2`, `s=1` | `3·5·2^{2} = 60`; with `|a|^s`: `3·5·2 = 30`; exponent `ns` in CogdellColumbia §1.1.3 (lines 267, 282) | true | none |

The rows for the untouched statements stand as in the previous review, of `edc08cd`.

- Source locators read against the text: 5 (ggp §3 pp. 10–11 and Proposition 7.4 p. 25; bpcz §§2.3.3–2.3.4 p. 15 and §8.1.2 pp. 76–77; CogdellColumbia §1.1.3).
- Cross-roadmap sections opened: ArithmeticGaloisRepresentations §§2.5 and 7.1, SmoothRepresentationsOfLocalGroups SR.5.2 (all on `main`), GanGrossPrasadUnitaryGroups (its six lines citing AL.4.2.5).
- Headings cited by the changed *Needs:* lines, all present at this head: AL.1.4.2, AL.3.1.4, AL.3.3.11, AL.3.5.1, AL.3.5.2, AL.3.5.3, AL.3.6.1, AL.3.6.3, AL.3.8.3, AL.4.2.1, AL.4.2.2, AL.4.2.5, AL.5.1.3, AL.R.2.
- Dependency check: `depcheck: 36 roadmaps, 163 edges, 0 problem(s)`; no UPWARD or CYCLE line. The worker's automatic checks all passed.
- Elaboration: `lake env lean` on `Suggested.lean` (unchanged since `edc08cd`) gave 14 `sorry` warnings and no error or other warning. The diff changes no Lean statement.
- The diff adds, removes or reorders no layer and no heading id; AL.4.2.5 changes its title only, and it is not on `main`.
- Overlap check: read AutomorphicSpectralTheory, GL2AutomorphicRepresentationsAndTransfer, AutomorphicLFunctionsAndLocalFactorsPartII as in the previous review, and for the changed passages ArithmeticGaloisRepresentations and SmoothRepresentationsOfLocalGroups; tensor induction and the Asai representation: owner ArithmeticGaloisRepresentations §7.1, now cited; local parameters of `GL_n`: owner SmoothRepresentationsOfLocalGroups SR.5.2, now cited; higher-rank local constants: no longer stated here (D01). No cited id is dropped by an open pull request and this one drops none.

Source independence: changed passages only; 5 passages (the sign definition and item (1) of AL.4.2.5, the definition and the first Check of AL.5.1.3, the new Check of AL.3.1.4) compared with 3 sources (ggp, bpcz, zhang-period), none shared beyond formulas; the arrangement was not compared again, since the diff adds, removes or reorders no layer.

Research link: AL.3's self-pair positivity and prime-twist functional equation are the inputs Luo–Rudnick–Sarnak (1995) use toward Selberg's eigenvalue conjecture; AL.4.2.5–AL.5.3.3 are the Asai factors and Whittaker norms in which Beuzart-Plessis–Chaudouard–Zydor (2020, Theorems 1.1.5.1, 1.1.6.1) state Gan–Gross–Prasad and Ichino–Ikeda for unitary groups. Rests on the sources as read.

## Not verifiable

- Jacquet–Piatetski-Shapiro–Shalika 1983, Theorem 3.1 (AL.3.3.10): paywalled and settled as cited by its locator alone.
- Rudnick–Sarnak 1996, Appendix §5.2, (5.4)–(5.14), Lemma 5.1 (AL.3.3.9, AL.3.6.4): no legal copy.
- The description's table of new units by supplier: the copy of the description available to this review is cut off before the table, so its row for this roadmap was not compared with the head.
- The conflicts of this README with the heads of #3027, #4628 and #4629 were not trial-merged again.
- The description's sentences about the other folders of the pull request were not read here; each folder has its own review.

## Source issues

- **Misprint** in ggp at §3, the definition of a symplectic representation, printed p. 9: the source says the invariance of the form reads `B(τm, τn) = B(n, n)`; it should be `B(τm, τn) = B(m, n)`, as in the orthogonal case on p. 8; affects nothing.

## For the human reviewers

- Not tested: Rudnick–Sarnak 1996 (README Source lines of AL.3.3.9 and AL.3.6.4, and the reference list) has no legal copy available here; those two units were not compared with its wording or its numbering.
