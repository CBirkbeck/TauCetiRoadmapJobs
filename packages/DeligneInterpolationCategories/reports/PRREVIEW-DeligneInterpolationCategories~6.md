# Review of DeligneInterpolationCategories (pull request #6419 at 9ac708e)

**Verdict:** accepted

**Summary.** Accepted: no finding. The one finding of the previous review is repaired: §4.2 now states "a super fiber functor forces moderate growth" as its own target, with a route (odd ideal, residue field, nonzero evaluation onto the unit, `length(X^n) ≤ N^n`) that I checked step by step, and cites TannakianCategories §4.4 for the definitions only. The Weyl dimension suppliers of §3.2 are now distinguished, the docstring of `Suggested.lean` names each headline with what it lacks, and Deligne 2002 has locators. There is one format note, not blocking, and two points for a human, carried from the previous review.

## N01 — The growth target of §4.2 concludes `length(X^n) ≤ N^n`; moderate growth in TannakianCategories §4.4 also asks that every `X^n` has finite length. The same count gives it (a strict chain of subobjects of `X^n` has at most `N^n` steps, each nonzero subquotient contributing at least one dimension after `ω(−)⊗K`); one clause saying so would close the definition.

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 3.2 | ClassicalGroups §5.1 | yes, on main | yes | `finrank ℂ (TauCeti.rationalWeylFDRep ℂ n λ) = TauCeti.weylDimension λ`, general linear group |
| 3.2 | ClassicalGroups Layer 3A | yes, on main | yes | rational SO/Sp carriers, tori and lattices (§§3A.1–3A.3); §5.1 itself sends SO/Sp to Layer 3A with the same Tau Ceti theorem |
| 3.2 | TemperleyLieb §§5.1, 7.3; SchurWeyl §§9.1–9.3, 9.8 | yes, on main | yes | unchanged since the previous review |
| 4.2 | ClassicalGroups §§6.1–6.2 | yes, on main | yes | `GLₙ ↓ GLₙ₋₁`, `SOₙ ↓ SOₙ₋₁`, `Spₙ ↓ Spₙ₋₂` |
| 4.2 | TannakianCategories §4.4 | yes, on main | yes | defines super fiber functor (exact, `k`-linear, symmetric monoidal, over `R ≠ 0`, values finite projective), super-Tannakian, moderate growth; cited for these definitions only |

Dependency check: `depcheck: 36 roadmaps, 139 edges, 0 problem(s)`; no upward or cyclic edge.

Overlap check: read TemperleyLieb (main and its open revision), TannakianCategories, NonsymmetricTannakaReconstruction, FusionArithmeticAndLifting, DistinguishedObjectsAndQuasiHopfIntegrals, BraidedFusionWittAndCores, BasedRingsAndFusionGradings; nothing shared beyond what is cited from its owner. The new growth implication of §4.2 is stated in no roadmap on main or open and not at the pins; TannakianCategories §4.4 states only the converse direction and its own route uses the same odd-ideal reduction.

## Previous findings

- R01 — repaired: "As a target here, prove that every object of a super-Tannakian category in characteristic zero has moderate growth … TannakianCategories §4.4 supplies the definitions, not this converse implication."
- C01 — repaired: "compare the general linear dimensions with ClassicalGroups §5.1, and the orthogonal and symplectic dimensions with `TauCeti.finrank_eq_prod_coweightPairing_div` on the highest-weight carriers of ClassicalGroups Layer 3A", in §3.2, its Needs line and the contract.
- N01 — repaired: the docstring is titled "Deligne interpolation categories: target signatures" and lists §§2.1, 2.2, 3.1, 3.2, 4.1, 4.2 each with its missing interfaces.
- N02 — repaired: "Deligne, Catégories tensorielles, Moscow Math. J. 2 (2002), 227–248, Proposition 0.5 … and the proof of §4.5 for reduction modulo the odd ideal."

## Verified sound

