# Review of NoncompactQuantumSymmetry (pull request #4629 at 233ef48)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 45 changed lines since `66d1f26`. The change cuts Layer 6 into five sections, M3.1–M3.5, each closing on a new *Needs:* paragraph, and points four citations in Layers 7 and 9 to the section they mean. I checked every Needs item against the cited section of this roadmap and of CompactGroups, SelfAdjointSpectralTheory, UnboundedOperators and VonNeumannAlgebras on main, recomputed the formulas those sections and the four re-pointed passages rest on, and checked the README at the merge base item by item: nothing was removed or renumbered and no statement changed. There is no finding. There are five small corrections (two in the new Needs lines, three in untouched text, including the supplier gap inherited from main) and one format note, none blocking. Nothing is left for a human to decide beyond what earlier reviews recorded.

## C01 — M3.1's Needs line credits CompactGroups with the spin labels of SO(3), but CompactGroups does not treat SO(3)

The parenthetical at README line 2054, "the spin and circle-character labels of SO(3), SU(2) and their circle subgroups", would send an implementer to CompactGroups for the SO(3) labels, and they are not there. The CompactGroups README on main covers SU(2) (§§E.1–E.5) and the circle only, and never names SO(3). The integer-spin labels follow from §E.5 together with the central character (§E.3 at θ=π gives the scalar `(−1)ⁿ` on `Symⁿ(ℂ²)`). The descent itself is part of what M3.1 asks to prove ("exactly which cover representations descend"), and CompactGroupsPartII §6.6 also states it (its Check: weight 2 descends through SU(2)→SO(3), weight 1 does not). A possible wording: "CompactGroups (the spin labels of SU(2), the circle characters and their restrictions; the SO(3) labels by the descent proved here, or CompactGroupsPartII §6.6)".

## C02 — The P.4 items in the Needs lines of M3.1 and M3.3 leave out P.4's integration isomorphism, which both sections use

M3.1 (line 2046) integrates on the simply connected cover, and M3.3 (line 2111) proves integration and uniqueness using the simply connected rotation cover. Both steps are P.4's isomorphism `H²_lc(G,𝕋)≅H²(g,ℝ)` for connected simply connected G. Recomputed for `G̃_E=ℝ⁴⋊SU(2)`: as an SO(3)-module `Λ²(ℝ³⊕ℝ)* ≅ ℝ³⊕ℝ³`, which has no invariants, so `H²_lc(G̃_E,𝕋)=0` follows only through that isomorphism. The Needs paragraphs at lines 2050–2054 and 2125–2128 list "the smoothing and Whitehead lemmas" (and for M3.3 the Lie-extension comparison) but not integration. P.4 is cited, so nobody is blocked, but read as the list of what is used, the parenthetical is incomplete. Add "the integration isomorphism for simply connected groups" to both.

## C03 — Untouched text: Layer 6's Dependencies omit VonNeumannAlgebras, which M3.4 uses

The Dependencies at line 2237 list P.3–P.5, Layers 3–5, CompactGroups, LieHighestWeight, UnboundedOperators and SelfAdjointSpectralTheory. M3.4 has always used the V4.0.Decomposition disintegration, and its new Needs line (2169–2173) now names it. Adding "VonNeumannAlgebras V4.0.Decomposition" to the Dependencies would make them agree.

## C04 — Untouched text: the supplier gap `gap:banach-gfinite-density`, inherited from main, now has an owner

The token stands at README lines 678, 975, 1026, 9325 and 9500. The CompactGroups README on main (its scope section, under "G-finite vectors in Banach representations") says that `IsGFinite`, `gFiniteSubmodule` and the Banach density theorem are CompactGroupsPartII §2.1's. That section states them, and CompactGroupsPartII is on main. Cite CompactGroupsPartII §2.1 in place of the gap token at each of those lines. This text was inherited from main, so the remark does not block.

## C05 — Untouched text: `g(x)=f(x/2)√x/2` (line 6114) is unitary only under one reading

With `x=2E`, the reading `(√x)/2` gives `∫|g|²dx = ∫|f(E)|² E dE`, which is unitary. The reading `√(x/2)` gives twice that. Writing `(√x)/2` or `√(x)/2` fixes the meaning. The previous review raised this and it still stands.

## N01 — Residue of the old bold labels in the new sections

M3.4 and M3.5 open with bold labels that repeat their new headings word for word (lines 2132 and 2177), while M3.3's label was removed. M3.3 also keeps its inline *Needs:* sentence (line 2077) above the new closing one. Inside M3.4, "M3's preceding ordinary/covered-circle character enumeration" (line 2158) now means M3.1.

