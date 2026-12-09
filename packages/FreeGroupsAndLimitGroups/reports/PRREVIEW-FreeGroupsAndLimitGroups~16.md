# Review of FreeGroupsAndLimitGroups (pull request #2205 at 785b93e)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 3081 changed lines since `02729e8`. Every changed passage of `README.md` and all 27 declarations of `Suggested.lean` were read; the corrected statements of §§7.4–7.7, 10.9, 11.3 and 11.5 were recomputed and checked against IFT, JSJ, KM02 and GL-JSJ at their locators, and no finding remains, so the folder is accepted. There are three small corrections (proposed names that three roadmaps on `main` cite are no longer in §§4.1–4.2 and 6.1; the description predates the merge of `main`; §11.5 is now narrower than its own route) and two format notes, none blocking. Two questions of licence are left for the human reviewers.

## Previous findings

- The previous review of `d31b59b` had no finding. Since that head the folder changed by the merge of `main` (the §5.12 (4) target and its Tau Ceti contract, the `nonempty_` names of §6.0c, the Tau Ceti bullet for §§1.4–1.8), by the new opening overview and by moving the scope and supplier sections to the end; all of main's additions are present at this head.

## C01 — Seven proposed names that roadmaps on `main` cite from §§4.1, 4.2 and 6.1 are no longer in the README

After the merge, three roadmaps on `main` point at names this README does not contain, so a reader following their supplier contracts finds nothing. The change turns the API bullets of §§4.1–4.2 and §6.1 into prose and drops their names: `GraphOfGroups.Hom` (§4.1), `GraphOfGroups.π₁`, `GraphOfGroups.π₁Equiv`, `GraphOfGroups.vertexHom` (§4.2), `SurfaceGroup.peripheral`, `SurfaceGroup.lift`, `SurfaceGroup.abelianization` (§6.1) each occur on `main` and nowhere at this head. They are cited as this roadmap's proposed names by `TauCetiRoadmap/GraphsOfSpaces/README.md` (lines 152 and 1016), `TauCetiRoadmap/MappingClassGroupsAndCanonicalRepresentations/README.md` (lines 3153–3154) and `TauCetiRoadmap/SurfaceGroupCharacterVarieties/README.md` (line 2258). The sections and their statements are all kept, so only the names dangle.

The description already keeps the names other roadmaps cite from §§2.2a and 6.0a by leaving them in "Define …" and "Prove …" sentences. The same would work here: name these seven objects in the defining sentences of §§4.1, 4.2 and 6.1.

## C02 — The description was written before `main` was merged and no longer describes this change

Four places mislead a reader of the description. (1) "The shared-centralizer bullet cites the proposed Mathlib change by its commit, without a pull-request number": the head has no such bullet; `main` replaced it by the Tau Ceti bullet for §§1.4–1.8, which this head keeps. (2) "among them fourteen definitions with `sorry` bodies and six `Nonempty (A ≃* B)` statements": the file on `main` now has no definition with a `sorry` body and four `Nonempty` isomorphism statements. (3) The list "Stated:" omits `coordGroup_iso_iff_wordMap_iso` (§5.12 (4)), which this head keeps from `main` in a Layer 5 section; with it the file has 13 theorems. (4) The description does not say that the opening overview is rewritten and that `## Scope and ownership` and `## Exact supplier contracts` move from the top of the README to the end; "No layer or numbered section is added, removed or renumbered" is true, but the diff also shows these moved sections, unannounced.

Text that would be right: drop sentence (1); in (2) say "the Layer 2, 3, 6 and 10 definitions and lemmas no headline uses, four `Nonempty` isomorphism statements"; add `coordGroup_iso_iff_wordMap_iso` (§5.12 (4), kept from `main`) to the stated list; add one sentence on the overview and the moved sections.

## C03 — §11.5 is now stated for finite rank only, while its own route and §11.6 cover every nonabelian free group

