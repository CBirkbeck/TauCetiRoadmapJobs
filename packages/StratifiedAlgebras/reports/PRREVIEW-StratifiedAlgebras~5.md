# Review of StratifiedAlgebras (pull request #3393 at be65cd3)
Folder: `TauCetiRoadmap/RepresentationTheory/StratifiedAlgebras/`
**Verdict:** accepted

**Summary.** Accepted: no finding and no small correction; one format note, not blocking. This incremental re-review covers the 46 lines changed since `489f689`: S8.2 is now the theorem that `S_𝕜(n,r)` is split quasihereditary for dominance order, proved through the Cauchy filtration, with ModularSchurWeyl Layers 0–2 as a new supplier. The statement, its proof route and its Checks were recomputed in small cases, the five locators into [K21] were read, and the supplier was read at its open head. For the human reviewers: the new supplier is still an open pull request whose own text describes the former S8.2, and the earlier questions on S4.4, S1.3 and [Fri04] stand.

## N01 — The supplier contract links ModularSchurWeyl by a pull-request URL

In "From ModularSchurWeyl and ReductiveGroups" (README line 400) the roadmap's name is a link to the pull request that carries it. The link stops describing anything once that pull request merges. The name and its layers, as in the `*Needs:*` line of S8.2, are enough; a relative link to that roadmap's README can replace the URL.

## Previous findings

- none: the previous report, of `489f689`, has no finding, no small correction and no format note.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| S8.2: `S_𝕜(n,r)` split quasihereditary, standards `W_λ`, order by dominance | `r = 0`; `n = 1`; `n = r = 2`, characteristic 2 and odd | `r = 0`: `S = 𝕜`. `n = 1`: one label `(r)`, `S = 𝕜`. `n = r = 2`: `dim S = 3 + 4 + 3 = 10`, the pinned multichoose value | holds in each | none |
| S8.2: `Q_λ = S e_λ ≅ Γ^λ V`, `q_λ : Q_λ ↠ W_λ`, kernel flagged by `W_μ`, `μ > λ` | `n = r = 2`: `λ = (2)`, `(1,1)` | `Q_(2) = Γ²V = W_(2)`, kernel 0; `Q_(1,1) = V ⊗ V`, kernel `Γ²V` (dim 3), quotient `⋀²V` (dim 1); Kostka `K_(2),(1,1) = 1`, `K_(1,1),(2) = 0` | direction `μ > λ` correct; split in odd characteristic, nonsplit in 2 | none |
| S8.2: Cauchy filtration of `Γ^r(U ⊗ V)` with factors `W_μ(U) ⊗ W_μ(V)` | `dim U = dim V = 2`, `r = 2`; `dim U = dim V = 1` | rank 2: `10 = 3·3 + 1·1`; `(1,1)`-weight part in `U`: `4 = 3 + 1`. Rank 1: `1 = 1 + 0` | agrees with [K21, Theorem 8.4.6] | none |
| S8.2: `End_S(W_λ) = 𝕜` from the highest-weight space | `W_(2) = Γ²V`, characteristic 2 | `Hom(Q_(2), Γ²V) = e_(2) Γ²V = ⟨x ⊗ x⟩`, dimension 1, though `Γ²V` has two composition factors (dims 2 and 1) | holds | none |
| S8.2 Checks: standard at `(2)` is `Γ²V`, costandard the symmetric-power quotient | wrong variant `S²V` as standard | `S²V` in characteristic 2 has `L(1,1)` in its head, so it is not a quotient of `Q_(2) = Γ²V` with simple head `L(2)`; BGG: `[Δ(2) : L(1,1)] = 1 = (P(1,1) : Δ(2))` | the Check separates the two | none |
| Rank-one check for S8.1 (moved, wording unchanged) | `2 < 1` on the `pi = 0` algebra | `P₁ = ⟨e₁, i⟩`, `P₂ = ⟨e₂, p, ip⟩`, `Δ₁ = P₁`, `Δ₂ = L₂`; total `2 + 3 = 5` | as before | none |
| Lean module docstring: S8.2 not statable at the pin | pinned Weyl-module declarations | `TauCeti.weylModuleOfShape` requires `[Algebra ℚ k]` and is a `GL n k`-representation; no module over `TauCeti.SchurAlgebra` indexed by partitions at the pin | docstring's reason holds | none |

The rows for the untouched statements stand as in the previous review, of `489f689`.

