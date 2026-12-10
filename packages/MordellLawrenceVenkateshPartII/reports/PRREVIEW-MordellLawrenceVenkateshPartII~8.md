# Review of MordellLawrenceVenkateshPartII (pull request #5059 at 55cb48f)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 18 changed lines since `b1afaa5`. The change turns the declared supplier gap for the characteristic-zero criterion (a closed subgroup of a group with reductive identity component is G-completely reducible exactly when its identity component is reductive) into a citation of LanglandsParameterStacks §2.16, which this pull request adds; that section was read at this head against what §2.3 uses, the criterion was checked against LS, Lemma 5.37, p. 56, and recomputed on connected, disconnected and characteristic-p examples, and the dependency check, the elaboration and the pull request's text were checked. There is no finding. There are two small corrections, neither blocking: the changed citation keeps a line number of a text extraction, and so do about fifty locators in untouched text. Nothing is left for a human to decide.

## Previous findings

- The previous review read this same head and raised no finding. Its two small corrections are not repaired (the folder is unchanged) and are C01 and C02 below.

## C01 — The changed citation of LS, Lemma 5.37 still carries a line number of a text extraction, which a reader holding the paper cannot resolve

It stands twice in text this change rewrites: in §2.3, line 777, "(LS, Lemma 5.37, p. 56, LS lines 2574–2577; LanglandsParameterStacks §2.16)", and in the new contract bullet for LanglandsParameterStacks §2.16, lines 3419–3420. The lemma number and the printed page already locate the statement (Lemma 5.37 is on p. 56 of arXiv:2004.09046v5). Would drop ", LS lines 2574–2577" in both places; LanglandsParameterStacks §2.16 cites the lemma without it.

## C02 — Untouched text: README, throughout — about fifty further locators cite a line of a text extraction

Most stand beside a theorem number and a printed page, where the line number can simply go. One is the only locator of its step: in §5.8, line 1810, "(LS line 3572)" locates the tensor isomorphism of the two `D_cris` fibre functors; §2.11, line 1121, gives the same step as LS, proof of Lemma 8.10, p. 78, which would replace it. For a separate pull request.

## Verified sound

| Statement | Instances tried | Roadmap side | Supplier or independent side | Result |
|---|---|---|---|---|
| §2.3 and contract bullet: char 0, `G°` reductive, `H` G-cr ⟺ `H°` reductive; connected `G` | `GL₂`: Borel `B`, `N(T)`, torus `T`; closure of `⟨U⟩ ⊂ SL₂` | `B° = B`, `R_u ≠ 1`; `N(T)° = T`; `T`; `𝔾_a` | `B ⊂ B`, no Levi (torus) holds it: not cr; `N(T)` irreducible on `k²`: cr; `T` cr; `U → 1` under `diag(t,t⁻¹)`: not cr | holds both ways |
| Same, disconnected `G` | `O₂/ℂ`: `⟨s⟩`, `SO₂`, `O₂`; finite `G` | `H° = 1`, `SO₂`, `SO₂`; `H° = 1` | `λ(t)sλ(t)⁻¹ = λ(t)²s`, no limit: `P_λ = L_λ = SO₂`, only parabolic holding `s` is `O₂`: all cr; finite `G`: only cocharacter trivial, all cr | holds |
| Characteristic zero needed | `{[[1,a],[0,1]] : a ∈ 𝔽_p} ⊂ SL₂`, char `p` | `H° = 1`, reductive | lies in Borel, in no torus: not cr | iff fails in char `p`; §2.3, the bullet and §2.16 all say char 0 |
| Field of testing (§2.3 "over `k` after extension to `k̄`"; §2.16 "after extension to an algebraic closure") | order-4 rotation `w ∈ GL₂(ℚ)` | `⟨w⟩` finite, `H° = 1` | over `ℚ̄` diagonalizable, in a torus: cr; `H°` reductive is insensitive to base change | the two texts test the same thing |
| §2.3 consequence: G-cr ⇒ linearly reductive ⇒ faithful composite semisimple | `O₂ ⊂ GL₂`; `B ⊂ GL₂` | `O₂`: `H° = SO₂` reductive; `B`: not cr, no claim | `k²` irreducible for `O₂`; `ke₁` has no `B`-stable complement | holds; ReductiveGroups Layer 6 states the linear-reductivity criterion |
| Contract bullet against LanglandsParameterStacks §2.16 at this head | clause by clause | `G` over char-0 field, `G°` reductive, closed `H`, all R-parabolics of §2.3 | §2.16: affine `G`, `G⁰` reductive, component group finite étale, R-parabolics of cocharacters of `G⁰`, iff `H⁰` reductive | agree |
| LS, Lemma 5.37, p. 56 (the changed locator) | running head of p. 56; standing hypotheses of §5.8, p. 55; Definition 5.36 | char 0, `G⁰` reductive, cr iff identity component reductive | LS lines 2530–2531, 2563–2565, 2573–2577: same statement, printed page 56 | verified |
| `integralHypersurfaces_not_zariskiDense` (headline, unchanged) | elaborated type against §9.3 | `∃ n₀ ∀ n ≥ n₀ ∃ D₀ ∀ d ≥ D₀ ∀ S ∃ G ≠ 0` homogeneous, vanishing on good-reduction forms | file unchanged since the merge base; one `sorry` warning | holds |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §2.3 (*Needs:*, criterion sentence) | LanglandsParameterStacks §2.16 | yes, at this head (Layer 2, after §2.15; `main` ends at §2.15, so section and citation merge together) | yes: the iff in characteristic zero for `G⁰` reductive, all R-parabolics tested | rests on LS, Lemma 5.37, and says so |
| §2.3 (*Needs:*) | LanglandsParameterStacks §§2.3–2.4 | yes, on `main` | yes: R-parabolics, R-Levis, complete reducibility, closed tuples, Levi semisimplification | unchanged by the diff |
| §2.3 (*Needs:*) | ArithmeticGaloisRepresentations §1.11, *Complete reducibility and closed tuples* | yes, on `main` | yes: connected-group notions | unchanged by the diff |
| §2.3 (*Needs:*, criterion sentence) | ReductiveGroups Layers 3A, 6, 6A, 7, 7b | yes, on `main` | Layer 6: char-0 linearly reductive iff identity component reductive (Milne, Cor. 22.43) | unchanged by the diff |
| Layer 2 Dependencies | LanglandsParameterStacks §§2.3–2.4, 2.16 | yes | as above | — |
| Scope bullet; ReductiveGroups contract sentence; new contract bullet | LanglandsParameterStacks §2.16 | yes | yes | bullet says "Consumed in §2.3", which is the only section using the criterion |

