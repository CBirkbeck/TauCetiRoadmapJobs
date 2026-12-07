# Review of ReductiveGroupsPartII (pull request #4172 at 1218a13)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 504 changed lines since `f141f54`. Accepted with no finding: the moved items reach RG2.3.8, RG2.3.9 and RG2.4.5 word for word, nothing of the merge base is lost, every new section citation resolves, and the forward edge RG2.2.4 → RG2.3.8 that the description asks about closes no cycle among sections (the layers RG2.2 and RG2.3 still need each other, as both Dependencies paragraphs say). There are six small corrections and two format notes, none blocking; the main one is that the moved Kottwitz-surjectivity item lists a positive-level input that none of its sources uses. Nothing is left for a human to decide.

## C01 — The *Needs* line of *kottwitz-rational-surjectivity* names the positive-level lifting endpoint, which none of its cited proofs uses, and omits the Cartan decomposition, which one of them does use

As written, an implementer reads that surjectivity of the Kottwitz map on rational points has to wait for the presentation of positive-depth intersections. That need is also what carried the item out of RG2.4.2. None of the cited proofs works at level `n ≥ 1`:

- van Hoften's proof of Lem. 3.4.2 (p. 41) uses Kottwitz 7.7, Haines–Rapoport Lem. 17, and Lang's lemma for the smooth connected kernel of a z-extension of parahoric models.
- Kisin's (1.2.3) (p. 13) rests on CKV Cor. 2.5.12, and his (1.2.4) uses the Cartan decomposition.
- Richarz Lem. 1.3 and Rem. 1.5 (arXiv pp. 2–3) use Haines–Rapoport Prop. 3 and Lem. 17.

In RG2.4.5, line 6319, replace *frobenius-fixed-coset-lifting* with the inputs these proofs use: RG2.3.7 *lang-theorem* and *smooth-model-reduction*, RG2.3.3 *parahoric-kottwitz-characterization*, and RG2.4.4 *cartan-decomposition*. The item still belongs in RG2.4.5, now because of the Cartan input.

## C02 — The new paragraph on stabilizer models of Weil restrictions uses the Weil restriction of integral models but does not list it

The paragraph "Stabilizer models of Weil restrictions" (RG2.3.8, line 4983) asserts that the model for `H` is `Res_{O_{K'}/O_K}` of the model for `G'`. Its *Needs* line (line 4988) lists only *weil-restriction-building*, *bruhat-tits-group-scheme* and *extension-principle*. `Res 𝒳'` along a finite free `O → O'`, its generic fibre and its smoothness are RG2.0a *integral-weil-restriction*. Add that item to the line.

## C03 — RG2.3.9 does not say over which field its two statements hold

In RG2.1.5 this paragraph sat directly after *kottwitz-homomorphism-torus*, whose field `L` (henselian, with separably closed residue field) was its context. In RG2.3.9 (line 5028) the sentence names `κ_T`, `𝒯` and `𝒯°` with no field, while RG2.1.5 also defines `κ_T` on `T(E)` for a local field `E`. The cited Haines–Rapoport Lemma 5 (p. 3) and the Kisin–Zhou locator are over `L`. Begin the paragraph "For `L` and `T` as in RG2.1 *kottwitz-homomorphism-torus*, …".

## C04 — In *double-coset-cardinalities* the locator list now reads as the source of the pointer to RG2.4.5

After the split (lines 5560–5570), the parenthesis ([He 2018] Lem. 4.5, 4.6 and the proof of Thm 5.3; [Richarz] Prop. 1.11 and Rem. 1.13) follows "the counts at positive level `n` are RG2.4.5's". The ordinary count is left with a "First," that has no second, and `I_n` is introduced but no longer used. The ordinary count is supported by Richarz Prop. 1.11 (arXiv p. 4), Rem. 1.13 (i) (p. 5) and the first equality in He's proof of Thm 5.3 (p. 16); Lem. 4.5–4.6 belong to RG2.4.5, which already cites them. You could put the Richarz locators and the Thm 5.3 locator after the ordinary count, drop "First,", and let the pointer sentence stand alone.

## C05 — The description's "no cycle remains among the stated needs" does not hold for this roadmap

