# Review of AlgebraicModuliForArithmeticGeometry (pull request #6636 at b8ec3cd)

**Verdict:** accepted

**Summary.** An incremental re-review of the 29 lines changed since `6f70bdc`: the prose citations of the Grassmannian now read ModularCurves §0.7, the *Needs:* line of the proper GAGA theorem for algebraic spaces in §7.4 now names the dévissage of §2.3 and the Chow modification for algebraic spaces, and §7.6a no longer cites a namespace as a declaration. Every changed citation was opened and states what is used; the dependency check shows no upward or cyclic edge and `Suggested.lean` (unchanged) elaborates. Accepted with no finding; one small correction and one format note, neither blocking. One point about the regenerated goal lists is left to the human reviewers.

## C01 — The dévissage that §7.4 now cites is stated for Noetherian schemes, while the route of §7.4 runs it on an algebraic space

The new item "§2.3 (`devissageViaChow`)" in the *Needs:* line of `proper_space_gaga` (`README.md`, line 9087) is the right mechanism, but §2.3 states `coherentDevissage` and `devissageViaChow` for a Noetherian scheme `X` (its locators are Stacks, Lemmas 30.12.3, 30.12.6 and 30.12.8, and the Lean form takes `X : Scheme`), whereas the route (line 9085) applies "coherent dévissage for algebraic spaces" to a proper algebraic space, whose integral closed subspaces need not be schemes. An implementer who follows the line finds the induction, but not at the generality the route uses.

The same Noetherian induction for a Noetherian algebraic space is Stacks, Cohomology of Spaces, Lemma 69.14.6 (tag 08AN), which I read: hypotheses (0), two-out-of-three, the direct-summand clause, and one coherent sheaf with scheme-theoretic support each reduced closed subspace with irreducible underlying space. The line could say "§2.3 (`devissageViaChow`, run on the algebraic space as in Stacks, Lemma 69.14.6)", or §2.3 could add one sentence that the criterion holds verbatim for Noetherian algebraic spaces with that locator. The rest of the rewritten line is correct: Stacks 088U (Lemma 76.40.5) is Chow's lemma for a separated finite-type morphism of algebraic spaces over a separated Noetherian base, which is the relative modification the proof needs.

## N01 — The supplier paragraphs still use the former ModularCurves labels

The layer text now cites ModularCurves §0.7 throughout, while two summary lines of the supplier contracts keep "§0G" among other former labels (`README.md`, line 10306, "the relative Grassmannian of locally free quotients (§0G)", and line 10391, "ModularCurves §§0C, 0E, 0F, 0G, 4C, 7B, 7D, 9D and 9E"). ModularCurves keeps a table of former labels (0G is 0.7), so nothing is broken; those two lines could take the current ids when next revised.

## Previous findings

- The previous report had no finding (no R01).
- C01 — partly repaired: "*Needs:* `analytification_descent`; §2.3 (`devissageViaChow`); SchemeAndStackFoundations §2.10 and §4.15 (`spaceChowModification` …, using Stacks 088U for relative Chow modifications)". The Chow citation is right; the dévissage is cited at scheme generality (C01 above).
- N01 — repaired: "Mathlib’s fibre products of schemes" replaces the namespace `AlgebraicGeometry.Scheme.Pullback` in §7.6a.
- N02 — partly repaired: ten prose citations now read "ModularCurves §0.7"; lines 10306 and 10391 keep "§0G" (N01 above).

## Verified sound

The diff changes no statement. The rows are the statements whose *Needs:* line or citations changed and the supplier statements those cite.

| Statement | Instances tried | Values computed | Result; change |
| --- | --- | --- | --- |
| §7.4 `proper_space_gaga`: `(R^j h_*F)^an → R^j h^an_*F^an` iso, `h` proper, `F` coherent | `X=∅`; `h=id` on `A¹_K`; `P¹_K→Spec K`, `F=O(−2)` | `∅`: `0=0`. `id`: identity in degree 0, 0 above. `P¹`: `j=0` gives 0, `j=1` gives `K≅K` on both sides | Holds; statement unchanged; none |
| Stacks 088U against SchemeAndStackFoundations §4.15 `spaceChowModification` | `Y=Spec K`, `X` proper integral; `X` projective; `X=Spec k` | `X'→P^n_K` immersion with `X'` proper, so closed: `X'` projective; blow-up is iso over dense `U`: birational. Projective `X`: identity allowed. `Spec k`: identity | 088U with `Y=Spec K` gives the cited target; with general separated Noetherian `Y` the relative case; none |
| §2.3 `devissageViaChow` as cited by §7.4 | `X=∅`; `X=Spec k`, `P`="even dimension" | `∅`: no `Z`, conclusion is hypothesis (0). `Spec k`: `G=k` has dimension 1, odd, so (2) fails and `P` fails for `k` | Sound for schemes; space use needs Stacks 69.14.6 (C01) |
| §1.3 `grassmannSmoothness`, cited object ModularCurves §0.7 | `(n,d)=(2,1)`, `(n,0)`, `(n,n)`, `d>n` | `d(n−d)`: 1 (`P¹`), 0 (`Gr=S`), 0 (`Gr=S`); `d>n`: empty, no rank-`d` quotient of rank `n` | Agrees with §0.7's functor (rank-`N` locally free quotients); none |
| §1.7 `frobeniusStableLocus` against the O-linear locus of ModularCurves §0.7 | `𝔽₄`, `t²=t+1`, `p=2` | semilinear: `t²−t=1≠0`, excluded; linear: `t−t=0`, kept | The two loci differ as the changed sentence says; none |