- Changed passages reviewed: the criterion sentence and *Needs:* line of §2.3, the Layer 2 Dependencies, the scope bullet on ArithmeticGaloisRepresentations and LanglandsParameterStacks, the closing sentence of the ReductiveGroups contract, the new LanglandsParameterStacks §2.16 contract bullet. Merge-base README against head: 11 layers, none removed, retitled or added; no heading, item or Lean declaration removed. The gap slug for this criterion no longer occurs in the README.
- Seeded sample: none of its targets (§§0.2, 1.6, 1.9, 2.7, 4.5, 5.4, 5.9, 5.11, 7.5–7.7, 10.4, 10.5, 10.9, 10.10) lies in changed text; §§4.5, 5.4 and 7.5 reach §2.3 only through its semisimplification statements, which the diff does not alter, and none uses the criterion sentence itself (searched the README for it: only §2.3 and §2.9's route, which cites §2.3).
- Source locators checked against the text: 2 (LS, Lemma 5.37, p. 56; LS, Definition 5.36, p. 55), plus LS, proof of Lemma 8.10, for C02.
- Cross-roadmap citations resolved: 5 (table above). ArithmeticGaloisRepresentations §1.17 on `main` states only the "only if" direction for connected `G` over an algebraically closed field, so the full criterion has one owner, LanglandsParameterStacks §2.16.
- Dependency check: `depcheck: 34 roadmaps, 180 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line. LanglandsParameterStacks is on `main`.
- Elaboration: `lake env lean` on `TauCetiRoadmap/MordellLawrenceVenkateshPartII/Suggested.lean`: one warning, `sorry` at line 94. Elaborated types of the 4 declarations compared with the README; nothing changed.
- Automatic checks: all passed on this head. Nine other declared gaps are inherited from `main` and untouched by this change (the description's batch does not address them); the same repair applies to each in a later change: state it in the supplier as a new section and cite it.
- Pull request text: for this folder the description says LanglandsParameterStacks 2.16 closes this roadmap's contract, that every cited roadmap is on `main`, and that no Lean file changes: all true at this head. Its sentence that 2.16 "cites ArithmeticGaloisRepresentations §1.17" is not true of this head (its *Needs:* line reads "2.3; 2.4; ReductiveGroups layer 6") but is true of the pull request's later commit to LanglandsParameterStacks, so no change is asked. Other open pull request changing this roadmap (the earlier gap-closing batch): a trial merge of the two heads conflicts only in AnticyclotomicLocalUnits, not in this README, and the description states the order.

Overlap check: read SheafConvolutionOnAbelianVarieties, MordellLawrenceVenkatesh, GaloisSectionsPadicPeriodMaps; nothing shared (none states complete reducibility). The characteristic-zero criterion is owned by LanglandsParameterStacks §2.16; ArithmeticGaloisRepresentations §1.17 owns the connected "only if" case in every characteristic.

Source independence: changed passages only: 3 passages (the §2.3 sentence, the scope sentence, the contract bullet) compared with 1 source (LS, Lemma 5.37, p. 56), none shared beyond the forced statement of the criterion; largest share LS (the change adds no locator; shares not recounted); contents not compared: the change adds, removes and reorders no layer.

Research link: Layers 0–6 and 10 carry the method and main theorems of Lawrence–Sawin (2025), Shafarevich finiteness for hypersurfaces in abelian varieties; Layers 7–9 extend Lawrence–Venkatesh (2020). The changed criterion is LS, Lemma 5.37, used for semisimplification in disconnected groups. Rests on the README's overview and references and on the LS text read.

## Not verifiable

- Serre (connected case) and Bate–Martin–Röhrle (2005), named as attributions in the new contract bullet: not opened, no text recorded for them; the statement was checked against LS, Lemma 5.37, and by computation.
- Public formalisations outside the pinned libraries matching the `Suggested.lean` declarations: not searched; the file is unchanged.

Automatic checks set aside as false positives: the signature extraction reports a declaration named by a comma, of kind structure, at line 24 of `Suggested.lean`, which is the word "structure," inside the module docstring, and a parse error at a line 103 that the file does not have; the file elaborates with only the `sorry` warning.

## Source issues

- none

## For the human reviewers

- none