## Verified sound

Previous review (pull request #1015 at `73be053`): its one finding was already repaired there. Its untouched-text remark on `√x/2` is not repaired and is carried as C05.

| # | Statement | Instances tried | Values on each side | Result |
| --- | --- | --- | --- | --- |
| 1 | M3.1 Needs (2050–2054) | `G̃_E` Lie algebra; P.3, P.4, P.5 text | `Λ²(ℝ³⊕ℝ)*≅ℝ³⊕ℝ³`, no SO(3)-invariants, so `H²=0` via P.4 integration (`π₁(G̃_E)=0`). P.3 classification and P.4 Check `H²_lc(SO(3),𝕋)≅ℤ/2` present | Pass; C01, C02 |
| 2 | M3.1 helicity/centre | cover character `e^(inθ)`, φ=2θ | `e^(inθ)=e^(i(n/2)φ)`: helicity n/2. −I at θ=π gives `(−1)ⁿ` | Pass |
| 3 | M3.2 Needs (2070–2072) | Layer 4 induced model `L²(X,μ;K)`, X=ℝ³, K=V_j | `d³p=r²dr dΩ`. Torus weights of `Sym^(2j)` are `e^(i(2j−2k)θ)`, k=0..2j (CompactGroups §E.3) | Pass |
| 4 | M3.3 cocycle (Examples) | g=(e₁,0,0), h=(0,e₁,0), k=(0,3e₁,0) | τ(g,h)+τ(gh,k)=1+3; τ(h,k)+τ(g,hk)=0+4 | Pass |
| 5 | M3.3 nonsplit class | ω(K_i,T_j)=δ_ij on (K_i,S,K_j), [K_i,S]=T_i | dω = δ_ij − δ_ij = 0. Invariant forms on ℝ³_v⊗ℝ³_a: the dot product only | Pass |
| 6 | M3.4 conjugation α | g=(R,v,0,0), n=(z;I,0,a,t) | `gng⁻¹=(I,0,Ra+tv,t)`. z-part `z+v·Ra+(t/2)\|v\|²` (τ(g,g⁻¹)=τ(gn,g⁻¹)=0) | Pass |
| 7 | M3.4 inverse dual action | `χ∘α_(g⁻¹)`, `g⁻¹=(R⁻¹,−R⁻¹v)` | `(m,Rp+mv,E+Rp·v+m\|v\|²/2)`. `E−\|p\|²/2m` invariant | Pass |
| 8 | M3.4 Needs (2169–2173) | VonNeumannAlgebras on main | V4.0.Decomposition: disintegration of separable C*-representations over the diagonal algebra | Pass; C03 |
| 9 | M3.5 J_j uniqueness | J′=λJ_j | `J′J_j⁻¹` linear, commutes with irreducible D_j, so λ∈𝕋. `(λJ)²=\|λ\|²J²` | Pass |
| 10 | M3.5 time reversal θ | θg₁, θg₂ | `τ(θg₁,θg₂)=−τ(g₁,g₂)`. `θ(g₁)θ(g₂)=θ(g₁g₂)` (a-part `a₁+R₁a₂+t₂v₁`) | Pass |
| 11 | Line 2938 → M3.5 | slug of the M3.5 heading; j=½ | Link anchor = `m35-momentum-model-domains-and-time-reversal`. J²=−1 agrees with CompactGroups §6.5 indicator −1 | Pass |
| 12 | Line 6427 → M3.1, angle | Layer 9 θ_phys vs M3.1 φ=2θ | M3.1 defines `ℝ⁴⋊SU(2)`. −I: `exp(2πih)`, h=n/2, gives `(−1)ⁿ` both sides | Pass |
| 13 | Line 6456 → M3.2; 6500 → M3.3 | five-family table vs M3.4 rows | M3.2 holds `L²(ℝ³;V_j)`; M3.3 the extension and cover. B,C ↔ row 2 (κ=0, κ>0); D,E ↔ row 3 | Pass |
| 14 | Sample: nonzero Bargmann input masses | p₁=(m₁/M)P+k, p₂=(m₂/M)P−k | `Σp_i²/2m_i = P²/2M + k²/2μ`, `1/μ=1/m₁+1/m₂`. Parity J−j₁−j₂∈ℤ; N_J finite (S≤j₁+j₂, \|l−J\|≤S) | Pass |
| 15 | Same, m₂=−m₁ | m₁=1; transverse boosts shift q_⊥ | `E=U₀+P·(p₁−p₂)/2`, free. Fourier in q_⊥: `∫_(κ>0)π_κ`, each ⊗F gives `(2j₁+1)(2j₂+1)` copies; −I gives `(−1)^(2j₁+2j₂)` | Pass |
| 16 | Suggested.lean (unchanged) | elaboration at this head | exactly 5 `sorry` warnings (lines 89, 137, 161, 234, 273), nothing else | Pass |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| M3.1 | CompactGroups (spin/circle labels of SO(3), SU(2), circles) | §§E.2–E.5; circle Checks | SU(2) and circle yes; SO(3) no | C01 |
| M3.2 | CompactGroups (restriction of V_j to SO(2)/covering circle) | §E.3 | yes (torus weights) | |
| M3.4 | CompactGroups (compact little groups) | §2.3, Layer 5, §E.5 | yes | SO(3) by descent |
| M3.4 | SelfAdjointSpectralTheory (spectral PVM of the central ℝ) | Part A §A.3, Part E §§E.1, E.5 | yes | |
| M3.4 | VonNeumannAlgebras V4.0.Decomposition | VonNeumannAlgebras README, V4.0.Decomposition | yes | |
| M3.5 | SelfAdjointSpectralTheory and UnboundedOperators (closed observables, cores, self-adjoint realizations) | SAST §C.3, Part E; UO §5.1 | yes | |
| M3.5 | CompactGroups (D_j, complex Schur) | §§E.2, E.5, 2.3 | yes | |

- README at the merge base compared with the head: 10 layers, none removed, retitled or renumbered. The only deletions are the M3.3 bold label (now its heading) and four citation lines re-pointed to M3.1/M3.2/M3.3/M3.5. No statement changed, and Suggested.lean is unchanged.
- Internal citations of the new Needs lines resolved: P.3, P.4, P.5, Layers 3, 4, 5. The QuantumFoundations citations of M3.2 and M3.3, changed in this same pull request, resolve to the right sections.
- Library declarations opened: none new (the change touches no Lean name). Elaboration: `lake env lean` on Suggested.lean, `sorry` warnings only.
- Dependency check (`--movable`): `depcheck: 35 roadmaps, 153 edges, 0 problem(s)`, with no UPWARD, CYCLE or moved line.
- Automatic checks on this head: all pass apart from the set-aside item below. The inherited gap is C04. Outside the 87 folders the brief names, the pull request changes nothing.
- Overlaps: no open pull request changes this roadmap or drops an id it cites, and no id is dropped here.
- Seeded sample: only "Nonzero Bargmann input masses, including zero total mass" lies in a passage the change affects (it cites M3 next to the re-pointed lines; rows 14–15). The other fourteen targets lie in untouched Layers 5, 7, 8 and 9 that cite nothing the change alters, so they were not reopened.
- Downstream-use check: not run (this is a review of the change; its headlines and Lean file are untouched).

Overlap check: read RelativisticQuantumFieldTheory, OperatorAlgebraDynamics and QuantumFoundations (main), and searched the open heads (OperatorAlgebraDynamics, VonNeumannAlgebras, UnboundedOperators, AutomorphicFormsOnReductiveGroups) for the Euclidean, Galilei and Bargmann objects. The Galilei/Bargmann groups, the mass cocycle and their classification are owned only here; QuantumFoundations consumes M3.2 and M3.3, and RelativisticQuantumFieldTheory consumes Layer 7.

Source independence: changed passages only. 9 passages compared (five Needs paragraphs, four re-pointed citations) with 0 sources; none carries a new locator, and line 6456 keeps its Dooley p.21 locator unchanged, so nothing is shared. No layer was added, removed or reordered, so the arrangement was not compared.

Research link: Wigner's theorem, Mackey's imprimitivity theorem and semidirect-product machine (Mackey 1949, 1958; Echterhoff 2010 for the Green form), and the unitary duals of the Euclidean, Galilei (Bargmann extension; Brennich 1970), Poincaré and rank-one de Sitter groups (Arends–Bang-Jensen–Frahm 2024). Rests on the README's summary and References.

## Not verifiable

- Dooley, *Mathematical Foundations of Quantum Mechanics*, p.21 (line 6456, whose pointer changed): the manifest names no legal copy, as in earlier reviews.
- Mackey1958: settled as uncertified, cited by locator only; not reopened.

Automatic checks set aside as false positives: run by hand without the pull request's list of its own folders, the check for changes outside the roadmap folder flags the 86 other roadmap READMEs this pull request changes. Each is one of the pull request's own folders, with its own review.

## Source issues

- none

## For the human reviewers

- none
