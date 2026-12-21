# Review of FreeGroupsAndLimitGroups (pull request #2221 at 3afa773)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 459 changed lines since `cc01c42`. The changed statements were tested on computed instances: the encodings of §§7.2–7.3, the repaired §7.10 argument, §§4.1, 4.11 (2), 6.5, 6.7, 7.11 and 11.6, and the six added or restated Lean headlines. The changed locators were read in IFT, GL-JSJ, Effective JSJ and RECOMP. There is no finding; four small corrections and one format note, none blocking, and nothing is left for a human to decide beyond the final approval.

## C01 — Statement (2) of §10.2 reads narrower in the README than `exists_isJSJ_abelian` and its source

In §10.2 (line 2325), the family `ℋ` is introduced in (1) as "a finite family `ℋ` of finitely generated subgroups", and (2) reuses it. The README then says "Statement (2) is `exists_isJSJ_abelian`". That declaration takes any `ℋ : Set (Subgroup G)`, which is also the generality of GL-JSJ Theorem 9.5, p. 91: a finitely generated torsion-free CSA group, freely indecomposable relative to any family of subgroups (GL-JSJ line 4406). A reader cannot tell which of the two generalities is the target. Would say in (2) "relative to any family `ℋ` of subgroups (GL-JSJ Theorem 9.5)"; the Lean statement needs no change.

## C02 — A paragraph of the description describes open pull requests that no longer change this folder

The description says: "Eight open pull requests also change this folder. These tree-wide revisions (#4172, #4186, #4189, #4349, #4355, #4396, #4628, #4629) carry one copy of main's README for it". Since then #4172 has merged into `main`, so the four passages of §§2.1 and 8.9 it changed are now main's text. Of the other seven, only #4629 is still open, and it no longer touches this roadmap. The branch merges with `main` without conflict. Text that would be right: "Main has since gained #4172's changes to four passages of §§2.1 and 8.9. This pull request changes none of them, and the branch merges with main without conflict."

## C03 — The pull request has no fingerprint-change record, so none of its 138 changed units is classified

Every unit of the folder changes fingerprint, mostly because the opening overview is rewritten. Several units, however, change what they state: §4.11 (2) drops a hypothesis, §6.5 changes the definition of a standard quadratic equation, §§7.2–7.3 change the encoding, §§7.11 and 11.6 widen their statements, and §2.4 hands a clause to §2.5. Unclassified, a completion recorded for these units would carry over without anyone examining it. Repair: classify them with `tauceti-roadmap fingerprints --pr 2221 --kinds FILE`.

## C04 — The Summary's regularity example is a disjunction, while the theorem it illustrates is about systems of equations

In the fifth paragraph of the opening overview, `x = z² ∨ y = z² ∨ x y = z²` is offered as a compatible "system" with no lift over `[x, y] = 1`. The claim is true. Every solution of `[x, y] = 1` in `F` lies in a cyclic subgroup, so one of `x`, `y`, `x y` is a square there. At the generic point none is, which Tau Ceti proves as `TauCeti.GroupAlgGeom.Lift.not_exists_genericPoint_eq_sq`. But the formula is not of the form `T = 1` that the preceding sentence quantifies over. Would add "(one equation, by the encoding of §7.9)" after the formula.

## N01 — Untouched text: README §§2.1a and 2.2a, the Layer 2 Dependencies and the supplier contracts cite "GraphConnectivityAndFlows Target 1.1" and "Target 2.1"

The headings of that roadmap carry `1.1` and `2.1`, and no label "Target". Would write `GraphConnectivityAndFlows §1.1` and `GraphConnectivityAndFlows §2.1` (README lines 256, 267, 269, 301, 318, 525, 2709–2716).

## Questions for the author

- §10.9 now calls the 2002 preprint of Kharlampovich, Myasnikov and Serbin, *Equations over fully residually free groups*, unpublished. Has it appeared since? Effective JSJ (2005) cites it only as "Preprint, 2002" (JSJ line 5876), and KM06 Theorem 32 could not be read (paywalled), so its attribution there was not checked.

