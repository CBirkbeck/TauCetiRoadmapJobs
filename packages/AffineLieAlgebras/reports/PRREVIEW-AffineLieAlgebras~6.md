# Review of AffineLieAlgebras (pull request #6778 at 5ef8494)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 41 changed lines since `8cfa2e6`. The two added sections A6.5–A6.6 were read in full against their cited supplier sections and against Arakawa and Arakawa–van Ekeren; changes are needed. Four findings: A6.6 makes Layer A6 depend on Layer A8 through VertexOperatorAlgebrasAndTensorCategories, so the two roadmaps now supply each other; the charged ghosts of A6.5 do not satisfy the locality axiom of A6.1 and no cited section supplies vertex superalgebras; A6.5 names its module-reduction theorems without stating them or citing a source; A6.6 asks for fusion rules where its source gives them only when `gcd(v, N) = 1`. Four small corrections and two format notes, none blocking; nothing is left for a human to decide.

## R01 (P2) — A6.6 needs a section that needs Layer A8, and AffineLieAlgebras and VertexOperatorAlgebrasAndTensorCategories now supply each other

No build order exists for Layer A6 as it stands, and no merge order for the two roadmaps. A6.6's *Needs:* line (README line 776) cites VertexOperatorAlgebrasAndTensorCategories §3.0. That section's layer opens "**Needs:** Native mode-derivative quotient/bracket from AffineLieAlgebras A8.1", and §3.0 itself proves a "restriction comparison with AffineLieAlgebras A8.1". Layer A8's Dependencies are "A1–A7". So A6.6 → VOATC §3.0 → A8.1 → Layer A6: a unit of Layer A6 rests on Layer A8. A6.5 likewise cites VOATC §§0.2a, 1.1, 1.2, 1.2b, whose layers rest on A6.1–A6.2 and A7.1 (VOATC, "### From AffineLieAlgebras"). On `main` AffineLieAlgebras cites VOATC nowhere; after this change each roadmap is the other's supplier. The mechanical dependency check reports no problem ("39 roadmaps, 145 edges, 0 problem(s)"); the loop is at the level of layers and roadmaps and was found by reading the lines above.

The smallest repair is to move ownership downstream. A6.6 is representation theory of one VOA built on VOATC Layers 3–10, and A6.5 uses VOATC's conformal and module carriers; both rest on everything AffineLieAlgebras supplies to VOATC. State them where both suppliers are already upstream: in FiniteTypeAVOARealization, as sections of its own (it is the one consumer, and it already needs AffineLieAlgebras §A6.2 and VOATC), and cite them there. If the BRST construction of the universal `W^k(sl_N)` is to stay in AffineLieAlgebras, it must be stated on A6.1–A6.2 alone, with no VOATC citation, and everything that needs conformal modules, Zhu theory or tensor categories goes downstream.

## R02 (P2) — The charged ghosts are not a vertex algebra in the sense of A6.1, and no cited section supplies vertex superalgebras

A6.5 says "Construct the actual charged-ghost vertex superalgebra and the BRST complex", with *Needs:* Mathlib complexes, Lie and Clifford algebras, §A6.2 and VOATC §§0.2a, 1.1, 1.2, 1.2b. None of these defines a vertex superalgebra. A6.1's `FormalVertexAxioms` requires locality `(z − w)^N [Y(a,z), Y(b,w)] = 0` with the commutator. For odd ghost fields with `ψ(z)ψ*(w) + ψ*(w)ψ(z) = δ(z − w)` one gets `(z − w)^N [ψ(z), ψ*(w)] = −2 (z − w)^N ψ*(w)ψ(z)` for `N ≥ 1`, which is nonzero for every `N`: the ghosts fail the axiom, and with them `V^k(sl_N) ⊗ ghosts`. VOATC §0.2a is stated "on the canonical formal VA carrier" and has no parity. The pieces A6.5 uses without an owner are: the ℤ/2-graded axioms with the sign `(−1)^(|a||b|)` and their Borcherds identity, the tensor product of two such algebras, and the fact that the cohomology of an odd derivation `Q = d_(0)` with `Q² = 0` is again one. The only definition on `main` is the vertex operator superalgebra of TensorGroupActionsAndEquivariantization Layer 4, which is conformal, lies downstream of VOATC, and so cannot be cited from Layer A6 (R01).

