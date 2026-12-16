# Review of AlgebraicModuliForArithmeticGeometry (pull request #6636 at 56bcacd)

**Verdict:** accepted

**Summary.** An incremental re-review of the 4 lines changed since `b8ec3cd`: the *Needs:* line of the proper GAGA theorem for algebraic spaces in §7.4 now says that the dévissage of §2.3 is run on Noetherian algebraic spaces by Stacks, Lemma 69.14.6, which is the repair the previous small correction asked for. The locator was read and states that induction with the hypotheses the route uses; the dependency check shows no upward or cyclic edge and `Suggested.lean` (unchanged) elaborates. Accepted with no finding and no small correction; one format note carried over, not blocking. One point about the regenerated goal lists is left to the human reviewers.

## N01 — The supplier paragraphs still use the former ModularCurves labels

Two summary lines of the supplier contracts keep "§0G" among other former labels (`README.md`, line 10308, "the relative Grassmannian of locally free quotients (§0G)", and line 10393, "ModularCurves §§0C, 0E, 0F, 0G, 4C, 7B, 7D, 9D and 9E"), while the layer text cites ModularCurves §0.7. ModularCurves keeps a table of former labels (0G is 0.7), so nothing is broken; the two lines could take the current ids when next revised.

## Previous findings

- The previous report had no finding (no R01).
- C01 — repaired: "§2.3 (`devissageViaChow` for the scheme argument, carried out on Noetherian algebraic spaces using Stacks, Lemma 69.14.6)". The lemma is the Noetherian induction for algebraic spaces; no new problem.
- N01 — not repaired (untouched text): lines 10308 and 10393 keep "§0G"; written again as N01 above.

## Verified sound

The diff changes no statement. The rows are the statement whose *Needs:* line changed and the statements that line cites.

| Statement | Instances tried | Values computed | Result; change |
| --- | --- | --- | --- |
| §7.4 `proper_space_gaga`: `(R^j h_*F)^an → R^j h^an_*F^an` iso, `h` proper, `F` coherent | `X=∅`; `h=id` on `A¹_K`; `P¹_K→Spec K`, `F=O(−2)` | `∅`: `0=0`. `id`: identity in degree 0, 0 above. `P¹`: `j=0` gives 0 both sides, `j=1` gives `K≅K` | Holds; statement unchanged; none |
| Stacks, Lemma 69.14.6 (08AN) as the space form of §2.3 `devissageViaChow` | `X=∅`; `X=Spec k`, `P`="even dimension"; `P`="comparison map is iso" with `G=π_*L^{⊗n}` | `∅`: no `Z`, conclusion is (0). `Spec k`: `G=k` has dimension 1, so (3) fails and `P` fails for `k`. GAGA `P`: iso of `F^{⊕r}` gives iso of `F`, so (2) holds; `G` has scheme-theoretic support `Z` since π is an iso over a dense open of integral `Z` | The lemma's (0)–(3) are met by the route of §7.4; none |
| §2.3 `devissageViaChow` (cited, unchanged) | `X=∅`; `X=Spec k`, `P`="finite-dimensional" | `∅`: conclusion is hypothesis (0). `Spec k`: `Z=Z'=Spec k`, `L=O`, `G=k`, `P(k)` true, every coherent sheaf `k^n` has `P` | Sound for schemes, and the line now says so; none |

The rows for the untouched statements stand as in the previous review, of `b8ec3cd`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §7.4 (`proper_space_gaga`) | AlgebraicModuliForArithmeticGeometry §2.3 (`devissageViaChow`) | yes (`README.md`, line 947) | yes, for Noetherian schemes; the line now gives the space form by Stacks, Lemma 69.14.6 | changed item (own section) |
| §7.4 (`proper_space_gaga`) | SchemeAndStackFoundations §2.10 | yes | yes: `quasiCoherent_topology_comparison` | item unchanged since `b8ec3cd`; supplier's folder unchanged since `b8ec3cd` |
| §7.4 (`proper_space_gaga`) | SchemeAndStackFoundations §4.15 (`spaceChowModification`) | yes | yes: a proper integral finite-type algebraic space over a field receives a proper birational map from a projective integral scheme | item unchanged since `b8ec3cd` |
| §7.4 (`proper_space_gaga`) | AdicSpacesPartIII §R3.7 (*proper-gaga*, *proper-gaga-coherent-equivalence*) | yes | yes: relative proper GAGA over an affinoid and the coherent equivalence | item unchanged since `b8ec3cd` |
| §7.4 (analytification of algebraic spaces, the *Needs:* lines above `proper_space_gaga`) | AdicSpacesPartII R1.3 (*analytification-functor*) | yes (on main and at this head) | yes: the functor `X ↦ X ×_{Spec K} Spa(K, K°)` on schemes locally of finite type over a complete rank-one nonarchimedean field, with no separatedness or quasi-compactness assumption | lines unchanged since `b8ec3cd`; the changed *Needs:* line does not cite it |

