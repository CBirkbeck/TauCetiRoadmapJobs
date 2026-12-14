# Review of ReductiveGroups (pull request #4629 at 58b76c7)

**Verdict:** accepted

**Summary.** An incremental re-review of the 116 lines changed since `84083f4`: the new §3.6 (in characteristic zero the kernel of `Ad` of a connected group is the centre), added at the end of Layer 3 for SurfaceGroupCharacterVarieties, and the consumer sentence that names it; the other changed lines are generated progress and status files. The statement, its route and its three Checks were recomputed and hold, the four pinned declarations it names exist with the hypotheses used, and the consumer's two uses fall under its hypotheses. No finding. Accepted, with four small corrections (three carried from the previous review, in untouched text; one on a pointer in the new route) and one format note, none blocking. Nothing is left for a human to decide.

## C01 — Untouched text: the supplier contracts (lines 398–405), §5.2 and 9D.9 understate two pinned theorems, and one sentence of the contracts is false at the pin

An implementer would take two pinned theorems for results over an algebraically closed field only, and would treat as open a comparison the library already proves.

The supplier contracts describe `TauCeti.pseudoReductiveCommHopfAlgProperty_iff_reductive` as "equality over an algebraically closed field" and `TauCeti.FiniteTypeCommHopfAlgCat.reductive_coinvariants_unipotentRadical` as reductivity of the quotient "over an algebraically closed field"; §5.2 and 9D.9 say the same. The contracts add that the module "states that equality of the two notions over perfect fields is not proved there". At the pinned Tau Ceti both theorems carry `[PerfectField k]` (`PseudoReductive/Basic.lean`), and that module's docstring lists the perfect-field equality among what it proves.

The smallest change: write "over a perfect field" in those three places and delete the sentence at lines 404–405.

## C02 — Untouched text: several targets of §§5.2, 5.3 and 9D.9 are proved at the pinned Tau Ceti and name no declaration

An implementer reading these sections would set out to prove statements the pinned library has. None of the following names occurs in the README at this head:

- §5.2, the `k`-unipotent radical commutes with separable algebraic extensions (Milne 19.9): `TauCeti.FiniteTypeCommHopfAlgCat.baseChangeHopfIdeal_unipotentRadicalDefiningIdeal` (`Unipotent/Radical/Descent.lean`).
- §5.2, reductivity of `G/R_u(G)` over a perfect field: `TauCeti.FiniteTypeCommHopfAlgCat.reductive_coinvariants_unipotentRadical` (C01).
- §5.3, the derived-series comparison over `k̄` for reduced finite-type groups: `TauCeti.geometricallySolvablePointsCommHopfAlgProperty.iff_exists_derivedSeriesDefiningIdeal_eq_augmentation` (`Solvable/Derived/Series.lean`).
- §5.3, "`G_u` commutes with extension of `k`" once `G/G_u` is a torus: `TauCeti.FiniteTypeCommHopfAlgCat.baseChangeHopfIdeal_unipotentRadicalDefiningIdeal_of_torus` (`Unipotent/Radical/Torus/Quotient.lean`).
- §5.3, `G = G_u ⋊ T` over `k̄`: `TauCeti.FiniteTypeCommHopfAlgCat.isIso_productMapOfNormal_unipotentRadical_of_torus` (`Unipotent/Radical/Torus/Complement.lean`); the conjugacy clause of Milne 16.33(d) is not among these.
- 9D.9, equality of the two notions over perfect fields and invariance under separable algebraic extensions: `TauCeti.pseudoReductiveCommHopfAlgProperty_iff_reductive` and `TauCeti.pseudoReductiveCommHopfAlgProperty.baseChange_iff` (`PseudoReductive/BaseChange.lean`).

These items are the roadmap's own record, so each statement stays; the change is an `*In Tau Ceti:*` line naming these declarations (with "over `k̄`" where only that case is pinned).

## C03 — Untouched text: 6.1 cites "Milne, §19.a, p. 400", but page 400 lies in §19.b

A reader who looks in §19.a (semisimple groups, pp. 397–399) does not find the passage; what 6.1 uses stands on p. 400 under "Reductive algebraic groups", inside §19.b, which opens on p. 399 (milne line 16369). The smallest change, at line 2717: "Milne, §19.b, p. 400".

## C04 — The route of §3.6 cites §3.5 for irreducibility, which §3.5 does not state

