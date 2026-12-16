# Review of AlgebraicModuliForArithmeticGeometry (pull request #6636 at 6f70bdc)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 2 changed lines since `36dba3e`. The change rewrites one item of the *Needs:* line of the proper GAGA theorem for algebraic spaces in §7.4, so that AdicSpacesPartIII §R3.7 is cited once with both of its targets; the cited section was opened and states what §7.4 uses, the Conrad–Temkin locator of the theorem was read, the dependency check shows no upward or cyclic edge and `Suggested.lean` (unchanged) elaborates. Accepted with no finding; one small correction and two format notes, all in untouched text and none blocking. One point about the regenerated goal lists is left to the human reviewers.

## C01 — Untouched text: `README.md`, §7.4, the *Needs:* line of `proper_space_gaga` (line 9087) cites Chow's lemma for schemes, while the route needs it for algebraic spaces, and omits the dévissage of §2.3

The route (line 9085) applies "Chow modifications and coherent dévissage for algebraic spaces". An implementer who follows the *Needs:* line to SchemeAndStackFoundations §4.12 finds `chow_lemma` for `X → S` separated of finite type over a Noetherian scheme, which gives no projective modification of a proper algebraic space. The statement that does is `spaceChowModification` (a proper integral finite-type algebraic space over a field receives a proper birational map from a projective integral scheme, Stacks 088U), which SchemeAndStackFoundations states in §4.15, under "Ampleness for determinant quotients". The dévissage itself is this roadmap's §2.3 (`devissageViaChow`), whose Dependencies paragraph (line 957) already says §7.4 uses it; §2.3 is in Layer 2, and the line names only Layer 3.

In a separate change, the line could add "§2.3 (`devissageViaChow`)" and "SchemeAndStackFoundations §4.15 (`spaceChowModification`)". The items this pull request rewrote are correct as they stand.

## N01 — Untouched text: `README.md`, §7.6a, line 9333: `AlgebraicGeometry.Scheme.Pullback` is a namespace, not a declaration

At the pin it is the namespace opened in `Mathlib/AlgebraicGeometry/PullbackCarrier.lean`. "Mathlib's fibre products of schemes (`Mathlib/AlgebraicGeometry/Pullbacks.lean`)" would say what is used.

## N02 — Untouched text: the same ModularCurves sections go by two labels within one unit

The *Needs:* lines cite ModularCurves §§0.3, 0.5, 0.6, 0.7, while the prose keeps the former labels ("ModularCurves §0G" in §1.3, line 447, and in the supplier contracts, line 10404). ModularCurves keeps a table of former labels (0G is 0.7), so nothing is broken; the prose could take the current ids when the text is next revised.

## Previous findings

- The previous report (of this folder in another pull request) had no finding and no small correction to account for.
- Its N01 (line 9333, a namespace cited as a declaration): not repaired; untouched text, carried as N01.
- Its N02 (the range "§§1.17–1.23" in §7.10.5): not applicable; §7.10.5 is not in this head or on `main`.
- Its N03 (two labels for the same supplier sections): not repaired; untouched text, carried as N02.

## Verified sound

The diff changes no statement. The rows are the statement whose *Needs:* line changed and the supplier statement that line cites.

| Statement | Instances tried | Values computed | Result; change |
| --- | --- | --- | --- |
| §7.4 `proper_space_gaga`: `(R^j h_*F)^an → R^j h^an_*F^an` iso for `h` proper, `F` coherent, spaces analytifiable over complete nontrivially valued `K` | `X=Y=Spec K`; `X=∅`; `h=id` on `A¹_K`; `X=P¹_K→Spec K`, `F=O(−2)` | `Spec K`: `K→K` in degree 0, `0→0` above. `∅`: `0=0`. `id`: `F^an→F^an` identity, higher terms 0. `P¹`: `j=1` gives `K≅K`, `j=0` gives `0` | Holds; agrees with Conrad–Temkin Example 3.3.1 (hypotheses proper, coherent, analytifiable); none |
| AdicSpacesPartIII R3.7 *proper-gaga* (a) absolute, (b) relative; *proper-gaga-coherent-equivalence* | `A=K`: `P¹_K`, `O(−2)`; `id` on `A¹_K`; `X=Spec A` | (a): `h¹(P¹,O(−2))=h⁰(O)=1` both sides. `A¹` not proper: `K[T]→O(A^{1,ad})` misses `Σ ϖ^{n²}Tⁿ`, so (a) rightly excluded; (b) for `id` trivial. `Spec A`: finite modules both sides | (b) with `A=K` is the scheme input of §7.4, the equivalence its second clause; citation covers the use; none |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §7.4 (`proper_space_gaga`) | AdicSpacesPartIII §R3.7 (*proper-gaga*) | yes (heading line 10542, target line 10781; on `main`, not changed by the pull request) | yes: clause (b), proper morphisms of schemes locally of finite type over an affinoid, `K` included | the rewritten item |
| §7.4 (`proper_space_gaga`) | AdicSpacesPartIII §R3.7 (*proper-gaga-coherent-equivalence*) | yes (line 10814) | yes: exact tensor equivalence `Coh(X)→Coh(X^an)` for `X` proper over `Spec A` | the rewritten item |
| §7.4 (`proper_space_gaga`) | SchemeAndStackFoundations §2.10 | yes (line 5163) | yes: `quasiCoherent_topology_comparison`, Zariski against étale cohomology of quasi-coherent sheaves | item unchanged |
| §7.4 (`proper_space_gaga`) | SchemeAndStackFoundations §4.12 | yes (line 7761) | for schemes only; the algebraic-space modification is in §4.15 | item unchanged; C01 |
| §7.4 (`SpaceAnalytification`, `separated_nonarch_analytification`, `analytification_descent`) | AdicSpacesPartII §R1.3 | yes (heading line 8952, *analytification-functor*; on `main`, folder not changed by the pull request) | yes: `X^ad = X ×_{Spec K} Spa(K, K°)` for every scheme locally of finite type over a complete rank-one `K`, functorial, with `q_X` | items unchanged; no separatedness or quasi-compactness assumed, so it covers the étale charts `R⇉U` |

