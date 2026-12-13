# Review of ComplexMultiplicationAndExplicitReciprocity (pull request #5277 at 3d2f4bb)

**Verdict:** accepted

**Summary.** An incremental re-review of the 68 lines changed since `dee488e`. Accepted: there is no finding. The change is the merge of `main`: in the README, twelve lines replace former supplier labels by the ids the suppliers' headings now carry (ImaginaryQuadraticClassNumber §H3.1 → §3.1 in eleven lines, ModularCurves §§1A–1D and 2D → §§1.1–1.4 and 2.4, "A5/A6" → "AbelianSchemesAndArithmeticModuli Layers A5–A6"), and the generated progress and status files are refreshed; no statement, hypothesis, source locator or Lean declaration changes, and every new label resolves to the section the old one named. Three format notes on text this pull request does not write, none blocking; nothing is left for a human to decide.

## N01 — Untouched text: README, §1.2 "Serre tensoring by a CM ideal", line 154: `cmSerreTensor M A` is in code font but is declared nowhere

`Suggested.lean` has no declaration of that name, so a reader takes a proposed name for a declaration. "Which we call the CM Serre tensor", or dropping the code font, would do.

## N02 — Untouched text: README, lines 79 and 107 (§0.2) and 158 (§1.2): three sentences use a target's title as a lower-case noun phrase

"a non-galois quartic CM type and its reflex supplies …", "the conductor-three Gaussian order is the actual subring …" and "The injectivity argument of serre tensoring by a CM ideal applies" would read correctly with the title quoted or capitalised as in its heading.

## N03 — The README now cites the same supplier sections under two labels

After the merge of `main`, eleven lines cite "ImaginaryQuadraticClassNumber §3.1" while fifteen other places (for example the Dependencies of Layers 1, 2 and 3, lines 246, 402 and 475, and §3.1, line 408) still write "§H3.1"; likewise §1.1 (line 131) has "ModularCurves §§1.1–1.4 and 2.4" and the Layer 1 Dependencies (line 246) "§§1A–1D, 2A, 2D–2E". Both forms resolve (ImaginaryQuadraticClassNumber, Conventions item 9, "Former numbering"; ModularCurves, "Labels used by other roadmaps"), so nothing is broken; this text is `main`'s, not this pull request's. One label per section would read better when the README is next revised.

## Previous findings

The previous report had no finding (R) and no small correction; its format notes and question are accounted for here.

- N01 — not repaired: `cmSerreTensor M A` still stands in code font at line 154; untouched text, carried as N01.
- N02 — not repaired: the three lower-case title phrases still stand at lines 79, 107 and 158; untouched text, carried as N02.
- Question (the note "edit twelve of them") — settled: the description now says that #4629 "edits four of them" and that #4628 is on `main`, merged into this pull request; the commit list of this head contains #4628's commit.

## Verified sound

The diff since `dee488e` changes no statement of this folder: its 24 README diff lines are 12 changed lines, each a label substitution inside a `*Needs:*` clause; PROGRESS.md and STATUS.md are generated reports. The rows are for the statements the changed citations serve and for what the title and description state.

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §3.3, class polynomial of the Gaussian order (changed `*Needs:*`, line 465, cites ImaginaryQuadraticClassNumber §3.1) | `D=−4`; `D=−3` | `D=−4`: one primitive reduced form `(1,0,1)`, root `i`, `j(i)=1728`, `H=X−1728`, `Pic` trivial as §3.1's dictionary gives; `D=−3`: `(1,1,1)`, `j=0`, `H=X` | Pass | None |
| §5.3, coefficient bound (changed `*Needs:*`, line 671) | `D=−4`, `D=−3` | `|1728| ≤ 1+e^{2π}+2114.567 ≈ 2651.1`; `0 ≤ 1+e^{π√3}+2114.567 ≈ 2346.3`; constant coefficient is the product of roots, bound is `∏(1+M)` | Pass | None |
| The label substitutions of the twelve changed lines | each old label against the supplier's own table of former labels | H3.1 → §3.1 (Conventions item 9; heading title unchanged, old anchor kept as an anchor line); 1A–1D → 1.1–1.4, 2D → 2.4 (table rows "Layer 1A…1D", "Layer 2D"); A5, A6 are layer headings | Pass | None |
| Description: "README files (24) and five Lean files" | name list of the diff against `main` at this head | 28 files: 24 READMEs, 4 Lean; the fifth (EllipticCurveModularityTotallyReal) changes in commit `5ae70eb`, after this head | describes a later head | None (see Not verifiable) |
| Title "47"; description row "§1.4, §1.6, §4.6"; "§1.4 is followed by §1.6" | distinct `gap:` tokens, merge base against head; headings of this folder | removed 12+2+13+3+3+4+8+2 = 47; folder diff against `main`: 74 insertions, 2 deletions, three headings added, none removed | Pass | None |