Two places in this README still read as a cycle between sections:

- RG2.2.1's *bruhat-tits-fixed-point-theorem* needs RG2.2.3's *building-field-extension-embedding* "for (4)" (line 2634), and that item needs *building* of RG2.2.1. Both needs are real.
- RG2.2.3's *finite-group-fixed-points-reductive* keeps the forward pointer "The model clause is *finite-group-fixed-points-model* of RG2.3.3" inside its *Needs (building action)* paragraph (line 2880), while RG2.3.3 needs RG2.2.3. This is the kind of pointer the description says it turned into prose.

Either qualify the sentence ("… except ReductiveGroupsPartII RG2.2.1 ↔ RG2.2.3 through clause (4) of the fixed-point theorem"), or settle both places as the description settles the others. For example, move clause (4) to RG2.2.3 after the extension embedding, and move the model-clause pointer out of the *Needs* paragraph.

## C06 — #3027 also revises this roadmap, its head conflicts with this one, and the description states no order

#3027 adds RG2.3.5a and restates four signatures of `Suggested.lean`. Its head conflicts with this one in six READMEs, ReductiveGroups and EndoscopicTransferAndUnitaryTraceComparison among them. In EndoscopicTransferAndUnitaryTraceComparison, #3027's head still cites §RG2.4.2 for *kottwitz-rational-surjectivity* (its lines 386 and 5494), while this head repoints those citations to §RG2.4.5 (lines 385 and 5475). One sentence in the description would settle the order. For example: this pull request is rebased on #3027 after it merges, because its reorderings are mechanical and must take #3027's new sections into account.

## N01 — The overview of Layer RG2.4 names the surjectivity of the Kottwitz map on rational points twice

Line 5150 lists it among the results before RG2.4.5, and line 5158 assigns it to RG2.4.5. Drop the first mention.

## N02 — Untouched text: `TauCetiRoadmap/ReductiveGroupsPartII/Suggested.lean`, `lang_surjective`, `lang_proAlgebraic_surjective`, `modularCharacter_eq_adjointModulus`, `modularCharacter_eq_one`

These use `[Fintype F]` with `Fintype.card` where the convention is `[Finite F]` with `Nat.card`, and a `letI` for the Borel σ-algebra in the signature. The open revision #3027 already makes both changes, so nothing is asked of this pull request.

## Previous findings

- The previous review read #3027 at `e47c8ec` and raised no finding. Its one remark, N01 (the proposed name `SmoothModel.generalLinear_isReductive` in code font), lies in RG2.3.5a, which #3027 adds and this head does not contain. It does not apply here.

## Verified sound

