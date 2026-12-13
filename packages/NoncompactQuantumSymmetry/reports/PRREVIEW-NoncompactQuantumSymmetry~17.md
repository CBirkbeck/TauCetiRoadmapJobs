# Review of NoncompactQuantumSymmetry (pull request #4629 at e08abbd)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 45 changed lines since `66d1f26`. The change cuts Layer 6 into five sections, M3.1–M3.5, each closing on a new *Needs:* paragraph, and points four citations in Layers 7 and 9 to the section they mean; the folder is the one the previous review read, unchanged. I recomputed the group law, cocycle, dual action and time-reversal formulas that the new sections and the four re-pointed passages rest on, opened every supplier section the new Needs lines cite on main, read Brennich (1970) at the pages M3.5 cites, and compared the README at the merge base with the head: nothing was removed, renumbered or restated. There is no finding. There are five small corrections (two in the new Needs lines, three in untouched text, including the supplier gap inherited from main) and one format note, none blocking, and nothing is left for a human to decide.

## C01 — M3.1's Needs line credits CompactGroups with the spin labels of SO(3), which CompactGroups does not treat

The parenthetical at README line 2053, "the spin and circle-character labels of SO(3), SU(2) and their circle subgroups", sends an implementer to CompactGroups for the SO(3) labels, and they are not there: the CompactGroups README on main treats SU(2) (§§E.1–E.5) and the circle and never names SO(3). No result is left unsupported, because the integer-spin labels follow from §E.5 and the central value `(−1)ⁿ` of §E.3 at θ=π, and that descent is part of what M3.1 itself asks to prove ("exactly which cover representations descend to G_E"); CompactGroupsPartII §6.6 on main also states it. A wording that is true: "CompactGroups (the spin labels of SU(2), the circle characters and their restrictions; the SO(3) labels by the descent proved here, or CompactGroupsPartII §6.6)".

## C02 — The P.4 items of the Needs lines of M3.1 and M3.3 leave out P.4's integration isomorphism, which both sections use

M3.1 (line 2046) integrates on the simply connected cover and M3.3 (line 2111) proves integration and uniqueness on the simply connected rotation cover. Both steps are the item "Integration" of P.4, `H²_lc(G,𝕋)≅H²(g,ℝ)` for connected simply connected G. For `G̃_E=ℝ⁴⋊SU(2)` the vanishing `H²_lc=0` is reached only through it: `Λ²(ℝ³⊕ℝ)*≅ℝ³⊕ℝ³` has no SO(3)-invariant vector, and that is a statement about the Lie algebra. The Needs paragraphs (lines 2050–2054 and 2125–2128) name the smoothing and Whitehead lemmas, and for M3.3 the Lie-extension comparison, but not integration. P.4 is cited, so nobody is blocked; adding "the integration isomorphism for simply connected groups" to both makes the lists complete.

## C03 — Untouched text: Layer 6's Dependencies omit VonNeumannAlgebras, which M3.4 uses

The Dependencies at line 2237 list P.3–P.5, Layers 3–5, CompactGroups, LieHighestWeight, UnboundedOperators and SelfAdjointSpectralTheory. M3.4 uses the V4.0.Decomposition disintegration, and its new Needs line (2169–2173) names it. Adding "VonNeumannAlgebras V4.0.Decomposition" to the Dependencies would make the two agree.

## C04 — Untouched text: the supplier gap `gap:banach-gfinite-density`, inherited from main, has an owner on main

The token stands at README lines 678, 975, 1026, 9325 and 9500. The CompactGroups README on main (its scope section, "G-finite vectors in Banach representations") hands `IsGFinite`, `gFiniteSubmodule` and the Banach density theorem to CompactGroupsPartII §2.1, which states them and is on main. Citing CompactGroupsPartII §2.1 in place of the token at those lines closes the gap. The text is inherited, so this does not block.

## C05 — Untouched text: `g(x)=f(x/2)√x/2` (line 6114) is unitary only under one reading

With `x=2E`, the reading `(√x)/2` gives `∫|g|²dx=∫|f(E)|²·(2E/4)·2dE=∫|f(E)|²E dE`, a unitary from `L²(E dE)`; the reading `√(x/2)` gives twice that. Writing `(√x)/2` fixes the meaning.

## N01 — Residue of the old bold labels in the new sections

M3.4 and M3.5 open with bold labels that repeat their new headings word for word (lines 2132 and 2177), while M3.3's label became its heading. M3.3 keeps its earlier inline *Needs:* sentence (line 2077) above the new closing one. In M3.4, "M3's preceding ordinary/covered-circle character enumeration" (line 2158) now means M3.1.

## Verified sound