## Verified sound

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| §7.2 inequation encoding (`t z_t⁻¹`, `z_t z_t⁻¹`) | `x y ≠ 1`, table `(z₁, z₂, z₂⁻¹z₁⁻¹)`, `U = (a, a⁻¹, a, a⁻¹)` | old: `x y = a a⁻¹ = 1` accepted; new: `z` occurs thrice, `h₃h₄ = a a⁻¹` not reduced as written, rejected | holds | none |
| §7.2 word `x x⁻¹` for every variable | empty system, `X = {x}`; `x` in `x x⁻¹ = 1` | tables `∅` give `x = 1`; `(z, z⁻¹)` give every nonempty reduced word; every value reached | holds | none |
| §7.2 table count depends on `|A|` | `x x⁻¹ = 1`, `A = {a, b}` | IFT p. 20 allows `V_ij ∈ F(A ∪ Z)`: tables `(a,a⁻¹)`, `(a⁻¹,a)`, `(b,b⁻¹)`, `(b⁻¹,b)`, `(z,z⁻¹)`, `∅` | holds | none |
| §7.2 `N = ‖(S,T)‖ + 3|T| + 2|X|` | `x ≠ 1`, `X = {x}` | words `x z⁻¹`, `z z⁻¹`, `x x⁻¹`: `2+2+2 = 6 = 1 + 3 + 2` | holds | none |
| §7.2 Check `x = a` | words `x a⁻¹`, `x x⁻¹` | `V = a a⁻¹ a a⁻¹`: four items, word map `x = h₁`; old "one item" undercounts | holds | none |
| §7.3 constrained solutions | `x` constrained to `⟨b⟩`, occurring once, items `a`, `a⁻¹` | value `1 ∈ ⟨b⟩` but item `a ∉ ⟨b⟩`; with `x x⁻¹` items are subwords of reduced `W(x)` | holds | none |
| §7.1 Check (nonempty items) | same as first row | nonempty items admit `z = 1`; sides of bases exclude it | holds | none |
| §7.10 sketch (block choice, `θ`) | `g_i = b a^{m₁} b ⋯ b`, overlaps | blocks meet in ≤ 1 letter `b`, inverse blocks share no letter; `θ(g′ b aᵐ x_i b g″) = x_i` | holds | none |
| §7.10 against IFT pp. 25–26 | condition 3), marking, last line | IFT line 1101 omits inverses; line 1113 chooses `v_i` uncut in `P_i(U)` only; line 1138 stops at `P(Ũ)` | criticisms correct | none |
| §7.10 examples | `∀x∃y (y = x a)`, `∀x∃y [x,y] = 1` | `q = x a`; `q = x`: `[x, x] = 1` | holds | none |
| §7.11 per-equation criterion | true / false sentences | `∀x∃y(1=1)`: `q = 1`; `∀x∃y(a=1)`: none, `a ≠ 1` in `F[X]`; "some equivalent equation" form is empty | holds | none |
| §6.5 all variables occur | `G = 1`, `[x,y]`, spare `w` | `G_S = ℤ² ∗ ℤ` (abelianisation rank 3) vs `S±(1,0) = ℤ²` (rank 2) | holds | none |
| §6.7 via `Standard.IsRegular` | `[x,y] = 1`; `[x₁,y₁][x₂,y₂] = 1` | `κ = 2`, not regular; `κ = 4`, commutative only, regular by explicit clause; same in Tau Ceti | holds | none |
| §4.11 (2) without nontriviality | `G₁ = 1, G₂ = ℤ²`; `G₁ = G₂ = 1` | `rank(ℤ²) = 2 = 0 + 2`; `0 = 0 + 0` | holds | none |
| §4.1 Check (non-injective `ω_e`) | `ℤ → A` trivial, `ℤ → ℤ` id; `ℤ → ℤ/2` both sides | pushout `A`, `B ↦ 1`; pushout `ℤ/2`, both embed | holds | none |
| §§2.4–2.5 move | flower `a b`, `a c` | two vertices, three edge pairs, accepts `⟨ab, ac⟩` by §2.5 (1); §2.6 needs §2.5 | holds | none |
| §5.12 (4) *In Tau Ceti* | removed headline vs pin | `coordGroup_iso_iff_wordMap_iso` at the pin: identical statement, arbitrary `ι`, no `sorry` | holds | none |
| §7.10 *In Tau Ceti* | removed `merzljakov` vs pin | `exists_formalSolution_of_skolem`: any `A` with `a ≠ b`, same conclusion; main's case `A = Fin n`, `n ≥ 2` | holds | none |
| §§9.1, 9.5 on `TauCeti.LyndonLength` | `n = 0`; `G = ℤ²` | trivial `Λ`: `IsFree` forces `G = 1`; `ℤ²` lex: `absLength` free | holds | none |
| §7.8 `computablePred_existential/universalTheory` | `n = 0`; sentence classes | trivial group, decidable; Mathlib `IsExistential` includes negated atoms; `code` injective | holds | none |
| §7.11 `computablePred_positiveTheory` | `IsPositive` cases, `n ≥ 2` | atomic, `⊓`, `⊔`, `∀`, `∃`; hypothesis `2 ≤ n` as in README | holds | none |
| §10.2 (2) `exists_isJSJ_abelian` | README example; `ℤ`; GL Thm 9.5 | QH vertex `F(x,y)`, `χ = −1`; `ℤ` fails `hℋ` (line); GL: any family | holds | C01 |
| §10.9 attributions | JSJ Thm 3.23, Thm 14.1, Cor 14.2 | p. 125 cites KMS preprint 2002; p. 207, Thm 14.1 from Kharlampovich, J. Algebra accepted | holds | none |
| §10.7 locator (Thm 11.3) | JSJ running heads | PDF page 108 + 86 = p. 194, in §11.4; introduction p. 94 | holds | none |
| §7.9 locators (sample) | IFT Def. 7, Lemma 3 | Def. 7 (Vaught) in §3, p. 10; Lemma 3 opens §3.1, p. 11 | holds | none |
| §11.5 locators | IFT Thm 9, §§7.4–7.5 | Thm 9 in §7, p. 67; Case 1 p. 134, Case 2 p. 135; §7.5 starts p. 136 | holds | none |
| §11.5 `hasCompleteLift_of_isRegular` | `S = [x₁,y₁][x₂,y₂]`, `T: z = x₁y₁`; `[x,y] = 1` | lift `z = x₁y₁`; `[x,y]` excluded (`not_isRegular_commutator`) | holds | none |
| §11.6 `hasCompleteLift_of_isRegular_ntq` | IFT Def. 43 vs pin; infinite `A` | types 1)/4), standard, regular over lower group = Tau Ceti; `F(A)` is `F(A₀)`-discriminated, reduces to finite rank | holds | none |
| §11.1 carriers (sample) | `HasCompleteLift` at pin | `HasLift ∧ ∀ W, IsCompatibleNe → HasLiftNe`; ordinary lift required, as README | holds | none |
| §2.10 *In Tau Ceti* (sample) | `Subgroup.FG.inf_of_isFreeGroup` | `[IsFreeGroup G]`, any rank | holds | none |
| §2.11 *In Tau Ceti* | `α = {a,b}`, index 2 | `rank H + i = i·|α| + 1`: `3 + 2 = 5 = 2·2 + 1` | holds | none |
| §7.2 RECOMP locators | Prop. 1; §1.3 | Prop. 1 in §1.2, p. 8; `U ≠ V` as `U = X V`, `X ≠ 1`, §1.3, p. 9 | holds | none |
| Summary, MR diagrams | against §10.7 | leaves `F ∗ F(Y)`, proper epimorphisms below the root, in both | holds | none |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Opening overview, sixth paragraph | GraphConnectivityAndFlows §§1.1 and 2.1 | yes, on main | yes: §1.1 multigraph walks and components; §2.1 multigraph forests `Graph.IsForest` | prose; no changed *Needs* line cites another roadmap |

