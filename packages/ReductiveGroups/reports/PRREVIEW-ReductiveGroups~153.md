# Review of ReductiveGroups (pull request #4629 at 233ef48)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 86 changed lines since `66d1f26`. Checked: the division of Layer 5 into §§5.1–5.3, its three new *Needs:* paragraphs, the ten citations elsewhere now pointed at one of those sections (in 6.1–6.3, 6A.4, 7.1, 7.3 and 9D.9), the old → new mapping line, and the Milne locators of the moved text and of the sampled 6.1, 6.3 and 7.1. No finding: every repointed citation names the section that holds what it uses, the order 5.1 → 5.2 → 5.3 has no forward reference, and nothing of `main` is lost. Accepted, with three small corrections, all in untouched text and none blocking: the supplier contracts understate two pinned theorems and one sentence there is false at the pin; several targets of §§5.2, 5.3 and 9D.9 are already proved at the pinned Tau Ceti; and 6.1 puts one Milne locator under the wrong section. Nothing is left for a human to decide.

## C01 — Untouched text: the supplier contracts (lines 398–405) and §§5.2 and 9D.9 understate two pinned theorems, and one sentence there is false at the pin

This matters to an implementer: they would take two pinned theorems for algebraically-closed-field results, and treat as open a comparison the library already proves.

The README describes `TauCeti.pseudoReductiveCommHopfAlgProperty_iff_reductive` as "equality over an algebraically closed field". It describes `TauCeti.FiniteTypeCommHopfAlgCat.reductive_coinvariants_unipotentRadical` as reductivity of `G/R_u(G)` "over an algebraically closed field". This happens in the supplier contracts at lines 398–402, in §5.2 at lines 2506–2508 and in 9D.9 at line 5790. The contracts then add that the module "states that equality of the two notions over perfect fields is not proved there".

At the pinned Tau Ceti, both theorems take `[PerfectField k]`. You can see this in `PseudoReductive/Basic.lean`. The module docstring there lists "over a perfect field the two notions agree" and "over a perfect field, the quotient by the unipotent radical is reductive" among its main declarations.

The fix: write "over a perfect field" in those three places, and delete the sentence at lines 404–405.

## C02 — Untouched text: several targets of §§5.2, 5.3 and 9D.9 are proved at the pinned Tau Ceti and name no declaration

An implementer reading §§5.2–5.3 or 9D.9 would set out to prove these statements again. The pinned library proves the following (each opened at the pin):

- §5.2, line 2500, commutation of the `k`-unipotent radical with separable algebraic extensions (Milne 19.9). This is `TauCeti.FiniteTypeCommHopfAlgCat.baseChangeHopfIdeal_unipotentRadicalDefiningIdeal` in `Unipotent/Radical/Descent.lean`, for every finite-type group and `[Algebra.IsSeparable k K]`. With it come `unipotentRadicalBaseChangeIso` and `unipotentRadicalCoinvariantsBaseChangeIso` for the radical and the quotient. Over a perfect `k` with `K = k̄`, this is the comparison with the geometric radical.
- §5.2, line 2509, reductivity of `G/R_u(G)` over a perfect field. This is `TauCeti.FiniteTypeCommHopfAlgCat.reductive_coinvariants_unipotentRadical` (C01).
- §5.3, line 2528, the derived-series comparison over `k̄`. This is `CommHopfAlgCat.isSolvable_points_iff_exists_derivedSeriesDefiningIdeal_eq_augmentation` and `TauCeti.geometricallySolvablePointsCommHopfAlgProperty.iff_exists_derivedSeriesDefiningIdeal_eq_augmentation` in `Solvable/Derived/Series.lean`, for algebraically closed `k` and reduced finite-type `H`.
- §5.3, line 2537, "`G_u` commutes with extension of `k`" once `G/G_u` is a torus. This is `TauCeti.FiniteTypeCommHopfAlgCat.baseChangeHopfIdeal_unipotentRadicalDefiningIdeal_of_torus` in `Unipotent/Radical/Torus/Quotient.lean`: every field, smooth `G`, every extension.
- §5.3, line 2533, `G = G_u ⋊ T` over `k̄` for a torus of the dimension of `G/G_u`. This is `TauCeti.FiniteTypeCommHopfAlgCat.isIso_productMapOfNormal_unipotentRadical_of_torus` in `Unipotent/Radical/Torus/Complement.lean`. The conjugacy clause of 16.33(d) stays open: the pin has only its characteristic-zero vector-group step.
- 9D.9, lines 5793–5797, two statements:
  - Equality of the two notions over perfect fields: `TauCeti.pseudoReductiveCommHopfAlgProperty_iff_reductive`.
  - Preservation and reflection of pseudo-reductivity along separable algebraic extensions: `TauCeti.pseudoReductiveCommHopfAlgProperty.baseChange_iff` in `PseudoReductive/BaseChange.lean`. This also restates §5.2's separable base change.

