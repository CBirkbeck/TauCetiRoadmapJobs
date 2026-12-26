# Review of GeometricSatakeAndFusion (pull request #9115 at a2a5ef8)
**Verdict:** needs changes

**Summary.** A review of the change against `main`: 8 changed lines since `f810aee`. The four changed lines of the README were checked: the two new *Needs:* items of §§1.10 and 4.17, the two sentences of prose that go with them, the two cited sections of NearbyCyclesAndCentralSheaves and their own needs, the sources behind them, the fingerprint record and the pull request's text. The cited sections exist and state what is used, and no section-level cycle arises, but the two new *Needs:* items make this roadmap a consumer of a roadmap that itself consumes some thirty of this roadmap's sections, so the two roadmaps now supply each other (one finding, P2). There are two small corrections and one format note, none blocking, two of them on text the pull request did not write; one licence question for the human reviewers is carried over.

## R01 (P2) — The new *Needs:* items of §§1.10 and 4.17 make GeometricSatakeAndFusion and NearbyCyclesAndCentralSheaves suppliers of each other

On `main` no supplier of this roadmap cites it back; after this change one does. §1.10 (line 1148) now needs NearbyCyclesAndCentralSheaves §1.2 and §4.17 (line 2066) needs its §2.5, while NearbyCyclesAndCentralSheaves has 19 *Needs:* lines that cite GeometricSatakeAndFusion (among them §§0.2–0.3, 0.5, 0.8, 0.10, 0.28, 0.30–0.32, 0.37, 0.39, 1.3, 1.6–1.10, 2.1, 2.4–2.5, 2.7, 3.1, 3.4, 3.7, 4.11, 4.14, 4.16). Its §2.5 in particular needs "GeometricSatakeAndFusion §§1.7–1.10, 2.7", so §4.17 here rests on a section there that rests on §1.10 here, which rests on §1.2 there. No single section needs itself (the section check passes), but the two roadmaps have no order of supply: the new roadmap must come after this one, and these two lines then cite a later roadmap.

Both edges can be removed without losing anything the sections state.

- §1.10. NearbyCyclesAndCentralSheaves §1.2 (the constant sheaf on `S × Spd O_C` is the pushforward of its restriction to the generic fibre) needs nothing from this roadmap: its *Needs:* line is R1, VStackSheavesAndLisseCategories §VS0.3 and DiamondEtaleCohomology §§C0.18, C2.4, C6.7. So the lemma can move down: state it in this roadmap as a new section at the end of Layer GS1 (or in VStackSheavesAndLisseCategories, on whose §VS0.3 it rests), and let both §1.10 and NearbyCyclesAndCentralSheaves §§1.3–1.4, 2.5 cite it there. Alternatively drop the item from the *Needs:* line and keep the parenthesis as a pointer in the prose: §1.10 as it is on `main` rests on FS Corollary VI.6.7, whose proof uses only that locally constant sheaves with perfect fibres on `Spd O_C`, `Spd C` and `Spd k` are perfect Λ-modules.
- §4.17. The section still says "Construct the bounded nearby-cycle comparison on these models, its constant-term compatibility and its support calculation", so it constructs what it uses from its other needs, as on `main`. Take "NearbyCyclesAndCentralSheaves §2.5" out of the *Needs:* line and word the new sentence as a pointer to the general parahoric statement (it is a consumer note, which belongs in prose outside *Needs:*). If instead §4.17 is meant to rest on §2.5, the nearby-cycle part of §4.17 has to be stated in the later roadmap, which is a larger change than this pull request needs.

## C01 — Another open pull request rewrites the same *Needs:* line of §1.10, and neither says which merges first

Pull request #4629 (which divides the remaining large layers into sections) changes the *Needs:* line of §1.10 as well, and its head conflicts with this one in `TauCetiRoadmap/GeometricSatakeAndFusion/README.md`. The description of this pull request does not mention it. Since this pull request changes four lines of the file, it is the natural one to rebase: a sentence in the description saying so would settle the order.

## C02 — Untouched text: README, Layer GS0, the two Dependencies paragraphs omit AdicCoefficientsAndComparisons, which sections of the layer cite

The Dependencies paragraphs of the two GS0 blocks (lines 426 and 960) do not name AdicCoefficientsAndComparisons, although *Needs:* lines of the first block cite it three times. It is so on `main` and this change does not affect it; a separate pull request could append the cited sections to both paragraphs.

## N01 — Untouched text: README §1.3, line 1007, the shriek of `R(q⁻)^!` stands outside its code span