Downstream use: §11.5, 7 clauses: `F(Fin r)`, `r ≥ 2` → Mathlib `FreeGroup`; standard `S` in all its variables → Tau Ceti `Quadratic.Standard`, `vars` (§6.5); regular → `Standard.IsRegular` (§6.7); finite `T` in `X ⊕ Y` → `GX`, `Set.Finite`; compatibility → `Lift.IsCompatible` (§11.1); `F_{R(S)}` → `CoordGroup` (§5.2); complete lift → `Lift.HasCompleteLift` (§11.1).

Downstream use: §11.6, 6 clauses: `F(A)`, two letters → `FreeGroup`, `Nontrivial A`; raw TQ system → `NTQ.System` (§8.8); regular → `NTQ.System.IsRegular`; its equations → `System.equations`; compatibility and complete lift → `Lift.*` (§11.1); finite systems → §7.9.

Downstream use: §§7.8 and 7.11, 5 clauses: `L_A` → `Language.group[[Fin n]]`; structure → `structureOfGroup`, `constantsOn.structure`; coding → `BoundedFormula.code`; classes → Mathlib `IsExistential`, `IsUniversal`, Tau Ceti `IsPositive`; recursive → Mathlib `ComputablePred`.

- Source locators checked against the text: 24 (IFT 14, GL-JSJ 1, Effective JSJ 7, RECOMP 2).
- Library declarations opened at the pin: 31 in Tau Ceti `f98bd9c` (lift, quadratic, NTQ, `GTree`, Lyndon length, model theory, Schreier, discrimination, Merzljakov, word maps) and Mathlib `constantsOn.structure`; none of the six new headlines is proved there.
- Cross-roadmap citations resolved: GraphConnectivityAndFlows on main. Roadmaps citing changed sections: GromovHyperbolicGroups and CATZeroSpacesPartII (§4.1); ResidualFinitenessAndSubgroupSeparability, GeometrizationAndItsConsequences and GeometricallyFiniteKleinianGroups (§4.11). All are unaffected, since §4.11 (2) only gains generality.
- Record: no layer or item removed or renumbered. §§5.12, 7.10 and 9.1 keep their statements and add *In Tau Ceti* lines; the two Lean headlines removed are proved at the pin.
- Automatic checks: all passed. The dependency check reports 70 roadmaps, 256 edges and 0 problems; the section check is unavailable in this checkout. Elaboration gives 12 `sorry` warnings only; the elaborated signatures were compared with the README and no binder was lost.
- Overlap check: read ResidualFinitenessAndSubgroupSeparability, GromovHyperbolicGroups, CubicalHierarchiesAndCombination, TrainTracks, SurfaceTopology, GraphsOfSpaces, AutomorphismsOfFreeGroups and SequentCalculusAndCutElimination; also searched by object (JSJ, Grushko, Merzljakov, Makanin, Lyndon length, positive and existential theories) across main and 422 open heads; nothing shared, other roadmaps only consume §§4.1–4.11.
- Filed text: none found.