The rows for the untouched statements stand as in the previous review, of `6f70bdc`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §1.1, §1.3, §1.7, §1.7a, supplier contracts (Grassmannians) | ModularCurves §0.7 | yes (heading "0.7 Parameter spaces for subgroup schemes", line 703; former-label table line 4856 maps 0G to 0.7; folder not changed by the pull request) | yes: the relative Grassmannian of rank-`N` locally free quotients of a finite locally free `E`, universal quotient and kernel, base change, properness and finite presentation in the affine case, the Hopf-ideal (zero-map) locus | label change only |
| §7.4 (`proper_space_gaga`) | SchemeAndStackFoundations §2.10 | yes (line 5163) | yes: `quasiCoherent_topology_comparison` | item unchanged |
| §7.4 (`proper_space_gaga`) | SchemeAndStackFoundations §4.15 (`spaceChowModification`) | yes (heading line 7894, target lines 8035–8037, Check line 8055) | yes: a proper integral finite-type algebraic space over a field receives a proper birational map from a projective integral scheme, Stacks 088U | new item; replaces §4.12 (Chow for schemes) |
| §7.4 (`proper_space_gaga`) | AdicSpacesPartIII §R3.7 (*proper-gaga*, *proper-gaga-coherent-equivalence*) | yes (heading line 10542, target line 10781; folder not changed by the pull request) | yes: clause (b), relative, over an affinoid; the coherent equivalence | item unchanged |
| §1.1 (`ProjectiveBundles.projectiveBundle`, unchanged *Needs:*) | SchemeAndStackFoundations §0.3 | yes (heading "0.3 Proj, base change and the relative Proj", line 294; `relativeProj_eq_stableReduction`, line 336) | yes: `relativeProj` of a graded quasi-coherent algebra, finitely generated or not, base change, and the comparison with StableReduction's relative Proj | citation unchanged |
| §1.1 (`ProjectiveBundles.projectiveBundle`, unchanged *Needs:*) | SchemeAndStackFoundations §5.4 | yes (heading "5.4 Projective bundles and Chern classes", line 9078) | yes: `projectiveBundle E := relativeProj (Sym E^∨)` for `E` locally free of rank `e+1`, with the dual-convention comparison §1.1 uses for `E^∨` | citation unchanged |
| §1.1 (unchanged *Needs:* of the bundle and of the twists) | StableReduction Layer 2 | yes (layer heading line 365; §2.5 "Line bundles, projective morphisms and relative Proj", line 477; on main, folder not changed by the pull request) | yes: relative `Proj` with its twisting sheaves, arbitrary base change, relative ampleness of `𝒪(1)` for an algebra generated in degree one | citation unchanged |
| §1.1 (unchanged *Needs:*) | AlgebraicVectorBundles L0C | yes (line 68 maps L0C to Layer 3, "symmetric and exterior powers, determinant", line 472; on main, folder not changed by the pull request) | yes: symmetric powers of module sheaves and their compatibility with pullback, giving `Sym E` generated in degree one | citation unchanged |
| §7.4 (`SpaceAnalytification` and its separated and proper forms, unchanged *Needs:*) | AdicSpacesPartII R1.3 | yes (heading "R1.3 the analytification functor over `K`", line 8952; on main, folder not changed by the pull request) | yes: `X ↦ X^ad` for schemes locally of finite type over a complete rank-one nonarchimedean `K`, functorial, no separatedness assumed; covers §7.4's complete nontrivially valued `K` | citation unchanged |
| §7.4 (`SpaceAnalytification`, unchanged *Needs:*) | SchemeAndStackFoundations §§1.4, 1.5, 1.6, 1.9, 1.14 | yes (headings at lines 2968, 2986, 3024, 3132, 3396) | yes: the category of algebraic spaces, étale equivalence relations and their quotient spaces, separatedness, groupoids in algebraic spaces | citations unchanged |

