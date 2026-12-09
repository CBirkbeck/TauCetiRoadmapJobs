# Review of FreeGroupsAndLimitGroups (pull request #2221 at 99d8c59)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 3141 changed lines since `02729e8`. One finding: §11.4b now asserts the forward reconstruction of `Y` with one fixed tuple of words per cut equation, which fails for `[y, x] = 1` and is stronger than IFT Theorem 8(2); `main` had the clause right. The rest of the change was checked (the new overview against the layers, the merge of `main`, the sampled locators in changed passages, the Lean file) and stands. There are three small corrections, all to the description, and one format note; the description's seven questions and the status of §10.9 are left for the human reviewers.

## R01 (P2) — §11.4b's forward clause with one fixed tuple `P_i` is false for `S = [y, x]`, and IFT Theorem 8(2) does not state it

The changed sentence (README line 2577) reads: "Every `F`-solution `(U,V)` has a graphical cut solution `α` in some member `i` with `U=Q_i(α)`, `V=P_i(α)`", with `P_i` fixed and shared with the backward clause. An implementer is asked to prove a covering that does not exist, and §11.4c's inequation case is then built on it.

Take `X = {x}`, `Y = {y}`, `S = [y, x]` over `F(a,b)` and the solutions `(U,V) = (a, a^k)`, `k ∈ ℤ`, with `β` the homomorphism `x ↦ U` as in IFT Theorem 8(2). Every label `f_M(σ)(α)` is reduced as written, has nonempty pieces and equals `a^{±1}`, so it is a single variable with value `a^{±1}` or a constant: over the finitely many members there are finitely many assignments `c` of the variables occurring in labels. Fix a member and `c`, and let `m` be the variables in no label. By the backward clause `(Q_i(c,m), P_i(c,m))` solves `S` for every value of `m` (group solutions with `β: x ↦ a`), so `[Q_i, P_i] = 1` in the free group `F[m]`, which `F` discriminates. Hence `Q_i = w^p`, `P_i = w^q` for one `w`, and `Q_i(α) = a` forces `p = ±1` and `P_i(α) = a^{±q}`. The fixed words therefore reach finitely many exponents `k`, while every `k` is a solution. IFT Theorem 8(2) (IFT line 2898, p. 62) lets the words `P_{i,V}` depend on `V`; only clause 3 has words fixed per member, and the remark on p. 63 that the text cites concerns clause 3. If `β` is not meant to be `x ↦ U`, the clause is not IFT Theorem 8 and has to say what `β` is.

The smallest change is to restore the forward clause of the README on `main` (words `P_{i,V}` that may depend on `V`, or no `Y`-clause at all, since as the description says it carries no content) and keep the fixed `P_i` in the backward clause only. What §11.4c's inequation case needs beyond that is then a separate clause with its own locator. The description's item 10, its summary sentence "§11.4b uses fixed reconstruction words in both directions" and Question 4 follow the same change.

## C01 — The description's account of #2205 is out of date

"#2205's head `d31b59b` is merged into this branch" and "Merged with a merge commit, it lets this branch take main without conflict": #2205's head is now `785b93e`. It has also merged `main` and written a new overview, different from this head's, so the two READMEs conflict in the opening paragraphs (a three-way merge on `d31b59b` gives one conflict, lines 3–13). The description should name `785b93e`, or say that this branch contains #2205 as of `d31b59b` only, and say which overview is kept when #2205 merges first.

## C02 — The description counts twelve headline theorems and does not mention the reordering or the new overview

"12 headline theorems and the 14 definitions", "`Suggested.lean` is #2205's file except for `rank_coprod`" and "its twelve `sorry`s are all in theorems": the file has thirteen sorried theorems, since the merge of `main` brought `coordGroup_iso_iff_wordMap_iso` with §5.12 (4). The description also leaves out two changes a reader must know of: the opening summary is rewritten as a seven-paragraph overview, and `## Scope and ownership` and `## Exact supplier contracts` move from the top to after Layer 11. "No section is added, removed or renumbered" stays true and could say so alongside.

## C03 — No merge order is stated against the other open pull requests that change this folder

