# Review of NoncompactQuantumSymmetry (pull request #4629 at 84b73bd)

**Verdict:** accepted

**Summary.** Accepted: no blocking finding after an incremental re-review of 64 changed lines since `5ec944d`. Those lines are the folder's generated `PROGRESS.md` and `STATUS.md`, brought in by a merge of `main`; `README.md` and `Suggested.lean` are unchanged, and the dependency, section and Lean checks pass at the new Tau Ceti pin. Three carried small corrections on inherited text and one format note remain, none blocking; nothing is left for the human reviewers to decide.

## C01 — Untouched text: `TauCetiRoadmap/NoncompactQuantumSymmetry/README.md`, Layer 6 Dependencies omit M3.4's disintegration supplier

The Dependencies paragraph at line 2238 lists CompactGroups, LieHighestWeight, UnboundedOperators and SelfAdjointSpectralTheory but not VonNeumannAlgebras, although M3.4 uses V4.0.Decomposition in its statement (line 2147) and names it on its *Needs:* line (line 2173). Adding that supplier to the layer's Dependencies would make the two lists agree. This is inherited text, for a separate pull request.

## C02 — Untouched text: `TauCetiRoadmap/NoncompactQuantumSymmetry/README.md`, the compact-finite supplier gap already has an owner on main

The inherited `gap:banach-gfinite-density` remains at lines 678, 975, 1026, 9326 and 9501. `TauCetiRoadmap/RepresentationTheory/CompactGroups/README.md`, lines 820–827, sends this interface to CompactGroupsPartII §2.1, which states the finite-orbit-span submodule and its density for strongly continuous representations of compact Hausdorff groups on complex Banach spaces. A separate pull request can replace the gap references with CompactGroupsPartII §2.1.

## C03 — Untouched text: `TauCetiRoadmap/NoncompactQuantumSymmetry/README.md`, Layer 9's radial normalization needs parentheses

At line 6115, `g(x)=f(x/2)√x/2` is unitary from L²(E dE) to L²(dx) only when the factor is read as `(√x)/2`. For `f=1_[1,2]` the input squared norm is 3/2 and that reading gives 3/2; the reading `√(x/2)` gives 3. Writing `(√x)/2` removes the ambiguity. This is inherited text, for a separate pull request.

## N01 — The new sections retain redundant labels and an older cross-reference

In `TauCetiRoadmap/NoncompactQuantumSymmetry/README.md`, M3.4 and M3.5 repeat their headings as bold labels (lines 2133 and 2178); M3.3 keeps its earlier inline *Needs:* sentence (line 2078) beside the new paragraph, and its closing paragraph has a 154-character line (2128). “M3's preceding ordinary/covered-circle character enumeration” (line 2159) could now name M3.1.

## Previous findings

The review of `5ec944d` had no R-numbered finding. Its nonblocking remarks:

- C01 — not repaired: Layer 6 Dependencies still omit VonNeumannAlgebras V4.0.Decomposition; carried above, for a separate pull request.
- C02 — not repaired: the five inherited gap references remain; CompactGroupsPartII §2.1 on main still supplies the interface.
- C03 — not repaired: the radial factor is still written `√x/2`, without parentheses.
- N01 — not repaired: the repeated labels, the inline needs sentence, the long line and the older M3 reference remain.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| Layer 0 conjugation limits (README lines 46–48), which the changed progress text cites: `ρ_t=U_t⁻¹ρU_t→π` strongly gives `kerρ⊆kerπ` | G=ℤ/2, C*(G)=ℂ²; ρ=triv⊕sign, U_t=1, π=ρ; direction test with π=triv | kerρ=0, ker(triv)={(0,b)}: 0⊆ker(triv) holds; reverse inclusion fails ((0,1)∉0). Limit case: 0⊆0 | Pass; direction agrees with "π weakly contained in ρ" | None |
| Layer 9 radial normalization (C03) | f=1_[1,2], x=2E | Input ∫₁² E dE=3/2; `(√x)/2`: ∫₂⁴ x/4 dx=3/2; `√(x/2)`: ∫₂⁴ x/2 dx=3 | Parenthesized reading is the unitary one | Separate pull request |
| M3.3 additive mass cocycle (section the pull request titles) | Rotations identity; `(v,a,t)` along e₁: g=(2,0,0), h=(1,3,1), k=(0,1,2), τ(g,h)=v_g·a_h+½v_g²t_h | τ(g,h)+τ(gh,k)=8+12=20; τ(h,k)+τ(g,hk)=2+18=20 | Pass | None |