- **Changed passages.** One line of `README.md` (line 9087): "AdicSpacesPartIII R3.7 (*proper-gaga*), AdicSpacesPartIII R3.7 (*proper-gaga-coherent-equivalence*), Layer 3" became "AdicSpacesPartIII §R3.7 (*proper-gaga* and *proper-gaga-coherent-equivalence*); Layer 3". No heading, layer, item or Lean declaration removed, added or renumbered; `Suggested.lean` is identical to the merge base.
- **Source locators checked against the text: 4.** Conrad–Temkin §3.3, Example 3.3.1, printed pp. 16–17 (source text lines 786–837: comparison map, iso for `h` proper and `F` coherent, coherent equivalences, reduction to schemes); Theorem 2.2.3, p. 7 (line 334); Theorem 2.3.1, p. 11 (line 523); Example 2.3.2, p. 11 (line 535). Printed page equals the page marker in this copy. The README flags no locator as unverified.
- **Seeded sample.** Of the fifteen sampled targets only §7.4 lies in the changed passage; it was checked as above. The others are untouched and unaffected.
- **Cross-roadmap citations resolved: 5** (the table). The edit SchemeAndStackFoundations receives in this pull request is in its §§1.1a and 1.9a, not in §2.10, §4.12 or §4.15.
- **Library declarations opened at the pin: 1.** `namespace AlgebraicGeometry.Scheme.Pullback`, `Mathlib/AlgebraicGeometry/PullbackCarrier.lean` (N01).
- **The pull request's text.** Title and description read against the head for this folder: "20 roadmaps" (this folder and the nineteen others; 20 `README.md` files changed), "Use the current section identifiers", "adds no roadmap targets and introduces no new mathematical statements" all agree; no summary block opens the description.
- **Automatic checks and elaboration.** Dependency check: `depcheck: 37 roadmaps, 146 edges, 0 problem(s)`, no UPWARD or CYCLE line. `Suggested.lean` elaborates with five `sorry` warnings (lines 48, 73, 87, 119, 131) and nothing else. The one check that reported hits is set aside below.
- **Downstream use and padding probe.** Not repeated: a review of a change, and no statement or declaration changed.

Overlap check: read SchemeAndStackFoundations, FunctorOfPoints, FunctionFieldArithmeticPartII and ResolutionOfSingularitiesCharacteristicZero as the previous reviews did; nothing shared, and the change moves no ownership. No open pull request drops an id this roadmap cites, none cites an id it drops, and no id has two adders; #3027, #5417 and #6706 merge cleanly with this head, and #4856 conflicts with it only in two other folders.

Source independence: changed passages only; 1 passage (the rewritten *Needs:* item, a list of citations) compared with 1 source (Conrad–Temkin §3.3), none shared; arrangement not compared, since no layer is added, removed or reordered.

Research link: §7.4 is GAGA for proper algebraic spaces over a nonarchimedean field, stated by Conrad and Temkin (Non-archimedean analytification of algebraic spaces, Example 3.3.1) on top of Köpf's proper GAGA for schemes; the README's purpose is the moduli, Picard and Artin-representability theory the arithmetic roadmaps consume. Rests on the README and the Conrad–Temkin text read.

## Not verifiable

- The description's figures for the goal lists (52 held items to 17, 50 items leaving the Kato closure, one added) concern other folders and a draft goal of another pull request; not recomputed here.
- That the committed `goals/DIAGNOSTICS.md`, `goals/GRH-items.md` and `goals/LMFDB-items.md` equal what the generator makes of this head was not recomputed; the repository's own check of pull requests does that.
- Köpf's proper GAGA and Conrad's *Relative ampleness in rigid geometry* (the sources of AdicSpacesPartIII R3.7) were not reopened: the supplier's text is unchanged.

Automatic checks set aside as false positives: the check that a pull request changes nothing outside its roadmap folders reported the three generated files under `goals/` (the diagnostics and the GRH and LMFDB item lists); they are generator output that follows the README repairs, with no hand-written content, and the description declares them.

## Source issues

- none

## For the human reviewers

- The pull request commits the regenerated `goals/DIAGNOSTICS.md`, `goals/GRH-items.md` and `goals/LMFDB-items.md`; the goals workflow says authors need not regenerate them and that they are regenerated on `main`. Whether to keep them in the pull request is yours.