| Statement | Instances tried | Values computed (roadmap / independent) | Result | Change |
|---|---|---|---|---|
| RG2.3.8 *tame-descent-of-building*, main equality | `SL_2`, `ℚ_3(√3)/ℚ_3` (e = 2, p = 3); `K̃ = K`; `ℚ_2(i)/ℚ_2` | 4-regular trees; each `B(K)` edge becomes two, `Γ = ℤ/2` fixes exactly the image; `Γ = 1` trivial; `e = p = 2` excluded by `p ∤ e` | agrees | none |
| RG2.3.8 torus-apartment clause | norm-one torus of `ℚ_3(√3)` in `SL_2` | `A(T,K̃)` a line; σ acts on `X_*(T) = ℤ` by −1: a reflection with one fixed point, which lies in `B(SL_2,ℚ_3)` | agrees | none |
| RG2.3.8 *twisted-levi-subgroup* and Checks | `ℚ_3(i)^× ⊂ GL_2`; `ℚ_2(i)^×`; `𝔽₂((t))(√t)` | diagonal over `ℚ_3(i)`, anisotropic mod centre, no `ℚ_3`-Levi; splitting field contains `ℚ_2(i)`, e even; `G_m × G_a`, not reductive | agrees | none |
| RG2.3.8 stabilizer models of Weil restrictions | `G' = G_m`, `ℚ_3(√3)/ℚ_3` | `B(H,ℚ_3) ≅ ℝ`; stabilizer `O_{K'}^×` equals the `O_K`-points of `Res_{O_{K'}/O_K} G_m` | agrees | C02 |
| RG2.3.9 `torus_ker_connected`, `torus_ft_iff` | `L = ℚ̆_3`: `G_m`; norm-one torus of `L(√3)` | `G_m`: `ℤ`, no torsion, `𝒯(O_L) = 𝒯°(O_L) = O_L^×`; norm-one: `ℤ/2`, `ker κ_T` of index 2 in bounded `T(L)` | agrees | C03 |
| *positive-depth-intersection-presentation*, `intersection_GL2_shifted` | `GL_2`, x = (0, −1/2), n = 1, g = diag(π,1) | `Ĭ_1` off-diagonals `πO`, `π²O`; conjugation swaps them; J has both in `π²O`; mod π³: 2+2+1+1 = 6; mod π⁴: 3+3+2+2 = 10 | agrees | none |
| `intersection_split_torus` | `G_m`, n = 1, i = 3 | `(1+πO)/(1+π³O)` has 2 coordinates, `𝔸^{i−n}` | agrees | none |
| *frobenius-fixed-coset-lifting* | `G_m`; constant `ℤ/2` over `𝔽_2` | `G_m`: both sides one point; `ℤ/2`: Lang map trivial, `H¹ = ℤ/2`, so pro-p alone does not lift | agrees with He Lem. 4.5 | none |
| *kottwitz-rational-surjectivity* | `G_m/ℚ_p`; `PGL_2/ℚ_p` | κ(p) = 1, onto `ℤ`, `ℚ_p^×/ℤ_p^× = ℤ`; `PGL_2`: ord det mod 2, diag(p,1) ↦ 1, quotient `ℤ/2` | agrees | C01 |
| Positive-level double-coset counts | `SL_2`, n = 1, w = s; `G_m` | `I_1/(I_1 ∩ ṡI_1ṡ⁻¹) ≅ πO/π²O`: q = q^{ℓ(s)}; `G_m`: 1 = q⁰, `[I:I_n]` cosets | agrees with He Lem. 4.6 | none |
| *double-coset-cardinalities*, ordinary count | split `SL_2`; unramified `SU_3` | `#(IṡI/I) = q`; σ-orbit {s1,s2}: ℓ̆ = 3 ≠ 1; singleton {s0}: ℓ̆ = 1 | agrees with Richarz 1.11 | C04 |
| Description: no cycle remains | RG2.2.1 and RG2.2.3 | fixed-point theorem (4) → *building-field-extension-embedding* (RG2.2.3) → *building* (RG2.2.1) | a cycle remains | C05 |
| Forward edge RG2.2.4 → RG2.3.8 | closure of RG2.3.8's needs | RG2.0.x, RG2.0a.x, RG2.1.1–RG2.1.5, RG2.2.1–RG2.2.3, RG2.3.1–RG2.3.3; RG2.2.4 absent | no section cycle | none |
| *Full fixers versus connected parahorics* (sampled; *Needs* prefix changed) | `RG2.2.2 *stabilizers-and-fixers*` | slug defined in RG2.2.2 | resolves | none |