The second formula for the constant term reads `R(p⁻)_*R(q⁻)` followed by a bare "!", so the exceptional pullback displays as an ordinary one. It is so on `main`.

## Previous findings

- The previous review of this folder read another pull request (#4629 at `ff00df2`) and was an acceptance with no finding; nothing to repair here.
- Its C01 (GS0 Dependencies): not repaired, untouched text: C02 above. Its N02 (line 1007): not repaired, untouched text: N01 above. Its N01 concerned lines that only the other pull request rewrote; it does not apply to this head.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| §1.10, new item NearbyCyclesAndCentralSheaves §1.2 | `S` a point, `M=N=Λ`; base `Ĕ` instead of `C` | `Hom` on `Spd O_C` = `RΓ(Spd O_C,Rj_*Λ)` = `RΓ(Spd C,Λ)` = `Λ` in degree 0; over `Ĕ`, `H¹(I_E,F_ℓ)` has dimension 1 | §1.2 gives full faithfulness of restriction to `Spd C`; fails over `Ĕ`, as its Check says | none |
| §1.10 statement, FS Corollary VI.6.7 | FS p. 214 (FS line 8198); trivial `G` | FS: both restrictions from `Spd O_C` are equivalences on `D^ULA`; trivial `G`: all three are `Perf(Λ)` | Supported; statement unchanged | none |
| §4.17 new sentence, NearbyCyclesAndCentralSheaves §2.5 | Items (2), (3) of §2.5; split torus, weight 1 | §2.5(2): `j^*` equivalence on bounded ULA, inverse `Rj_*`; (3): `Ψ` commutes with convolution, `CT(Ψ(A))_w = Σ CT(A)_λ`; torus: one λ over `w=1`, value Λ, none over 0 | Sentence describes §2.5 correctly; agrees with third Check of §4.17 | none |
| §2.5 against its source | AGLR Propositions 6.12, 6.13, Corollary 6.14 (AGLR lines 1958, 1983, 1991) | 6.12: equivalence along `Hk_{G,C} → Hk_{G,O_C}`; 6.13: nearby cycles and constant terms; 6.14: restriction of `Ψ` | Source carries (2) and (3) | none |
| Hypotheses of §2.5 cover §4.17 | `E/ℚ_p` finite, connected parahoric model, any μ | §2.5: `E` of either characteristic, any parahoric of connected reductive `G`, quasi-split over `Ĕ` (automatic) | Covered | none |
| Section-level cycle through the new edges | 4.17 → NCCS 2.5 → {GSF 1.7–1.10, 2.7; NCCS 1.2–1.4, 1.6, 2.3–2.4} → GSF GS0/GS1 sections; 1.10 → NCCS 1.2 → no GSF section | Only §4.18 needs §4.17; nothing in the closure cites 4.17 or 4.18 | Acyclic by section; cyclic by roadmap | R01 |
| Roadmap-level direction | Back-citations of each of the 23 roadmaps on this README's *Needs:* lines | 22 roadmaps: 0 *Needs:* lines citing this roadmap; NearbyCyclesAndCentralSheaves: 19 | Mutual supply, new with this change | R01 |
| Headlines (integral Satake equivalence, Zhu's Witt equivalence, trace comparison) | Module docstring, unchanged | Each named not statable with its missing carriers; the file declares nothing | As on `main` | none |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §1.10 | NearbyCyclesAndCentralSheaves §1.2 | yes, in this pull request ("The constant sheaf extends to itself") | yes: `pr^*M ≅ Rj_*j^*pr^*M` on `S × Spd O_C` | new item; R01 |
| §1.10 | AdicCoefficientsAndComparisons L1, `char-p-scheme-diamond-and-comparison-functor` | yes | yes: the v-sheaf of a characteristic-`p` scheme | unchanged from `main` |
| §1.10 | AdicCoefficientsAndComparisons L3, `rf-shriek-comparison-27-4` | yes ("Proper support in characteristic `p`") | yes | unchanged |
| §1.10 | AdicCoefficientsAndComparisons L3, `full-faithfulness-27-2` | yes | yes | unchanged |
| §1.10 | AdicCoefficientsAndComparisons L3, `commutation-and-adjoints-27-1-27-3` | yes | yes: tensor and pullback compatibility | unchanged |
| §1.10 | EtaleDualityAndPerverseSheaves §2.2 | yes ("Exact functors and recollement") | yes | unchanged |
| §4.17 | NearbyCyclesAndCentralSheaves §2.5 | yes, in this pull request ("Hecke sheaves extend over the special point") | yes: extension, convolution, constant terms, for every parahoric | new item; R01 |
| §4.17 | VStackSheavesAndLisseCategories VS1 | yes (Layer VS1) | yes: ULA calculus | unchanged; whole layer cited |
| §4.17 | DiamondSixOperations §§S2–S5 | yes (Layers S2–S5) | yes | unchanged |
| §4.17 | ReductiveGroupsPartII RG2.4 | yes (§§RG2.4.1–RG2.4.5 at this head) | yes: Iwahori–Weyl group, admissible sets | unchanged; the supplier gains 45 lines in this pull request, none removed |
| §4.17 | SchemeAndStackFoundations §§4.7–4.8, 4.14 | yes | yes: formal completion, Hilbert and Quot schemes | unchanged |

- Change read: 4 README lines (§1.10 route and *Needs:*; §4.17 prose and *Needs:*). No heading, layer, item or Lean declaration removed, added or retitled; `metadata.toml` has `core = true`.
- Source locators read: FS Corollary VI.6.7 with its proof (printed pp. 214–215); AGLR Propositions 6.7, 6.12, 6.13, Corollary 6.14, Theorem 6.16 (statements). None of the seeded sample targets lies in the changed or affected text.
- Dependency check: `depcheck: 160 roadmaps, 849 edges, 0 problem(s)`; no UPWARD or CYCLE line (the new roadmap is not in the merge order yet, so the check does not see the mutual edge of R01). Section check: `sections: 0 finding(s) against f810aee44b56 (CYCLE, UNRESOLVED and HELD block)`. The worker's automatic checks all passed.
- Elaboration of `TauCetiRoadmap/GeometricSatakeAndFusion/Suggested.lean`: no message; the file is unchanged and declares nothing, so there is no candidate for the `#check` comparison or the one-tactic probe.
- Fingerprints: units 1.10 and 4.17 are recorded `editorial`; read on `main` and at this head, each gains a route pointer or a sentence of ownership and one *Needs:* item, with hypotheses, conclusions and API bullets unchanged. `editorial` is right.
- The pull request's text: "Other roadmaps now cite this one: GeometricSatakeAndFusion and its Part II for nearby cycles and centrality" and "Six roadmaps change" agree with the head; nothing outside the six folders and the record file is changed.
- Overlaps: #4629 conflicts in this README (C01); #6810 merges cleanly; no id cited here is dropped or defined only by an open revision; this pull request drops no id of this roadmap.
- Filed text: none found.

Overlap check: read HeckeStacksAndLocalShtukas, GeometricSatakeAndFusionPartII, SheafTheoreticSmithTheory, and NearbyCyclesAndCentralSheaves in this pull request; with the last, the nearby-cycle functor on bounded ULA objects of parahoric Hecke stacks is shared: owner NearbyCyclesAndCentralSheaves §2.5 for the general functor, this roadmap §4.17 for the integral local models, their special fibres and supports, as the new sentence says.

Source independence: changed passages only. 2 passages compared with 2 sources (the route of §1.10 with FS VI.6.7 and its proof; the new sentence of §4.17 with AGLR 6.12–6.14): none shared beyond standard terms. Largest share FS, 78 of 147 locators (as counted in the earlier review; the change adds no locator). The diff adds, removes and reorders no layer, so the contents were not compared.

Research link: the headlines are the Fargues–Scholze geometric Satake equivalence over the Fargues–Fontaine curve (FS, 2021, Ch. VI) and Zhu's Witt-vector Satake equivalence (Zhu, 2014), with Bhatt–Scholze projectivity (BS, 2015) in GS0; IgusaVarietiesAndTorsionConcentration consumes them. Rests on the README summary and FS Ch. VI.

Scope: mainstream mathematics — headlines stated in Fargues–Scholze, Astérisque 466 (SMF, 2026), Zhu, Ann. of Math. 185 (2017), 403–492, and Bhatt–Scholze, Invent. Math. 209 (2017), 329–423; venues checked on the SMF sample, Project Euclid and the Stacks project bibliography. No cited author matches the pull request's author. The lowest rung (lattices, Demazure filtrations) is in Tau Ceti.

## Filed text

Filed text: none found.

## Not verifiable

- The proof of NearbyCyclesAndCentralSheaves §1.2 and its locator FS Theorem IV.5.3 were not checked here: the section is reviewed with its own folder. Only its statement and its *Needs:* line were read.

## Source issues

- none

## For the human reviewers

- Licence (carried over, untouched by this change): the README's link for GL (References, Source GL) points to `rastrel.github.io/Lourenco/tubengbhd.pdf`; that host has not been confirmed as an author's page.