| statement | instances tried | values on each side | result | change |
|---|---|---|---|---|
| 4.2 odd ideal is proper (new) | `R = Λ[θ₁,θ₂]`; general `a = Σ rᵢoᵢ`, `m` odd generators | `θᵢ² = 0`; `(θ₂θ₁)² = 0`; `a^(m+1)` is a sum of words repeating some `oᵢ`, so `0`; `1` not nilpotent in `R ≠ 0` | true | none |
| 4.2 residue functor exact (new) | short exact sequence of finite projective `R`-modules | it splits, so `−⊗K` keeps it exact; supplier §4.4: values dualizable, hence finite projective | true | none |
| 4.2 `ω(Y)⊗K ≠ 0` (new) | `Y ≠ 0` in a rigid abelian category with `End(𝟙) = k` | evaluation nonzero (else `id_Y = 0` by a triangle identity); image a nonzero subobject of the simple unit; `ω(𝟙)⊗K = K` is a quotient of `ω(Y^∨⊗Y)⊗K` | true | none |
| 4.2 bound `length(X^n) ≤ N^n` (new) | `X = k^{1|1}`, `n = 1, 2, 3` | total dimension `N = 2`: `dim X^n = 2, 4, 8`, lengths `2, 4, 8`; the superdimension `0` would give bound `0`, false; README says "total even-plus-odd" | true | N01 |
| 4.2 Bell numbers exceed `N^n` | `N = 2`, `n = 0..7`; general `N` | `B_n = 1,1,2,5,15,52,203,877`, `2^n = 1,2,4,8,16,32,64,128`, `B_5 > 2^5`; `B_n ≥ (N+1)^(n−N−1) > N^n` for large `n` | true | none |
| 3.2 form-family Weyl dimension (changed) | `Sp₂`, weight `m`; `SO₃`, weight `m` | product formula: `(m+1)/1 = m+1`; `(2m+1)/1 = 2m+1`; classical dimensions `m+1`, `2m+1`; theorem needs `K` algebraically closed of characteristic zero, as the Conventions give | agree | none |

The rows for the untouched statements stand as in the previous review, of `592023e`.

- Source locators checked against the text: 1 new one could not be opened (Deligne 2002, see below); EGNO Remark 9.12.6 and Theorems 9.12.10, 9.12.13 stand as read in the previous review.
- Library declarations opened at the pin: `TauCeti.finrank_eq_prod_coweightPairing_div` (`TauCeti/Algebra/Lie/HighestWeight/Weyl/Dimension.lean`), in namespace `TauCeti`, with `[CharZero K] [IsAlgClosed K] [IsKilling K L]` and a module generated by a highest weight vector.
- Cross-roadmap citations resolved: 5 rows above, all on main, all state what is used.
- Automatic checks: all passed on this head; the dependency check is clean. `Suggested.lean` elaborates with no message; it declares nothing, so there is no signature to compare and no one-tactic probe to run.
- Headlines: unchanged; none is statable at the pins (no partition category, no varying-size or oriented Brauer category), and the docstring now says so headline by headline.
- Pull request text: the description states the new growth target, its route and the distinguished dimension suppliers; "ten numbered sections" matches §§0.1–4.2; nothing contradicts the head.

Source independence: changed passages only; 3 passages compared with 2 sources (EGNO Remark 9.12.6; TannakianCategories §4.4 as the restatement of Deligne 2002), none shared; largest share EGNO, 24 of 35 locators; the diff adds, removes and reorders no layer, so the contents comparison stands: independent. Deligne 2002 and Deligne 2007 were not read.

Research link: The four categories are those of Deligne–Milne 1982 and Deligne 2007; Layer 3 states results of Comes–Ostrik 2011 and Comes–Wilson 2012, Layer 4 the specializations to supergroups, and §4.2 the failure of the growth condition of Deligne 2002. Rests on the README's references and on EGNO §9.12, Comes–Ostrik and Comes–Wilson as read.

## Not verifiable

- Deligne, Catégories tensorielles (2002), Proposition 0.5 and the proof of 4.5: not opened; both locators agree with the ones TannakianCategories §4.4 on main gives for the same statements, and the odd-ideal step was checked by computation.
- Deligne, La catégorie des représentations du groupe symétrique S_t (2007), §8.3: no legal copy read; confirmed only through Comes–Ostrik's reference before their Definition 6.7.

## Source issues

- none

## For the human reviewers

- **Licence / authorship.** The pull request's description states the text was written "aided by Muse Spark and Codex", that no Lean ran locally, and gives the contributor's e-mail address; the README does not carry that line.
- **Not tested.** Deligne 2007, the primary source for the symmetric-group category and its universal property, could not be read; §2.1 was checked by computation and against Comes–Ostrik only.