The rows of untouched statements stand as in the previous review, of `5ec944d`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| M3.1 | CompactGroups (spin labels of SU(2), circle characters) | yes, on main: engine case `SU(2)` and the maximal torus, E.1–E.3 | yes | cited by roadmap, not section |
| M3.2 | CompactGroups (restriction of `V_j` to the torus) | yes, same engine case | yes | — |
| M3.4 | CompactGroups (compact little groups) | yes | yes | — |
| M3.4 | SelfAdjointSpectralTheory (spectral PVM) | yes, on main: Part B, B.2–B.3 | yes | — |
| M3.4 | VonNeumannAlgebras V4.0.Decomposition | yes, on main: the bold-labelled unit "V4.0.Decomposition — spectral and central decomposition" | yes | — |
| M3.5 | SelfAdjointSpectralTheory and UnboundedOperators (closed observables, cores, self-adjoint realizations) | yes, on main: Part C; Layer 1 §§1.1, 1.6 | yes | — |
| M3.5 | CompactGroups (spin representations, complex Schur) | yes | yes | — |

- Folder comparison: 64 changed lines since `5ec944d`, all in `PROGRESS.md` (7) and `STATUS.md` (57); both files equal `main`'s. `README.md` and `Suggested.lean`: 0 lines. Against the merge base `47be388`: README alone, 41 insertions and 5 deletions, five section headings added, no layer or Lean declaration removed.
- Pins: the Tau Ceti revision in `lake-manifest.json` moved since `5ec944d`; `Suggested.lean` re-elaborated at the new pin, exit 0, with `sorry` warnings only (lines 89, 137, 161, 234, 273).
- Pull-request text: the title and the entry “NoncompactQuantumSymmetry: 6 → 5 (M3.1–M3.5)” match the head (five headings M3.1–M3.5 in Layer 6); no sentence about this folder is contradicted.
- Source locators newly checked: 0 (no sampled target lies in a changed passage). Library declarations opened: 1, `TauCeti.wigner_reconstruction` in `TauCeti/Analysis/InnerProductSpace/Wigner.lean`. Cross-roadmap citations resolved: 7 (table above) plus CompactGroups' ownership entry for C02.
- Dependency check output: `depcheck: 169 roadmaps, 1174 edges, 0 problem(s)`.
- Section check output: `sections: 0 finding(s) against 47be388ce256 (CYCLE, UNRESOLVED and HELD block)`.
- Automatic checks at this head all passed, including the targeted build and the supplier-gap check; the one gap inherited from main is C02.
- Outside-folder changes: only the other roadmap folders that have reviews of their own and the pull request's fingerprint-change record. Filed text: none found.

Overlap check: read RelativisticQuantumFieldTheory, OperatorAlgebraDynamics, QuantumFoundations; nothing shared (induced models of noncompact groups here, crossed products with OperatorAlgebraDynamics, operational models with QuantumFoundations, free fields with RelativisticQuantumFieldTheory). No other open pull request changes this folder or drops an id it cites.

Source independence: changed passages only; 0 changed roadmap passages and 0 new source comparisons. No source or locator was added and no layer was added, removed or reordered since `5ec944d`; the earlier arrangement assessment stands.

Research link: Mackey's imprimitivity theorem and semidirect-product machine (Mackey 1958; Echterhoff 2010), and the unitary duals of the Euclidean, Galilei (Bargmann extension; Brennich 1970), Poincaré and rank-one de Sitter groups (Arends–Bang-Jensen–Frahm 2024). Rests on the README's summary and references, and on Brennich pp.138–146 as read.

Scope: mainstream mathematics — the change adds no target or source. Unitary representation theory: Echterhoff's chapter (Birkhäuser Oberwolfach Seminars, per its first page), Brennich (Ann. IHP A 13, 1970, read at Numdam); Mackey (Acta Math. 99, 1958) as the README cites it, not opened.

## Filed text

Filed text: none found.

## Not verifiable

- Fingerprint classifications: no fingerprint report could be made for this head, so the kinds in the pull request's record were not assessed.
- Mackey1958 is settled as uncertified, cited by locator only; not reopened.
- The progress text's links to the weak-containment declarations: the file they name is not in the Tau Ceti revision pinned here (the progress report describes a later library state); `STATUS.md` and `PROGRESS.md` are generated on main and were not held against the pin.

## Source issues

- none

## For the human reviewers

- none