Repair: wherever A6.5 lands after R01, add before it a unit that states the super variant of A6.1 (parity, signed locality, signed Borcherds identity, tensor products, cohomology of an odd square-zero zero-mode derivation), with a Check that the rank-one `bc` system satisfies signed locality with `N = 1` and fails the unsigned one; or cite TensorGroupActionsAndEquivariantization Layer 4 if the section moves downstream of it.

## R03 (P2) — A6.5 names its reduction theorems instead of stating them, and cites no source

An implementer cannot tell what is to be proved. A6.5 asks for "the vanishing and simple-quotient comparison statements needed for principal minimal-series modules" and "the strong-generator/PBW and conformal-weight APIs", with no hypotheses and no locator; nothing in its *Needs:* line implies them. The literature has two reduction functors, and the theorems A6.6 uses are about the "−" one on category `O_k`: for every `k` and every `M ∈ O_k`, `H^i_−(M) = 0` for `i ≠ 0`; `H^0_−` is exact and sends Verma modules to Verma modules; for admissible `k`, `H^0_−(L(λ))` is simple for nondegenerate admissible `λ` and zero for the other admissible `λ`; and for nondegenerate admissible `k`, `H^0(L_k(g)) ≅ W_k(g)` (Arakawa, *Rationality…*, Theorems 10.2 and 10.8; Arakawa–van Ekeren, Theorem 8.2(1)–(2)). The section fixes neither the functor nor the category. The central charge is stated "when k=−N+u/v" with `u, v` unquantified.

Repair: state each as a sentence with its hypotheses and one locator from those above; say that the module functor is the "−" reduction on `O_k`; state the generator theorem (`W^k(sl_N)` is freely strongly generated by fields of weights `2, …, N`) with a locator; and write the central charge as `c(k) = (N−1)(1 − N(N+1)(k+N−1)²/(k+N))` for `k ≠ −N`, of which the displayed formula is the case `k + N = u/v`. (The displayed formula is correct: see the table kept with the report.)

## R04 (P2) — A6.6 asks for fusion rules for all coprime `u, v ≥ N`, but its source gives them only when `gcd(v, N) = 1`, and the results are not stated

A6.6 says "compute conformal weights, contragredients and fusion rules" and cites Arakawa–van Ekeren by title only. That paper's one fusion statement is Theorem 8.5 (quoted from Frenkel–Kac–Wakimoto, Theorem 4.3): for simply laced `g`, under `(q, |J|) = 1`, with representatives chosen so that the second label lies in the root lattice, `N_((λ,λ′),(μ,μ′))^((ν,ν′)) = N_(λμ)^ν · N_(λ′μ′)^(ν′)`. For `sl_N`, `|J| = N`, so the hypothesis is `gcd(v, N) = 1`. It fails already for `(N, u, v) = (2, 3, 4)`, where the class `{(0,1), (1,1)}` (Dynkin labels) has no representative with `λ′` in the root lattice; and for `(N, u, v) = (6, 8, 9)` it fails for both orderings of `u, v` (`gcd(8,6) = 2`, `gcd(9,6) = 3`), so nothing cited gives a closed formula there. The conformal weights, the contragredient rule and the S-matrix are likewise asked for without their values.

Repair: state the S-matrix (Arakawa–van Ekeren, Corollary 8.4) and the label set `I_(u,v)` (§8.3) for all coprime `u, v ≥ N`; state the product formula for fusion under `gcd(v, N) = 1` with the locator Theorem 8.5; for the remaining levels say that the fusion rules are those given by the Verlinde formula from that S-matrix, and no more; and give the conformal weight and the contragredient label as formulas, with a Check at `N = 2` against the Virasoro values `h_(r,s) = ((rv − su)² − (u − v)²)/(4uv)`.

## C01 — The second source of A6.6 is cited under a title it does not have

A6.6 cites "Modularity of relatively rational vertex algebras and fusion rules of regular affine W-algebras". The paper (Comm. Math. Phys. 370 (2019), 205–247, arXiv:1612.09100) is titled "…and Fusion Rules of Principal Affine W-Algebras". Correct the title and add a locator (R04 names them).

