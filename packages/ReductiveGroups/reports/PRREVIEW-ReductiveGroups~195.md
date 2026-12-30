# Review of ReductiveGroups (pull request #4629 at 84b73bd)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 212 changed lines since `47be388`. Checked in full: the two new units (§3.6, the kernel of the adjoint representation, and 3A.8, vector stabilizers and quasi-affine quotients) with their routes, Checks and pinned declarations; the division of Layer 5 into §§5.1–5.3 against the README at the merge base, with every Milne locator of those sections read in the text; the re-pointed citations of Layer 5 elsewhere in the README; and the pull request's description against this head. No finding. Accepted, with one small correction and two format notes, none blocking; nothing is left for a human to decide.

## C01 — 3A.8's needs line credits "fppf torsors and their quotients" to SchemeAndStackFoundations §§1.13–1.15, which state no quotient

The last step of 3A.8's route, "so `μ_v` is an fppf `H`-torsor and `O_v` represents `G/H`", passes from a torsor to the quotient sheaf. An implementer who opens the sections the `*Needs:*` line names (line 2399) finds group spaces and actions (§1.13), groupoids and stabilizers (§1.14) and torsors with their classes (§1.15), but not the statement that an invariant, fppf-locally surjective map `U → M` with `R → U ×_M U` fppf-locally surjective identifies `U/R` with `M`. That statement is in SchemeAndStackFoundations §1.5 (the quotient sheaf and its representability criterion, Stacks Lemma 39.20.3). This roadmap's own contract for that supplier already lists §1.5 for quotient sheaves, so no supplier edge is missing, only the section an implementer should open.

The smallest change: "SchemeAndStackFoundations §§1.5 and 1.13–1.15 for quotient sheaves and fppf torsors", here and in the sentence on 3A.8 in Layer 3A's Dependencies (line 2428). Carried from the two previous reviews; the text is unchanged.

## N01 — Layer 3's Dependencies do not list what §3.6 uses

The paragraph (line 1957) lists the layer's pinned inputs but not Cartier's theorem, the pinned centre with its base change, or the pinned irreducibility of a geometrically connected group, all of which the new §3.6 uses. A sentence at its end naming them would keep the list complete. Carried from the previous reviews.

## N02 — Two open pull requests add a unit 3A.8 to this roadmap

Another open pull request adds "3A.8 Homogeneous spaces of affine groups as orbits in projective space", a different statement from this one's 3A.8. The second to merge renumbers its addition and its citations (here: AdmissiblePairsAndPadicHodgeStructures §5.2 and its contract, and the consumer paragraph of this README). The description already says so; nothing to change now.

## Previous findings

