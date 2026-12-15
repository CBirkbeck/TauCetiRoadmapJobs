# Review of ReductiveGroups (pull request #4629 at cd24a3c)

**Verdict:** accepted

**Summary.** An incremental re-review of the 80 lines changed since `58b76c7`: the new 3A.8 (the quotient of a smooth affine group by the scheme-theoretic stabilizer of a vector is the orbit, a quasi-affine scheme), added at the end of Layer 3A for AdmissiblePairsAndPadicHodgeStructures, and the repairs of the four small corrections of the previous review. The statement of 3A.8, its route and its four Checks were recomputed and hold, every pinned declaration the changed lines name exists with the hypotheses the text gives it, and the consumer's use falls under 3A.8's hypotheses. No finding. Accepted, with one small correction (another open pull request adds a different 3A.8) and one format note carried from the previous review, neither blocking. Nothing is left for a human to decide.

## C01 — Another open pull request adds a different unit under the id 3A.8

The open pull request that adds QuasicoherentSheavesOnPrestacks also appends a 3A.8 to Layer 3A of this README, "Homogeneous spaces of affine groups as orbits in projective space" (`G/H` for every closed subgroup of an affine group of finite type over any field, as the orbit of a line in `ℙ(V)`), and the two heads conflict in `TauCetiRoadmap/ReductiveGroups/README.md`. The two units state different theorems, so neither replaces the other; the second to merge renumbers its addition and its citations. For this pull request those are the citations of ReductiveGroups §3A.8 in AdmissiblePairsAndPadicHodgeStructures (§5.2's text and *Needs:* paragraph, the Dependencies of its layer, Scope and ownership and the supplier contract), the sentence of Layer 3A's Dependencies and the consumer sentence under Downstream consumers.

## N01 — Layer 3's Dependencies do not list what §3.6 uses

The paragraph (after the Examples of Layer 3) enumerates the pinned inputs of the layer but not Cartier's theorem, the pinned centre and its base change, or the pinned irreducibility of a geometrically connected group, which §3.6 uses; a sentence at its end naming them would keep the list complete.

## Previous findings

The previous review, of `58b76c7`, had no finding. Its four small corrections and its format note:

- C01 — repaired: the supplier contracts, §5.2 and 9D.9 read "equality over a perfect field" and "over a perfect field the same quotient is reductive"; the sentence "is not proved there" is gone, and the contract names the Weil-restriction module that proves both statements on `Res_(K/k) 𝔾_m`.
- C02 — repaired: §§5.2, 5.3 and 9D.9 carry *In Tau Ceti:* lines naming the declarations, each with the hypotheses it has at the pin; §5.3's line says the conjugacy clause of Milne 16.33(d) is not among them.
- C03 — repaired: 6.1 reads "Milne, §19.b, p. 400".
- C04 — repaired: §3.6 reads "hence geometrically connected (§3.5) and irreducible (`TauCeti.geometricallyConnectedCommHopfAlgProperty.irreducibleSpace`)", and its *Needs:* paragraph lists the declaration.
- N01 — not repaired: Layer 3's Dependencies are unchanged. Written again as N01.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 3A.8: `G` smooth affine of finite type over a field, `H = Stab(v)` scheme-theoretic; `G/H ≅ O_v`, quasi-affine in `V` | `SL₂` on `k²` at `e₁`; `𝔾_m` on `𝔸¹` by `tᵖ` (char `p`) and by `t`; `G` trivial; `v = 0`; consumer's `G × 𝔾_m`, `(g,z)·v = zρ(g)v` | `SL₂`: `H = {[[1,b],[0,1]]}`, orbit `k² ∖ 0`, dim `3 − 1 = 2`. `tᵖ`: `H = μ_p`, `𝔾_m/μ_p ≅ 𝔾_m`. Trivial `G`, `v = 0`: `H = G`, orbit a point. Consumer: stabilizer `{(h, χ(h)⁻¹)}` | holds; agrees with Milne, Proposition 7.17 (smooth `G`, immersion `G/G_o → X`) | none |
| 3A.8 route: descent from `k̄` | `G` smooth so `G_k̄` reduced; `μ_v` over `k̄`; `(g,h) ↦ (g,gh)` | pinned case needs `IsAlgClosed`, finite type, reduced: all hold for `G_k̄`; torsor under flat finitely presented `H_k̄` is fppf; `G × H → G ×_(O_v) G` bijective on `A`-points since `gv = g′v` iff `g⁻¹g′ ∈ H(A)` | each step sound; orbit lies in the chart `V` by the pinned range theorem, so locally closed in affine `V` | none |
| 3A.8 Check 1: `SL₂`, `e₁` | `g e₁ = e₁` | first column `(1,0)`, `det = 1` gives `d = 1`; `O(k² ∖ 0) = k[x,y]`, so not affine | true; separates quasi-affine from affine | none |
| 3A.8 Check 2: Borel `B ⊂ SL₂` | `SL₂/B = ℙ¹` | proper, connected, dimension 1: every map to an affine scheme is constant, so not quasi-affine | true; a line stabilizer that is no vector stabilizer | none |
| 3A.8 Check 3: `t·x = tᵖx` at `x = 1` | `A`-points with `tᵖ = 1` | stabilizer `μ_p`, nonreduced; `t ↦ tᵖ` has degree `p`, not an isomorphism; `k[t,t⁻¹]^(μ_p) = k[tᵖ,t⁻ᵖ]` | true; separates the scheme stabilizer from the set-theoretic one | none |
| 3A.8 Check 4: scaling at `x = 1` | `t·1 = 1` | `t = 1`; orbit `𝔾_m = Spec k[t,t⁻¹]`, affine | true | none |
| §5.2, 9D.9 and contracts: equality and reductive quotient over a perfect field | signatures at the pin | both theorems carry `[PerfectField k]`; `baseChangeHopfIdeal_unipotentRadicalDefiningIdeal` and `baseChange_iff` carry `[Algebra.IsSeparable k K]`; over perfect `k`, `k̄/k` is separable | README text equals the pinned hypotheses | none |
| §5.3 *In Tau Ceti:* line | five signatures at the pin | derived series: `IsAlgClosed`, finite type, reduced; `G_u ⋊ T`: torus `J` with a `finrank` inequality of Lie algebras; perfect-field pair: smooth, geometrically connected, solvable geometric points; `_of_torus`: smooth, any field, any extension | each parenthesis matches its declaration | none |
| 9D.9: `Res_(K/k) 𝔾_m` | `K = k`; `K/k` purely inseparable of degree `p` | pinned: pseudo-reductive for `FiniteDimensional k K`; not reductive for `IsPurelyInseparable` with `1 < finrank`; `K = k` gives `𝔾_m`, excluded by `1 < 1` false | true as written | none |
| §3.6 route, last step | `G` smooth connected over `k̄` | connected ⇒ geometrically connected (§3.5) ⇒ irreducible spectrum (pinned, finite type, any field) | pointer now resolves | none |

The rows of the previous review for untouched statements stand as in that review, of `58b76c7`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 3A.8 (new) | SchemeAndStackFoundations §§1.13–1.15 | yes, on main | yes | 1.13 group actions, 1.14 stabilizers, 1.15 fppf torsors for a flat, locally finitely presented group; the same citation as §3.3 |
| Layer 3A Dependencies (added sentence) | SchemeAndStackFoundations §§1.13–1.15 | yes, on main | yes | names only what 3A.8 needs |

- Addition as a supplier section: 3A.8 follows 3A.7 and precedes Layer 3A's Examples, as a bold label like 3A.1–3A.7, with the next free id; no old line is changed; it carries no source line, no record line and no gap, and its statement is derived in its route from 3A.1, 3A.2, §3.3 and two pinned declarations. The consumer sentence stands at the end of Downstream consumers and is true: AdmissiblePairsAndPadicHodgeStructures cites §3.6 in its §1.1 and §3A.8 in its §5.2, over `ℚ_p`, where every affine group of finite type is smooth.
- Duplication: the pinned Tau Ceti has the statement only over an algebraically closed field for reduced `G` (`Representation/Orbit/Basic.lean`); no roadmap on main states the quasi-affine quotient by a vector stabilizer; the 3A.8 of the open QuasicoherentSheavesOnPrestacks pull request is the projective statement for line stabilizers (C01).
- Library declarations opened at the pinned Tau Ceti, 18: the two pseudo-reductive theorems (`PseudoReductive/Basic.lean`), `baseChange_iff` (`PseudoReductive/BaseChange.lean`), `baseChangeHopfIdeal_unipotentRadicalDefiningIdeal` and `unipotentRadicalBaseChangeIso` (`Unipotent/Radical/Descent.lean`), `unipotentRadicalDefiningIdeal_baseChange_le` (`Unipotent/Radical/BaseChange.lean`), the derived-series theorem (`Solvable/Derived/Series.lean`), the torus complement and quotient theorems (`Unipotent/Radical/Torus/`), the two perfect-field theorems (`Solvable/UnipotentRadical/`), the two Weil-restriction theorems (`MultiplicativeGroup/WeilRestriction/PseudoReductive.lean`), `Comodule.stabilizerHopfIdeal` (`Representation/VectorStabilizer.lean`), the two orbit declarations (`Representation/Orbit/Basic.lean`), `irreducibleSpace` (`Connected/Irreducible.lean`) and Cartier's theorem (`Smooth/CharZero.lean`).
- Source locators: one changed, 6.1's "Milne, §19.b, p. 400"; §19.b opens at milne line 16369, before p. 400. Milne, Proposition 7.17 (milne line 6096) read for comparison with 3A.8.
- Seeded sample: 3.6, 5.2 and 5.3 fall in the changed passages (rows above); the other sampled sections are untouched. The README flags no locator as unverified.
- Overlap check: read GroupSchemesOverABase, ChevalleyGroups, RootSystems; nothing shared. No cited id is dropped by an open pull request and this one drops none.
- Dependency check: `depcheck: 27 roadmaps, 120 edges, 0 problem(s)`, no UPWARD or CYCLE line. Automatic checks: all passed. `lake env lean` on `Suggested.lean`: 13 `sorry` warnings and nothing else, no `set_option`; the file is unchanged since `58b76c7`, so there was no new declaration for the one-tactic probe. Outside `TauCetiRoadmap/` the diff against `main` is empty.
- Description: its ReductiveGroups entry names §3.6, 3A.8 and its consumer, the *In Tau Ceti:* lines of §§5.2, 5.3 and 9D.9, the perfect-field corrections, the Weil-restriction module, the irreducibility pointer and §19.b; it agrees with the head.

Source independence: changed passages only; 3 passages compared with 1 source (the statement and route of 3A.8 against Milne, Proposition 7.17 and its proof; 6.1's sentence against Milne §19.b), none shared beyond what the mathematics forces; largest share milne; contents not compared, since no layer is added, removed or reordered.

Research link: Layer 5 is the structure theory of unipotent and solvable groups and the unipotent radical (Milne 2017, Chapters 6, 14, 16, 19), on which the README's Borel, parabolic and Levi layers and its consumers in automorphic forms and the Langlands programme rest; from the README and the Milne text read.

## Not verifiable

- Kohls, Linear Multilinear Algebra 59 (2011), cited in 6.3: recorded as uncertified, no legal copy; cited by its locator, not opened.

Automatic checks set aside as false positives: a run of the checks on this folder alone reports the pull request's other roadmap folders as changes outside the folder; they are the pull request's own, each with its own review.

## Source issues

- **Error** in milne at Remark 12.56, p. 249: the source says a group in characteristic p is linearly reductive iff its identity component is a torus and p does not divide the index; it should say of multiplicative type, or restrict to smooth groups (`μ_p`); affects nothing.
- **Misprint** in milne at Corollary 14.9, p. 282: the proof cites 14.9 itself for coconnectedness of the coordinate ring of a unipotent group; it should cite Theorem 14.5; affects nothing.

## For the human reviewers

- none
