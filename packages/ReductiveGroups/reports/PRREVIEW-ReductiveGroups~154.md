# Review of ReductiveGroups (pull request #4629 at 84083f4)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 86 changed lines since `66d1f26`. Checked: the division of Layer 5 into §§5.1–5.3, its three *Needs:* paragraphs, the ten citations elsewhere that now name one of those sections (in 6.1–6.3, 6A.4, 7.1, 7.3 and 9D.9), the old → new mapping line, the Milne locators of the moved text and of the sampled 6.1, 6.3 and 7.1, and the pinned Tau Ceti declarations the sections name. No finding: each repointed citation names the section that holds what it uses, the order 5.1 → 5.2 → 5.3 has no forward reference, and nothing of `main` is lost. Accepted, with three small corrections, all in untouched text and none blocking. Nothing is left for a human to decide.

## C01 — Untouched text: the supplier contracts (lines 398–405), §5.2 and 9D.9 understate two pinned theorems, and one sentence of the contracts is false at the pin

An implementer would take two pinned theorems for results over an algebraically closed field only, and would treat as open a comparison the library already proves.

The supplier contracts describe `TauCeti.pseudoReductiveCommHopfAlgProperty_iff_reductive` as "equality over an algebraically closed field" and `TauCeti.FiniteTypeCommHopfAlgCat.reductive_coinvariants_unipotentRadical` as reductivity of the quotient "over an algebraically closed field" (lines 398–402); §5.2 (lines 2506–2508) and 9D.9 (line 5790) say the same. The contracts add that the module "states that equality of the two notions over perfect fields is not proved there". At the pinned Tau Ceti both theorems carry `[PerfectField k]` (`PseudoReductive/Basic.lean`), and that module's docstring lists the perfect-field equality and the perfect-field reductivity of the quotient among what it proves.

The smallest change: write "over a perfect field" in those three places and delete the sentence at lines 404–405.

## C02 — Untouched text: several targets of §§5.2, 5.3 and 9D.9 are proved at the pinned Tau Ceti and name no declaration

An implementer reading these sections would set out to prove statements the pinned library has. Each was opened at the pin:

- §5.2, the `k`-unipotent radical commutes with separable algebraic extensions (Milne 19.9): `TauCeti.FiniteTypeCommHopfAlgCat.baseChangeHopfIdeal_unipotentRadicalDefiningIdeal` (`Unipotent/Radical/Descent.lean`), for every finite-type group under `[Algebra.IsSeparable k K]`; over a perfect `k` with `K = k̄` this is the comparison with the geometric radical.
- §5.2, reductivity of `G/R_u(G)` over a perfect field: `TauCeti.FiniteTypeCommHopfAlgCat.reductive_coinvariants_unipotentRadical` (C01).
- §5.3, the derived-series comparison, over `k̄` for reduced finite-type groups: `TauCeti.geometricallySolvablePointsCommHopfAlgProperty.iff_exists_derivedSeriesDefiningIdeal_eq_augmentation` (`Solvable/Derived/Series.lean`).
- §5.3, "`G_u` commutes with extension of `k`" once `G/G_u` is a torus: `TauCeti.FiniteTypeCommHopfAlgCat.baseChangeHopfIdeal_unipotentRadicalDefiningIdeal_of_torus` (`Unipotent/Radical/Torus/Quotient.lean`), for smooth `G` over any field and every extension.
- §5.3, `G = G_u ⋊ T` over `k̄` for a torus at least as large as `G/G_u`: `TauCeti.FiniteTypeCommHopfAlgCat.isIso_productMapOfNormal_unipotentRadical_of_torus` (`Unipotent/Radical/Torus/Complement.lean`). The conjugacy clause of Milne 16.33(d) is not among these.
- 9D.9, equality of the two notions over perfect fields and invariance of pseudo-reductivity under separable algebraic extensions: `TauCeti.pseudoReductiveCommHopfAlgProperty_iff_reductive` and `TauCeti.pseudoReductiveCommHopfAlgProperty.baseChange_iff` (`PseudoReductive/BaseChange.lean`).

These items are the roadmap's own record, so each statement stays; the change is an `*In Tau Ceti:*` line naming these declarations (with "over `k̄`" where only that case is pinned), after which the routes can shrink to what remains.

## C03 — Untouched text: 6.1 cites "Milne, §19.a, p. 400", but page 400 lies in §19.b

A reader who looks in §19.a (semisimple groups, pp. 397–399) does not find the passage. What 6.1 uses, that for reductive `G` the radical is the largest subtorus of the centre and its formation commutes with every extension, with the reference to 17.62, stands on p. 400 under "Reductive algebraic groups", inside §19.b, which opens on p. 399 (milne line 16369; the passage at milne lines 16391–16397).