## C02 — The roadmap's own lists do not record the two new sections

If A6.5–A6.6 stay in any form: Layer A6's Dependencies still read "A2, A4, A5; Mathlib `HVertexOperator`"; "Scope and ownership" still lists Layer A6 as ending with "the critical deformation family" and hands "Drinfeld–Sokolov reduction" to FormalConnectionsOpers without saying that only the classical one is meant; "Exact supplier contracts" has no entry for VertexOperatorAlgebrasAndTensorCategories; "References" lacks both Arakawa papers; "Downstream consumers" does not name FiniteTypeAVOARealization. Add a line to each.

## C03 — The description does not say that AffineLieAlgebras gains a supplier

The description says the pull request "supplies the missing interfaces where they belong: AffineLieAlgebras §§A6.5–A6.6", which the head shows. It does not say that these sections make VertexOperatorAlgebrasAndTensorCategories a supplier of AffineLieAlgebras (twelve of its sections are cited), which a reader of the merge order must know. After R01 the sentence should name the roadmap that states the two sections.

## C04 — Untouched text: README, A3.2 (line 393) and References, the locator "§1.3.1 and Lemma 1.3.1" is ambiguous

Frenkel's book prints two lemmas numbered 1.3.1: one in §1.3.1 (triviality of smooth integrable representations) and one in §1.3.4 (integration of smooth finitely generated modules), and A3.2 uses the second. Writing "§1.3.4, Lemma 1.3.1" removes the ambiguity. For a separate pull request.

## N01 — A6.5 and A6.6 stand between A6.3 and A6.4

A unit added to a layer goes after its last unit (after A6.4, before "### Examples"), so that the ids read in order.

## N02 — Untouched text: the folder records no source manifest

The folder has `README.md`, `Suggested.lean` and `metadata.toml` but no `sources.toml` for the works its References list. For a separate pull request.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| A6.5 central charge `c = (N−1)(1 − N(N+1)(u−v)²/(uv))` | general N against Arakawa p. 2 with `l = N−1`, `h = h∨ = N`, `r∨ = 1`; N=2, k=1; N=2, (u,v)=(3,4); (N,N+1) | Arakawa numerator `−N(N+1)(p²+q²) + (2N²+2N+1)pq` = README numerator; k=1: `1 − 6·4/3 = −7` both; (3,4): `1/2`; (N,N+1): `0` | agrees | quantify u, v (R03) |
| A6.5 "unique simple quotient" | `W^k` graded by `ℤ≥0`, weight-zero part `ℂ·1` | proper graded ideals miss the vacuum, so their sum is proper | sound for `k ≠ −N` | none |
| A6.5 ghosts on the A6.1 carrier | rank-one `bc` pair | `(z−w)^N [ψ(z), ψ*(w)] = −2(z−w)^N ψ*(w)ψ(z) ≠ 0`; signed bracket: `(z−w)·δ(z−w) = 0` | fails A6.1 locality | R02 |
| A6.6 rational, C₂-cofinite, simple modules | `u, v ≥ N` coprime against Arakawa (1): `p ≥ h∨ = N`, `q ≥ h = N` | hypothesis sets equal for `sl_N` | Main Theorem covers it | none |
| A6.6 label set modulo rotation | N=2, (u,v)=(2,3); N=2 general; freeness of `ℤ/N` | `1·2/2 = 1` module (c=0, `W_k = ℂ`); `(u−1)(v−1)/2`; a stabiliser of order r needs `r ∣ u`, `r ∣ v`, so `r = 1` | agrees with Arakawa–van Ekeren §8.3 | none |
| A6.6 fusion rules | (N,u,v) = (2,3,4), (2,4,3), (6,8,9) | `gcd(v,N)` = 2, 1, 3; swapped (6,9,8): 2 | source formula applies only to (2,4,3) | R04 |
| A6.6 → VOATC §3.0 → A8.1 | Layer A8 Dependencies | "A1–A7" contains A6 | layer loop A6 → A8 → A6 | R01 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| A6.5 | VertexOperatorAlgebrasAndTensorCategories §0.2a | yes | partly | conformal VOA dictionary, no parity (R02); layer needs A6.1 (R01) |
| A6.5 | VertexOperatorAlgebrasAndTensorCategories §1.1 | yes | yes | weak, admissible, ordinary modules and all-mode maps |
| A6.5 | VertexOperatorAlgebrasAndTensorCategories §1.2 | yes | yes | module categories, weights under maps |
| A6.5 | VertexOperatorAlgebrasAndTensorCategories §1.2b | yes | yes | submodules and quotients of ordinary modules |
| A6.6 | VertexOperatorAlgebrasAndTensorCategories §10.4 | yes (added by this pull request) | yes | moderately rational, regular |
| A6.6 | VertexOperatorAlgebrasAndTensorCategories §3.0 | yes | yes | needs AffineLieAlgebras A8.1 (R01) |
| A6.6 | VertexOperatorAlgebrasAndTensorCategories §4.3 | yes | yes | ordinary Hom finiteness; heading read only |
| A6.6 | VertexOperatorAlgebrasAndTensorCategories §5.1 | yes | yes | graded traces; heading read only |
| A6.6 | VertexOperatorAlgebrasAndTensorCategories §6.3a | yes | yes | fusion bifunctor; heading read only |
| A6.6 | VertexOperatorAlgebrasAndTensorCategories §10.1 | yes | yes | rigidity; heading read only |
| A6.6 | VertexOperatorAlgebrasAndTensorCategories §10.2 | yes | yes | twist and ribbon; heading read only |
| A6.6 | VertexOperatorAlgebrasAndTensorCategories §10.3 | yes | yes | Hopf-link matrix; heading read only |

