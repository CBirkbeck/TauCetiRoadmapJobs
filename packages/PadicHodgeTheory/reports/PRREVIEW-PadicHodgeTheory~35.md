# Review of PadicHodgeTheory (pull request #6292 at 17bb72a)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 20 changed lines since `c50442c`. I checked the new §3.8 statement by statement and Check by Check: the stability of the semistable, potentially semistable and geometric conditions on Galois representations of number fields under direct sums, tensor products, duals and subquotients and under finite restriction, and the test of a group-valued representation on one faithful representation. I also checked its five supplier citations, the direction of supply and the elaboration. Every statement and all three Checks are true as written. Accepted, with three small corrections and no blocking point: §3.8 carries no source locator, the scope and the supplier contract credit §3.8 with a restriction statement that ArithmeticGaloisRepresentations §2.10 proves, and the description calls §3.8 a section of definitions. Nothing is left for a human beyond the final approval.

## C01 — Section 3.8 states three theorems without a source locator

Every other section of Layer 3 puts a locator at its claims. §3.8 (line 721) has none, so a reader who wants to check the group-valued test against the literature has only the sketch. The local input comes with a locator through §3.1 (BC, Thm. 5.2.1). The step that a faithful representation generates every representation of `G` under direct sums, tensor products, duals and subquotients is a standard theorem, and ReductiveGroups Layer 1 already gives a locator for it: Milne, *Algebraic Groups*, Theorem 4.14, p. 88, which it cites "for the generation of all representations from a faithful one". One option is to cite that locator after the group-valued clause. Another is to say in one sentence that the global statements are derived from §3.1 and the sections in the needs line.

## C02 — The scope and the supplier contract credit §3.8 with a restriction statement that ArithmeticGaloisRepresentations §2.10 proves

The Scope (line 1540) lists among Layer 3's own results "the stability of the semistable and geometric conditions … under tensor operations and finite restriction". The contract From ArithmeticGaloisRepresentations (line 1633) first has §§2.2, 2.10 and 5.13a supply the predicates "with their restriction statements", then says "§3.8 proves their stability under tensor operations and finite restriction". Section 3.8 does not prove that restriction preserves semistability. It cites ArithmeticGaloisRepresentations §2.10 for that ("which preserves semistability"), and §2.10 proves it in its first paragraph. Section 3.8's own restriction result is the one for geometric representations: restriction preserves geometricity and detects it. As written, the contract sentence assigns one statement to both roadmaps. In both places, the text would be accurate as "under tensor operations, and of the geometric condition under finite restriction".

## C03 — The description calls the new sections definitions, but PadicHodgeTheory §3.8 defines nothing

The description says that the pull request "adds 38 sections of definitions" and that "each new section states the definition in the generality those papers use". Its table lists PadicHodgeTheory "3.8 semistable and geometric representations of number fields". At this head, §3.8 takes all three predicates from ArithmeticGaloisRepresentations §§2.10 and 5.13a and states only theorems about them. A reader of the table would look for a definition here. The row would be accurate as "3.8 stability of the semistable, potentially semistable and geometric conditions under tensor operations and finite restriction, and the test of a group-valued representation on one faithful representation (theorems on the definitions of ArithmeticGaloisRepresentations 2.10 and 5.13a)". The opening sentence would then need to note that one of the 38 sections states theorems rather than a definition.

## Previous findings