The smallest change, at line 2681: "Milne, §19.b, p. 400".

## Previous findings

The previous AI review of this folder read this pull request at an earlier head; the folder's text has not changed since. It had no finding. Its three small corrections, all in untouched text, stand unrepaired and are C01–C03 above, checked again at this head.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §5.1: character criterion and its converse; *Needs:* now names the pinned Lie–Kolchin | `B₂ ⊂ GL₂` over `ℚ̄`; `U₂`; `SL₂`; `μ_p` | `B₂`: characters `a`, `d` nontrivial, not unipotent. `U₂`: none, unipotent. `SL₂`: none, not solvable. `μ_p(k̄) = 1` but character `t ≠ 1` | One-way implication; converse needs solvable; route = embedding + pinned triangular form + 14.18 | none |
| §5.1 locators | Milne 6.45, 14.3, 14.5, 14.7, 14.9, 14.12, 14.18, 14.21 | printed pp. 135, 280, 281, 282, 282, 283, 284, 284 (marker − 12); 14.12 assumes smooth; 14.9 every extension | all match | none |
| §5.2: radical descent; inclusion only for arbitrary extensions | `Res_(K/k) 𝔾_m`, `K/k` purely inseparable of degree `p`; `𝔾_a ⋊ 𝔾_m` | Res: dim `p`, `k`-radical 1, geometric radical dim `p − 1`, strict inclusion. `𝔾_a ⋊ 𝔾_m`: radical `𝔾_a`, quotient `𝔾_m` | matches 19.9 (separable algebraic, p. 399), 17.94(a) and 19.11 (perfect, pp. 382, 400), 6.42/14.8 | C01, C02 |
| Order 5.1 → 5.2 → 5.3 | each body against the three *Needs:* lines | 5.1: Layers 0, 1, 3, 4, pinned Lie–Kolchin. 5.2: 5.1, Layers 0, 3, no solvable input. 5.3: 5.1, 5.2, Layers 1, 3, 4 | acyclic; no forward reference; union equals the layer's Dependencies | none |
| §5.3: `G = G_u ⋊ T` over `k̄`, conjugacy by `G_u(k̄)` (16.33(d), p. 336) | `B₂` over `ℚ̄`, `u = [[1,1],[0,1]]` | `3 = 1 + 2`; `u·diag(a,d)·u⁻¹ = [[a, d−a],[0,d]]`, a second maximal torus conjugate by `U₂` | matches the source | C02 |
| §5.3: perfect field for `G/G_u` a torus (16.33(a)–(c), pp. 335–336) | imperfect `k`, `G = Res_(K/k) 𝔾_m` | smooth connected commutative, `k`-radical 1, so `G/G_u = G` has dim `p` > rank 1: no torus | hypothesis stated, as in the source | none |
| §5.3: derived series against geometric points, "for smooth `G`" | `B₂`; Frobenius kernel of `SL₂`, `p > 2` | `B₂`: `D = U₂`, `D² = 1` both ways. Kernel: points trivial, hence solvable; `[𝔰𝔩₂,𝔰𝔩₂] = 𝔰𝔩₂`, so the series does not terminate | smoothness needed and stated | C02 |
| 6.1: "as §5.2 does for `R_u`"; *Needs:* §5.2's radicals (sampled) | `GL₂` | `R(GL₂) = 𝔾_m`, quotient `PGL₂` semisimple; §5.2's base change of coinvariants is the analogue | resolves; Milne 19.1–19.2 pp. 397–398, 19.5 p. 398, 19.10/19.13 p. 400, 17.62 p. 372; Conrad 3.3.4 p. 98 | C03 |
| 6.2 and 6.3: *Needs:* §5.1's unipotent groups (sampled) | `𝔾_a`; `μ_p`; `SL₂` in characteristic `p` | `𝔾_a`: `k + kt` not split. `μ_p` linearly reductive, no torus: the smooth hypothesis of 6.3 is needed. Milne 12.54 p. 248, 12.56 p. 249 | §5.1 holds what is used | none |
| 7.1: maximal tori of a Borel conjugate by §5.3 (sampled) | `B₂`, `T`, `uTu⁻¹` | as in the 16.33(d) row; Milne 17.10 p. 354; 16.30 p. 334 | resolves | none |
| 6A.4, 7.3 (sampled): §5.2's radical | `𝔾_a ⋊ 𝔾_m` in characteristic 0; `B₂ ⊂ GL₂` | `U = 𝔾_a`, Levi `𝔾_m`; `R_u(B₂) = U₂`, Levi the diagonal torus | resolves | none |
| 9D.9: §5.2's radical comparison | perfect `k`; `Res_(K/k) 𝔾_m` | perfect: `k`-radical base-changes to the geometric one; imperfect: pseudo-reductive, not reductive | resolves; target pinned | C01, C02 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §§5.1–5.3, 6.1–6.3, 6A.4, 7.1, 7.3, 9D.9 (changed lines) | no other roadmap | — | — | the changed *Needs:* lines and citations name only this roadmap's sections and pinned Tau Ceti declarations |

