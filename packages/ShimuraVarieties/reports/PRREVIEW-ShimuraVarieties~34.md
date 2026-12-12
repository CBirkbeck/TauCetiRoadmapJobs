# Review of ShimuraVarieties (pull request #3027 at 382c87f)

**Verdict:** accepted

**Summary.** An incremental re-review of 30 changed lines since `61d121e`. All of them come from the merge of `main` into the branch: sixteen citations written `AA.n` now read `AdelicAlgebraicGroups Layer n` (or `§5.2`), in twelve sections, and no statement changed. I resolved each rewritten citation against AdelicAlgebraicGroups as this pull request leaves it, and each cited layer states what the section uses. Against `main` the folder still differs only in the *Needs:* line of §7.3, as the description says. Accepted: no finding, no small correction, three format notes, none blocking; nothing is left for a human to decide.

## N01 — The link line under §7.3 does not link §7.5, which the *Needs:* line names

The "This uses" line after the Checks of §7.3 (line 2238) lists §7.2, §P.1, ReductiveGroups Layer 7 and §6.7, but not [7.5 Marked conjugated Shimura datum](#75-marked-conjugated-shimura-datum), which the *Needs:* line at line 2227 names. Adding the link would bring the two into line.

## N02 — §7.3 names a section printed after it

§7.3 needs §7.5, while §7.5 needs only §§P.1, P.3, 6.3, 7.0a, 7.0b and 7.1, so the order is sound; but a reader who builds Layer 7 in the printed order meets the `A₁` comparison before the datum it is stated with. A clause in §7.3 would help, for example "the comparison is stated with the conjugated datum of §7.5, which does not depend on this section". No section needs to move.

## N03 — One citation in the short form is left in §P.4

The "This uses" sentence that closes the examples of §P.4 (line 162) still reads "AdelicAlgebraicGroups AA.1 and §5.2", the form the other sixteen citations have just left; AdelicAlgebraicGroups has no unit called AA.1, so the reader cannot look it up. "AdelicAlgebraicGroups Layer 1 and §5.2" matches the rest (the line is the same on `main`).

## Previous findings

- The previous review (at `61d121e`) raised no finding. Its two format notes are not taken up at this head and are kept above as N01 and N02; they do not block.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §0.3 (seeded; changed): every compact open `K` has a normal open neat `K₀` of finite index | `GL₂`, `K(2)` and `K(3)` | `−I ∈ K(2)∩GL₂(ℚ)`, eigenvalue `−1` is torsion: not neat; `K(3)`: supplier's own Check gives all rational conjugate intersections neat | agrees with supplier §4.3 and both Checks of §0.3 | — |
| §0.3, the two neat-level predicates agree | `G_m` over `ℚ(√2)`, element `√2` | supplier §4.3 takes eigenvalues with all conjugates: `±√2` generate a group containing `−1`; over `ℚ` (the Shimura case) no conjugates arise | the conventions coincide for a rational group | — |
| §2.2 (seeded; changed): finite-cover and finite-overlap reduction from Layer 3 | `SL₂/ℚ`, Siegel set `y > 1/2` | supplier §3.4: Siegel sets cover; `{γ : γ𝔖∩𝔖≠∅}` finite; identity and `n(1)` both return, so not a fundamental domain, only finite overlap | the citation supplies exactly cover and finite overlap | — |
| §8.11 (changed): components indexed by the determinant, `(ℤ/N)^×` | `N=3`; `N=1` | supplier §5.2: `det K(N)={x≡1 mod N}`, components `(ℤ/N)^×`; `K(3)` gives 2 `=φ(3)`; `det U=ℤ̂^×` gives 1 | agrees with `μ_N^prim` having `φ(N)` geometric points | — |
| §1.5 (changed): one leg of a Hecke pullback is a single intersection-level space only with neat target and `U′L=U` | `L=U_g`, `U′` normal | supplier §4.5 states the Cartesian square under `U` neat and `U′L=U`, and says `U′` normal does not give the product condition | both hypotheses kept in §1.5 | — |
| §7.3 *Needs:* names §7.5 (the pull request's own change) | closure of §7.5's *Needs:* | {P.1, P.3, 6.3, 7.0a, 7.0b, 7.1}; §7.3 absent | no cycle; unchanged since `61d121e` | — |
| Description: "ShimuraVarieties §7.3 (adds its §7.5)"; "PELModuli and ShimuraVarieties are changed in these lines only" | folder diff against `main` at this head | one hunk, 3 insertions and 3 deletions, at the *Needs:* line of §7.3; `Suggested.lean` identical to `main` | true | — |

The rows for untouched statements stand as in the previous review, of `61d121e`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §P.4 | AdelicAlgebraicGroups Layer 1 | yes | yes: §1.2 restricted-product realization of `G(𝔸_f)`, §1.5 compact open levels | |
| §P.4 | AdelicAlgebraicGroups §4.3 | yes | yes: `Neat.IsNeatLevel`, `Neat.exists_isNeatLevel_le` with a faithful representation | unchanged citation on the changed line |
| §0.1 | AdelicAlgebraicGroups Layer 3 | yes | yes: §3.4 defines `Reduction.levelArithmetic`, proves commensurability of `Γ_{x,U}`, `Γ_{x′,U′}` and the comparison with lattice stabilizers | |
| §0.3 | AdelicAlgebraicGroups Layer 4 | yes | yes: §4.3, neat normal open subgroup of finite index in every compact open `U` | |
| §0.5 | AdelicAlgebraicGroups Layer 3 | yes | yes: §3.4 finiteness of class numbers, for every linear algebraic group and compact open `U` | |
| §0.6 | AdelicAlgebraicGroups §4.1 and §4.5 | yes | yes: Hasse principle and torsors in §4.1; integral lifting and adelic surjectivity of abelianization in §4.5 | the changed words only spell out the roadmap's name |
| §1.3 | AdelicAlgebraicGroups Layer 4 | yes | yes: §4.4 level map `X_{U′} → X_U` on double quotients and the finite rational stabilizers | |
| §1.5 | AdelicAlgebraicGroups Layer 4 | yes | yes: §4.5 Hecke correspondences as a span of level maps; Cartesian squares under `U` neat and `U′L = U` | three citations, one row |
| §2.2 | AdelicAlgebraicGroups Layer 3 | yes | yes: §3.4 Siegel sets cover and the Siegel property; §3.6 cusps for one maximal compact | |
| §2.4 | AdelicAlgebraicGroups Layer 3 | yes | yes: §§3.1–3.4 Siegel coordinates and reduction, on which the majorants are taken; the majorants themselves are §2.4's own | |
| §5.0 | AdelicAlgebraicGroups §5.2 | yes | yes: `GL₂` over `ℚ`, the levels `K(N)`, component groups and components | |
| §5.0 | AbelianSchemesAndArithmeticModuli Layers A0–A6, A3.5–A3.7 | yes | yes: A0 abelian schemes, A1 rigidity, A2 duality and polarizations, A3 isogenies, torsion and pairings (A3.7 the polarized Weil pairing `e_n(x, λy)`), A4 realizations, A5 complex uniformization with Riemann forms (A5.2) and the Siegel family (A5.8), A6 Hom and quasi-isogenies (A6.22) | unchanged citation in the changed section |
| §5.0 | SchemeAndStackFoundations §§1.14a, 1.17, 1.23 | yes | yes: §1.14a Artin's bootstrap (representability by an algebraic space), §1.17 categorical and geometric quotients, §1.23 fine and coarse moduli spaces | unchanged citation in the changed section |
| §5.0 | ModularCurves §5.2 (also cited as §5B) | yes | yes: §5.2 full ordered bases and fixed pairing, representability of the full-level problem for `N ≥ 3` | that README's table of former numbers maps Layer 5B to Layer 5.2, so both forms resolve |
| §5.0 | ModularCurvesPartII §§1.2–1.5, 3.14 | yes | yes: §1.2 pointed elliptic uniformization, §1.3 lattice isogenies, §1.4 periods, §1.5 the analytic Weil-pairing comparison, §3.14 open modular uniformization with the specified level | unchanged citation in the changed section |
| §8.10 | AdelicAlgebraicGroups Layer 5 | yes | yes: §5.2 principal congruence level, components indexed by `(ℤ/N)^×` | |
| §8.11 | AdelicAlgebraicGroups Layer 5 | yes | yes: §5.2, components indexed by the determinant | |
| §7.3 | ReductiveGroups Layer 7 (structure theory) | yes | yes: roots of `(G,T)`, the rank-one subgroups and the root datum with Galois action | as in the previous review |

- **Record.** README at the merge base and at this head: same 9 layers, same headings, no item removed; `Suggested.lean` identical to the merge base and to `61d121e`.
- **Sources.** 2 locators read against the text, both in milne-svi for §0.3: Proposition 3.5 (line 1521, printed p.34) and the neat-level remark of §5 (lines 2509–2516, printed pp.57–58, with the open normal neat `K₀` again at line 4098).
- **Cross-roadmap citations.** 16 rewritten citations resolved against AdelicAlgebraicGroups at this head (Layers 1, 3, 4, 5 and §5.2 all present; this pull request's change to that roadmap removes no layer or section heading), plus the one of §7.3 and the four unchanged suppliers of §5.0 (AbelianSchemesAndArithmeticModuli, SchemeAndStackFoundations, ModularCurves, ModularCurvesPartII), each opened on `main`.
- Overlap check: read ShimuraData, PerfectoidShimuraVarieties, LogicAndDefinabilityInNumberTheory; nothing shared, as in the previous review: the change touches citations only. No id this README cites is dropped by an open pull request. Two open tree-wide citation revisions meet this README in one line of §0.3, where they differ from `main`'s wording ("§P.4 and AdelicAlgebraicGroups Layer 4" against "AdelicAlgebraicGroups Layer 4 and §P.4"); this pull request has `main`'s line unchanged, so the difference is theirs with `main`.
- **Dependency check:** `depcheck: 36 roadmaps, 160 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.
- **Automatic checks:** all passed on this head, including the targeted build.
- **Elaboration:** `lake env lean` on `Suggested.lean`: 27 warnings, all `declaration uses sorry`, no error; no `set_option`. The file is unchanged, so the per-declaration `#check @` comparison was not repeated.
- **Outside the folder:** every other file the pull request changes lies in a roadmap folder or family index that is the pull request's own. Downstream use: not repeated (incremental; no statement changed).
- Source independence: changed passages only; 16 rewritten citations compared with 1 source (milne-svi, at the two locators of §0.3), none shared: the change replaces a short id by a roadmap's name and layer; largest share milne-svi, about 90 of about 200 locators; contents not compared, since no layer is added, removed or reordered.
- Research link: Layer 7 is Milne's 1983 proof of Langlands's conjugation conjecture, giving canonical models for every Shimura datum; it rests on Milne–Shih 1982, Deligne's theorem on CM abelian varieties, and Borovoi's and Kazhdan's methods (README Layer 7; milne-1983a §§1, 4–7).

## Not verifiable

- Baily–Borel §4.9 and §§6–7, cited in untouched sentences of the changed §§2.2 and 2.4, is not among the texts held for this roadmap and was not read; the changed words cite no source.
- The other targets of the seeded sample (1.2, 1.6, 2.1, 2.8, 3.4c, 4.5, 5.7, 7.0b, 7.1, 7.5, 7.13, 8.2, 8.14) lie outside the changed passages and were not read against their sources in this incremental re-review.
- Milne–Shih 1982 (untouched sentences of §§7.3 and 7.5) is not held and was not read. Platonov–Rapinchuk 1979 and 1994, Clozel 1986 and van den Dries–Miller 1994 are recorded as uncertified and were not read; the change cites none of them.

## Source issues

- none

## For the human reviewers

- none