A reader cannot tell whether the restriction is mathematical. §11.5 now reads "over a nonabelian free group `F = F(A)` of finite rank", which agrees with IFT (which writes `A = {a₁,…,a_m}`) and with the Lean statements over `F(Fin r)`. But the route of §11.5 applies §11.4c, whose second paragraph reduces an arbitrary nonabelian free `F` to a finite-rank free factor `F₀`, and §11.6 (untouched) states the NTQ theorem "over a nonabelian free group `F = F(A)`" with "For arbitrary-rank `F` first use §11.4c's finite-data reduction", its one-level case being exactly §11.5 at arbitrary rank. The opening overview states both theorems at finite rank.

Nothing here is false. One clause in §11.5 would settle it, for instance "the arbitrary-rank statement follows by the reduction of §11.4c and is the one-level case of §11.6", or else the same finite-rank scope in §11.6.

## N01 — `comm` is declared in `Suggested.lean` and not named in the README

The source commutator `[x, y] = x⁻¹ y⁻¹ x y` is used throughout the README but the Lean name `comm` appears nowhere in it; one mention in the Conventions, next to `var x`, would match the two files.

## N02 — A doubled phrase in the source line of §2.10

"finitely generated subgroups of free groups have finitely generated intersections, finitely generated." (line 496): the last two words are left over.

## Questions for the author

