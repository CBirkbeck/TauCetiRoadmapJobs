# Review of BraidedFusionAndModularData (pull request #7707 at 5dd7727)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 122 changed lines since `a9661a8`. The change is the new §1.5 (invertible objects, tensor automorphisms of the identity, pivotal structures), its clause in the opening overview, its supplier and reference lines, and three `sorry`'d theorems; every statement and Check of §1.5 was recomputed on examples, its five source locators were read in the sources, its four supplier sections and three library declarations were opened, and the file elaborates. No finding: the folder is accepted. Two small corrections and two format notes, none blocking; nothing is left for a human to decide.

## C01 — The description says #6418 conflicts at the end of `Suggested.lean`; it does not

The description says of #6418 that the two pull requests "conflict textually in the last sentence of the opening overview, in the reference list and at the end of `Suggested.lean`". The first two places are right. In `Suggested.lean`, #6418 rewrites three lines of the module docstring and inserts its declarations in the middle of the file (after lines 124 and 125 of the file on `main`), while this pull request appends after the last line; a three-way merge of the file on `main`, this head and the head of #6418 is clean. The sentence would be right as "…they conflict textually in the last sentence of the opening overview and in the reference list." The statements about #6845, #6762 and #6759 agree with what the heads show.

## C02 — The sphericity half of the overview's headline is in `Suggested.lean` only through the centre

The overview states that a nondegenerate braided fusion category with no nontrivial invertible object "has at most one pivotal structure, and that one is spherical". `Invertible.subsingleton_pivotalCategory` states the first half under exactly those hypotheses; the second half appears only as `Invertible.sphericalCategory_of_center`, whose hypothesis is on the invertible objects of `Center C`. The nondegenerate case follows from it, but only through the equivalence of 1.2 (the invertible objects of `Z(C) ≃ C ⊠ C^revBraided` are pairs of invertible objects of `C`), so the acceptance test does not state the sentence the overview leads with. The direct statement elaborates at the pins with the binders of the block: `[BraidedCategory C] [PivotalCategory C]`, the hypotheses `hC` and `hinv` of `subsingleton_pivotalCategory`, conclusion `SphericalCategory C`. It would be worth adding beside the other three.

## N01 — The module docstring of `Suggested.lean` describes two blocks; the file now has three

Lines 14–15 say "The numerical block over ℂ and the GeneralField block over k state README §§1–3". The `Invertible` block for §1.5, which assumes no pivotal structure, is not mentioned; a clause naming it would keep the docstring a description of the file.

## N02 — The three Lean names of §1.5 do not appear in the README

§3.3 names its Lean counterparts; §1.5 names none. A line after its statements naming `Invertible.exists_doubleBraiding_eq`, `Invertible.subsingleton_pivotalCategory` and `Invertible.sphericalCategory_of_center` would let each prose statement be matched to its formal one.

## Previous findings

The previous report (of `b6f4522`) had no finding. Its small corrections and format notes:

