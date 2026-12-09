# Review of MordellLawrenceVenkateshPartII (pull request #5059 at 55cb48f)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 18 changed lines since `b1afaa5`. The change replaces the declared supplier gap for the characteristic-zero criterion (a closed subgroup of a group with reductive identity component is G-completely reducible exactly when its identity component is reductive) with a citation of LanglandsParameterStacks §2.16, which this pull request adds. That section was read at this head and compared with the contract it replaces and with what §2.3 uses. The criterion was checked against LS, Lemma 5.37, p. 56, and recomputed on connected, disconnected and characteristic-p examples. The dependency check, the elaboration and the pull request's text were checked as well. There is no finding. There are two small corrections, neither blocking: the changed citation keeps a line number of a text extraction, and the same holds for 53 locators in untouched text. Nothing is left for a human to decide.

## Previous findings

- The previous review read another pull request's change to this roadmap and raised no finding. Its first small correction was about the ownership bullet for ClassicalArithmeticCompletion. That correction does not apply to this head: here Layer 8 still declares the four Eulerian gaps, as on `main`, and the bullet's §§2.18, 2.39 and 2.56 match what Layer 8 cites. Its second small correction, about extraction line numbers in untouched text, is not repaired and is C02 below.

## C01 — The changed citation of LS, Lemma 5.37 still gives a line number of a text extraction, which a reader holding the paper cannot resolve

The citation appears twice. In §2.3, line 777, it reads "(LS, Lemma 5.37, p. 56, LS lines 2574–2577; LanglandsParameterStacks §2.16)". In the new contract bullet for LanglandsParameterStacks §2.16, lines 3419–3420, it reads "LS, Lemma 5.37, p. 56, LS lines 2574–2577". The theorem number and the printed page already locate the statement: Lemma 5.37 is on p. 56 of arXiv:2004.09046v5. Would drop ", LS lines 2574–2577" in both places, as LanglandsParameterStacks §2.16 already does.

## C02 — Untouched text: README, throughout — 53 further locators cite a line of a text extraction

Most of them stand beside a theorem and a printed page, where the line number can simply go. One is the only locator for its step. In §5.8, line 1810, "(LS line 3572)" locates the step that makes `H¹(ℚ_p, P) → H¹(ℚ_p, L)` bijective. That step is in the proof of LS, Lemma 8.10, p. 78, which is the locator §2.11 gives for the same step at line 1121, and it would replace the line number. This is for a separate pull request.

## Verified sound

| Statement | Instances tried | Roadmap side | Supplier or independent side | Result |
|---|---|---|---|---|
| §2.3 / contract: char 0, `G°` reductive, `H` G-cr ⟺ `H°` reductive (connected `G`) | `GL₂`: Borel `B`; normalizer `N(T)`; `⟨U⟩ ⊂ SL₂` | `B°=B` has `R_u≠1`; `N(T)°=T`; closure of `⟨U⟩` is `𝔾_a` | `B` in no Levi of `B`: not cr; `N(T)` irreducible on `k²`, only parabolic `GL₂`: cr; `⟨U⟩` limit `1`: not cr | holds both ways |
| Same, disconnected `G` | `O₂/ℂ`: `⟨s⟩`, `SO₂`; `J = SL₂²⋊C₂`, tuple `((U,D),(1,W))` | `H° = 1`, `SO₂`; `H° ⊃ 𝔾_a×1` | `λ(t)sλ(t)⁻¹ = λ(t)²s` has no limit, so `P_λ = L_λ = SO₂`: all cr; `J`-tuple: `diag(t,t⁻¹)` limit, orbit not closed: not cr | holds |
| Characteristic-zero hypothesis needed | `H = {[[1,a],[0,1]] : a ∈ 𝔽_p} ⊂ SL₂`, char `p` | `H° = 1`, reductive | `H ⊂ B`, no torus holds a nontrivial unipotent: not cr | iff fails in char p; both texts say char 0 |
| Rational against geometric testing (§2.3 over `k`, LS over base field) | order-4 rotation `w ∈ GL₂(ℚ)` | `⟨w⟩` finite, `H° = 1` | over `ℚ̄`, `w` lies in Borels and in the eigenbasis torus (§2.3 Check): cr over `ℚ` and `ℚ̄` | consistent |
| Consequence: G-cr ⇒ linearly reductive ⇒ faithful composite semisimple (ReductiveGroups Layer 6) | `O₂ ⊂ GL₂`; `B ⊂ GL₂` | `O₂`: `SO₂` weights `±1` swapped by `s`; `B`: line `ke₁` stable | `ℂ²` irreducible for `O₂`; `ke₁` has no `B`-stable complement | holds |
| LS, Lemma 5.37, p. 56 (locator of the changed citation) | running head p. 56; standing hypotheses §5.8, p. 55; Defs 5.34, 5.36 | char 0, `G⁰` reductive, `P_μ` for cocharacters, G-cr iff `H⁰` reductive | LS lines 2530–2531, 2537–2549, 2563–2565, 2574–2577: same | verified |
| Contract bullet = LanglandsParameterStacks §2.16 (head) | hypotheses compared clause by clause | `G` over char-0 field, `G°` reductive, closed `H`, all R-parabolics of §2.3 | §2.16: affine `G` (automatic: `G°` affine, finite index), `G⁰` reductive, R-parabolics of cocharacters of `G⁰`, tested over `k̄` | agree |
| `integralHypersurfaces_not_zariskiDense` (headline, unchanged) | elaborated type against §9.3 | `∃ n₀ ∀ n ≥ n₀ ∃ D₀ ∀ d ≥ D₀ ∀ S ∃ G ≠ 0` homogeneous vanishing on good-reduction forms | §9.3: same quantifier order; `n₀, D₀ ≥ 4` follows by enlarging bounds | holds |