- Previous review (of another pull request on this folder, accepted): its two remarks lie in untouched text and are not repaired; they are C04 and N02.
- Source locators checked against the text: 6 (arakawa-rationality lines 36–55, 1224–1238, 1362–1370, 1387–1408; arakawa-vanekeren lines 1644–1654, 1674–1732). The seeded sample falls wholly in untouched text.
- Library declarations opened: none; the change adds no Lean declaration and names no library declaration.
- Cross-roadmap citations resolved: 12, in the table above, at this head.
- Record: the README at the merge base has 8 layers; the head removes, retitles and renumbers none.
- Automatic checks: all passed. Dependency check output: `depcheck: 39 roadmaps, 145 edges, 0 problem(s)`. `Suggested.lean` elaborates with `sorry` as the only warning; it is unchanged, so no probe was run.
- Overlap check: read FormalConnectionsOpers, GeometricRepresentationCategories, KacMoody; classical Drinfeld–Sokolov reduction and classical W-algebras stay with FormalConnectionsOpers §7.5 and are not restated; vertex operator superalgebras are owned by TensorGroupActionsAndEquivariantization Layer 4 (R02). The other open pull request that changes this folder merges cleanly with this one.
- Downstream use: not run (a review of the change). Headline theorems and `Suggested.lean` are unchanged; the new sections add none.

Source independence: changed passages only; 4 passages compared with 2 sources, none shared; largest share of the added locators arakawa-rationality, 1 of 1; arrangement not compared (no layer added, removed or reordered).

Research link: A6.6 is the rationality theorem for minimal-series principal W-algebras (Arakawa 2015, conjectured by Frenkel–Kac–Wakimoto 1992) with the modular data of Arakawa–van Ekeren 2019; the roadmap as a whole reaches the Feigin–Frenkel centre theorem (Frenkel's book). Rests on the README's sources and the two texts read.

## Not verifiable

- The strong-generation theorem for `W^k(sl_N)` and the conformal-weight formula: A6.5–A6.6 cite no source for them and none was fetched.
- VOATC §§4.3, 5.1, 6.3a, 10.1–10.3 were confirmed to exist with the stated subject; their full hypotheses were not compared with A6.6's use, since A6.6 does not state what it takes from each.

## Source issues

- **Misprint** in frenkel-loop at §1.3.4, p. 26: the source says the integration lemma is Lemma 1.3.1, a number already used in §1.3.1, p. 19; it should carry a number of its own (the next lemma number of §1.3); affects nothing.

## For the human reviewers

- none