- Source locators checked against the text: 25 in Milne, *Algebraic Groups* (2017), each at the printed page the README gives (page marker minus 12, read from the running heads), one section label wrong (C03); Conrad, Theorem 3.3.4, p. 98.
- Seeded sample: 5.1, 5.3, 6.1, 6.2, 6.3, 7.1 and 7.3 fall in changed or affected passages (rows above); 3.2, 3.3, 3.4, 4.1, 4.2, 7.2, 7.4 and 8.1 are untouched and cite nothing the change alters. The README flags no locator as unverified.
- Library declarations opened at the pinned Tau Ceti: 12, in `PseudoReductive/Basic.lean`, `PseudoReductive/BaseChange.lean`, `Unipotent/Radical/Descent.lean`, `Unipotent/Radical/BaseChange.lean`, `Unipotent/Radical/Torus/Quotient.lean`, `Unipotent/Radical/Torus/Complement.lean`, `Solvable/Derived/Series.lean`, `Solvable/UnipotentRadical/Basic.lean` and `Solvable/LieKolchin.lean` (Lie–Kolchin: reduced, connected, solvable rational points, `k` closed).
- Record: against the README at the merge base no heading is removed or retitled and three are added; the text of Layer 5 outside its *Needs:* lines is word for word the same; the old → new list maps the three bullets to §§5.1, 5.3, 5.2. Layer citations of Layer 5 from other roadmaps still resolve; the consumers changed in this pull request cite §5.1 for the central series and §5.3 for `B = B_u ⋊ T`, which those sections hold.
- Overlap check: read GroupSchemesOverABase, ChevalleyGroups, RootSystems, FlagVarieties, CohomologyOfGroupSchemesAndCurrentAlgebras; nothing shared (ChevalleyGroups §3.2 is the unipotent radical of the Borel of a Chevalley group; FlagVarieties and CohomologyOfGroupSchemesAndCurrentAlgebras consume Layer 5). No cited id is dropped by an open pull request and this one drops none; the conflict with the open pull request that adds QuasicoherentSheavesOnPrestacks is covered by the description's rule that the second to merge is rebased.
- Dependency check: `depcheck: 29 roadmaps, 128 edges, 0 problem(s)`, no UPWARD or CYCLE line. Outside `TauCetiRoadmap/` the diff against `main` is empty; 87 READMEs change, as the description says.
- Automatic checks: all passed. `lake env lean` on `Suggested.lean`: 13 `sorry` warnings and nothing else; no `set_option`; the file is unchanged by the pull request, so the one-tactic probe had no new declaration to try.
- Description: the line "ReductiveGroups: 5 → 3" and the general sentences (cut at existing statements, text moved and only *Needs:* paragraphs rewritten, single-section citations repointed, the rest left as layer citations) agree with the diff.

Source independence: changed passages only; 6 passages compared with 1 source (the three *Needs:* paragraphs, and the moved §§5.1, 5.2, 5.3 against Milne 14.3–14.21, 19.9–19.11 and 16.30–16.33), none shared beyond what the mathematics forces; largest share milne, 113 citing lines against 36 for Conrad; contents not compared, since no layer is added, removed or reordered.

Research link: Layer 5 is the structure theory of unipotent and solvable groups and the unipotent radical (Milne 2017, Chapters 6, 14, 16, 19), on which the README's Borel, parabolic and Levi layers and its consumers in automorphic forms and the Langlands programme rest; from the README and the Milne text read.

## Not verifiable

- Kohls, Linear Multilinear Algebra 59 (2011), cited in 6.3: recorded as uncertified, no legal copy; cited by its locator, not opened.

## Source issues

- **Error** in milne at Remark 12.56, p. 249: the source says a group in characteristic p is linearly reductive iff its identity component is a torus and p does not divide the index; it should say of multiplicative type, or restrict to smooth groups (`μ_p`); affects nothing.
- **Misprint** in milne at Corollary 14.9, p. 282: the proof cites 14.9 itself for coconnectedness of the coordinate ring of a unipotent group; it should cite Theorem 14.5; affects nothing.

## For the human reviewers

- none