The rows for the untouched statements (the two headline theorems, §2.2 and the Checks of §§1.4, 1.6, 4.6) stand as in the previous review, of `dee488e`.

Supplier citations of the sections the diff changes, one row per section and roadmap cited (the note says which the diff touches; the others are unchanged since `dee488e` and were resolved again on main, by heading and subject):

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | ImaginaryQuadraticClassNumber §3.1 | yes, "3.1 Modular functions and the imaginary-quadratic CM dictionary" | yes: the CM dictionary and ideal-class action on CM `j`-values | changed label; former H3.1, same heading title |
| 1.1 | ModularCurves §§1.1–1.4 and 2.4 | yes: Weierstrass models, points dictionary, variable changes, group law; Picard duality and comparison of the duals | yes: models, variable changes (twists) and duals of isogenies | changed label; former 1A–1D, 2D by the supplier's label table |
| 1.1 | EllipticCurves Layers 1 and 5 | yes: "Layer 1: isogenies, the dual, the invariant differential, and formal groups", "Layer 5: twists" | yes: isogeny degree and invariant differential; quadratic twists with their cocycle | untouched citation |
| 1.1 | AlgebraicCurves §12C | yes, "12C Morphisms and the anti-equivalence" | yes: curve morphisms from function-field maps, used to transport the equation-level isogeny | untouched citation |
| 1.1 | AbelianSchemesAndArithmeticModuli A1.6 and A6.1 | yes: "A1.6 Relative elliptic equivalence", "A6.1 The degree of a homomorphism" | yes: Weierstrass curve ↔ abelian scheme of dimension 1; degree of the descended isogeny | untouched citation |
| 2.3 | AbelianSchemesAndArithmeticModuli A5 and Layers A5–A6 | yes: "Layer A5: Complex uniformization and families", "Layer A6: Arithmetic Hom and exports" | yes: polarized complex tori and their isomorphisms; only the roadmap's name is added to "A5/A6" on line 361 | changed on line 361 |
| 2.3 | ClassFieldTheory Layer 12 | yes, "Layer 12: separate arithmetic global existence, the norm index, and the global correspondence" | yes: open idele subgroups ↔ abelian extensions, inclusion-reversing, as the fixed-field step uses | untouched citation |
| 2.3 | GlobalNumberFields Layers 7 and 11 | yes: "Layer 7: congruence subgroups and the ray-class dictionary", "Layer 11: orders and Picard groups" | yes: ideal/idele ray-class comparison; orders and their Picard groups | untouched citation; completed roadmap |
| 2.3 | ImaginaryQuadraticClassNumber §H3.1 | yes, as §3.1 (the supplier's label table maps H3.1 to 3.1) | yes: the arithmetic modular function field, its action and evaluation for `g=1` | untouched line 333 keeps the former label: N03 |
| 2.3 | ModularCurvesPartII §§3.14 and 6.1 | yes: "3.14 Open modular uniformization with the specified level", "6.1 Compact analytic–algebraic modular comparison" | yes: the analytic–algebraic comparison at level `N` | untouched citation |
| 2.3 | ShimuraVarieties §5.0 and §§8.1–8.3 | yes: "5.0 Rational polarized Siegel moduli"; "8.1 Canonical algebraic level tower", "8.2 Right translation laws on the algebraic tower", "8.3 Finite level maps and effective deck groups" | yes: Siegel moduli over ℚ and the level tower with its adelic translations | untouched citation |
| 3.1 | ImaginaryQuadraticClassNumber §3.1 | yes | yes: `j` of the root of a reduced form determines the lattice class | changed label on line 412; line 408 keeps "§H3.1": N03 |
| 3.1 | IntegralLattices B5 | yes, bold unit "B5. Reduction of forms, and the class number" of Layer B | yes: finiteness and the complete list of primitive reduced forms of discriminant `D < 0` | untouched citation; the active roadmap, not the completed folder of that name |
| 3.3 | ImaginaryQuadraticClassNumber §3.1 | yes | yes: `Pic(O)` ↔ lattices, class action on `j`-values | changed label; value recomputed above |
| 3.3 | GlobalNumberFields Layer 11 | yes, "Layer 11: orders and Picard groups" | yes: the order `ℤ[i]` and its Picard group of order 1 | untouched citation |
| 4.2 | ImaginaryQuadraticClassNumber §3.1 | yes | yes: the elliptic CM dictionary for the imaginary quadratic case | changed label |
| 4.2 | ArithmeticGaloisRepresentations §§1.3, 1.12, 2.1–2.5, 3.1–3.5, 5.1, 5.3, 6.1–6.4 | yes: every heading present (induction from open subgroups; restriction and induction; decomposition groups to local factors; conductors to conductor–discriminant; Frobenius density and recognition; Tate module to coefficients and images) | yes: induction, local factors, conductors, density and Tate modules as the L-factorization and induction statements use them | untouched citation |
| 4.2 | AutomorphicGaloisRepresentations §§1.5 and 7.3 | yes: "1.5 Rank-two newform realisation", "7.3 The fixed-eigenform compatible family" | yes: the Galois representation of a newform and its compatible family | untouched citation |
| 4.2 | GL2AutomorphicRepresentationsAndTransfer R17.4.16 | yes, "R17.4.16 Quadratic automorphic induction" | yes: automorphic induction from a quadratic extension | untouched citation |
| 4.2 | GlobalNumberFields Layers 9 and 11 | yes: "Layer 9: Hecke and ray class characters", "Layer 11: orders and Picard groups" | yes: Hecke characters with conductors and local components; orders | untouched citation |
| 4.2 | NeronModelsAndSemistableAbelianVarieties §§5.3i and 5.6 | yes: "5.3i Comparison with Mathlib's local polynomial", "5.6 The local Euler polynomial at bad places" | yes: the local Euler polynomial at bad places and its comparison with `LocalEulerPolynomial` | untouched citation |
| 5.1 | ImaginaryQuadraticClassNumber §3.1 | yes | yes: lattices with endomorphism ring `O_f` ↔ `Pic(O_f)` and the class action | changed label on line 609 |
| 5.1 | EllipticCurves Layers 1–4 | yes: Layers 1 (isogenies), 2 (torsion, Weil pairing, Tate module), 3 (finite fields), 4 (local fields, reduction) | yes: endomorphisms and degrees, Tate modules, ordinary/supersingular and Frobenius, reduction | untouched citation |
| 5.1 | AbelianSchemesAndArithmeticModuli A4.5, A4.CR.7.2 and A6.10 | yes: "A4.5 Barsotti–Tate groups", "A4.CR.7.2 Crystalline Dieudonné theory", "A6.10 The characteristic polynomial and the trace" | yes: `p`-divisible groups, their Dieudonné modules, characteristic polynomials of endomorphisms | untouched citation |
| 5.1 | CrystallineCohomology CR.4.7 | yes, "CR.4.7 The crystalline comparison, Frobenius, slopes and the Nygaard filtration" | yes: the slope decomposition | untouched citation |
| 5.1 | FiniteFlatGroupsAndIntegralPadicHodgeTheory R07.2.15 and R07.2.16 | yes: "R07.2.15 Integral consequences of the Dieudonné–Manin classification", "R07.2.16 Slopes, Newton polygon and a-number of a Dieudonné module" | yes: the classification and the slope sequence | untouched citation |
| 5.1 | GeometryOfNumbersAndQuadraticArithmetic §2.8 | yes, "2.8 Quaternionic hermitian lattices" | yes: maximal quaternion orders and their lattices | untouched citation |
| 5.1 | GlobalNumberFields Layers 8 and 11 | yes: "Layer 8: finite extensions of adeles and ideles", "Layer 11: orders and Picard groups" | yes: norms of ideals and ideles; quadratic orders and conductors | untouched citation |
| 5.1 | ModularCurvesPartII §§3.14 and 6.1 | yes, as for 2.3 | yes: the analytic–algebraic comparison | untouched citation |
| 5.1 | NeronModelsAndSemistableAbelianVarieties §§1.5, 1.8 and 5.1 | yes: "1.5 The group law and extension of homomorphisms", "1.8 Abelian schemes are Néron models", "5.1 Néron–Ogg–Shafarevich" | yes: extension of homomorphisms, the abelian-scheme comparison, the good-reduction criterion | untouched citation |
| 5.1 | QuadraticFormInvariants Layer 2 | yes, "Layer 2: quaternion algebras and the four-fold splitting criterion" | yes: quaternion algebras and split-or-division | untouched citation |
| 5.1 | SerreWeightAndLevelOptimisation §2.6 | yes, "2.6 Bad-fibre torus character interface", which holds the paragraph "Deuring–Eichler supersingular comparison" | yes: endomorphism rings of supersingular pairs as Eichler orders | untouched citation |
| 5.1 | ShimuraVarieties §§5.4–5.11 | yes: eight headings, "5.4 Rank-one rational CM Tate module" to "5.11 Polarization and level in CM reciprocity" | yes: includes "5.8 Shimura–Taniyama Frobenius calculation", which line 619 specializes | untouched citation |
| 5.2 | ImaginaryQuadraticClassNumber §3.1 | yes | yes: `Pic(O_f)` and its action, for the horizontal isogeny graph | changed label on line 649 |
| 5.2 | EllipticCurves Layers 1 and 3 | yes, as for 5.1 | yes: isogenies; ordinary and supersingular curves over finite fields | untouched citation |
| 5.2 | GeometryOfNumbersAndQuadraticArithmetic §2.8 | yes, as for 5.1 | yes | untouched citation |
| 5.2 | GlobalNumberFields Layer 11 | yes | yes: orders, conductors, Picard groups | untouched citation |
| 5.2 | QuadraticFormInvariants Layer 2 | yes, as for 5.1 | yes | untouched citation |
| 5.2 | SerreWeightAndLevelOptimisation §2.6 | yes, as for 5.1 | yes: the level-pair (Eichler order) form | untouched citation |
| 5.3 | ImaginaryQuadraticClassNumber §3.1 | yes | yes: CM `j`-values as roots of the class polynomial, for the CM application of the bounds | changed label on lines 671, 675, 679 |
| 5.3 | IntegralLattices B5 | yes, as for 3.1 | yes: the reduced forms the coefficient bound is a product over | untouched citation |
| 5.4 | ImaginaryQuadraticClassNumber §3.1 | yes | yes: the class action on CM `j`-values | changed label on line 701 |
| 5.4 | GlobalNumberFields Layer 11 | yes | yes: orders and conductors | untouched citation |
| 5.5 | ImaginaryQuadraticClassNumber §3.1 | yes | yes: the Picard orbit of CM `j`-values | changed label on line 730 |

- Source locators read against the text: 0. The diff changes no source locator; the sampled targets it touches (§§1.1, 2.3, 4.2, 5.1, 5.2, 5.3) change only in a supplier label, checked above.
- Library declarations opened at the pin: 0 new; `Suggested.lean` is unchanged since `dee488e` and elaborates with `sorry` warnings only (lines 72 and 95).
- Cross-roadmap citations resolved: 12 changed lines with 3 distinct changed targets, in 11 rows, and the untouched citations of the same sections in 33 rows, 44 rows in all, each found on main (table above). No changed line outside the folder names this roadmap; nothing changes outside `TauCetiRoadmap/`.
- Automatic checks: all passed. Dependency check output: `depcheck: 35 roadmaps, 159 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.
- The README as a record: against `main` the folder's diff is the pull request's own 74 insertions and 2 deletions (§§1.4, 1.6, 4.6 and their list lines); no heading removed or retitled, no Lean declaration changed.
- Overlap check: read NonordinaryCMSpecialValues, ComplexMultiplicationAndExplicitReciprocityPartII, EllipticCurveModularityPartIIGL2TypeAbelianVarieties; nothing shared. #4629 conflicts in this README; the description lists it under "Also changed by" with the rule that the second to merge is rebased on the first. SmoothRepresentationsOfLocalGroups §SR.5.4 is added by this pull request and by #4856: the second to merge renumbers its addition and its citations (not this folder's section).

Source independence: changed passages only; 0 passages compared with 0 sources, since the diff changes supplier labels and generated files only; none shared. Largest share MilneCM, 18 of 74 locators by the earlier count; arrangement not compared, since the diff adds no layer.

Research link: §4.6 is the step of Burungale–Tian (BT, arXiv 2025, Annals 2026, proof of Theorem 1.1) from a CM curve over `K` to two theta newforms for the rank-zero `p`-converse; Layers 2–3 state explicit Shimura reciprocity. Rests on the README's References and on BT, read at p.6 in an earlier review.

## Not verifiable

- The description's "five Lean files" and its sentence on `EllipticCurveModularityTotallyReal/Suggested.lean` describe the pull request two commits after the head reviewed here (through `5ae70eb`); at `3d2f4bb` four Lean files differ from `main`. Not raised as a correction, since the later commit makes the sentence true; that commit is not reviewed here.
- The locators of the seeded sample were not re-read: no source locator lies in a changed passage.
- The description's statements about other folders were read only where they name this README; they are for those folders' reviews.

## Source issues

- none

## For the human reviewers

- none