- None to account for: the previous report on this folder was for another pull request and raised no finding, small correction or format note.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| §3.8: semistable is stable under ⊕, ⊗, dual and subquotients at `v ∤ ℓ` | `u = u' = [[1,1],[0,1]]` on inertia | `u⊗u' − 1 = N⊗1 + 1⊗N + N⊗N` with `N² = 0`: its cube is 0. Dual `(u⁻¹)ᵀ = [[1,0],[−1,1]]`, unipotent. | holds | none |
| the same at `v ∣ ℓ`, with `E`-linear operations | `E = ℚ_ℓ(√d)`; trace form on the basis `1, √d` | Gram matrix `diag(2, 2d)`, determinant `4d ≠ 0`, so the trace gives an equivariant `Hom_E(V,E) ≅ Hom_ℚℓ(V,ℚ_ℓ)`; `V⊗_E V'` is a quotient of `V⊗_ℚℓ V'` | holds | none |
| potentially semistable is stable under the same operations | `ρ` semistable over `F₁`, `ρ'` over `F₂` | Both are semistable over the compositum by §2.10's restriction clause; sum and tensor are formed there | holds | none |
| geometric is stable under the same operations | `⟨χ_ℓ⟩^s ⊕ ⟨χ_ℓ⟩^(−s)`, `s ∈ ℤ_ℓ∖ℤ`; the zero representation | Ram ⊆ {ℓ}, but not de Rham at ℓ (`⟨χ⟩^s χ^i` has infinite inertia image, `s+i ≠ 0`); zero representation is geometric | holds; Check 1 consistent | none |
| restriction preserves and detects geometricity, but not semistability | `η` of `ℚ(i)/ℚ`, `F' = ℚ(i)`, odd ℓ | Ram(η) = {2} ⊆ {2} ∪ Ram(η\|) = {2} ∪ ∅. `η(I₂) = {±1}` and `−1−1 = −2 ≠ 0`, so not unipotent. `η\| = 1` is semistable | holds; Check 2 true | none |
| one faithful `r` suffices for `G`-valued `ρ` | `G = GL_n`, right-regular action `(g·f)(x) = f(xg)` | The row span of `x_i1…x_in` is `≅ V` via `c ↦ gc`; `det^(−e)` is the character of `(Λⁿ V^∨)^⊗e`; `det^(−e)·E[x]_≤d` is a quotient of `⊕ V^⊗k ⊗ (V^∨)^⊗ne` | holds | none |
| the same, degenerate cases | trivial `G` with the zero (faithful) representation; `GL₂` with `r = det` | Trivial `G`: every `W` is a sum of units (`a = b = 0`), so geometric. `det` has kernel `SL₂`, not faithful, which is Check 1's case | holds | none |
| Check 3 | `η ⊗ η` | `η² = 1` is semistable; `η` is not (row above) | true | none |
| Scope (line 1540); contract From ArithmeticGaloisRepresentations (line 1633) | §2.10's first paragraph at this head | §2.10 proves restriction for semistability; §3.8 cites it and proves restriction only for geometricity | attribution overstated | C02 |
| headline `potentiallyMultiplicativeTwistReduction` | elaboration | File unchanged since the merge base; one `sorry` warning at line 70, no error | unchanged | none |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 3.8 | ArithmeticGaloisRepresentations §1.5 | yes (on main; line 535 at this head) | yes: finitely many objects and maps descend to one finite coefficient field | |
| 3.8 | ArithmeticGaloisRepresentations §2.2 | yes (on main; line 1514) | yes: `I_L = I_K ∩ G_L`, and `I_L = I_K` for unramified `L/K`; `Ram(ρ⊗ρ') ⊆ Ram ρ ∪ Ram ρ'`, `Ram(ρ^∨) ⊆ Ram ρ`; quotients | local inertia read at `I_Q` through §2.1, which §§2.10 and 5.13a need |
| 3.8 | ArithmeticGaloisRepresentations §2.10 | yes (added by this pull request; line 2294) | yes: `IsSemistable`, `IsPotentiallySemistable`, restriction, coefficient descent, the `η` Check | its needs line cites no PadicHodgeTheory section |
| 3.8 | ArithmeticGaloisRepresentations §5.13a | yes (added by this pull request; line 3799) | yes: `IsGeometric` for linear and `G`-valued `ρ` (every `r`); Checks on `⟨χ_ℓ⟩^s` and finite image | its mention of §3.8 is a consumer note, not a need |
| 3.8 | ReductiveGroups Layer 1 | yes (on main) | yes: the regular representation as the comultiplication coaction; faithful means a closed immersion into `GL(V)` | the embedding of `W` in `O(G)^dim W` is the coaction map |
| 3.8 | §§3.1, 3.3 (own) | yes | yes: the admissible tensor category with subobjects and quotients; de Rham functor commutes with finite extension; the `⟨χ⟩^s` Check | |
| Layer 3 Dependencies | the same five | yes | yes | |
| From ReductiveGroups | Layer 1 | yes | yes | |
| From ArithmeticGaloisRepresentations | §§1.5, 2.2, 2.10, 5.13a | yes | yes, apart from the attribution in C02 | |