- Nine other open pull requests are reported to conflict with this one in this folder (#4172, #4186, #4189, #4349, #4355, #4396, #4628, #4629 in `README.md`; #4770 in `Suggested.lean`), and the description states an order only with #2221. Is the intended order that this pull request merges first and each of them is rebased onto it? Their heads were not available to this review, so the conflicts themselves were not confirmed.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| §7.4 ET3 backward direction (changed) | one matched pair over `h₁h₂`, `U=(a,a⁻¹)`; pair over one item | Successor: no equation, `U` solves. Source side `a·a⁻¹` not reduced (IFT Definition 9(1)). One item: both hold. | README's "exactly when reduced" holds | none |
| §7.4 ET1 backward direction and its new Check | `λ=[1,3]`, `Δ(λ)=[3,5]`, connection `(2,λ,4)`, `U=(a,a⁻¹,a,a⁻¹)` | Successor `h₁=h₃`, `h₂=h₄`: holds, sides reduced. Source `h₁h₂=h₃h₄`: `a·a⁻¹` both sides, equal in `F`, not reduced. | Check true; condition `U_{p−1}U_p` reduced is exact, both orientations | none |
| §7.4 ET3 hypothesis `β(μ)=β(Δ(μ))` | bases `[1,2]`, `[1,3]`, `ε=+`, no connections | IFT Definition 10: (1) vacuous, (2),(3),(5) no connections, (4) no constants: consistent. `β`: 2, 3. Basic equation `h₁=h₁h₂`. | Not implied; hypothesis needed | none |
| §7.4 ET2, opposite orientations | `ε(μ)=−ε(Δ(μ))`, connections `(α(θ),μ,γ₁)`, `(β(θ),μ,γ₂)` | Definition 10(2): `p≤p₁ ⇒ q≥q₁`, so `γ₂≤γ₁`; image of `θ` is inverted. | End-points `γ₂<γ₁`, orientation `−ε(θ)` | none |
| §7.7 and `satisfiability_recursive` | `n=0`; `n=1`, `[x,y]=1`; `x²=a`; `y∈⟨a⟩`, `y²=a²`; letter `j≥n` | Rank 0: every inequation fails. Rank 1: commutator holds. `x²=a`: none. `y=a` only. `j≥n ↦ 1` as documented. | README and Lean agree; uniform in `n` and variables | none |
| §7.10–7.11 and `merzljakov` | `k=0`; `∀x∃y(y=xa)`; `∀x∃y([x,y]=1)`; `∀x∃y(y²=x)` | `k=0`: hypothesis and conclusion both `S=1`. `q=xa`. `q=x`. False at `x=a`, hypothesis fails. | Skolem form equals truth of the sentence; conclusion is IFT's | none |
| §11.3 composition order (changed) | `K=2`; IFT Lemma 44(1) | Right action `γ₂^{p₂}γ₁^{p₁}`: `γ₂` first; then `z_i^{φ_K}=z_i^{φ_i}` since `γ_j`, `j>i`, fix `z_i`. Reverse order breaks it. | `φ = γ₁^{p₁}∘⋯∘γ_K^{p_K}` as functions | none |
| §11.3 transport `ψ` and its Check | `m=n=1`, `A=z⁻¹czx⁻¹` | `γ₁′(z⁻¹cz[x,y]) = A⁻¹·A·A·y⁻¹xy = z⁻¹cz[x,y]`. `γ₁′([x,y]z⁻¹cz) = A⁻¹x⁻¹Ay⁻¹xyA⁻¹z⁻¹czA`. `ψ(CZd)=C·C⁻¹ZC·d=ZCd`. | Check true; `ψ⁻¹γ′ψ` fixes `CZd` | none |
| §10.9 leaves (changed) | one-vertex tree with free specialization; JSJ §11.1 | Without leaf condition: root alone is complete. With it: leaf `H∗H_{v,i}∗F(X_v)`, identity on `H`, injective on `H_{v,i}` (JSJ p. 192). | Statement has content and matches the source | none |
| §11.5, `IsRegularOrientable`, `hasCompleteLift_*` | `(n,m,d)`: `(0,0,1)`, `(1,0,d≠1)`, `(2,0,1)`, `(0,2,d)`, `(0,3,d)`, `(3,0,1)`; `T=∅` | κ: 0, 3, 4, 3, 4, 6. Regular: no, yes (third clause), yes (fourth), no, if non-commutative, yes. `T=∅`: lift trivially. | Agrees with IFT Definition 6 and README §6.7 | none |
| `IsRegularNonorientable` | `x₁²x₂²=1`; `x₁²x₂²x₃²=1`; `(1,1,d)`; `(2,0,d≠1)` | κ: 2, 3, 3, 3: all below 4, not regular; IFT excludes the same types. | Agrees | none |
| `HasLift`, `HasCompleteLift`, `IsCompatible` against §11.1 | `S=[x₁,y₁][x₂,y₂]`, `T=(z=x₁y₁)`; `T=([z,x₁]=1)`, `W=z` | Lift `z=x₁y₁`. Lift `z=x₁`, `W=x₁≠1` in `F_{R(S)}`. Ordinary lift is a conjunct, as README requires. | Lean equals IFT Definitions 24–27 | none |
| §4.11 `IsFreelyIndecomposable`, `IsGrushkoDecomposition`, new Checks | `1`, `ℤ`, `ℤ/2∗ℤ/2`, `ℤ²∗F(c,d)`, `ℤ/2∗ℤ` | `1`: `p=q=0`. `ℤ`: indecomposable, excluded as factor. `d ∉` kernel of map to `ℤ/2`. `⟨c⟩`, `⟨sc⟩` map to `⟨(0,1)⟩ ≠ ⟨(1,1)⟩`. | All five Checks true; each clause is needed | none |
| `IsGrushkoDecomposition.unique` | `ℤ/2∗ℤ` with `t=(c)`, `t=(sc)`; `ℤ` | `q=1=1`, factor `⟨s⟩` both. `ℤ`: only `p=0`, `q=1`. | Conclusion on `q` and conjugacy classes only | none |
| `fg_inf` (§2.10, sampled) | `⟨a²⟩∩⟨a³⟩`; `⟨a,bab⁻¹⟩∩⟨b⟩`; unfolded Check | `⟨a⁶⟩`, six-edge cycle. `⊥` (exponent sum of `b` is 0). `a`-rose × cycle `a,b,b⁻¹`: no closed path, `⊥ ≠ ⟨a⟩`. | True; foldedness needed | none |
| `rank_sub_one_eq_index_mul` (§2.11, sampled) | `n=0`; `n=1`, index `i`; `n=2`, index 2 | `−1 = 1·(−1)`. `0 = i·0`. `3−1 = 2·1`. | True in `ℤ` | none |
| §2.9 (sampled), §2.5 (changed) | `b⁻¹c ∈ ⟨ab,ac⟩`; fold of `f₁,f₂` at `u` to `w₁=w₂` | `(ab)⁻¹(ac)=b⁻¹c`. Lift inserts `f₁⁻¹f₂`, label `x⁻¹x`. | Membership Check true; lift argument correct | none |
| §2.2 (sampled), `rank_coprod` | rose `R_n`; segment; `ℤ/2∗ℤ/3` | `#E⁺−#V+1 = n`; `1−2+1=0`. Rank `2 = 1+1`. | True | none |
| `isFullyResiduallyFree_centralizerExt` (§8.6) | `u=1`; `G=F(a,b)`, `u=a`; `u=a²` | `u=1` is a proper power in Tau Ceti's sense: excluded (`F₂×ℤ` is not commutative transitive). `⟨a,b,t∣[a,t]⟩` maps to `F` by `t↦aᵏ`. `a²`: excluded. | True; `u≠1` is needed | none |
| `isFinitelyPresented_of_fullyResiduallyFree`, `exists_free_lyndonLength` | `G=1`; `G=ℤ`; `G=ℤ²` | `1`: `n=0`. `ℤ`: `l(k)=∣k∣`, `l(g²)=2∣k∣>∣k∣`. `ℤ²`: lexicographic length in `ℤ²`. Isosceles `gromov` field equivalent to (L3). | True; `l≡0` excluded by (L5) | none |
| `coordGroup_iso_iff_wordMap_iso` (§5.12 (4), from `main`) | `V(S)=∅=V(T)`; `X=∅`; `ι` trivial | Both coordinate groups trivial, `MapsTo` vacuous. One point each. Trivial tuple solves all, `V≠∅`. | Both directions hold | none |
| §1.6, §1.7 (sampled) | `x=(ab)²`; `x=1`; `F₂×ℤ`; `ℤ` | `C(x)=⟨ab⟩`. `C(1)=⊤`. `(a,0)`, `(1,1)`, `(b,0)`: not transitive. `ℤ` CSA. | True | none |
| §3.4, §5.4, §5.11 (sampled) | `¬(w=1∧v≠1)`; `G=1`; `⟨a⟩∪⟨b⟩` | `(w≠1)∨(v=1)`: two systems. `G=1`: any `x≠1` is a zero divisor with `y=x`. Union reducible, not discriminated. | True | none |
| §6.1, §7.3, §10.7 (sampled) | `S⁺(1,1)`, `S⁺(0,2)`; `x=a`; inconsistent `S` | `χ=−1`, `0`. One table, `x=h₁`. Empty diagram, no `F`-map. | True | none |

- Downstream use: uniform satisfiability (`satisfiability_recursive`), 4 clauses: finite systems over `F(Fin n)` → §3.3; constraints → §7.7; recursive set → Mathlib `ComputablePred` on list codes; bound → §7.6.
- Downstream use: implicit function theorem (`hasCompleteLift_of_isRegularOrientable`), 5 clauses: `G[X]` and evaluation → Tau Ceti `GX`, `eval`; `F_{R(S)}` → Tau Ceti `CoordGroup`; regularity → §6.7 and `IsRegularOrientable`; compatibility and complete lift → §11.1; finite system → §7.9.
- Source locators checked against the text: 47 (IFT 16, KM02 15, JSJ 6, GL-JSJ 7, LIMITS 2, LIFT 1), all at the stated page; 6 sources read.
- Library declarations opened at the pins: 17, among them `Group.ResiduallyFinite.injective_of_surjective` (TauCeti/GroupTheory/ResiduallyFinite.lean), `TauCeti.PresentationComplex.fundamentalGroupMulEquiv`, `TauCeti.LimitGroup.IsAdmissibleCentralizerStep` (with `ne_one`), `TauCeti.LimitGroup.IsFullyResiduallyFree`, `Subgroup.isFreeGroupOfIsFreeGroup` (Mathlib, with the deprecated alias). Pins `1b1ccf4` and `2fd255d` match the manifest. No pinned declaration proves a stated headline.
- Cross-roadmap citations resolved: GraphConnectivityAndFlows §§1.1 and 2.1 on `main` (multigraph forests `Graph.IsForest` in §2.1); ClassifyingSpaces is no longer cited. Inbound citations from GraphsOfSpaces, MappingClassGroupsAndCanonicalRepresentations, SurfaceGroupCharacterVarieties and RandomGraphs: all section ids resolve; seven names do not (C01).
- Record against `main`: 158 headings on both sides, differing only in the two pin headings; no anchor tag changed; Checks blocks 76 → 77; list items 705 → 718; each API bullet the diff shows as removed is present in prose.
- Automatic checks: all passed. Dependency check: `depcheck: 36 roadmaps, 161 edges, 0 problem(s)`; no UPWARD or CYCLE line. No file changed outside the folder.
- Elaboration of `Suggested.lean`: exit 0, 13 warnings, each "declaration uses `sorry`"; no `set_option`, no `sorry`-bodied definition. One-tactic probe (`simp`, `rfl`, `infer_instance`, `exact?`, `aesop`) on a separate probe copy of the file: all 13 theorems stay open. Elaborated signatures compared with the README statements: none lost a binder.

Overlap check: read GraphsOfSpaces, RandomGraphs, SequentCalculusAndCutElimination (on main) and GraphConnectivityAndFlows; SurfaceTopology is not cited. Graphs of groups and Bass–Serre trees: owned here (Layer 4), cited by GraphsOfSpaces; multigraph walks and forests: GraphConnectivityAndFlows, cited here; the first-order language of groups: owned here (§3.1), cited by RandomGraphs. Nothing has two owners. Ownership against the open pull requests that change this folder was not checked beyond #2221's stated order: their heads were not available.

Source independence: changed passages only; 10 passages compared with 4 sources (IFT §§2.7, 4.4, 5.1, 7.1; KM02 Lemmas 3.4, 6.1, 9.3; JSJ §11.1; GL-JSJ §5.1.2), none shared; largest share IFT, 59 of 293 bracketed citations; no layer added, removed or reordered, so the arrangement was not compared.

Research link: Layers 7, 10 and 11 state Makanin's decidability theorems (1982, 1984), Merzljakov's theorem, finite Makanin–Razborov diagrams (Kharlampovich–Myasnikov 2005; Sela 2001) and the implicit function theorem of Kharlampovich–Myasnikov (2005), the prerequisites of their solution of Tarski's problem (2006); README references and IFT §§1–2.

## Not verifiable

- ALG, VAR-I, VAR-II, SUBGROUPS, MRS-REGULAR: cited from author copies on a university host; the sources service did not accept the address as an author's page, so the locators of §§1.6, 1.7 (ALG part), 5.4 and 5.11 were not read. The statements were checked by computation instead.
- TREES (uncertified), HATCHER, SURFACES, MAK, MAK82, SELA-I, KM06, CHISWELL, INFINITE-WORDS: not opened in this review; §2.2's Hatcher and Serre locators, §6.1a's Gallier–Xu locators, §7.10's MAK locator and §10.7's Sela locator stand unverified.
- The description's remark that KM02's proof of Lemma 3.4 omits a case, and the ET2 correction's reading of Definition 10(2) beyond the order of the connections, were not checked further than the table shows.

## Source issues

- **Error** in IFT at §5.1, Remark after ET3, p. 28: the source says a tuple solves the equation exactly when it solves its ET1, ET2 or ET3 successor; it should be that the backward direction for ET1 and ET3 needs the cut or removed side reduced as written; affects a stated result.
- **Error** in IFT at §5.1, ET3, p. 28: the source says formal consistency forces equal right end-points of a matched pair; it should be a hypothesis, since bases `[1,2]` and `[1,3]` with no connections are formally consistent; affects a stated result.
- **Misprint** in KM02 at Corollary 8.4, p. 21: the source says "Schrier's Formula"; it should be Schreier's formula; affects nothing.

## For the human reviewers

- Licence: the reference [DIESTEL] links a copy of Diestel's *Graph Theory* on another mathematician's university page (`README.md`, References; the same link is on `main`). Whether to link the author's own free edition instead is yours to decide.
- Licence: ALG, VAR-I, VAR-II, SUBGROUPS and MRS-REGULAR are linked as author copies on a `web.stevens.edu` path that the sources service did not classify as an author's page; their texts were not read in this review.