Previous review (this pull request at `233ef48`, same folder text): it had no finding. Its small corrections C01–C05 and format note N01 are not repaired, since the folder did not change; each was checked again and is carried above under the same number.

| # | Statement | Instances tried | Values on each side | Result |
| --- | --- | --- | --- | --- |
| 1 | M3.1, `H²_lc(G̃_E,𝕋)=0` and its Needs | Lie algebra of `ℝ⁴⋊SU(2)` | `Λ²(ℝ³⊕ℝ)*≅Λ²ℝ³⊕ℝ³≅ℝ³⊕ℝ³`: invariants 0. Needs P.4 Integration (π₁=0), not listed | Pass; C02 |
| 2 | M3.1 helicity and centre | cover character `e^(inθ)`, φ=2θ; −I at θ=π | `e^(inθ)=e^(i(n/2)φ)`, helicity n/2; value `(−1)ⁿ`; CompactGroups §E.3 at θ=π gives `(−1)ⁿ(n+1)` | Pass |
| 3 | M3.2 Needs | restriction of `Symⁿ(ℂ²)` to the torus, n=2j | weights `e^(i(n−2k)θ)`, k=0..n (CompactGroups §E.3); `d³p=r²dr dΩ` | Pass |
| 4 | M3.3 cocycle (Examples) | g=(v=e₁), h=(a=e₁), k=(a=3e₁) | τ(g,h)+τ(gh,k)=1+3; τ(h,k)+τ(g,hk)=0+4 | Pass |
| 5 | M3.3 invariant forms, cocycle equation | Λ² of boosts⊕translations⊕time; ω(K_i,T_j)=δ_ij | invariants: one, in V⊗A (1⊕3⊕5). dω(K_i,K_j,S)=−ω(T_i,K_j)+ω(T_j,K_i)=δ_ij−δ_ij=0 | Pass |
| 6 | M3.4 conjugation α | g=(R,v,0,0), n=(z;I,0,a,t) | gn=(R,v,Ra+tv,t), τ(g,n)=v·Ra+(t/2)\|v\|², τ(gn,g⁻¹)=0: `(z+v·Ra+(\|v\|²/2)t,Ra+vt,t)` | Pass |
| 7 | M3.4 inverse dual action | `χ∘α_(g⁻¹)`, g⁻¹=(R⁻¹,−R⁻¹v) | `mz−(Rp+mv)·a+(E+Rp·v+m\|v\|²/2)t`: equals the README's formula | Pass |
| 8 | M3.4 Needs | VonNeumannAlgebras, SelfAdjointSpectralTheory on main | V4.0.Decomposition: reduction over C₀(X) on separable H. SAST A.3 (Stone), E.1 (SA-E01 spectral PVM) | Pass; C03 |
| 9 | M3.5 generators | `Π(B_v)`, `[K_i,H]` with K=mX, X=iℏ∂_p | `exp(iv·K/ℏ)=exp(−mv·∂_p)`: ψ(p−mv). `[K_i,H]=m·iℏP_i/m=iℏP_i` | Pass |
| 10 | M3.5 time reversal θ | θg₁, θg₂ | `τ(θg₁,θg₂)=−v₁·R₁a₂−(t₂/2)\|v₁\|²=−τ`. a-part of θg₁θg₂: `a₁+R₁a₂+(−t₂)(−v₁)`, as in θ(g₁g₂) | Pass |
| 11 | M3.5 J_j uniqueness | J′=λJ_j | `J′J_j⁻¹` linear, commutes with irreducible D_j: scalar. `(λJ)²=\|λ\|²J²=J²` | Pass |
| 12 | Sample: M3.5 "Momentum model, domains and time reversal", Brennich pp.138–140, 144–146 | printed pages read | p.138 group elements, p.139 group law and cover, p.140 multiplier (8); p.144 Theorem (15) list citing Inönü–Wigner, Lévy-Leblond; pp.145–146 cases, equivalences | Pass |
| 13 | Line 2938 → M3.5 | slug of the M3.5 heading; j=½ | anchor `m35-momentum-model-domains-and-time-reversal` matches. `J²=(−1)^(2j)=−1` | Pass |
| 14 | Sample: "Euclidean/time-translation groups", line 6427 → M3.1 | −I in the cover, θ_phys=2π, h=n/2 | `exp(2πih)=(−1)ⁿ`; M3.1 central character `(−1)ⁿ`. M3.1 defines `ℝ⁴⋊SU(2)` | Pass (Dooley p.21 not read) |
| 15 | Lines 6456 → M3.2, 6500 → M3.3 | objects named | M3.2 holds the reducible `L²(ℝ³;V_j)`; M3.3 the real central extension, the SU(2) cover and the SO(3) quotient | Pass |
| 16 | Sample: "Nonzero Bargmann input masses, including zero total mass" | p₁=(m₁/M)P+k, p₂=(m₂/M)P−k; m₂=−m₁, m₁=1 | `Σp_i²/2m_i=P²/2M+k²/2μ`, cross terms ±P·k/M cancel. M=0: `E=U₀+P·(p₁−p₂)/2` | Pass |
| 17 | Untouched line 6114 | x=2E | `(√x)/2`: `∫\|f\|²E dE`. `√(x/2)`: `2∫\|f\|²E dE` | C05 |
| 18 | Suggested.lean (unchanged) | elaboration at this head | 5 `sorry` warnings (lines 89, 137, 161, 234, 273), nothing else | Pass |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| M3.1 | CompactGroups (spin and circle-character labels of SO(3), SU(2), circle subgroups) | §§E.1–E.5 | SU(2) and circle yes; SO(3) no | C01 |
| M3.2 | CompactGroups (restriction of V_j to SO(2) or the covering circle) | §E.3 | yes (torus weights) | |
| M3.4 | CompactGroups (the compact little groups) | §§E.2–E.5 | yes for SU(2) and circles | SO(3) by the descent of M3.1 |
| M3.4 | SelfAdjointSpectralTheory (spectral PVM of the central ℝ) | Part A §A.3, Part E §E.1 | yes | |
| M3.4 | VonNeumannAlgebras V4.0.Decomposition (disintegration) | V4.0.Decomposition | yes | |
| M3.5 | SelfAdjointSpectralTheory and UnboundedOperators (closed observables, cores, self-adjoint realizations) | SAST Parts C and E; UnboundedOperators §5.1 | yes | |
| M3.5 | CompactGroups (D_j and complex Schur) | §§E.2, E.5; Schur under the `[IsAlgClosed 𝕜]` convention | yes | |