These items are the roadmap's own record. The fix is to keep each statement and add an `*In Tau Ceti:*` line naming these declarations, saying "over `k̄`" where only that case is pinned. The routes can then shrink to what remains.

## C03 — Untouched text: 6.1 cites "Milne, §19.a, p. 400", but page 400 is in §19.b

A reader looking in §19.a (pp. 397–399, semisimple groups) does not find the passage. The cited content is on p. 400, under "Reductive algebraic groups": for reductive `G`, `R(G)` is the largest subtorus of `Z(G)`, its formation commutes with every extension, and the reference is to 17.62. That page belongs to §19.b, which begins on p. 399 (Milne's contents, milne line 274; section start, milne line 16369).

The fix: at line 2681, read "Milne, §19.b, p. 400".

## Previous findings

The previous AI review of this folder read pull request #2450, not this one. It had no finding. Its C01 and N01 concern §3A.8, which that pull request adds and this head does not contain, so neither applies here.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §5.1: converse of the character criterion (its *Needs:* now names the pinned Lie–Kolchin) | `B₂ ⊂ GL₂` over `ℚ̄`; `U₂`; `SL₂`; norm-one torus `T` over `ℝ` | `B₂`: diagonal characters `a`, `d` nontrivial. `U₂`: no character, unipotent. `SL₂`: no character, not solvable. `T`: `X*(T)^Gal = 0`, a torus | One-way implication and "geometric characters" off `k̄` confirmed | none |
| §5.1 *Needs:* covers the route | Faithful representation → triangular → trivial diagonal → `G ⊂ Uₙ` | Layer 1 embedding; pinned Lie–Kolchin (solvable points); 14.5 and 14.18 inside §5.1 | Complete. In the scheme reading of "solvable", the `k̄` comparison is pinned (C02) | none |
| §5.2: radical descent; only the inclusion for arbitrary extensions | `Res_(K/k) 𝔾_m` with `K/k` purely inseparable of degree `p`; `𝔾_a ⋊ 𝔾_m` | Res: dim `p`, `R_(u,k) = 1`, geometric `R_u` of dim `p − 1`: strict inclusion. `𝔾_a ⋊ 𝔾_m`: `R_u = 𝔾_a`, quotient `𝔾_m` reductive | Matches 19.9, 17.94(a) and pinned `unipotentRadicalDefiningIdeal_baseChange_le` | C02 |
| Order 5.1 → 5.2 → 5.3 | Each body against the three *Needs:* lines | 5.2: unipotence, quotients, base change, no solvable input. 5.3: 5.1, 5.2, Layers 1, 3, 4. Union = Layers 0, 1, 3, 4 | Acyclic, no forward reference | none |
| §5.3: `G = G_u ⋊ T` over `k̄`, conjugacy by `G_u(k̄)` (16.33(d), p. 336) | `B₂` over `ℚ̄`; `u = [[1,1],[0,1]]` | `dim B₂ = 3 = 1 + 2`. `u·diag(a,d)·u⁻¹ = [[a, d−a],[0,d]]`, a second maximal torus conjugate by `U₂(k̄)` | Matches the source | none |
| §5.3: perfect field needed (16.33(a)–(c), pp. 335–336) | Imperfect `k`, `G = Res_(K/k) 𝔾_m` | Smooth, connected, commutative. `R_(u,k) = 1`, so `G/G_u = G` has dim `p` > rank 1: not a torus | Hypothesis stated | none |
| §5.3: derived series against geometric points, "for smooth `G`" | `B₂` over `ℚ̄`; Frobenius kernel `(SL₂)₁`, `p > 2` | `B₂`: `D = U₂`, `D² = 1` on scheme and points. `(SL₂)₁(k̄) = 1` is solvable, but `D((SL₂)₁) = (SL₂)₁` since `[𝔰𝔩₂,𝔰𝔩₂] = 𝔰𝔩₂` | Smoothness needed, stated; `k̄` case pinned | C02 |
| 6.1: "as §5.2 does for `R_u`" | `GL₂` | `R(GL₂) = 𝔾_m`, `GL₂/𝔾_m = PGL₂` semisimple. §5.2's coinvariant base change to `k̄` is the analogue for `R_u` | Citation resolves to the right section | none |
| 6.1 locators (sampled) | Milne 6.44/6.46, 17.62, 19.1–19.2, 19.5, 19.10, 19.13, §19.a | Pages 135; 372–373; 397–398; 398; 400; 400. §19.a covers pp. 397–399, while p. 400 lies in §19.b | One section label wrong | C03 |
| 6.3 Nagata (sampled; *Needs:* → §5.1) | `μ_p`; `𝔾_m`; `SL₂` in characteristic `p` | `μ_p` linearly reductive (12.54), not a torus: 12.56's printed form fails, the smooth form holds. `SL₂`: `⟨x^p, y^p⟩ ⊂ R_p` uncomplemented | Hypotheses right; 12.54 p. 248, 12.56 p. 249 | none |
| 7.1: two maximal tori of a Borel conjugate by §5.3 (sampled) | `GL₂`, `B₂`, `T`, `uTu⁻¹` | As in the 16.33(d) row; 17.10 at p. 354, 1.39 at p. 18, 16.33 starting p. 335 | Citation and locators resolve | none |
| 6A.4 and 7.3: §5.2's radical | `𝔾_a ⋊ 𝔾_m` in characteristic 0; parabolic `B₂ ⊂ GL₂` | `U = 𝔾_a`, `Q = 𝔾_m`, Levi `𝔾_m`. `R_u(B₂) = U₂`, Levi the diagonal torus. Characteristic 0 is perfect, so §5.2's descent applies | Resolves | none |
| 9D.9: §5.2's radical comparison | Perfect `k`; `Res_(K/k) 𝔾_m` over imperfect `k` | Perfect: the `k`-radical base-changes to the geometric one, so pseudo-reductive iff reductive. Imperfect: pseudo-reductive, not reductive | Resolves; the target is pinned | C01, C02 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §§5.1–5.3, 6.1–6.3, 6A.4, 7.1, 7.3, 9D.9 (changed lines) | no other roadmap | — | — | The changed *Needs:* lines and citations name only this roadmap's sections and pinned Tau Ceti declarations |

- Source locators checked against the text: 30 in Milne, *Algebraic Groups* (2017), the `milne` extraction, all at the pages the README gives, with one section label wrong (C03). Covered: 6.42, 6.44–6.46; 14.3, 14.5, 14.7–14.9, 14.12, 14.18, 14.21; 16.30, 16.33(a)–(d); 17.10, 17.62, 17.94(a); 19.1, 19.2, 19.5, 19.9–19.11, 19.13; 1.39, 12.54 with its footnote, and 12.56. Conrad, *Reductive Group Schemes*, Theorem 3.3.4, p. 98, also checked.
- Seeded sample: §5.3, 6.1, 6.3 and 7.1 fall in changed or affected passages (rows above). The other eleven targets (1.1, 3.1, 3.2, 3.5, 4.1–4.3, 7.2, 7.4, 8.1, 8.2) are untouched and cite nothing the change alters. The README flags no locator as unverified.
- Library declarations opened at the pinned Tau Ceti (`f98bd9c`): 17. Among them: the two Lie–Kolchin theorems (`Solvable/LieKolchin.lean`, solvable rational points, reduced, connected, `k` closed); `torus_coinvariants_unipotentRadical`; `unipotentRadicalDefiningIdeal_baseChange_le`; and the declarations of C01–C02. Four names were confirmed with `#check`.
- Record: against the README at the merge base, no layer, heading or item is removed or retitled. Layer 5's three bullets stand verbatim as §§5.1, 5.3 and 5.2, and the old → new list maps them. Consumers in this pull request now cite §5.1 (AutomorphicFormsOnReductiveGroups, SurfaceGroupCharacterVarieties §6.3) and §5.3 (SurfaceGroupCharacterVarieties §6.4 for `B = B_u ⋊ T`); each names what that section holds.
- Overlap check: read GroupSchemesOverABase, ChevalleyGroups, FlagVarieties and RootSystems. Nothing shared that the change touches: ChevalleyGroups §3.2 is the split `U(k)` of a Chevalley group, and FlagVarieties consumes Lie–Kolchin. No id this README cites is dropped by an open pull request, and this one drops none. Pull request #2450 conflicts textually with this one in this README; the description's merge-order paragraph states that whichever merges second is rebased.
- Dependency check: `depcheck: 35 roadmaps, 153 edges, 0 problem(s)`, with no UPWARD or CYCLE line. Outside the pull request's own folders the diff against `main` is empty, and it changes 87 READMEs as the description says.
- Automatic checks: all passed at this head. `lake env lean` on `Suggested.lean`: 13 `sorry` warnings and nothing else, with no `set_option` and no sorried data. The file is unchanged by this pull request, so it adds or restates no declaration and the one-tactic probe had nothing to try.
- Description: the ReductiveGroups line ("5 → 3") and the general sentences (cut at existing statements, blocks moved after their inputs, only *Needs:* paragraphs and single-section citations rewritten) agree with the diff. The added old → new line is record text the description need not name.

Source independence: changed passages only. 12 passages compared with 1 source: the three *Needs:* paragraphs, the moved §5.3 against 16.30 and 16.33, §5.1 against 14.3–14.21, and §5.2 against 6.42, 14.8, 19.9, 19.11 and 17.94(a). None is shared beyond the wording the mathematics forces. Largest share milne, 113 Milne citations against 36 Conrad. Contents not compared, since no layer is added, removed or reordered; the new in-layer order (unipotent, radical, solvable) departs from Milne's chapters 14, 19, 16.

Research link: Layers 5–7 are the structure theory of solvable and unipotent groups and Borel subgroups (Milne 2017, Chapters 14–17), which the README's downstream consumers (Langlands programme, p-adic representation theory) build on. SurfaceGroupCharacterVarieties §6.4 uses §5.3 for Bate–Martin–Röhrle 2005 complete reducibility. Rests on the README and that roadmap's text.

## Not verifiable

- Kohls, Linear Multilinear Algebra 59 (2011), pp. 271–278 (6.3): settled as uncertified in the manifest, no legal copy; not opened, cited by its locator.

## Source issues

- **Error** in milne at Remark 12.56, p. 249: the source says an algebraic group in characteristic p is linearly reductive iff its identity component is a torus and p does not divide the index; it should say of multiplicative type (`μ_p` is linearly reductive, not a torus), or restrict to group varieties; affects nothing.
- **Misprint** in milne at Corollary 14.9, p. 282: the proof cites 14.9 itself for coconnectedness of the coordinate ring of a unipotent group; it should cite Theorem 14.5; affects nothing.

## For the human reviewers

- none