Source independence: changed passages only; 9 passages compared with 4 sources (IFT, GL-JSJ, Effective JSJ, RECOMP). The longest shared run is 11 words, a theorem's opening clause or a bibliographic title, so nothing is copied. The largest share is IFT, 58 of 267 bracketed citations. Arrangement not compared (no layer added, removed or reordered).

Research link: Layers 7 and 11 state Makanin's decidability, Merzljakov's theorem and the Kharlampovich–Myasnikov implicit function theorems (IFT, 2005), on which the Kharlampovich–Myasnikov treatment of Tarski's problem builds (KM06, 2006). Layer 10 states Guirardel–Levitt's JSJ existence (2017). This rests on the README's opening and IFT §1.

Scope: mainstream mathematics — the change adds no section; the headlines it touches are in IFT (J. Algebra 290, 2005), GL-JSJ (Astérisque 395, 2017) and Effective JSJ (Contemp. Math. 378, 2005), venues verified from the arXiv journal references and the paper's first page; no cited author matches the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- ALG, VAR-I and SUBGROUPS locators the change corrects (§§1.x Lemma 12, 5.1, 5.2, 5.10–5.12, 6.7, 6.8, 8.5, 8.6a, 8.8, 9.5, 9.7): the only copies are on a host the sources service could not certify as the authors' own page. They were not read.
- KM06 Theorem 32, p. 513 (§10.9): paywalled, and no open copy was found.
- Publication status of the 2002 preprint of Kharlampovich, Myasnikov and Serbin (§10.9).
- The corrections the description lists as not made here (§§7.4, 7.5, 7.10 statement, 10.1a): untouched text, not checked.
- The section check: unavailable in this checkout.

## Source issues

- **Gap** in IFT at Merzljakov's Theorem, proof, condition 3), p. 25: the source excludes earlier occurrences of the blocks `b a^m b` but not of their inverses, although marking and replacement also act on inverse occurrences; it should exclude inverse blocks too; affects the proof.
- **Gap** in IFT at Merzljakov's Theorem, proof, pp. 25–26: the source chooses `v_i` uncut only in `P_i(U)` and then assumes each corresponding occurrence across a basic equation lies inside one item; it should choose `v_i` uncut in every variable-occurrence word; affects the proof.
- **Gap** in IFT at Merzljakov's Theorem, end of proof, p. 26: the source takes `X = P(Ũ)`, `Y = Q(Ũ)` as the formal solution, but `P_i(Ũ)` is not `x_i`; it needs an `F`-automorphism of `F[X]` preserving each `F[x₁,…,x_i]`; affects the proof.
- **Misprint** in IFT at Lemma 13 (1), p. 21: the source bounds the number of partition tables by `|S|` alone, although tables may use letters of `A`; it should bound them in terms of `|S|` and `|A|`; affects nothing (`A` is fixed there).

## For the human reviewers

- none
