# Review of QuantumEnvelopingAlgebras (pull request #8083 at 81f5fd4)
**Verdict:** accepted

**Summary.** The bilinearity repair resolves the previous presentation correction and introduces no new mathematical defect. The title and description accurately describe the change against main. Accepted with one carried small correction concerning untouched text and one optional format note, neither blocking; no new question requires a human decision.

## C01 — Untouched text: README §5.3 cites extraction lines that readers cannot locate in the paper

In `TauCetiRoadmap/QuantumEnvelopingAlgebras/README.md`, line 957 supplements Lemma 2.2 with “line 161”; line 978 similarly supplements Theorem 2.6 with “line 208”. These are extraction positions, not locators in McGerty's paper. A separate pull request could use Lemma 2.2, p. 4, and Theorem 2.6, p. 5, in the cited arXiv version. This carries previous C02; this pull request need not change those lines.

## N01 — The counterexample in the description would make a useful Check in §5.3

The rank-two witness for the parenthetical in `TauCetiRoadmap/QuantumEnvelopingAlgebras/README.md`, lines 967–969, is now explicit in the description. It could also be a Check: killing degree `−(α₁+α₂)` in the first family preserves the shorter relations but sends `1_λF₁F₂` to zero.

## Previous findings

The previous review had no P1 or P2 findings. Its other remarks are accounted for here:

- C01 — repaired: README line 958 now requires both generator families to be `R`-bilinear in `(u⁺, u⁻)`.
- C02 — not repaired: the extraction locators at lines 957 and 978 remain in untouched text; carried as C01 for a separate pull request.
- N01 — not repaired: the parenthetical at lines 967–969 remains without the proposed Check; the optional suggestion is retained as N01.

## Verified sound

Write `Bλ(x,y)=x1_λy` for the first generator family and `Cλ(y,x)=y1_λx` for the second.

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §5.3 bilinearity of both families | `A₁`, `R=ℚ(v)`, scalars `2,3`; addition `E+E` | `Bλ(2E,3F)=6E1_λF=6Bλ(E,F)`; `Cλ(3F,2E)=6F1_λE`; `Bλ(E+E,F)=2E1_λF` | agrees with multiplication | previous C01 repaired |
| §5.3 zero and additive inverses | `R=𝔽₂`, `v=1`; also the zero ring | `Bλ(E+E,F)=Bλ(0,F)=0=2Bλ(E,F)`; `Bλ(−E,F)=−Bλ(E,F)`; zero ring: both families vanish | no characteristic restriction needed | none |
| §5.3 scalar laws over a nonreduced ring | `R=ℚ[ε]/(ε²)`, `v=1` | `Bλ(εE,εF)=ε²E1_λF=0`; `Cλ(εF,εE)=ε²F1_λE=0` | no domain assumption needed | none |
| §5.3 transfer of integral-half relations | `A₁`, `v=1`, then characteristic two | `(E1_(λ+α))(E1_λ)=E²1_λ=2E^(2)1_λ`; modulo `2`, both sides are `0`, while `E^(2)1_λ` survives | coefficient transfers without division | none |
| PR description's shorter-presentation counterexample | `A₁×A₁`, `R=ℚ(v)`, `T` kills degree `−(α₁+α₂)` | `T(F₁F₂)=0`; `T(F₁)=F₁`, `T(F₂)=F₂`; fixed elementary generators give product `F₁F₂1_(λ+α₁+α₂)≠0` | linearity preserves the witness | optional N01 |

Rows for untouched statements stand as in the previous review of `95c17b0`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 5.3 | no other roadmap | — | — | unchanged needs: §§5.1, 3.2, 0.3 and McGerty2006 §2; each internal section exists |

- Sources: 1 locator reopened, McGerty2006 Lemma 2.2, p. 4, with its integral-form context on pp. 3–4; bilinearity follows from scalar-linear multiplication in the stated algebra.
- Library declarations: 0 newly needed; no Lean statement changed. Direct elaboration of `Suggested.lean` passed with exactly 16 `sorry` warnings and no other diagnostics; earlier signature checks stand.
- Affected uses: §5.3's `R`-linear sign comparison and Frobenius respect bilinearity; QuantumGroupsAtRootsOfUnity §1.7's coset comparison gains no weight-dependent coefficient. ReductiveGroups' sign-comparison citation and SpidersAndWebs §5.1's linear category use the same algebra.
- Automatic checks: all passed at this head, including the targeted build, dependency, section and supplier-gap checks. Independent dependency output: `depcheck: 159 roadmaps, 828 edges, 0 problem(s)`. Independent section output: `sections: 0 finding(s) against 72cb527babd6 (CYCLE, UNRESOLVED and HELD block)`.
- Full PR diff: 7 added and 3 removed README lines, no heading or Lean declaration changes, no supplier change and no outside edit except the authorized fingerprint record; `core = true`. The title and description state both repairs and the counterexample consistently.
- Fingerprints: §5.3 is recorded and read as `strengthened`; the added bilinearity and two-sided relations change the required presentation, so completion must not carry forward as editorial.
- Filed text: none found.

Overlap check: read KacMoodyPartII, QuantumGroupsAtRootsOfUnity and GenericQuantumGroupTensorCategories; the modified algebra remains owned by QuantumEnvelopingAlgebras §5.3, with consumers citing it. This repair adds no competing object or ownership change; the two other open changes to this folder merge cleanly.

Source independence: changed passages only: 1 passage compared with 1 source, McGerty2006 Lemma 2.2; the added bilinearity clause is mathematical terminology, with no copied exposition or reused material. Largest share remains McGerty2006, 22 of 104 source-key mentions (previous count); arrangement not compared because no layer changed.

Research link: 5.3 is Lusztig's quantum Frobenius for the modified form (Lusztig 1993, Chapter 35), rebuilt in the nondivisible case by McGerty (2010) through Hall algebras and extended on the halves to all roots of unity by Lentner (2014); QuantumGroupsAtRootsOfUnity uses its sign comparison. Rests on the README's statement of purpose and McGerty2006 §2.

Scope: mainstream mathematics — the change corrects 5.3 and adds no target. Headline sources: McGerty, Duke Math. J. 154 (2010), verified in the Project Euclid listing; Lusztig, J. Amer. Math. Soc. 3 (1990), and Andersen–Polo–Wen, Invent. Math. 104 (1991), verified on the scans' headers; Lusztig, Birkhäuser 1993, as the README gives it.

## Filed text

Filed text: none found.

## Not verifiable

- Lusztig1993 §31.1.3 remains settled as uncertified; its original presentation was not reopened.
- McGerty2006 was checked in arXiv version 4; its numbering was not compared with the Duke version.

## Source issues

- **Gap** in McGerty2006 at Lemma 2.2, p. 4: the source says the generators are indexed by elements of the halves without explicitly imposing bilinearity; it should specify linearity in each argument; affects a stated result.

## For the human reviewers

- none