- **Changed passages: 13 lines replaced by 16**, all in `README.md`: ten label changes "ModularCurves §0G" to "§0.7" (§§1.1, 1.3, 1.7, 1.7a and the Grassmannian bullet of the supplier contracts), the *Needs:* line of §7.4, the *Needs:* line of §7.6a. No heading, layer, item or Lean declaration removed, added or renumbered; `Suggested.lean` is identical to the merge base.
- **Source locators checked against the text: 2.** Stacks 088U (Lemma 76.40.5, More on Morphisms of Spaces §76.40: `f` separated of finite type, `Y` separated Noetherian, `X'→X` a `U`-admissible blow-up, `X'→P^n_Y` an immersion); Stacks 08AN (Lemma 69.14.6, Cohomology of Spaces §69.14). The README flags no locator as unverified.
- **Seeded sample.** None of the fifteen sampled targets lies in a changed passage; §7.6.1 is only cited by the changed *Needs:* line of §7.6a, whose reference to it is unchanged.
- **Cross-roadmap citations resolved: 10** (the table: the four of the changed passages and the six unchanged ones of §1.1 and §7.4). ModularCurves, AdicSpacesPartIII, AdicSpacesPartII, StableReduction, AlgebraicVectorBundles and SchemeAndStackFoundations are unchanged between `6f70bdc` and this head.
- **Library declarations opened at the pin: 2.** `Mathlib/AlgebraicGeometry/Pullbacks.lean` exists (fibre products of schemes, the object §7.6a now names in prose); `coherentDevissage (X : Scheme) [IsNoetherian X]` in this folder's `Suggested.lean`, line 73 (C01).
- **The pull request's text.** Title and description read against the head for this folder: "20 roadmaps" (this folder and the nineteen others), "Use the current section identifiers for existing roadmap targets", "adds no roadmap targets and introduces no new mathematical statements" all agree; no summary block opens the description.
- **Automatic checks and elaboration.** Dependency check: `depcheck: 37 roadmaps, 145 edges, 0 problem(s)`, no UPWARD or CYCLE line. `Suggested.lean` elaborates with five `sorry` warnings (lines 48, 73, 87, 119, 131) and nothing else. The one check that reported hits is set aside below.
- **Downstream use and padding probe.** Not repeated: an incremental re-review, and no statement or declaration changed.

Overlap check: read SchemeAndStackFoundations, FunctorOfPoints, FunctionFieldArithmeticPartII and ResolutionOfSingularitiesCharacteristicZero as the previous reviews did; nothing shared, and the change moves no ownership. No open pull request drops an id this roadmap cites, none cites an id it drops, and no id has two adders; #3027, #5417 and #6706 merge cleanly with this head, and #4856 conflicts with it only in three other folders.

Source independence: changed passages only; 2 passages (the rewritten *Needs:* line of §7.4 and the relabelled Grassmannian sentences) compared with 2 sources (Stacks 088U and 08AN), none shared; arrangement not compared, since no layer is added, removed or reordered.

Research link: §7.4 is GAGA for proper algebraic spaces over a nonarchimedean field, stated by Conrad and Temkin (Non-archimedean analytification of algebraic spaces, Example 3.3.1) on top of Köpf's proper GAGA for schemes; the README's purpose is the moduli, Picard and Artin-representability theory the arithmetic roadmaps consume. Rests on the README and the Conrad–Temkin text read.

## Not verifiable

- The description's figures for the goal lists (52 held items to 17, 50 items leaving the Kato closure, one added) concern other folders and a draft goal of another pull request; not recomputed here.
- That the committed `goals/DIAGNOSTICS.md`, `goals/GRH-items.md` and `goals/LMFDB-items.md` equal what the generator makes of this head was not recomputed.
- Cheng–Lian–Murayama (the source of SchemeAndStackFoundations §4.15) was not opened: the supplier's text is unchanged, and the cited target was checked against Stacks 088U instead.

Automatic checks set aside as false positives: the check that a pull request changes nothing outside its roadmap folders reported the three generated files under `goals/` (the diagnostics and the GRH and LMFDB item lists); they are generator output that follows the README repairs, with no hand-written content, and the description declares them.

## Source issues

- none

## For the human reviewers

- The pull request commits the regenerated `goals/DIAGNOSTICS.md`, `goals/GRH-items.md` and `goals/LMFDB-items.md`; the goals workflow says authors need not regenerate them and that they are regenerated on `main`. Whether to keep them in the pull request is yours.