- **Changed passages: 1 line replaced by 3**, in `README.md` (the *Needs:* line of `proper_space_gaga`, lines 9087–9089). No heading, layer, item or Lean declaration removed, added or renumbered; `Suggested.lean` is identical to the merge base.
- **Source locators checked against the text: 1.** Stacks tag 08AN is Lemma 14.6 of Cohomology of Spaces (chapter 69), §14 "Devissage of coherent sheaves" (stacks_08AN lines 1137–1146): `X` a Noetherian algebraic space, hypotheses (0), two-out-of-three, the direct-summand clause, and for each reduced closed subspace with irreducible underlying space one coherent sheaf with that scheme-theoretic support having `P`. The README flags no locator as unverified.
- **Seeded sample.** None of the fifteen sampled targets lies in the changed passage or is cited by it.
- **Cross-roadmap citations resolved: 4** (the table); SchemeAndStackFoundations, AdicSpacesPartII and AdicSpacesPartIII are not among the folders changed since `b8ec3cd` (those are AbhyankarLemma, FiniteFlatGroupsAndIntegralPadicHodgeTheory, FourManifolds and IntegralHeckeAndGaloisDeterminants, none cited by the changed line).
- **The pull request's text.** Title and description read against the head for this folder: "20 roadmaps" (this folder and the nineteen others), "Use the current section identifiers", "adds no roadmap targets and introduces no new mathematical statements" all agree with a change of 31 lines that touches only citations and *Needs:* lines; no summary block opens the description.
- **Automatic checks and elaboration.** Dependency check: `depcheck: 36 roadmaps, 134 edges, 0 problem(s)`, no UPWARD or CYCLE line. `Suggested.lean` elaborates with five `sorry` warnings (lines 48, 73, 87, 119, 131) and nothing else. The one check that reported hits is set aside below.
- **Downstream use and padding probe.** Not repeated: an incremental re-review, and no statement or declaration changed.

Overlap check: read SchemeAndStackFoundations, FunctorOfPoints, FunctionFieldArithmeticPartII and ResolutionOfSingularitiesCharacteristicZero as the previous reviews did; nothing shared, and the change moves no ownership. No open pull request drops an id this roadmap cites, none cites an id it drops, and no id has two adders; #3027, #5417 and #6706 merge cleanly with this head, and #4856 conflicts with it only in three other folders.

Source independence: changed passages only; 1 passage (the rewritten *Needs:* line of §7.4) compared with 1 source (Stacks, Lemma 69.14.6), none shared; arrangement not compared, since no layer is added, removed or reordered.

Research link: §7.4 is GAGA for proper algebraic spaces over a nonarchimedean field, stated by Conrad and Temkin (Non-archimedean analytification of algebraic spaces, Example 3.3.1) on top of Köpf's proper GAGA for schemes; the README's purpose is the moduli, Picard and Artin-representability theory the arithmetic roadmaps consume. Rests on the README and the Conrad–Temkin text read.

## Not verifiable

- The description's figures for the goal lists (52 held items to 17, 50 items leaving the Kato closure, one added) concern other folders and a draft goal of another pull request; not recomputed here.
- That the committed `goals/DIAGNOSTICS.md`, `goals/GRH-items.md` and `goals/LMFDB-items.md` equal what the generator makes of this head was not recomputed.

Automatic checks set aside as false positives: the check that a pull request changes nothing outside its roadmap folders reported the three generated files under `goals/` (the diagnostics and the GRH and LMFDB item lists); they are generator output that follows the README repairs, with no hand-written content, and the description declares them.

## Source issues

- none

## For the human reviewers

- The pull request commits the regenerated `goals/DIAGNOSTICS.md`, `goals/GRH-items.md` and `goals/LMFDB-items.md`; the goals workflow says authors need not regenerate them and that they are regenerated on `main`. Whether to keep them in the pull request is yours.