- Source locators checked against the text: 21. Prasad §4.5, p. 27 (line 1298) and Thm 3.17, p. 23 (line 1124). Bruhat–Tits II 5.1.1, pp. 145–146 (line 5350) and 5.1.25, p. 155 (line 5758). Kisin–Pappas §1.2.14, arXiv pp. 13–14 (line 602), §1.2.22, p. 15 (line 692), and (1.3.8), p. 19 (line 863). Kisin–Pappas–Zhou §2.1.2 with (2.1.3), p. 11 (line 483). Fintzen Def. 3.3, p. 9 (line 355) and Rem. 3.9, p. 11 (line 430). He 2018 Lem. 4.5 and 4.6, pp. 13–14 (lines 551–599) and the proof of Thm 5.3, p. 16 (line 691). Richarz Lem. 1.3, Rem. 1.5, Prop. 1.11 and Rem. 1.13 (lines 66, 98, 184, 220). van Hoften Lem. 3.4.2, pp. 40–41 (line 1733). Kisin (1.2.3)–(1.2.4), p. 13 (line 563). Haines–Rapoport Lemma 5, p. 3 (line 97).
- The record: no layer, heading, item, slug or Check of `f141f54` is missing. The change adds three headings and two unnamed items, and the moved items are word-identical apart from section prefixes, framing sentences and the `galoisPoints` Checks, which moved to *building-extension-fixed-containment*. The pinned Tau Ceti has no `TameDescent`, `TwistedLevi` or `KottwitzMap` declaration, so no moved item is a completed record item.
- Dependency check: `depcheck: 51 roadmaps, 250 edges, 0 problem(s)`, with no UPWARD or CYCLE line. On the internal section graph, every new `RG2.x.y *slug*` prefix resolves; the only cycles are those of C05.
- Cross-roadmap citations resolved: ReductiveGroups §9B.9 at this head, whose "Diagram automorphisms" bullet supports the new citation in *unramified-combinatorial-comparison*; EndoscopicTransferAndUnitaryTraceComparison lines 385 and 5475, which now cite §RG2.4.5. No roadmap on main or at the 45 listed open heads cites a moved item under its old section. JetSchemesAndArcSpaces's RG2.3.7 *finite-level-jet-realizations* and LanglandsParameterStacks's RG2.2.3 *finite-group-fixed-points-reductive* stay where they are cited.
- Automatic checks: the only hits are four signature-style hits in untouched lines of `Suggested.lean` (N02), which the open revision #3027 already changes. None was set aside.
- Elaboration of `TauCetiRoadmap/ReductiveGroupsPartII/Suggested.lean` with `lake env lean`: 11 `sorry` warnings and nothing else. `#check @name` on all 18 declarations: `Suggested.lean` is unchanged since the merge base, and no section binder is lost. No one-tactic probe was run, since no declaration was added or changed. The downstream-use check was not run because this review is incremental.

Overlap check: read AdelicAlgebraicGroups (main and open), HeckeStacksAndLocalShtukasPartII and ReductiveGroupsPartIII (main), and searched every roadmap at this head and at the 45 open heads for tame descent of buildings and twisted Levi subgroups. Nothing is shared: the change adds no object, and the moved objects have no second owner. The endoscopy roadmaps' "twisted Levi subset" is a different object.

Source independence: changed passages only. 8 passages (tame descent, twisted Levis, stabilizer models, RG2.3.9, the ordinary count, the positive-level counts, fixed-coset lifting at positive level, Kottwitz surjectivity) compared with 10 sources (Prasad, Bruhat–Tits II, Kisin–Pappas, Kisin–Pappas–Zhou, Fintzen, Haines–Rapoport, He 2018, Richarz, van Hoften, Kisin). The longest shared run is 8 words of a formula-level statement (He 2018 line 695). Largest share in the added lines: Bruhat–Tits II, 5 of 30 source citations. Contents not compared, since the change adds, removes and reorders no layer.

Research link: RG2.3.8 is tamely ramified descent of buildings (Prasad 2020, §4.5), which Kisin–Pappas (2018, §1.2.14, (1.3.8)) use for integral models of Shimura varieties with parahoric level. RG2.4.5's positive-level counts are He's (2018, Lem. 4.5–4.6, Thm 5.3) for the Newton decomposition of Hecke algebras; twisted Levis feed Fintzen's (2021) tame types. README and sources read.

## Not verifiable

- [Tits] 2.6.1, p. 47 (Corvallis 1979), cited in *tame-descent-of-building* and in the pointer in *building-field-extension-embedding*: earlier reviews found no legal copy, and I looked nowhere else.
- The printed pages of the published versions of Kisin–Pappas (pp. 135–136, 138, 142), Richarz (pp. 119–124) and He 2018 (published Lemma 15): only the arXiv versions were read, and their pages agree with the README's arXiv pages.

## Source issues

- **Gap** in He 2018 at Lemma 4.5, proof, printed page 13 (arXiv v3): the source lifts a σ-fixed coset of `Ĭ_n/(Ĭ_n ∩ gĬ_ng⁻¹)` to `I_n` only because the intersection is pro-p; it should invoke Lang's theorem for the connected pro-algebraic group whose points the intersection is; affects the proof.

## For the human reviewers

- none