Five tree-wide revisions (#4172, #4355, #4396, #4628, #4629; they carry the same copy of this README) change four passages of §§2.1 and 8.9, and one of them, the API list of §2.1, conflicts with this head, which rewrites the same bullets. #4770 edits `graphPresentation_abelianization` and an import in `main`'s `Suggested.lean`, which this pull request replaces. (#4186, #4189 and #4349 are reported in conflict too; I did not isolate their hunks.) The merge-order paragraph names #2205 only; one sentence saying which side is rebased would do.

## N01 — Seven layer `Dependencies` paragraphs say the supplier declarations are "specified above"

After the move of the supplier contracts to the end (lines 205, 653, 981, 1274, 1796, 2260, 2669), "above" should read "below", as was done in the other direction for the computability contract.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| §11.4b forward clause, fixed `P_i` | `S=[y,x]`, `(a, a^k)`, `β: x↦a` | label variables in `{a, a⁻¹}`; `Q=w^{±1}`, `P=w^q`; finitely many `k` reached, all `k∈ℤ` needed | false | R01 |
| §2.4 folded quotient (sampled) | flower `ab`, `ac`; rose | 2 vertices, 3 edge pairs; identity quotient; each fold removes one edge (KM02 Lemma 2.5(3)) | holds; subgroup clause now in §2.5(1) (KM02 Lemma 3.4) | none |
| §7.9 locators (sampled) | IFT Definition 7; Lemma 3 | printed p. 10 (line 432); p. 11 (line 469), equation (5) | agree | none |
| §5.6 locators (sampled) | ALG Theorem 3; Lemma 10 | §3.1, PDF p. 32; §3.2, PDF p. 34 (§3.3 begins after it) | agree | none |
| §9.3 locators (sampled) | KMS-ACTIONS Theorem 23; LENGTH Theorem 1 | §7.1, p. 39, cites Chiswell; §2.1, p. 5 | agree; both are statements without proof, as the text now says | none |
| §6.7 / §8.6a / §9.5 locators (sampled) | VAR-I Theorem 1, Propositions 1–8, Definitions 6–7, Lemma 5, Form 2 | p. 7; pp. 11–25; p. 6; p. 7; p. 29 | agree | none |
| `rank_coprod` (§4.11(2)) | `1∗ℤ`; `1∗1`; `ℤ/2∗ℤ/3` | `1=0+1`; `0=0+0`; `2=1+1` | holds without nontriviality | none |
| Grushko Checks (§4.11) | `ℤ`; `1`; `ℤ/2∗ℤ` with `t=(sc)`; `ℤ²∗F(c,d)`, `t=(c,d²)` | `ℤ` indecomposable; `p=q=0`; `c↦sc` an involution, images `⟨(0,1)⟩≠⟨(1,1)⟩` in `ℤ/2×ℤ`; `d ∉` kernel to `ℤ/2` | Checks true; they separate the two clauses of the definition | none |
| `rank_sub_one_eq_index_mul` (§2.11) | `n=0`; `n=1`, index `k` | `−1 = 1·(−1)`; `0 = k·0` | holds | none |
| §7.10 automorphism `θ` | `P_i(Ũ)=g′ b a^m x_i b g″` | `θ(P_i(Ũ)) = g′ba^m (g′ba^m)⁻¹ x_i (bg″)⁻¹ bg″ = x_i`; `g′, g″ ∈ F` | sends `P_i(Ũ)` to `x_i`, preserves each `F[x₁..x_i]` | none |
| §11.3 Check, `m=n=1`, `A=z⁻¹czx⁻¹` | `γ₁′` on `z⁻¹cz[x,y]`; `ψ(z)=z[x,y]` | image `A⁻¹(z⁻¹czx⁻¹)A·y⁻¹xy = z⁻¹cz[x,y]`; `ψ(CZd)=ZCd` | fixes `ZC`; transport fixes `CZd` | none |
| §7.4 Checks (ET1, ET3) | `U=(a,a⁻¹,a,a⁻¹)`; `U=(a,a⁻¹)` | `h₁=h₃`, `h₂=h₄` hold; side `h₁h₂ = a a⁻¹` not reduced | successor solution, not a source solution | none |
| Overview, regularity | `κ=|X|+ε`; `[x,y]=1`; squares formula | `κ=2<4`; one of `m`, `n`, `m+n` even; none of `x`, `y`, `xy` a square in `F∗ℤ²` | agrees with §§6.7, 6.8 (1), (6) and the §11.1 Check | none |
| Overview, Merzljakov example | `∀x∃y (y = x a)` | `q(x)=xa` gives `(xa)⁻¹xa=1` in `F∗F(x)` | agrees with §7.10 | none |
| §5.12 (4) Check (from `main`) | `X=∅`; `S={g}`, `g∉ker ι` | `V` a point, `Γ = G/ker ι ≅ ι(G)`; `V=∅`, `Γ=1` | true | none |

- Record: all 11 layers and every `###` section of the README at `02729e8` are at this head under the same ids; no item removed (section-by-section word diff; the removals are declaration names and "representative signature" sentences, each statement kept). The ten lines `main` added since the old merge base (§5.12 (4), the Tau Ceti Layer 1 record, two supplier contracts) are all at this head.
- The reordering commit is a pure permutation of lines (sorted texts identical); the overview commit changes 13 lines.
- Source locators checked against the text: 14 (KM02 3, IFT 4, ALG 2, VAR-I 3, KMS-ACTIONS 1, LENGTH 1).
- Library declarations opened at the pins: 16 (among them `Subgroup.isFreeGroupOfIsFreeGroup`, Mathlib/GroupTheory/FreeGroup/NielsenSchreier.lean; `TauCeti.PresentationComplex.fundamentalGroupMulEquiv`; `Group.ResiduallyFinite.injective_of_surjective`; `TauCeti.injective_freeGroup_lift_transvection_two`; `IsFreeGroup.isCSA`; `TauCeti.LimitGroup.IsAdmissibleCentralizerStep`; the four `CoordGroup` word-map lemmas). Mathlib/ModelTheory/Encoding.lean lists `Primcodable` for formulas as a TODO, as the module docstring says.
- Cross-roadmap citations resolved: GraphConnectivityAndFlows Targets 1.1 and 2.1 on `main` (2.1 defines multigraph forests as `Graph.IsForest`).
- Elaboration: 13 `sorry` warnings (lines 42, 48, 57, 80, 87, 109, 130, 146, 164, 171, 204, 295, 306), nothing else. One-tactic probe (`rfl`, `simp`, `infer_instance`, `aesop`) on a copy of the file: all 13 stay open. No declaration lost a section binder; the 13 elaborated types were read against §§2.10, 2.11, 4.11, 5.12, 7.7, 7.10, 8.6, 8.7, 9.5, 11.5.
- Automatic checks: all passed on this head. Dependency check: `depcheck: 36 roadmaps, 161 edges, 0 problem(s)`. No file outside the folder differs from `origin/main`.
- Downstream use: implicit function theorem for regular quadratic equations (§11.5, the README's stated end), 6 clauses: free group of rank ≥ 2 → Mathlib `FreeGroup (Fin r)`; standard quadratic word → `orientableAtoms`, `nonorientableAtoms` (§6.5); regularity → `IsRegularOrientable`, `IsRegularNonorientable` (§6.7); compatibility → `IsCompatible` (§11.1); coordinate group → Tau Ceti `CoordGroup`; complete lift → `HasCompleteLift` (§11.1).
- Overlap check: read SurfaceTopology, GraphsOfSpaces, RandomGraphs, SequentCalculusAndCutElimination; nothing shared. Other pull requests changing this folder: C01, C03.
- Source independence: changed passages only; 6 passages compared with 5 sources (KM02, IFT, ALG, KMS-ACTIONS, LENGTH), none shared; largest share IFT, 59 of about 390 bracketed citations; no layer added, removed or reordered, so the arrangement was not compared.
- Research link: the headlines are Makanin's decidability of equations (1982, 1984), Merzljakov's theorem, the Kharlampovich–Myasnikov and Sela theory of limit groups and Makanin–Razborov diagrams (1998, 2001), and the implicit function theorem of Kharlampovich–Myasnikov (2005), prerequisites of their work on Tarski's problems; README overview and IFT §1.

## Not verifiable

- Whether a forward `Y`-clause weaker than the one refuted in R01 (words fixed up to the automorphisms of the solution tree) is what IFT's proof of Theorem 9 uses on pp. 134–135: the passage was read, not worked through.
- The description's statements about open Tau Ceti pull requests and Lean counterexamples compiled there: not among the materials of this review.
- Locators into RECOMP, GL-JSJ, JSJ, SUBGROUPS, FOLD and MRS-REGULAR changed by the description's item 12 outside the sampled sections: not reopened this round.
- The hunks of #4186, #4189, #4349 against this head: not isolated.

## Source issues

- **Gap** in IFT at Theorem 8(2)–(3), p. 62, and its proof, p. 63: the source writes the reconstruction words for `Y` with a subscript `V` in both clauses and justifies fixed words only for clause 3; it should say that in clause 2 the words depend on the solution; affects the proof.

## For the human reviewers

- **Scope.** README §10.9 says that no listed source proves its statements: JSJ Theorem 3.23 and KM06 Theorem 32 state decidability over a limit group without proof and attribute it to an unpublished 2002 preprint.
- **Open questions.** The description ends with seven questions for the maintainers (§§6.5, 7.1, 7.2, 7.10, 10.9, 11.4, 11.4b) and lists five corrections to §§7.4, 7.5, 7.10 and 10.1a that it does not make. R01 answers Question 4.