- Changed passages reviewed: the criterion sentence and *Needs:* line of §2.3, the Layer 2 Dependencies, the ArithmeticGaloisRepresentations/LanglandsParameterStacks scope bullet, the closing sentence of the ReductiveGroups contract, the new LanglandsParameterStacks §2.16 contract bullet. Merge-base README against head: 11 layers, none removed, retitled or added; no heading or Lean declaration removed.
- Cross-roadmap citations resolved: LanglandsParameterStacks §2.16 at this head (Layer 2; `main` ends Layer 2 at §2.15, so the section and its citation merge together); its §§2.3–2.4 at this head; ReductiveGroups Layer 6 on `main` (states the characteristic-zero linear-reductivity criterion); ArithmeticGaloisRepresentations §1.11 on `main` (connected-group notions only, no characteristic-zero criterion, so no second owner). The gap slug no longer occurs in the README; the nine other declared gaps are untouched.
- Source locators checked against the text: LS, Lemma 5.37, p. 56; LS, Definitions 5.34 and 5.36, p. 55; LS, proof of Lemma 8.10, p. 78 (for C02).
- Dependency check: `depcheck: 34 roadmaps, 180 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line. LanglandsParameterStacks is on `main` and earlier in the merge order.
- Elaboration: `lake env lean` on `TauCetiRoadmap/MordellLawrenceVenkateshPartII/Suggested.lean` gives one warning, `sorry` at line 94. The file is unchanged by this pull request, and the elaborated types of its four declarations match their README statements.
- Automatic checks: every check passed on this head. Every file the pull request changes outside this folder lies in a roadmap folder it names as its own.
- Other open pull request changing this roadmap: the change to Layer 8 in #4811 and this change merge without conflict in this README (three-way merge, no conflict). The description says that whichever pull request merges later is rebased on `main`.
- Pull request text: the table row "LanglandsParameterStacks | 2.16" matches this head, as do the statement that 2.16 is a target resting on a cited source, "Every cited roadmap is on `main`", and "no Lean file changes". For this folder the change removes no section, headline or declaration and adds no supplier roadmap: LanglandsParameterStacks was already the declared supplier.

Overlap check: read SheafConvolutionOnAbelianVarieties, MordellLawrenceVenkatesh, GaloisSectionsPadicPeriodMaps; nothing shared, since none states complete reducibility. The object the change touches, the characteristic-zero complete-reducibility criterion for groups with reductive identity component, has one owner, LanglandsParameterStacks §2.16. A search of `main` and the open heads finds no other statement of it.

Source independence: changed passages only. 3 passages (the §2.3 sentence, the scope sentence, the contract bullet) were compared with 1 source (LS, Lemma 5.37, p. 56); none is shared beyond the forced statement of the criterion. The largest share is LS, the majority of the README's locators (count not redone: the change adds no new source locator). Contents not compared: the change adds, removes and reorders no layer.

Research link: Layers 0–6 and 10 carry the method and main theorems of Lawrence–Sawin (2025), Shafarevich finiteness for hypersurfaces in abelian varieties. Layers 7–9 extend Lawrence–Venkatesh (2020). The changed criterion is LS, Lemma 5.37, used for semisimplification of Galois representations into disconnected groups. This rests on the README's overview and references and on the LS text read.

## Not verifiable

- Serre (connected case) and Bate–Martin–Röhrle 2005 are named as attributions in the new contract bullet but were not opened, since the manifest records no text for them. The statement was checked against LS, Lemma 5.37 and by computation.
- Seeded-sample targets (§§1.9, 2.4, 2.10, 5.1, 5.4, 6.1, 7.1, 7.2, 8.6–8.9, 9.2, 10.3, 10.8): the change does not touch them and they do not cite the changed text, so this review of the change did not check them.
- Public formalisations outside the pinned libraries matching the `Suggested.lean` declarations were not searched; the file is unchanged.

Automatic checks set aside as false positives: the signature extraction reports a declaration named by a comma, of kind structure, at line 24 of `Suggested.lean`; that line is the word "structure," inside the module docstring. It also reports a parse error at a line 103, which the 101-line file does not have. The file elaborates with only the `sorry` warning.

## Source issues

- none

## For the human reviewers

- none