The last step of the new route reads "all of `G`, which is smooth and connected, hence irreducible (§3.5)" (line 1825), and the *Needs:* paragraph lists "§3.5 for connectedness". §3.5 proves that connected and geometrically connected agree and treats `π₀`; it says nothing about irreducibility, so a reader who follows the pointer finds no such statement. The step is sound, and the input exists at the pin: `TauCeti.geometricallyConnectedCommHopfAlgProperty.irreducibleSpace` (`Algebra/AlgebraicGroup/Connected/Irreducible.lean`) gives an irreducible spectrum for every geometrically connected finite-type group over any field, and the same file has the connected case over a perfect field.

The smallest change: after "hence irreducible" name that declaration, keeping §3.5 for the passage from connected to geometrically connected, and add the declaration to the *Needs:* paragraph.

## N01 — Layer 3's Dependencies do not list what §3.6 adds

The paragraph enumerates the pinned inputs of the layer (quotient sheaves, kernels, image factorization, identity component) but not Cartier's theorem or the pinned centre and its base change, which §3.6 uses; a sentence at its end naming them would keep the list complete.

## Previous findings

The previous review, of `84083f4`, had no finding. Its three small corrections, all in untouched text:

- C01 — not repaired: lines 398–405 still read "equality over an algebraically closed field" and "is not proved there"; both theorems carry `[PerfectField k]` at the pin. Written again as C01.
- C02 — not repaired: none of the six pinned declaration names occurs in the README. Written again as C02.
- C03 — not repaired: line 2717 still reads "Milne, §19.a, p. 400". Written again as C03.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §3.6: `ker(Ad) = Z(G)`, `G` connected, finite type, characteristic 0 | `GLₙ`; `SL₂`; `𝔾_a ⋊ 𝔾_m` (weight 1); a torus; trivial group | `GLₙ`: scalars both sides. `SL₂`: `μ₂` both. `𝔾_a ⋊ 𝔾_m`: `Ad(a,t)(β,σ) = (tβ − aσ, σ)`, kernel 1, centre 1. Torus: `Ad` trivial, `Z = G` | holds | none |
| §3.6 route: `Z ⊆ ker(Ad)`; reduction to `k̄`; `Lie C_G(n) = Lie G`; dimension count | `n ∈ ker(Ad)(k̄)`; dual-number point `1 + εX` | `(1+εX)n(1+εX)⁻¹ = n` iff `Ad(n⁻¹)X = X` iff `Ad(n)X = X`; `dim C_G(n) = dim Lie C_G(n) = dim Lie G = dim G`; closed, full dimension in irreducible reduced `G` | each step uses Layer 2, §3.1, Cartier, the pinned centre; irreducibility is pinned, not in §3.5 | C04 |
| §3.6 Check 2: `O₂` over `ℂ`, connectedness needed | rotation `r_θ`, reflection `s` | `s r_θ s⁻¹ = r_(−θ)`, so `Ad(s) = −1` on `𝔰𝔬₂`; `Ad(r_θ) = 1`; `ker(Ad) = SO₂`, dimension 1; centre `{±1}`, dimension 0 | true; separates the hypothesis | none |
| §3.6 Check 3: `(a,t)(b,s) = (a + tᵖb, ts)` in characteristic `p` | conjugation by `(a,1)`; centrality of `(a,t)` | `(a,1)(b,s)(−a,1) = (b + a(1 − sᵖ), s)`; at `s = 1 + εσ`, `sᵖ = 1`: identity. Central iff `a(1 − sᵖ) = b(1 − tᵖ)` for all `b, s`: `t = 1`, `a = 0` | true; `ker(Ad) ⊇ 𝔾_a`, centre has one `k̄`-point; agrees with Milne's example after 10.34 (`dim Ker(Ad) = 1 > dim Z = 0`) | none |
| §3.6 Check 1: `GLₙ` | `g` commuting with every `E_ij` | `gE_ij = E_ij g` for all `i, j` forces `g` scalar; kernel `𝔾_m` | true | none |
| Consumer sentence (line 7047) | SurfaceGroupCharacterVarieties §6.3, Layer 6 Examples and Dependencies | §6.3: `R_u(Z⁰) ⊆ ker(Ad) = Z(G)` with `G` connected, characteristic 0; Examples: unipotent part in `ker(Ad)`; layers listed there: 1, 2, 3, 3A, 4, 5, 5P, 6, 7 | the sentence is true; both uses fall under §3.6's hypotheses | none |