- Source locators checked against the text: 1 (Brennich 1970, printed pp.138–140 and 144–146, six pages read; displays are lost in the extraction, the prose and numbering agree).
- README at the merge base compared with the head: 10 layers, none removed, retitled or renumbered; 5 headings added; the 5 deleted lines are the M3.3 bold label (now its heading) and four citation lines re-pointed to M3.1, M3.2, M3.3 and M3.5. No statement changed; Suggested.lean unchanged.
- Cross-roadmap citations resolved: 7 (the table above), plus the internal ones of the new Needs lines (P.3, P.4, P.5, Layers 3, 4, 5). QuantumFoundations, changed in this pull request, cites M3.2, which exists and holds the localized model.
- Library declarations opened: none new; the change touches no Lean name.
- Dependency check: `depcheck: 29 roadmaps, 129 edges, 0 problem(s)`; no UPWARD, CYCLE or moved line.
- Automatic checks on this head: all pass, apart from the item set aside below; the inherited gap is C04. The pull request changes 87 files, each a README of one of its own roadmap folders.
- Seeded sample: three targets lie in changed or affected passages (rows 12, 14, 16). The other twelve lie in untouched Layers 5, 7, 8 and 9 that cite nothing the change alters and were not reopened.
- Downstream-use check: not run (a review of the change; headlines and the Lean file are untouched). Pull-request text: its entry "NoncompactQuantumSymmetry: 6 → 5" agrees with the head.

Overlap check: read RelativisticQuantumFieldTheory, OperatorAlgebraDynamics, QuantumFoundations; nothing shared. The Galilei and Bargmann groups, the mass cocycle and their classification are owned only here; QuantumFoundations consumes M3.2 and the cocycle, RelativisticQuantumFieldTheory consumes Layer 7. No open pull request changes this roadmap or drops an id it cites, and this change drops none.

Source independence: changed passages only. 9 passages compared (five Needs paragraphs, four re-pointed citations) with 1 source (Brennich 1970), none shared; the changed passages add no locator. No layer was added, removed or reordered, so the arrangement was not compared.

Research link: Mackey's imprimitivity theorem and semidirect-product machine (Mackey 1958; Echterhoff 2010), and the unitary duals of the Euclidean, Galilei (Bargmann extension; Brennich 1970), Poincaré and rank-one de Sitter groups (Arends–Bang-Jensen–Frahm 2024). Rests on the README's summary and references, and on Brennich pp.138–146 as read.

## Not verifiable

- Dooley p.21 (line 6456, whose pointer to M3.2 changed): no legal copy is recorded for it; the locator itself is unchanged by this pull request.
- Mackey1958: settled as uncertified, cited by locator only; not reopened.

Automatic checks set aside as false positives: the check that a pull request changes nothing outside its roadmap folder, when run without the list of this pull request's own folders, reports the 86 other roadmap READMEs it changes. Each belongs to a folder of this pull request that has a review of its own.

## Source issues

- none

## For the human reviewers

- none