- C01 (the description's conflicts with #6418 omit the opening overview) — repaired: the description now reads "conflict textually in the last sentence of the opening overview, in the reference list and at the end of `Suggested.lean`"; the last clause is C01 above.
- C02 (fingerprint changes not classified) — repaired; see D01 below.
- N01 (module docstring names two blocks) — not repaired; written again as N01.
- N02 (Lean names absent from the README) — not repaired; written again as N02.

Since `b6f4522` the head merged `main` (which brought §§1.3, 1.4 and 3.4, reviewed when they merged) and renumbered the new section from 1.3 to 1.5; its text and its three Lean statements are otherwise identical, line for line, to those the previous review read.

## Deferred findings

- D01 — resolved: the pull request now carries `goals/fingerprint-changes/BraidedFusionAndModularData-40e530d0.toml`, classifying all 17 transitions as editorial; the check reads it so.

## Verified sound

| statement | instances tried | values on each side | result | change |
|---|---|---|---|---|
| 1.5 half-braidings on the unit: `Aut_⊗(id_C) ↪ Inv(Z(C))`, image = kernel of `Inv(Z(C)) → Inv(C)` | `Vec(C₂)`; `Vec(S₃)`; Fibonacci | `C₂`: 2 characters; `Inv Z` = 4, kernel 4/2 = 2. `S₃`: 2 characters; `Inv Z` = 2, all over `𝟙`. Fibonacci: 1 and 1 | holds; scalars on `𝟙` commute with every half-braiding, so the map is injective | none |
| 1.5 double braiding: `α : Inv(C) → Aut_⊗(id_C)`, kernel = transparent invertibles | semion; symmetric `Rep(C₂)`; toric code | semion `α(s)_s = −1`, kernel 1; `Rep(C₂)` α ≡ 1, kernel 2 = all; toric code kernel 1 of 4 | holds; README's `Y ⊗ X` side and the source's `X ⊗ Y` side give the same α by naturality of β | none |
| 1.5 nondegenerate case: α an isomorphism; route `a = α(Z)⁻¹ = α(Y)` | semion; Ising; `Rep(C₂)` | semion 2 = 2; Ising `Inv` = 2, `U` = `C₂`, 2 characters; `Rep(C₂)`: 2 = 2 but α trivial. Route: half-braiding of `Y ⊠ Z` is `β_(Y⊗Z,X)` after `Y ⊗ Z ⊗ α(Z)_X⁻¹` | holds; hexagon and unit naturality recomputed | none |
| 1.5 perfect pairing `Inv(C) × U → kˣ` | toric code; `Rep(C₂)` | toric code: sign matrix on (e,m) `[[1,−1],[−1,1]]`, as 𝔽₂-form det 1; `Rep(C₂)`: identically 1 | perfect exactly in the nondegenerate case | none |
| 1.5 pivotal count: nondegenerate with a pivotal structure has `\|Inv(C)\|` of them | Ising; Fibonacci; `Vec(C₃)` with a nondegenerate form | Ising 2 = 2; Fibonacci 1 = 1; `Vec(C₃)`: 3 characters = 3 invertibles | holds | none |
| 1.5 `s_j` on a simple = ratio of the two dimensions; spherical iff `s_j = id` | PivotalSpherical 6.7 trace identity with `a = j_L`; `Vec(C₃)` twisted by a cubic character ω | identity gives `j ≫ jᘁᘁ = (d(L)/d(Lᘁ)) · radford`; `Vec(C₃)`: dims ω, ω⁻¹, ratio ω² ≠ 1, not spherical; trivial character ratio 1 | holds | none |
| 1.5 trivial `Aut_⊗(id_C)` ⇒ ≤ 1 pivotal structure, spherical; applies when `Inv(Z(C))` trivial | Fibonacci; `Rep(S₃)`; `Vec(C₃)` | Fibonacci: `Z = Fib ⊠ Fib^rev`, `Inv` trivial, 1 structure, spherical; `Rep(S₃)`: `Inv Z ∋ sgn`, hypothesis fails; `Vec(C₃)`: 9 invertibles in `Z`, fails, and has non-spherical structures | holds; hypothesis excludes the non-spherical example | none |
| Checks of 1.5 | Yang–Lee; Ising; `Rep(C₂)`; `Vec_k` | Yang–Lee `d² = d + 1`, conjugate root (1−√5)/2 ≈ −0.618; Ising σ: `d² = 2`, two structures differ by the sign character of `U = C₂`: ±√2, σ self-dual so both spherical | all four true; the `Rep(C₂)` Check separates nondegeneracy | none |
| Lean `exists_doubleBraiding_eq`, `subsingleton_pivotalCategory`, `sphericalCategory_of_center` | elaborated types read; one-tactic probes; `Rep(C₂)`, Ising, `Vec(C₃)` against hypotheses | all binders kept (`k`, finiteness, `Simple (𝟙_ C)`); `Rep(C₂)` fails `hC`, Ising fails `hinv`, `Vec(C₃)` fails the centre hypothesis; `PivotalCategory` takes `[RigidCategory C]` as a parameter, so `Subsingleton` compares pivotal isomorphisms only | README generality = Lean; `infer_instance`, `simp_all`, `exact?` close none | none |
| Overview clause | Fibonacci; Ising; `Rep(C₂)` | Fibonacci 1 structure, spherical; Ising has ψ and 2; `Rep(C₂)` degenerate | equals 1.5's deduction with the same hypotheses | C02 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §1.5 | PivotalSpherical §6.1 | yes, on main | yes: `doubleDualTrace`, its nonvanishing on simples, comparison with left and right dimensions | |
| §1.5 | PivotalSpherical §6.7 | yes, on main | yes: `radfordIso C`, the trace characterization on simples, `j ≫ jᘁᘁ ≫ (radfordIso C).inv` monoidal | |
| §1.5 | PivotalSpherical §10.1 | yes, on main | yes: braided spherical finite semisimple ⇒ ribbon | used for "also ribbon" |
| §1.5 | FiniteTensorAndExactModuleCategories §0.4 | yes, on main | yes: simples of a finite Deligne product are `S_i ⊠ T_j` | supplier already cited by §0.2 |

- Source locators read against the text: 5, all of §1.5 (DGNO Lemma 3.31 and proof, DGNO lines 1279–1293; DGNO §3.3.4 and (47), lines 1272 and 1297; EGNO (8.96), line 12518; EGNO Exercise 9.2.5, line 14044; EGNO Exercise 4.7.16, line 4072). The other sampled sections are untouched by the change.
- Library declarations opened at the pin: `TauCeti.PivotalCategory.instTorsor` (CategoryTheory/Monoidal/Pivotal/Torsor.lean), `TauCeti.monoidalAutCharacterEquiv` (CategoryTheory/Monoidal/Grading/Classification.lean), `TauCeti.universalGradingGroup` (CategoryTheory/Monoidal/Grading/Universal.lean), `TauCeti.PivotalCategory` (CategoryTheory/Monoidal/Pivotal/Basic.lean), `TauCeti.SphericalCategory` (CategoryTheory/Monoidal/Pivotal/Spherical.lean). None of the three new theorems is in the pinned libraries.
- Cross-roadmap citations resolved: the 4 rows above, on main.
- Elaboration: `lake env lean` on `Suggested.lean` gives 18 `sorry` warnings and nothing else; three probe copies (one tactic each) and one copy with the statement of C02 also elaborated.
- Automatic checks: every check passed at this head. Dependency check: `depcheck: 169 roadmaps, 1168 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against a9661a85789d (CYCLE, UNRESOLVED and HELD block)`. No supplier gap; nothing changed outside the folder but the pull request's own fingerprint record; `metadata.toml` has `core = true`; no layer or item of the README at the merge base removed, retitled or renumbered.
- Fingerprints: 17 transitions, all recorded and read as editorial; the diff touches the opening overview, the new §1.5, one sentence of the PivotalSpherical contract and the [DGNO] reference entry, and no statement of the 17 units, so editorial is right.
- Downstream use: the isomorphism `Inv(C) ≅ Aut_⊗(id_C)` for nondegenerate `C`, 5 clauses: braided fusion over `k` → Mathlib and Tau Ceti classes of the `Invertible` block; nondegeneracy → transparent-simple hypothesis (§0.1); invertible object → tensor inverse; `Aut_⊗(id_C)` → Mathlib `NatTrans.IsMonoidal`, `TauCeti.monoidalAutCharacterEquiv`; factorizability for surjectivity → §1.2.
- Overlap check: read PivotalSpherical (main), ModularCategoryCongruenceAndGalois (main) and this roadmap at the head of #6418; the isomorphism `Inv(C) ≅ Aut_⊗(id_C)` is also in §4.6 of #6418, for pseudo-unitary modular categories over ℂ with its S-matrix formula: owner of the general statement is §1.5 here, the description names #6418 and the order (the second to merge is rebased and §4.6 cites §1.5). Radford isomorphism: PivotalSpherical §6.7; torsor of pivotal structures: Tau Ceti. Nothing else shared.
- Filed text: none found.

Source independence: changed passages only; 7 passages (the overview clause, the four paragraphs of §1.5, one docstring, the reference entry) compared with 2 sources (DGNO §3.3.4; EGNO §8.22, Exercises 4.7.16 and 9.2.5), none shared; the surjectivity route of §1.5 is the README's own and differs from the source's grading argument. Largest share of the locators: EGNO. Contents not compared: no layer added, removed or reordered.

Research link: §1.5 is the duality between invertible objects and the universal grading of a nondegenerate braided fusion category, Drinfeld–Gelaki–Nikshych–Ostrik (2010) Lemma 3.31 and Etingof–Gelaki–Nikshych–Ostrik (2015) Lemma 8.22.9, used in the structure theory of braided fusion categories (DGNO §3.3) and, with the Radford isomorphism, for pivotal structures of Galois conjugates such as Yang–Lee. Rests on the README and DGNO §3.3.

Scope: mainstream mathematics — §1.5's headline is Lemma 3.31(iii) of Drinfeld–Gelaki–Nikshych–Ostrik, Selecta Math. (N.S.) 16 (2010), 1–119 (venue checked in the Crossref record by the previous review), also Lemma 8.22.9 of Etingof–Gelaki–Nikshych–Ostrik, AMS Surveys 205 (2015), where the pivotal deductions' inputs also appear. No cited author matches the pull request's author.

## Not verifiable

- The exact places of the README conflicts with #6845 and #6762 named in the description: the files in conflict were confirmed, the individual hunks were not, because those heads branch from an older `main` than the one this head merged.

## Source issues

- **Misprint** in DGNO at the proof of Lemma 3.31, printed p. 28: the source says "Lemma 3.27" gives `(C_pt)′ = C_ad`; it should be Corollary 3.27; affects nothing.
- **Misprint** in EGNO at the proof of Lemma 8.22.9: the source says "Lemma 8.22.8" gives `(C_pt)′ = C_ad`; it should be Corollary 8.22.8; affects nothing.

## Filed text

Filed text: none found.

## For the human reviewers

- none