The rows of the previous review for untouched statements stand as in that review, of `84083f4`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §3.6 (new) | no other roadmap | — | — | its *Needs:* names Layer 2, §§3.1 and 3.5 of this roadmap and four pinned Tau Ceti declarations; the consumer sentence names SurfaceGroupCharacterVarieties §6.3 and its Layer 6 Examples, both found |

- Addition as a supplier section: placed after §3.5 and before Layer 3's Examples, as a `###` heading with the next free id; no earlier text of the README cites a bare §3.6; no old line is changed; no source line, no record line, no gap; the consumer sentence stands at the end of Downstream consumers.
- Duplication: no theorem identifying the kernel of the adjoint comodule with `centerDefiningIdeal` at the pinned Tau Ceti (`Center/Lie.lean` has `Lie Z(G) = 𝔷(Lie G)` over `k̄` in characteristic 0, `Center/Tangent.lean` the tangent space of the centre; `Adjoint/Basic.lean` is adjoint semisimple groups). No other roadmap, on main or open, states it for algebraic groups; the Lie-group statement of LieGroups is about another object.
- Library declarations opened at the pinned Tau Ceti: `TauCeti.CommHopfAlgCat.centerDefiningIdeal` and `centerDefiningIdeal_le_iff` (`Center/Basic.lean`, any field, no finiteness), `baseChangeHopfIdeal_centerDefiningIdeal` (`Center/BaseChange.lean`, every field extension), `TauCeti.smoothCommHopfAlgProperty_of_charZero` (`Smooth/CharZero.lean`, finite type, `CharZero`), `TauCeti.geometricallyConnectedCommHopfAlgProperty.irreducibleSpace` (`Connected/Irreducible.lean`), and the two pseudo-reductive theorems of C01. The two contract headings §3.6 names exist and hold Cartier's theorem and the centre.
- Source locators: §3.6 cites no source. Milne §10.g (Proposition 10.33, printed p. 197) and the example at milne lines 8322–8342 were read for comparison; the README's Check 3 is the same group in other coordinates, in its own words.
- Seeded sample: only 3.6 falls in the changed passages (rows above); the other sampled sections are untouched and cite nothing the change alters. The README flags no locator as unverified.
- Overlap check: read GroupSchemesOverABase, ChevalleyGroups, RootSystems; nothing shared. No cited id is dropped by an open pull request and this one drops none; the two conflicting open pull requests are covered by the description's rule that the second to merge is rebased.
- Dependency check: `depcheck: 24 roadmaps, 106 edges, 0 problem(s)`, no UPWARD or CYCLE line. Automatic checks: all passed. `lake env lean` on `Suggested.lean`: 13 `sorry` warnings and nothing else, no `set_option`; the file is unchanged, so the one-tactic probe had no new declaration to try. Outside `TauCetiRoadmap/` the diff against `main` is empty.
- Description: "ReductiveGroups: 5 → 3. A new §3.6 at the end of Layer 3 states the kernel of the adjoint representation, for SurfaceGroupCharacterVarieties" agrees with the head (four headings added, none removed, no Lean declaration changed).

Source independence: changed passages only; 2 passages compared with 1 source (the route and the third Check of §3.6 against Milne §10.g and the example that follows 10.34), none shared beyond what the mathematics forces; largest share milne; contents not compared, since no layer is added, removed or reordered.

Research link: Layer 5 is the structure theory of unipotent and solvable groups and the unipotent radical (Milne 2017, Chapters 6, 14, 16, 19), on which the README's Borel, parabolic and Levi layers and its consumers in automorphic forms and the Langlands programme rest; from the README and the Milne text read.

## Not verifiable

- Kohls, Linear Multilinear Algebra 59 (2011), cited in 6.3: recorded as uncertified, no legal copy; cited by its locator, not opened.

## Source issues

- **Error** in milne at Remark 12.56, p. 249: the source says a group in characteristic p is linearly reductive iff its identity component is a torus and p does not divide the index; it should say of multiplicative type, or restrict to smooth groups (`μ_p`); affects nothing.
- **Misprint** in milne at Corollary 14.9, p. 282: the proof cites 14.9 itself for coconnectedness of the coordinate ring of a unipotent group; it should cite Theorem 14.5; affects nothing.

## For the human reviewers

- none