- Changed passages read: §3.8 (lines 719–729), the Layer 3 Dependencies (line 737), the Scope (line 1540), and the contracts From ReductiveGroups (line 1617) and From ArithmeticGaloisRepresentations (line 1633). `Suggested.lean` is unchanged. The README at the merge base has 10 layers; none is removed or retitled, and no item is removed.
- Cross-roadmap citations resolved: 5 from §3.8, 2 of them to sections this pull request adds to ArithmeticGaloisRepresentations. The needs lines of that roadmap's §§2.10 and 5.13a cite PadicPeriodRings, NoncommutativeAndEquivariantIwasawa and ReductiveGroups, and no PadicHodgeTheory section, so there is no cycle.
- Library at the pins: neither library has a Galois-representation carrier, `B_dR`, `B_st` or a de Rham predicate. Mathlib has only `BDeRhamPlus`, in `Mathlib/RingTheory/Perfectoid/BDeRham.lean`. §3.8 is not statable at the pins and is not a headline.
- Automatic checks: all passed. Dependency check: `depcheck: 26 roadmaps, 131 edges, 0 problem(s)`, with no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `Suggested.lean` gives one warning, `declaration uses sorry` at line 70, and exits 0.
- Source locators: none added or changed. The README flags no locator as unverified, and no seeded-sample target lies in the changed or affected text.
- Overlaps: the head of the pull request on the automorphic roadmaps (#4856) also changes this README. It adds §8.5 and edits the same contract line 1633, so the conflict is textual and no id is shared. This pull request's merge-order paragraph lists it under "Also changed by": whichever merges second rebases. The other two pull requests that change this README merge cleanly. No id is dropped in either direction.
- The pull request's text: the PadicHodgeTheory row and the ArithmeticGaloisRepresentations bullet agree with this head, apart from C03. Every path changed outside this folder belongs to a roadmap folder the pull request lists as its own.

Downstream use: not run; this is a review of the change. §3.8 is not one of the roadmap's headline statements.

Overlap check: read FiniteFlatGroupsAndIntegralPadicHodgeTheory, PhiGammaModulesAndIwasawaCohomology, CohomologyComparisons, PadicPeriodRings, plus ArithmeticGaloisRepresentations and AutomorphicGaloisRepresentations. The predicates are owned by ArithmeticGaloisRepresentations §§2.10 and 5.13a. Their global stability is owned here (§3.8), and ArithmeticGaloisRepresentations hands it here explicitly. None of the others states it.

Source independence: changed passages only. 8 passages compared (the §3.8 statement, its needs line, three Checks, the Dependencies sentence, the Scope sentence and two contract sentences). None cites a source, so none could be set beside a source's text. No list, table or example set is taken over. Largest share: BC (Brinon–Conrad), cited about 67 times, then FO about 44, as in the earlier reviews. Arrangement not compared: the diff adds, removes or reorders no layer.

Research link: The headlines are Scholze's de Rham comparison with coefficients (S13, 2013) and the crystalline and semistable comparisons for proper smooth and semistable models (BMS1 among the sources). §3.8 adds the tensor stability of the global semistable and geometric conditions that ArithmeticGaloisRepresentations §§2.10 and 5.13a define. Rests on the README's Summary and References.

## Not verifiable

- Milne, *Algebraic Groups*, Theorem 4.14, p. 88: the locator offered in C01 is quoted from ReductiveGroups Layer 1; its text was not opened.

Automatic checks set aside as false positives: the listing of elaborated signatures reports a class named `and` at line 37 of `Suggested.lean`. That line is a line of the module docstring that begins with the word "class", and the file declares no such class.

## Source issues

- none

## For the human reviewers

- none