The previous review, of `5ec944d`, had no finding. Since that head the folder changed only by the merge of `main` (the pull request's own change is the same, apart from two `*In Tau Ceti:*` clauses of the solvable-groups item that `main` reworded and §5.3 carries as `main` has them). Its small correction and format note:

- C01 — not repaired: "SchemeAndStackFoundations §§1.13–1.15 for fppf torsors and their quotients." (line 2399, unchanged). Written again as C01.
- N01 — not repaired: Layer 3's Dependencies are unchanged. Written again as N01.

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 3A.8 | SchemeAndStackFoundations §§1.13–1.15 | yes, at this head (`### 1.13`, `### 1.14`, `### 1.15`) | partly: §1.15 defines fppf torsors under a flat, finitely presented group; the passage from torsor to quotient sheaf is §1.5 | C01 |

§3.6 and §§5.1–5.3 cite no other roadmap on their `*Needs:*` lines (own layers and pinned declarations only).

## Filed text

Filed text: none found.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §3.6: `G` connected, finite type, char 0 ⇒ `ker(Ad) = Z(G)` | `GLₙ`; `O₂/ℂ`; `𝔾_a ⋊ 𝔾_m` with `tᵖ`-action, char `p`; trivial group | `GLₙ`: kernel = scalars = centre. `O₂`: kernel `SO₂`, centre `{±1}`. Char `p`: `(a,1)(b,s)(−a,1) = (b + a(1−sᵖ), s)`, identity at `s = 1+εσ`; centre `{(0,1)}`. Trivial: both `1` | holds; both hypotheses needed | none |
| §3.6 route: `Lie C_G(n) = (Lie G)^{Ad n}`, `C_G(n)` smooth of dimension `dim G` in irreducible `G` | `SL₂`, `n = −1`; `n = diag(t,t⁻¹)`, `t² ≠ 1` | `n = −1`: fixed space 3 = `dim SL₂`, `C = SL₂`. Diagonal `n`: fixed space 1, `C = T`, `n ∉ ker(Ad)`, consistent | route sound; Milne 10.34 gives the Lie step | none |
| 3A.8: `G` smooth, `H = Stab(v)` ⇒ `G/H ≅ O_v`, quasi-affine | `SL₂` on `k²`, `e₁`; `B ⊂ SL₂`; `𝔾_m` by `tᵖ`, char `p`; `v = 0`; scaling | orbit `k² ∖ 0`, functions `k[x,y]`, not affine. `SL₂/B = ℙ¹` not quasi-affine. Stabilizer `μ_p`, map `t ↦ tᵖ` of degree `p ≠ 1`. `v = 0`: `H = G`, a point. Scaling: `𝔾_m` | holds; scheme stabilizer needed | C01 (needs line) |
| 3A.8 route: `G × H ≅ G ×_(O_v) G` | `(g, g')` with `gv = g'v` | `g⁻¹g'v = v`, so `g' = gh`, `h ∈ H` uniquely; uses `O_v → V` mono | sound | none |
| §5.1 (sampled): comodule definition of unipotent, one-way character test | `𝔾_a`; `μ_p`; `SL₂` over `ℚ` | `𝔾_a` fixes `1` in `k + kt`. `μ_p(k̄) = 1` yet character `t ≠ 1`: not unipotent. `diag(2,½) − 1 = diag(1,−½)`, determinant `−½ ≠ 0` | statement and warnings consistent | none (text moved) |
| §5.2 (sampled): radical descent and `G/R_u(G)` reductive over perfect `k` | `𝔾_a ⋊ 𝔾_m`; `GLₙ`; `Res_(K/k) 𝔾_m`, `[K:k] = p` inseparable | `R_u = 𝔾_a`; `R_u(GLₙ) = 1`, `R = 𝔾_m`; dimension `p` with torus part 1, geometric `R_u` of dimension `p−1`, `k`-radical 0 | perfect-field hypothesis needed, as stated | none (text moved) |
| §5.3 (sampled): Lie–Kolchin consumed; `G = G_u ⋊ T` over `k̄` | `B₂`; `S₃/ℂ`; `SO₂/ℝ` | `dim B₂ = 3 = 1 + 2`. `S₃` has an irreducible 2-dimensional representation. Rotation by 90° has characteristic polynomial `x² + 1`, no real root | both hypotheses of the pinned theorem needed | none (text moved) |
| Layer 5 at merge base against head | three bullets, their `*In Tau Ceti:*` and `*Needs:*` lines | every bullet kept whole under §§5.1, 5.3, 5.2; `*Needs:*` of 5.1 gains the pinned Lie–Kolchin theorem, of 5.3 gains Layer 1's embedding theorem; nothing dropped | record kept; layer id and subject unchanged | none |

- Source locators read in the Milne text (author's posted 2017 text, printed pages from the running heads): 6.42 (p. 134), 6.45–6.46 (p. 135), 14.3 (280), 14.5 (281), 14.7–14.9 (282), 14.12 (283), 14.18 and 14.21 (284), 16.30 (334), 16.33(a)–(d) (335–336), 17.62 (372), 17.94(a) (382), 19.1–19.2 (397–398), 19.9 (399), 19.11 (400); also 7.12 (142), 10.33–10.34 (197) and 14.23 (285) for the new units. All agree with the README. `milne` line 11755 (14.9), 13793 (16.33), 13741 (16.30).
- Library declarations opened at the pin (name and file): `centerDefiningIdeal`, `centerDefiningIdeal_le_iff` (`Center/Basic.lean`), `baseChangeHopfIdeal_centerDefiningIdeal` (`Center/BaseChange.lean`), `geometricallyConnectedCommHopfAlgProperty.irreducibleSpace` (`Connected/Irreducible.lean`), `smoothCommHopfAlgProperty_of_charZero` (`Smooth/CharZero.lean`), `Comodule.stabilizerHopfIdeal` (`Representation/VectorStabilizer.lean`), `fppfHomogeneousQuotientIsoVectorOrbitPoints` and `range_projectiveOrbitMap_subset_basicOpen_snd` (`Representation/Orbit/Basic.lean`; the first under `[IsAlgClosed k]`, `[IsReduced H]`, as 3A.8 says); the eleven names of §§5.2–5.3's `*In Tau Ceti:*` lines all exist, `iff_exists_derivedSeriesDefiningIdeal_eq_augmentation` under `[Algebra.IsGeometricallyReduced k H]` over any field, as §5.3 says. The pin has no statement of `ker(Ad) = Z(G)` for groups (only `Lie Z(G)` as the fixed space of the adjoint comodule, `Center/Tangent.lean`), and no quasi-affine orbit statement: no duplication.
- Cross-roadmap citations resolved at this head: SchemeAndStackFoundations §§1.5, 1.13, 1.14, 1.15; SurfaceGroupCharacterVarieties §6.3 and Layer 6's Examples cite §3.6 and its contract lists Layers 1, 2, 3, 3A, 4, 5, 5P, 6, 7; AdmissiblePairsAndPadicHodgeStructures §1.1 cites §3.6 and §5.2 cites §3A.8. On `main` both consumers still carry these two statements as contracts on this roadmap, which the change discharges.
- Dependency check: `depcheck: 169 roadmaps, 1171 edges, 0 problem(s)`, no UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against 47be388ce256 (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration of `Suggested.lean`: 15 `sorry` warnings and nothing else; no `set_option`; the file is unchanged by the pull request, so no signature was compared again and no one-tactic probe was due. `metadata.toml` has `core = true`.
- Description against this head: "ReductiveGroups: 5 → 3", the two new units with their consumers and the 3A.8 clash all agree with the head; no layer of the merge base is removed or retitled, no Lean declaration removed; outside the roadmap folders the pull request changes only its fingerprint-change record.
- Downstream use: SurfaceGroupCharacterVarieties §6.3's `R_u(Z⁰) ⊆ ker(Ad) = Z(G)`, 4 clauses: connected affine group of finite type → pinned Hopf-algebra carriers; characteristic 0 → hypothesis; `Ad` and its kernel → Layer 2 and §3.1; centre → pinned `centerDefiningIdeal`. AdmissiblePairsAndPadicHodgeStructures §5.2's quotient by a vector stabilizer, 4 clauses: smooth `G` → Cartier, pinned; scheme stabilizer → pinned `stabilizerHopfIdeal`; `G/H` → §3.3; quasi-affine orbit → 3A.2 and 3A.8.
- Overlap check: read GroupSchemesOverABase, ReductiveGroupsPartIII, ChevalleyGroups; nothing shared (none states the adjoint kernel or vector-stabilizer quotients; GroupSchemesOverABase's scope hands field-level quotients and `Lie(G)` to this roadmap's Layers 2 and 3). No cited id is dropped by an open pull request and this one drops none; the shared new id 3A.8 is N02.
- Filed text: none found.

Source independence: changed passages only; 9 passages compared with 1 source (Milne 7.12, 10.34, 14.3, 14.5, 14.21, 14.23, 16.33, 17.94, 19.9), none shared: the new routes differ from the source's proofs; largest share milne, 110 locators (Conrad next, 36), as counted in the earlier review; contents not compared, since the diff adds, removes and reorders no layer.

Research link: Layers 3, 3A and 5 are the structure theory of affine algebraic groups over a field (Milne 2017, Chapters 7, 10, 14, 16, 19); §3.6 and 3A.8 serve basic classes of `G`-isocrystals and reductions of structure group in AdmissiblePairsAndPadicHodgeStructures and reductive Zariski closures in SurfaceGroupCharacterVarieties; from the README and the Milne text read.

Scope: mainstream mathematics — the change adds two textbook statements two roadmaps on main list as contracts on this one: Milne, Algebraic Groups (Cambridge University Press, 2017, as the README's references give it; text read), Propositions 7.12, 10.33 and 14.23, states the orbit isomorphism and the facts around `ker(Ad)`; Layer 5 is its Chapters 14, 16, 19.

## Not verifiable

- The fingerprint changes: the worker's fingerprint report could not be made, so the kinds the pull request's record gives for this folder's sections were not checked.
- A refereed text stating §3.6's equality `ker(Ad) = Z(G)` in characteristic zero as one theorem: Milne gives the inclusion data (Proposition 10.33), the Lie algebra of a centralizer (Proposition 10.34) and that the quotient is unipotent (Proposition 14.23); Borel's Linear Algebraic Groups is recorded as uncertified and was not opened. The section cites no source and derives the statement by its route, which was checked step by step.
- Whether 3A.8 holds without smoothness of `G` (the route uses reducedness of `G_k̄`); not computed beyond `α_p`, and not raised.

Automatic checks set aside as false positives: none; every check passed.

## Source issues

- **Misprint** in milne at Corollary 14.9 (proof), printed p. 282: the source says the coconnectedness of the coordinate ring of a unipotent group follows from 14.9, the corollary being proved; it should be Theorem 14.5; affects nothing.

## For the human reviewers

- none