- Source locators read against the text: 5 of [K21] (author's text of 15 September 2021): Theorem 8.4.6 (print p. 267), Theorem 8.4.11 (pp. 268–269), Proposition 8.5.12 (p. 280), Theorem 8.6.6 (p. 287), Lemma 8.6.15 (p. 290); each supports the use made of it. Seeded sample: no sampled target lies in a changed passage.
- Library declarations opened at the pin: `TauCeti.SchurAlgebra`, `SchurAlgebra.basis`, `SchurAlgebra.finrank` in `TauCeti/Algebra/AlgebraicGroup/MatrixMonoid/SchurAlgebra.lean`; `TauCeti.weylModuleOfShape` in `TauCeti/RepresentationTheory/ClassicalGroups/WeylModule/Basic.lean`.
- Cross-roadmap citations resolved: ModularSchurWeyl Layers 0, 1, 2 at its open head `14ba541` (tensor-centralizer isomorphism and comodule/module equivalence; idempotents `e_α` and torus weight spaces; minor model ≅ induced module, parameters `(d,n)`); ReductiveGroups §10B and §10D on main; IntegralRepresentationsOfGeneralLinearGroups §§1.1–1.2 on main. All 14 relative links resolve.
- Supplier order: ModularSchurWeyl is a new roadmap in another author's open pull request; its supplier contracts do not list StratifiedAlgebras, so there is no cycle. Dependency check output: `depcheck: 52 roadmaps, 236 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `Suggested.lean` elaborates with four `sorry` warnings and the output of its one `#check`; the diff touches only its module docstring (8 lines), so the elaborated signatures are those of `489f689`.
- Automatic checks: all pass on this head. The pull request changes only the two files of the folder.
- Pull-request text: title and description read against the head; the S8.2 paragraph, the four admitted and four proved theorems, the 14 links, "executable Lean unchanged" and the stated merge order all agree with the head.
- Overlap check: read ModularSchurWeyl, TiltingTheory, ArtinAlgebras, NoncommutativeFlatness, SpeciesAndHereditaryArtinianRings, BiserialAlgebras, QuiverRepresentations, KhovanovArcAlgebras, LanglandsParameterStacks §4.1; shared object: the Schur algebra's tensor-centralizer comparison, weight idempotents and induced-module models, owner ModularSchurWeyl (cited here); Schur quasiheredity and the Cauchy filtration are stated nowhere else, owner this roadmap.

Source independence: changed passages only; 4 passages compared with 1 source ([K21]) and the supplier contract with ModularSchurWeyl's text, none shared; largest share still KR17 and Fri04, 8 each of about 95 locators ([K21] now 5); no layer added, removed or reordered, so the arrangement stands as compared before (KR17: independent); Fri04 could not be read.

Research link: The targets are the theory of Cline–Parshall–Scott 1988, Dlab–Ringel 1989/1992 and Ringel 1991, its stratified extensions (Ágoston–Happel–Lukács–Unger 2000, Frisk–Mazorchuk 2006) and current work on essential orders and recollements (Krause 2017, Flores–Kimura–Rognerud 2022, Conde–Külshammer 2026); README references and the texts read.

## Not verifiable

- The description's continuous-integration run and its topic checks: not opened; the elaboration was repeated here instead.
- [Fri04] (S1.2 table, S1.3, S1.4, preorder parts of S5.2 and S5.3): the journal's host is in no licence class for the sources service.
- [MSX], [DRQ89], [R91], [CPS88], [APT], [DR92], [Fri07]: not readable from a legal place; no passage citing them changed.

## Source issues

- none

## For the human reviewers

- Merge order: S8.2 now depends on ModularSchurWeyl, still an open pull request. At its head `14ba541` that roadmap's scope paragraph describes S8.2 as it was (a characteristic-two example and recognition from Weyl flags) and links this README at `489f689`.
- Scope: S4.4 (least order on fixed strata) and the Artin-algebra reciprocity of S1.3 rest on a proof route of the README's own; the README says [Fri07] and [FKR] do not contain them. The route was checked by hand in an earlier review.
- Licence: [DRQ89] and [R91] link the DOI and a Bielefeld University Library record on `noah.nrw`; [Fri04] links the journal's article page; [MSX] links a copy on a coauthor's site. The first two hosts could not be classified.
- Not tested: [Fri04] shares the largest count of locators (8, with KR17) and could not be read; wording and arrangement were not compared with it.
- The description says OpenAI Codex adapted an AI-assisted draft and prepared this revision, and asks for subject-area review of S4.4 and the S8 recognition interfaces.
